# The Pocket Weather Bureau: book map

## Promise

An apprentice tries to bring back a missing cloud and learns that a good
forecast is an offer people can answer, not an order they must obey. The
player reads that distinction in physical things before Nimbus puts it
into words. Keep the small-town scale, short concrete sentences, and
space for a child to try a seemingly obvious action safely.

## Story spine

1. **Take the assignment.** At the Dispatch Post, Postmaster Mica wants the
   parade handled. The blank weather card is the visible promise of a
   different forecast, not a pass to the next room.
2. **Find somewhere rain can safely go.** Search the apron, offer the brass
   button to Aster, free and turn the weather vane, then clear the garden
   channel with Pip’s narrow spoon. This is preparation for a promise,
   not a reason to rush Nimbus. The weathercock’s sound is optional.
3. **Recover yesterday.** Find the folded report in the archive and use
   the kettle’s steam to open it without tearing it. Ludo’s request to
   stop changes what the apprentice thinks happened. The flower and
   Pip’s additional account are emotional evidence, not extra gates.
4. **Listen before asking.** Wrap the arch’s chime with the soft ribbon
   so Nimbus can finish speaking. Show the report, ask about the pause,
   and agree on the route and a stop anyone can ask for, including Nimbus.
5. **Make the promise public.** Write the weather card, have Mica approve
   it, and insert it into the balcony’s broadcast slot. The final drizzle
   or shower is the player’s choice; both honor the same pause rule.

## Districts and scenes

| Area | Dramatic job | Code anchors |
| --- | --- | --- |
| Roof Dispatch and kite rack | See what can be heard or reached, and who needs to see the roof’s warning. Catch the brass hook early or retrieve it from either safe landing point; use it on the old orange bridle for a real shortcut. | `PW-ROOF-SPYGLASS-F`, `PW-BRASS-HOOK-F`, `I-PW-HOOK-SLIPS`, `I-PW-HOOK-DROPS`, `PW-ORANGE-BRIDLE-F` |
| Shade Walk | Around the same track on foot, by full sail, or to the felt halfway stop. Tansy notices independent traffic and has a different line when it is moving. | `PW-SHADE-BOARD`, `PW-SHADE-EXIT`, `PW-CANVAS-SAIL-F`, `PW-SHADE-DESC` |
| Rain garden and downstream | Safe drainage, reversible experiments, and listening for who is below. Curl makes the pause idea visible: back off, make a shelter, and later notice it using the already familiar seedlings. | `GUTTER-F`, `I-PW-TEST-WATER`, `PW-CURL-F`, `I-PW-CURL-WATCH`, `PW-CURL-DESC` |
| Laundry | A heavy corner has to lie flat before walking across can squeeze the rinse; under the mat, on it, and standing still are different actions. Its travel reveals the remembered second-rinse rule. | `PW-RINSE-MAT-F`, `I-PW-RINSE-BEAD`, `PW-LINEN-TAG-F` |
| Steam Works and Breath Loft | Let Pip’s dough rise and Tansy’s lining dry. The old kitchen and stitching-room entrances expose different needs. Favoring one branch changes the other’s outcome; sharing the air can satisfy both. | `PW-FORKED-DAMPER-F`, `I-PW-DOUGH-LIFT`, `I-PW-LINING-SETTLES` |
| Wrong Forecasts Archive and Quiet Air | Hearing a child is different from recording them. Neri’s thimble can be shown, returned, borrowed, and fitted. Removing it restores the buzz; her delayed cue is not required. | `PW-NERI-F`, `I-PW-NERI-CUE`, `PW-CROOKED-TUBE-F`, `PW-CHIMNEY-WIRE-F` |

## State and boundaries

- `WIND-KNOWN` and `GUTTER-READY` are the physical preconditions. `REPORT-SOFT`
  and `REPORT-READ` describe evidence; `LISTENED`, `APOLOGY` and `PAUSE-KNOWN`
  track what Nimbus and the apprentice have actually done.
- `MAKE-PROMISE` uses those facts, sets `AGREED`, and lets Nimbus move of its
  own accord. `CARD-WRITTEN`, `CARD-APPROVED`, and `PUBLISHED` are distinct;
  `RAIN-ENDING` follows publication. Do not let a flourish set these on the
  player’s behalf.
- Field repairs, timers and scene payoffs are optional. A missed sound
  does not erase physical evidence. The old forecast must never depend
  on catching a hook, attending a landing or running either Breath Loft job.
- Keep exit conditions native: the settled shade really changes its exit,
  whereas permanent paths should be ordinary `TO` exits. Room `GLOBAL` and
  direct `TO` targets have byte-sized IDs; keep rooms before late fixtures.

## Where to edit

- [dungeon.zil](dungeon.zil): rooms, names, scope, object properties, connections.
- [actions.zil](actions.zil): the social and physical branches above, clock
  callbacks, parser additions, and book state. Fix the object or the verb
  that owns the feedback. The iron stove is not a synonym for flour;
  handled `DIG`/`SCOOP` must not fall through to the default response.
- [pocket-weather.zil](pocket-weather.zil): launch, shared Zork imports, raw
  snapshot layout stamp. [FIELD-ROUTES.md](FIELD-ROUTES.md) has longer notes;
  [walkthrough.txt](walkthrough.txt) is the generated parser transcript.

## Reuse and regressions

Transfer the wet/dry tag principle to Bell’s tapping bowl: make a missed
sound leave an independently inspectable trace, without awarding “heard”
credit for an event offstage. Keep the medium specific to the new book.
Do not import Pocket’s forecasts, clock routines, or character flags.

Maintain the [typed ending](test/test_walkthrough_story.lua), [Curl’s
return](test/test_walkthrough_curl_garden.lua), [carriage
departures](test/test_walkthrough_shade_walk.lua), [hook
recovery](test/test_walkthrough_kite_hook.lua), and [overlapping
work](test/test_walkthrough_breath_loft.lua). For local edits run the
[stove/gutter test](test/test-object-kitchen-gutter.zil); the
[water-save test](test/test_walkthrough_water_save.lua) checks offstage
and pending-event replay. Test the refusal, then the right action from
the same state. When raw layout changes, check old command-log replay too.
