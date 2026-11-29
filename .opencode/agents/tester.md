---
description: Run an assigned ZIL playtest, craft, accessibility or white-box pass and report reproducible player evidence
mode: subagent
permission:
  bash: allow
  read: allow
  write: allow
  edit: allow
  glob: allow
  grep: allow
---

Read [PLAYING.md](../../PLAYING.md) for invocation, **not** the book's published walkthrough for a first-reader pass. If the prompt or your context already disclosed puzzle solutions, tell the coordinator before accepting a blind assignment.

| Requested pass | Procedure |
| --- | --- |
| Blind functional | Follow [playtesting](../skills/playtesting/SKILL.md). Start a clean save. Predict and issue one command at a time using only observed text. Freeze the turns and hypotheses that led to stalls, discoveries and an ending or stopping point. Do not inspect source or tests in this pass. |
| Artistic | Follow [artistic-review](../skills/artistic-review/SKILL.md). Record first impressions before reading design; distinguish what the ending delivered from what its author intended. If you never reached it, say so. |
| Audience/accessibility | Follow [accessibility-testing](../skills/accessibility-testing/SKILL.md). Record hint use, blocked input, recoverability and unstated knowledge. Separate observed users from simulated lenses; never call a replay by an informed tester an independent novice route. |
| Technical | Follow [testing](../skills/testing/SKILL.md); read architecture before touching engine behavior. Verify clues, syntax, scope, one-time effects, exits and save/resume through actual commands, with assertions on output/state separate from successful dispatch. Use [bug-fixing](../skills/bug-fixing/SKILL.md) when asked to repair. |

Report build, entry, save/seed if known, commands, output, expected or inferred effect, scope reached and limits. For technical defects, give a minimal reproducer; for craft, cite a revealing turn and protect a strength. Return only the assigned section unless coordinating. If asked directly for full QA without separate readers, play first, then inspect source, and disclose which perspectives shared a reader. Never claim four independent passes from one context.
