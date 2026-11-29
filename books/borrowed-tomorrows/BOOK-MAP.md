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

The short route never goes to the six districts. For transcripts rather than
dependency rules, see [walkthrough.txt](walkthrough.txt).

## Districts and scenes

| From the spine | Optional thread | Where to extend |
| --- | --- | --- |
| Lending Hall west | Witness desks compare a mark against a claim of ownership; Ivo's tag and first conversation give the distinction a human voice. | `BT-NAME-RACK`, `BT-OPEN-TAG`, `BT-IVO`; reversibly remove the tag and check where Ivo goes. |
| Lending Hall down | Bakery undercroft shares the whole heated rim instead of a private hot spot. | Proof tile and communal trivet; keep the implement retrievable. |
| Dry Basin north | Seed terraces clear a second water route without stopping the first. | Tailrace, louver and splitter; roof rain is not the missing private-loan water. |
| Folding Room east | Clockworks make room for somebody who needs the slower hand. | Shadow crank and return spring; no running deadline. |
| Folding Room south | Menders' wing opens a binding without sealing the pages already in it. | `BT-MENDING-COMB-F`; preserve the ribbon relationship. |
| Reading Terrace east | Roof light can reach distant windows, or be shaped at Low Loan Window for one reader. | `BT-LOAN-WINDOW-F`, `I-BT-LOW-WINDOW`; handle interruption before the reply, and recovery after it. |
| Appeals Seat south / Ember Shelf west | Last Fitting: Edda wants light enough for the walk home, not the player's private tomorrow. Sit on the bench or wedge its short leg with the old cushion; she makes two stitches and carries the boot east. | `BT-FIT-BENCH`, `BT-WAITING-CUSHION`, `BT-EDDA-STITCH`; both entrances and the cushion remain usable. |

## State and boundaries

- `ON-LOAN` is not inventory possession: dropping the leaf elsewhere doesn't
  return it, but putting it back in `CASE` does. `WIDE-LOAN` is independent of
  where the leaf is. Removing it from the frame doesn't refold it.
- `RECEIPT-READ` and `BOARD-READ` affect cues, not ownership or publication.
  `LEAF-F` and `FRAME-F` publish via `PUBLISH-LOAN` only with a mounted leaf.
- `BT-DISTRICT-CODA` may notice repairs, but does not gate the market's answer.
  Ivo's location reflects the tag placement; Edda's location and custody of
  `BT-RED-BOOT` record her choice. Keep them separate from the loan state.
- Only the optional low-window signal needs `I-BT-LOW-WINDOW`. Its phase and
  the physical objects must agree, even if the player leaves before the reply.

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
- [Districts](test/test_walkthrough_districts.lua), [low window](test/test_walkthrough_low_window.lua),
  [first listener](test/test_walkthrough_first_listener.lua), [Ivo's tag](test/test_walkthrough_ivo_tag.lua),
  [fitting](test/test_walkthrough_last_fitting.lua): local detours and return to
  the spine. After expanding, replay the 14-command route and probe wrong
  inserts, taking both ways, leaving an actor behind, and restoring mid-scene.
