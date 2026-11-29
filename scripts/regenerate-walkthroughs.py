#!/usr/bin/env python3
"""Generate readable plain-text transcripts from the real game and parser tests."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile
import textwrap

ROOT = Path(__file__).resolve().parents[1]
ALT_TEST = {
    "blackout-at-meridian": "test_walkthrough_anonymous_rescue.lua",
    "last-door-of-battleworld": "test_walkthrough_battleworld.lua",
    "museum-unsent-signals": "test_walkthrough_reader.lua",
    "station-minus-one": "test_walkthrough_reader.lua",
    "the-water-that-answers": "test_walkthrough_investigation.lua",
}
OPTIONAL_SCENES = {
    "blackout-at-meridian": ("Save the passengers and reach the relay without a roll",
        ["north", "examine rescue strap", "take rescue strap",
         "tie rescue strap to rails", "rescue passengers", "east",
         "examine inspection lamp", "turn inspection lamp", "pull lever"],
        "without a shot"),
    "pocket-weather": ("The spring that makes the rook answer",
        ["north", "walk across warm tiles", "up", "listen to weather vane",
         "touch weather vane", "touch spring catch"],
        "two dry clucks"),
    "station-minus-one": ("The contact under the grate",
        ["east", "east", "look under floor grate", "walk across floor grate",
         "east", "listen", "turn wire clamp"],
        "Whoever answered waited for you to stop."),
    "blackwood-horror": ("The sound behind the bell",
        ["south", "east", "east", "pull canvas hood", "south", "south",
         "listen", "put canvas hood on boundary bell", "listen"],
        "three small knocks"),
}

# Editorial cuts of existing native playtests, not alternative scripted routes.
# Markers are inclusive: select a continuous stretch of the real transcript.
PLAYTEST_EXCERPTS = {
    "the-water-that-answers": (
        ("Read the word from the quay", "quay_tally", "close hooks", "read sight slit"),
    ),

    "blackwood-horror": (
        ("Quieten the partition, then listen", "visiting_passage", "put clog in partition", "listen"),
    ),
    "last-door-of-battleworld": (
        ("The parcel shelf from above", "parcel_shelf", "open hatch", "take weight"),
    ),
    "limehouse-killings": (
        ("Let Nell speak out of sight", "crescent", "lower canvas blind", "show sealed statement to nell"),
    ),
    "silent-vector": (
        ("Cross the ward pressure cut", "pressure_cut", "turn bypass", "touch diaphragm"),
    ),
    "the-midnight-ledger": (
        ("What fits through a witness slot", "witness_passage", "look through slot", "read draft"),
    ),
    "wondertown": (
        ("A porter and two bench heights", "porter_bench", "show reel to purl", "take reel"),
    ),

    "blackout-at-meridian": (
        ("A cot over the tool hatch", "underbridge", "look under cot", "get off cot"),
    ),
    "pocket-weather": (
        ("Give Curl room to choose", "curl_garden", "look under packet roof", "examine woodlouse"),
        ("Make one stripe of shade", "curl_garden", "examine bug", "walk across stone"),
    ),
    "station-minus-one": (
        ("A ticket at the window", "shared_pane", "show puck to Nella", "ask Nella about goodbye"),
        ("Say it through the sash", "shared_pane", "open low sash", "listen to buckle"),
    ),
    "last-broadcast": (
        ("Whose name travels with the parcel?", "relief", "ask bess about relief", "read embroidered strip"),
    ),
    "bell-grew-leaves": (
        ("Somebody else’s first try", "crooked_leaf", "knock on signal tile", "look under signal tile"),
        ("Share the middle through the wicket", "bread_wicket", "gran, hello", "pass middle through wicket"),
    ),
    "borrowed-tomorrows": (
        ("A day read for one person", "first_listener", "tell Ivo about leaf", "give leaf to Ivo"),
        ("Open the day wide", "first_listener", "open leaf", "give leaf to Ivo"),
        ("All Edda needs is a steady bench", "last_fitting", "tell Edda about leaf", "look under leg"),
    ),
    "museum-unsent-signals": (
        ("Mira recognizes the fold", "mira_bench", "show loan case to Mira", "show spool to Mira"),
    ),
    "house-of-the-ebb": (
        ("The impression of another hand", "witness_words", "look behind tally sheet", "tell Kit about tally sheet"),
    ),
}

PROTOTYPES = {
    "mh3": ("Murderworld! — Behind the Sky", "test_walkthrough.lua",
            ["north", "listen to outlet", "squeeze through outlet", "turn cue dial", "down",
             "pull cutout lever", "up", "east", "south", "open duct hatch", "west",
             "listen to grille", "pull ring"]),
    "mh7": ("The Last Resort — The Phantom Jamboree", "test/test_opening.lua",
            ["talk to Rick", "north", "north", "search firepit", "take cell", "north",
             "examine prints", "follow tracks"]),
}
SETUP = {"SETUP-DESK", "PROFILE-DESK"}
ANSI = re.compile(r"\x1b\[[0-?]*[ -/]*[@-~]")
INSPECT = re.compile(r"^(examine|read|listen to|search|look (at|under|inside|in)) ", re.I)
GENERIC = ("there's nothing special", "i don't know", "you can't see", "you see no ",
           "what do you want", "how does one", "you can't do that", "there is nothing but dust")


def pretty(text):
    return "\n\n".join(
        "\n".join(textwrap.fill(line, width=86, break_long_words=False, break_on_hyphens=False)
                  for line in paragraph.splitlines())
        for paragraph in ANSI.sub("", text).strip().split("\n\n") if paragraph.strip()
    )


def capture(lua, scope, tests, target):
    cmd = [lua, "scripts/capture-walkthrough.lua", str(scope), str(target), *map(str, tests)]
    done = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True, encoding="utf-8", timeout=200)
    if done.returncode:
        raise RuntimeError(f"{scope}: {done.stderr.strip()}\n{done.stdout[-1400:]}")
    return json.loads(target.read_text(encoding="utf-8"))


def atlas(traces):
    rooms = {}
    for trace in traces:
        first = trace["firstRoom"]
        if first and first["id"] not in SETUP:
            rooms.setdefault(first["id"], [first["title"], "opening", trace["opening"], None])
        for event in trace["events"]:
            src, dst = event["before"], event["after"]
            if not dst or dst["id"] in SETUP:
                continue
            desc = event["response"].strip()
            if src != dst:
                rooms.setdefault(dst["id"], [dst["title"], event["command"], desc, None])
            if (src == dst and dst["id"] in rooms and rooms[dst["id"]][3] is None
                    and INSPECT.match(event["command"]) and desc
                    and not any(desc.lower().startswith(line) for line in GENERIC)):
                rooms[dst["id"]][3] = (event["command"], desc)
    return rooms


def playtest_excerpt(traces, name, filename, first, last):
    basename = f"test_walkthrough_{filename}.lua"
    for trace in traces:
        if Path(trace["source"]).name != basename:
            continue
        for i, start in enumerate(trace["events"]):
            if start["command"].lower() != first.lower():
                continue
            clip = []
            for event in trace["events"][i:]:
                if event["epoch"] != start["epoch"]:
                    break  # Never splice commands across a save/restore.
                clip.append(event)
                if event["command"].lower() == last.lower():
                    return name, clip
    raise ValueError(f"{basename}: no continuous excerpt {first!r} through {last!r}")


def title_count(directory):
    try:
        m = json.loads((ROOT / directory / "game.json").read_text(encoding="utf-8"))
        return m["title"]
    except FileNotFoundError:
        return PROTOTYPES[directory.name][0]


def generate(lua, directory, measured):
    d = ROOT / directory
    proto = directory.parts[0] == "prototypes"
    with tempfile.TemporaryDirectory(prefix="zil-walkthrough-") as tempdir:
        temp = Path(tempdir)
        if proto:
            _, test_name, route = PROTOTYPES[directory.name]
            main_script = temp / "opening.lua"
            module = str(directory).replace("/", ".") + "." + directory.name
            # ASCII typed commands are quoted the same way in JSON and Lua.
            commands = ", ".join(json.dumps(c) for c in route)
            main_script.write_text(
                f'local w = require("tests.story_walk").new("{module}")\nw:play({{{commands}}})\nassert(w.finishes == 1)\n',
                encoding="utf-8",
            )
            tests = [directory / test_name]
        else:
            main_script = directory / "test" / ALT_TEST.get(directory.name, "test_walkthrough_story.lua")
            tests = sorted(p.relative_to(ROOT) for p in (d / "test").glob("test_walkthrough_*.lua"))
        core = capture(lua, directory, [main_script], temp / "core.json")
        solved = [r for r in core if r["finished"] and not r["restores"]]
        if directory.name == "blackout-at-meridian":
            solved = [r for r in solved if "THE LIGHTS OF MERIDIAN" in r["events"][-1]["response"]]
        route = next(iter(solved), None)
        if route is None:
            raise RuntimeError(f"{directory}: no unbroken solved main route")
        observations = capture(lua, directory, [t for t in tests if t != main_script], temp / "atlas.json")
        optional_scene = None
        if directory.name in OPTIONAL_SCENES:
            name, actions, payoff = OPTIONAL_SCENES[directory.name]
            scene_script = temp / "optional.lua"
            module = str(directory).replace("/", ".") + "." + directory.name
            commands = ", ".join(json.dumps(c) for c in actions)
            scene_script.write_text(
                f'local w = require("tests.story_walk").new("{module}")\nw:play({{{commands}}})\n'
                f'assert(w.output:find({json.dumps(payoff)}, 1, true), w.output)\n',
                encoding="utf-8",
            )
            scene, = capture(lua, directory, [scene_script], temp / "optional.json")
            optional_scene = (name, scene["events"])

    room_samples = atlas(core + observations)
    if not proto:
        expected, objects, multi = measured[directory.name]
        if len(room_samples) != expected:
            raise RuntimeError(f"{directory}: captured {len(room_samples)} rooms, expected {expected}")
        size = f"{expected} playable rooms; {objects} objects exercised through the parser ({multi} with two or more verbs)."
    else:
        size = f"{len(room_samples)} playable rooms. No dice or character statistics."
    heading = title_count(directory)
    lines = [heading, "=" * len(heading), "", size, "",
             "SPOILERS: a solved route and separate room samples follow.",
             "The transcript uses test dice where the story has checks; live rolls can differ." if directory.name in
             {"last-door-of-battleworld", "the-water-that-answers"} else "", "",
             f"Play: {lua} main.lua --text {str(directory).replace('/', '.')}.{directory.name}",
             "", f"A COMPLETE ROUTE ({len(route['events'])} commands)",
             "--------------------------------", "",
             pretty(route["opening"]), ""]
    for event in route["events"]:
        lines.extend(["> " + event["command"], pretty(event["response"]), ""])
    if optional_scene:
        name, events = optional_scene
        lines.extend(["OPTIONAL SCENE: " + name, "-" * (16 + len(name)),
                      "Start a new game for this separate route.", ""])
        for event in events:
            lines.extend(["> " + event["command"], pretty(event["response"]), ""])
    for spec in PLAYTEST_EXCERPTS.get(directory.name, ()):
        name, events = playtest_excerpt(core + observations, *spec)
        where = events[0]["before"]["title"]
        lines.extend(["PLAYTEST EXCERPT: " + name, "-" * (18 + len(name)),
                      f"This excerpt starts in {where}, not at the start of a new game.", ""])
        for event in events:
            lines.extend(["> " + event["command"], pretty(event["response"]), ""])
    lines.extend(["ROOM SAMPLER", "------------",
                  "These are separate visits recorded by the playtests, not one command sequence.",
                  "Each excerpt shows arrival and, where captured, one object interaction.", ""])
    for _, (title, command, response, inspected) in room_samples.items():
        lines.extend([title, "~" * len(title), "> " + command, pretty(response), ""])
        if inspected:
            lines.extend(["> " + inspected[0], pretty(inspected[1]), ""])
    lines.extend(["Source: real deterministic parser runs. Test commands not shown here are in:",
                  *("  " + str(p) for p in tests), ""])
    payload = "\n".join(lines)
    (d / "walkthrough.txt").write_text(payload, encoding="utf-8")
    return directory, len(route["events"]), len(room_samples)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("slugs", nargs="*", help="Which books/prototypes to regenerate (default: all here)")
    p.add_argument("--lua", default=os.environ.get("LUA", "lua5.4"))
    args = p.parse_args()
    directories = [x.parent.relative_to(ROOT) for x in sorted((ROOT / "books").glob("*/game.json"))]
    directories.extend(x.relative_to(ROOT) for x in sorted((ROOT / "prototypes/marvel").glob("mh[37]")) if x.is_dir())
    if args.slugs:
        directories = [x for x in directories if x.name in args.slugs]
    assert directories, "no matching game"
    data = {}
    report = ROOT / "docs/ADVENTURE-CATALOG-QA.md"
    if any(d.parts[0] == "books" for d in directories):
        for slug, rooms, objects, multi in re.findall(r"^\| `([a-z0-9-]+)` \| (\d+)/\d+ \| (\d+) \| (\d+) \|",
                                                       report.read_text(encoding="utf-8"), re.M):
            data[slug] = tuple(map(int, (rooms, objects, multi)))
    with ThreadPoolExecutor(max_workers=4) as jobs:
        for directory, n, samples in jobs.map(lambda x: generate(args.lua, x, data), directories):
            print(f"{directory}/walkthrough.txt: {n} commands to an ending, {samples} room samples", flush=True)


if __name__ == "__main__":
    main()
