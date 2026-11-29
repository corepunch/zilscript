#!/usr/bin/env python3
import importlib.util
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

path = Path(__file__).resolve().parents[1] / "scripts" / "object-prose.py"
spec = importlib.util.spec_from_file_location("object_prose", path)
tool = importlib.util.module_from_spec(spec)
sys.dont_write_bytecode = True
spec.loader.exec_module(tool)

SOURCE = '''<OBJECT TRENCH (DESC "trench")>
<OBJECT GUIDE (DESC "guide") (FLAGS ARTICLEBIT)>
<OBJECT SECRET (DESC "letter") (FLAGS INVISIBLE)>
<OBJECT FIRST (DESC "lamp")>
<OBJECT SECOND (DESC "lamp")>
<OBJECT DYNAMIC (DESC "jar") (SDESC jar-name)>
<OBJECT TOPIC-FOG (DESC "fog")>
;<ROUTINE OLD () <TELL "It ends near the trench." CR>>
<ROUTINE NEW ()
 <TELL "You walk to the edge of the trench." CR>
 <TELL "The trench." CR>
 <TELL "You look at the guide." CR>
 <TELL "You peer at the letter." CR>
 <TELL "You put oil in the lamp." CR>
 <TELL "You touch the jar." CR>
 <TELL "Ask about the fog." CR>
 <TELL "“Walk to the trench.”" CR>
 <TELL "You reach the trench." ;"existing comment" CR>
 <TELL "Click. The trench." CR>>
'''


class ObjectProseTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        base = self.root / "books" / "demo"
        base.mkdir(parents=True)
        (base / "game.json").write_text("{}")
        self.source = base / "demo.zil"
        self.source.write_text(SOURCE, encoding="utf-8")

    def test_only_unambiguous_object_references(self):
        rows = tool.candidates(self.root, "demo")
        self.assertEqual([r["replacement"] for r in rows], [
            '<TELL "You walk to the edge of " THE ,TRENCH ,PERIOD>',
            '<TELL CTHE ,TRENCH ,PERIOD>',
            '<TELL "Click. " CTHE ,TRENCH ,PERIOD>',
        ])
        self.assertTrue(all(r["approved"] is False for r in rows))

    def test_review_dry_run_and_apply(self):
        changes = tool.candidates(self.root, "demo")
        changes[0]["approved"] = True
        with patch.object(tool, "verify") as verify:
            tool.apply_plan(self.root, {"candidates": changes}, True, "unused")
            self.assertEqual(self.source.read_text(), SOURCE)
            self.assertEqual(len(verify.call_args.args[1]), 1)
            tool.apply_plan(self.root, {"candidates": changes}, False, "unused")
        self.assertIn(changes[0]["replacement"], self.source.read_text())
        self.assertIn(changes[1]["original"], self.source.read_text())

    def test_no_write_on_invalid_or_changed_plan(self):
        changed = tool.candidates(self.root, "demo")[0]
        changed["approved"] = True
        plan = {"candidates": [changed]}
        with patch.object(tool, "verify", side_effect=ValueError("mismatch")):
            with self.assertRaisesRegex(ValueError, "mismatch"):
                tool.apply_plan(self.root, plan, False, "unused")
        self.assertEqual(self.source.read_text(), SOURCE)
        self.source.write_text("\n" + SOURCE)
        with self.assertRaisesRegex(ValueError, "stale"):
            tool.apply_plan(self.root, plan, False, "unused")
        self.assertEqual(self.source.read_text(), "\n" + SOURCE)


if __name__ == "__main__":
    unittest.main()
