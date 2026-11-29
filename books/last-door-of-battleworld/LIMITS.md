# Campaign scope / Границы приключения

Spoilers for *The Last Door of Battleworld*.

The source for the campaign setting and encounter themes is Jeff Grubb's
1984 TSR module. Its Introduction and Judge's Briefing establish the
patchwork planet and its displaced inhabitants. The Tempest and Refugees
events inform the evacuation, while The Worldship, And Now Galactus!,
And Doom Against All, and Going Home inform the late-game stakes. The
displaced families, dispatcher routes, receiving house, and return circuit
are new scenes and puzzles written for this book.

| Secret Wars campaign element | What the family can play |
| --- | --- |
| The constructs, the Beyonder's challenge, Magneto on the heroes' side of the landing, Kang's first attack | Reach the heroes' plain, hear Magneto out, and shelter the path across the ridge. |
| Civilians on an inhabited patchwork planet, Zsaji and her healing gift | Rescue the skiff, visit Zsaji after a failed rescue roll, and help two shepherds find the village by sound. Dispatch a crew to the ridge or canal, deliver rations, and confirm each household before opening the receiving gate. |
| Galactus's worldship Taa II, Klaw, the world-converter and Doom's attempt to claim cosmic power | Board the ship from Doom's tower. Free Klaw if you wish. Ready the ballast circuit, listen for the evacuees' answer, and read the plans before returning power along their live route. |
| Doom offers a wish for surrender | Read Doom's terms in the tower. Accepting gets everyone home and places the hero under Doom's orders. Refusing earns Karma and leaves the other routes open. |
| Finding a way home | The Loom can be unwound by daylight or emergency power once the families are sheltered. The Worldship offers a third independent way to open it. |

The tabletop Judge assigns teams, controls rival factions and patrols, and
resolves situations across a campaign calendar and tactical maps. This book
follows one active hero through authored encounters. A second person can
read the other roles and discuss choices. The reader resolves the supported
actions, including risky power checks, and keeps track of objects, Health
and Karma. The book uses newly written scenes and hero presets.

## Evacuation route

The main routes still use 32 playable locations. The optional 38 relief rooms and
six parcel-shelf rooms bring the total to 76. The hero-selection room is separate.
The parcel shelf is an original local story, not a scene from the tabletop module.

1. From the repair shop, go north through Dispatch Yard, Rain Cistern,
   Dry Crossing, Survey Station, Beacon Bluff, Flare Court, and Signal Loft.
   Read the passenger board after the skiff rescue, read the survey chart,
   and fit the locker flag to the mast. The waterwheel prepares the canal.
   The vane tells you how to set the wind screen on the ridge.
2. At the Gatehouse choose the blue ridge lever or the amber canal lever.
   Take the steps down to camp and head through the market to the village
   commons. Match the family board to the passenger list, then follow
   the active signal. Mill Walk uses the wind screen. Reed Path uses the
   ferry chain. Both lead to the Granary, Assembly Room, Muster Court, and
   Receiving House. Fill the meal sacks and divide rations before checking
   the muster roll and opening the receiving gate. A changed signal
   invalidates a muster for the other route. Opening the gate commits the route.
3. The market stairs bring you back to the Loom options. For the Worldship
   ending, leave the Sound Gallery east through the Dock Landing,
   Counterweight Walk, Cargo Hold, Map Vault, Echo Hall, Ballast Walk,
   and Return Station. Join the ballast contacts with the brass shunt.
   The Echo Hall hears footfalls from the ridge or knocks from the ferry.
   Use that reply to set the return dial, then reverse the converter.

## Play evidence

The [evacuation walkthrough](test/test_walkthrough_evacuation.lua) reaches
all 32 main-route locations across its runs, including a route played
entirely by choosing companion cards. It changes the signal after
mustering, checks that the previous roll cannot open the receiving gate,
and verifies that the new route changes the return signal and ending.
The [daylight and backup walkthrough](test/test_walkthrough_battleworld.lua)
and [Worldship walkthrough](test/test_walkthrough_worldship.lua) cover the
other endings, including Doom's bargain.

The [district walkthrough](test/test_walkthrough_districts.lua) reaches all
38 additional rooms and exercises 41 added objects. It traverses each new
internal passage in both directions, including the gate after drainage,
runs typed and companion actions, and sees the effects of all three
districts in the existing ending. It also tests wrong tools, attempts to
force progress out of order, dropping and retrieving new objects, and
restoring the evidence circuit immediately before delivery.

Across the legacy and new routes the suites exercise at least 84 distinct
objects: 43 in the original campaign below and 41 in the new districts.
The source has 95 unique object IDs, including NPCs and the three
hero-selection cards. The room and object declarations are all in
dungeon.zil; actions.zil contains the district behavior, not a second world map.

| Optional area | Playable rooms | Objects exercised | Player job |
| --- | ---: | ---: | --- |
| Ridge shelters | 13 | 14 | Read the old warning cues, drain the duct and give the rotor its voice. |
| Village bedding district | 13 | 14 | Match a tag to a household, bind the bedding and call the carriers. |
| Taa II records deck | 12 | 13 | Notice that a reply is a copy, make a separate sample, and give people a chance to answer for themselves. |

Forty-three legacy objects exercised by the walkthroughs are grouped below.
Readable props supply usable clues or build knowledge used elsewhere.

| Area | Objects exercised | Count |
| --- | --- | ---: |
| Skiff and original rescue | Coil, shield relay, skiff, winch | 4 |
| Market and Loom | Mirror, supply chest, power cell, emergency socket, Loom, offer | 6 |
| Village | Scales, clapper, bell, healer | 4 |
| Original Worldship | Klaw, sound prism, plans, reverse control | 4 |
| Dispatch district | Passenger board, waterwheel, gangplank, survey chart, weather vane, flare locker, signal flag, mast, ridge lever, canal lever | 10 |
| Evacuation district | Family board, wind screen, ferry chain, grain scoop, ration chest, muster roll, receiving gate | 7 |
| Return circuit | Dock slate, bridge brake, cargo drawer, brass shunt, return chart, echo grille, ballast socket, return dial | 8 |

**По-русски.** В книге есть отдельные эпизоды кампании: высадка, встреча
с Магнето, нападение Канга, деревня Зсаджи и корабль Галактуса. Действия
обоих изданий работают по одним правилам. Мир битв здесь исследует один
герой; ведущему не нужно вести календарь кампании, перемещать отряды по
карте или готовить встречи заранее.
