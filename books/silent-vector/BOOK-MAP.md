# The Silent Vector: story architecture

Developer map. **Spoilers throughout.** [Walkthrough](walkthrough.txt) runs
the native parser; [DESIGN.md](DESIGN.md) records the playable premise and
why the expanded Asterion districts are evidence rather than errands.

## Promise

Asterion's engineer remembers holding the hand of a fifth person. The crew
list and physical station say there were four. Be competent at engineering
while the most intimate evidence becomes inadmissible. Machines bound what
can be known; neither the machines nor the ending settle whether Lena, the
reconstruction, counts as a person.

## Story spine

1. **Restore pressure control.** Reset the tripped breaker in the restraint
   cradle. Its mechanical telltale supplies the first external reading and
   releases the way into Habitat Junction. The memory remains vivid.
2. **Measure an independent trace.** Take the physical witness strip from
   the archive recorder and use the comparator in the lab. The pressure and
   count remain continuous through the remembered accident. Present the
   compared foil to Ivo in the galley; that obtains consent to evacuate,
   not consent to dismiss the remembered person.
3. **Prepare cold custody and sever reception safely.** Seat the coolant
   pump fitting with the calibrated wrench. Fit the real null spool to
   terminate the incoming bus before cutting with held ceramic shears.
   Isolation allows access to the receiver and wafer without playback.
4. **Establish origin and prepare departure.** Inspect the engraved wafer
   index, place the actual wafer in the cooled archive, and arm the physical
   rendezvous beacon. Senn's confession and the crew's reactions deepen the
   cost of the decision, rather than replacing a measured fact or preparation.
5. **Commit only at the cold-core console.** Preserve means unpowered,
   guarded custody and an ongoing duty to refuse playback. Erase destroys
   the sample and the chance to study it. Both save the four crew and leave
   a physical warning. Neither repairs the implanted grief.

## Districts and scenes

- **Habitat and crew:** `CRADLE`, `HUB`, `GALLEY` and clinic form the
  residential loop. Mara keeps a clinical count, Ivo needs to see evidence,
  and Senn is implicated through his own account and the sample. The hub
  is a return to familiar systems, not a scene-select menu.
- **Physical archive and comparison lab:** `RECORDS` and `LAB` separate a
  physical artifact from its measurement. Reading or holding the strip
  isn't the comparison, and talking isn't showing.
- **Service spine and receive end:** the torque shop provides complementary
  tools; `RELAY`, `QUARANTINE` and `CORE` teach containment before access.
  The readback instruments support observation without playing a signal.
- **Expansion evidence routes:** old instrument ring and ward provide the
  pressure and sleep records. Ground the retired bridge after terminating
  the main bus to expose the optical index. Screen the cargo tray before
  sealing these independent records at the press. The pressure-reference
  cut and evacuation ladder are shortcuts, not interlock bypasses.
- **Launch cupola and decision:** `LAUNCH` establishes mechanical rescue
  and moves Mara to prepare for it. The player returns to `CORE` for the
  irreversible decision. A bound records packet changes either coda.

**Ward pressure cut (optional).** Air Plenum Lobby down ↔ Clinic west. Observe a real pressure volume, isolate the return, and lock a traversable treadway without making another recording. The contact strip explains a physical trace but does not adjudicate Lena.

## State and boundaries

- `PROOF`, `CONSENT`, `COOLING`, `TERMINATED`, `ISOLATED`,
  `ORIGIN` and `EVAC` record distinct facts. Readiness also checks the
  wafer's real location: removing it from the archive makes commitment
  unavailable, even after evacuation was prepared.
- Keep the memories plausibly intimate but clearly distinguish them from
  actual room contents, readings and parser scope. Do not introduce a
  timer that kills the player or a required hallucinated noun.
- `VX-BOUND-PROOF` expands the public account; it is not an implicit gate,
  alternate decoder, replacement for Ivo's consent, or vote on custody.
- The beacon, the console's physical cover/interlock and the final verb
  have differing jobs. Preparing or inspecting anything must never commit.

- The [pressure-cut test](test/test_walkthrough_pressure_cut.lua) checks both entrances, reversal and saving on the actual treadway. The new volume and fixture are book-local and do not set existing radio authenticity or either ending.

## Where to edit

| File | Start here |
| --- | --- |
| [silent-vector.zil](silent-vector.zil) | Entry, shared Zork imports and raw snapshot layout. |
| [dungeon.zil](dungeon.zil) | Exits around `CRADLE`, `RECORDS`, `LAB`, `RELAY`, `QUARANTINE`, `CORE`, `LAUNCH`; real locations of `STRIP`, `BUS`, `WAFER` and `COLD-ARCHIVE`. |
| [actions.zil](actions.zil) | `BREAKER-F`, `V-COMPARE`, `V-SHOW`, `V-FIT`, `BUS-F`, `ARCHIVE-F`, `BEACON-F`, `READY-TO-END`, `V-PRESERVE`, `V-ERASE`, `VX-BIND-PROOF`. |

## Reuse and regressions

Reuse the pattern of evidence acquired, measured and shown as three
different verbs; and an explicit irreversible choice after reversible or
repeat-safe preparation. The emotional effect comes from agreement on
the measurement without agreement on what that measurement means.

- [Parser story](test/test_walkthrough_story.lua) and
  [out-of-order](test/test_walkthrough_out_of_order.lua) prove that curiosity
  and early mistakes do not substitute for or permanently block requirements.
- [Preserve](test/test-preserve.zil), [erase](test/test-erase.zil) and
  [commitment](test/test-commitment.zil) cover the distinct final verbs and
  the rejection of incomplete or invalid commitment.
- [Expanded districts](test/test_walkthrough_districts.lua) and
  [adversarial walkthrough](test/test_walkthrough_adversarial.lua) exercise
  alternate wording, secondary proof and old safety boundaries.
