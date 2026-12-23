# Blackout at Meridian: book map

Authoring notes with spoilers. For commands and complete runs see
[walkthrough.txt](walkthrough.txt); for the particulars of the tools and
rescues see [DESIGN.md](DESIGN.md).

## Promise

A city loses power and an unnamed responder helps its people start
looking after each other again. The opening teaches how to observe a
hazard and change it with things already in reach. The middle asks
where to send one crew. The city needs both districts, so neither
answer erases the work on the other side.

## Story spine

| Beat | Opens or changes | Where the next beat reads it |
| --- | --- | --- |
| Meridian Bridge | The strap steadies the tram. The passengers still need help reaching the net. | Conditional exit from `BRIDGE`; `TRAM-F`. |
| Bridge → relay | The drone follows the inspection lamp, leaving the lever clear. | `MD-RELAY` opens the route west to the ferry. |
| Riverbank → Triage Junction | The tide slate explains the pump. The hook secures the ferry once the platform rises. | Inez can answer one call. Her notes in the quay manifest matter in both districts. |
| Clinic and market, either order | Raise the ramp and brake the ward trolley. Brace the bench below the high stalls. | The bay intercom and roof beacon carry the all-clears. The link is in the ward and the cell is on the market roof. |
| Heights → relay | Seat both supplies, confirm the horn, test the transfer, and report from the feeder. | `MD-CLEAR` allows the final lever. `MD-CITY-ENDING` reports who received help and any earned side beats. |

The crew can lift the receiving ramp or clear the market aisle. The hand
pump and rescue bench remain usable without them. The dispatch changes
where Inez appears, what she says and which crew answers first at the lookout.

## Districts and scenes

| Area / entrance | What belongs here | Optional handoff or consequence |
| --- | --- | --- |
| Bridge, down after the rescue | Handover Porch and Handwheel Arch | The cot blocks the hatch. After relay clearance the wheel can open the service door for the crew. |
| Relay, south | Inspection Cradle | The keeper protects the chalk tube during travel. The net catches it if loose. The inspection bench is at Feeder Landing. |
| Ferry Landing, south | Tide Arcade, Drowned Reading Room and Pump Walk | The library pennant fits the signal arm at Turn Arch. Nabil checks the low step for people coming ashore. |
| Quay Shelter, west | Sorting Loft | The wet claim identifies a missing coat. The return clips let the queue see it. |
| Ambulance Bay, east | Bell Bench and Rehearsal Landing | The felt changes the bell's sound. Mina can reach it on the low hook. |
| Triage Junction, up after both reports | Heights Steps through Feeder Landing | The ledger identifies the two parts. Both crews answer at the lookout before the transfer test. |

## State and boundaries

- `RESCUED` and `MD-RELAY` are separate opening gates. A new route below
  the bridge must not bypass either. `MD-UNDERBRIDGE-OPEN` is only the
  optional door latch; the wheel fits a real stem and can be returned.
- `MD-DISPATCH-CREW` and `I-MD-CREW-WALK` own travel. `MD-CREW` is the
  chosen destination, while `MD-CREW-PHASE` records arrival. A missed
  spoken update never moves the crew back or grants help too early.
- `I-MD-INSPECTION-CRADLE` moves the cradle and `I-MD-LOW-WALK`
  gives Nabil time to check the step. The coat claim dries when handled.
- The coat clips, signal arm, bell hook, and survey bench are real
  supports. Check contents rather than adding a parallel outcome flag
  just to print the ending. The rescue chain never requires these gifts.

## Where to edit

| Work | Source and search anchors |
| --- | --- |
| Move a route or improve an entrance | [places.zil](places.zil): `BRIDGE`, `MD-TRIAGE`, `MD-HANDWHEEL-ARCH`, `MD-INSPECTION-CRADLE`. The actual exit properties drive navigation. |
| Change how a thing responds or how access is blocked | [things.zil](things.zil): `TRAM-F`, `MD-SEND-CREW`, `MD-SUPPLY-WELL-CONT`, `MD-TURN-ESCAPE-STEM`. The rescue strap is in [rarities.zil](rarities.zil). |
| Change who is present, what they want, or what they say | [people.zil](people.zil): `MD-DECKHAND-F`, `MD-INEZ-APPEARANCE`, `MD-YELLOW-BOY-F`, `MD-JUDE-F`. Drone in [monsters.zil](monsters.zil). |
| Change timing or the ending | [events.zil](events.zil): `MD-DISPATCH-CREW`, `I-MD-CREW-WALK`, `MD-CITY-ENDING`. State declarations in [constants.zil](constants.zil). |
| Add a genuinely supported parser phrase | [syntax.zil](syntax.zil) binds the phrase, [verbs.zil](verbs.zil) is for generic local verb handling, and the target object's action performs the work. Don't add parallel choice menus. |
| Change a clue | [verbs.zil](verbs.zil) handles the main route. [misc.zil](misc.zil) selects optional scenes by room in `MD-OPTIONAL-HINT`. |

## Reuse and regressions

- Borrow “one crew, two valid places to send it”: make the choice
  alter who is actually present, and give each unstaffed route a fair
  physical alternative. See [both quiet routes](test/test_walkthrough_anonymous_rescue.lua).
- Borrow the cot when seeing must not imply reaching. Keep the blocked
  object addressable, intercept direct/implicit taking, and undo the
  obstruction physically. See [native cot tests](test/test-object-rescue-cot.zil)
  and the [underbridge route](test/test_walkthrough_underbridge.lua).
- Borrow moving cargo or recoverable water, not these particular clues
  or prose. See [cradle](test/test_walkthrough_inspection_cradle.lua),
  [pennant](test/test_walkthrough_river_pennant.lua),
  and [rehearsal](test/test_walkthrough_rehearsal.lua).
