# House of the Ebb

## Promise

Coming home to the tide-house means facing what was done to Kit's name.
At first he behaves like the younger brother you remember; the house slowly
makes it impossible to say he was never aboard. This is a haunted
reconciliation, not a hunt for a ghost or a contest against the tide.
The final decision is who hears the truth, not which version is true.

## Story spine

1. **Drowned Causeway → Waiting Hall:** introduce Kit, his promise, and the
   light already burning. The old waiting bench still has room for a bag.
2. **Cold Kitchen / Tally Office:** the mug identifies K. R.; the tally and
   its margin establish the crossing and the player's complicity. These can
   be learned in either order; the loose corner is an alternate reading.
3. **Lantern Landing:** the signal plate teaches the missing-berth procedure
   and both endings. Like the kitchen and office clues, it is a requirement
   before the lens can find the right berth.
4. **Lantern Room:** open the shutter and turn the lens. The light commits
   to an empty berth. Kit moves to the Outside Gallery and the brake becomes
   visible. The player's decision has not yet been made.
5. **Outside Gallery:** ringing calls the shore as witnesses; pulling the
   brake keeps a private vigil. Tapping the bell or touching the brake first
   only rehearses how to say it. Look at Kit after each rehearsal.

The [walkthrough](walkthrough.txt) shows the short route; the clue branches
and local walks don't imply a required visit order.

## Districts and scenes

| Spine entrance | Optional beat |
| --- | --- |
| Cold Kitchen / Waiting Hall | Knock on the mug. Answering from the hall, Kit asks you to save a seat without using a word. Sit on the bench before turning the lens. |
| Waiting Hall northwest | Keeper’s Desk: rub the enameled nameplate to uncover the second name. |
| Waiting Hall northeast / Tally Office north | Sight rehearsal: use the card and flap to compare a direct light with its reflection; show Kit the card. |
| Outside Gallery east | Low Witness Rail: feel the salt inside the nick left at a child's height. |

## State and boundaries

- `MUG-SEEN`, `TALLY-READ`, and `PLATE-READ` are required by `ELENS-F`
  alongside `OPENBIT` on `ESHUT`. Rub the sheet and it remains only a tactile
  detail; read it or lift its loose corner to register the evidence.
- `LENS-READY` is monotonic; it relocates `EKIT` from the earlier scene to
  `GALLERY` and exposes `EBRAKE`. Both endings require it and set `EBB-ENDING`.
- `TOUCHBIT` on `EBELL` and `EBRAKE` is mutually exclusive rehearsal state.
  Neither is needed for an ending. `EKIT-F` tells the player which sort of
  attention they're practicing, and they can switch back.
- `EBB-SIGHT-SAW-NORMAL` and `EBB-SIGHT-SAW-REFLECTION` belong to the sight
  box. Showing Kit the card is independent of finding the official records.
- `I-EBB-KITCHEN-WALL` delivers one reply to either side of the kitchen wall.
  The bench remembers the shared seat for both endings. Kit and his bag move
  between Causeway and Hall together; only Kit reappears in the gallery.

## Where to edit

- [dungeon.zil](dungeon.zil): geography, starting Kit and bag placement, clue
  variables, object aliases. Preserve the old bidirectional walk and local scope.
- [actions.zil](actions.zil): `EKIT-F` for direct speech and tactile absence;
  `EMUG-F`, `ETALLY-F`, `EPLATE-F` for evidence; `ESHUT-F`, `ELENS-F`,
  `EBELL-F`, `EBRAKE-F` for the finale. Districts use the `EBB-*` sections;
  `EBB-SIDE-CHOICES` includes earlier authored companion actions.
- [house-of-the-ebb.zil](house-of-the-ebb.zil): entry point and
  `SNAPSHOT-LAYOUT`. See [design](DESIGN.md) and the
  [artistic review](ARTISTIC-REVIEW.md) for the longer scene notes.

## Reuse and regressions

Reuse a physical clue that changes meaning when somebody handles it. A new
branch can change what the player thinks Kit wanted or add a coda, not create
another required document or adjudicate public confession versus private
witness. Rehearse with ordinary verbs before asking for an irreversible input.

- [Typed story](test/test_walkthrough_story.lua) and
  [pure ZIL route](test/test-walkthrough.zil): replay both endings, including
  early bell and premature lens.
- [Keeper](test/test_walkthrough_keep_route.lua), [sight box](test/test_walkthrough_sight_box.lua),
  [wall and bench](test/test_walkthrough_wall.lua), and
  [witness words](test/test_walkthrough_witness_words.lua): optional state,
  return travel, both sides of the wall, and the 60-point route.
