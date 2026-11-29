# Blackout at Meridian

Original setting, characters and prose; no licensed superhero identities.

## Architecture

The entry file `blackout-at-meridian.zil` loads the shared Zork base, then
the book's character logic, presets, dialogue and actions. All room and object
declarations, including the district and exploration routes, are in `dungeon.zil`.
`logic.zil` and `descriptions.zil` cover the opening call. `city.zil` and `city-choices.zil` handle the evacuation, power, and
companion choices. `rules.zil` overrides the shared opening, score,
version and USE routines.

The hero and the drone are both characters (stat tables); the profiles are
archetypes (`BULWARK-RANKS`, `ARC-RANKS`, `LENS-RANKS`). The book's hero actions include: ATTACK (STRIKE, HIT, ...), RESCUE, DISABLE, CHOOSE, POWER
(FOCUS), NAME and STATUS (DIAGNOSE), each with a reply for when no object
takes it; the book's objects answer them in their ACTION routines.

Historical references: TSR Marvel Super Heroes (1984), seven attributes, Health and Karma sums, and percentile checks with four outcome tiers. See https://index.rpg.net/display-generalinfo.phtml?key=system&match=precise&value=Marvel+Super+Heroes . DC Heroes (1985) is a future candidate, not implemented. No source text, characters, artwork or original table graphic copied. Standard-rank percentile thresholds are derived from the historical cumulative probabilities documented at https://www.darkshire.net/~jhkim/rpg/systemdesign/dice-msh.html ; intermediate ranks round down and the extreme shift ranks are not separately modeled. The recovery rule, encounter difficulty and combat loop are independent prototype choices. This is not a complete implementation of the original Karma, FEAT intensity, column-shift or combat rules; do not claim full compatibility.

## Play

Meridian has 70 playable rooms. The first call runs from Dispatch to the
bridge and relay station. A fresh reader session in Elsewhere starts as Arc.
Existing saves keep their own heroes. In the standalone parser you can still
choose Bulwark, Arc or Lens on the duty board.
For a short co-play session, go NORTH, TAKE RESCUE STRAP, TIE STRAP TO RAILS,
then RESCUE PASSENGERS. This secures the tram first and skips the risky check.
At the relay, EXAMINE INSPECTION LAMP, TURN INSPECTION LAMP and PULL LEVER
also offer a no-roll route. With both preparations, the first two encounters
can be solved by observing instead of fighting. NAME SHEET asks for a hero name: READ stores it
lowercase, so each word is capitalised; spaces are collapsed, a name longer
than 32 characters is cut at the last whole word, a blank line keeps the
current name and a line with non-ASCII characters is refused. The unnamed
hero is called Meridian. Rescue the passengers (Strength, Agility or Power,
by profile; a failure costs 5 Health), then either strike the drone
(Fighting; it counters for 10 Health until it falls) or throw the bypass
lever (Reason, with the required tier shown on the console; a failure costs 10 Health). A downed
drone leaves the lever unguarded. The emergency kit works once, costs 10
Karma, restores up to 20 Health and refuses an unhurt hero. Victory and
defeat (0 Health) both end through FINISH, which prints the hero. Taking or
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
lights come back. You can still take the direct rescue route.
[Story design](DESIGN.md)

Adventure Arena and the story tests keep the game
in one process, so the name prompt works. The CLI (`llm.lua`) restores its
snapshot at the parser boundary, so a reply to the name prompt, and to the
RESTART/RESTORE/QUIT prompt after an ending, arrives as an ordinary command.

## Validation

`lua5.4 run-zil-test.lua books/blackout-at-meridian/test/test-feats` checks the book's percentile ranks, damage, healing, and resource guards. `make test-book-walkthroughs` runs the book's tests in
`books/blackout-at-meridian/test/`.

* `test_walkthrough_rules.lua`: a seeded typed walkthrough.
* `test_walkthrough_endings.lua`: every profile to both victories and to
  defeat on the bridge and in the relay, with forced dice; kit rules.
* `test_walkthrough_seeds.lua`: real seeded dice for every profile; every
  reported roll is checked against an independent copy of the percentile
  table, and every check's Health and Karma cost.
* `test_walkthrough_world.lua`: actions before a profile and on wrong
  targets, the typed name, exits and scenery in each state.
* `test_walkthrough_story.lua`: every profile by typed commands, and
  the companion's first card to an ending.
* `test_walkthrough_city.lua`: both crew choices, all 32 main-route rooms, the
  district gates, and a companion-only victory.
* `test_walkthrough_exploration.lua`: all 70 rooms, 228 distinct authored
  verb responses across the 76 new objects, bidirectional authored links,
  five shortcuts, two carried-object combinations, a VM save/restore, and
  the corresponding finale. It also checks that premature exploration
  cannot bypass the ferry-platform gate.

`test/hero.lua` holds their shared helpers. The CLI plays the book with
`lua5.4 llm.lua --new-game --game blackout-at-meridian`.
[Interaction audit and commands](test/TESTING.md)

Start a fresh binary VM checkpoint after updating from an earlier map.
Existing same-version checkpoints keep room state, gates, and object positions.
