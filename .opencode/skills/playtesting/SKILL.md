---
name: playtesting
description: Play a ZIL adventure blind through its actual parser to find discoverability, navigation and interaction defects.
---

For a first-reader session, ask for only the playable entry and audience. Don't read source, hints, map, walkthroughs, reviews or technical findings. If you've already seen the solution, identify this as informed play or give the unspoiled task to someone else. Writing the walkthrough disqualifies its author from being its blind tester.

Use [PLAYING.md](../../../PLAYING.md) and a separate temporary save per reader. Record the build and seed when available. For each revealing turn, keep **what I noticed → what I thought it meant → what I actually typed → what changed → what I could infer next**. Try the word the game used before falling back to parser folklore. Test revisiting a scene or recovering after a poor choice. Do not force every room into an organic session; record the routes, help used, ending or exact point of stopping. A player stalling is not proof of a softlock.

Freeze the observations before looking anything up. Send functional defects to an informed technical pass for exact reproduction, and narrative observations to an editorial pass; see [quality-assurance](../quality-assurance/SKILL.md). An informed test that reaches an ending is valuable evidence of possibility, not of blind discoverability.
