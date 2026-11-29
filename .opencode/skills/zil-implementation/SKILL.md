---
name: zil-implementation
description: Implement game logic in ZIL with clean dungeon.zil / actions.zil split, clock daemons, and the critical rules that prevent compilation and gameplay bugs
---

Implement game logic in ZIL with clean split between world data and routines.

## Inputs
- The book entry and the scene to implement; consult existing design/state notes as needed.

## Required Actions
1. Implement `dungeon.zil` for rooms, objects, and declarative world data.
2. Implement `actions.zil` for routines, daemon/clock behavior, and `GO`.
3. Implement an executable walkthrough entry.
4. Use the engine include chain consistently.
5. Apply advanced ZIL patterns where needed (GLOBAL objects, PSEUDO, FDESC/LDESC, PER exits, dynamic descriptions, transformations, daemons).
6. Implement one playable vertical slice at a time. After each room, object, puzzle, or NPC interaction, play its exact transcript through `llm.lua` before adding the next slice.
7. Grow a parser-driven walkthrough test alongside implementation.

For a narrow edit, use the applicable checks below. This reference does not require rebuilding the entire book.

## Outputs
- `dungeon.zil`
- `actions.zil`
- `walkthrough.zil`
- Parser-driven walkthrough test under `tests/`

## Acceptance Checks
- Parser/object/room routines compile and run.
- Puzzle state changes are explicit and traceable.
- Dynamic text and clock events are deterministic enough to test.
- Exact transcript noun phrases parse before and after a save/reload boundary.
- Each completed slice is reachable from a fresh game.

## Critical Implementation Rules

### 0. Never redefine V-LOOK or standard SYNTAX
Keep one `dungeon.zil` for rooms and objects, with comment headings for regions. Keep action and character routines in code files.

Books load the Zork files directly. Check `zork/syntax.zil` and
`zork/extra-syntax.zil` for standard SYNTAX before adding a form.

### 0a. Make parser vocabulary explicit
Object IDs and `DESC` strings are not automatically usable nouns. Every player-reachable object needs explicit SYNONYM and ADJECTIVE entries. Include the
size, color, material and condition words taught by EXAMINE/action responses,
plus ordinary alternate names and singular/plural nouns, at original Zork's
vocabulary density. `RING SMALL BELL` must work when the bell is called small.
Follow "Object vocabulary is a prose contract" in `docs/WRITING_ADVENTURES.md`
and run `make test-book-vocabulary`.

**Probe words with more than one job.** When a noun or modifier overlaps a
verb or a verb synonym (including a shared six-character prefix), play a
literal command for each meaning in the full book. Assert the intended object
and effect, not just nonempty output. For example, `TURN HAND PUMP` must raise
the ramp, while `HAND COPPER COIL TO MAGNETO` must reach the same GIVE action
as `GIVE COPPER COIL TO MAGNETO`. Keep both meanings in a regression; don't
rename an object or remove useful vocabulary to hide a dictionary collision.
If a verb needs a separate input alias, prefer a position-scoped alias
(`VOC-EXACT-FIRST` for the first word of the input) over rewriting the word in
every position. See the [authoring guide](../../../docs/WRITING_ADVENTURES.md#object-vocabulary-is-a-prose-contract).

### 0b. Make containers reveal reachable contents
A printed "open" response is not enough. The world model must change — set `OPENBIT`, move contents inside.

### 0c. Guard one-time story progress
If TAKE, READ, and EXAMINE can all reveal a clue, route them through one guarded transition.

### 0d. Implement ASK/TELL topics for this substrate
`ASK ACTOR ABOUT TOPIC` and `TELL ACTOR ABOUT TOPIC` both reach the actor with `PRSA = V?TELL`. Test `<VERB? TELL>` and inspect `PRSI`.

### 0e. Never redispatch the same action from its default verb routine
`PERFORM` already dispatches. A default routine must produce the fallback, not call PERFORM again.

### 0f. Audit parser registration separately from action routines
A `V-USE` routine does not make the typed verb parse. Add SYNTAX declarations for genuinely new verbs.

### 0g. Keep puzzle instructions, implementation, and tests identical
For every ordered puzzle, maintain one canonical sequence and copy it exactly into clues, hints, and walkthrough.

### 0h. Treat titles as modifiers in multiword NPC names
Put the head noun in SYNONYM and titles in ADJECTIVE.

### 0i. Represent physical world state with objects, not flag-only scenery
Doors, windows, drawers, switches, ropes, vehicles, gates, and containers must be real objects.

### 0m. Prefer real OBJECTs over PSEUDO for scenery nouns
Every concrete noun in prose must resolve through the parser. The most robust way is a real `OBJECT` with `(FLAGS NDESCBIT ...)` — this makes the noun parseable without adding clutter to the automatic room listing. Give scenery `OBJECT`s generous `SYNONYM` and `ADJECTIVE` coverage, and an `ACTION` routine covering `EXAMINE` plus any verbs the prose implies (e.g. `RUB`, `SIT`, `SMELL`, `LISTEN`, `READ`).

Use `PSEUDO` only for trivial one-word scenery where the handler does nothing beyond `EXAMINE` and the word would never need synonyms, adjectives, or state (e.g. "ASHES" → "Cold grey ashes."). Reserve `PSEUDO` for words that would be confusing as standalone `OBJECT` names (atmospheric debris, abstract stains, minor surface details). For any scenery noun a player might ask about with a compound phrase ("rusty iron bars"), prefer a real `OBJECT` — PSEUDO handlers cannot match multi-word descriptions natively and require fragile `VOC-EXACT` wiring.

`NDESCBIT` suppresses automatic LDESC listing without hiding the object from the parser. This is the correct pattern for scenery: a parseable noun that does not occupy a room-listing line.

### 0n. Hidden things start INVISIBLE; unseen contents start closed
An object hidden among, under or behind something gets `(FLAGS ... INVISIBLE)`
and stays in the room; the hiding place's `ACTION` clears the flag on
`EXAMINE`/`SEARCH`/`LOOK-INSIDE`/`LOOK-UNDER`/`MOVE` while the object is still
there, calls `THIS-IS-IT`, and prints the find. A container whose
contents a glance would not take in has no `OPENBIT`; examining or searching
it sets `OPENBIT` and `TOUCHBIT` (Blackwood's `UNCOVER`). Guard every hint
("Something glints…") with the same `INVISIBLE`-and-location test. Companion
choices and walkthroughs search before they take. Add the assertions of
`test/test-prose-reveal.zil` for each hidden thing.

### 0j. Object ACTION routines must fall through for unhandled verbs
An object `ACTION` routine is a selective override, not a blanket handler. Return true only inside a branch that actually handles the current verb. Never put an unconditional trailing `<RTRUE>` after the routine's `<COND>`: it swallows substrate defaults such as TAKE, DROP, OPEN, CLOSE, LOOK-IN, and SEARCH and can produce silent no-ops. Let unmatched verbs return false so the default verb routine runs. After adding or editing an object action, smoke-test at least EXAMINE plus every applicable generic operation (TAKE/DROP for portable objects; OPEN/CLOSE/LOOK-IN for containers).

### 0k. Parser reachability is a four-part contract
An authored handler is reachable only when vocabulary, syntax, scope, and flags all agree. Before relying on an object-specific branch, verify:
- every concrete noun used in prose is in the object's `SYNONYM` list;
- the standard syntax accepts the intended wording and dispatches the action name tested by the object handler. Trace the exact mapping in `zork/syntax.zil`: bare `CLIMB OBJECT` dispatches `V-CLIMB-FOO`, while `CLIMB UP OBJECT` dispatches `V-CLIMB-UP`, so a handler supporting both must test `CLIMB-FOO` and `CLIMB-UP`. Adding `CLIMBBIT` alone does not make `CLIMB-FOO` match a branch that only tests `CLIMB` or `CLIMB-UP`; `FIND` flags guide implicit-object resolution, not action matching for an explicit noun;
- the object is actually in the room, inventory, containment tree, or room `GLOBAL` list where the command is issued;
- conversation topic objects used as `PRSI` are in scope in every room where the NPC can be asked or told about them.

### 0l. Keep prose, topology, and object placement mechanically consistent
Every direction promised by room prose must exist as an exit in that room and lead where the prose claims. Every fixture named as present must be in scope from that room. Audit both sides of every intended two-way connection, and re-check objects mentioned by dynamic room descriptions after moving them.

### 1. Assign one visible description owner
Use a hybrid object model:
- portable, surprising, and focal objects normally own their automatic `FDESC`/`LDESC`/`DESCFCN`;
- permanent architectural scenery and spatial relationships may be described by room `LDESC`/`M-LOOK`, with real, GLOBAL, or PSEUDO objects using `NDESCBIT` for parser affordance;
- stateful prose belongs to one dynamic room action or object `DESCFCN`.

Do not repeat the same facts through room prose and an automatic object description. Do not put `NDESCBIT` on an object whose `FDESC` is expected to replace text removed from the room. A named noun must parse even when its description is room-owned.

On this substrate, untouched objects with `FDESC` are printed directly by `PRINT-CONT` before `DESCFCN` is consulted. For a stateful object whose automatic listing is owned by `DESCFCN`, omit `FDESC`; otherwise the static discovery text shadows the dynamic routine until the object gains `TOUCHBIT`.

### 2. Every `<TELL>` must close with `>` before the next form
Missing `>` is the most common and hardest-to-spot bug.

### 3. Define `ROUTINE GO ()` in actions.zil
The game entry point must exist. Set up HERE, `<SETG VERBOSE T>`, LIT, WINNER, PLAYER, call V-LOOK, call MAIN-LOOP.
VERBOSE is not optional. The substrate starts in Infocom's BRIEF mode, where a
revisited room prints only its name. Readers show that name as a heading, so
returning to a room shows no text at all. `make lint-zil` fails without it.

Deaths use `JIGS-UP`, which ends the story through `FINISH` (score, then
RESTART/RESTORE/QUIT). Never advertise a death that no command can reach; test
each one and expect the FINISH prompt.

### 4. Custom SYNTAX uses `= V-ROUTINE`
Only add the narrow missing grammatical form needed by this book. Search `zork/syntax.zil` and `zork/extra-syntax.zil`; exercise overlapping forms and wrong targets so existing inputs still work.

### 5. Bracket balance: every `<` needs a matching `>`

### 8. Custom V-GO direction handlers must mirror every conditional exit
Every conditional exit declared on a room must be replicated inside the matching V-GO routine.

### 9. NPCs and named objects need generous, overlap-tested vocabulary
Give every NPC role-based synonyms, title adjectives, and ARTICLEBIT.

### 10. No two objects in overlapping scope may share a DESC
Give every object a unique DESC text and distinct ADJECTIVE.

### 11. Dynamic room descriptions must faithfully reflect object state

This includes geography and scope: a described eastward route needs an east exit, and a described staircase, container, or other fixture must resolve in that room. After every state change, audit both the room-owned text and automatic object listing for stale or contradictory descriptions.

### 12. NPC-given items must not be freely TAKE-able before the NPC offers them

### 13. Pronoun resolution with THIS-IS-IT
When a response introduces a new salient referent, preserve or set the appropriate pronoun and test the very next command. Mentioning background scenery should not steal the referent.

### 14. Autonomous NPC movement with clock daemons

### 15. Mechanical stateful clock daemons
Every mechanical clock daemon must have visible feedback at each stage threshold and interact with EXAMINE on relevant objects.

### 16. No duplicate portable objects across the world
Each portable item type (knife, key, rope, etc.) must exist as exactly one object instance. Do not implement functionally identical items in multiple locations (e.g. a knife in the kitchen drawer AND a knife in the workshop). If a puzzle requires an item, place it in one reachable location. If the same item type appears in multiple rooms for worldbuilding, either (a) make them distinct objects with different `DESC`, states, and puzzle roles, or (b) use scenery with `NDESCBIT` for non-interactive duplicates and document why only one is interactive.

## Reference Sources

- [Beyond Zork: things that behave like things](../../../docs/BEYOND-ZORK-THINGS.md) for tested book-local patterns with physical props, operand roles, dynamic listing and reversible placement. Its hook table distinguishes `ACTION`, `DESCFCN`, and our direct-object `CONTFCN` (no Beyond Zork `M-CONT` argument).
- `skills/source_zil_text_adventure_agents.md`: section 4
- `skills/source_writing_adventures.md`: Game Structure, ZIL Syntax Reference, Advanced Techniques, Complete Example
