# The Last Toymaker’s Apprentice: book map

## Promise

Pip is small enough to live among Tolliver’s toys, but old enough to
decide how Wrenfold wakes up. Finding the missing key is only half the
story. The heart needs company, and what the player learns about each
toy should matter when the mechanism starts again.

## Story spine

1. **Make the workshop navigable.** An inspection of the enormous bench
   reveals the oil can; oiling the folding ladder makes the loft reachable.
   At the tool bench, wind Bertrand with the key he already wears. Above
   him, Marzipan and the display case bring the other toys into play.
2. **Follow absence out into the snow.** The footprints lead the player
   into Wrenfold. The mailbox makes Tolliver’s absence personal and helps
   with the route; the scrap cart cares about a toy left in the pile.
   Returning its doll head is a workable approach to the obstructed gate.
3. **Meet the person holding the key.** Nutmeg is not an inventory
   obstacle. Small gifts build trust and give the fox a reason to hand
   over the key. Rough treatment can lead to a different recovery route,
   but it does not earn her company at the heart.
4. **Return to an altered workshop.** Old Tick and the fox make the clock
   passage relevant on the return. Enter Tolliver’s study; the winding
   diagram explains why one key cannot be the whole answer.
5. **Wind, then keep company.** Use the workshop key at the heart and
   bring toys beside it. With three companions the full rewind ends the
   story. With at least one, `FINISH REWIND` can deliberately take the
   partial ending and leave some toys asleep. Night rounds are optional.

## Districts and scenes

| Area | Dramatic job | Code anchors |
| --- | --- | --- |
| Workshop, workshop loft and toy shelf | Pip notices what an adult might step over. Free the ladder, wake Bertrand, open the toy case, and see why rescued companions might stay. | `LOFT-LADDER-F`, `LADDER-MECH-F`, `DISPLAY-CASE-F`, `V-WIND` |
| Snowy town and mailbox | The square’s clock can buy time when dawn is enabled; letters make the far end of the walk worth taking. Unsent Toy Letters extend that work without making correspondence a core gate. | `CLOCK-WINDING-F`, `MAILBOX-F`, `WT-WOODEN-MOUTH-DONE` |
| Scrap yard and fox’s den | The cart wants to rescue, not obstruct for its own sake. Nutmeg responds to the player’s actual choices. Scrap Menders gives a damaged toy movement without forcing it to look new. | `SCRAP-CART-F`, `NUTMEG-F`, `I-NUTMEG-AUTONOMY`, `WT-SIDE-BOLT-DONE` |
| Unfinished Shelf and Memory Loft | The toy duck tests what an altered wheel does; the theater preserves voices forgotten upstairs. Their repairs can be visibly echoed after the rewind. | `WT-SPRING-CATCH-DONE`, `WT-PADDED-CLEAT-DONE`, `WT-ROUNDS-EPILOGUE` |
| Wrenfold Lamps | A lamp can guide the next traveler before the whole town wakes. Bring light up from the low platform; this is not the heart’s power source. | `WT-DOUBLE-CATCH-DONE`, `WT-ROUNDS-EPILOGUE` |
| Study and the heart | The question changes from “where is the key?” to “who stays by the heart?” The full ending notices which toys actually lent their company. | `OLD-TICK-F`, `V-PLACE-HEART`, `CHECK-ENDING`, `V-FINISH-REWIND`, `REWIND-ENDING` |

**Porter’s Bench (optional).** Scrap-Yard ↔ Mailbox Corner. A real brass reel raises the slatted bench to the delivery window. Without it the platform reaches a carpet where Purl can choose to rest; a static detour remains.

## State and boundaries

- The dawn countdown is off by default. `TIMER-ACTIVE`, `TICK-COUNT`,
  `I-TICK` and `I-DAWN-WARNING` implement the optional race toggled
  by `EASY`. Do not bind independent character behavior to that toggle;
  `I-NUTMEG-AUTONOMY` runs in both modes.
- Track access separately from progress: `LADDER-OILED`, `CART-MOVED`,
  `STUDY-ACCESS`, and `KEY-FOUND` say different things. Owning the key
  must not mean the heart is already wound.
- `NUTMEG-TRUST` tracks how she was treated, while `NUTMEG-KEY-METHOD`
  tracks recovery. Keep these separate from `NUTMEG-SAVED`. A way to
  finish after frightening her is not a way to erase what happened.
- `KEY-WOUND`, `COMPANION-COUNT`, `GAME-WON`, and `ENDING-TIER`
  separate the machine, the toys beside it, and the ending. Optional
  district flags can add ending lines, not manufacture companions.

- `WT-BENCH-RAISED?`, `WT-COUNTER-CUP-F`, `WT-PURL-F` and `WT-PURL-DESC` separate platform height, carrier location and his preference. Test [the bench](test/test-object-porter-bench.zil) and [both heights](test/test_walkthrough_porter_bench.lua) without changing the finale.

## Where to edit

- [dungeon.zil](dungeon.zil): workshop and town geometry, names, actor
  positions and object properties; keep the opening clues in scope.
- [actions.zil](actions.zil): movement guards, actor reactions, dawn and
  autonomy, companion placement and ending logic. Reader choices should
  call the same parser routes rather than introduce new outcomes.
- [wondertown.zil](wondertown.zil): launch, shared base, raw snapshot
  stamp. [FIELD-ROUTES.md](FIELD-ROUTES.md) explains the side loops;
  [walkthrough.txt](walkthrough.txt) records the tested short route.

## Reuse and regressions

Transfer Nutmeg’s trust/recovery split to Pocket’s Curl, not her gifts or
points. If the player scares Curl, leave a safe way to find it again, but
don’t describe it as relaxed until it actually returns to the shade.
Keep that memory independent of whatever tool the player needs.

Run the [typed full and partial endings](test/test_walkthrough_story.lua),
[object play](test/test_walkthrough_object_play.lua), [field
routes](test/test_walkthrough_field_routes.lua), and [dawn warning
tests](test/test_walkthrough_dawn_warning.lua). Check that a dropped
companion cannot be placed remotely, that re-opening the display reports
its real contents, and that toggling dawn does not stop a character’s
own clock.
