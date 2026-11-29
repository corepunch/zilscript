#!/usr/bin/env python3
"""Review narrow, output-preserving THE/CTHE and PERIOD conversions."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
LEX = re.compile(r'"(?:\\.|[^"\\])*"|[<>();]|(?:\\.|[^\s<>();"\\])+', re.S)
ARTICLE = re.compile(r'(?<!\w)([Tt]he) ')
DIALOGUE = re.compile(r'''[“”„«»"\\|\r\n]|(?:^|\s)'(?=[A-Za-z])''')
SYMBOL = re.compile(r"[A-Z][A-Z0-9-]*$")
CLOSE = {"(": ")", "<": ">"}


def syntax(source):
    """Yield balanced forms, excluding comments and quoted forms.

    This is a source-span scanner, not a second ZIL parser. The real
    compiler and book runtime separately validate every approved rewrite.
    """
    tokens = list(LEX.finditer(source))

    def read(i):
        token = tokens[i]
        word = token[0]
        if word in CLOSE:
            children, j = [], i+1
            while j < len(tokens) and tokens[j][0] != CLOSE[word]:
                child, j = read(j)
                if child is not None:
                    children.append(child)
            if j < len(tokens):
                return (word, token.start(), tokens[j].end(), children), j+1
            return None, len(tokens)
        if word in {";", "'", "%", "!"} and i+1 < len(tokens):
            # These consume one form. Do not visit commands inside one.
            _, j = read(i+1)
            return None, j
        return (word, token.start(), token.end(), []), i+1

    i = 0
    while i < len(tokens):
        node, i = read(i)
        if node:
            yield node


def forms(nodes, operator, dialect):
    for node in nodes:
        children = node[3]
        if node[0] == dialect and children and children[0][0].upper() == operator:
            yield children


def descend(nodes):
    for n in nodes:
        yield n
        yield from descend(n[3])


def objects(parsed):
    by_name = {}
    for _, _, nodes in parsed:
        for obj in forms(nodes, "OBJECT", "<"):
            if len(obj) < 3 or not SYMBOL.fullmatch(obj[1][0]) or obj[1][0].startswith("TOPIC-"):
                continue
            desc = list(forms(obj[2:], "DESC", "("))
            if not desc or len(desc[0]) != 2:
                continue
            printed = desc[0][1][0]
            if not (printed.startswith('"') and printed.endswith('"')):
                continue
            flags = {t[0].upper() for f in forms(obj, "FLAGS", "(") for t in f[1:]}
            unsafe = {"ARTICLEBIT", "PROPER", "NOARTICLE", "INVISIBLE"} & flags or list(forms(obj, "SDESC", "("))
            by_name.setdefault(printed[1:-1], []).append(None if unsafe else obj[1][0])
    return {name: ids[0] for name, ids in by_name.items() if len(ids) == 1 and ids[0]}


def candidates(root, slug):
    book = root / "books" / slug
    parsed = []
    for path in sorted(book.glob("*.zil")):
        if path.is_symlink() or path.name == "companion.zil" or path.name.endswith("-choices.zil"):
            continue
        source = path.read_bytes().decode("utf-8")
        parsed.append((path, source, list(syntax(source))))
    names = objects(parsed)
    result = []
    for path, source, nodes in parsed:
        rel = path.relative_to(root).as_posix()
        for node in descend(nodes):
            if node[0] != "<":
                continue
            words = node[3]
            if len(words) != 3 or words[0][0] != "TELL" or words[2][0] != "CR":
                continue
            literal = words[1][0]
            if not (literal.startswith('"') and literal.endswith('"')):
                continue
            phrase = literal[1:-1]
            if not phrase.endswith(".") or DIALOGUE.search(phrase):
                continue
            eligible = [(m, names[phrase[m.end():-1]]) for m in ARTICLE.finditer(phrase)
                        if phrase[m.end():-1] in names]
            if len(eligible) != 1:
                continue
            match, target = eligible[0]
            article = match[1]
            prefix = phrase[:match.start()]
            if article == "The" and prefix and not re.search(r"[.!?]\s+$", prefix):
                continue
            if article == "the" and not prefix:
                continue
            start, end = node[1:3]
            old = source[start:end]
            # Do not erase comments that are between TELL arguments.
            if not re.fullmatch(r'<TELL\s+'+re.escape(literal)+r'\s+CR\s*>', old):
                continue
            token = "CTHE" if article == "The" else "THE"
            new = ('<TELL ' + (f'"{prefix}" ' if prefix else '')
                   + f'{token} ,{target} ,PERIOD>')
            line = source.count("\n", 0, start)+1
            key = hashlib.sha256(f"{rel}:{start}:{old}\0{new}".encode()).hexdigest()
            result.append(dict(id=key, book=slug, path=rel, line=line, target=target,
                               original=old, replacement=new, start=start, end=end, approved=False))
    return result


def books(root):
    return {p.parent.name for p in (root/"books").glob("*/game.json")
            if not p.parent.is_symlink()}


def verify(root, changes, lua):
    with tempfile.TemporaryDirectory(prefix="zil-object-prose-") as d:
        job = Path(d)/"verify.lua"
        # Candidate literals exclude escapes/newlines; JSON strings with
        # non-ASCII retained use the same quote escapes as Lua here.
        q = lambda v: json.dumps(v, ensure_ascii=False)
        job.write_text("return {\n"+"".join(
            "  {"+", ".join(q(item[k]) for k in
                            ("book", "path", "original", "replacement"))+"},\n"
            for item in changes)+"}\n", encoding="utf-8")
        subprocess.run([lua, "scripts/check-object-prose.lua", str(job)],
                       cwd=root, check=True, timeout=180)


def apply_plan(root, plan, dry_run, lua):
    rows = plan.get("candidates")
    if not isinstance(rows, list) or any(not isinstance(x, dict) for x in rows):
        raise ValueError("plan candidates must be a list of objects")
    requested = [x for x in rows if x.get("approved") is True]
    if not requested:
        raise ValueError("nothing approved; review the candidate rows and set approved to true")
    slugs = {x["book"] for x in requested}
    if not slugs <= books(root):
        raise ValueError("invalid book in plan")
    now = {x["id"]: x for slug in slugs for x in candidates(root, slug)}
    selected, seen = [], set()
    for row in requested:
        item = now.get(row["id"])
        if not item or item["id"] in seen or any(
            row.get(k) != item[k] for k in ("book", "path", "original", "replacement", "target")
        ):
            raise ValueError(f"stale, duplicate or modified candidate near {row.get('path')}:{row.get('line')}")
        selected.append(item)
        seen.add(item["id"])
    grouped = {}
    for x in selected:
        grouped.setdefault(x["path"], []).append(x)
    original_sources = {p: (root/p).read_bytes() for p in grouped}
    verify(root, selected, lua)
    edited = {}
    for rel, items in grouped.items():
        raw = original_sources[rel]
        source = raw.decode("utf-8")
        for x in sorted(items, key=lambda x: x["start"], reverse=True):
            a, b = x["start"], x["end"]
            if source[a:b] != x["original"]:
                raise ValueError(f"file changed during verification: {rel}")
            source = source[:a] + x["replacement"] + source[b:]
        if (root/rel).is_symlink() or (root/rel).read_bytes() != raw:
            raise ValueError(f"file changed during verification: {rel}")
        edited[rel] = source.encode("utf-8")
    if not dry_run:
        for rel, content in edited.items():
            target = root/rel
            with tempfile.NamedTemporaryFile(dir=target.parent, delete=False) as tmp:
                tmp.write(content)
            try:
                os.chmod(tmp.name, target.stat().st_mode & 0o777)
                os.replace(tmp.name, target)
            finally:
                Path(tmp.name).unlink(missing_ok=True)
    print(f"{'Would replace' if dry_run else 'Replaced'} {len(selected)} replies in {len(grouped)} file(s).")


def main():
    argp = argparse.ArgumentParser(description=__doc__)
    actions = argp.add_subparsers(dest="command", required=True)
    scan = actions.add_parser("scan", help="report candidates; change no story files")
    scan.add_argument("--book", action="append", help="slug; repeat for several books")
    scan.add_argument("--plan", type=Path, help="write a reviewable JSON plan")
    apply = actions.add_parser("apply", help="verify and apply approved rows only")
    apply.add_argument("plan", type=Path)
    apply.add_argument("--lua", default=os.getenv("LUA", "lua5.4"))
    apply.add_argument("--dry-run", action="store_true")
    args = argp.parse_args()
    try:
        if args.command == "scan":
            slugs = set(args.book) if args.book else books(ROOT)
            if not slugs or not slugs <= books(ROOT):
                raise ValueError("unknown book; use a slug in books/<slug>/game.json")
            matches = [x for slug in sorted(slugs) for x in candidates(ROOT, slug)]
            if args.plan:
                with args.plan.open("x", encoding="utf-8") as out:
                    json.dump({"version": 1, "candidates": matches}, out, indent=2, ensure_ascii=False)
                    out.write("\n")
            else:
                for x in matches:
                    print(f'{x["path"]}:{x["line"]}  {x["replacement"]}')
            print(f"Found {len(matches)} candidates in {len(slugs)} book(s). Review scope and intended phrasing before approval.")
        else:
            plan = json.loads(args.plan.read_text(encoding="utf-8"))
            if not isinstance(plan, dict) or plan.get("version") != 1:
                raise ValueError("unsupported plan version")
            apply_plan(ROOT, plan, args.dry_run, args.lua)
    except (OSError, ValueError, KeyError, TypeError, subprocess.SubprocessError) as exc:
        print(f"object-prose: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
