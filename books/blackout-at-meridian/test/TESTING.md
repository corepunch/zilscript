# Meridian walkthrough evidence

Spoilers for the district rescues and finale.

[The city walkthrough](test_walkthrough_city.lua) combines a typed clinic
crew route with a companion-only market crew route. It enters 32 unique
rooms, including Tool Stall on the run that needs the chock. Both runs start
at Dispatch, rescue the tram, and take control of the relay before visiting
the districts. Run it from ZILScript with
`lua books/blackout-at-meridian/test/test_walkthrough_city.lua`.

The first console action leaves the game active. One roof report leaves the
Heights steps closed. The typed run also tries to dispatch the crew twice
and to remove an installed link. The crew stays on the first call and the
link stays in its mount. The horn answers with a different first voice on
each route, and the ending follows the district the crew helped.

An independent reader reached the finale with both crew assignments on fresh
saves, once as Lens and once as a named Bulwark. Those sessions identified
clues that needed more precise wording, a roof control that reported on
examination, and room descriptions that lagged behind the puzzle state.
The walkthrough checks the revised cues, controls, and descriptions.

## Meaningful city objects

The district routes use 37 distinct objects. Their interactions reveal
usable information, expose a necessary tool, rescue someone, or change a
route. This is the playable audit. The source inventory additionally
includes original profiles, scenery, and other opening objects.

| Area | Exercised nouns | Count |
| --- | --- | ---: |
| River approach | Flood gauge, yard wheel, pump chest, ferry hook, ferry line, deckhand, clinic lever, market lever, quay manifest, detour board, incident board | 11 |
| Clinic | Bay intercom, hand pump, ramp rail, ward card, supply cabinet, insulated link, clinic patients, ward trolley, ward repeater, roof plate | 10 |
| Market | Load board, market cart, wheel chock, awning strap, stallholders, rescue bench, battery locker, buffer cell, roof beacon | 9 |
| Heights | Circuit ledger, booster mount, buffer socket, crossover horn, transfer drum, inspection latch, feeder handset | 7 |

[Exact command sequences](city_walk.lua) start from the relay after the first
successful console action. The pregame reader test covers the move from the
relay to River Stairs through the app's story loader. The battle tests cover
all three hero profiles, successful bypasses, drone combat, the recovery kit,
and defeat.
