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
