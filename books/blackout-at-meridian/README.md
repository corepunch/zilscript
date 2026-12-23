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

You begin on Meridian Bridge with a tram full of passengers hanging over the river.
Watch what moves in the wind and what stays still. You can examine the scenery,
talk to people and try ordinary verbs. If you're stuck, `HELP` or `HINT` gives
one clue at a time. The clues change as you make progress.

The city has 27 rooms. Once the relay is working, the ferry crew needs help.
You'll choose which district gets the crew, but both the clinic and the market
need to get everyone to safety. Their reports open the way to the Heights.

The coat return, inspection cradle, bell rehearsal, ferry signal and passage
below the bridge are optional. You can leave them and come back.

[Story design](DESIGN.md) and the [complete walkthrough](walkthrough.txt) contain spoilers.
