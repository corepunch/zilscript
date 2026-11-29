# Expanded catalog: playtest evidence

All 15 stories use the existing Zork parser. Meridian splits world sources
by Beyond Zork role; the other books use `dungeon.zil` and `actions.zil`.
See the [book architecture navigator](BOOK-NAVIGATOR.md) for where those
story maps and routines live. Imported Infocom titles are not edited here.

We used Zork I's geographically linked rooms, named physical obstructions
and tool reuse; Beyond Zork's environmental alternatives; Planetfall's
working machinery; and Lurking Horror's contrast between ordinary details
and pressure. These are design references, not borrowed dialogue or maps.
The existing short route is still valid in each book. Most new areas have
optional payoffs: keys to shortcuts, alternative evidence, different
feedback in a recurring location, or an earned ending beat.

## Measured in play

Room counts exclude pre-game character select. An object is counted as
*exercised* when a walkthrough's parsed command reaches a custom success
or feedback response from its ACTION, or measurably changes the object's
location, wear, open or on state. Setup cards and the player are excluded.
Candidates and ordinary parser matches alone are not credited. This is a
coverage measurement, not an assertion that every command is interesting.

| Book | Playable rooms reached | Objects exercised | Exercised with 2+ verbs | Player transcript | Editor's notes |
| --- | ---: | ---: | ---: | --- | --- |
| `bell-grew-leaves` | 84/84 | 98 | 87 | [walkthrough.txt](../books/bell-grew-leaves/walkthrough.txt) | [Notes](../books/bell-grew-leaves/FIELD-ROUTES.md) |
| `blackout-at-meridian` | 111/111 | 194 | 117 | [walkthrough.txt](../books/blackout-at-meridian/walkthrough.txt) | [Notes](../books/blackout-at-meridian/ARTISTIC-REVIEW.md) |
| `blackwood-horror` | 79/79 | 115 | 65 | [walkthrough.txt](../books/blackwood-horror/walkthrough.txt) | [Notes](../books/blackwood-horror/EXPANSION.md) |
| `borrowed-tomorrows` | 79/79 | 92 | 81 | [walkthrough.txt](../books/borrowed-tomorrows/walkthrough.txt) | [Notes](../books/borrowed-tomorrows/DESIGN.md) |
| `house-of-the-ebb` | 80/80 | 90 | 75 | [walkthrough.txt](../books/house-of-the-ebb/walkthrough.txt) | [Notes](../books/house-of-the-ebb/ARTISTIC-REVIEW.md) |
| `last-broadcast` | 106/106 | 137 | 121 | [walkthrough.txt](../books/last-broadcast/walkthrough.txt) | [Notes](../books/last-broadcast/DESIGN.md) |
| `last-door-of-battleworld` | 76/76 | 101 | 63 | [walkthrough.txt](../books/last-door-of-battleworld/walkthrough.txt) | [Notes](../books/last-door-of-battleworld/ARTISTIC-REVIEW.md) |
| `limehouse-killings` | 82/82 | 113 | 87 | [walkthrough.txt](../books/limehouse-killings/walkthrough.txt) | [Notes](../books/limehouse-killings/EXPANSION.md) |
| `museum-unsent-signals` | 80/80 | 90 | 78 | [walkthrough.txt](../books/museum-unsent-signals/walkthrough.txt) | [Notes](../books/museum-unsent-signals/DESIGN.md) |
| `pocket-weather` | 107/107 | 141 | 115 | [walkthrough.txt](../books/pocket-weather/walkthrough.txt) | [Notes](../books/pocket-weather/FIELD-ROUTES.md) |
| `silent-vector` | 78/78 | 86 | 76 | [walkthrough.txt](../books/silent-vector/walkthrough.txt) | [Notes](../books/silent-vector/DESIGN.md) |
| `station-minus-one` | 109/109 | 137 | 108 | [walkthrough.txt](../books/station-minus-one/walkthrough.txt) | [Notes](../books/station-minus-one/DESIGN.md) |
| `the-midnight-ledger` | 76/76 | 98 | 81 | [walkthrough.txt](../books/the-midnight-ledger/walkthrough.txt) | [Notes](../books/the-midnight-ledger/ARTISTIC-REVIEW.md) |
| `the-water-that-answers` | 81/81 | 84 | 77 | [walkthrough.txt](../books/the-water-that-answers/walkthrough.txt) | [Notes](../books/the-water-that-answers/EXPANSION.md) |
| `wondertown` | 79/79 | 114 | 96 | [walkthrough.txt](../books/wondertown/walkthrough.txt) | [Notes](../books/wondertown/FIELD-ROUTES.md) |

## What we tried to break

- Ran the old typed and numbered-choice routes as well as each new district.
  New walkthroughs exercise a wrong tool, premature actions, repeats,
  available and blocked exits, return trips, and alternate puzzle paths.
- Replayed pre-expansion command checkpoints for all 15 books. Expanded
  memory layouts reject incompatible raw VM dumps; replays still work.
  No save artifacts are included in books or archives.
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

For a single book, run `lua5.4 scripts/trace-book-walkthroughs.lua <book> --require-70`.
The strict trace uses the book's Lua walkthroughs and fails if any playable
room is unvisited or fewer than 70 objects are exercised.

The plain-text transcripts show one complete typed route and one short visit to
each playable room. Regenerate them with `python3 scripts/regenerate-walkthroughs.py`.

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
