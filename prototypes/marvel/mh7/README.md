# The Last Resort: The Phantom Jamboree

An opening-only, non-catalog ZIL prototype. Play as Hawkeye during the West
Coast Avengers' interrupted Idaho vacation. Jim Rhodes arrived as Iron Man,
but nobody can find him or the scouts he came to visit.

From the repository root:

```sh
lua main.lua --text prototypes.marvel.mh7.mh7
lua prototypes/marvel/mh7/test/test_opening.lua
```

Six connected rooms, about five to ten minutes, standard parser commands.
Try `TALK TO RICK`, follow the road north, and examine the clearing before
choosing a trail. There are two independent ways to establish the lead:
physical evidence in the clearing or written evidence in the tent. Showing
the papers to Rick or the ranger corroborates the latter, but isn't required.
No dice, character sheet, action points, combat, inventory bottleneck, or
timer. The sample ends before entering the woods.

## Source and adaptation limits

Adapted from Kim Eastland's *The Last Resort* (TSR MH7, 1985),
[Chapter 1, “The Phantom Jamboree,” printed pages 3–4](https://mshgamer.com/wp-content/uploads/2013/03/TSR6864.MH7_.Last_.Resort.pdf#page=5).
The source's opening provides the West Coast Avengers' vacation, Rhodes's
unused hotel room, Rick and the ranger, an abandoned jamboree, a spare cell,
a false telegram and tracks into the woods. The ZIL map, directions, object
text, dialogue, and local service-cut ending are original to this prototype.
The exact satchel, sender-line clue and the converging service trail are
adaptations that let players deduce a destination by handling things instead
of rolling. No later notebook, adversary reveal, ambush, dungeon or full
scenario has been pulled forward. No publisher text or artwork is bundled;
Marvel names and characters belong to their owners. This is not an official
or catalog release.

## Playtest notes

The handmade detail in Rhodes's room should precede the anonymous empty
camp: his sheets are still tucked in, then a mug shows somebody left in
the middle of drinking. Boots and displaced ash are the comparatively
quiet equivalent of a Judge telling the party where to focus. The rope is
a waymarker, not a hidden lock; trying north before examining the tracks
names what's missing and lets the player retreat. The ending reconciles
concrete evidence rather than awarding a check, and it varies with the
method of identifying the service cut.

The scripted checks visit all six rooms via typed commands, finish independently
with cell evidence, confirmed paper evidence and paper interpreted in the field,
and try the closed bag, hidden cell, wrong object, premature exit, repeated
search, dropped gear and save rollback. To test a route in a fresh terminal:

- Equipment: `N, N, SEARCH FIREPIT, TAKE CELL, N, EXAMINE PRINTS, FOLLOW TRACKS`.
- Paper: `N, N, E, OPEN SATCHEL, READ TELEGRAM, NW, EXAMINE PRINTS, N`.
