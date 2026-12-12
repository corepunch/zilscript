# The Library of Borrowed Tomorrows

## Promise

A child has promised the market a tomorrow. The library will lend it to one
name, which takes it away from everyone else. Show the cost as an interruption
of ordinary life: missing water, a chair that hasn't been set down, a boot
that has to get somebody home. The player changes what the library's equipment
allows, rather than overpowering a villain or finding a second tomorrow.

## Story spine

1. **Lending Hall:** `CASE` holds the only `LEAF`. Taking it starts the private
   loan and removes tomorrow's stripe of light. The leaf can be returned.
2. **Dry Basin:** `RILL` makes the private loan's cost physical. `RECEIPT`
   explains what a market can read. Neither reading it nor visiting the basin
   is a knowledge prerequisite.
3. **Folding Room:** the `BOARD` supports the work of opening the leaf to its
   full width. The name stays, but no longer takes up the whole page.
4. **Reading Terrace:** `FRAME` accepts only a wide leaf. Putting it there is
   reversible; reading it while mounted is the actual commitment. The market
   answers and the baker finally sets down her chair.

The short route needs none of the side trips. For transcripts rather than
dependency rules, see [walkthrough.txt](walkthrough.txt).

## Districts and scenes

| From the spine | Optional thread | Where to extend |
| --- | --- | --- |
| Lending Hall west | Scribes' Step holds Ivo's blank maple tag beneath a short stool. Read it, return it to the shared step, and take it again when needed. | `BT-OPEN-TAG`, `BT-IVO`; the tag remains physically recoverable. |
| Lending Hall north / Dry Basin west | Appeals Seat and Last Fitting let the player offer time as a hand. Edda can sit on the bench or use the waiting cushion to steady its short leg. | `BT-FIT-BENCH`, `BT-WAITING-CUSHION`, `BT-EDDA-STITCH`. |
| Folding Room south | Tile Locker and Common Oven share the trivet's heat across the whole surface. Bread Court opens the roof service way after the tile is warmed. | Proof tile and communal trivet; keep the implement retrievable. |
| Folding Room east | Second Floor, Day Drum, Rag Table and Cabinet Ledge preserve the repair and slow-clock scenes. Mending the binding seam with the linen ribbon opens the hatch to Last Ledge. | Pendulum, drum, ribbon and repair tally; return along the same route. |
| Reading Terrace east | Moon Turn and Story Wall preserve the mirror and waiting stencil route. Paper-Cut Landing returns to Story Wall, which also leads south to Last Ledge. | Wall mirror and two-moon stencil; no extra room or signal timer. |
| Reading Terrace | Wave before clipping the leaf into the frame, or once the page is up. The baker can see a wide page and signal that she is listening. | `I-BT-BAKER-ANSWER` checks the frame when she turns around, not when you wave. Removing the page clears her readiness. |

## State and boundaries

- `ON-LOAN` is not inventory possession: dropping the leaf elsewhere doesn't
  return it, but putting it back in `CASE` does. `WIDE-LOAN` is independent of
  where the leaf is. Removing it from the frame doesn't refold it.
- `RECEIPT-READ` and `BOARD-READ` affect cues, not ownership or publication.
  `LEAF-F` and `FRAME-F` publish via `PUBLISH-LOAN` only with a mounted leaf.
- `BT-DISTRICT-CODA` may notice repairs, but does not gate the market's answer.
  Ivo leaves the shared tag on the step; Edda keeps the mended boot in her lap. Keep them separate from the loan state.
- The roof outlet and binding hatch are conditional exits: the shared trivet opens
  the outlet and the mended binding opens the hatch. Keep both exits usable
  in reverse after they open.

## Where to edit

- [dungeon.zil](dungeon.zil): room connections, noun scope, flags and starting
  custody of fixtures. Extend from an existing public surface or room that
  already has a reason to lead there, and show both directions in play.
- [actions.zil](actions.zil): start and prose in `GO` and room routines;
  `CASE-F`, `LEAF-F`, `BOARD-F`, `FRAME-F` own the loan transformations.
  `BT-IVO-HEARS-LEAF` owns the difference between a first listener and a crowd.
  Check existing `BT-DISTRICT-CHOICES` in connected rooms when adding exits.
- [borrowed-tomorrows.zil](borrowed-tomorrows.zil): book entry and
  `SNAPSHOT-LAYOUT`. For package and layout changes, check [package](package)
  and distinguish raw checkpoints from ordered command replay.
- [DESIGN.md](DESIGN.md) contains the deeper district and local scene notes.

## Reuse and regressions

Reuse the contrast between a communal measure and one person's practical need,
not the same lamp, switch, or frame in each district. Let a resident refuse a
seemingly generous gift and make a choice of their own. Don't make them
confiscate the unique leaf, grant an extra ending, or become a required stop.

- [Story](test/test_walkthrough_story.lua), [native ZIL route](test/test-walkthrough.zil),
  [adversarial](test/test_walkthrough_adversarial.lua), and
  [companion](test/test_walkthrough_companion.lua): short-route, recovery,
  typed and assisted interfaces.
- [Market and full score](test/test_walkthrough_market.lua): check the loan, the hatch, leaving mid-response, restoring and the 50-point route.
- [Districts](test/test_walkthrough_districts.lua),
  [first listener](test/test_walkthrough_first_listener.lua), [Ivo's tag](test/test_walkthrough_ivo_tag.lua),
  [fitting](test/test_walkthrough_last_fitting.lua): local detours and return to
  the spine. After expanding, replay the 14-command route and probe wrong
  inserts, taking both ways, leaving an actor behind, and restoring mid-scene.
