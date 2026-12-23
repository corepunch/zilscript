# Zork Prose Metrics — Concrete Targets from Source

Every room description, object description and NPC description in an Elsewhere book must pass the tests below. The numbers come from measured Zork I/II/III and Beyond Zork ZIL source; they are targets, not quotas.

## Room description word limits

| Room type | Target words | Red flag |
| --- | --- | --- |
| Transit / corridor | 10–20 | > 30 |
| Standard room | 20–35 | > 50 |
| Puzzle / hub room | 30–55 | > 70 |
| Vista / landmark | 40–70 | > 90 |

Zork I median: **25 words**. Beyond Zork median: **22 words**.

## What those words must do

Every word in a room description falls into one of five jobs. The budget is not negotiable:

| Job | Share of room text | Example |
| --- | --- | --- |
| Navigation / exits | 35–45 % | "passages to the east and south", "a path leads north" |
| Interactive objects | 25–30 % | "a nasty-looking troll, brandishing a bloody axe" |
| Spatial orientation | 15–20 % | "you are in the kitchen of the white house" |
| Functional atmosphere | 10–15 % | "dark and damp" (signals water mechanic), "bloodstains" (warns of combat) |
| Pure decoration | 0–5 % | Only humor or personality — never filler |

**The Chekhov's Detail rule:** if the wall is damp, the dampness must matter — a puzzle, a navigation hint, a danger warning. If the air smells of machine oil, the source of the smell must be interactable. Atmosphere that serves no gameplay purpose is filler. Remove it.

## Zork examples with analysis

### Troll Room (26 words)

> This is a small room with passages to the east and south and a forbidding hole leading west. Bloodstains and deep scratches (perhaps made by an axe) mar the walls.

| Part | Words | Job |
| --- | --- | --- |
| "small room" | 2 | Spatial scale |
| "passages to the east and south" | 6 | Navigation (2 exits) |
| "forbidding hole leading west" | 4 | Navigation + danger (3rd exit) |
| "Bloodstains and deep scratches (perhaps made by an axe)" | 9 | Atmosphere → warns of combat, hints at axe weapon |

Zero decorative words. Every adjective earns its place.

### Forest (11 words)

> This is a dimly lit forest, with large trees all around.

A generic transit node. Just enough to know where you are. Navigation is handled by blocked-exit messages when you try wrong directions.

### Attic (12 words)

> This is the attic. The only exit is a stairway leading down.

No atmosphere at all. The room exists for its object (rope) which describes itself via FDESC.

### Kitchen (~45 words, dynamic — the longest non-vista room)

> You are in the kitchen of the white house. A table seems to have been used recently for the preparation of food. A passage leads to the west and a dark staircase can be seen leading upward. A dark chimney leads down and to the east is a small window which is [open/slightly ajar].

Every sentence is functional: "table used recently" hints at the food object; "passage west" and "staircase up" are exits; "chimney leads down" is an exit; "window slightly ajar" is a puzzle object.

### Cellar (30 words)

> You are in a dark and damp cellar with a narrow passageway leading north, and a crawlway to the south. On the west is the bottom of a steep metal ramp which is unclimbable.

"dark and damp" — dark means you need a light source, damp connects to the water system nearby. "unclimbable" tells you not to waste time.

### Canyon View (70 words — the deliberate panorama, the longest)

This is the ONLY room in Zork I over 55 words, and it's a vista whose purpose is to show you the geography of the entire underground. Even here, every landmark mentioned is a place you can visit.

## Object description limits

| Metric | Target | Red flag |
| --- | --- | --- |
| FDESC (first-time, in room) | 8–15 words | > 25 (unless complex puzzle) |
| LDESC (after taken/dropped) | 6–12 words | > 20 |
| TEXT / EXAMINE | 10–25 words | > 40 |

### Every adjective in an item description must be a gameplay hint

- **Sword**: "great antiquity" → it's special, worth taking
- **Torch**: "flaming" and "ivory" → it's lit AND valuable
- **Sceptre**: "tapering to a sharp point" → it's a weapon too
- **Egg**: "hinged" and "extremely fragile" → puzzle hints (open it, don't break it)
- **Platinum bar**: "large" → heavy, affects carry capacity

### Items announce themselves; rooms don't list them

Zork rooms are lean because objects carry their own FDESC/LDESC. The room says "kitchen with copper pots." The sword says "Above the trophy case hangs an elvish sword of great antiquity." When the sword is taken, it vanishes from the room — no rewrite needed.

**Wrong:** room LDESC lists portable items inline.
**Right:** room LDESC describes fixed architecture and exits; objects have their own presence lines.

## NPC description limits

| Metric | Target | Red flag |
| --- | --- | --- |
| First appearance | 12–25 words | > 40 |
| NPC must include | action verb + equipment/threat | Described only by appearance |

### Zork examples

- **Troll** (14 words): "A nasty-looking troll, brandishing a bloody axe, blocks all passages out of the room." — threat (nasty) + weapon (axe) + game effect (blocks exits)
- **Thief** (20 words): "There is a suspicious-looking individual, holding a large bag, leaning against one wall. He is armed with a deadly stiletto." — appearance (suspicious) + inventory (bag) + threat (stiletto)

NPCs are described by what they're **doing** and what they **have**, not what they look like.

## Navigation rules

1. **Every room describes its exits in prose.** Not as a compass listing, but through the world: "a path leads north", "steps descend to the east", "the bridge continues across the gorge."
2. **~40% of room description words are navigation.** This is not an afterthought — it's the primary job of room text.
3. **Blocked exits get reasons.** "The door is boarded shut." "Storm-tossed trees block your way." "The hillside is too steep."
4. **Rooms offer spatial depth.** A bridge should let you go behind, under, across, back. A building should have multiple sides. A single exit from an open area is boring and unrealistic.

## No hand-holding — EXAMINE describes state, HINT gives guidance

### The rule

EXAMINE and TEXT responses describe what the player sees. They never tell the player what to do. The player types HINT when stuck — the game never volunteers solutions.

**Wrong:** `"The ready lamp shines above the bypass lever. Pull the lever to restore power."`
**Right:** `"The ready lamp shines above a single manual bypass lever. The district screens are dark."`

**Wrong:** `"Read the boundary tablet before lifting the mask."`
**Right:** `"The mask is heavier than it seems. The carved faces give no hint which end is meant to open."`

### What Zork does

Zork describes objects by physical state. The sword is "of great antiquity" — it doesn't say "take the sword to fight the troll." The dam has "a large wheel" and "a sluice gate" — it doesn't say "turn the wheel to open the gate." Failed actions describe what goes wrong ("The door is locked."), never prescribe solutions ("Find the key in the cellar.").

### Categories

| Text type | Rule | Example |
| --- | --- | --- |
| EXAMINE / TEXT | Describe state only | "A single manual bypass lever. The screens are dark." |
| Failed action | Describe what goes wrong | "The tram swings too wildly to hold." |
| Prerequisite gate | Describe the problem, not the solution | "The mask won't budge — something about the stone marks matters." |
| NPC speech (in quotes) | Characters may give contextual hints | "Try the hooks," Jude says. |
| Parser guidance | OK to tell player what they need | "You need to hold it first." |
| In-world text (signs, notes) | OK — these are diegetic objects | A plaque reads: "Turn valve before opening." |

### The HINT command

Each request can reveal one more useful fact. For a guarded lever, four levels of SHOW-HINT might read as follows.

1. **Attention** — “The drone is between you and the lever.”
2. **Direction** — “Its eye follows the brightest thing in the hall.”
3. **Connection** — “The lamp is fixed to a hinge.”
4. **Inference** — “The beam can reach the wall well away from the lever.”

Give each live obstacle its own key. Repeated requests advance to the last clue and stop there. A change of obstacle resets the sequence, even within one room. Once the drone turns away, the lever is within reach. If the player swings the lamp back, the original obstacle returns. Keep the final clue free of a command or a spelled-out sequence of actions.

### Verification

For each EXAMINE / TEXT response:
- [ ] Does it describe state without giving instructions?
- [ ] No "do X to Y", "try X", "use X to", "read X before" patterns?
- [ ] If the player needs guidance, is it available through HINT?

## What must NOT be in an Elsewhere book

### No stats

No FASERIP, no STR/DEX/INT, no HP/Karma, no character sheet, no stat display. We have one character and we know what they can do. The player tries to lift the tram — the game writes that it barely moves. No numbers.

**Why:** Stats create a layer between the player and the world. The player should think "can I pry this open with the crowbar?" not "is my STR high enough?" Zork never had stats. Beyond Zork's stats were its most criticized feature.

### No dice

No RANDOM for puzzle outcomes, no d100 rolls, no skill checks. If the player needs to rescue someone, they solve a puzzle — find the right tool, secure the mechanism, brace the structure. Never roll dice.

**Why:** Dice make outcomes arbitrary. A puzzle solved by thinking is satisfying. A puzzle solved by luck is forgettable. A puzzle failed by bad luck is infuriating. The player should always be able to reason about what to try next.

### No walls of text

No room description over 70 words (and that only for a deliberate vista). No object TEXT over 40 words. If you're writing more, you're decorating, not designing. Cut the adjectives that don't hint at function. Cut the atmosphere that isn't a warning, a clue, or a navigation aid.

## Verification checklist

For each room, count:
- [ ] Total words ≤ target for room type
- [ ] Navigation words ≥ 35% of description
- [ ] Every sensory detail serves gameplay (Chekhov's Detail)
- [ ] All exits mentioned in prose
- [ ] At least 2 directions available (unless dead-end is deliberate and rewarding)

For each object:
- [ ] FDESC ≤ 15 words
- [ ] LDESC ≤ 12 words
- [ ] Every adjective hints at function
- [ ] Object describes itself, not embedded in room text

For each NPC:
- [ ] ≤ 25 words first appearance
- [ ] Described by action + equipment, not appearance
