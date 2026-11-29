---
name: quality-assurance
description: Coordinate release decisions for parser adventures using isolated blind, editorial, audience and technical evidence.
---

Use the [QA coordinator](../../agents/qa.md) for a book release. A scene edit can use a focused review; no release dossier is required. Four questions have different answers:

| Question | Evidence | How to verify the fix |
| --- | --- | --- |
| Is the world mechanically consistent? | Parsed input, visible postcondition, state assertion or failed walkthrough; white-box investigation is welcome. | A regression that fails before and passes after; verify unaffected commands too. |
| Will a stranger find a way through? | An unspoiled player's own command, hypothesis, stall or surprise. No walkthrough or old findings before notes are frozen. | A new reader for discoverability; informed replay can verify the repair but not first discovery. |
| Is it worth playing? | A transcript beat, the reader's interpretation, and the intended effect read *afterwards*. | Targeted editorial replay; don't assert “fun” via exact-output tests. |
| Can the intended reader use it? | A real user or explicitly simulated persona, setup and a visible barrier. | Repeat the access scenario; mechanize a stable input/state failure, not a preference. |

Give each blind perspective a fresh context as well as a new save. If only one reader is available, collect the unspoiled experience first, then inspect source. Label any reused context and mark independent perspectives not tested. If a crash prevents play, report it and restart after repair; don't feed solution knowledge to the next reader.

Keep **one** unified report in the book's established QA location (or `test/QUALITY.md` for a new release). Standalone editorial/audience reports are useful when independently requested, not extra duplicates. Record exact evidence, what wasn't tested, and release decision. Do not sign off with a broken critical path, unaddressed high-impact state/parser defect, or undisclosed material audience barrier. Rerun the affected scenarios after changes.
