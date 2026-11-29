# The Bell That Grew Leaves: book map

## Promise

Answer the village across the fog without striking a brittle bell harder.
A child who has been given responsibility succeeds by noticing how
water, leaves and quiet replies travel. Side scenes should deepen the
sense of who is waiting across the hollow, not make them another lock.

## Story spine

1. **Hear the question.** Three soft taps arrive at Bell Court. Try the
   root bell to learn that its dry wood cannot carry the reply. A louder
   strike is the wrong theory.
2. **Read how leaves answer.** The signal tile at the Reed Store tells
   you to fit and wet the wick. Looking under it adds a memory of a
   failed first attempt. That scene changes the child’s interpretation,
   not the set of actions needed to win.
3. **Prepare the medium.** Draw water into the Spring Walk bowl with the
   brass spout and soak the wick. Fit the wet wick to the bell. The wick
   is recoverable; the water and insertion can be tried again.
4. **Give the answer a route.** Open the frost shutter and return to ring
   the bell. The three pale leaves go out as YES. Opening the shutter
   can happen before soaking the wick; no district repair is required.
5. **Hear who was listening.** The original leaf ending resolves the
   whole story. Some optional activities let a specific neighbor or
   previously heard laugh appear in it. They do not supply a substitute
   leaf, open the shutter, or make the required response louder.

## Districts and scenes

| Area | Dramatic job | Code anchors |
| --- | --- | --- |
| Bell Court, Reed Store, Spring Walk, Shutter Landing | Short original route: learn the code, wet the wick, and let leaves out. Looking under and touching the tile is a separate remembered beat. | `BELL-F`, `WICK-F`, `SHUTTER-F`, `PATTERN-KNOWN` |
| Lamps of the Near Village | Keep actual walkers low and visible on the bridge. Align the hood and windows, not a brighter signal. | `BL-THREE-WINDOW-COVER-F`, `BL-TIN-LANTERN-HOOD-DONE` |
| Roof Gardens | Learn which side of a leaf counts as an answer. The spare russet leaf can be launched and recovered at the upper net or lower snag cord; lowering the net is reversible. | `BL-FOLDED-TEST-LEAF-F`, `BL-KNIT-LANDING-NET-F`, `I-BL-PRACTICE-LEAF` |
| Canal Reeds and Upper Reed Walk | Explore weak versus stiff material: a sleeve bends around the hard reed; makers leave visible marks so the next person can read the work. | `BL-BROWN-BINDING-F`, `BL-DOVE-GREY-TAG-DONE` |
| Spring Houses and Ridge of Listening | Trace the source of a flow or sound before changing how much goes out. The repair chain belongs to each district; the main bowl and shutter remain independent. | `BL-ROUNDS-EPILOGUE` and district routines in [actions.zil](actions.zil) |
| Tapping Walk | Change how a knock carries, then wait for an actual neighbor to answer. Hearing the child across the hollow can affect the ending; missing it is not falsely credited. | `BL-TAP-BLOCK-F`, `I-BL-QUIET-TAPPING` |
| Bakehouse to bridge | Mother and Gran have dinner to think about while the bell needs an answer. Offer the soft middle at the bench or through the wicket; keep the crust. | `V-SPLIT-BREAD`, `BL-GRAN-F`, `BL-SILL-WICKET-F` |

## State and boundaries

- The core tracks `FLOWING`, `WET-WICK`, `PATTERN-KNOWN`, `LEAF-GROWN`,
  and the shutter’s physical open state. Keep feedback tied to the missing
  material or route. A player should be able to reopen the shutter and
  retrieve or re-soak the wick without losing the story.
- The russet leaf is a recoverable object, not the bell’s answer. Its
  landing uses the net’s position when it arrives; do not replace it with
  a second leaf or a static receipt. A player who misses the arrival must
  be able to recover the same object.
- Tapping and bread have separate purposes. The felt tongue is not the
  wick; the bread serves Gran, not the bell. Guard against optional progress
  setting `LEAF-GROWN` or other core progress just for being nearby.

## Where to edit

- [dungeon.zil](dungeon.zil): topography, room links, flags, containment and
  vocabulary. Preserve the short, legible opening map.
- [actions.zil](actions.zil): state and book routines, including the short
  leaf signal, callbacks, dialogue, and district ending echoes.
- [bell-grew-leaves.zil](bell-grew-leaves.zil): launch and raw snapshot
  stamp; shared Zork code stays in its own package.
- [FIELD-ROUTES.md](FIELD-ROUTES.md) has per-district details.
  [walkthrough.txt](walkthrough.txt) records both the original route and
  individual optional rooms without conflating them.

## Reuse and regressions

Gran’s offer can inform a Pocket scene: Pip could pass a biscuit under the
quiet-air curtain instead of requiring a visit to the sleeper. Leave the
ordinary face-to-face offer valid; change only where the actual gift ends
up and what is heard. Do not copy Bell’s loaf pieces into Pocket’s report
or use an offer as a mandatory dialogue-menu unlock.

Run the [original story](test/test_walkthrough_story.lua), [field
routes](test/test_walkthrough_field_routes.lua), [practice
leaf](test/test_walkthrough_practice_leaf.lua), [crooked
leaf](test/test_walkthrough_crooked_leaf.lua), [tapping
walk](test/test_walkthrough_tapping_walk.lua), and [bread
wicket](test/test_walkthrough_bread_wicket.lua). After moving an exit,
walk out and back. After touching the clock logic, save with a reply or
leaf pending and test hearing it, missing it, and coming back.
