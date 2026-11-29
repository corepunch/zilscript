# Four adventures at Beyond Zork scale

The [depth census](BEYOND-ZORK-DEPTH-BASELINE.md) distinguishes declared
rooms and objects from player-visible coverage. The goal is a world a player
can learn: two routes through a district reveal different things, a tool keeps
its identity and history outside its first puzzle, and the cast has priorities
even when the player leaves. Target the original's order of magnitude in room,
object, vocabulary and event coverage, without making its raw routine totals
a writing quota. No new shared framework is required. The planning ranges for future full books are also in the [storywriting skill](../.opencode/skills/storywriting/SKILL.md#size-a-full-beyond-zork-scale-book).

## Current depth against the historical reference

Counts come from `lua5.4 scripts/audit-book-depth.lua`. Object and
routine counts exclude the shared Zork parser for each of our books.
An `I-` name counts a local routine, not a separate story by itself.

| Book | Rooms | Objects | ACTION | DESCFCN | CONTFCN | Synonym assignments | Adjective assignments | Routines | I- |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Beyond Zork story files | 128 | 308 | 287 | 96 | 26 | 1,185 | 492 | 1,077 | 75 |
| Meridian | 111 | 194 | 194 | 3 | 1 | 448 | 277 | 429 | 8 |
| Pocket Weather | 107 | 168 | 164 | 2 | 0 | 475 | 304 | 226 | 11 |
| Station Minus One | 109 | 152 | 150 | 3 | 1 | 461 | 234 | 205 | 6 |
| Last Broadcast | 106 | 178 | 174 | 4 | 2 | 670 | 366 | 244 | 4 |

The map sizes are now close enough to compare pacing. The biggest gap
is not another ring of rooms. It is what players can change *inside*
them, how often that changes familiar places or decisions later, and
whether different ordinary actions elicit different answers. A sturdy
actor or place should hold up on return, not just on its first entrance.
A larger adjective list or extra per-room routine cannot substitute for
that. See the per-book `walkthrough.txt` for one solved route and short
cuts of actual parser play; a cut always starts in its own named room,
never silently after a restore.

## Which story should become larger, and why?

| Book | Next substantial district or sequence | Test it as a player, not a counter |
| --- | --- | --- |
| Blackout at Meridian | Build a city that responds to the clinic-versus-market choice. Give the same stranded crew, mobile power supply and rescue equipment a different home and purpose depending on who was helped first. Let a player send help, leave before it arrives, and meet the consequences later. Keep short, readable noncombat solutions for the opening. | Play the relay through observation, direct action, and a wrong approach. Spend time in the other district before returning. A crew choice should change what people have done, not just change their greeting. Both district orders must reach a complete ending. |
| The Pocket Weather Bureau | Give rain a complete journey: it starts at a recognizable source, can be steered through two neighborhoods, and visibly changes plants, gutters, noises and how Nimbus reacts. Expand along that route first, not by adding a roof tile with a special command in every room. | Follow a sound or wet footprint to a real cause. Stop or redirect the same flow from both sides. Let a child miss the first hint and discover it using a deliberate command. The consequence should be joyful or funny before it is a progress flag. |
| The Station at Minus One | Give the closed station a working service interval. One crew voice and one physical signal pass through differently weighted routes; shutters or switches alter what reaches the next room. Use geographically legible fallbacks, service traces and a way to recover a missed call. | Listen and check the same mechanism from two sides. Leave between calls, later hear or see a trace, and test one trip entirely without the optional window. Neither ending should be gated by an unexplained clock. |
| The Last Broadcast | Expand the broadcast as a physical chain of connected sources and listeners. Filter a recording from live interference by moving or reconfiguring equipment, and let the same witness react to hearing it and to seeing solid proof differently. Preserve the evidentiary distinction between hearing, authentication, travel and guilt. | Listen with no source named; deduce which fixture carries what. Change one boundary (hatch, door or feed) and test the other side. Reach a tempting but wrong conclusion and see which independent check falsifies it. Do not let an optional timed conversation replace evidence. |

## First pass: four connected scenes

This pass improves existing rooms; it does **not** claim map or content
parity. The object counts below are declarations, and the I- column counts
named local clock callbacks, not breadth of plot. Reachability is checked
through the existing walkthroughs. See the frozen baseline and live census
for vocabulary and routine totals.

| Book | Rooms / objects / I- | Player-visible change |
| --- | ---: | --- |
| Blackout at Meridian | 70 / 136 / 1 | Light from an inspection lamp lures the drone away from the lever. The rescue strap and the lamp now make the opening playable without fighting or rolling dice. Back on the bridge, the child from the tram can knock and wait for an answer. Leaving cannot block progress. |
| Pocket Weather | 72 / 115 / 1 | A test drop moves through the garden course while the player walks elsewhere. A wedged bridge and the saucer affect what arrives. A missed drop leaves a trace and can be released again. |
| Station Minus One | 78 / 99 / 1 | Carry the cancelled blue ticket to the date press and lodge both dates in the double ledger. Taking it back reverses the filing, and a filed ticket changes the coda without selecting a berth. No extra clock is required. |
| Last Broadcast | 70 / 124 / 1 | Listen without naming a source. Compare the service hatch open and closed from both sides, and still the chained pen to separate live sounds. The one-shot machinery sound is optional and does not certify evidence. |

## Release gates for each enlargement

- Start with a playable chapter bounded by a remarkable place and a real
  decision. Before adding the next district, make its equipment, people, and
  timing interact with what is already shipped.
- Use the census to spot weak categories, then play them. Compare raw
  declarations and use there as diagnostics, but record separately: unique
  reachable rooms, objects that do something understandable, ordinary
  alternative wording that actually works, and independent event threads.
  A clock callback must have a reason to exist and a test of trigger, stop,
  offstage behavior and recovery; a helper wrapper does not count as a thread.
- Check a complete typed route, companion cards when present, one alternate
  order, attempts with the wrong object, and return or restore at the point
  where the world is changing. Preserve the current endings. If a new room
  neither offers an experiment or choice nor pays off an earlier curiosity,
  cut or combine it before counting it.
- Use 90–110 playable rooms and 160–220 useful objects as the next expansion
  band where the new chapters earn that space. From there compare with
  Beyond Zork again, including breadth of verbs and the density of purposeful
  interactions instead of just walking toward the largest file.

## Playable follow-through: motion and conversations

Counts in this table are reachable rooms / declared objects / objects
with observed custom responses or state changes. The detailed census
and command samples are in [catalog QA](ADVENTURE-CATALOG-QA.md).
These are working chapters, still smaller than Beyond Zork.

| Book | Rooms / declared / exercised | What the player can actually do |
| --- | ---: | --- |
| Meridian | 89 / 163 / 163 | Lift the drip rug, file a coat ticket, ride or call the inspection cradle and recover its chalk, then compare a hard and soft practice bell. Showing it and handing it to someone are different; the hung bell can be tried without unhooking it. |
| Pocket Weather | 87 / 140 / 112 | Look above and below the laundry tile, follow a bead to the drain, ride the wind carriage or reach its docks on foot, and give or borrow a real thimble before fitting it to the speaking tube. |
| Station Minus One | 95 / 130 / 116 | Move heat with the relief sled, see when Calder holds a gate, brace the quiet route, and choose whether a tag's information stays private after Venn has seen it. |
| Last Broadcast | 86 / 148 / 109 | Separate return-line sound from local noise, check the roof sightline from both sides, and help a shore crew repair and issue its last coat without confusing that story with evidence of guilt. |

The next four books also gained playable districts. A second player
tested them without advance solutions and reported concrete friction:
an authored action sometimes fell through to a contradictory default
reply, a named object was not actually in parser scope, and a character
described handling something still installed elsewhere. The fixes
assert the player's real input and the resulting state, not merely
that a routine can be called directly.

## A loader limit, not an adventure size limit

The scale test builds and plays a generated package of **128 ordinary
rooms and 308 fixtures** without adding engine code. It traverses every
declarative exit and examines, picks up, carries and drops a fixture
with an ID above 255. It does not say the real books have those counts;
it proves ordinary objects can be that numerous with the existing map format.

The current Zork-compatible format still encodes a declarative exit's
destination and some small relationship properties as one byte. A room,
door or object named in a room's `GLOBAL` list can hit the ID 255 boundary
even though a normal item can have a larger ID. Load the shared Zork
sources before the book's declarations; in the appropriate role file,
declare rooms and objects referenced by byte fields before ordinary props.
In single-file Zork-style books that means keeping room declarations early
in `dungeon.zil`, not splitting the dungeon. Re-run typed walks and old
command-history replay after rearranging definitions: raw snapshot layouts
are versioned separately. Don't replace ordinary exits with opaque routine
exits to get around an allocation error; the reader shouldn't execute a
side-effectful exit routine just to decide which direction to offer.

The ZIP vocabulary also gives adjectives a byte-sized index. Count
distinct spellings, including the shared parser's words, not individual
assignments. A growing title can reach the limit sooner than Beyond
Zork's extended-format source. Share ordinary adjectives between items
where that is good English, test the exact name used in descriptions,
and keep actual disambiguation rather than inventing suffixes.

The clock has a different ceiling. The shared Zork table has 180 units
in six-unit records: 30 distinct routine registrations in one run.
Disabling a routine stops it but does not release its record. Beyond
Zork's 100-unit table is four units per record, and its DEQUEUE clears
an entry for reuse; its 65 named clock targets were not all active
together. Treat totals in the reference census as authoring observations,
not a reason to register dozens of clocks. Before approaching 30
registrations on any route, test the peak on a real playthrough and
address table reuse explicitly rather than silently relying on it.

## A third comparison: reachability is not visibility

The next district pass checked that visible, reachable and held were
different states without making a missed chance irreversible. Meridian's
pennant reaches a dry basket even unattended; it can still signal a
real crossing. Pocket's brass hook moves between accessible landings and
then releases an earlier kite bridle. The Station float is the same key
at either reachable end of its channel and still changes an old pipe's
echo. Broadcast's board can end up below the warehouse or be laid on a
real gap; the mystery is still solved through its original evidence.
The older endings were deliberately re-played rather than inferred.

Related behavior in the next four is not always a clock: a child in
Borrowed waits for a blank tag to be offered publicly or withdrawn, and
Bell's child can answer a muted tapping block from across the hollow.
The Museum's transfer cylinder and Ebb's cork both travel, but their
destination is deliberately recoverable and the old scene, not the mere
recovery, supplies the meaning.

## Give existing scenes more room to breathe

- Meridian's choice is now something a player can follow through three
  existing places: the deckhand walks from quay to fork to the selected
  district. Joining her is optional, arrival can be missed, and the two
  rescue routes both finish without touching a score or rolling a die.
- Pocket's pill bug first hides, then chooses shade before coming back
  to the original garden. Pip recognizes how the player made room for
  it, instead of awarding anything for catching it.
- Station extends Nella's old copper-pipe voice into an actual meeting.
  A wave and a spoken goodbye are materially different ways through
  the pane, neither chooses a berth, and both old endings honor them.
- The cup in Broadcast can be offered as something ordinary rather than
  shown as an exhibit. Ruth can accept the visit and Edith can make a
  place for her without changing a single piece of the case.

## Physical scope: the cot, bogie, and relief grille

Beyond Zork's trench can show one thing, let you put in another, and
still prevent reaching something inside while the horse lies across it.
Ordinary Zork dispatch already offers a container hook. Use it for that
distinction rather than replacing examination or printing a warning
after an unrelated action has succeeded.

- Meridian's cot literally occupies the hatch and can carry the player;
  rolling it back reverses the block, and taking the wheel through
  another verb cannot bypass it. A real door joins the river route only
  after the relay releases the ordinary stairs. In this test, southeast
  also exposed an engine bug: a direction property number equaled the
  pronoun object ID. Now movement bypasses object pronoun substitution;
  directions and pronouns both have ordinary native tests.
- The Station's original wagon lowers and raises a drawbar with a real
  sling. Its cloth can be seen first, carried later, and handed to Venn
  without changing evidence or the berth.
- In Broadcast, a package visible behind a grille belongs to the store on
  the other side. Two physical routes reach it. Bess and Len want
  different things from the same parcel, and the player can choose what
  to carry through the relief shelter without changing the case.
- Pocket's working kitchen and stitching room can use the same warm air.
  Their tasks overlap without advancing each other for free. The fork
  can favor either or share; the player can read the actual results in
  both old rooms.

The [current parser census](ADVENTURE-CATALOG-QA.md) distinguishes
declared objects from those exercised with custom responses. Room counts
are approaching the reference; density of independent processes and
alternate verbs still has more headroom than map size.
