# The Water That Answers: book map

## Promise

A station abandoned nineteen years ago asks for Gate Four to be opened. Preserve the dependable work order without trusting the voice attached to it. The short case is about reporting what you know; the deeper case distinguishes the old rescue, a still-live circuit, and a name the official record lost.

## Story spine

- **Establish the work order.** After accepting the case, the investigator starts in `PUMP-ROOM`. The first examination or listen to `TAPE` gives Gate Four and circuit C regardless of the Composure check. The second voice knows the investigator's name.
- **Decide what else to risk.** The second track carries a warning. Studying the tape may distinguish the speakers or the feed; prying the relay cover is a pushed alternative only after the first evidence attempt fails. Calling Noor for support is distinct from reporting; neither optional choice is a lock.
- **Follow the physical case, if desired.** The three clicks lead through obsolete switchgear and across the island. Evidence can establish the missing route on a survey, identify Elin Reed, or prove and safely redirect the living return line.
- **Tell Noor what is known.** `TELEPHONE` in `PUMP-LANDING` can close the case with the base work order alone. Separate lines in the report reflect proven corroboration, the second-track warning, the mapped route, the live return, and Elin's signed identification.

## Districts and scenes

| District | Access and purpose |
| --- | --- |
| Pump room and landing | Core two-room investigation. The tape, second track, relay cover and telephone are the objects that matter to the short ending. |
| Switchboards | South from `PUMP-ROOM` to `WT-SWITCH-BAY`. The chart and isolator distinguish circuit C from the public exchange; the counter relay holds the numbered shunt. |
| Surveyors' Passage and Training Range | Start down from `PUMP-LANDING` at `WT-SURVEY-LANDING`. The Map Cabinet preserves the erased route; the neighboring instructional fixtures and an embossed register show what a real rescue demanded. |
| Little Island and Signal Depot | The island sampler links a numbered physical shunt to the live return. The relay stair and depot fixtures corroborate that a public disconnection did not end local activity. |
| Gate Chambers | The sill warning disc and hand latch mark the difference between removing an electrical feed and releasing pressure mechanically. |
| Outside Witness Network | Up from `PUMP-LANDING` to `WT-SIGNAL-SHELTER`. Working and surviving human witnesses are part of the story, not replacements for the tape. |
| The Old Public Line | The billing-room district and the bypass stair connect the paper record to the old circuit. The lead plate states the three checks for the return vane; the vane sends the warning toward the shelter rather than forwarding the voice. |

**Quay tally (optional).** Boat Office, Boathouse, and Dispatch Alcove all lead into this seven-room loop. The board is legible from the quay only while mounted; the slit gives sight, not reach. Risa moves between Quay Turn and Cup Step according to the visible face.

## State and boundaries

- `HAVE-MARKER` is the only proof required to finish the short case. `EVIDENCE-CHECK` is a one-cell attempt record rather than repeatable d100 farming. `REPORT-DETAIL`, `LOUD`, `RESPONSE-LOGGED` and `CALLED-PARTNER` describe optional observations or their cost.
- `WT-CHART-READ` gates electrical isolation. A numbered shunt in hand proves the island return (`WT-PROVEN`). The warning and isolation allow the manual release (`WT-RELEASED`). Reading the lead plate plus isolation, local proof and release permits `WT-DIVERTED`. These operations don't use character checks.
- `WT-MAP-COPY` and `WT-SIGNED` are independent proofs. The physical name patch from the washdown rack is needed for the latter, rather than merely hearing a name. In the current phone epilogue the redirected-return clause takes precedence over the survey clause; the signed name may appear alongside either.
- Doctor, reporter and mechanic are still available at the case file before any investigation. They share the base clue and physical routes but interpret optional corroboration differently. Composure affects reactions and advice, not whether the telephone accepts the work order.

- The real board must be on `WT-TALLY-HOOKS` with `WT-BOARD-ASHORE` true for its optional note. `WT-TALLY-BOARD-F`, `WT-QUAY-SLIT-F` and `WT-UPDATE-QUAY` keep orientation, visibility and position consistent. This never sets `HAVE-MARKER`, `WT-PROVEN`, `WT-DIVERTED` or `WT-SIGNED`. Test the [native scope](test/test-object-quay-tally.zil) and [report route](test/test_walkthrough_quay_tally.lua).

## Where to edit

- `the-water-that-answers.zil` owns the shared imports and snapshot layout. `dungeon.zil` contains the case file, two base rooms and eight marked expansion districts, including each fixture's room, names, and routine.
- `actions.zil`: `TAPE-F`, `TRACK-F`, `COVER-F`, `PHONE-F`, `FIELD-SKILL` and `CORROBORATE` own the short case. The physics/evidence nodes have their own handlers, including `WT-SAMPLERS-NOOK-PROP-F`, `WT-MAP-CABINET-PROP-F`, `WT-HAND-LATCH-PROP-F`, `WT-RETURN-VANE-PROP-F` and `WT-BYPASS-STAIR-PROP-F`. Keep reader choice commands in `WT-DISTRICT-CHOICES` consistent with typed behavior.

## Reuse and regressions

Prefer one observation a player can verify and a local physical action with a distinct response. Feed optional findings into existing report clauses rather than adding a second ending control. [EXPANSION.md](EXPANSION.md) describes the earlier implementation and reference games; use [walkthrough.txt](walkthrough.txt) for routes and room samples.

- `test/test_walkthrough_investigation.lua`: host and parser starts, profile interpretation, deterministic check and retry boundaries, and short endings on failed and successful investigation.
- `test/test_walkthrough_expansion.lua` with `test/expansion_data.lua`: visits and backtracks the complete extension, exercises the fixtures, and checks object recovery, raw save/restore, named evidence and the redirected-warning epilogue. Recheck the short ending whenever an optional district gains a new payoff.
