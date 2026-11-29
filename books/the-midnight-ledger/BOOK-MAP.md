# The Midnight Ledger: Book Map

## Promise

At a midnight harbor auction, distinguish what changed, when, and who could
reach it. A brass astrolabe is missing from a sealed transit crate and the
porter's wages are at risk. The suspense comes from making a public finding
robust enough to protect a person, not beating a timer. Spoilers below.

## Story spine

1. **Hear the default accusation.** Auction Vestibule has the public
   notice; the Cloakroom has Porter Ives, who has been asked to sign for
   the loss. Clerk Venn in the Hearing Chamber explains the standard
   rather than choosing a culprit.
2. **Establish WHEN.** The scale has the weight change and the midnight
   ledger records the interval. A wall clock is a plausible distraction;
   its reading does not replace the paired primary records.
3. **Establish WHERE and WHO.** The cabinet and syndicate seal explain
   how an assessor's key can open the assay hinge without breaking the
   dispatch mark. Read the public shift register to determine whose key
   was out through the interval. Asking Orr about the register without
   reading it does not establish that fact.
4. **Make the finding in public.** Turn the evidence panel only after the
   evidence behind the three columns is present. Turning Ives's tab exposes
   the contradiction and leaves both choices available. Turning Orr's tab
   produces the recovered instrument and ends the hearing.

The seven original rooms remain sufficient. The [walkthrough and
atlas](walkthrough.txt) show a 25-command route and samples of 70 rooms.

## Districts and scenes

| Optional circuit | Entrance | What changes through play |
| --- | --- | --- |
| Quay | Vestibule west | Compare freight tracks, inspection flag and tide; a route could admit a document sleeve without admitting a second crate. |
| Workers' rooms | Cloakroom east | Work out which hours were withheld, then file an appeal without making Ives admit liability. |
| Independent clocks | Weigh Room west | Trace a second pulse and obtain a portable impression; compare it to the actual scale printer before giving it to Venn. |
| Arbitration offices | Records east | Bind and authenticate a correction while leaving the original ledger page unchanged. |
| Packing workshop | Transit Cage north | Match hinge template, oil and chalk, then try the procedure on a practice latch rather than tampering with the exhibit. |
| Bidders' rooms | Registry north | Distinguish a reservation and a payment guarantee from authority to take possession early. |
| Dispatch annex | Registry east | Learn which shipment was accepted and prepare the instrument's return to public custody. |

Optional circuits connect across the public buildings. These shortcuts
change travel, never whether the hearing can be concluded.

**Witness passage (optional).** Break Room east ↔ Window Seat Archive east. Looking at the same narrow slot from different sides gives a fair reason to correct Nell’s impression of a cuff. Ives can read her copy without the tribunal seeing new proof.

## State and boundaries

The panel checks `SCALE-SEEN` and `LEDGER-READ` for WHEN, `SEAL-SEEN` and `CAB-SEEN`
for WHERE, and `REG-READ` for WHO. Only the verified reconstruction sets
`CASE-READY` and reveals the tabs. A duplicate, a motive or an optional return
form does not write a core column. `LDG-RETURN-DETAIL` selects one applicable
optional payoff in a fixed priority order; an independently filed pulse
impression can add its own line. There is no score or deadline.

- `LDG-WITNESS-SLOT-F`, `LDG-AIRING-ARM-F`, `LDG-NELL-F`, `LDG-NELL-COPY-F` and `LDG-IVES-READ-COPY` own the scene. `LDG-SAW-CUFF`, `LDG-TRIED-RACK` and `LDG-IVES-HEARD-COPY` are independent of the case. See [slot probes](test/test-object-witness-slot.zil) and the [witness route](test/test_walkthrough_witness_passage.lua).

## Where to edit

- [dungeon.zil](dungeon.zil): the hub `CHAMBER`, scale, cabinet, seal, register
  and panel objects, and the LDG-prefixed circuit topology. Keep the primary objects
  reachable through the ordinary hearing route.
- [actions.zil](actions.zil): `MSCALE-F`, `MLEDGER-F`, `MCAB-F`, `MSEAL-F` and
  `MREG-F` are primary observation handlers. `MPANEL-F`, `MIVES-TAB-F` and
  `MORR-TAB-F` control adjudication. `V-LDG-COMPARE` and
  `LDG-PULSE-IMPRESSION-F` handle the portable impression and its filing.
- [the-midnight-ledger.zil](the-midnight-ledger.zil): shared Zork imports
  and snapshot layout. [DESIGN.md](DESIGN.md) gives branch intent.

## Reuse and regressions

Reuse independent evidence columns and the recoverable wrong verdict.
Findings are actions on a place and its objects, not dialogue buttons that
know the answer. Preserve the distinction between recording a fact and
filing corroboration. Check [the short case](test/test_walkthrough_story.lua),
[early panel and witness boundaries](test/test_walkthrough_register.lua),
[recovery and native parser behavior](test/test_walkthrough_regressions.lua)
and [annex prerequisites and restore](test/test_walkthrough_annexes.lua).
