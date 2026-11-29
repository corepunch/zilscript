# Blackout at Meridian

Original setting, characters and prose; no licensed superhero identities.

## Architecture

The title entry loads the shared Zork parser, then the files named by
their Beyond Zork roles: `constants.zil`, `syntax.zil`, `misc.zil`, `verbs.zil`,
`events.zil`, `people.zil`, `monsters.zil`, `places.zil`, `things.zil`, and
`rarities.zil`. There are no duplicate parser or macro files. The shared
runtime needs local verb handlers loaded before syntax that extends a
shared verb; this does not change what belongs in each file.

The protagonist is anonymous and starts with fixed ranks. There is no
profile picker, name input or character sheet. The book does not supply
a walkthrough menu. Typed commands act on the world; the reader can
still derive ordinary navigation and object affordances.

Historical references: TSR Marvel Super Heroes (1984), seven attributes, Health and Karma sums, and percentile checks with four outcome tiers. See https://index.rpg.net/display-generalinfo.phtml?key=system&match=precise&value=Marvel+Super+Heroes . DC Heroes (1985) is a future candidate, not implemented. No source text, characters, artwork or original table graphic copied. Standard-rank percentile thresholds are derived from the historical cumulative probabilities documented at https://www.darkshire.net/~jhkim/rpg/systemdesign/dice-msh.html ; intermediate ranks round down and the extreme shift ranks are not separately modeled. The recovery rule, encounter difficulty and combat loop are independent prototype choices. This is not a complete implementation of the original Karma, FEAT intensity, column-shift or combat rules; do not claim full compatibility.

## Play

Meridian has 82 playable rooms. The first call runs from Dispatch to the
bridge and relay station. The first scene begins immediately in Dispatch.
For a short co-play session, go NORTH, TAKE RESCUE STRAP, TIE STRAP TO RAILS,
then RESCUE PASSENGERS. This secures the tram first and skips the risky check.
At the relay, EXAMINE INSPECTION LAMP, TURN INSPECTION LAMP and PULL LEVER
also offer a no-roll route. With both preparations, the first two encounters
can be solved by observing instead of fighting. Otherwise the rescue tests
Agility and costs 5 Health on failure. You can strike the drone
(Fighting; it counters for 10 Health until it falls) or throw the bypass
lever (Reason, with the required tier shown on the console; a failure costs 10 Health). A downed
drone leaves the lever unguarded. The emergency kit works once, costs 10
Karma, restores up to 20 Health and refuses an unhurt hero. Victory and
defeat (0 Health) both end through FINISH, which prints Health and Karma. Taking or
climbing the tram leaves the rescue to the appropriate hero action. Opening
the kit or console inspects it. HELP explains the rules and the next step.

Once you take control of the relay, head west from the bridge to River Stairs.
Rescue the deckhand and decide which district her crew should help. The
clinic and market each have a manual route for the hero to use if the crew
is elsewhere. Follow both rescues through to the roof reports. In the Heights,
the two districts have to answer before the city can take power again.
Five optional wings offer 38 more rooms and 76 distinct physical things to
investigate or use. Follow local signs from the river stairs, ambulance bay,
market arcade, footway, and Heights steps. The wings loop back to existing
districts rather than branching away into dead ends. Read their instructions,
look for things you can carry, and listen to what the city has to say when the
lights come back. The Coat Ramp also opens onto three optional rooms for the shelter's coat return. You can still take the direct rescue route.
[Story design](DESIGN.md)

Use `DIAGNOSE` to see Health and Karma without spending a turn.

## Validation

`lua5.4 run-zil-test.lua books/blackout-at-meridian/test/test-feats` checks the book's percentile ranks, damage, healing, and resource guards. `make test-book-walkthroughs` runs the book's tests in
`books/blackout-at-meridian/test/`.

* `test_walkthrough_rules.lua`: a seeded typed walkthrough.
* `test_walkthrough_endings.lua`: both victories and defeats on the bridge and in the relay, with forced dice; kit rules.
* `test_walkthrough_seeds.lua`: real seeded dice for the same anonymous hero; every
  reported roll is checked against an independent copy of the percentile
  table, and every check's Health and Karma cost.
* `test_walkthrough_world.lua`: actions in Dispatch and on wrong
  targets, exits and scenery in each state.
* `test_walkthrough_story.lua`: typed routes and fallback links that respect real exits.
* `test_walkthrough_city.lua`: both crew choices, all 32 main-route rooms, the
  district gates and typed victories.
* `test_walkthrough_exploration.lua`: all 70 rooms, 228 distinct authored
  verb responses across the 76 new objects, bidirectional authored links,
  five shortcuts, two carried-object combinations, a VM save/restore, and
  the corresponding finale. It also checks that premature exploration
  cannot bypass the ferry-platform gate.

`test/hero.lua` holds their shared helpers. The CLI plays the book with
`lua5.4 llm.lua --new-game --game blackout-at-meridian`.
[Interaction audit and commands](test/TESTING.md)

Raw checkpoints from older layouts no longer load. Start a fresh game
for the new protagonist; a replay can differ if your old profile had
different abilities.
Existing same-version checkpoints keep room state, gates, and object positions.
