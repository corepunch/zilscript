# The Midnight Ledger: Book Map

## Promise

At a midnight harbor auction, decide where, when, and by whom a brass astrolabe
was removed from a sealed crate. Ives is being pressed to accept the loss from
his wages. The player establishes three independent facts from the scale, the
original ledger, the assay seal, the key cabinet, and the public shift register,
then records a finding in the hearing chamber.

## Seven-room route

`VESTIBULE` connects to `CHAMBER` and `CLOAKROOM`. The chamber connects to
`SCALEHOUSE`, `RECORDS`, and `REGISTRY`; the records room opens north to `CAGE`.
Every route is reversible. `test/test_walkthrough_annexes.lua` walks each exit
out and back. The two endings are the supported finding against Orr and the
recoverable, unsupported finding against Ives.

## Evidence boundaries

The evidence panel requires scale plus ledger for WHEN, cabinet plus assay seal
for WHERE, and the signed register for WHO. Only the complete reconstruction
sets `CASE-READY`. A correct finding restores the astrolabe and reaches
`THE END: THE WEIGHT OF THE RECORD`; trying the Ives tab leaves the hearing open
so the player can reconsider.

## Where to edit

- [dungeon.zil](dungeon.zil): the seven rooms, evidence objects, and exits.
- [actions.zil](actions.zil): evidence observation, the panel, finding tabs, and
  companion choices.
- [test/test_walkthrough_story.lua](test/test_walkthrough_story.lua): both
  outcomes and typed/companion parity.
- [test/test_walkthrough_register.lua](test/test_walkthrough_register.lua):
  testimony and natural evidence commands.
- [test/test_walkthrough_regressions.lua](test/test_walkthrough_regressions.lua):
  early panel checks and parser recovery.
- [test/test_walkthrough_annexes.lua](test/test_walkthrough_annexes.lua):
  bidirectional room access.
