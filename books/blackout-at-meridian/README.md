# Blackout at Meridian

Original setting, characters and prose; no licensed superhero identities.

## Architecture

The title entry loads the shared Zork parser, then the files named by
their Beyond Zork roles: `constants.zil`, `syntax.zil`, `misc.zil`, `verbs.zil`,
`events.zil`, `people.zil`, `monsters.zil`, `places.zil`, `things.zil`, and
`rarities.zil`. There are no duplicate parser or macro files. The shared
runtime needs local verb handlers loaded before syntax that extends a
shared verb; this does not change what belongs in each file.

The protagonist is anonymous. There is no
profile picker, name input or character sheet. The book does not supply
a walkthrough menu. Typed commands act on the world; the reader can
still derive ordinary navigation and object affordances.

Historical references: TSR Marvel Super Heroes (1984), seven attributes, Health and Karma sums, and percentile checks with four outcome tiers. See https://index.rpg.net/display-generalinfo.phtml?key=system&match=precise&value=Marvel+Super+Heroes . DC Heroes (1985) is a future candidate, not implemented. No source text, characters, artwork or original table graphic copied. Standard-rank percentile thresholds are derived from the historical cumulative probabilities documented at https://www.darkshire.net/~jhkim/rpg/systemdesign/dice-msh.html ; intermediate ranks round down and the extreme shift ranks are not separately modeled. The recovery rule, encounter difficulty and combat loop are independent prototype choices. This is not a complete implementation of the original Karma, FEAT intensity, column-shift or combat rules; do not claim full compatibility.

## Play

Meridian has 110 playable rooms. You begin on Meridian Bridge. Room descriptions give directions through landmarks and describe any visible obstructions.
For a short co-play session, TAKE RESCUE STRAP, TIE STRAP TO
RAILS, then RESCUE PASSENGERS. At the relay, EXAMINE INSPECTION LAMP,
TURN INSPECTION LAMP and PULL LEVER. This works without a fight, dice,
or character statistics showing up in ordinary play. HELP suggests
physical actions if you get stuck. The legacy risky rescue/fight and
explicit STATUS commands remain available, but are not prerequisites.

Once you take control of the relay, head west from the bridge to River Stairs.
Rescue the deckhand and decide which district her crew should help. The
clinic and market each have a manual route for the hero to use if the crew
is elsewhere. Follow both rescues through to the roof reports. In the Heights,
the two districts have to answer before the city can take power again.
Optional wings, including the coat return, inspection hoist, clinic
rehearsal, flood-rail walk and passage below the bridge, connect back to the main districts. Follow
local signs, look for things to carry, and listen to what the city has to
say once the lights come back. The direct rescue doesn't depend on these
detours.
[Story design](DESIGN.md)
