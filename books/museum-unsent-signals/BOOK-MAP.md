# The Museum of Unsent Signals

## Promise

A museum is about to turn off its old relay. On the last shift, the player
finds a human voice on a supposedly blank spool. Recover why the message
was kept, and decide how to acknowledge it without claiming or exposing it.
No deadline should force a listener to hurry; quiet is an authored outcome,
not an empty response.

## Story spine

1. **Admissions:** the caretaker's note on `MUSEUM-PLAQUE` sends the
   player after the blank wooden spool. It teaches the house rule rather
   than unlocking a key.
2. **Dead Letters:** tilt `RETURN-LENS` toward light to expose the three-cut
   rule, and take `MESSAGE-SPOOL`. Examining the edge helps the player read
   the evidence; a catalogue description alone is not enough.
3. **Signal Booth:** physically seat the spool in `READING-BASIN` and press
   `AUDITION-STUD`. It is possible to hear the voice before understanding
   the address, but only an informed audition arms the two sending keys.
4. **Decision:** `RETURN-KEY` sends a new private acknowledgment, while
   `MEMORIAL-KEY` shares only the interval of silence under the dome. Both
   endings leave the recorded voice and address private.

Quiet Hall is an optional stop adjacent to this spine, not an evidence
gate. See [walkthrough.txt](walkthrough.txt) for the 12-command example.

## Districts and scenes

| Spine entrance | Optional lesson or action |
| --- | --- |
| Admissions up, `MS-REGISTER-LANDING` | Compare a dummy return tone in the registry. A practice lead never carries a real destination. |
| Dead Letters east, `MS-ACCESSION-WALK` | Mask a public listing in the conservation stores while leaving the slip physically present. |
| Quiet Hall north, `MS-DOME-FOOT` | Demonstrate that the public feed is isolated rather than assume a broken speaker. |
| Dead Letters north, `MS-WORKERS-GATE` | Fit a hand prism to read training marks; this does not decode the spool. |
| Admissions south, `MS-NIGHT-ENTRANCE` | Set an arrival time but leave the blank timetable cell blank. |
| Quiet Hall west, `MS-NIGHT-STAIR` | Dim the final-watch lamp to rehearse a quiet closing, or open it again and light the stairs. |
| Accession Walk north | Mira Dace shows how a returned case can be accounted for without putting its borrower on display; remove the case and verify the public status reverses. |
| Quiet Hall stair / Cork Corridor | Run the cylinder along the transfer rails to either real catch, and roll it on the pattern bed. Mira explains why the stairs have a quiet gap, not who spoke on the recording. |
| Receiving table / Quiet Hall bench | Show the old spool to Mira. She recognizes the fold, not the speaker, and tells of sitting with her sister. Try the same bench again; the change is in how you sit and listen. |

## State and boundaries

- `LENS-READ` means the player exposed the legend; `SIGNAL-HEARD` means
  the marked spool has been understood during audition. `ROUTE-ARMED?`
  also needs `IN? MESSAGE-SPOOL READING-BASIN`. Removing the spool
  disarms the keys without erasing knowledge.
- The ending handlers set `MUSEUM-END`; `MS-DISTRICT-CODA` can acknowledge
  optional work but must not change the choice or transmit source audio.
- `MS-LOAN-IN-CUSTODY?` derives the case return from physical placement.
  `I-MS-TRANSFER-RUN` moves `MS-RUN-CYLINDER`, not `MESSAGE-SPOOL`, and
  resolves even if the player is elsewhere. Both catches permit recovery.
- `MS-MIRA-BENCH` records the bench conversation; it neither identifies
  the originator nor grants booth permission. Keep visitors, training
  equipment and private recordings distinct.

## Where to edit

- [dungeon.zil](dungeon.zil): topology, nouns and local globals,
  metadata such as container flags, and the starting locations of both media.
- [actions.zil](actions.zil): use `RETURN-LENS-F`, `READING-BASIN-F`,
  `AUDITION-STUD-F` and `ROUTING-READY` for the core, `MS-MIRA-F` and
  `HALL-BENCH-F` for the personal thread, `MS-DISTRICT-CHOICES` when an authored
  companion offers directions. Do not route all new reactions through the booth.
- [museum-unsent-signals.zil](museum-unsent-signals.zil): book entry and
  raw `SNAPSHOT-LAYOUT`; [DESIGN.md](DESIGN.md) expands on the service loops.

## Reuse and regressions

Reuse the distinction between showing an object and using it as a means of
transmission. A blank cell, an unplayed reply or a person who sits without
asking a question can be purposeful. New exhibits should demonstrate privacy
in their own material, not reveal more content from the private spool.

- [Native ZIL route](test/test-walkthrough.zil),
  [reader](test/test_walkthrough_reader.lua) and [companion](test/test_walkthrough_companion.lua):
  verify unauditioned and unloaded requests, and both original outcomes.
- [Districts](test/test_walkthrough_districts.lua),
  [loan custody](test/test_walkthrough_loan_custody.lua),
  [Mira and the bench](test/test_walkthrough_mira_bench.lua) and
  [transfer run](test/test_walkthrough_transfer_run.lua): wrong prop, reversal,
  returning to earlier rooms, and offstage recovery. After layout changes,
  test raw checkpoint rejection separately from replaying old commands.
