# The Last Door of Battleworld: book map

## Promise

Find a way home without leaving the people of Battleworld in Doom's hands. The playable adaptation is built around rescue, relief work, and an evacuation, not around reenacting every battle. Spider-Man, Storm, and Iron Man bring different powers; the world and the physical alternatives belong to all three.

## Story spine

- **Get to shelter.** From the Heroes' Plain (`LANDING`), Magneto and the wreck lead to the copper coil and the exposed `RIDGE`. Restoring the shield relay lets people get to `CAMP`; the protected path east opens too.
- **Get the last passengers across.** Ms. Marvel's camp points to the blocked span. A hero rescue can work; the hand winch is the reliable physical route. The cleared span opens the market and the rest of the book.
- **Prepare a way home for more than one person.** The market forks to the workshop, Zsaji's village, and Doom's tower. A signal from the gatehouse sends help along the ridge or canal; relief work must then bring the families to the receiving gate. A prepared Loom is not by itself enough.
- **Resolve the last door.** The mirror and the cell offer physical ways to interrupt the Loom. The Worldship adds a distinct reversal through the converter, with its own live return circuit. Reading Doom's offer also permits accepting his private escape as a deliberately different ending.

## Districts and scenes

| District | Access and purpose |
| --- | --- |
| Plain, ridge, camp and span | `LANDING` → `RIDGE` → `CAMP` → `SPAN`. Magneto, Kang's fire, Ms. Marvel and the skiff each turn the problem from beating an enemy into getting others to safety. |
| Market, repair shop and tower | `MARKET` west to `VILLAGE`, east to `WORKSHOP`, north toward `TOWER`. The market mirror, workshop socket and Loom are distinct parts of this fork. Don't mistake Doom's projection for a combat target. |
| Evacuation corridors | `BWX-DISPATCH-YARD` north of the workshop begins the passenger record and signal chain. The village side opens `BWX-COMMONS`, with the muster and receiving side of the work. Route choice changes whom the player sees and which line answers. |
| Zsaji and the shelter districts | The village bell and Zsaji are on the main map; `BWD-HINGE` east of the ridge and `BWD-CHALK` west of Zsaji lead to independent ridge warning and bedding interventions. |
| Taa II | `BW-WORLDSHIP` (Sound Gallery) north of the tower gives access to Klaw, the converter north, the dock east and the records deck via `BWD-WAKE` above. The records intervention sends a witness echo; the dock/return-station loop prepares the converter instead. |

**Parcel shelf (optional).** Dispatch Yard east ↔ Village Commons west. Help Tavi return Lina’s tin horse through the weighted hatch or from the tray below. This is optional before dispatch, not a new rescue or muster gate.

## State and boundaries

- `BW-SHIELD` gates the ridge; `EVACUATED` denotes the **span rescue**, not the later successful city evacuation. Keep these separate from `BW-SIGNAL-ROUTE`, `BW-MUSTER-ROUTE` and `BW-EVAC-ROUTE`.
- `BW-ALIGNED` and `BW-CHARGED` unlock the two Loom methods. `BW-PLAN-READ` and `BW-RETURN-READY` matter to the converter; the latter needs a known chart, linked ballast and a received echo. `BW-WON` encodes method 1 (mirror), 2 (cell), 3 (converter), or 4 (Doom's offer). Accepting his offer is not a successful evacuation.
- Ridge, bedding and witness payoffs are separate `BWD-*` state, read by `BWD-AFTERMATH`. Don't promote them to required proofs. The village farewell and assistance text can also vary without selecting an alternate physical mechanism.
- In this book the setup room still offers three heroes. Rank checks, Health and Karma are local to `actions.zil`. A poor roll should not strand a player who can use the winch.

- Real weight and hatch state belong to `BW-PARCEL-HATCH-F` and `BW-PARCEL-SLIDER-F`. `BW-TAVI-RETURN` is local and read by `BWD-AFTERMATH`; verify the [physical shelf](test/test-object-parcel-shelf.zil) and [both routes](test/test_walkthrough_parcel_shelf.lua).

## Where to edit

- `last-door-of-battleworld.zil`: shared Zork imports, snapshot-layout ID, then local `dungeon` and `actions`.
- `dungeon.zil`: exit declarations, scoped NPCs and objects. Look for “Evacuation districts and the Worldship return route,” “The ridge shelters,” “Village bedding district,” and “Taa II records deck.”
- `actions.zil`: `BW-CAMP-EXIT` and `BW-MARKET-EXIT` own the early gates; `BW-WINCH-F` the reliable rescue; `BWX-ROUTE-LEVER-F` and `BWX-DIAL-F` the two dispatch and return decisions. Edit `BW-LOOM-F` / `BW-FINISH`, `BW-OFFER-F`, and `BW-REVERSE-F` for completion behavior. `BWD-AFTERMATH` assembles earned optional ending text.

## Reuse and regressions

Reuse the visible geography and the existing rescue/evacuation distinctions when adding a scene. Put new local interactions on the responsible actor or object before adding vocabulary to the wider parser. The reference for adaptation boundaries is [LIMITS.md](LIMITS.md); the solved route lives in [walkthrough.txt](walkthrough.txt).

- `test/test_walkthrough_story.lua` and `test/test_walkthrough_early.lua`: established route and early gates.
- `test/test_walkthrough_rescue_feedback.lua`, `test/test_walkthrough_village.lua`, `test/test_walkthrough_evacuation.lua`: rescue alternatives and feedback, village subplot, and routed families.
- `test/test_walkthrough_worldship.lua` and `test/test_walkthrough_districts.lua`: converter/offer paths and optional district states and ending text. Recheck the older endings if adding any relief payoff.
