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
