# Bridge Warning / Bus retten

A storm has taken out the valley radio station and washed out a bridge. A
bus is approaching. The player gets the station back on air, then chooses
how to warn the driver. Target audience is ages 13 and up.

## Playable map

| Area | Rooms | What changes while you play |
| --- | --- | --- |
| Approach | Gatehouse, Tool Store, Wall Path, Footbridge, Lookout | Hear Mina at the gate and Ivo at the lookout. Carry the crank to the sluice, take the wedge, or use the signal card and handlamp to coordinate with the road crew. |
| Station | Station Yard, Workshop, Battery Room, Loading Bay, Stairwell | Find the rope, spanner, fuse, and lamp cell along two routes into the building. Stairs and a ladder connect the next level. |
| Below | Drain Landing, Culvert, Sluice, Pump Room, Cable Vault | Fit the crank and raise the sluice gate. The drained vault opens a route and exposes the spare coil. Oil and a spanner release the grille from above, and a wedge props it open from below. |
| On air | Control Room, Studio, Upper Hall, Mast Walk, Relay Room | Fit the fuse and coil, raise the antenna, and send a warning. A headset reports what still needs repair. An optional plank links the mast walk and lookout. |

Power, the signal path, and the antenna can be restored in different
orders. The radio, map conversation, and repeatable progress report keep the
goal available. The siren and microphone both stop the bus. Ivo confirms over the radio that the bus has stopped.

## Item and action scale

| Source census | Rooms | Objects | Carryable objects | Object–verb pairs |
| --- | ---: | ---: | ---: | ---: |
| Zork I | 110 | 122 | 60 | 302 |
| Zork I scaled to 20 rooms | 20 | 22 | 11 | 55 |
| Adventure at launch | 20 | 14 | 4 | 29 |
| Adventure now | 20 | 23 | 11 | 57 |

The census uses `dungeon.zil` and `actions.zil` in the repository's Zork I
edition and both editions of this adventure. Carryable objects have
`TAKEBIT` in their declaration. An object–verb pair is one distinct
parser action tested directly in an object's bound `ACTION` routine.
Shared default verbs, spoken aliases, and repeated state responses to the
same action are outside that count. The scaled values are rounded after
multiplying by 20/110.

## Listening and pacing

The opening gives one job and one example command. Ordinary rooms have a
short description with directions attached to landmarks. Portable objects
name themselves separately. Voice feedback names the next physical problem
when something fails. Players can ask for inventory, repeat, a progress
report, or a hint. Four hints move from noticing a problem to a command
that works. On Alexa, players can ask where to look, what to do, or which command to say. Named travel follows open exits. The game has no deadline and resumes from the most recent turn.

The full-coverage walkthroughs each take 41 entered commands, including
a blocked crossing and a wrong-order attempt. A first session can cover
a couple of nearby locations and a single repair. The 10–15 minute target
for that session is a listening estimate pending player tests.

The [Magic Door FAQ](https://www.themagicdoor.org/faq/index.html) documents inventory
recall and a way to ask for the current choices again. The
[TKKG FAQ](https://www.tkkg-mein-abenteuer.de/app/faq/) describes spoken
decisions alongside evidence that players may need to consult. Night
Signal puts each clue in the spoken scene and lets the player hear it
again. [Amazon’s voice design advice](https://developer.amazon.com/en-US/blogs/alexa/alexa-skills-kit/2019/08/how-to-reduce-cognitive-load-for-voice-design)
informs the short prompts and contextual help. These are documented
interface comparisons.

## Source and verification

Room descriptions and vocabulary are in `dungeon.zil`. Puzzle state,
four-level hints, character dialogue, and sound cues are in `actions.zil`.
The German edition uses the same room and object identifiers under
`books-de/night-signal/`. Each locale's parser-driven test follows its
`walkthrough.txt`, issues LOOK in every room, and checks its ending.
The Alexa adapter voices cue-marked passages and plays Sound Library
effects where the story names an audible event.
