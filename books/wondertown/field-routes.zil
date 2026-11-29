;"Adventure-specific optional routes. Each repair is monotone and cannot make the original route unwinnable."
<GLOBAL WT-DOUBLE-MOULD-DONE <>>
<GLOBAL WT-PEG-GAUGE-DONE <>>
<GLOBAL WT-ADJUSTABLE-RAMP-DONE <>>
<GLOBAL WT-SPRING-CATCH-DONE <>>

<ROUTINE WT-SCARRED-CLAMP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SCARRED-CLAMP> <TELL "Tolliver sawed one face of the clamp low enough for an apprentice to reach. It has not been shut that way for years." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-SCARRED-CLAMP>
        <TELL "Pip nudges it through half a turn. The wire stops rubbing against its scar." CR> <RTRUE>)>>

<ROUTINE WT-PAINT-STIRRER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PAINT-STIRRER> <TELL "One end is colored exactly like the old shop's windows. The other is no color at all, to save the wood where hands go." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-PAINT-STIRRER>
        <TELL "Pip draws it to the edge and pushes the shavings back with the unpainted end." CR> <RTRUE>)>>

<ROUTINE WT-DOUBLE-MOULD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-DOUBLE-MOULD> <TELL "The tin test duck copies the wooden duck on the workbench, but its left wheel needs the shallower bore. Pip can tell by the side marked with a single scratch." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE LOOK-UNDER> <THIS-IS-IT ,WT-DOUBLE-MOULD>
        <COND (,WT-DOUBLE-MOULD-DONE <TELL "It is already set. ">) (T <SETG WT-DOUBLE-MOULD-DONE T>)>
        <TELL "Pip brushes the space clean. The shallower print has DUCK LEFT scratched into its bottom." CR> <RTRUE>)>>

<ROUTINE WT-LEATHER-GUARD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-LEATHER-GUARD> <TELL "The guard has the same three stitches as Pip's apron. Tolliver made it finger-small on purpose." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-LEATHER-GUARD>
        <TELL "Pip smooths the leather down. It covers the splinter with a curl that looks like a smile." CR> <RTRUE>)>>

<ROUTINE WT-BENT-CALIPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BENT-CALIPER> <TELL "Calipers measure the wheel seat. The left depression is shallower than the right." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-BENT-CALIPER>
        <TELL "Pip leaves the caliper one notch short on the left. The duck won't drag one side now." CR> <RTRUE>)>>

<ROUTINE WT-PEG-GAUGE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PEG-GAUGE> <TELL "The gauge stops at the new measurement. Getting the left wheel wrong again would pinch its rim against the frame." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-PEG-GAUGE>
        <COND (<NOT ,WT-DOUBLE-MOULD-DONE> <TELL "Examine the impressions for the left wheel, then set the caliper at the framing board. The measurement is no use without a side." CR> <RTRUE>)>
        <COND (,WT-PEG-GAUGE-DONE <TELL "It is already set. ">) (T <SETG WT-PEG-GAUGE-DONE T>)>
        <TELL "Pip pushes the gauge to the shallow mark, leaving a small strip of forest green above it." CR> <RTRUE>)>>

<ROUTINE WT-PAPER-PATTERN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PAPER-PATTERN> <TELL "Tolliver made his apron from the same shape, only wide enough for the middle finger of his hand." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-PAPER-PATTERN>
        <TELL "The short side has a little note in pencil: LEAVE ROOM FOR ANOTHER PAIR OF HANDS." CR> <RTRUE>)>>

<ROUTINE WT-BLUE-COUNTERWEIGHT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BLUE-COUNTERWEIGHT> <TELL "The counterweight is heavier than it looks. Lift it only far enough to make the smallest gap in the drying lines." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,WT-BLUE-COUNTERWEIGHT>
        <TELL "The first thread rises without shaking a drop of paint loose." CR> <RTRUE>)>>

<ROUTINE WT-ADJUSTABLE-RAMP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-ADJUSTABLE-RAMP> <TELL "The track needs the wheel depth from the axle slot. On an empty measure the duck drifts toward the edge." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-ADJUSTABLE-RAMP>
        <COND (<NOT ,WT-PEG-GAUGE-DONE> <TELL "Mark the depth in the axle slot before building a ramp for two wheels that do not match." CR> <RTRUE>)>
        <COND (,WT-ADJUSTABLE-RAMP-DONE <TELL "It is already set. ">) (T <SETG WT-ADJUSTABLE-RAMP-DONE T>)>
        <TELL "The duck goes straight down the first one-inch slope. The height of the ramp will not send it off the shelf." CR> <RTRUE>)>>

<ROUTINE WT-DIVIDERS-COMB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-DIVIDERS-COMB> <TELL "The teeth are farther apart than they need to be. Someone left room for patterns that have not been drawn yet." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-DIVIDERS-COMB>
        <TELL "Pip pulls the comb straight and returns it so the next drawer closes gently." CR> <RTRUE>)>>

<ROUTINE WT-SPRING-CATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SPRING-CATCH> <TELL "The pale tooth keeps the duck safe on the shelf between tests. A finished ramp and its wheel reading are the two checks." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-SPRING-CATCH>
        <COND (<NOT ,WT-ADJUSTABLE-RAMP-DONE> <TELL "Set the adjustable ramp with the axle depth before releasing the duck." CR> <RTRUE>)>
        <COND (,WT-SPRING-CATCH-DONE <TELL "It is already set. ">) (T <SETG WT-SPRING-CATCH-DONE T> <MOVE ,WT-TIN-DUCK ,WT-DUCK-TEST-TRACK> <FSET ,WT-TIN-DUCK ,TOUCHBIT>)>
        <TELL "Pip draws the catch and the tin duck rolls six inches without tipping. Six inches is apparently quite a long way for a first outing." CR> <RTRUE>)>>

<ROUTINE WT-FELT-BRUSH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-FELT-BRUSH> <TELL "In the middle the bristles go in two directions. Pip used to brush against the grain when nobody was watching." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-FELT-BRUSH>
        <TELL "Pip smooths it with the grain. The brush fits better that way." CR> <RTRUE>)>>
<GLOBAL WT-KEEPER-LOG-DONE <>>
<GLOBAL WT-TILTED-MIRROR-DONE <>>
<GLOBAL WT-STRANDED-CHAIN-DONE <>>
<GLOBAL WT-DOUBLE-CATCH-DONE <>>

<ROUTINE WT-LACED-RUNG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-LACED-RUNG> <TELL "An old wire stitches the cracked rung to the stiffest beam. It will hold if Pip keeps weight near its middle." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-LACED-RUNG>
        <TELL "Pip pulls its loose end through the stitch and makes the toe space large enough." CR> <RTRUE>)>>

<ROUTINE WT-YELLOW-LENS-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-YELLOW-LENS> <TELL "The frosted face softens light. Put that face toward the sleepers, not toward the cold mirror." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-YELLOW-LENS>
        <TELL "Pip turns the fogged face toward the square. Two hard dots become one soft circle." CR> <RTRUE>)>>

<ROUTINE WT-SEED-TRAY-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SEED-TRAY> <TELL "The tray has a long back; it catches the seeds that would otherwise roll down and jam the lamp mechanism." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-SEED-TRAY>
        <TELL "Pip pushes the tray up the last nail head and listens to the seeds slide uphill together." CR> <RTRUE>)>>

<ROUTINE WT-KEEPER-LOG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-KEEPER-LOG> <TELL "Tonight the lamps wink from lower to higher; the mirror only points straight after they stop. One pen mark is shaped like an arrow back toward the square." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-KEEPER-LOG>
        <COND (,WT-KEEPER-LOG-DONE <TELL "It is already set. ">) (T <SETG WT-KEEPER-LOG-DONE T>)>
        <TELL "The log opens flat. Tolliver's last shift begins 'NO FLOODLIGHT. I DON'T WANT TO WAKE EVERYONE AT ONCE.'" CR> <RTRUE>)>>

<ROUTINE WT-MILKY-PANE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-MILKY-PANE> <TELL "The pane's lip is dry. Its milky finish should face the bright side so the outside stays dim." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-MILKY-PANE>
        <TELL "Pip rubs a nail's width of frost from the lip and leaves the good face alone." CR> <RTRUE>)>>

<ROUTINE WT-TILTED-MIRROR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-TILTED-MIRROR> <TELL "After you read the keeper log, set the mirror over the first low lamp. The square should not look like dawn until dawn." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-TILTED-MIRROR>
        <COND (<NOT ,WT-KEEPER-LOG-DONE> <TELL "Read the keeper log first. It explains which lamp to signal and why the high houses should stay dark." CR> <RTRUE>)>
        <COND (,WT-TILTED-MIRROR-DONE <TELL "It is already set. ">) (T <SETG WT-TILTED-MIRROR-DONE T>)>
        <TELL "The low lamp gets a triangle of light. The tall windows remain dark." CR> <RTRUE>)>>

<ROUTINE WT-WICK-DRUM-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WICK-DRUM> <TELL "There is enough candlewick to run all night if none is fed into the wrong machine." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-WICK-DRUM>
        <TELL "Pip eases a turn loose. The new part curls kindly rather than snapping." CR> <RTRUE>)>>

<ROUTINE WT-SPRUNG-SHUTTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SPRUNG-SHUTTER> <TELL "Closing it by hand would pinch the old paper lip. Lifting the catch first would not." CR> <RTRUE>)
       (<VERB? CLOSE> <THIS-IS-IT ,WT-SPRUNG-SHUTTER>
        <TELL "A spring shakes twice. You hold the old paper clear with a finger until the draft stops." CR> <RTRUE>)>>

<ROUTINE WT-STRANDED-CHAIN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-STRANDED-CHAIN> <TELL "Lower this lamp only once the mirror lights the foot of the square. It keeps the first step visible without flooding the upstairs rooms." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-STRANDED-CHAIN>
        <COND (<NOT ,WT-TILTED-MIRROR-DONE> <TELL "Aim the signal mirror over the low lamp before taking it off its chain." CR> <RTRUE>)>
        <COND (,WT-STRANDED-CHAIN-DONE <TELL "It is already set. ">) (T <SETG WT-STRANDED-CHAIN-DONE T>)>
        <TELL "Pip lowers it a careful inch. A thin circle of light closes around the marker in the cobbles." CR> <RTRUE>)>>

<ROUTINE WT-CEDAR-PLUG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CEDAR-PLUG> <TELL "The plug's ridges match the shape of a bent swallow's wing. The flock tried to get through here when the cold came on." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-CEDAR-PLUG>
        <TELL "Pip sweeps out a little worm dust and leaves the plug in its place." CR> <RTRUE>)>>

<ROUTINE WT-DOUBLE-CATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-DOUBLE-CATCH> <TELL "Once the low lamp lights its marker, this catch passes the glow from lamp to lamp without blasting the high windows." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-DOUBLE-CATCH>
        <COND (<NOT ,WT-STRANDED-CHAIN-DONE> <TELL "Lower the chain at Low Lamp Platform first." CR> <RTRUE>)>
        <COND (,WT-DOUBLE-CATCH-DONE <TELL "It is already set. ">) (T <SETG WT-DOUBLE-CATCH-DONE T>)>
        <TELL "The catch clicks twice. One lamp after another blinks on as if it were opening a reluctant eye." CR> <RTRUE>)>>

<ROUTINE WT-CHINA-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CHINA-CUP> <TELL "The first drops make separate rings. The last one lands too slowly to start a new ring." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,WT-CHINA-CUP>
        <TELL "Pip puts one finger on the rim and feels the third tap through the china." CR> <RTRUE>)>>
<GLOBAL WT-CHALK-ROUTE-DONE <>>
<GLOBAL WT-BLUE-LEDGER-DONE <>>
<GLOBAL WT-RED-LEVER-DONE <>>
<GLOBAL WT-WOODEN-MOUTH-DONE <>>

<ROUTINE WT-HINGED-SLOT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-HINGED-SLOT> <TELL "Scrap wire has repaired the spring without covering the chipped paint that reads RETURN." CR> <RTRUE>)
       (<VERB? OPEN> <THIS-IS-IT ,WT-HINGED-SLOT>
        <TELL "The slot creaks open, then settles at a finger's breadth." CR> <RTRUE>)>>

<ROUTINE WT-CHALK-ROUTE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CHALK-ROUTE> <TELL "A thick arrow means carry to the square. A thin arrow means carry back to the toy who wrote it, whether or not they live at the same address." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-CHALK-ROUTE>
        <COND (,WT-CHALK-ROUTE-DONE <TELL "It is already set. ">) (T <SETG WT-CHALK-ROUTE-DONE T>)>
        <TELL "Pip finds a thin arrow under a scuff and traces it with one clean fingertip." CR> <RTRUE>)>>

<ROUTINE WT-RED-SPOOL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-RED-SPOOL> <TELL "The thread goes the whole length of the counter before reaching an envelope. A split rim cannot be expected to choose a direction for it." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-RED-SPOOL>
        <TELL "Pip takes a single turn off the split and rests the good end under the edge." CR> <RTRUE>)>>

<ROUTINE WT-BLUE-LEDGER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BLUE-LEDGER> <TELL "Read the return mark on the snow stairs before sorting this away. A toy that moved out did not necessarily ask for no more post." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-BLUE-LEDGER>
        <COND (<NOT ,WT-CHALK-ROUTE-DONE> <TELL "Read the chalk route on the snow stairs first. Without it this mark could mean final refuse or a return trip." CR> <RTRUE>)>
        <COND (,WT-BLUE-LEDGER-DONE <TELL "It is already set. ">) (T <SETG WT-BLUE-LEDGER-DONE T>)>
        <TELL "Pip reads: RED FOX, NO NEW ADDRESS. RETURN TO SENDER? The question mark looks pencilled in much later than the rest." CR> <RTRUE>)>>

<ROUTINE WT-THIN-FLAP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-THIN-FLAP> <TELL "Under the flap is a joint repair in a different shade of red, the way someone mended it after the first address came off." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,WT-THIN-FLAP>
        <TELL "Pip turns it just enough to see the old address in all its faded, careful letters." CR> <RTRUE>)>>

<ROUTINE WT-BLANK-SLIDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BLANK-SLIDER> <TELL "An innkeeper's name has been scraped out, but the shape of one letter is still visible beside the slot." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-BLANK-SLIDER>
        <TELL "Pip presses the blank over the worn mark. For a moment the missing letter looks like it was put back." CR> <RTRUE>)>>

<ROUTINE WT-STAMP-PAD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-STAMP-PAD> <TELL "Only the far right corner takes ink. The stamps in the middle are too dry to recognize an address." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-STAMP-PAD>
        <TELL "Pip presses lightly. The heel of one hand comes away with a blue crescent." CR> <RTRUE>)>>

<ROUTINE WT-BRASS-GUIDE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BRASS-GUIDE> <TELL "It has three slots and one smooth space. Someday there may be a package that doesn't fit any slot." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-BRASS-GUIDE>
        <TELL "Pip turns the guide around to see how much larger its blank side is." CR> <RTRUE>)>>

<ROUTINE WT-RED-LEVER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-RED-LEVER> <TELL "Pull it only once the dead letter register identifies the sender: Red Fox is a return that still needs somewhere to go." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-RED-LEVER>
        <COND (<NOT ,WT-BLUE-LEDGER-DONE> <TELL "Check the thin arrow on the snow stairs and read the blue ledger to find out where the reply was sent." CR> <RTRUE>)>
        <COND (,WT-RED-LEVER-DONE <TELL "It is already set. ">) (T <SETG WT-RED-LEVER-DONE T>)>
        <TELL "Pip pulls on the pause. A brass letter F replaces R on the wheel, and the fox's letter stays in the route." CR> <RTRUE>)>>

<ROUTINE WT-COOL-GLUEPOT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-COOL-GLUEPOT> <TELL "Cooked flour glue is no good once it reeks of vinegar. This one still smells of wheat." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,WT-COOL-GLUEPOT>
        <TELL "The fresh smell makes Pip remember lunch, which has been a very long time ago." CR> <RTRUE>)>>

<ROUTINE WT-WOODEN-MOUTH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOODEN-MOUTH> <TELL "The back of the slot opens toward the fox's route only if the forwarding clock has really changed it." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-WOODEN-MOUTH>
        <COND (<NOT ,WT-RED-LEVER-DONE> <TELL "Set the red lever to forward the fox's letter before using the dispatch slot." CR> <RTRUE>)>
        <COND (,WT-WOODEN-MOUTH-DONE <TELL "It is already set. ">) (T <SETG WT-WOODEN-MOUTH-DONE T>)>
        <TELL "The letter skates too far to reach and drops into the narrow box. Somewhere far below a wooden clapper says delivered." CR> <RTRUE>)>>

<ROUTINE WT-ROLLER-FRAME-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-ROLLER-FRAME> <TELL "The frame has a spare notch on one side, so a paper too wide for the old form can still be dried." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-ROLLER-FRAME>
        <TELL "Pip tries the wide notch and puts no paper in it. The empty gap looks important." CR> <RTRUE>)>>
<GLOBAL WT-CHECKED-LEDGER-DONE <>>
<GLOBAL WT-CAST-SOCKET-DONE <>>
<GLOBAL WT-SHORT-JACK-DONE <>>
<GLOBAL WT-SIDE-BOLT-DONE <>>

<ROUTINE WT-RUNG-CRADLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-RUNG-CRADLE> <TELL "A dull step tucked behind the cradle keeps hooves off the metal curls. The lower run is marked for loose joints." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-RUNG-CRADLE>
        <TELL "Pip presses the cradle flat against the wall, making the least sharp edge into a foothold." CR> <RTRUE>)>>

<ROUTINE WT-WHISKER-BRUSH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WHISKER-BRUSH> <TELL "Someone used this brush to tease wool out of a leg joint instead of scraping the wool away." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-WHISKER-BRUSH>
        <TELL "Pip frees a little grey curl from the brush and leaves it caught on the nail." CR> <RTRUE>)>>

<ROUTINE WT-CHECKED-LEDGER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CHECKED-LEDGER> <TELL "A box around the tin mule's name means keep the other legs. The replacement only needs to carry weight, not match." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-CHECKED-LEDGER>
        <COND (,WT-CHECKED-LEDGER-DONE <TELL "It is already set. ">) (T <SETG WT-CHECKED-LEDGER-DONE T>)>
        <TELL "Two legs bear front weight; the mount at the back must sit sideways. The handwritten comment is 'LET IT BE CROOKED IF IT WILL WALK.'" CR> <RTRUE>)>>

<ROUTINE WT-WOBBLE-FRAME-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOBBLE-FRAME> <TELL "The third leg's weight moves sideways. See how far the frame gives before the other side has to catch it." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-WOBBLE-FRAME>
        <TELL "Pip pushes the loose end. It settles only after both bottom shoes are down." CR> <RTRUE>)>>

<ROUTINE WT-CAST-SOCKET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CAST-SOCKET> <TELL "Turn the slot sideways for the mule from the ledger. Its new leg will carry weight without crowding the old legs." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-CAST-SOCKET>
        <COND (<NOT ,WT-CHECKED-LEDGER-DONE> <TELL "Read the checked ledger. The measurements are in pencil beside the box, not stamped on the socket." CR> <RTRUE>)>
        <COND (,WT-CAST-SOCKET-DONE <TELL "It is already set. ">) (T <SETG WT-CAST-SOCKET-DONE T>)>
        <TELL "The socket turns just until it has a sideways slit bright enough to see through." CR> <RTRUE>)>>

<ROUTINE WT-PIVOT-PIN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PIVOT-PIN> <TELL "One broken end is as smooth as bone. The chip looks new, but it has been there for more than a winter." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-PIVOT-PIN>
        <TELL "You settle the pin halfway back. It keeps the hinge from waggling on its far edge." CR> <RTRUE>)>>

<ROUTINE WT-FELT-FILTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-FELT-FILTER> <TELL "Lifting the filter straight up will lift the metal dust with it. Left loose, it bobs and sends the dust further in." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,WT-FELT-FILTER>
        <TELL "Pip raises it until the first drops run clear. The rest will take time." CR> <RTRUE>)>>

<ROUTINE WT-WOOL-PAD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOOL-PAD> <TELL "The round patch is softer than the rest. It was cut to leave room for a joint, not to hide a stain." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-WOOL-PAD>
        <TELL "Pip feels a thick seam and runs a thumb around the free hinge space." CR> <RTRUE>)>>

<ROUTINE WT-SHORT-JACK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SHORT-JACK> <TELL "Use the sideways socket before lowering the jack. This isn't a crash test." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-SHORT-JACK>
        <COND (<NOT ,WT-CAST-SOCKET-DONE> <TELL "Turn the socket to the sideways shape first, or the first step will be a fall." CR> <RTRUE>)>
        <COND (,WT-SHORT-JACK-DONE <TELL "It is already set. ">) (T <SETG WT-SHORT-JACK-DONE T>)>
        <TELL "Pip eases the weight onto the replacement. The short hoof touches before the back of the jack touches the boards." CR> <RTRUE>)>>

<ROUTINE WT-COUNTER-MAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-COUNTER-MAT> <TELL "The lip is worn by rolling, not running. Small wheels used this place before the new shoes were tried here." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-COUNTER-MAT>
        <TELL "Pip pulls the mat to cover the narrowest corner. It stays in place under the flat little jackknife." CR> <RTRUE>)>>

<ROUTINE WT-SIDE-BOLT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SIDE-BOLT> <TELL "When the first step bears weight, open the lower side. A good mended mule can refuse the high gate." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-SIDE-BOLT>
        <COND (<NOT ,WT-SHORT-JACK-DONE> <TELL "Lower the jack at Mule Trial Pen before opening the training gate." CR> <RTRUE>)>
        <COND (,WT-SIDE-BOLT-DONE <TELL "It is already set. ">) (T <SETG WT-SIDE-BOLT-DONE T> <MOVE ,WT-TIN-MULE ,WT-KNEE-HIGH-GATE> <FSET ,WT-TIN-MULE ,TOUCHBIT>)>
        <TELL "Pip pulls it open. The mended mule walks through with one deliberately wide step." CR> <RTRUE>)>>

<ROUTINE WT-PASTE-JAR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PASTE-JAR> <TELL "Damp paste is sour at the rim and milder just beneath it. Today the work can wait until the paste sets." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,WT-PASTE-JAR>
        <TELL "Pip sniffs and sets the jar back, leaving its water quiet enough to settle." CR> <RTRUE>)>>
<GLOBAL WT-NOTCHED-CAST-LIST-DONE <>>
<GLOBAL WT-HIDDEN-PULLEY-DONE <>>
<GLOBAL WT-DIMMER-TONGUE-DONE <>>
<GLOBAL WT-PADDED-CLEAT-DONE <>>

<ROUTINE WT-WOVEN-HASP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOVEN-HASP> <TELL "The tongue is wool instead of iron. Whoever wanted the box shut expected a little give in the lid." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,WT-WOVEN-HASP>
        <TELL "Pip raises the tongue. The lid opens a breath and smells of cinnamon." CR> <RTRUE>)>>

<ROUTINE WT-WOODEN-SLIPPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOODEN-SLIPPER> <TELL "Marks on the instep show this shoe was resoled from the inside. Somebody danced right through the first sole." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-WOODEN-SLIPPER>
        <TELL "The wood is cold; the silk lining keeps using the shape of the missing foot." CR> <RTRUE>)>>

<ROUTINE WT-NOTCHED-CAST-LIST-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-NOTCHED-CAST-LIST> <TELL "The missing role is The Fox. Last time the curtain rose from the side so no one had to enter in full light." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-NOTCHED-CAST-LIST>
        <COND (,WT-NOTCHED-CAST-LIST-DONE <TELL "It is already set. ">) (T <SETG WT-NOTCHED-CAST-LIST-DONE T>)>
        <TELL "The fox's line, almost rubbed away: IF YOU LEAVE ME A LITTLE DARK, I CAN START." CR> <RTRUE>)>>

<ROUTINE WT-PAPER-CONE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PAPER-CONE> <TELL "Folded card stops the sound going upstairs. A good whisper should run along the curtains, not through the rafters." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,WT-PAPER-CONE>
        <TELL "Pip hears a tiny creak where a pin goes in and comes out of old wood." CR> <RTRUE>)>>

<ROUTINE WT-IRON-COSTUME-HOOK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-IRON-COSTUME-HOOK> <TELL "The fox costume was hanging here long enough to polish a patch on the hook. It didn't have to look new to be worth putting back." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-IRON-COSTUME-HOOK>
        <TELL "Pip rubs the square smooth enough that one loose strand comes off on his sleeve." CR> <RTRUE>)>>

<ROUTINE WT-HIDDEN-PULLEY-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-HIDDEN-PULLEY> <TELL "Turn the curtain out of full light. The cast list says why the fox always needed this cue." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-HIDDEN-PULLEY>
        <COND (<NOT ,WT-NOTCHED-CAST-LIST-DONE> <TELL "Read the old cast list before changing the curtain. It explains which entrance the fox used." CR> <RTRUE>)>
        <COND (,WT-HIDDEN-PULLEY-DONE <TELL "It is already set. ">) (T <SETG WT-HIDDEN-PULLEY-DONE T>)>
        <TELL "The red cloth runs across but leaves a little darkness backstage." CR> <RTRUE>)>>

<ROUTINE WT-EMBROIDERED-TAIL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-EMBROIDERED-TAIL> <TELL "One end of the embroidery has three repair knots. Where the thread broke, the fox left the stage a different way." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-EMBROIDERED-TAIL>
        <TELL "Pip sets both feet over the tail as if keeping it warm for its owner." CR> <RTRUE>)>>

<ROUTINE WT-BACKED-CUE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BACKED-CUE> <TELL "The next line should be spoken offstage, useful if the listener isn't ready to be seen." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-BACKED-CUE>
        <TELL "It says in pencil: KEEP ONE FOOT WHERE THE SHADOW IS." CR> <RTRUE>)>>

<ROUTINE WT-DIMMER-TONGUE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-DIMMER-TONGUE> <TELL "Set this only after the wings are where the cast list says. The fox needs enough light to see, not enough to be seen." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-DIMMER-TONGUE>
        <COND (<NOT ,WT-HIDDEN-PULLEY-DONE> <TELL "Set the wing pulley to leave a dark entrance first." CR> <RTRUE>)>
        <COND (,WT-DIMMER-TONGUE-DONE <TELL "It is already set. ">) (T <SETG WT-DIMMER-TONGUE-DONE T>)>
        <TELL "Pip pushes it into the left notch. The floor glows softly, out of the audience's eyes." CR> <RTRUE>)>>

<ROUTINE WT-SOFT-STOPPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SOFT-STOPPER> <TELL "This stopper makes applause come back muffled. It is not a trick: backstage applause does not have to cross the room to count." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-SOFT-STOPPER>
        <TELL "Pip tamps the wool down and the knuckle taps disappear." CR> <RTRUE>)>>

<ROUTINE WT-PADDED-CLEAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PADDED-CLEAT> <TELL "Tie off after the stage can be seen without glare. If the rig is ready, make tomorrow's curtain easy for a smaller hand." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-PADDED-CLEAT>
        <COND (<NOT ,WT-DIMMER-TONGUE-DONE> <TELL "Set the dimmer tongue on the half-light stage. The curtain alone cannot make the light gentle." CR> <RTRUE>)>
        <COND (,WT-PADDED-CLEAT-DONE <TELL "It is already set. ">) (T <SETG WT-PADDED-CLEAT-DONE T>)>
        <TELL "The cord lifts smoothly and carries the old curtain into place. At the edge of the stage there is just room for one wooden fox." CR> <RTRUE>)>>

<ROUTINE WT-VELVET-SCRAP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-VELVET-SCRAP> <TELL "The velvet is still deep green underneath. The worn side has the shape of years of children leaning forward." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-VELVET-SCRAP>
        <TELL "Pip folds the green side back into its own darkness and leaves a place to sit." CR> <RTRUE>)>>

<ROUTINE WT-BENCH-ROUNDS ()
 <COND (,REPAIR-BOOK-OPEN <TELL "Close the repair book before leaving the workbench." CR> <RFALSE>)
       (T <RETURN ,WT-LAMP-PLATFORM>)>>

<ROUTINE WT-ROUNDS-EPILOGUE ()
 <COND (,WT-SPRING-CATCH-DONE <TELL "Over the workbench the tin test duck rolls its newly balanced wheels. It pauses at the edge, builds up its courage, and turns for a second lap." CR>)>
 <COND (,WT-DOUBLE-CATCH-DONE <TELL "The lamps wake in order, low by the cobbles and then high over the square. The baker at the corner raises a wooden loaf to Pip in both relief and greeting." CR>)>
 <COND (,WT-WOODEN-MOUTH-DONE <TELL "The night post delivers one letter before sunrise. Nutmeg can smell the news before it reaches her, cedar and the small, woody scent of a paper envelope." CR>)>
 <COND (,WT-SIDE-BOLT-DONE <TELL "The scrap-yard lamp shows a crooked tin mule leaving under its own power. It does not go straight. It waves its crooked head once and keeps going." CR>)>
 <COND (,WT-PADDED-CLEAT-DONE <TELL "Tolliver recognizes the bit of red curtain before he sees Pip. 'I remember where we hung that,' he says. The old theater gets another evening." CR>)>>

<ROUTINE WT-ROUNDS-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,WT-LAMP-PLATFORM>
        <CHOICE "wt.1.1.inspect" "Look closely at the scarred clamp" "examine scarred clamp" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.1.action" "Turn the scarred clamp" "turn scarred clamp" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.1.north" "Head north toward Taper Alley" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.1.east" "Head east toward Duck Framing Board" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.1.south" "Head south toward Paint Drying Bay" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.1.west" "Head west toward Duck Release Bay" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.1.down" "Head down toward Workbench Top" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-TAPER-ALLEY>
        <CHOICE "wt.1.2.inspect" "Look closely at the paint stirrer" "examine paint stirrer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.2.action" "Pull the paint stirrer" "pull paint stirrer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.2.south" "Head south toward Lamp Platform" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.2.north" "Head north toward Wax Impressions" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.2.west" "Head west toward Sanding Pocket" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-WAX-IMPRESSIONS>
        <CHOICE "wt.1.3.inspect" "Look closely at the double mould" "examine double mould" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.3.action" "Search the double mould" "search double mould" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.3.south" "Head south toward Taper Alley" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.3.east" "Head east toward Fingertip Rail" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-FINGERTIP-RAIL>
        <CHOICE "wt.1.4.inspect" "Look closely at the leather guard" "examine leather guard" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.4.action" "Rub the leather guard" "rub leather guard" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.4.west" "Head west toward Wax Impressions" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.4.south" "Head south toward Duck Framing Board" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-DUCK-FRAMING-BOARD>
        <CHOICE "wt.1.5.inspect" "Look closely at the bent caliper" "examine bent caliper" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.5.action" "Turn the bent caliper" "turn bent caliper" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.5.north" "Head north toward Fingertip Rail" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.5.west" "Head west toward Lamp Platform" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.5.east" "Head east toward Axle Slot" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-AXLE-SLOT>
        <CHOICE "wt.1.6.inspect" "Look closely at the peg gauge" "examine peg gauge" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.6.action" "Push the peg gauge" "push peg gauge" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.6.west" "Head west toward Duck Framing Board" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.6.south" "Head south toward Apron Turn" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-APRON-TURN>
        <CHOICE "wt.1.7.inspect" "Look closely at the paper pattern" "examine paper pattern" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.7.action" "Read the paper pattern" "read paper pattern" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.7.north" "Head north toward Axle Slot" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.7.west" "Head west toward Paint Drying Bay" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-PAINT-DRYING-BAY>
        <CHOICE "wt.1.8.inspect" "Look closely at the blue counterweight" "examine blue counterweight" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.8.action" "Raise the blue counterweight" "raise blue counterweight" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.8.east" "Head east toward Apron Turn" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.8.north" "Head north toward Lamp Platform" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.8.south" "Head south toward Duck Test Track" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-DUCK-TEST-TRACK>
        <CHOICE "wt.1.9.inspect" "Look closely at the adjustable ramp" "examine adjustable ramp" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.9.action" "Turn the adjustable ramp" "turn adjustable ramp" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.9.north" "Head north toward Paint Drying Bay" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.9.west" "Head west toward Pattern Cupboard" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-PATTERN-CUPBOARD>
        <CHOICE "wt.1.10.inspect" "Look closely at the dividers comb" "examine dividers comb" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.10.action" "Pull the dividers comb" "pull dividers comb" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.10.east" "Head east toward Duck Test Track" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.10.north" "Head north toward Duck Release Bay" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-DUCK-RELEASE-BAY>
        <CHOICE "wt.1.11.inspect" "Look closely at the spring catch" "examine spring catch" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.11.action" "Pull the spring catch" "pull spring catch" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.11.south" "Head south toward Pattern Cupboard" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.11.east" "Head east toward Lamp Platform" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.11.north" "Head north toward Sanding Pocket" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SANDING-POCKET>
        <CHOICE "wt.1.12.inspect" "Look closely at the felt brush" "examine felt brush" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.12.action" "Rub the felt brush" "rub felt brush" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.12.south" "Head south toward Duck Release Bay" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.12.east" "Head east toward Taper Alley" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-LADDER-OF-AMBER>
        <CHOICE "wt.2.1.inspect" "Look closely at the laced rung" "examine laced rung" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.1.action" "Pull the laced rung" "pull laced rung" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.1.north" "Head north toward Painted Lantern Step" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.1.east" "Head east toward Blue Wick Box" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.1.nw" "Head northwest toward Lantern Blessing" "nw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.1.down" "Head down toward Clock Square" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-PAINTED-LANTERN-STEP>
        <CHOICE "wt.2.2.inspect" "Look closely at the yellow lens" "examine yellow lens" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.2.action" "Turn the yellow lens" "turn yellow lens" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.2.south" "Head south toward Ladder of Amber" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.2.up" "Head up toward Sparrow Ledge" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SPARROW-LEDGE>
        <CHOICE "wt.2.3.inspect" "Look closely at the seed tray" "examine seed tray" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.3.action" "Push the seed tray" "push seed tray" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.3.down" "Head down toward Painted Lantern Step" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.3.east" "Head east toward Keeper's Rest" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-KEEPER-S-REST>
        <CHOICE "wt.2.4.inspect" "Look closely at the keeper log" "examine keeper log" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.4.action" "Read the keeper log" "read keeper log" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.4.west" "Head west toward Sparrow Ledge" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.4.down" "Head down toward Stained Pane Gallery" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-STAINED-PANE-GALLERY>
        <CHOICE "wt.2.5.inspect" "Look closely at the milky pane" "examine milky pane" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.5.action" "Rub the milky pane" "rub milky pane" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.5.up" "Head up toward Keeper's Rest" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.5.east" "Head east toward Signal Mirror" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SIGNAL-MIRROR>
        <CHOICE "wt.2.6.inspect" "Look closely at the tilted mirror" "examine tilted mirror" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.6.action" "Turn the tilted mirror" "turn tilted mirror" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.6.west" "Head west toward Stained Pane Gallery" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.6.south" "Head south toward Blue Wick Box" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-BLUE-WICK-BOX>
        <CHOICE "wt.2.7.inspect" "Look closely at the wick drum" "examine wick drum" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.7.action" "Turn the wick drum" "turn wick drum" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.7.north" "Head north toward Signal Mirror" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.7.south" "Head south toward Cross-Draft Stop" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.7.west" "Head west toward Ladder of Amber" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-CROSS-DRAFT-STOP>
        <CHOICE "wt.2.8.inspect" "Look closely at the sprung shutter" "examine sprung shutter" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.8.action" "Close the sprung shutter" "close sprung shutter" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.8.north" "Head north toward Blue Wick Box" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.8.west" "Head west toward Low Lamp Platform" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-LOW-LAMP-PLATFORM>
        <CHOICE "wt.2.9.inspect" "Look closely at the stranded chain" "examine stranded chain" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.9.action" "Pull the stranded chain" "pull stranded chain" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.9.east" "Head east toward Cross-Draft Stop" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.9.north" "Head north toward Swallow Glass" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SWALLOW-GLASS>
        <CHOICE "wt.2.10.inspect" "Look closely at the cedar plug" "examine cedar plug" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.10.action" "Rub the cedar plug" "rub cedar plug" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.10.south" "Head south toward Low Lamp Platform" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.10.west" "Head west toward Lantern Blessing" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-LANTERN-BLESSING>
        <CHOICE "wt.2.11.inspect" "Look closely at the double catch" "examine double catch" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.11.action" "Pull the double catch" "pull double catch" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.11.east" "Head east toward Swallow Glass" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.11.south" "Head south toward Gable Cup" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.11.se" "Head southeast toward Ladder of Amber" "se" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-GABLE-CUP>
        <CHOICE "wt.2.12.inspect" "Look closely at the china cup" "examine china cup" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.12.action" "Listen to the china cup" "listen to china cup" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.12.north" "Head north toward Lantern Blessing" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-WARM-POST-STEP>
        <CHOICE "wt.3.1.inspect" "Look closely at the hinged slot" "examine hinged slot" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.1.action" "Open the hinged slot" "open hinged slot" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.1.west" "Head west toward Snow Stairs" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.1.north" "Head north toward Empty Nameboard" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.1.east" "Head east toward Forwarding Clock" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.1.up" "Head up toward Mailbox Corner" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SNOW-STAIRS>
        <CHOICE "wt.3.2.inspect" "Look closely at the chalk route" "examine chalk route" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.2.action" "Read the chalk route" "read chalk route" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.2.east" "Head east toward Warm Post Step" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.2.west" "Head west toward Twine Counter" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-TWINE-COUNTER>
        <CHOICE "wt.3.3.inspect" "Look closely at the red spool" "examine red spool" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.3.action" "Turn the red spool" "turn red spool" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.3.east" "Head east toward Snow Stairs" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.3.north" "Head north toward Dead Letter Shelf" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-DEAD-LETTER-SHELF>
        <CHOICE "wt.3.4.inspect" "Look closely at the blue ledger" "examine blue ledger" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.4.action" "Read the blue ledger" "read blue ledger" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.4.south" "Head south toward Twine Counter" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.4.north" "Head north toward Sorting Bench" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SORTING-BENCH>
        <CHOICE "wt.3.5.inspect" "Look closely at the thin flap" "examine thin flap" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.5.action" "Lift the thin flap" "lift thin flap" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.5.south" "Head south toward Dead Letter Shelf" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.5.east" "Head east toward Empty Nameboard" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-EMPTY-NAMEBOARD>
        <CHOICE "wt.3.6.inspect" "Look closely at the blank slider" "examine blank slider" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.6.action" "Push the blank slider" "push blank slider" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.6.west" "Head west toward Sorting Bench" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.6.east" "Head east toward Reply Stair" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.6.north" "Head north toward Paper Mill Sill" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.6.south" "Head south toward Warm Post Step" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-REPLY-STAIR>
        <CHOICE "wt.3.7.inspect" "Look closely at the stamp pad" "examine stamp pad" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.7.action" "Touch the stamp pad" "touch stamp pad" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.7.west" "Head west toward Empty Nameboard" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.7.south" "Head south toward Parcel Bend" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-PARCEL-BEND>
        <CHOICE "wt.3.8.inspect" "Look closely at the brass guide" "examine brass guide" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.8.action" "Turn the brass guide" "turn brass guide" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.8.north" "Head north toward Reply Stair" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.8.south" "Head south toward Forwarding Clock" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-FORWARDING-CLOCK>
        <CHOICE "wt.3.9.inspect" "Look closely at the red lever" "examine red lever" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.9.action" "Pull the red lever" "pull red lever" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.9.north" "Head north toward Parcel Bend" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.9.east" "Head east toward Glue Kitchen" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.9.west" "Head west toward Warm Post Step" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-GLUE-KITCHEN>
        <CHOICE "wt.3.10.inspect" "Look closely at the cool gluepot" "examine cool gluepot" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.10.action" "Smell the cool gluepot" "smell cool gluepot" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.10.west" "Head west toward Forwarding Clock" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.10.north" "Head north toward Night Dispatch" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-NIGHT-DISPATCH>
        <CHOICE "wt.3.11.inspect" "Look closely at the wooden mouth" "examine wooden mouth" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.11.action" "Push the wooden mouth" "push wooden mouth" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.11.south" "Head south toward Glue Kitchen" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.11.nw" "Head northwest toward Paper Mill Sill" "nw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-PAPER-MILL-SILL>
        <CHOICE "wt.3.12.inspect" "Look closely at the roller frame" "examine roller frame" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.12.action" "Turn the roller frame" "turn roller frame" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.12.se" "Head southeast toward Night Dispatch" "se" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.12.south" "Head south toward Empty Nameboard" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SWARF-STOOP>
        <CHOICE "wt.4.1.inspect" "Look closely at the rung cradle" "examine rung cradle" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.1.action" "Push the rung cradle" "push rung cradle" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.1.east" "Head east toward Odd Parts Hook" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.1.nw" "Head northwest toward Wool Crate" "nw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.1.south" "Head south toward First Step Bend" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.1.sw" "Head southwest toward Brush Rinse" "sw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.1.up" "Head up toward Scrap Yard" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-ODD-PARTS-HOOK>
        <CHOICE "wt.4.2.inspect" "Look closely at the whisker brush" "examine whisker brush" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.2.action" "Rub the whisker brush" "rub whisker brush" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.2.west" "Head west toward Swarf Stoop" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.2.north" "Head north toward Broken Trot Ledger" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-BROKEN-TROT-LEDGER>
        <CHOICE "wt.4.3.inspect" "Look closely at the checked ledger" "examine checked ledger" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.3.action" "Read the checked ledger" "read checked ledger" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.3.south" "Head south toward Odd Parts Hook" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.3.east" "Head east toward Crooked Hoop Alley" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-CROOKED-HOOP-ALLEY>
        <CHOICE "wt.4.4.inspect" "Look closely at the wobble frame" "examine wobble frame" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.4.action" "Push the wobble frame" "push wobble frame" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.4.west" "Head west toward Broken Trot Ledger" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.4.up" "Head up toward Bent Axle Tent" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-BENT-AXLE-TENT>
        <CHOICE "wt.4.5.inspect" "Look closely at the cast socket" "examine cast socket" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.5.action" "Turn the cast socket" "turn cast socket" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.5.down" "Head down toward Crooked Hoop Alley" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.5.west" "Head west toward Pivoting Rack" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-PIVOTING-RACK>
        <CHOICE "wt.4.6.inspect" "Look closely at the pivot pin" "examine pivot pin" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.6.action" "Pull the pivot pin" "pull pivot pin" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.6.east" "Head east toward Bent Axle Tent" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.6.west" "Head west toward Lamp Oil Drain" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-LAMP-OIL-DRAIN>
        <CHOICE "wt.4.7.inspect" "Look closely at the felt filter" "examine felt filter" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.7.action" "Raise the felt filter" "raise felt filter" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.7.east" "Head east toward Pivoting Rack" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.7.down" "Head down toward Wool Crate" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-WOOL-CRATE>
        <CHOICE "wt.4.8.inspect" "Look closely at the wool pad" "examine wool pad" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.8.action" "Touch the wool pad" "touch wool pad" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.8.up" "Head up toward Lamp Oil Drain" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.8.south" "Head south toward Mule Trial Pen" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.8.se" "Head southeast toward Swarf Stoop" "se" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-MULE-TRIAL-PEN>
        <CHOICE "wt.4.9.inspect" "Look closely at the short jack" "examine short jack" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.9.action" "Turn the short jack" "turn short jack" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.9.north" "Head north toward Wool Crate" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.9.west" "Head west toward First Step Bend" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-FIRST-STEP-BEND>
        <CHOICE "wt.4.10.inspect" "Look closely at the counter mat" "examine counter mat" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.10.action" "Pull the counter mat" "pull counter mat" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.10.east" "Head east toward Mule Trial Pen" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.10.up" "Head up toward Knee-High Gate" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.10.north" "Head north toward Swarf Stoop" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-KNEE-HIGH-GATE>
        <CHOICE "wt.4.11.inspect" "Look closely at the side bolt" "examine side bolt" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.11.action" "Pull the side bolt" "pull side bolt" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.11.down" "Head down toward First Step Bend" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.11.west" "Head west toward Brush Rinse" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-BRUSH-RINSE>
        <CHOICE "wt.4.12.inspect" "Look closely at the paste jar" "examine paste jar" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.12.action" "Smell the paste jar" "smell paste jar" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.12.east" "Head east toward Knee-High Gate" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.12.ne" "Head northeast toward Swarf Stoop" "ne" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-RAFTER-NOOK>
        <CHOICE "wt.5.1.inspect" "Look closely at the woven hasp" "examine woven hasp" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.1.action" "Lift the woven hasp" "lift woven hasp" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.1.south" "Head south toward Costume Sill" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.1.north" "Head north toward Roll of Applause" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.1.east" "Head east toward Corner Prompt" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.1.west" "Head west toward Seat Cushion" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.1.down" "Head down toward Storage Loft" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-COSTUME-SILL>
        <CHOICE "wt.5.2.inspect" "Look closely at the wooden slipper" "examine wooden slipper" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.2.action" "Touch the wooden slipper" "touch wooden slipper" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.2.north" "Head north toward Rafter Nook" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.2.east" "Head east toward Names on the Beam" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-NAMES-ON-THE-BEAM>
        <CHOICE "wt.5.3.inspect" "Look closely at the notched cast list" "examine notched cast list" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.3.action" "Read the notched cast list" "read notched cast list" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.3.west" "Head west toward Costume Sill" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.3.up" "Head up toward Sounding Sill" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SOUNDING-SILL>
        <CHOICE "wt.5.4.inspect" "Look closely at the paper cone" "examine paper cone" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.4.action" "Listen to the paper cone" "listen to paper cone" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.4.down" "Head down toward Names on the Beam" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.4.west" "Head west toward Dancer's Hook" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-DANCER-S-HOOK>
        <CHOICE "wt.5.5.inspect" "Look closely at the iron costume hook" "examine iron costume hook" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.5.action" "Rub the iron costume hook" "rub iron costume hook" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.5.east" "Head east toward Sounding Sill" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.5.north" "Head north toward Wing Pulley" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-WING-PULLEY>
        <CHOICE "wt.5.6.inspect" "Look closely at the hidden pulley" "examine hidden pulley" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.6.action" "Turn the hidden pulley" "turn hidden pulley" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.6.south" "Head south toward Dancer's Hook" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.6.east" "Head east toward Foxtail Mat" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-FOXTAIL-MAT>
        <CHOICE "wt.5.7.inspect" "Look closely at the embroidered tail" "examine embroidered tail" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.7.action" "Rub the embroidered tail" "rub embroidered tail" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.7.west" "Head west toward Wing Pulley" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.7.down" "Head down toward Corner Prompt" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-CORNER-PROMPT>
        <CHOICE "wt.5.8.inspect" "Look closely at the backed cue" "examine backed cue" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.8.action" "Read the backed cue" "read backed cue" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.8.up" "Head up toward Foxtail Mat" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.8.north" "Head north toward Half-Light Stage" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.8.west" "Head west toward Rafter Nook" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-HALF-LIGHT-STAGE>
        <CHOICE "wt.5.9.inspect" "Look closely at the dimmer tongue" "examine dimmer tongue" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.9.action" "Push the dimmer tongue" "push dimmer tongue" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.9.south" "Head south toward Corner Prompt" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.9.west" "Head west toward Roll of Applause" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-ROLL-OF-APPLAUSE>
        <CHOICE "wt.5.10.inspect" "Look closely at the soft stopper" "examine soft stopper" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.10.action" "Touch the soft stopper" "touch soft stopper" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.10.east" "Head east toward Half-Light Stage" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.10.west" "Head west toward Curtain Return" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.10.south" "Head south toward Rafter Nook" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-CURTAIN-RETURN>
        <CHOICE "wt.5.11.inspect" "Look closely at the padded cleat" "examine padded cleat" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.11.action" "Pull the padded cleat" "pull padded cleat" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.11.east" "Head east toward Roll of Applause" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.11.south" "Head south toward Seat Cushion" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SEAT-CUSHION>
        <CHOICE "wt.5.12.inspect" "Look closely at the velvet scrap" "examine velvet scrap" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.12.action" "Touch the velvet scrap" "touch velvet scrap" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.12.north" "Head north toward Curtain Return" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.12.east" "Head east toward Rafter Nook" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WORKBENCH-TOP>
        <COND (<NOT ,REPAIR-BOOK-OPEN> <CHOICE "wt.anchor.wt-lamp-platform" "Explore Lamp Platform" "up" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,CLOCK-SQUARE>
        <CHOICE "wt.anchor.wt-ladder-of-amber" "Explore Ladder of Amber" "up" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MAILBOX-CORNER>
        <CHOICE "wt.anchor.wt-warm-post-step" "Explore Warm Post Step" "down" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,SCRAP-YARD>
        <CHOICE "wt.anchor.wt-swarf-stoop" "Explore Swarf Stoop" "down" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,STORAGE-LOFT>
        <CHOICE "wt.anchor.wt-rafter-nook" "Explore Rafter Nook" "up" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)>>

<ROUTINE WT-TIN-DUCK-F ()
 <COND (<VERB? EXAMINE>
        <COND (,WT-SPRING-CATCH-DONE <TELL "The tin model rests level on two wheels. Its right wheel has more axle to sit on; the new left one has exactly enough." CR>)
              (T <TELL "The test model is all tin, not the tilted wooden duck back at the bench. A single scratch on its left side points to the mould for the missing wheel." CR>)>
        <RTRUE>)
       (<VERB? PUSH>
        <COND (,WT-SPRING-CATCH-DONE <TELL "Pip gives the tin duck a fingertip's push. It follows the track and comes back by itself, still upright." CR>)
              (T <TELL "The closed catch gives it a safe place to wait. Use the wheel mould before trying the track." CR>)>
        <RTRUE>)
       (<VERB? KNOCK> <TELL "A small hollow clonk. A wooden duck would answer more softly." CR> <RTRUE>)>>

<ROUTINE WT-TIN-MULE-F ()
 <COND (<VERB? EXAMINE>
        <COND (,WT-SIDE-BOLT-DONE <TELL "Its fourth hoof still points outward, but that strange angle is exactly where it can take a little weight." CR>)
              (T <TELL "The tin mule stays quiet while the jack carries it. Its scratched side bears the same boxed mark as the name in the broken-trot ledger." CR>)>
        <RTRUE>)
       (<VERB? RUB> <TELL "Pip rubs between its ears, where there is nothing to sand or straighten. The mule's head tilts into the scratch." CR> <RTRUE>)
       (<VERB? LISTEN> <TELL "There are three heavy taps and a thin fourth. The thin sound belongs to a different metal, not a different animal." CR> <RTRUE>)>>
