# The Station at Minus One

The last person in a transit station beneath a frozen moon has to decide whether to answer a train scheduled to arrive yesterday. The station's detector measures whether history will accept a new stop; it does not prove who is aboard. A formal rescue opens a disputed new timeline, while a quarantine can still warn the other driver through the one medium that crosses the fault: sound in the rail. The player gets to make a careful decision under pressure, not guess a magic word.

Engineering suspense for teens and adults, around 12 turns on a straight route. No lethal clock or unwinnable item state. Both endings require the player to tell an empty reflection from a train by conducting a repeatable experiment.

| Place | Exits | Apparatus / purpose |
| --- | --- | --- |
| Ticket Hall | west to Staff Room; east to Gauge Room; north or down to Platform | Station clock: shows the anomaly |
| Staff Room | east to Hall | Logbook explains tomorrow's empty test; ceramic puck is portable |
| Gauge Room | west to Hall | Receiver cradle, calibration stud: test the insulated puck, compare the live mass |
| Lower Platform | south or up to Hall | Rescue switch and quarantine latch; two in-world tradeoffs |

Calibration requires the puck in the cradle; taking it out doesn't erase already observed comparison. Using a control without the test gives a specific reason, not a hidden door. A second test is safe, and both choices remain visible after proof. The parser accepts compass directions and names of the visible apparatus.

## Expanded station

The four-room route remains a valid way to establish a real train and decide
its fate. The original station under and alongside it is a second route, not a
mandatory checklist. Its 74 additional rooms leave four distinct access points
from the working station. The old arrival annex and staffed rooms tell the
story of an erased relief shift. The freight, heater, and archive regions show
who expected to be carried and what an unscheduled arrival will actually cost.

Checking the gauge, isolating the outer pickup, and sending and acknowledging
a call opens a line to the actual passengers without committing to a stop.
Nella can introduce herself on the live line, but her exhibit tag is the record
needed to file a named report. The sump avoids a long way
round, and the louver lets you prepare a warmer welcome. The latter three
decisions can change what is recorded or what people find after the ending.
A late player needn't backtrack to recover any of the evidence or switch back
from participation to neutrality. The fallback route by the modern controls
does not change.

Infocom reference: the kitchen/window and cellar/slide exchanges in Zork I
teach place through a failed act and give asymmetric clues without requiring
a modal puzzle UI. The older station adapts that use of small physical
changes; it does not copy any room or solution.

## At the Second Shift Window

After a verified train reading, entering the window room arms a two-fragment
conversation. One ordinary turn in the room catches a child's voice; a few
turns later a reply points to a mundane object in the old signal walk.
Leaving doesn't consume unheard dialogue. On re-entry only the next fragment
is armed; both stop after being heard. Companion menu queries are read-only.

The coin's reply and the answer-key experiment can be discovered without
hearing either fragment. The latter only refines an already successful
acknowledgement; it changes a line in the operator's report, not the berth
or the available endings. There is no countdown or penalty for missing it.

This borrows the room-scoped interruption of Beyond Zork's
[`I-BANDITS`](../../infocom/beyondzork/events.zil#L802), not its dialogue,
chance roll or endless mutters. The room queues the event on `M-ENTER`.
Zork's clock drops pending lines silently if the listener has left. Since
the room gains an action routine and queued callback, this revision has
its own raw snapshot layout; command-based reader saves can still replay.

## The cancelled call in the Transfer Archive

The blue call ticket, date press and double ledger preserve two truths:
the stop was cancelled yesterday, and the station did receive a request
today. The player demonstrates this by carrying the actual ticket, giving
it two impressions with one serial, then clipping it across the two ledger
pages. Reading the filed card leaves it clipped in place. Taking it back
removes the entry and suppresses its endnote; keeping it filed changes the
operator's handover whichever platform control they choose. No rail signal,
gauge proof or berth decision is needed to do the paperwork.

From Transfer Archive: `west`, `north`, `read call ticket`, `take call ticket`,
`south`, `put call ticket in press bed`, `push date stamp`, `take call ticket`,
`east`, `put call ticket on double ledger`, `read ledger`. Try the ledger
before stamping and compare its reply. The label on the mechanism and the
unmarked ticket explain the error, not an invented parser verb. The reply
demonstrates the ledger accepts the finished record; it doesn't testify that
the passengers got out.

## Nella at the Old Call Box

Pulling the handle after proof and isolation now catches Nella speaking to a
child before she notices the player. The scene stays local to the box: she
is hearable there, never present to hand somebody a ticket. The room
description supplies the subjects of conversation; the player types the
question rather than selecting a ready-made line.

* `ask Nella about stop` points toward the blue call ticket. Carrying the
  blank ticket changes her advice to the date press; carrying the stamped
  ticket gives the chance to read her its two dates and hear why her serial
  matters. She cannot file the ticket for you.
* `tell driver about passengers` first gets a small description of a child's
  mitten against the window. Returning after using the physical answer key
  catches Nella telling that child what your two taps meant.

This is a voice on a working link, not another source of proof, a change to
the emergency controls, or a read-out of the evidence log. The offstage
child does not take commands. The opening line is only played on the first
successful call; the replies remain available on a return visit.

## The relief line

The stair south of Stretcher Bay goes to a supply line that was never in the
official timetable. Four interconnected rooms let a player find out who
used the low sled by feeling the wear, hearing its uneven wheels and trying
to leave one small parcel for someone else. The bench is low for a reason.
Traction, heating and the decision at the main platform are independent.

A wicker-footed brick warms on the hob, cools when carried bare and keeps
its heat much longer in the flannel sleeve. It can always be reheated. The warming room's work card, a hand on the
cloth and the first bead of condensation support the experiment. A player
can carry the parcel straight to the receiving bench or put it aboard the
relief sled. The two paths have the same result: only the warm parcel
actually on the bench affects the rescue ending, not a score or a flag
awarded for having tried the mechanism.

The sled's clock moves the load independently of the player; the heater's
clock tracks a different object. Raising the brake sends the sled past the
trench to the receiving bay. If the leather buffer isn't set, it rolls back
to its start without breaking anything or losing the parcel. Its passage
can be missed entirely; the physical position and travel board still tell
the truth. With the buffer set, leave the sled there or pull the chain to
return it. The callbacks are finite, have distinct triggers and print
only where their sounds or effects could be noticed.

A trial at the far end before putting any parcel aboard proves there is no
need to race the sled. Arrive with it another way to compare what the rooms
say before and after. The new district has no dialogue menu or extra
ending requirements. It borrows the relationship between travel, audience
and late arrival in Beyond Zork's gondola, not its route or dialogue.

### A parser transcript (excerpt)

In the Warming Room, after picking up the brick and sleeve:

> **put brick on hob**
>
> You slide the brick onto the hob. A thin line of moisture appears at its feet.

> **feel brick**
>
> The brick is cold all the way through. The wicker feet once kept it from
> burning somebody's knees.
>
> Condensation dries in a pale ring around the brick. The hob has warmed it
> through.

Take the brick, put it in the sleeve, go east, load the sleeve, and pull the
brake. With the buffer still folded away, follow the rail east and east:

> **read travel board**
>
> Marks on the travel board: LOAD, OUT, CATCH, and RETURN. The pointer reads OUT.

> **east**
>
> […] The wheels clatter past the open catch and drop onto the lower return rail.

It comes home with the same parcel. Set the leather buffer (`push buffer`),
go back for the sled, and release it again. At the far end, the wheels go
quiet against leather. Leave the sleeve on the receiving bench; the end of
the story notices only heat the player actually brought there.

## Calder's round behind the glass

A painted stair rises from Back Office Kitchen. The seven glazing rooms
loop from the landing and felt locker through the bell wiring and draught
test, then back via painted foot marks and the felt footbridge. The gate
at Quiet Crossover is an optional, reversible connection to Watch
Platform. Neither direction leads to a train or decides what to do about
the berth. The kitchen stair is still usable when the gate is shut.

The station is still empty on the player's side of the glass. After proof
of a real train, the work bell can call Calder, the fitter on the other
side. She walks from the landing to the test grille and then, only if she
has a physical reading, to the spring gate. You can speak to her where
she is, or follow the sound without ever speaking to her. The tape is a
real forked piece of felt: clip it to the grille and the short end lies
flat but the long end blows away from the pane. Calder's pencilled low
arrow survives a missed round, even when her temporary hold does not.

From the actual parser transcript:

> **put forked ribbon on grille**
>
> You clip the forked ribbon to the test grille. Its high end lies flat.
> The long lower end blows back over your knuckles.

Call the work bell, go north and listen to the ribbon. Calder's heels
stop beside the grille. Go north and then northeast; the fitter will
follow the draught a few turns after the first bell:

> “There. The bottom one blows the wrong way.” Calder follows the
> draught to the crossover and holds back the gate with her boot.
> “Little notch. You've half a minute.”

> **put rubber wedge in safety notch**
>
> You thumb the rubber wedge into the notch. Calder shifts a little
> weight from her boot. The gate doesn't move. The tread is clear
> northeast to Watch Platform.

The round can be repeated if missed; it isn't a deadline for the story.
The fitted wedge can be recovered, opening and closing both approaches
according to the real gate state. There are no new reader-menu choices.
The original rescue may acknowledge the quieter path only if the wedge
is still there at the end.

## Venn at the Claim Window

Six claim rooms join two existing doors. Go up from Freight Office into
the Two-Pan Vestibule, or down from Appeals Desk into Footstep Passage.
The pans, receipt and footplate show different parts of the same mistake:
somebody let the form's weight column stand in for the number of people
who walked through. The lower pan stands over two sizes of heel-mark;
the little footplate clicks differently when you cross it.

Venn is the relief porter, on the far side of the glass. Having proved a
real train, a player can meet her without using the Old Call Box or
tripping the fitter's bell. On the first visit she may interrupt after
an ordinary action, or react immediately if examined. Walking away
catches neither line and uses up only the automatic opening. Talking to
Venn deliberately still explains the offer; it does not verify a claim.

> **examine porter**
>
> On the underside of her cuff somebody has cross-stitched a mark where
> she can stop winding it. Venn puts a thumb over the word PIECES.
> “I'll enter the number. You don't have to tell me their names. If
> you've found a heel tag, hold up the back so I can see what it counted.”

Use the polished back of the brass hook to find the real tag. The scale
can weigh it but cannot interpret it. The Oil Bench's blotter lifts the
oil without spreading it: put the tag on the pad, press it, then pick
up the same tag. Show it to Venn and she can verify both heels. The
player still has the tag. Handing it over deliberately then files it in
the cubby; you can take it back. Merely putting it into the cubby doesn't
forge Venn's verification.

> **show heel tag to Venn**
>
> Venn follows the little heel marks with her thumbnail on the glass.
> “Not two cases, then. Two sets of feet.” She clears the low part of the
> cubby. “Give it here if you want that entered. You can always take it back.”

> **give heel tag to keeper**
>
> Venn slides the tag into the low cubby and rolls the dater back under
> her palm. You hear it punch the paper once for each heel. “Two people.
> No need to add their names.”

Read the old late docket below to see the separate impression. Withdrawing
the tag also withdraws that impression. Only an actual filed tag changes
the original ending's record; it never chooses a berth. There is no
price, item loss or one-turn condition. The scene borrows the distinction
between looking, showing and handing over from Beyond Zork's cook, not
his trade, setting or prose.

## Thaw cisterns: in sight, out of reach

Take the dry ladder down from Heater Sump. Nine places follow the old
heater runoff: the warm landing, inlet, spill lip, tally cavity, gauge
cut, skin bridge, tide steps, recovery net and drain trap. The stairs
and dry ladder keep both ends explorable independently of the water.
A submerged upper plate is not a safe crossing until the low drain has
been tested and opened. It then joins the existing Runoff Walk in both
directions.

The inlet brings a light birch float close enough to take, then the
current carries the *same object* north behind the riveted spill screen.
You can still examine the float there, but reaching for it cannot move
it into hand. The last leg takes it to the wicker net. The current
doesn't wait for a reader: the net will keep the float if both beats
pass offstage. Taking it early stops its passage without spawning a
second key. There is no irrecoverable miss.

From a native parser run at Spill Lip:

> Something pale rides the fall. The birch float is still visible
> through the bars.

> **take float**
>
> You can see it through the bars. Your fingers can't get there.
> The wicker net is lower down.

Take the float from that net, or from the inlet on an earlier visit.
Its brass fork fits both recessed fittings: turn the test tap with
the key to leave an outward-flow stain, then use the same key on the
drain spindle. Calibration equipment and other tools remain in hand
when refused. Turning the spindle back covers the upper plate again;
it does not take away the dry ladder or undo the original heater-sump
bypass. The echo heard at the old sump changes with the real flow.
If the old call has been connected, Nella hears the same difference.

The scene borrows Beyond Zork's wharf distinction between visible
driftwood and reachable driftwood. In this station, the lower bank
holds what the reader missed, and the object can still do its work.

## The Shared Pane

Go up from Second Shift Window and walk across the rubber where a person
can move without the station bell needing to cover their steps. Or take
the quiet route through the window seats and sit down to see the mirror at
a child's height. Both lead through the Palm Gallery to the Shared Pane.
The second stair goes down to Old Signal Room. These five rooms join two
already playable districts without making the connection an unlock.

After the normal gauge comparison, entering the Shared Pane shows Nella
trying to take the child's schoolbag, then changing her mind and making
room for it on her knee. The bag is a visible object that remains on the
other side. This is not a timed event or a second person aboard: Nella's
existing voice on the old call will remember what happened at the pane.
Talking, listening, and trying the sash expose how sound and a look cross
different boundaries.

> **wave at Nella**
>
> You hold your palm low, where it won't look like a command. After a
> moment the child takes one hand off the bag and copies you. Nella
> doesn't ask her to say anything.

> **ask Nella about goodbye** (after raising the low sash)
>
> “One word, then,” says Nella, and stops there. The child tries a longer
> breath first. “Home,” she says, not quite to you and not quite to
> herself. “That's all I want to say when we get there.”

Showing the blue call ticket is optional. Nella sees her own small
request to leave the cups out; if both dates are on it she reads both.
The paper stays with the player, is not filed, and cannot be pushed
through the glass. You can change the farewell later without making the
child rehearse the same word again. A wave is not a substitute for
quarantine, and a word is not a vote for rescue. All four combinations
produce a different ending beat while the berth decision remains exactly
where it was.

## The bogie and Venn's cuff

The old Cable Loft, Freight Return and Transfer Archive all still meet
at Bogies on Blocks. The axle label is still readable. The frame now
has its own scope: you can see the blue twill in the dry recess before
you can reach it. Treating the frame as the subject (searching, trying
to climb it) differs from treating it as a destination (putting
something inside). The drawbar, not a hidden inventory condition,
keeps your hand out. Its container hook checks the reachable object
even when you address the cloth directly.

> **look under wagon**
>
> The axle blocks keep the wheels clear, but the drawbar lies across
> the dry recess. You can see under it, but its edge comes down like a
> blade. Behind it lies a strip of blue twill, still in its factory fold.

Take the actual leather sling from Stretcher Bay. `TIE SLING TO DRAWBAR`
or `PUT SLING ON DRAWBAR` places the strap, but does not raise the bar.
`PULL ON SLING` or `RAISE DRAWBAR` takes the weight and catches the pawl.
After that you can untie the sling, take the cloth even with the strap
removed, and lower the bar again. The old exits are never blocked.

At the Claim Window, Venn's cuff connects the blue offcut to someone
who could use it. Showing it leaves the cloth in hand; giving it changes
what she does when you next look. It is not a second piece of evidence
or a claim to file. The sleeve returns in either ending, whether she
has a child to seat or only an unused key to put away.

The drawbar, Venn, and Nella behind the Shared Pane now use native
`DESCFCN` room listings. Walls and exits live in the room prose;
the object controls its own appearance. The drawbar lists its current
position and whether the sling is still attached. Venn can count a
receipt, check a filed claim, or visibly mend her cuff. Nella only
appears once the gauge has proved the train and then reacts to a word
or a wave. These are observations, not additional actions or clocks.
