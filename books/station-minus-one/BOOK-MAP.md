# The Station at Minus One: story architecture

Developer map. **Spoilers throughout.** The [walkthrough](walkthrough.txt) has
a complete parser route and separate visits; [DESIGN.md](DESIGN.md) explains
the optional scenes and the interactions that pay them off.

## Promise

You are the only night operator on a frozen moon. A train due yesterday asks
for a stop. Prove someone is really on the rails, then choose whether to bring
them into today. The station's fixtures make that anomaly measurable; its
people make changing the timetable matter. The second rinsed cup makes the
question personal before the first real call.

## Story spine

1. **A claim is not a train.** The clock in Ticket Hall and the log in Staff
   Room suggest a repeating midnight. Neither a look down the tunnel nor a
   press with an empty cradle proves anything. Bring the real ceramic puck
   from Staff Room to Gauge Room and run the comparison.
2. **An observation makes a decision possible.** `CALIBRATION-STUD-F` sets
   `LOOP-OBSERVED`; it does not tune the return line, make the call, or decide
   the berth. You can go back to Ticket Hall and down to Lower Platform now.
3. **Spend time finding out whom the decision affects, or don't.** The old
   circuit can carry a voice after isolation, the paper rail proves identity
   and dates, and the two missed notes can be recovered as a physical cadence.
   None of these changes the two controls into a single correct answer.
4. **Decide at the platform.** Rescue accepts an extra stop and the changed
   records that follow. Quarantine sends the train back to its own day, safely
   but without meeting the passengers here. `SN-END-CODA` draws from what the
   player actually prepared, heard, handed over, or left in place.

## Districts and scenes

- **First station:** Ticket Hall, Staff Room, Gauge Room, Lower Platform.
  The original loop supports the shortest route. Leave the proof readable
  even for someone who never follows an optional stair.
- **Window, return line and Shared Pane:** `SN-WINDOW` carries two ambient
  fragments after proof; `SN-RING` can carry Nella's voice after line isolation;
  `SN-CURRENT` answers by tap. Shared Pane joins the Second Shift Window
  district to Old Signal Room. The child can see a wave through shut glass,
  while words need the opened sash. This choice affects expression, not safety.
- **Freight and archive:** `SN-DOCKET`, `SN-STAMP`, the double ledger and
  `SN-CLAIM-OFFICE` distinguish a cancelled stop from a call nobody made.
  Dates on the real ticket and the evidence held by Venn are different facts.
  Showing an item leaves it in hand. Giving it to Venn is a different act.
- **Workers' infrastructure:** the relief line can deliver real warmth; the
  glass round tests the draught and lets a wedge secure a shortcut; the cistern
  catches a missed float and offers a dry crossing once the player manages
  flow. These let workers and material processes carry the human story instead
  of repeating the gauge puzzle.
- **Bogies on Blocks:** the fixed drawbar blocks a visible piece of twill.
  The Stretcher Bay sling can lift it safely; the pawl then holds the load.
  Venn can use the actual offcut to mend a cuff. The old rail exits never close.

## State and boundaries

- The comparison is the only prerequisite for the platform decision. Keep
  line isolation, the return acknowledgement, dates and farewell distinct.
- Treat `IN?` as authority for the ticket clipped across the ledger, the sling
  on the drawbar, the wedge or warm parcel in their actual place, and the cloth
  given to Venn. A description of having done something is not its current
  physical state.
- The finite window fragments and Calder's round are local clocks. Missing
  them must not invalidate the main ending; preserve durable evidence or a
  repeatable or alternate approach where it matters.
- `DESCFCN` here describes appearances, not actions. It does not advance the
  drawbar, start a farewell, give away the twill, or expose invisible actors.

## Where to edit

| File | Start here |
| --- | --- |
| [station-minus-one.zil](station-minus-one.zil) | Book entry, shared Zork imports and raw snapshot layout tag. |
| [dungeon.zil](dungeon.zil) | Core anchors `TICKET-HALL`, `GAUGE-ROOM`, `LOWER-PLATFORM`; optional `SN-WINDOW`, `SN-CLAIM-OFFICE`, `SN-GOODBYE-PANE`, `SN-BOGIE-FRAME`. Keep ordinary exits in declarations and honor byte-packed exit targets. |
| [actions.zil](actions.zil) | `CALIBRATION-STUD-F`, `STATION-END-POSSIBLE`, `RESCUE-SWITCH-F`, `QUARANTINE-LATCH-F`, `SN-END-CODA`; local hooks `I-SN-WINDOW`, `SN-NELLA-VOICE-F`, `SN-GOODBYE-SASH-F`, `SN-BOGIE-CONT-F` and `SN-DRAWBAR-DESC`. |

## Reuse and regressions

Reuse the separation between proof, human preparedness and the final choice.
For a spatial scene, borrow the split between seeing, reaching, and using
something *on* a fixture, not the particular sling, cuff or prose.

- [Core ZIL route](test/test-walkthrough.zil): premature control use, both
  endings and restart are independent of the annex.
- [Overheard](test/test_walkthrough_overheard.lua) and
  [Shared Pane](test/test_walkthrough_shared_pane.lua): wait or leave, replay,
  distinct sound and sight, and the two farewell modes under either decision.
- [Relief](test/test_walkthrough_relief_line.lua),
  [Glass](test/test_walkthrough_glass_round.lua),
  [Cisterns](test/test_walkthrough_thaw_cisterns.lua) and
  [Bogie/cuff](test/test_walkthrough_bogie_cuff.lua): wrong order, real custody,
  offstage or reverse behavior, and return or restore.
- If rearranging object IDs or saved declarations, bump the raw layout tag
  and check old command-history replay as well as a fresh native save.
