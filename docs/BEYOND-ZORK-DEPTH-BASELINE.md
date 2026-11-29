# Four-book depth baseline against Beyond Zork

Run at the repository root with Lua 5.4:

```sh
lua5.4 scripts/audit-book-depth.lua --self-test
lua5.4 scripts/audit-book-depth.lua --sources
```

The census is a map of gaps, not a release test. The initial snapshot below is
tree `1657187b3c81cbac37af8c2d9a489eab727ca7e2`, before the new depth work.
Use the script for current figures rather than updating the frozen baseline.

| Adventure | Rooms | Other objects | Object ACTION / DESCFCN / CONTFCN | Synonym tokens / unique | Adjective tokens / unique | ROUTINE | I-* | Named local clock targets |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Beyond Zork, story files | 128 | 308 | 287 / 96 / 26 | 1185 / 683 | 492 / 264 | 1077 | 75 | 65 |
| Beyond Zork, full source | 128 | 320 | 290 / 96 / 26 | 1197 / 693 | 496 / 267 | 1718 | 76 | 67 |
| Blackout at Meridian | 70 | 135 | 135 / 0 / 0 | 284 / 234 | 150 / 124 | 410 | 0 | 0 |
| The Pocket Weather Bureau | 72 | 115 | 112 / 0 / 0 | 360 / 310 | 201 / 145 | 142 | 0 | 0 |
| The Station at Minus One | 78 | 99 | 99 / 0 / 0 | 293 / 243 | 127 / 108 | 118 | 1 | 1 |
| The Last Broadcast | 70 | 123 | 123 / 0 / 0 | 453 / 371 | 247 / 181 | 164 | 0 | 0 |

## What is counted

- The four books are counted from their entry points, following literal
  book-local `INSERT-FILE` entries once each. The shared `zork.*` source,
  tests, transcripts and unreferenced files do not count. Book-authored
  command handlers, helpers, descriptions and companion choice routines
  **do** count as authored code. Only this book's source contributes numbers.
- The historical split is necessarily approximate: Beyond Zork has no
  separate shared-Zork import. The story row includes `beyond.zil` and its
  `events`, `people`, `monsters`, `places`, `things` and `rarities` imports.
  The full row additionally includes `constants`, `macros`, `syntax`,
  `misc`, `parser` and `verbs`. Some authored game behavior lives in those
  six omitted files, and some framework-like objects live in `rarities`.
  Keep both rows visible rather than quietly attributing the entire full
  runtime to the story. The historical ritual in `events.zil` illustrates the
  distinction: `I-IMPS` is defined there, but its literal `QUEUE` lives in
  `verbs.zil`, so it appears as a static target only in the full row.
- `ROOM` and historical `OBJECT` declarations with `(LOC ROOMS)` both count
  as rooms. Every other `OBJECT` counts once as a declaration, including
  actors, scenery, initially hidden or unplaced objects, resources stored
  as objects, staging and parser helpers. This is neither a reachable-map
  count nor the count of independently manipulable inventory items.
  Beyond Zork's templates aren't guaranteed to generate that many unique
  visits in one run. Use the walkthrough and live-coverage tools for a
  reachability question.
- `SYNONYM` and `ADJECTIVE` tokens are taken from both rooms and other
  objects, case-folded. The first number is how many times a word is
  assigned to a declaration; the second is the distinct spelling count
  for that property across the story. Global parser aliases, generated
  vocabulary, short-description strings and prose do not count. A useful
  word can repeat across objects, and a high count does not demonstrate
  that ambiguity resolves correctly.
- Hooks are literal property slots on non-room objects, not distinct
  handlers or implemented verbs. A single dispatcher can sit behind many
  slots; an object can also express dynamic behavior through ACTION, an
  ordinary room callback or the shared base without spelling DESCFCN or
  CONTFCN. Zero in these columns is an invitation to test the relevant
  behavior, not a request to add redundant properties or a new engine API.
- ROUTINE counts plain top-level declarations. I-* is the subset with
  that name prefix, not the total number of active clocks. CB/TGT reports
  unique named QUEUE targets with/without the requirement that the routine
  is defined in the selected files, respectively. ARM is the number of
  sites with a literal target, DYN the sites with a computed target, and
  STOP the syntactic DEQUEUE/DISABLE sites; an automatic expiry does not
  need a stop call. These are references, not proof that a callback will
  run: the classic base may require ENABLE, a name may appear only in a
  cold branch or be rescheduled from itself, and a routine may be shared
  by several scenes. Conversely, M-ENTER phases and command-driven scene
  transitions are not clock targets but are part of story state.

## How to close the gap

All four have 55–61% of the raw room count but only 32–44% of the non-room
declarations. Synonym occurrences are 24–38% of the benchmark, adjectives
26–50%, and named clock callbacks 0–2%. The widest gap is ongoing world
behavior, followed by interactions and naming; adding more corridors first
would do little for either. In particular, Meridian's 410 routines already
exceed the other books' raw totals, but have no clock targets in this
snapshot. It is not four times deeper than Station, nor is Station's one
window equivalent to a mature event system.

| Pass | Planning band per story | What counts as progress |
|---|---|---|
| Build one complete district or chapter | Keep the current playable map; start with 3–5 authored event threads in total, plus the objects that let the player observe and affect them. | At least one process advances offstage, one can be interrupted through a physical object, and one changes later text or available routes. Keep essential clues recoverable. An event thread may use several I-* callbacks, one multiphase callback, or a room transition when turns do not matter. |
| Grow genuinely separate routes | Roughly 90–110 playable rooms and 160–220 genuinely useful objects if the story supports the space; look for vocabulary growth on established objects too. | New districts pay off earlier clues or introduce a different way to use the same system. Alternate visits, optional exits, returning with different inventory, and constraints on actions all have observable effects. Not 20 variants of a filler corridor. |
| Approach Beyond Zork scale | Roughly 110–130 playable locations and 220–310 authored objects is a reasonable *map budget*, not a minimum. Check whether the demonstrated vocabulary and behavior continue to grow across those districts. | The same prop or NPC can matter to multiple scenes. Action combinations and independent processes create new states worth exploring. Don't manufacture 75 I-* names or 1,077 wrappers. Count independent event threads from a checked design inventory and play their state changes. |

A thread inventory should record its starting action or scene, the visible
warning, the player action that changes the outcome, the offstage result,
the stop/handoff rule, and the difference on return. A save while pending
should replay the same consequence. Test the on-time, late, already-resolved
and absent-player branches. A single lasting flag can matter more than ten
timers that only call TELL.

For objects, write type-specific verbs a player would try from the prose,
then cover both direct and indirect roles where appropriate. Try touching,
moving, searching under/behind, placing another object, moving the support
with contents, crossing a surface, and checking it again after the world
changes. Only choose verbs justified by the object. Track wrong target,
different wording, same-noun ambiguity, and removal/revisits. Check whether
the clue survives inventory changes and whether the alternate response helps
the player decide what to try next.

Keep the existing story identities: Meridian benefits from residents and
equipment responding to who gets power; Pocket Weather from a forecast the
player can read, redirect and see arrive; Station from windows announced by
service changes and mechanisms with visible state; Broadcast from testimony
and evidence changing what can be established, not urgent clocks on every
interview. Check a first-read route, one alternate route and at least one
failed intervention or missed observation. Extra nouns only belong on the
page if they give the player a reason to ask or act.

See [source audit](BEYOND-ZORK-SOURCE-AUDIT.md) for event mechanics and
[object audit](BEYOND-ZORK-THINGS.md) for Beyond Zork's source examples.
