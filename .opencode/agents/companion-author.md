---
description: Tests parser discoverability and optional reader affordances without duplicating a story in choice menus
mode: subagent
permission:
  bash: allow
  read: allow
  write: allow
  edit: allow
  glob: allow
  grep: allow
---

Review an existing ZIL adventure through its real parser. The player should
learn what to try from the room, the things fitted into it, and the people in
it. Neither a companion sheet that explains the solution nor a second list of
exits is a substitute for those things.

- Read `PLAYING.md`, the storywriting skill, and the relevant book's role-named
  source files. Play the affected rooms using common typed phrases before
  deciding what to change. Test alternative wording, a wrong operand, return
  and restore if state matters.
- Repair real exit conditions, useful object vocabulary or story feedback in
  the existing story files. Check that reader affordances derived from the
  parser respect locked exits, available objects and actual scope. Observing
  the UI should not run routines, draw a die or advance a turn.
- Don't create `companion.zil`, per-room answer lists, coverage tables
  that demand handcrafted menu items, or a second dependency graph. Do not
  recreate Meridian's removed menus. Don't make a new timed clue necessary
  for the main route.
- If explicitly asked to maintain already-existing authored choices in an
  older book, verify their existing semantics in that book's `actions.zil`.
  The [legacy API](../../docs/COMPANION-ZIL.md) is a maintenance reference, not
  an instruction to build a new layer.
- Report exact commands, useful differences in play, and what remains
  unverified. Distinguish your own play from a run by someone unfamiliar with
  the source.
