# The Last Broadcast: Book Map

## Promise

On a stormbound island in 1936, prove what happened during a wireless
appeal without confusing a voice on air with a body in a room. The visiting
insurance investigator tests machines and testimony against things that can
be handled. People have work to finish while they wait to find out what will
become of the station. Spoilers below.

## Story spine

1. **Establish the interval.** Saint Bride Landing leads to the Hall, which
   connects the office, studio and kitchen. The stopped office clock offers a
   tempting murder time; the generator's voltage chart makes it an electrical
   event instead.
2. **Separate sound from presence.** Explore the studio, control room,
   cutting room, archive and workshop. Fit the playback stylus, hear the
   lacquer disc, then match the physical disc to the cutter register.
   Ruth's recollections change as that account becomes testable.
3. **Put a person on a path.** Open and actually cross the office service
   hatch. Compare the repaired boot heel to the passage mark and the notched
   cutter counterweight to the wound. The wage ledger supplies motive, not
   identity. The dated dressing and telegraph challenges test the other
   witnesses' intervals.
4. **Reconstruct, then choose.** The casebook states the established facts
   without naming the killer. Accusing Ada in person after the reconstruction
   ends the case. A premature or unsupported accusation leaves it open.

The required route stays in the original station. The [walkthrough and
atlas](walkthrough.txt) separate the tested 104-command route from samples
of the 106 reachable rooms.

## Districts and scenes

- **Shore and service circuits (optional):** Ebb Steps leads to the fixed
  boat-hook rack and East Breakwater. The speaking port demonstrates breaking
  wind, not steady recorded wash; opening it changes sound, not evidence.
  Dubbing and cable circuits give context for air, replay and passage. The
  independent monitor and workers' accounts may be sealed in separate copies.
- **Inside the station (optional):** The fountain pen's tick travels through
  the open hatch; putting it on felt removes the tick without stopping the
  diesel. The one-shot governor beat can be missed. Ruth and Edith's blue cup
  changes from a misunderstood question to a private invitation. Showing,
  setting down and returning the actual cup are different actions.
- **Roof circuits (optional):** From Covered Eave, Agnes Pike's return-line
  bench separates a local bell from an electrically dependent bell. Paper
  records a missed beat. The low and high sightlines show Mabel Fen that a
  wet roof can make one lamp look like two; her sheet records a past
  observation, not the current lamp state.
- **Shore crew and warehouse (optional):** Ellen repairs a real oilskin before
  the messenger, Hugh Noll, can wear it. The warehouse board can drift out of
  reach, be hooked back or be recovered at the strainer. The board makes a
  crossing; the stairs are always an alternative.
- **Relief rooms (optional):** West from Reliance Shelter, the grille shows a
  parcel you cannot reach. Gallery and grille routes lead to the store; loft
  or washer paths reach Len. Bess's sister's strip can be kept separately or
  delivered inside the closed parcel with her assent. Tomas changes what he
  says about the relief, not his testimony about the killing.

## State and boundaries

Only material deductions and tested witness accounts open reconstruction.
Weather observations, warmth, charitable work and sympathetic conversation
cannot set case flags. `LB-TEA-CODA` and `LX-CODA` may add to the same ending;
neither creates a new culprit or an alternative conviction. Local turn
callbacks have exact rooms and missed-beat recovery; the case has no deadline.

## Where to edit

- [dungeon.zil](dungeon.zil): declarative exits, vocabulary and locations.
  `LB-OFFICE` and `LB-PASSAGE` share `LB-HATCH`; `LB-RELIEF-SHELF` is a real
  container. Keep packed room/global destinations within ZIP byte fields.
- [actions.zil](actions.zil): `LB-COMPARE`, `LB-COMPLETE?`, `LB-RECONSTRUCT` and
  `LB-ACCUSE` own the case. `LB-RECORD-CROSSING` separates opening the hatch
  from using it. `I-LB-RETURN-STRIKE`, `I-LB-COAT-HANDOFF` and `I-LB-BOARD-DRIFT`
  own separate finite processes. `LB-RELIEF-DELIVER` owns the optional handover.
- [last-broadcast.zil](last-broadcast.zil): shared Zork imports and the
  snapshot layout tag. See [DESIGN.md](DESIGN.md) for scene intent.

## Reuse and regressions

Transfer the distinction between actual state, who can observe it and
what it proves. A mechanism can leave a trace without proving someone's
presence; a cup can change a relationship without becoming evidence.
Recheck [the core case](test/test_walkthrough_story.lua),
[port scope and restore](test/test_walkthrough_shore_objects.lua),
[missed drift and recovery](test/test_walkthrough_drift_board.lua),
[the private cup](test/test_walkthrough_blue_cup.lua) and
[the relief loop and handover](test/test_walkthrough_relief.lua).
