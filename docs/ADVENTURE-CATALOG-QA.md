# Adventure catalog: playtest evidence

All 15 stories use the existing Zork parser. Meridian splits world sources
by Beyond Zork role; the other books use `dungeon.zil` and `actions.zil`.
See the [book architecture navigator](BOOK-NAVIGATOR.md) for where those
story maps and routines live. Imported Infocom titles are not edited here.

We used Zork I's geographically linked rooms, named physical obstructions
and tool reuse; Beyond Zork's environmental alternatives; Planetfall's
working machinery; and Lurking Horror's contrast between ordinary details
and pressure. These are design references, not borrowed dialogue or maps.
The books now use compact maps with connected routes and retained puzzle
payoffs. Counts below come from the playable rooms and objects in those maps.

## Measured in play

Room counts exclude pre-game character select. The parsed column counts
distinct objects reached by a parsed command. An object is *exercised* when a
walkthrough reaches its custom success or feedback response, or measurably
changes its location, wear, open or on state. Setup cards and the player are
excluded. Ordinary parser matches alone are not credited.

| Book | Playable rooms reached | Objects parsed | Objects exercised | Exercised with 2+ verbs | Player transcript | Editor's notes |
| --- | ---: | ---: | ---: | ---: | --- | --- |
| `bell-grew-leaves` | 17/17 | 27 | 26 | 18 | [walkthrough.txt](../books/bell-grew-leaves/walkthrough.txt) | [Notes](../books/bell-grew-leaves/FIELD-ROUTES.md) |
| `blackout-at-meridian` | 27/27 | 68 | 67 | 28 | [walkthrough.txt](../books/blackout-at-meridian/walkthrough.txt) | [Notes](../books/blackout-at-meridian/ARTISTIC-REVIEW.md) |
| `blackwood-horror` | 23/23 | 51 | 50 | 16 | [walkthrough.txt](../books/blackwood-horror/walkthrough.txt) | [Notes](../books/blackwood-horror/EXPANSION.md) |
| `borrowed-tomorrows` | 19/19 | 27 | 26 | 13 | [walkthrough.txt](../books/borrowed-tomorrows/walkthrough.txt) | [Notes](../books/borrowed-tomorrows/DESIGN.md) |
| `house-of-the-ebb` | 12/12 | 16 | 15 | 6 | [walkthrough.txt](../books/house-of-the-ebb/walkthrough.txt) | [Notes](../books/house-of-the-ebb/ARTISTIC-REVIEW.md) |
| `last-broadcast` | 20/20 | 45 | 35 | 20 | [walkthrough.txt](../books/last-broadcast/walkthrough.txt) | [Notes](../books/last-broadcast/DESIGN.md) |
| `last-door-of-battleworld` | 25/25 | 40 | 40 | 16 | [walkthrough.txt](../books/last-door-of-battleworld/walkthrough.txt) | [Notes](../books/last-door-of-battleworld/ARTISTIC-REVIEW.md) |
| `limehouse-killings` | 12/12 | 49 | 42 | 16 | [walkthrough.txt](../books/limehouse-killings/walkthrough.txt) | [Notes](../books/limehouse-killings/EXPANSION.md) |
| `museum-unsent-signals` | 16/16 | 24 | 22 | 10 | [walkthrough.txt](../books/museum-unsent-signals/walkthrough.txt) | [Notes](../books/museum-unsent-signals/DESIGN.md) |
| `pocket-weather` | 20/20 | 34 | 32 | 19 | [walkthrough.txt](../books/pocket-weather/walkthrough.txt) | [Notes](../books/pocket-weather/FIELD-ROUTES.md) |
| `silent-vector` | 14/14 | 21 | 19 | 13 | [walkthrough.txt](../books/silent-vector/walkthrough.txt) | [Notes](../books/silent-vector/DESIGN.md) |
| `station-minus-one` | 27/27 | 30 | 28 | 14 | [walkthrough.txt](../books/station-minus-one/walkthrough.txt) | [Notes](../books/station-minus-one/DESIGN.md) |
| `the-midnight-ledger` | 7/7 | 25 | 24 | 12 | [walkthrough.txt](../books/the-midnight-ledger/walkthrough.txt) | [Notes](../books/the-midnight-ledger/ARTISTIC-REVIEW.md) |
| `the-water-that-answers` | 19/19 | 21 | 21 | 5 | [walkthrough.txt](../books/the-water-that-answers/walkthrough.txt) | [Notes](../books/the-water-that-answers/EXPANSION.md) |
| `wondertown` | 20/20 | 53 | 52 | 35 | [walkthrough.txt](../books/wondertown/walkthrough.txt) | [Notes](../books/wondertown/FIELD-ROUTES.md) |

## What we tried to break

- Ran typed routes and retained district walkthroughs. They exercise wrong
  tools, premature actions, repeats, return trips and alternate puzzle paths.
- Round-tripped saves in stories that exercise saving. No save artifacts or
  legacy-save compatibility code are included in books or archives.
- Built, extracted and started each ZIP independently and ran LOOK. Ran
  vocabulary and common-verb sweeps against the real parser.
- Read the new branches as a player as well as reviewing source. Examples
  caught on editorial passes: a flooded crossing still described as blocked
  after draining; a readable notice that only accepted EXAMINE; a clue that
  named a bail the parser did not recognize; a shutter that reset in room
  prose; and a listening command that returned a blank line. These now have
  matching live responses. Review notes distinguish author play and spot
  checks from a full blind playtest with an outside audience, not run here.

## Rerun

```sh
make test-book-scale
make test-book-expansion-coverage
make test-pure-zil lint-zil
```

For a single book, run `lua5.4 scripts/trace-book-walkthroughs.lua <book> --require-scale`.
The strict trace uses the book's Lua walkthroughs and fails if any playable
room is unvisited or its per-title parser, interaction or multi-verb floors are missed.
`make test-book-scale` checks each compact room/object inventory and EN/DE ID parity.

The plain-text transcripts show a complete typed route and separate room
samples. Regenerate them with `python3 scripts/regenerate-walkthroughs.py`.
Update the title's measured floor in `scripts/trace-book-walkthroughs.lua`
after a map or walkthrough changes.

## Beyond Zork expansion: how we tested it

The original reference was a live playtest, not just a source audit:
rug surface and stashing, the bandits' talk, the moving Skyway, the
cook's interruption, the wharf's drifting object and overlapping
actors at Quicksand. See the [observed commands and limits](BEYOND-ZORK-RUSTY-LANTERN-PLAYTEST.md).

Two independent test agents tried commands from the public descriptions of the four
largest books before consulting the new source. The resulting checks use
their literal input: Pocket's `PUT WEATHER CARD ON STOVE` no longer chooses
flour, an authored `DIG CHANNEL WITH SPOON` no longer falls through, and
Station's bare `LISTEN` at Second Shift Window is not an empty turn.
Broadcast's `OPEN FLAP; LISTEN TO PORT` agrees with its actual open state and
the tied boat hook explains why it stays put. Meridian's `ASK BOY ABOUT
TRAM` resolves to the distant tram, not a choice of inaccessible trams.
There are also direct and implicit handling checks on the cot and hatch,
including `TAKE ALL`, one-way brake motion, and the two diagonal directions
whose numeric properties formerly collided with object pronouns.

Package replays cover all eight ZIPs in separate unpacked directories
without historical source files. The Elsewhere headless controller also
replayed real command histories from earlier checkpoints: a hoist
in flight and carrying real objects, two live jobs drawing heat from
the same loft, and a raised drawbar retaining its sling. Old raw VM
snapshots are not interchangeable across object layouts; these checks
used recorded commands and asserted the resulting objects, room and
next effects. Native Apple rendering was not part of this pass.

A genuine old history replay is distinct from loading a raw memory
snapshot. Likewise, explicit reversible actions and SAVE/RESTORE were
tested; do not advertise a general UNDO command for these books.

At Bell's Ash Bakehouse, the same old valid history still opens at
the old room and the newly valid westward command can be chosen
afterwards. An old history that also recorded blocked attempts to the
west can now follow those attempts into the new rooms. That is a
property of replaying the input into an expanded map, not proof that
all historical raw state is preserved. Through the actual Elsewhere
controller, the native south completion at Borrowed's Appeals Seat
and the west completion at Ember Shelf both enter the new area. No
new legacy numbered menus are needed for those input completions.

## 2026-12-12: world state and parser audit

The review covered all 16 source books in both languages, including the three
development-only titles. The iPhone release remains the existing 13 originals
in English and German. Imported Zork stories were reference and regression
tests, not added to the release.

- Keep one physical object where a player expects one. Meridian uses the same
  tram across viewpoints, Limehouse uses one study window and keeps conversation
  topics separate from people and evidence, and furniture no longer advertises
  objects that are actually inside a closed container.
- Time and room state now matter where they have a purpose: optional scenes
  react to the world, clues persist long enough to act on, and repeat actions
  cannot manufacture rewards. Existing deliberate look-alikes, such as the two
  clocks in Wondertown, read as separate things.
- Verify story endings and next actions, not just text. Added walkthroughs cover
  repaired optional routes, reachable maximum scores and a previously
  unreachable rescue. German exit phrases use the same underlying exits as the
  direction keys. A parser refusal is normal; a runtime exception must not
  replace a valid autosave.
- The catalogue stress test now covers both languages. It catches duplicate room
  or object declarations, repeat identities in exposed scope, non-UTF-8 or
  empty command responses, and state changes caused by read-only choice queries.
  The reader test separately cold-resumes checkpoints for all 26 release editions.

Run `make test-pure-zil test-german-walkthroughs lint-zil`, plus the host
`tests/adventure_arena_*.test.lua` tests before signing. These are authored and
adversarial regression tests, not evidence that no other route has bugs or that
the writing is objectively equivalent to Zork. Older command logs can replay
differently where a map changed: the previously removed German oilskin detour
in The Last Broadcast differs from the release-era source, while the retained
main path still reaches the intended accusation.
