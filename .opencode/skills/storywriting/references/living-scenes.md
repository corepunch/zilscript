# A scene is a meeting of rules

## Read the Rusty Lantern as a writer

Read the named routines in [syntax](../../../../infocom/beyondzork/syntax.zil), [things](../../../../infocom/beyondzork/things.zil), [verbs](../../../../infocom/beyondzork/verbs.zil), [places](../../../../infocom/beyondzork/places.zil) and [events](../../../../infocom/beyondzork/events.zil). This is analysis of the vendored development source, not a transcript from our engine.

- **An ordinary phrase works.** The preposition alias ACROSS → OVER and WALK OVER OBJECT → V-CROSS let the player walk across a rug. RUG-F treats crossing as activity on the spot, not travel to another room. It also understands hiding things underneath and feeling for them. The noun behaves like the thing you imagined, not a station for a single verb.
- **The body carries a fact.** DO-CHARGE? records static; the first and subsequent sensations differ, and a location can prevent charging. Later SPARK? checks the target before spending the charge. SPARK-OBJ distinguishes ordinary living things, monsters, and a special dust encounter. A reproachful glance counts as a payoff without needing a quest counter. Bare TOUCH and touching things together are not identical; read NO-SPARK? before generalizing.
- **Naming isn't hyperlinking.** In SPARK-OBJ, CTHE .OBJ prints the actual target with a capitalized definite article; the tab is layout. This doesn't implement reader links. Use the object's identity to choose the recipient and the appropriate authored grammatical form for the language. Don't force a clickable English noun phrase into translated prose.
- **The overheard “helmet” belongs to a different mechanism.** IN-PUB-F starts/stops a turn event. I-BANDITS checks location, a recently-spoke flag, probability, and only then advances GOSSIP. “Second gossip beat” is not “second WAIT.” Touching a bandit doesn't schedule that line. The room has a separate staged exit interruption. A player can act, hear, or leave without operating a dialogue vending machine.
- **What not to port:** Beyond Zork's charge can be lethal, and its verb table is not the books' verb table. Copy neither the punishment nor the syntax wholesale. Check the actual book substrate, try the command, and test a wrong target. If inviting a new phrasing, preserve existing interpretations in unrelated rooms.

## Transfer the relationship, not the rug

**Original workshop sketch, not game output.** In a theatre loft a prompt bell barely moves; the prompter is trying not to wake a child actor. A crease in a hanging cloth pulses each time the stage door opens. Pulling it at rest only drags along the floor. Holding it taut during a draft lets it billow; held across the draughty doorway it makes the bell audible backstage without waking the child in the loft. An usher outside can now answer with the agreed signal. A line from the prompter can draw attention to the draft, but inspecting the moving hem also teaches it.

Write two transcripts, one with the bell still muffled and one with the cloth in place. Can the reader infer the difference before asking the usher? Can they undo the setup, return later and get a truthful response? Is the prompter talking *because of the signal*, or going about their work independently? Decide this explicitly. If every proposed transcript goes LOOK → press unique switch → “one of four complete,” discard the design, not the wording.

## Choose the smallest rule that gives the scene depth

| Desired effect | Try | Counter-test |
| --- | --- | --- |
| Funny discovery | Let a sensible action have a recipient-specific reaction; preserve neutral fallback for unrelated objects. | Try a second recipient, the action unprepared, and a repeat. Is the joke still intelligible? |
| Fair obstacle | Let a plausible failure expose something diagnostic; allow another route to the same observation. | Can a player explain the next experiment without repeating the response verbatim? |
| Place in motion | Start a local process on arrival; stop it on departure. A changed scene after return can be stronger than another line. | Idle, leave during it, return; test that beats neither leak into the next room nor gate progress on luck. |
| Memorable scale | Connect a side route back to a known place through a changed sightline, relationship or use for an old tool. | Walk past it on the critical path; take it on another play. What do you *lose* by skipping it? |
| Role-playing | Let a capacity affect a concrete decision and make the effect readable in prose. | If removing the number changes nothing the player would try, cut the number. |

For turn scheduling and its pitfalls on our Zork base, see [Event threads and ZIL turn clocks](event-threads.md).

Write the shortest literal commands your player tried, not a stipulation that every book must contain these particular mechanics.
