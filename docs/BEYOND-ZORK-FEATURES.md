# Beyond Zork: feature atlas and design lessons

This is a player-facing feature inventory of *Beyond Zork: The Coconut of
Quendor*, not a plan to port its runtime or reproduce its writing. We use the
[1987 Infocom manual](https://www.mocagh.org/infocom/beyondzork-manual.pdf),
[Infocom's contemporary interface notes](https://www.ifarchive.org/if-archive/infocom/NZT%2BTSL/TSL64.pdf),
and the [vendored development source](../infocom/beyondzork/README.md).
The source snapshot may differ in details from shipping versions or individual
interpreters. Player-visible claims below refer to the relevant source or manual;
proposed changes are labeled separately. See the [second source pass](BEYOND-ZORK-SOURCE-AUDIT.md) for intervention windows, offstage effects and explicit source-to-skill decisions.

## Read this first: the Rusty Lantern

The screenshot combines three things, not one hard-coded scene. A natural
movement over a rug sets a persistent physical condition. A distinct action on
a living target spends that condition and gets a social response. Meanwhile,
a room's own turn routine can reveal a clue independently. This is the
player-facing difference between a room full of one-off EXAMINE messages and
a room whose contents can interact. The exact call chain and boundary cases
are traced under [World, characters, and game systems](#world-characters-and-game-systems).

## The parser is a deliberate set of promises

| Feature | What Beyond Zork does | What to reuse in our books |
| --- | --- | --- |
| Input and grammar | The manual (printed pp. 4–6) documents directions and abbreviations, imperatives with direct/indirect objects, actor addressing with a comma, several question forms, and multiple commands separated by THEN or a period. Articles and letter case do not distinguish commands; only nine letters of a word are significant in the original. The parser also tolerates some introductory words (e.g. PLEASE). Syntax is authored, not free-form language understanding. | Start with WHAT a player sees, then author natural verb families and explicit prepositions. Test short and full forms, including punctuation where meaningful; do not promise Beyond's dictionary word-length limit in a different runtime. |
| Aliases and prepositions | Direction/verb synonyms and preposition equivalences are explicit. One spelling may have different meanings by grammar: WALK OVER plus object is CROSS; WALK THROUGH plus object is THROUGH; WALK alone is not either. WITH/USING, OVER/ACROSS and THROUGH/THRU are examples. | Extend the book's own vocabulary when necessary. Do not globally reassign an existing phrase to satisfy one prop. |
| Noun descriptions, lists, and compounds | Names of objects come from synonyms and adjectives; context can distinguish two objects sharing a noun. The parser builds noun groups and conjunction/exclusion lists, ALL/BOTH/EVERYTHING, BUT/EXCEPT, and articles. The archive primarily records one adjective and one head noun per clause rather than treating arbitrary stacks of modifiers as independent constraints. | Give consequential objects a distinctive noun where possible, plus the ordinary words used in prose. Test “small lamp” vs “lamp,” then put two lamps in range and try the same commands. Multi-object parsing is not proof the book implemented every action on every item. |
| Scope | Searches candidate objects by syntax, physical location, inventory, containers, visibility, and room-specific globals. GLOBAL and THINGS let the game recognize contextual nouns, including synthesized scenery; that is not permission to pick them up. Visibility and accessibility are separate. | Each linked or examinable object still needs a truthful result at its current scope. Closed, distant, hidden, relocated and dark-room cases are ordinary tests, not exceptions. |
| Disambiguation | The parser can prune candidates with syntax flags or a generic chooser; when still ambiguous, it asks WHICH with rendered object descriptions and accepts abbreviated clarification. The parser can likewise orphan a missing slot and merge a short answer. | Make clarification options distinct in prose. Do not silently select the most convenient or nearest object if the action would irreversibly matter. |
| Pronouns and actor context | The archive tracks IT, HIM, HER and THEM separately, revalidates accessibility/visibility before using them, and handles actor-relative ME/YOU. The manual documents using IT after naming an object and addressing another character. | Test follow-up after TAKE, movement, transfer, disappearance, and explicit NPC address. Our Zork base has IT and a shared HIM-OR-HER context; this is not full Beyond parity. |
| GWIM (“get what I mean”) | If an authored syntax expects an omitted operand, the parser tries a contextually valid unique candidate (sometimes hands for suitable wielding syntax), may print a bracketed assumption, or asks the missing what/whom/where. It does not use arbitrary guesses. | Test before and after adding a second viable tool or recipient. Prefer a safe question to an incorrect iconic guess, especially near campaign-critical state. |
| Recovery and feedback | AGAIN/G repeats the last command; OOPS corrects the offending word after a recognized misspelling case; not-understood, not-visible, and incomplete sentences are different. The nymph occasionally delivers a task caution in world voice rather than becoming the default response to every malformed input. | Separate parser uncertainty from a character's refusal or a puzzle object's known failure. For plausible wrong actions, preserve state and reveal a physical fact, relevant cost, or recoverable next action instead of repeating a bare refusal. If the input really is malformed, say what is missing rather than inventing an in-world event. |

Archive references: [syntax.zil:29–52, 123–133, 242–243, 617–647, 1268–1306 and 1326–1338](../infocom/beyondzork/syntax.zil#L29); [parser.zil:168 PARSER](../infocom/beyondzork/parser.zil#L168), [1546 SYNTAX-CHECK](../infocom/beyondzork/parser.zil#L1546), [1964 GWIM / 2007 SNARF-OBJECTS / 2056 SNARFEM](../infocom/beyondzork/parser.zil#L1964), [2129 GET-OBJECT / 2333 WHICH-PRINT / 2387 GLOBAL-CHECK / 2455 SEARCH-LIST](../infocom/beyondzork/parser.zil#L2129), [785 THIS-IS-IT / 820 PERFORM](../infocom/beyondzork/parser.zil#L785), [1509 UNKNOWN-WORD](../infocom/beyondzork/parser.zil#L1509); [misc.zil:1758 ACCESSIBLE? / VISIBLE?](../infocom/beyondzork/misc.zil#L1758); [rarities.zil:40 parser errors](../infocom/beyondzork/rarities.zil#L40), [424 CANT-SEE-ANY](../infocom/beyondzork/rarities.zil#L424), [1548 NYMPH-APPEARS](../infocom/beyondzork/rarities.zil#L1548). Much of the grammar infrastructure already exists in [our Zork parser](../zork/parser.zil#L526), including slot resolution, GWIM, scope and clarification, as well as OOPS and AGAIN, and [our compiler](../zilscript/compiler/forms.lua#L558) lowers the alias directives to SYNONYM. Align authoring first; change shared parsing only when a reproduced cross-book gap warrants it.

Here the literal phrase `WALK ACROSS RUG` is substantive: it resolves the
rug and dispatches to `CROSS`, not a compass move. Our shared classic grammar
currently maps `WALK OVER OBJECT` to `LEAP`. A book can add a narrow
`WALK ACROSS` form, preserve `WALK OVER`, and prove the promised behavior with
typed tests; it should not silently remap the shared vocabulary.

### Action ownership

[PERFORM](../infocom/beyondzork/parser.zil#L820) sets the actor, action, and operands (WINNER / PRSA / PRSO / PRSI). After the parser's checks, it offers the action to the actor and room pre-hooks, the syntax preaction, the indirect and direct objects' containers, the indirect object and then the direct object, then the generic verb. A room end hook can run afterwards unless the result is fatal. There are explicit exceptions to the normal indirect path for certain conversation actions. A meaningful result consumes the action; a false result falls through. The object can recognize whether it is being used as a tool or acted upon directly. [GO / the main loop](../infocom/beyondzork/misc.zil#L88) handles multiple targets and turn interrupts separately from one object's handler.

The useful pattern is a short object routine with a few concrete action families, rather than adding story vocabulary to a central engine switch. Put the effect and its prose in the same route. A look-like action should not consume the only clue or silently commit an irreversible state transition. Test indirect use both ways: use the correct object on the wrong thing and wrong object on the correct thing.

## Dynamic prose is not a hyperlink protocol

The original [TELL-TOKENS declarations](../infocom/beyondzork/macros.zil#L8) turn a source symbol into rendered text. D/DESC uses the object's description; A/AN and CA/CAN use indefinite articles; THE and CTHE form definite phrases; THEO/THEI and their capitalized forms take the current direct or indirect object. N is numeric output, B prints a string or dictionary word at its supplied byte address (for example, the parsed verb word), C emits a character, and CR ends a line. The [renderers](../infocom/beyondzork/misc.zil#L1807) honor SDESC and eligible dynamic name data, otherwise PRINTD; CTHE capitalizes the article where used, not arbitrary name text. A bare TAB global is [two spaces](../infocom/beyondzork/misc.zil#L31), not a TELL semantic token, tab stop, or link. In [ON-WHARF-DOWN](../infocom/beyondzork/places.zil#L716), THE ,SALT renders the [sailor's configured name](../infocom/beyondzork/people.zil#L6), and SEEN is authored state. Neither an object identifier nor a link is emitted. The archival [V-NAME](../infocom/beyondzork/verbs.zil#L3340) also lets some explicitly NAMEABLE objects acquire one validated new alias; it is not the same feature as naming the player during startup.

### Use an object identity in our prose

```zil
<TELL "It is lying across " THE ,TRENCH ,PERIOD>
<TELL CTHE ,TRENCH " disappears into the fog" ,PERIOD>
```

This keeps the printed noun tied to the object definition rather than a second
spelling in the reply. Mid-sentence THE handles definite rendering; CTHE
starts the same phrase at sentence case. The renderer respects named objects
marked with ARTICLEBIT (no unwanted “the”) and uses the current name.
`,PERIOD` emits a full stop followed by a newline, like Beyond Zork's
[original string](../infocom/beyondzork/misc.zil#L32); use a literal ". "
when prose continues in the same paragraph and don't double the period or CR.
Our runtime supplies the punctuation by default without adding story memory;
an imported story can still declare its own PERIOD. When output names the
actual operand, prefer `,PRSO` or `,PRSI`; when a known fixture is referenced,
use its symbol explicitly. Do not name an unseen item merely because the
routine knows its identity, replace all authored epithets mechanically, or
assume that the English article selects a Russian or German case.

ZILScript already [compiles authored TELL token patterns](../zilscript/compiler/toplevel.lua#L203) and [renders plain output](../zilscript/bootstrap.lua#L1247). The reader already has separate item identities, aliases, authored verb suggestions, one- and two-object patterns, and gating by eligible visible/carried partners; see [outgoing item data](../zilscript/bootstrap.lua#L384) and [reader action enumeration](../zilscript/reader/Session.lua#L162). Reader action rows and book CHOICE prompts are our features, not what Beyond's TELL did. The current transcript accepts prose paragraphs; it does not recover authoritative object identity by matching displayed names.

If we later add selectable references, keep the printed prose and optional semantic metadata independent. A fragment can contain a book-scoped object identity and a separately rendered, localized span. E.g. produce either “старый моряк” or “старого моряка,” or “der alte Seemann” or “den alten Seemann,” using the same identity. Neither THE nor “click the same English spelling” can infer the intended case, distinguish two similar names, or tell whether the object is in scope. Our [transcript processing](../zilscript/reader/Session.lua#L196) normalizes carriage returns and splits/trims headings and paragraphs, so offsets into the raw stream are not automatically valid in the UI. Use structured fragments or map metadata through normalization. The same transcript must read naturally without metadata; current-scope validated actions should go back through the parser, and old transcript references must not enable unreachable actions or reveal hidden objects. This is an optional reader feature, not a prerequisite for writing dynamic TELL text in a book.

### Review a batch of existing object references

```sh
python3 scripts/object-prose.py scan                               # all books, read-only
python3 scripts/object-prose.py scan --book station-minus-one --plan /tmp/prose.json
# Review the actual room, scope and intended noun in each row. Mark only chosen rows approved: true.
python3 scripts/object-prose.py apply /tmp/prose.json --dry-run
python3 scripts/object-prose.py apply /tmp/prose.json
```

The scanner proposes sentence-final exact object descriptions in literal
TELL calls. It skips ambiguous descriptions, named or hidden objects,
topics, obvious dialogue and dynamic names. It can still confuse two things
called the same name colloquially; approved choices remain editorial
decisions. Before writing, the tool re-scans current files and renders both
forms in the real named book; one stale selection or different byte of
output aborts the batch. Rendering checks the loaded state, not every
possible case or play context. Test the live parser path for a changed
object, especially when a book can rename it. The scanner intentionally
leaves mid-sentence, plural agreement, and foreign-language prose to humans.

## Player interface and persistence

The [manual](https://www.mocagh.org/infocom/beyondzork-manual.pdf), printed pp. 4–7 and 14–17, documents normal/enhanced mode, display modes and status, automap, key definitions, and the equipment-dependent controls. The archive shows how those features work.

| Area | Original behavior and source | Lessons for ZILScript / Elsewhere |
| --- | --- | --- |
| Plain / enhanced mode | MODE switches between a plain typed interaction and a split-screen mode with a room, inventory, or status text panel plus map/command area; some capabilities depend on host. PRIORITY locks the selected display panel until disabled. The panel can page or scroll; BRIEF/VERBOSE/SUPERBRIEF tune room narration and transcript output (they do not replace enhanced-display descriptions). [V-MODE, V-PRIORITY-ON/OFF and verbosity](../infocom/beyondzork/verbs.zil#L4415), [DISPLAY-DBOX](../infocom/beyondzork/misc.zil#L1501), [READ-LEXV](../infocom/beyondzork/parser.zil#L3052). | Keep the plain transcript complete and commands usable without an interactive pane. Separate a player's reading preferences from game mechanics and puzzles. Show context without stealing focus or forcing a transient overlay to remain onscreen. |
| Automap and exits | Displays explored/local room geometry and exit types as the player moves, with symbols for passages and special directions; ZOOM toggles map scale. In supported versions, a click is translated into a direction (including special handling at the current cell) and fed into the parser as one attempted move, not a distant auto-route. Keypad movement also becomes ordinary directions; the normal display can show a directional summary. [DISPLAY-PLACE](../infocom/beyondzork/misc.zil#L685), [NEW-MAP/CLOSE-MAP](../infocom/beyondzork/misc.zil#L877), [CHECK-EXIT?/FAR-MAP](../infocom/beyondzork/misc.zil#L1071), [LOWER-SLINE](../infocom/beyondzork/misc.zil#L1374), [V-ZOOM](../infocom/beyondzork/verbs.zil#L4394), [CLICKED / TABLE-WALK / KEYPAD](../infocom/beyondzork/parser.zil#L3188). | Our [reader already obtains direction/exit data](../zilscript/reader/Session.lua#L55). A player map should use knowledge earned from exploration, not expose hidden/implicit passages or run resolving actions on hover. Keep each tap equivalent to one parser command, with the same possible failure. |
| Setup before the first scene | Startup can begin, restore, or quit. Character setup is separate and before the initial room LOOK. Supports quick default, choosing a ready sheet, rolling a new set, or allocating values manually, plus identity and confirmation; startup can offer a save. [GO](../infocom/beyondzork/misc.zil#L88), [STARTUP and SETUP-CHARACTER](../infocom/beyondzork/rarities.zil#L860), [QUICK-SETUP / PICK-A-CHAR](../infocom/beyondzork/rarities.zil#L1030), [MANUAL and ROLL-YOUR-OWN](../infocom/beyondzork/rarities.zil#L1185). | Reuse the separation rather than making every book adopt random generation. [Our existing implementation and contract](BEYOND-ZORK-CHARACTERS.md) describe fixed book profiles, character-sheet data, and restoring without repeating selection. |
| During play | STATUS displays identity/rank/current attributes and can show a pane; DIAGNOSE reports a smaller contextual physical reading; MONITOR can display current endurance in enhanced mode, with combat-sensitive behavior; NOTIFY toggles notification, and score/rank has dedicated handling. [V-SCORE / V-DIAGNOSE / V-NOTIFY](../infocom/beyondzork/verbs.zil#L4605), [V-STATUS / STANDARD-STATS / V-MONITOR](../infocom/beyondzork/verbs.zil#L4732), [UPDATE-STAT](../infocom/beyondzork/misc.zil#L2528). | Prefer an on-demand complete sheet plus a compact, optional bounded-pool display. Do not invent a universal attribute or confuse parser action with inspecting current data. Our app's print sheet is our feature, not Infocom's transcript printing. |
| Controls and display preferences | Commands are always available by typing. Common abbreviations, function-key DEFINE (insertion or submit), keypad, arrow/selection keys and host-specific mouse support streamline interaction; SETTINGS, COLOR, and redraw controls vary by interpreter/device. [V-DEFINE](../infocom/beyondzork/verbs.zil#L4823), [V-SETTINGS](../infocom/beyondzork/verbs.zil#L5049), [V-COLOR](../infocom/beyondzork/rarities.zil#L1733), [screen refresh](../infocom/beyondzork/misc.zil#L560). | Keyboard-usable and usable without color are sound lessons. Modern screen reader semantics, live link commands, Dynamic Type and touch targets are ours to implement and test, not claims about the 1987 release. |
| Saves, restart, undo, transcript | SAVE/RESTORE use interpreter facilities, restore refreshes display, and RESTART/QUIT ask for confirmation. UNDO uses interpreter single-move state where available. The archive restricts saving/undo in particular danger states; do not confuse that with a general rule or a recommended modern default. SCRIPT/UNSCRIPT sends textual output to an attached transcript/printer where supported; it is not a save, nor the modern character sheet. [PARSER checkpoint](../infocom/beyondzork/parser.zil#L282), [V-UNDO / CANT-SAVE?](../infocom/beyondzork/verbs.zil#L1211), [V-QUIT/RESTART/RESTORE/SAVE](../infocom/beyondzork/verbs.zil#L4508), [V-SCRIPT](../infocom/beyondzork/verbs.zil#L4654). | Our engine has [serialized save/restore](../zilscript/bootstrap.lua#L2808) and the app has [seed + selected setup + replay](../zilscript/reader/Session.lua#L255); those are different layers. No general interpreter-style UNDO found in the current base. Before changing a book's state layout, test old replay or a documented incompatibility, then same-revision save/restore and restart from each stateful approach. |

### Practical playtest recipe

- In-room action, its synonym, and the longer phrase a reader might type after seeing the noun used in prose. Try direct object, indirect object, and an inappropriate tool; verify successful effect and distinct failed feedback.
- A two-object ambiguity, one pronoun after leaving or closing a container, a missing operand with one and two candidates, and a believable noun that is physically visible but unreachable.
- One stateful prop before and after action, on returning from another room, under save/restore and restart, and in typed and reader action versions. Repeat the move to ensure idempotence where it should be harmless.
- For interface features, run the same route with only typed commands. If a future map or inline reference issues a command, confirm it cannot bypass room scope, reveal a spoiler, or silently select a different same-named object.

## World, characters, and game systems

This inventory refers to the vendored development snapshot of Beyond Zork, not to every released interpreter or to rumored mechanics. The archived source README says it is not an open-licensed codebase. The examples below are behavioral descriptions for original implementation, not a proposal to import code, prose, characters, puzzle solutions, or layout. The parser and interface have their own inventory; this section covers what they expose in the world.

### A complete systems example: the rug, the bandits, and the clock

| Stage | What actually happens | Source and symbols |
| --- | --- | --- |
| Walk over the rug | In “walk across the rug,” **across** is a preposition synonym of **over**. The grammar dispatches to the cross action; the bearskin rug handles this in its object action and calls the charge routine. This is not an exit or a move into another room. The same rug can be stood on as a vehicle/surface; stepping off and rubbing with a non-ferric thing also have charge paths. Merely examining it, or directly touching without the rub/pet/pat wording, does not charge you. | [syntax.zil](../infocom/beyondzork/syntax.zil): OVER/ACROSS, WALK OVER; [things.zil](../infocom/beyondzork/things.zil): RUG, RUG-F, TOUCH-RUG-WITH |
| Accumulate a persistent condition | STATIC starts at zero. DO-CHARGE? raises it by one and gives different first-versus-repeat cues. There is a special no-charge case on the bridge. After incrementing, a charge **greater** than current Endurance causes the fatal flash; equality is not this particular check. If the living dust is in the room, it reacts to the new charge. | [things.zil](../infocom/beyondzork/things.zil): STATIC, DO-CHARGE? |
| Touch the bandit | “Bandit” resolves to the plural-in-meaning collective BANDITS object, a LIVING PERSON, **not** a MONSTER. BANDITS-F handles staring, listening, conversation, attacks and several indirect-object actions. Bare TOUCH is not in HURTVERBS and falls through to V-TOUCH. That invokes SPARK?, which checks the charge and eligible target location. A valid touch prints immediate feedback, subtracts the charge from the player's current Endurance via UPDATE-STAT's default stat, and calls SPARK-OBJ. Above two points the direct spark description is marked painful. Endurance can reach zero and invoke death. For a surviving touch of a bandit, the actor gives a reproachful look and STATIC resets to zero; the collective does not take monster damage. | [people.zil](../infocom/beyondzork/people.zil): BANDITS, BANDITS-F; [constants.zil](../infocom/beyondzork/constants.zil): HURTVERBS; [verbs.zil](../infocom/beyondzork/verbs.zil): V-TOUCH, SPARK?, NO-SPARK?, SPARK-OBJ; [misc.zil](../infocom/beyondzork/misc.zil): UPDATE-STAT |
| Other targets reuse that condition | A nonliving eligible target discharges without an actor reply. A monster is marked STRICKEN and loses its own Endurance. The living dust's reaction instead removes it and its queued event, deposits a ring, and awards experience. The unicorn is an ordinary living-target reply with an additional lasting Luck penalty. Touching **with** a tool is a distinct action: body parts or a FERRIC conductor can carry it; a ferric conductor avoids the direct player-Endurance deduction. The bandits explicitly reject the two-object touch action when they are its indirect target, so it is not interchangeable with bare TOUCH BANDIT. The rug also supports looking underneath and hiding objects, independently of static. | [verbs.zil](../infocom/beyondzork/verbs.zil): SPARK-TO?, SPARK-OBJ, MSPARK?; [people.zil](../infocom/beyondzork/people.zil): BANDITS-F; [things.zil](../infocom/beyondzork/things.zil): RUG-F, UNDERUG |
| Gossip is independent | IN-PUB-F queues I-BANDITS on entering, in the repeating default QUEUE mode. The main loop clocks a successfully parsed, nonfatal world action; that clock calls the queued routine separately from the touch action. I-BANDITS ignores non-pub turns, clears SEEN and skips a turn when the bandits were just featured, and otherwise has a 50% early-return check. On an eligible emission it sets SEEN. GOSSIP advances from 0 to 5; the first three emissions are distinct (jeer, helmet fragment, taunt), emissions 4 and 5 supply the River Phee fragment, and subsequent emissions rotate BANDIT-MUTTERS. Touch does not increment GOSSIP or earn a clue. The first ordinary attempted exit may be interrupted by a dagger thrown into the wall; normal exit dequeues the event. | [places.zil](../infocom/beyondzork/places.zil): IN-PUB-F; [events.zil](../infocom/beyondzork/events.zil): I-BANDITS, GOSSIP; [misc.zil](../infocom/beyondzork/misc.zil): MAIN-LOOP, QUEUE, DEQUEUE, CLOCKER |

The important design is therefore **one action, one durable state, several context-dependent consequences, and a separately running world**. Copy that composition. Do not copy a rug → bandit → ring solution, penalize every curious player, or hide a required clue behind idle random waits.

### Living locations and actors

The vendored `events.zil` is **4,481 lines** with **131 top-level ROUTINE
declarations**, of which **75 start with `I-`**. This is a source census, not
75 quests or even 75 independent event threads. The file mixes timed entry
points with their helpers, combat behavior, item lifespans and several beats
of shared sequences. `I-IMPS`, `I-IMPS-TAKE`, `I-IMPQUEST` and `I-IMPGIVE`,
for example, are different stages of one interacting group, not four
unrelated amenities to replicate. In a new story outline, count the
player-visible threads being designed and keep raw routine count only as an
implementation statistic.

Choose the smallest kind of handler that explains the cause. A named
physical act belongs in the object's ACTION. An arrival or visible revisit
belongs in a room lifecycle action or a dynamic description. When something
needs to happen **between** the player's ordinary commands, ask whether it
deserves a clock: `I-BANDITS` leaks a finite clue sequence, `I-GONDOLA` moves
transport so its location matters, and `I-LANTERN` changes when illumination
runs out. These solve different problems; none is a reason to add a timer
to a static prop. In the ZILScript port, `I-` is a name, not scheduling
syntax. Explicitly arm it on the shared turn clock and guard its room and
story state, as in [Station's window scene](../books/station-minus-one/sn-annex.zil).

| Feature | Relevant original behavior | Reuse decision |
| --- | --- | --- |
| Room lifecycle and appearances | A room has entry, entered, look, exit and other action contexts, not just description text. The pub installs its own ambient event; the first exit can be vetoed and can introduce a real object. Status and visible scope can change while the room's identity stays the same. | **Adopt first, book-local.** Make room tone actionable: one unique entrance beat, one changed revisit and one concrete object intervention. Preserve reliable navigation, do not unnecessarily veto movement. |
| Scheduling and quiet turns | QUEUE supports repeating and delayed callbacks; DEQUEUE cancels. CLOCKER handles visible action plus timed events and refresh, with suppression for appropriate commands. WAIT can advance several turns but stops on a noteworthy event. I-SALT, I-COOK and I-OWOMAN combine visibility/location, SEEN, suppression and a rotating pool; required progression is not a synonym for “print a different line each turn.” I-ONION-OFFER is a separate, purposeful offer. | **Adopt first, book-local.** Use named schedules with enter/leave lifecycle and a deterministic cadence/seed. Never make essential information obtainable only from a rare event. CHECK/STATUS/UI rendering must not secretly advance the schedule. |
| Actor topics and reactions | SALT, COOK, cleric, mayor, hunter, queen and Y'Gael each have actor-specific commands and refusals. ASK-SALT-ABOUT and ASK-OWOMAN-ABOUT use topic tables; objects shown/given and names learned can change responses; Y'Gael recognizes a spoken name and distinguishes weapon, clothing and magic shop expertise. Contextual default pronoun or addressee selection belongs to the parser, not the actor reaction. | **Adopt first, book-local.** Give a principal actor initial, observed and changed responses; implement ASK and SHOW/GIVE only for facts that person could know. Repeated dialogue should be shorter and acknowledge past state. |
| NPC actions that physically change the scene | I-HUNT stages tracks, hiding and the hunter's arrival. The still-visible footprint object can redirect the encounter. I-MINX goes beyond static dialogue: carried minx can settle, escape, react to place or eat a carried truffle; loose minx interacts with nearby objects and can disclose buried material. I-IMPS carries a challenge through encounter, taking and giving phases. | **Adopt selectively.** Prefer a two- or three-phase scene with observable warning and an actionable affordance. Give the player another lead or a retry if they walk away. |
| Transport and ecology | The jungle gondola has a recurring phase counter, opens its hatch, boards and discharges passengers, moves in the map and can update the rider's room. The dactyl and saddle have mounting and dismounting state. Weather, landslides, monster habitats, light, mirrors and other events are bounded systems with observation tied to where the player is. | **Adopt selectively.** A ferryman, shuttle or lift can have a transparent phase and a safe missed-ride path. Use a clock only if it creates a decision, not just waiting. |

**Sources:** [misc.zil](../infocom/beyondzork/misc.zil) MAIN-LOOP, CLOCKER; [verbs.zil](../infocom/beyondzork/verbs.zil) V-WAIT, V-WAIT-FOR; [events.zil](../infocom/beyondzork/events.zil) I-SALT, I-COOK, I-OWOMAN, I-ONION-OFFER, I-HUNT, I-MINX, I-IMPS/I-IMPS-TAKE/I-IMPQUEST/I-IMPGIVE, I-GONDOLA (GON rolls over after 14), I-STORM, I-XTREES; [people.zil](../infocom/beyondzork/people.zil) ASK-SALT-ABOUT, ASK-OWOMAN-ABOUT, BOUTIQUE-/WEAPON-/MAGICK-KNOWLEDGE?; [things.zil](../infocom/beyondzork/things.zil) SADDLE-F, DACT-F, MOUNT-DACT, DISMOUNT-DACT.

### Character setup, stats, equipment, and combat

| Feature | Relevant original behavior | Reuse decision |
| --- | --- | --- |
| Before the first room | GO starts SETUP-CHARACTER first. The menu offers a quick default, previewable authored choices (Lucky, Tank, Muscles, Nimble, Genius, Saint), random attributes, manual allocation, or quit. Nonquick paths confirm stats and then name and sex separately. Leftover manual potential is distributed; the six editable values start with caps/budget, rather than editing Armor Class and Experience. Setup can save before play. | Keep authored presets as the default for stories with authored checks. Random/manual generation belongs only to a book with valid ranges and many viable builds. Native preview and resume are host responsibilities, but data and effects stay book-local. |
| Live attributes versus sheet | Endurance, Strength, Dexterity, Intelligence, Compassion and Luck are the editable six. Armor Class is equipment-sensitive; Experience has rank thresholds. STATS and MAXSTATS separate the present value and the normal baseline. UPDATE-STAT clamps values (cap 99 except Experience), can change the baseline, and has optional feedback. Rank advancement grows Endurance, rather than granting a generic level package. Clock recovery returns fluctuating attributes toward baseline; the magic scabbard changes its rate. | Keep our genre-specific values. Present full status on request, optionally show a compact current/max pool, use prose and accessible announcements as well as color, and keep checking the sheet free of world actions. See [character setup](BEYOND-ZORK-CHARACTERS.md). |
| Several uses for a stat | Dexterity and Luck influence hit probability, Strength influences damage, Armor Class mitigates incoming damage, Intelligence affects reading certain magic texts, Compassion reflects chosen acts and matters late in the narrative. For example, KILL-URGRUE subtracts 45 Compassion during the confrontation, and the result takes a different branch at zero. Magic gear can boost a stat and removal/neutralization can remove its effect. | **Adopt semantics, not the schema.** For an RPG use a stat to change what the player can attempt or how a scene resolves. For a detective, an evidence relationship is usually better than a percentage roll. Never gate a required ending on a concealed one-off number. |
| Equipment and trade | WIELD is distinct from carrying; attacks account for weapon EFFECT and wield status. Wearing gear changes armor; specific clothing/gear adds an independent magic effect while held/worn and not neutralized. Three shop contexts, cash and barter use explicit values, available display stock, change and a carrying-capacity fallback. | Use worn and carried state only when it pays off in our world. Prefer a handoff, a mutually exclusive tool or a scarce resource with visible cost over a universal shop economy. |
| Fights are turn-based world events | Actor actions, attack mode (including parrying), weapon, light, habitat, surprise, sleep, ongoing wound state and monster turns interact. Monsters can move within habitats, disengage, recover, be neutralized or react to a particular item instead of a generic attack. Weapon effects can differ for touch, attack and target type. The rock-to-worm transition changes flags, object vocabulary, short description and event queue in the same scene. | **Selective, book-local.** Meridian can have a complete encounter with telegraphed danger, retreat, a role-dependent workaround and a nonviolent path. Avoid adding combat to every book or duplicating health pools for a static scene. |
| Rewards and failure | KILL-MONSTER cancels the creature's scheduler, changes its world state and can award Experience. I-CRAB can deposit the crown as it withdraws. Lamp life has warnings and actual light loss. Reaching zero Endurance/Strength can invoke JIGS-UP; death menu offers restore/restart/quit and conditional undo (interpreter support and encounter state). Poison, forgetfulness and loss of gear can have unusually harsh effects; I-FORGET clears discovery/identification knowledge rather than rearranging the world. | Use clear stakes, warnings, reversible recovery, visible consequences and honest checkpoints. Our default should not silently lose plot-critical objects or require restart for an innocent experiment. |

**Sources:** [rarities.zil](../infocom/beyondzork/rarities.zil) SETUP-CHARACTER, QUICK-SETUP, PICK-A-CHAR, ROLL-YOUR-OWN, MANUAL, JIGS-UP, OPTIONS; [constants.zil](../infocom/beyondzork/constants.zil) CSTATS, STATS indices, THRESHOLDS, WINNING-COMPASSION; [misc.zil](../infocom/beyondzork/misc.zil) UPDATE-STAT, REFRESH-STATS?, UPGRADE-RANK, V-PARRY, HIT-MONSTER, MONSTER-STRIKES?, MOVE-MONSTER?, NEXT-ENDURANCE?, KILL-MONSTER; [verbs.zil](../infocom/beyondzork/verbs.zil) V-WIELD, V-WEAR, WEARING-MAGIC?, BUY-X-WITH-Y, SOLD, V-STATUS, V-DIAGNOSE, V-MONITOR, V-SAVE/V-RESTORE/V-UNDO; [monsters.zil](../infocom/beyondzork/monsters.zil) START-WORM; [events.zil](../infocom/beyondzork/events.zil) I-CRAB, I-LANTERN, I-FORGET; [things.zil](../infocom/beyondzork/things.zil) HELM-F, SCABBARD-F; [rarities.zil](../infocom/beyondzork/rarities.zil) KILL-URGRUE.

### Physical tools, magic and a persistent map

For a deeper source trace of the rug and a practical authoring recipe, see [Beyond Zork: things that behave like things](BEYOND-ZORK-THINGS.md).

| Feature | Relevant original behavior | Reuse decision |
| --- | --- | --- |
| Objects are usable world state | A portable object can preserve contents, become a surface or vehicle, conceal secondary objects, change location, or expose a clue only to handling. The rug both supports items on top and has a separately modeled underneath. Carrying, capacity, light and closure are tested rather than faked by prose. The giant onion can be rolled in different directions; it is not a stationary decorative puzzle prompt. | **Adopt first.** One distinctive fixture or tool with two sensible uses and state-aware examination beats several unrelated decorative nouns. Preserve meaningful fallback behaviors (put, recover, close, examine in current context). |
| Tools can be learned, reused and exhausted | NEXT-WAND? chooses a body/type separately from an effect table; NEXT-SCROLL?/INIT-SCROLL and NEXT-POTION? choose appearances/effects as applicable and initialize per-object behavior. Unidentified objects have different display names/vocabulary; expertise, reading, words and visible effects can reveal identity. Tools can have charges, target-dependent behavior, redirects and drawbacks. The gating palimpsest has five initial outbound charges; DO-GATE distinguishes entering the astral plane from returning. The helm, cloak, amulet, mirrors, potions and scrolls aren't interchangeable combat damage buttons. | **Adopt selectively.** Borrow discovery, state-linked knowledge and deliberate reuse; give devices an understandable source, sink and service limit. Keep a central puzzle's tool discoverable in every state. Unless identification itself matters, avoid random properties and fatal unidentified consumables. |
| Native spatial state and map transitions | Room exits are explicit data and can be installed or replaced (NEW-EXIT?). A branch can be checked, blocked or conditional; a real route opens when the world changes. The arch's era routes change object location/equipment state (ARCH4 has a concrete helm transition). Mirrors track orientation and can interact with light, other mirrors and contextual effects. Special locations (astral plane, skyway, siege eras) are models, not just changes of background text. | **Adopt selectively.** Prefer fixed geography with two good state-dependent shortcuts. Changes should update prose, scope, parser movement and companion labels together. No mandatory recovery should depend on guessing an invisible new direction. |
| Randomized regions, not a randomized story | SCRAMBLE works from authored room lists and a border mask; it builds/updates actual connections. Region setup can connect authored entrances and choose different sites for treasures or monsters (e.g. three distinct moor sites for scroll, potion and wand). The cellar, moor, jungle, plain, forest, ruins and caves have setup routines; tower room sets are likewise scrambled. Actual links stay in game state; this is not rerolling the route on LOOK. Fixed landmarks can surround those patches. | **Defer maze randomization.** With readable rooms, illustrated locations and auditable companion routes, hand-authored geography serves our books better. If variability is useful, start with a seeded optional patrol line or a small set of tested, reachable paths. Persist selection, counters and random-stream effects so replay produces the same state. |

**Sources:** [things.zil](../infocom/beyondzork/things.zil) RUG-F, UNDERUG-F, ROLL-ONION, NEXT-WAND?, NEXT-SCROLL?, INIT-SCROLL, NEXT-POTION?, DO-GATE, HANDLE-MIRRORS?, NEW-MIRROR-DIR, MIRROR-REFLECTS; [people.zil](../infocom/beyondzork/people.zil) MAGICK-KNOWLEDGE?, DO-ID; [misc.zil](../infocom/beyondzork/misc.zil) NEW-EXIT?; [places.zil](../infocom/beyondzork/places.zil) ARCH4-F, TOWER room sets, SETUP-CELLAR?/MOOR?/JUNGLE?/PLAIN?/FOREST?/RUINS?/CAVES?, SCRAMBLE.

## Applying this in ZILScript

Make the first transfer in story code. Do not split out an item-effect or RPG
framework to imitate a historical feature. The current engine already has
the Zork parser, local item routines, room actions, container/surface scope,
dynamic descriptions, state flags, conditional exits and the turn clock
([shared files](../zork/), [package rules](ADVENTURE-PACKAGES.md)). The reader
has conventional command replay and authored actions. These are enough for
the first scene revisions.

| Priority | Technique | Acceptance test |
| --- | --- | --- |
| First | An ordinary action with a sensation or physical consequence, whose state survives to another target. | Try the literal command from the room prose. Probe a target before and after, a wrong target, returning later, and retrying; compare world state and replies, not just a Boolean. |
| First | An overheard clue or rotating behavior independent of a direct object action. | Trigger it with two different ordinary actions. Leave and wait, return, query UI/status, and then continue. No out-of-scope tick and no clue spam. Recover the clue by another plausible route. |
| First | Dynamic prose after a physical or social threshold. | Capture arrival and revisits via different entrances and with the relevant item held/dropped. One source should own the changing detail. |
| Next | Cross-area tool and clue reuse; purposeful optional detours. | Give at least one tool a second useful context or a second way to a payoff. A clue should change what the player can infer or try, not merely add a journal entry. |
| Next | Relations and underlying simulation in the books that need them. | Make an NPC remember an action and later respond differently or change what they offer. Keep reactions bounded and legible; do not add a clock solely to force a route. |
| Deliberate host work | A visible map, repeatable commands, optional live stats, or typed object links. | Design and test independently of narrative. Object links need an object identifier, current scope and a language-appropriate display phrase. Historical `TELL` printing only establishes why that identifier is useful. |
| Not the default | Rotating whole areas, random identity, general initiative/loot, many new UI panes. | Only choose one when a specific game will become more legible or more replayable with it, and test a low-friction alternative. |

### The evidence bar for new scenes

- A transcript should show something the player could genuinely discover
  from the prose. A scripted `EXAMINE` for each of 70 objects does not
  establish that the world responds across actions.
- Measure rooms and working verbs as coverage, not artistry. The critical
  question is what makes a detour worth taking: an answer, a surprise,
  changed person or place, a tool with another use, an alternate path,
  or consequential information. “One object per room” is not a design rule.
- Keep the original skill checks when a game depends on them. For games
  without RPG mechanics, use visible conditions and deterministic outcomes.
  For a puzzle gate, always ask how the player learns what changed and how
  they recover from a sensible wrong attempt.
- Review with both a fresh parser-only route and the intended card/reader
  route. Report authored tests, editorial inspection, or an external blind
  playtest separately. A passing script is not proof that a human clue works.

## Two applied examples in our books

These are book-local features rather than simulations of Quendor.

- [Pocket Weather: roof signal](../books/pocket-weather/test/test_walkthrough_roof_signal.lua).
  From Dispatch, go north and try `EXAMINE WARM TILES`, `WALK ACROSS WARM
  TILES`, `UP`, `LISTEN TO WEATHER VANE`, `TOUCH SPRING CATCH`. The tiles
  wind the spring, Aster reacts on arrival independently of touching, and
  releasing the catch elicits a different response if he has already traded
  with you. There is no implied movement when crossing the tiles and no free
  bypass of the weather-vane puzzle. Before preparation, after consumption, and
  on a wrong target, normal actions still work.
- [Station Minus One: two voices](../books/station-minus-one/test/test_walkthrough_overheard.lua).
  Prove the train with the original gauge, then enter Second Shift Window
  from Staff Room. `EXAMINE WINDOW CATCH` prints both its own response and an
  unrelated first voice. Further paid world turns allow the second voice;
  `LISTEN TO WINDOW CATCH` can recover the cue. Go to Change Pocket to
  `LISTEN TO STATION COIN`; use that cadence with `KNOCK ON ANSWER KEY` at
  Old Signal Room after the ordinary proof. The extra reply pays off in the
  existing ending. Leaving pauses a voice; it is not played again after
  hearing. Reader queries do not advance the scene.

Both have tests for a sensible wrong command, repeated actions, leaving and
returning, and live save/restore. They show a direction for the other books,
not a claim that the whole catalog now has equivalent systemic density.

A separate first-reader check of the new authoring skill found a smaller,
useful issue in *Station*: `EXAMINE TUNNEL` promised that a few metres were
visible, yet `LOOK INTO TUNNEL` refused to look. The revised response shows
where the rails vanish and lets the player hear a faint note. That observation
suggests `LISTEN TO TUNNEL` but does not prove the train or skip the gauge.
No room, quest, or shared parser rule was needed.
