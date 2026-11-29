# Sanitarium (Blackwood Horror): story architecture

Developer map. **Spoilers throughout.** [Walkthrough](walkthrough.txt) is the
playable transcript; [original investigation](horror-walkthrough.md) and
[optional expansion](EXPANSION.md) explain how evidence crosses districts.

## Promise

Repeated dreams lead you to Blackwood Sanitarium. The horror is not just
finding a figure at an altar; it is discovering who made the person a case
number and whether their account can leave the building. Keep bodily danger,
the fact of release, and how well the player understands the release separate.

## Story spine

1. **Approach a closed history.** Enter from the gate. The file in Reception
   and the admissions trail name Patient 189; different objects expose what
   happened, what the staff wrote, and what the institution concealed.
2. **Collect the means to help, and get out of the cold.** The scalpel opens
   the route to the morgue serum and later the chapel's box. In the service
   basement, light an oil lantern, fuel and light the boiler, then go through
   the flooded approach to the thawed cabinet for the syringe. The director's
   key trail opens the chapel. The serum, syringe and relic converge there.
3. **Optionally corroborate the witness.** The admissions receipt lets you
   route the service return. The witness reel reveals a filing phrase after
   the path is correctly set. Combine it with the named witness and the
   dated order to recover Vale's signed statement from the register.
4. **Meet Patient 189 at the chapel.** Show and keep the actual statement if
   seeking the testimony resolution. The resolution requires the relic,
   serum and syringe at hand. Prior knowledge changes what the player
   understands, even though the material act of freeing the patient remains
   possible without the statement.
5. **Optionally leave proof outside.** Independent departure and film records
   can be posted. They add a public consequence, not a new ritual or cure.

## Districts and scenes

- **Entrance and admissions:** Reception, Records Annex, Intake, Index Room
  and Reading Room form a record trail, not interchangeable note pickups.
  The operating theater reconnects to the original medical wing.
- **Medical wing and basement:** the morgue supplies serum; fuel, light and
  heat change the old lower approach. The isolation ward, electroshock
  theater and observation deck explain what the documents abstract away.
- **Service wing and night staff:** linen landing, switchroom, cable gallery
  and listening room separate routing from playback. Later, Night Office
  and Testimony Room link the voice to a name and date. The garden shutter
  joins two real sides of the building.
- **Director, garden and chapel:** opening the safe makes the chapel
  accessible; physical tools, patient knowledge and testimony have different
  jobs there. The garden also connects optional routes and offers refuge.
- **Counter-investigation:** service road and dispatch, laundry press,
  disputed measurements and garden shelters show the sanitarium as a
  workplace. The covered walk's boundary bell has a real cord/cloth state;
  inspecting an attachment is different from moving it.

**Visiting Passage (optional).** Patient Ward east ↔ Overgrown Garden west. The weighted partition masks the quieter sill without blocking the route. A felt clog or the old portable hood damps it; the ward drawing and Patient 189 can then read differently.

## State and boundaries

- `PATIENT-189-RESOLUTION-F` checks the patient's actual room and usable
  equipment. `PATIENT-LORE` changes recognition; `BLACKWOOD-STATEMENT-SHOWN`
  plus the physical statement affects testimony. Neither is a substitute
  for equipment. `BH-PUBLIC` adds a separate records coda.
- Cold exposure is a local hazard for the morgue and the unthawed water
  route, with warning and recovery. Boiler heat has a physical job; don't
  turn the whole annex into an exposure route or make optional corroboration
  cost mandatory cold turns.
- The patient also has autonomous behavior. It must not turn a missed line
  into a permanent lock on a scene. Keep NPC awareness, surface cues and
  progression facts distinct.

- `BH-VISIT-HEARD` is durable understanding, not lore or access. Current sound reads the pad’s actual location. Find `BH-VISIT-APRON`, `BH-VISIT-SILL`, `BH-VISIT-LEAF-F` and `BH-VISIT-PINE-F`; test the [sill](test/test-object-visiting-sill.zil) and [visit](test/test_walkthrough_visiting_passage.lua).

## Where to edit

| File | Start here |
| --- | --- |
| [blackwood-horror.zil](blackwood-horror.zil) | Entry, shared Zork imports and raw layout contract. |
| [dungeon.zil](dungeon.zil) | Core chapel and ward, `TESTIMONY-ROOM`, `BH-WAITING-SHELTER`, boundary-bell district. Declare objects and real connections here. |
| [actions.zil](actions.zil) | `I-COLD-EXPOSURE`, `I-PATIENT-AUTONOMY`, `PATIENT-189-F`, `PATIENT-189-RESOLUTION-F`; `BLACKWOOD-SELECTOR-F`, `BLACKWOOD-REEL-F`, `BLACKWOOD-REGISTER-F`; the `BH-*` counter-record chain. |

## Reuse and regressions

Reuse witnesses who preserve different kinds of evidence, the warning and
retreat loop for a physical hazard, and a consequence for corroboration
beyond the core victory. Do not copy the late-game equipment combination or
attach a general sanity system just to reproduce the atmosphere.

- [Original parser route](test/test_walkthrough_story.lua) exercises bad
  order in routing and testimony, the two sides of the shutter and the
  testimony ending. Preserve a route without that evidence as well.
- [Expansion replay](test/test_walkthrough_expansion.lua) covers the public
  record, wrong order and independent optional districts.
- [Cold hazards](test/test-round-6-hazards.zil) and
  [boundary bell](test/test-object-boundary-bell.zil) cover survival and the
  spatial fixture's restoration and state-dependent behavior.
