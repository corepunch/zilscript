---
name: storywriting
description: Design, expand, or critique playable ZIL parser adventures. Use for original books, deeper room and object interactions, living scenes, or an independent craft pass informed by Beyond Zork.
---

# Write an adventure you can play

A good first test isn't “how many verbs work?” It's “what did the reader notice, try without being told, and subsequently do differently?” Work in the player's words. A correct solution typed by someone who read the source proves reachability, not discovery.

## Choose the job

| Request | First move | Done for this scope |
| --- | --- | --- |
| **New adventure** | Name the playable promise, who wants what *right now*, and what decision will eventually settle it. Build a small end-to-end episode before filling out the map. | The slice teaches a rule; later encounters develop or invert it. The finished route, branches, ending and stated scale have play evidence. |
| **Expand or polish** | Play the existing opening/affected district first. Capture one promising command the current story wastes, and a good moment the change must preserve. | A before/after transcript demonstrates a new inference, changed possibility or earned reaction. Old routes, choices and nearby defaults still work. Don't generate a new design dossier. |
| **Independent review** | Give an unspoiled player only the build, invocation and intended audience. Freeze their commands, interpretation and stalls **before** showing intent or solutions. | Distinguish what worked unaided, what required a hint, and what wasn't reached. A source-informed replay is useful but isn't blind. Use [quality-assurance](../quality-assurance/SKILL.md) for a release. |

## Prose discipline: Zork-scale descriptions, not walls of text

Read and enforce [Zork prose metrics](references/zork-prose-metrics.md) on every room, object and NPC description. The core rules:

1. **Room descriptions: 20–35 words for a standard room.** Transit rooms can be 10–20. Only a deliberate vista gets 40–70. Never exceed 70.
2. **The Chekhov's Detail rule.** If you mention a damp wall, the dampness must serve gameplay — a puzzle, a warning, a navigation hint. Atmosphere that serves no purpose is filler. Cut it.
3. **Navigation is 35–45% of every room description.** Exits are described through the world ("a path leads north"), never as compass listings. Every passable exit must be mentioned. Blocked exits get reasons.
4. **Objects describe themselves.** Room text covers architecture and exits. Portable and focal objects carry their own FDESC/LDESC. This prevents stale descriptions after the object moves.
5. **Every adjective in an item description hints at function.** "Flaming" means it's a light source. "Fragile" means don't drop it. "Heavy" means it affects carry capacity. No decorative adjectives.
6. **NPCs are described by action and equipment, not appearance.** What are they doing? What are they holding? What's their threat? 12–25 words.

### No stats. No dice. No exceptions.

- **No stats:** No FASERIP, no STR/DEX, no HP/Karma, no character sheet. We have one character and the player knows what they can do. If the player tries to lift a tram, write "it barely moves" — no numbers.
- **No dice:** No RANDOM for puzzle outcomes, no d100, no skill checks. Rescue a person by solving a puzzle — find the right tool, secure the mechanism. Never roll dice. Dice make outcomes arbitrary; puzzles make outcomes satisfying.
- **No stat display:** No status-line stats, no character sheet view. Score and location are enough.

**Why:** Stats insert a layer between player and world. The player should think "can I pry this open with the crowbar?" not "is my STR high enough?" Zork never had stats. Beyond Zork's stats were its most criticized feature. Dice turn player reasoning into luck — a puzzle failed by bad luck is infuriating, a puzzle solved by luck is forgettable.

### Navigation depth

Rooms must offer spatial exploration, not just cardinal-direction exits. A bridge should let you walk along it, look behind the tram, go under the span, access the embankment. A building has multiple sides. A clearing has paths into the woods. If a room has only one exit and nothing interesting to do, it's a dead end without purpose — merge it or give it a reason to exist.

Opening scenes especially must be multi-directional. Zork I opens at a house you can walk around (West → North → East → South → West). A Meridian opening should let you explore the bridge, not just interact with the tram.

Target: **2–4 exits for most rooms, up to 6 for hubs.** A single-exit room needs a strong reason (treasure vault, final puzzle, dramatic dead end).

### No hand-holding in descriptions

EXAMINE and TEXT responses describe what the player sees — they never tell the player what to do. Zork's dam has "a large wheel" and "a sluice gate"; it never says "turn the wheel to open the gate." Failed actions describe what goes wrong ("The door is locked."), never prescribe solutions.

Use **HINT** for progressive clues. Move from an observable problem to a place, a connection and finally the missing inference. Keep exact commands in the author's walkthrough unless the brief explicitly asks for a solution reveal. See the [hint examples](references/zork-prose-metrics.md#the-hint-command).

### Can a first-time reader discover the next move?

Before reading the solution, play from arrival through the next scene. Record the reader's first guesses, including the ones the parser rejected. If you already know the solution, label the replay as informed. Use the [testing checklist](../testing/SKILL.md#play-the-scene-in-the-readers-words) to turn those guesses into regressions.

1. **Show the obstacle.** Give the reader a reason to act and a visible sign of what has to change. A drone between you and a lever tells you more than a drone hovering in a hall.
2. **Reward handling.** A first pickup can reveal a hook's span, a part's destination or which end is worn. Let a fixed tool resist in a way that reveals how it moves. Where could the player learn this if they skip EXAMINE?
3. **Honor the language of the scene.** Try the words in the description, dialogue and last failure, plus everyday alternatives. If a lamp swings, expect “swing lamp” and “point light at wall”. Use native Zork syntax, synonyms, scenery and object actions. Route equivalent intentions through the same physical checks. A wrong tool should reveal why it fails.
4. **Show the consequence.** Distinguish an intermediate success from a finished rescue. Update LOOK, dialogue, inspection and hints. After a forced move, name the destination and make the return route visible. After a gate opens, show where it leads.
5. **Leave the inference to the player.** A clue should respond to the reader's room, held items and current obstacle. Once the lamp has turned, point out what the drone has stopped guarding. Check optional detours, either order of parallel objectives and undoing a step.

### Writing another language

Keep word order in the story's `SYNTAX` declarations. For example, German can follow Zork's `GIVE` pattern with the recipient first and a separate item-first form using a preposition. Let each form pass fixed object slots to one action. If two bare nouns are ambiguous, keep the grammar limit. Avoid guessing roles from nearby actors, scanning input or changing the shared parser to make a particular sentence work.

Play the opening in the target language before looking at the source-language walkthrough. Write down what you would say to a person in that scene. Keep one form of address throughout the narration and let the characters use the same names for things that the reader sees. In German, someone who sees *Fahrgäste* may offer help to *den Fahrgästen*. Someone holding a hook may think of *einhaken*, *befestigen* or *aufhängen*. Give the natural forms that fit the scene a shared object action. Keep the final clue about the physical relationship, even in a journal or a character's reply.

## Build one connected moment

**Chain puzzles across rooms.** The best puzzles form multi-step inventory chains where solving one gives you a tool or state needed for another in a different location. Zork: rope from attic → descend to cellar → navigate cave. Beyond Zork: bearskin rug → shuffle feet → static charge → touch dust bunny. The spatial separation of acquisition and use creates the "aha!" moment. Each link must be independently discoverable — the player thinks "I have this charge, what could I use it on?" not "I need to follow 5 arbitrary steps."

**Prefer environmental solutions over brute force.** Salt on a slug is more satisfying than fighting it. Puzzles using world physics (steam melts ice, weight tips a balance, light reveals hidden text) feel fair because the player can reason about them. Puzzles requiring a password or an arbitrary key feel unfair because they can't.

1. **Make a promise in the room.** An oddly worn latch suggests a hand; a person keeping a hand on it suggests a motive. Name the places a player can go and the objects they can actually address. Leave the discovery for the action that earns it. Listen to the verbs the scene suggests, including to someone who hasn't learned your vocabulary.
2. **Let a player form and test a theory.** Write a short *hypothetical* transcript: observation → reasonable attempt → useful resistance or surprise → revised experiment → observable consequence. A refusal should reveal a physical fact, an attitude or a different possibility, not praise the player for guessing the wrong password.
3. **Let the world remember when the encounter warrants it.** For a signature encounter, connect state across things: a property acquired here is noticed by another object, a person, or a route elsewhere. Give the player a way to predict it and a way to see whether their idea worked. Reward curiosity with more than a point: a witness lets go of the latch; a shortcut brings a familiar view back from the other side. For each focal object, name its job in play: a spatial relation, usable tool, evidence, reaction, or character beat. If it can't do one of those, let it be quiet scenery rather than padding the object count.
4. **Give the scene a life outside the solution.** When it fits, let a bystander's agenda or an ordinary process continue between commands. Choose what keeps changing offstage and what the player can notice, interrupt or recover. Pace output and keep it subordinate to command feedback. Missing a random line must not strand the player. A scene without NPCs or clocks can be just as good. For a worked source dissection and an original transfer, read [Living scenes](references/living-scenes.md). If the world really needs to act *between* commands, use [Event threads and ZIL turn clocks](references/event-threads.md).
5. **Replace your imagined transcript with play.** Use the [player entry point](../../../PLAYING.md), not direct routine calls: e.g. `lua5.4 llm.lua --game station-minus-one --new-game --save /tmp/reader-1.sav`, then replace `--new-game` with `--action "look"` on the same save. This CLI takes a **slug**; `main.lua --text` takes the dotted module. Try plausible alternate wording, a wrong target/order and a repeat. If a change introduces or depends on persistent state, leave, return and restore across the pending consequence. A prose-only repair need not acquire state to meet a rubric. Check what the player can infer **from output alone**. If the interaction still reduces to pressing the fixture of the room, revise before multiplying it.

## Read every room after a whole-book prose pass

Issue a typed `LOOK` in each room and read what actually prints, including
automatic object lines. Use the [content-writing split](../content-writing/SKILL.md#give-each-visible-fact-one-owner) when an overview describes an object at close range. Beyond Zork gives Hilltop and its oak separate jobs. A first glance in Meridian tells you a tram is hanging and the crew has a net. Its cable tension, the faces inside and how the strap clips on each have a corresponding `EXAMINE`. In Beyond Zork, the Cove puts east in the sentence about the wharf. Write directions into visible landmarks and let the scene show when a known route is closed. Check the result at phone width. Follow the phrases from the transcript back through the parser and revisit key rooms after their objects or exits change. For
Meridian, `lua5.4 tests/test_meridian_scope.lua --print-looks` replays the
routes and prints every room's baseline `LOOK` for editorial review.

## Grow the book, not the checklist

Use the [book navigator](../../../docs/BOOK-NAVIGATOR.md) and the local
`BOOK-MAP.md` before scanning individual replies. For a new title or a
structural change, maintain the high-level spine, optional districts,
shared state boundaries, edit anchors and regressions in that map. Don't
copy the walkthrough into it. Use the map to transfer a pattern, not a
named character or an existing solution.

Give each district a dramatic job. Sketch **what the player thinks at entry → which experiment or encounter changes that belief → what they can now do elsewhere**. Vary rhythm: a noisy encounter can be followed by a room in which nothing interrupts a discovery. Test routes in a different order. At the ending, let a consequence of *this player's actions* land; a correct sequence of errands is not an emotional payoff. A brief fixed ending can be stronger than an unearned choice.

**For a full book or major expansion, write a short scope line in the existing design notes:** intended play time and route lengths, playable rooms (critical route vs. optional), meaningfully exercised objects, and any independent event threads with their pacing and consequences. Reconcile planned versus observed scale from the shipped routes. Keep the expanded catalog's explicit floors of 70 playable rooms and 70 exercised objects per book. A short scene needs no separate ledger. Counts of source lines or routines can describe implementation, not design targets; a book can work without a single interrupt.

### Size a full Beyond Zork-scale book

Use these **release planning ranges** for a flagship of comparable scope,
not for a short prototype or small repair. The right score is a world that
supports tests of many different player theories.

| Measure | Order of magnitude |
| --- | --- |
| Locations and things | **110–130 playable rooms; 220–310 authored non-room objects.** Count actual reachable locations separately from declared setup or alternate templates. Track authored objects separately from the useful objects a player has exercised. |
| Vocabulary | **800–1,200 synonym assignments (450–700 distinct spellings)** and **300–500 adjective assignments (180–270 distinct)**. The same ordinary word may describe several things; test qualifier and scope ambiguity. Don't add synonyms solely for the count. |
| Routines | Roughly **700–1,100 authored routines** at historical source complexity, excluding the shared parser. Fewer are fine if the same breadth is visible in play: exits that change, several uses for an object, separate actor reactions, optional solutions, and independently active scenes. Do not split routines to reach a number. |
| Clock behavior | At large-book maturity, budget roughly **30–65 distinct scheduled callbacks** if the authored processes warrant them, rather than one universal timer or one callback per room. The reference has **75 named I- routines, 65 named clock targets** in its story files; those are not 65 independent scenes. Start with **3–5 tested event threads per book**, then add new processes only as the world offers reasons to intervene, miss them, or see consequences later. |
| People | Beyond Zork gives **five recurring actors full topic-aware ASK handlers**, plus brief replies, overheard voices and characters such as the conductor who speak without granting an interview. For a populated flagship, think in **roughly five** people worth returning to, not dozens of actor flags. Count conversations, stock replies and one-way voices separately. A lonely book need not fill a quota. |

Run `lua5.4 scripts/audit-book-depth.lua` to compare raw source with the
reference's **128 declared rooms, 308 objects, 1,185 synonyms, 492 adjectives
and 1,077 routines**. Read the [definitions and staged bands](../../../docs/BEYOND-ZORK-DEPTH-BASELINE.md)
before comparing counts and record actual story evidence alongside them. If a large title hits a byte-sized object/exit error,
follow the [verified declaration order](../../../docs/BEYOND-ZORK-FOUR-BOOK-PLAN.md#a-loader-limit-not-an-adventure-size-limit)
before changing the engine or replacing normal exits with routines.
Use the [four-book plan](../../../docs/BEYOND-ZORK-FOUR-BOOK-PLAN.md) for the
current priority books' distinct story and world targets.

When a character speaks, tie the line to what they are doing and what they
want right now. Let the same plausible question earn a different answer
after a visible consequence. Read the [conductor and conversation audit](../../../docs/BEYOND-ZORK-DIALOGUE.md)
before turning every memorable speaker into a menu. Try the player's exact
question, a different topic, an irrelevant topic and a return visit.

Honor explicit room/object targets as scope floors, never as an artistic score. Walk the required map; sample its side streets as a curious non-completionist. Repeated layouts, interchangeable clue pedestals or renamed four-step switches are reasons to revise, not to add more. Identify what would be lost if a district were cut. Borrow **relationships**, not Infocom prose, puzzles, or compulsory systems. **No stats, no dice, no RANDOM for puzzle outcomes** — see the [prose discipline rules](#prose-discipline-zork-scale-descriptions-not-walls-of-text) and [Zork prose metrics](references/zork-prose-metrics.md). Use the shared Zork runtime and keep mechanics inside the book. Use the
Zork I layout for ordinary books: title entry, `dungeon.zil` (rooms and
objects), `actions.zil` (state and routines). Meridian uses the Beyond
Zork roles: `places.zil`, `things.zil`, `rarities.zil`, `people.zil`,
`monsters.zil`, `events.zil`, and corresponding language/startup files.
Do not duplicate the parser or macros. Do not write a second per-room
walkthrough menu. Give an exit, clue or action to the real world; generic
reader affordances can show what is there, not solve the puzzle.

## Get the right specialist only when needed

- Designing connected areas, causal bottlenecks or vocabulary scope: [world-model](../world-model/SKILL.md). Use [working-materials](../working-materials/SKILL.md) when a graph no longer fits in your head.
- Designing a focal item, spatial action or reusable tool: [Beyond Zork’s things](../../../docs/BEYOND-ZORK-THINGS.md) shows how to start with one real affordance and test its neighboring actions.
- Writing room/object text or revising a voice: [content-writing](../content-writing/SKILL.md). For historical alternatives, consult the source-linked [Beyond Zork feature atlas](../../../docs/BEYOND-ZORK-FEATURES.md) **by problem**, not as a backlog. When auditing a reference game itself, enumerate its build inputs and trace causes and consequences across files before declaring coverage; use the [source audit](../../../docs/BEYOND-ZORK-SOURCE-AUDIT.md) as an example.
- Turning the scene into ZIL or chasing parser/persistence defects: [implementation](../zil-implementation/SKILL.md) and [testing](../testing/SKILL.md). Use only checks relevant to a focused polish request; a specialist’s full-release checklist does not expand that scope. Keep working saves outside the book. The book's automated command route and its readable `walkthrough.txt` answer different questions; keep both current.
- For an editorial decision, use [artistic-review](../artistic-review/SKILL.md). Include a short actual command/output example, why the player had reason to try it, and what they now know or can change. Don't claim human, child or blind evidence you didn't collect.
