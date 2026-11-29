# Beyond Zork: a live playtest in the Rusty Lantern

Played the [release 57 story file listed by IFDB](https://ifdb.org/viewgame?id=9h6o1charof548ii)
in [Frotz](https://davidgriffith.gitlab.io/frotz/), using seed 23 and the first
preset. This is the commercial build's behavior, not an attempt to run the
vendored development snapshot through ZILScript. No story binary was added
to this repository.

## Actual sequence and observations

From Hilltop go **E**, **S**, **OPEN DOOR**, **W**. These commands put the
player in the Rusty Lantern. The following description is paraphrased;
only parser inputs are reproduced.

| Input | What actually happened |
| --- | --- |
| `EXAMINE RUG` | It was old and threadbare. The general room description did not disclose the static effect. |
| `WALK ACROSS RUG` | The game accepted the ordinary phrase, reported walking across it, and described a physical charge. The player was still in the pub. |
| `LOOK UNDER RUG` | Nothing was underneath yet. Looking did not move the player onto it or repeat the tactile effect. |
| `RUB RUG` | The player used a hand and felt the surface; the charge reacted again. A nearby bandit happened to jeer on the same turn. |
| `SMELL RUG` | A short disgusted response made a plausible action worth trying without progress or a numerical reward. |
| `STAND ON RUG` | The location changed to show what the player was standing on. In the same turn the player overheard a word about a helmet. |
| `LOOK`, then `GET OFF RUG` | The location first still named the rug; stepping off restored the room. The static feeling and bandit commentary followed the action rather than replacing it. |
| `LISTEN`, `WAIT`, `WAIT`, `WAIT` | The room's ordinary noise remained distinct from the gossip. Later waits exposed a piece of geographic information. |
| Attempt to leave; then go **W** to the kitchen and `LISTEN TO BANDITS` | An attempted exit triggered a separate dagger incident without moving me outside; the next west did reach the kitchen. There I couldn't hear the bandits. The cook had a separate ambient response. |

The earlier [source analysis](BEYOND-ZORK-THINGS.md) explains the rug's
extra placement and containment rules. The playtest above is specifically
about what was run, rather than treating all the branches in the source as
verified historical output.

## Transfer without copying the rug puzzle

- A spatial verb can be a real affordance without a new room transition.
  Inspecting, resting something on the surface, moving the surface, and
  getting at the layer below should answer different questions.
- A short, specific response can be enough for a nongating experiment.
  A second state that reacts to where the real object is is worth more
  than renaming the same joke ten times.
- Audible activity can arrive after an ordinary successful command. Keep
  the command's own result legible. Name the people and what they are
  doing; let the player leave, return, or find a durable clue another way.
- Don't count every line of incidental speech as a conversation or add
  statistics just to make a physical difference. Water, motion, light,
  delay, distance and sound are playable state on their own.

A second run tested the layers using the dagger left in the wall by that
exit incident. `PUT DAGGER UNDER RUG` made it absent from `LOOK ON RUG`
and present to `LOOK UNDER RUG`. From on top, `SEARCH RUG` felt something
beneath rather than producing a full view. After stepping off, the same
item could go onto the rug and appear as surface contents. The test
connects the two incidents through an actual movable object without
claiming that the rug triggers the bandits.

## The same release at the Skyway

I also crossed the moor and rode the Skyway in the same release. The seeded
route from Hilltop was **E, S, S, S, W, SE, S, S, SW, W, W**; a different map
seed may need different directions inside the moor. At the dock, waiting
changed which physical state of the gondola was available. Once I boarded,
the scenery advanced whether I used `WAIT`, repeated `BOARD GONDOLA`, or
looked. The conductor responded to what was actually in view, while
passengers interrupted from time to time. `TALK TO CONDUCTOR` returned a
busy refusal instead of advancing to the next scripted speech.

It is a reference for a moving process, not a dialogue tree. Movement
changes which opening or platform is reachable. An announcement can show
when that happens, but it shouldn't be the only way to tell.

## The cook notices the same object you do

On a fresh run at seed 23, I went west from the pub twice: the first attempt
triggered the dagger, and the second reached the kitchen. `EXAMINE ONION`
described the object and prompted the cook to talk about it in the same
update. His response to `ASK COOK ABOUT CELLAR` explained why he didn't go
down himself; `ASK COOK FOR ONION` did not grant it, and `ASK COOK ABOUT
COOK` gave his name. Trying to leave east brought a one-time interruption
about retrieving a bottle. After that, asking about the bottle, trying to
take the onion, and opening the cellar door gave separate responses. I
verified this opening and the departure interruption, not the entire trade.

The scene does not require a list of conversation options. The important
object can be discovered by looking at the room, and either handling it or
talking about it gives the character something specific to notice. Topics
can clarify motives without transferring anything. In our books, SHOW and
GIVE should stay distinguishable: a person may recognize an item without
taking it. Each missed announcement needs a person you can ask, a clue you
can find, or a route that remains open; don't copy the interruption as a
mandatory dialogue gate.

## The wharf: seeing an object before getting it

From Hilltop, **E, E** reaches the wharf. I looked at the sailor and
stayed long enough to see a piece of driftwood. In one run I took the
wood as it was beginning to float away; the sailor identified it
afterwards, and inventory used that new name. In a fresh run, I waited
through the visible warning and departure. It was no longer in scope,
even when I left west and came back. Source `I-SHILL` confirms that the
timer moves the actual object out of reach even without an audience.

For our games: make the limit perceptible *before* it bites. If it
moves, the room, the item's own action, and the next room should agree
about where it went. When a story isn't designed around irreversible
choices, let the missed thing come ashore somewhere reachable. Test
taking it early and recovering it later; both routes should get the
same object, not a copy. Let an actor react to what it is or what it can
do, not to a hidden flag unrelated to how the player obtained it.

## The jungle: not everyone is waiting for the player

On the same seeded Skyway ride, I waited until the car was level with a
maintenance platform, got out there and climbed down. The last two
directions to Quicksand from the tower base were **SE, S**. A baby was
already stuck; its mother was looking at it, and a crocodile pursued
the player from another room. `EXAMINE MOTHER` returned a specific
reaction; `TALK TO MOTHER` did not make her a conversational character.
`TAKE BABY` failed because it was out of reach. On ordinary turns the
mother called and it answered while the crocodile acted independently.
I verified the approach and these responses, not the full rescue.

The mother and child aren't two vendors for the player to query.
They share a problem and react to each other; the player's arrival
doesn't create it. For a co-play story, overlapping activity can be
gentle (a crew leaving while a child watches, or an animal choosing
where it feels safe). Don't copy hit points or the unrelated death risk
just to motivate an NPC.
