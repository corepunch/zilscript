---
name: working-materials
description: Externalize geography, object scope, dependencies and player-command examples when a ZIL adventure becomes too large to reason about locally.
---

Work in the book's existing design notes, tests and source; don't demand a new file for information they already make clear. For a full book needing separate ledgers, use the established names below. For a scene or prototype one sketch and its real transcript may be enough.

| If you're losing track of… | Keep | Useful question |
| --- | --- | --- |
| Geography | `MAP.md`: playable locations, exits, conditional/one-way edges, landmarks, backward routes | What changes the player's reason to come back here? |
| Physical things | `OBJECTS.md`: actual object, location/container, prose names, distinguishing adjectives, obvious action and outcome | Can a player address the thing exactly as the prose describes it, even when another similar thing is carried? |
| Dependencies | `PUZZLES.md`: goal, clue available *before* the solution, believable failed experiment, fallback, later payoff | Can another path supply the fact? What happens if the player misses, loses or spends the resource? |
| State | `STORY_STATE.md`: state owner, who changes it, who observes it, what repeats, how the player notices | Is this flag just duplicating a door's actual open state? Does progress double on a repeat? |
| Evidence | `TRANSCRIPT_TESTS.md` for hypotheses; automated command tests and `walkthrough.txt` for observed play | What changes when you use the same verb on a different target or return in the changed state? |

For explicit map/item targets, reconcile unique reachable locations and genuinely exercised objects against real parser routes. Do not count setup, alternate copies of one state or merely hearing that the object exists. When companion choices are in scope, use the separate [coverage contract](../../../docs/GENERATING-COMPANION-ZIL.md). Update the portion changed during the slice; never manufacture a retrospective design diary.
