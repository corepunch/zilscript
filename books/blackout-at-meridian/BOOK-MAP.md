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
| Dispatch → bridge | The rescue strap steadies the tram; rescuing the passengers opens the east route. | Conditional exit from `BRIDGE`; `TRAM-F`. |
| Bridge → relay | Aim the inspection lamp so the drone looks away; use the lever to take control. | `MD-RELAY` opens the river stairs. This is clearance, not victory. |
| Riverbank → Triage Junction | Raise the platform, secure the ferry line, rescue Inez, and send one signal. | `MD-CREW` chooses clinic or market; Inez physically travels before she can help. Read the quay manifest for both rescues. |
| Clinic and market, either order | Raise the ramp and evacuate the ward; clear the loaded cart and bring down the stallholders. Each roof must report. | The clinic releases the insulated link, the market the buffer cell; the two reports open the Heights. |
| Heights → relay | Seat both supplies, confirm the horn, test the transfer, and report from the feeder. | `MD-CLEAR` allows the final lever. `MD-CITY-ENDING` reports who received help and any earned side beats. |

The two crew routes are alternatives, not separate campaigns. The
clinic's pump and market's wheel chock keep the district without a
crew playable. The prepared main routes show no numeric status or
rolls. The older risky rescue/combat and explicit status requests are
still available; don't put them back into mandatory play.

## Districts and scenes

| Area / entrance | What belongs here | Optional handoff or consequence |
| --- | --- | --- |
| Lower bridge, down after the tram rescue | Handover porch, rescue cot, recessed hatch, and handwheel arch. The boy wants to be the one offering a hand. | Moving the unoccupied cot exposes the same wheel; only relay clearance permits the dry River Stairs shortcut. |
| Relay south | Inspection cradle, two sills, retaining pin, tool cup, and foot stair. Salma has work to do even without the player. | The real chalk can fall into the upper net and be recovered. A mark is recorded only if it is left at the survey bench. |
| River Stairs down / Eel Steps east | Tide level, maintenance gate, flood-rail walk and drifting pennant. | The same pennant can be caught early or recovered downstream; hanging it calls Nabil to open a dry route. |
| Ambulance Bay east | Clinic's optional stair/roof loop and the rehearsal below Toy Repair and Recovery Nook. | The felt changes the practice bell; Mina chooses a note and can keep it on the hook. Showing the bell is not giving it away. |
| Market Arcade up | Working balconies, packing nursery, cold-store crossing. | Stallholders' safety precedes the crossing; a real brace and an open route can change the final view. |
| Footway Arch down | The civic shelter, coat ramp, sorting loft and return nook. | An overheard exchange can be missed; Jude can still explain. Heat dries a real claim which can be filed or taken back. |
| Heights Steps up | Watch posts and dry catwalk around the main transfer route. | The Watch can use the extra link once the transfer is tested; never make it a second feeder sequence. |

## State and boundaries

- `RESCUED` and `MD-RELAY` are separate opening gates. A new route below
  the bridge must not bypass either. `MD-UNDERBRIDGE-OPEN` is only the
  optional door latch; the wheel fits a real stem and can be returned.
- `MD-DISPATCH-CREW` and `I-MD-CREW-WALK` own travel. `MD-CREW` is the
  chosen destination, while `MD-CREW-PHASE` records arrival. A missed
  spoken update never moves the crew back or grants help too early.
- `I-MD-INSPECTION-CRADLE`, `I-MD-PENNANT-DRIFT` and
  `I-MD-CLAIM-DRY` are separate processes. Logic reads where the real
  object is; text follows that state and only prints within earshot.
- The coat clips, signal arm, bell hook, and survey bench are real
  supports. Check contents rather than adding a parallel outcome flag
  just to print the ending. The rescue chain never requires these gifts.

## Where to edit

| Work | Source and search anchors |
| --- | --- |
| Move a route or improve an entrance | [places.zil](places.zil): `BRIDGE`, `MD-TRIAGE`, `MD-HANDWHEEL-ARCH`, `MD-INSPECTION-CRADLE`. The actual exit properties drive navigation. |
| Change how a thing responds or how access is blocked | [things.zil](things.zil): `TRAM-F`, `MD-SEND-CREW`, `MD-SUPPLY-WELL-CONT`, `MD-TURN-ESCAPE-STEM`. Portable wheel, felt and pennant in [rarities.zil](rarities.zil). |
| Change who is present, what they want, or what they say | [people.zil](people.zil): `MD-DECKHAND-F`, `MD-INEZ-APPEARANCE`, `MD-YELLOW-BOY-F`, `MD-JUDE-F`. Drone in [monsters.zil](monsters.zil). |
| Change timing or the ending | [events.zil](events.zil): `MD-DISPATCH-CREW`, `I-MD-CREW-WALK`, `MD-CITY-ENDING`. State declarations in [constants.zil](constants.zil). |
| Add a genuinely supported parser phrase | [syntax.zil](syntax.zil) binds the phrase, [verbs.zil](verbs.zil) is for generic local verb handling, and the target object's action performs the work. Don't add parallel choice menus. |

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
