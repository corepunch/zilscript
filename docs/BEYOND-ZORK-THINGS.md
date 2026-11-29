# Beyond Zork: things that behave like things

[The vendored `things.zil`](../infocom/beyondzork/things.zil) contains 13,218
physical lines, with 233 top-level OBJECT declarations and 466 ROUTINE
declarations. These are source counts, not 233 portable props or 466 actions
a player can try. They include body parts, furnishings and internal world
objects as well as tools; some objects share handlers, and many routines are
helpers. The audit below traces representative object families into grammar,
scope, movement and time. It is not a reason to add every subsystem to every
book.

## What is really going on with the rug?

The rug is one identity with several real spatial roles. It is not a huge
switch with 20 names.

| What the player does | What the source does |
| --- | --- |
| `WALK ACROSS RUG` | The [grammar](../infocom/beyondzork/syntax.zil) treats ACROSS as a preposition synonym for OVER. `WALK OVER object` calls `V-CROSS`; [RUG-F](../infocom/beyondzork/things.zil#L10123) handles CROSS in place and calls `DO-CHARGE?`. It does not relocate the player to a different room. |
| `CLIMB ON RUG`, then get off | The rug is a VEHICLE as well as a SURFACE. Climbing moves PLAYER into RUG, not to a new room; getting off puts the player back at the rug's parent, refreshes the view and can build static. Repeat, held rug and wrong position have distinct responses. |
| `PUT something ON RUG` vs. `PUT something UNDER RUG` | The rug's indirect-object path delegates ordinary placement to PUT-ON. Under/behind goes to [STASH](../infocom/beyondzork/things.zil#L9266) and a distinct nested UNDERUG object. The holder is not a second visible prop, and being on something doesn't mean being able to use everything beneath it. [UNDERUG-F](../infocom/beyondzork/things.zil#L10320) lets TAKE fall through but can tell the player to get an item out first for other actions. |
| `LOOK UNDER RUG`, SEARCH, or ordinary TOUCH | Different observations are warranted. LOOK UNDER can name contents; SEARCH while on the rug points out what can be felt instead. Plain TOUCH checks for a concealed shape but does not do the same thing as RUB. |
| `TAKE RUG` | The take handler remembers the old parent and, only after a successful take, moves the concealed contents to that parent. Objects on the rug and underneath it are two different relationships. No copy, boolean stand-in, or free teleport into inventory. |
| `RUB RUG`, use a different rubbing object, or `SMELL RUG` | Raw verb words distinguish rubbing from a touch. [TOUCH-RUG-WITH](../infocom/beyondzork/things.zil#L10271) distinguishes hands/feet and ferric objects. [DO-CHARGE?](../infocom/beyondzork/things.zil#L10285) changes a player condition that can matter on later targets. Smell/lying down can just be funny, with no puzzle flag. |
| `LOOK` or `EXAMINE RUG` | [RUG-F's M-OBJDESC branch](../infocom/beyondzork/things.zil#L10123) handles automatic listing and the ACTION branch handles an explicit turn. Both derive the visible facts from the same rug and contents, with a difference if the player stands on it. |

Do not copy the historical flags or the original penalty. In particular our
[main dispatcher](../zork/main.zil#L231) sends ACTION calls with the current
direct and indirect operands and its container hook does not match Beyond's
`M-CONT` protocol. Our shared `WALK OVER OBJECT` maps to LEAP, so a supported
book can register `WALK ACROSS OBJECT` as CROSS without remapping OVER.
Likewise `SURFACEBIT` describes a surface, but our
[`V-PUT-ON`](../zork/verbs.zil#L608) delegates to `V-PUT`, which checks
open/suitable placement and capacity. Test ordinary placement rather than
assuming that declaring a surface is sufficient.

## What else the file teaches

| Pattern and original example | What to borrow |
| --- | --- |
| **Natural parts have actions.** The [lamp](../infocom/beyondzork/things.zil#L478) understands its switch and inaccessible battery; the [chest](../infocom/beyondzork/things.zil#L2010) responds to LID/COVER and BRASS PLATE. Some are aliases routed by the player's choice of noun, not extra physical items. | If a part is independently movable, scoped or transferable, model it separately. Otherwise an alias or a small in-book action can be enough. Test a concrete phrase from the prose and its reasonable wrong action. |
| **An affordance has a limit.** The [chest](../infocom/beyondzork/things.zil#L2010) refuses a partly incompatible object and has a guarded open; the [onion](../infocom/beyondzork/things.zil#L7534) is nominally a surface, but things slide off. [ROLL-ONION](../infocom/beyondzork/things.zil#L7658) checks openings and the cook, and only moves the onion with successful travel. | Teach a physical limit with a specific answer. Check both the actor's and item's locations after a blocked move. A refusal is useful if it says what a tool or route would need to be like. |
| **Configuration changes another object.** [Mirrors](../infocom/beyondzork/things.zil#L3511) have a direction, turn by a named bearing, can show where a light beam goes, and can be destroyed. | Make state legible before committing a change. Try a correct setting, the same setting again, a wrong direction, and the same action without a beam. Avoid a one-off coded word if the geometry already tells the story. |
| **Objects and inhabitants share the same model.** The nectar and the [butterfly on the goblet](../infocom/beyondzork/things.zil#L9402) affect descriptions and behaviors; the [butterfly's event](../infocom/beyondzork/events.zil#L3217) can interact with the goblet because of its location. [Tracks](../infocom/beyondzork/things.zil#L10392) can be erased before the hunter follows them. | Let the physical result persist into the next actor's behavior. An event should check the object and its current state, not a separate guessed copy of what happened. |
| **A tool can change without changing identity.** [LANTERN-F](../infocom/beyondzork/things.zil#L478) uses switch, damage and battery life in its response. [NEXT-WAND?](../infocom/beyondzork/things.zil#L3246) separates appearance from assigned behavior and, when used, places the object in the chosen room. | Use authored state before random variation. Make it possible to infer a condition from ordinary handling, and retest recognition, reach and persistence as it changes. |
| **A plausible action can just be funny.** The rug's smell, the onion's unstable seat and the [Coconut's handling](../infocom/beyondzork/things.zil#L13139) answer sensible experiments without turning every experiment into progress. | Write a few specific responses for what an unspoiled player would try. Leave physically irrelevant actions to ordinary fallbacks; do not add ten interchangeable reply lines merely to hit a count. |

## The trench: one state, three hooks

[TRENCH-F](../infocom/beyondzork/things.zil#L4643) contributes an automatic
description, handles being looked into or used as a destination, and can
intercept actions targeting something in the trench. The fallen horse is
a real object in the trench, not a decorative line. It explains why
examining the trench and reaching for the contents can give different
answers. This is more expressive than pretending that an open pit has an
open/closed lid. A named fixture is worth special attention when it changes
the way the player can use a second fixture or object.

| Property | What works on our Zork base | What not to assume |
| --- | --- | --- |
| `ACTION` | Receives the parsed action for the object, with PRSO and PRSI available. One routine can handle the relevant roles explicitly and let other verbs fall through. | A parser preaction or another handler may run first. Dispatching the same action to the same objects can re-enter it. |
| `DESCFCN` | [Called with M-OBJDESC](../zork/verbs.zil#L946) by the normal level-zero listing. Print from current state, don't move the object or advance time. | An untouched FDESC can win earlier in PRINT-CONT; NDESCBIT hides the listing. EXAMINE is a separate command. |
| `CONTFCN` | The [dispatcher](../zork/main.zil#L231) checks the immediate parent of PRSO after an eligible PRSI action and before PRSO's ACTION. The hook receives **no** M-CONT argument; check the operands and allow everyday fallback. | Beyond's [parser](../infocom/beyondzork/parser.zil#L932) checks both operands' containers and passes M-CONT. Our hook doesn't change general accessibility, grammar, what LOOK lists, or what actions a reader offers. Test each path you promise. |
| `SDESC` | Not needed for these patterns. Our default THE/CTHE renderer obtains the normal DESC. Use DESCFCN for the automatic paragraph. | Don't assume that adding Beyond's SDESC property to a common book automatically gives it Beyond's dynamic name renderer. |

Blackwood's boundary bell now exercises all three first-class hooks. The
same hood changes the bell's automatic listing; direct listening reveals
whatever is audible; the bell's container callback redirects an attempt to
look under the still-wrapped hood without preventing the player from taking
it off. Looking underneath after removal reaches the hood's own ACTION.

## How to add a thing to one of our books

1. **Start with a fact the reader can act on.** State what the player can see
   or sense, what it suggests trying, and what could later notice the result.
   Give each focal object one sentence that would make a reader try a verb
   other than EXAMINE.
2. **Pick the existing primitive.** Put physical objects in the book's one
   `dungeon.zil`: real object, held item, open/closed container, surface,
   vehicle or fixed scenery, as appropriate. Put only story-specific code
   in book-local actions. Don't invent a flag that duplicates `LOC`, a
   second object that duplicates the original, or a generic rule wrapper.
3. **Assign the handler by cause.** Direct action uses PRSO, tool or target
   may be PRSI, a dynamic listing handles M-OBJDESC and prints from current
   state, and a room's M-LOOK owns room geometry. Omit FDESC when it would
   shadow a dynamic object listing. Use a clock only if a state really
   changes between commands. If an action deliberately changes role or
   dispatches to another verb, make that explicit; don't redispatch the
   same action recursively.
4. **Test language then relation.** Use real commands, not just calling
   routines: favored phrase and one natural alternative, wrong target or
   tool, before/after, repeat, arrival from another side, leave/return,
   wrong ordering, and restore across a pending state change. Where relevant
   try `TAKE ALL`, removal, blocked movement and a closed container. On a
   repeat, distinguish “already done” from triggering it again. A failed
   placement must leave the item where it was. Companion cards must submit
   the same parser command and reflect scope; opening the list is not an action.

### Write the object regression in ZIL

For a focal object with a stateful rule, add
`books/<slug>/test/test-object-<name>.zil`. Run
`make test-object-interactions` for the set or
`lua5.4 run-zil-test.lua books/<slug>/test/test-object-<name>` for one file.
These run with the book playtests and GitHub CI.

Import the shipped book, start its GO coroutine with CO-CREATE, and use
CO-RESUME with the same text a player would type. Pair ASSERT-TEXT or
ASSERT-NOT-TEXT with actual state assertions like LOC, IN?, ACCESSIBLE?, and
the relevant flag. For a guard, test disclosure, an unsuccessful attempt,
removing the blocker, successful access, and reinstalling the blocker if
possible. Add a natural phrasal verb and a misleadingly similar target when
the motif depends on them. Synthetic placement is fine to isolate a
long-route fixture when a complete walkthrough still proves it is reached
normally. Don't set the effect you're about to claim the command caused.

Four examples: [bell/hood](../books/blackwood-horror/test/test-object-boundary-bell.zil),
[grate/clamp](../books/station-minus-one/test/test-object-floor-grate.zil),
[warm tiles/catch](../books/pocket-weather/test/test-object-warm-tiles.zil),
and [locked box](../books/limehouse-killings/test/test-object-locked-box.zil).
Use host tests for UI/snapshot integration separately; don't replace an
object test with a Lua call to its handler.

## Applied to our books

- **Station Minus One:** at Acoustic Walk, `LOOK UNDER FLOOR GRATE` reveals
  the contact and its wire running east. `WALK ACROSS FLOOR GRATE` closes
  the contact without changing rooms. The sound moves to the adjacent desk;
  the clamp has a different response before and after a crossing. Proof of
  the train and the existing endings still use their original rules.
  [Parser and restore test](../books/station-minus-one/test/test_walkthrough_grate.lua).
- **Blackwood Horror:** `PULL CANVAS HOOD` at Covered Walk takes the actual
  hood and reveals Nell's stitching. At Boundary Bell, put the hood on the
  bell, then `LISTEN`. The room now shows the same hood cushioning the
  clapper, and a previously masked sound becomes audible. Taking it back,
  dropping it, or bringing it again changes what can be heard. It provides
  atmosphere and evidence of someone nearby, not a substitute for the
  ending's corroboration. [Parser and restore test](../books/blackwood-horror/test/test_walkthrough_hood.lua).
- **Pocket Weather:** the earlier
  [warm-tile interaction](../books/pocket-weather/test/test_walkthrough_roof_signal.lua)
  winds a spring, lets the player spend that energy on a catch, and lets a
  character react to the result. This variant teaches a portable consequence
  rather than a circuit or obstruction.


## Where these patterns are now playable

- **Meridian's rescue cot** is an actual support you can stand on. While
  it covers the hatch, examining the wheel reports a glimpse and both
  direct and implicit taking fail. Roll the unoccupied cot clear to
  reach the same object; put it back to restore the geometry. Zork's
  existing `CONTFCN` handles the direct object inside the hatch; the
  hatch's `ACTION` addresses placement when it is the indirect object.
- **Meridian's net, Pocket's Curl, Station's drawbar, and Broadcast's
  shelf** use `DESCFCN` for a native `M-OBJDESC` room listing. It follows
  the thing's actual position or contents, not the last command text.
  A book should test the ordinary room description before and after an
  action, and test that inventory and closed surfaces don't leak it.
- **The same room doesn't mean the same audience.** Gated radio, glass,
  weather, and hull geometry change which sounds can reach the player.
  Silence is a response only when the actor or object makes it evident,
  not an empty turn after a sensible LISTEN.

Compare these exercised patterns and the remaining differences against
the [current book census](BEYOND-ZORK-FOUR-BOOK-PLAN.md#current-depth-against-the-historical-reference).
