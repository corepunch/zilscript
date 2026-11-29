# Secret Wars: MHSP1 playtest

A partial **source-based** port of Jeff Grubb's
[1984 TSR adventure](https://mshgamer.com/wp-content/uploads/2013/03/TSR6860.MHSP1_.Secret.Wars_.pdf).
This is separate from *The Last Door of Battleworld*. It does not import
that fan story's Loom, rescue circuit, or original plot and props. The
source text is paraphrased; no scans, portraits, or foldout maps are bundled.
For standalone testing, not for an App Store build.

## Play

From the ZILScript checkout with Lua 5.4:

```sh
lua5.4 main.lua --text books.secret-wars.secret-wars
lua5.4 main.lua --text books.secret-wars.call-start
lua5.4 main.lua --text books.secret-wars.tempest-start
```

The first command starts at planetfall. The other commands start at the
module's Day 1 Night or Day 2 Morning encounter as independent tests.
They do not assign a winner of First Blood or decide what the other heroes
did. Use `CHOOSE STORM` or another listed profile, and `N`, `W`, `S`, or
`E` for movement. `WAIT` advances one explicitly named tabletop round in
the opening or one shift in the storm test; look, navigation, inspection,
and character-sheet commands do not advance that schedule.

## What runs and what stops

| Source | In this playtest | Boundary |
|---|---|---|
| Players' Briefing and Judge's Briefing (pp. 2–3) | Central Park transport, separate groups, creation of Battleplanet; one chosen hero using published ability ranks. | The party roster, alien constructs as vehicles, and per-power character sheets are not simulated. Spider-Man's ranks and web power come from [TSR's published basic-era character sheet](https://mshgamer.com/wp-content/uploads/2013/03/TSR6863.MHAC6_.New_.York_.New_.York_.pdf), which fills an omission explicitly noted in the MHSP1 roster. Storm uses the Battleplanet rank on printed p. 12 of the MHSP1 Adventure Booklet. |
| A Matter of Magneto (p. 7) | Accept or refuse him; the NPC leaves after the second round. Neither decision invents a Karma award or a combat advantage. | No tactical fight against Magneto and no automatic award for merely refusing him. First Blood is announced at its afternoon slot and held pending. |
| Geography and bases (pp. 4–6) | Heroes' Plain, Mount Galactus, and Herobase's Monitor Room (A) and Vehicle Dock (V). | Cardinal edges are navigation only. They compress the hex/sector map; there is no movement range or team positioning. |
| Call of Galactus (p. 8) | Galactus goes to the peak to summon Taa II. You can observe him at the peak or on the monitor. | This is an observation, not a launch of the later Worldship event or a fight against Galactus. |
| The Tempest (p. 8) | Four named shifts; source Storm red / Thor yellow control checks, Karma, shelter, outdoor damage, and Herobase incident rolls. | The sector roll is restricted to the two modeled sectors. The monitor is the equipment chosen for the surge. A cave-in relocates the one modeled group; a landslide prevents using the struck sector’s equipment. Group rescues and diverting the landslide are not simulated. |
| Rest of the campaign (pp. 7–11) | Not ported. | Team battle and duty assignments, random-event conflicts, later Worldship and Doom outcomes, opposing-group Karma at judgement, and the reverse-teleporter ending still require more engine work. |

The next useful engine test is the original *First Blood* on a represented
area map: simultaneous heroes and villains, range, Kang's weapon and
armor/force-field constraints. Do not resolve that fight from a solo
inventory puzzle just to keep the story moving.
