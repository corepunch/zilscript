local module = "books.wondertown.wondertown"
local regions={
{anchor={"climb workbench","up"}, stages={3,6,9,11}, flags={"WT_DOUBLE_MOULD_DONE","WT_PEG_GAUGE_DONE","WT_ADJUSTABLE_RAMP_DONE","WT_SPRING_CATCH_DONE"}, rooms={
{"WT_LAMP_PLATFORM","Lamp Platform","scarred clamp","turn scarred clamp","Tolliver sawed one face of the clamp low enough for an apprentice to reach. It has not been shut that way for years.","Pip nudges it through half a turn. The wire stops rubbing against its scar.","wt.1.1",{{"north","WT_TAPER_ALLEY"},{"east","WT_DUCK_FRAMING_BOARD"},{"south","WT_PAINT_DRYING_BAY"},{"west","WT_DUCK_RELEASE_BAY"},{"down","WORKBENCH_TOP"}}},
     {},
{"WT_TAPER_ALLEY","Taper Alley","paint stirrer","pull paint stirrer","One end is colored exactly like the old shop's windows. The other is no color at all, to save the wood where hands go.","Pip draws it to the edge and pushes the shavings back with the unpainted end.","wt.1.2",{{"south","WT_LAMP_PLATFORM"},{"north","WT_WAX_IMPRESSIONS"},{"west","WT_SANDING_POCKET"}}},
     {"north"},
{"WT_WAX_IMPRESSIONS","Wax Impressions","double mould","search double mould","The tin test duck copies the wooden duck on the workbench, but its left wheel needs the shallower bore. Pip can tell by the side marked with a single scratch.","Pip brushes the space clean. The shallower print has DUCK LEFT scratched into its bottom.","wt.1.3",{{"south","WT_TAPER_ALLEY"},{"east","WT_FINGERTIP_RAIL"}}},
     {"north","north"},
{"WT_FINGERTIP_RAIL","Fingertip Rail","leather guard","rub leather guard","The guard has the same three stitches as Pip's apron. Tolliver made it finger-small on purpose.","Pip smooths the leather down. It covers the splinter with a curl that looks like a smile.","wt.1.4",{{"west","WT_WAX_IMPRESSIONS"},{"south","WT_DUCK_FRAMING_BOARD"}}},
     {"east","north"},
{"WT_DUCK_FRAMING_BOARD","Duck Framing Board","bent caliper","turn bent caliper","Calipers measure the wheel seat. The left depression is shallower than the right.","Pip leaves the caliper one notch short on the left. The duck won't drag one side now.","wt.1.5",{{"north","WT_FINGERTIP_RAIL"},{"west","WT_LAMP_PLATFORM"},{"east","WT_AXLE_SLOT"}}},
     {"east"},
{"WT_AXLE_SLOT","Axle Slot","peg gauge","push peg gauge","The gauge stops at the new measurement. Getting the left wheel wrong again would pinch its rim against the frame.","Pip pushes the gauge to the shallow mark, leaving a small strip of forest green above it.","wt.1.6",{{"west","WT_DUCK_FRAMING_BOARD"},{"south","WT_APRON_TURN"}}},
     {"east","east"},
{"WT_APRON_TURN","Apron Turn","paper pattern","read paper pattern","Tolliver made his apron from the same shape, only wide enough for the middle finger of his hand.","The short side has a little note in pencil: LEAVE ROOM FOR ANOTHER PAIR OF HANDS.","wt.1.7",{{"north","WT_AXLE_SLOT"},{"west","WT_PAINT_DRYING_BAY"}}},
     {"south","east"},
{"WT_PAINT_DRYING_BAY","Paint Drying Bay","blue counterweight","raise blue counterweight","The counterweight is heavier than it looks. Lift it only far enough to make the smallest gap in the drying lines.","The first thread rises without shaking a drop of paint loose.","wt.1.8",{{"east","WT_APRON_TURN"},{"north","WT_LAMP_PLATFORM"},{"south","WT_DUCK_TEST_TRACK"}}},
     {"south"},
{"WT_DUCK_TEST_TRACK","Duck Test Track","adjustable ramp","turn adjustable ramp","The track needs the wheel depth from the axle slot. On an empty measure the duck drifts toward the edge.","The duck goes straight down the first one-inch slope. The height of the ramp will not send it off the shelf.","wt.1.9",{{"north","WT_PAINT_DRYING_BAY"},{"west","WT_PATTERN_CUPBOARD"}}},
     {"south","south"},
{"WT_PATTERN_CUPBOARD","Pattern Cupboard","dividers comb","pull dividers comb","The teeth are farther apart than they need to be. Someone left room for patterns that have not been drawn yet.","Pip pulls the comb straight and returns it so the next drawer closes gently.","wt.1.10",{{"east","WT_DUCK_TEST_TRACK"},{"north","WT_DUCK_RELEASE_BAY"}}},
     {"west","south"},
{"WT_DUCK_RELEASE_BAY","Duck Release Bay","spring catch","pull spring catch","The pale tooth keeps the duck safe on the shelf between tests. A finished ramp and its wheel reading are the two checks.","Pip draws the catch and the tin duck rolls six inches without tipping. Six inches is apparently quite a long way for a first outing.","wt.1.11",{{"south","WT_PATTERN_CUPBOARD"},{"east","WT_LAMP_PLATFORM"},{"north","WT_SANDING_POCKET"}}},
     {"west"},
{"WT_SANDING_POCKET","Sanding Pocket","felt brush","rub felt brush","In the middle the bristles go in two directions. Pip used to brush against the grain when nobody was watching.","Pip smooths it with the grain. The brush fits better that way.","wt.1.12",{{"south","WT_DUCK_RELEASE_BAY"},{"east","WT_TAPER_ALLEY"}}},
     {"north","west"},
}},
{anchor={"north","east","up"}, stages={4,6,9,11}, flags={"WT_KEEPER_LOG_DONE","WT_TILTED_MIRROR_DONE","WT_STRANDED_CHAIN_DONE","WT_DOUBLE_CATCH_DONE"}, rooms={
{"WT_LADDER_OF_AMBER","Ladder of Amber","laced rung","pull laced rung","An old wire stitches the cracked rung to the stiffest beam. It will hold if Pip keeps weight near its middle.","Pip pulls its loose end through the stitch and makes the toe space large enough.","wt.2.1",{{"north","WT_PAINTED_LANTERN_STEP"},{"east","WT_BLUE_WICK_BOX"},{"nw","WT_LANTERN_BLESSING"},{"down","CLOCK_SQUARE"}}},
     {},
{"WT_PAINTED_LANTERN_STEP","Painted Lantern Step","yellow lens","turn yellow lens","The frosted face softens light. Put that face toward the sleepers, not toward the cold mirror.","Pip turns the fogged face toward the square. Two hard dots become one soft circle.","wt.2.2",{{"south","WT_LADDER_OF_AMBER"},{"up","WT_SPARROW_LEDGE"}}},
     {"north"},
{"WT_SPARROW_LEDGE","Sparrow Ledge","seed tray","push seed tray","The tray has a long back; it catches the seeds that would otherwise roll down and jam the lamp mechanism.","Pip pushes the tray up the last nail head and listens to the seeds slide uphill together.","wt.2.3",{{"down","WT_PAINTED_LANTERN_STEP"},{"east","WT_KEEPER_S_REST"}}},
     {"north","up"},
{"WT_KEEPER_S_REST","Keeper's Rest","keeper log","read keeper log","Tonight the lamps wink from lower to higher; the mirror only points straight after they stop. One pen mark is shaped like an arrow back toward the square.","The log opens flat. Tolliver's last shift begins 'NO FLOODLIGHT. I DON'T WANT TO WAKE EVERYONE AT ONCE.'","wt.2.4",{{"west","WT_SPARROW_LEDGE"},{"down","WT_STAINED_PANE_GALLERY"}}},
     {"north","up","east"},
{"WT_STAINED_PANE_GALLERY","Stained Pane Gallery","milky pane","rub milky pane","The pane's lip is dry. Its milky finish should face the bright side so the outside stays dim.","Pip rubs a nail's width of frost from the lip and leaves the good face alone.","wt.2.5",{{"up","WT_KEEPER_S_REST"},{"east","WT_SIGNAL_MIRROR"}}},
     {"east","north","west"},
{"WT_SIGNAL_MIRROR","Signal Mirror","tilted mirror","turn tilted mirror","After you read the keeper log, set the mirror over the first low lamp. The square should not look like dawn until dawn.","The low lamp gets a triangle of light. The tall windows remain dark.","wt.2.6",{{"west","WT_STAINED_PANE_GALLERY"},{"south","WT_BLUE_WICK_BOX"}}},
     {"east","north"},
{"WT_BLUE_WICK_BOX","Blue Wick Box","wick drum","turn wick drum","There is enough candlewick to run all night if none is fed into the wrong machine.","Pip eases a turn loose. The new part curls kindly rather than snapping.","wt.2.7",{{"north","WT_SIGNAL_MIRROR"},{"south","WT_CROSS_DRAFT_STOP"},{"west","WT_LADDER_OF_AMBER"}}},
     {"east"},
{"WT_CROSS_DRAFT_STOP","Cross-Draft Stop","sprung shutter","close sprung shutter","Closing it by hand would pinch the old paper lip. Lifting the catch first would not.","A spring shakes twice. You hold the old paper clear with a finger until the draft stops.","wt.2.8",{{"north","WT_BLUE_WICK_BOX"},{"west","WT_LOW_LAMP_PLATFORM"}}},
     {"east","south"},
{"WT_LOW_LAMP_PLATFORM","Low Lamp Platform","stranded chain","pull stranded chain","Lower this lamp only once the mirror lights the foot of the square. It keeps the first step visible without flooding the upstairs rooms.","Pip lowers it a careful inch. A thin circle of light closes around the marker in the cobbles.","wt.2.9",{{"east","WT_CROSS_DRAFT_STOP"},{"north","WT_SWALLOW_GLASS"}}},
     {"east","south","west"},
{"WT_SWALLOW_GLASS","Swallow Glass","cedar plug","rub cedar plug","The plug's ridges match the shape of a bent swallow's wing. The flock tried to get through here when the cold came on.","Pip sweeps out a little worm dust and leaves the plug in its place.","wt.2.10",{{"south","WT_LOW_LAMP_PLATFORM"},{"west","WT_LANTERN_BLESSING"}}},
     {"nw","east"},
{"WT_LANTERN_BLESSING","Lantern Blessing","double catch","pull double catch","Once the low lamp lights its marker, this catch passes the glow from lamp to lamp without blasting the high windows.","The catch clicks twice. One lamp after another blinks on as if it were opening a reluctant eye.","wt.2.11",{{"east","WT_SWALLOW_GLASS"},{"south","WT_GABLE_CUP"},{"se","WT_LADDER_OF_AMBER"}}},
     {"nw"},
{"WT_GABLE_CUP","Gable Cup","china cup","listen to china cup","The first drops make separate rings. The last one lands too slowly to start a new ring.","Pip puts one finger on the rim and feels the third tap through the china.","wt.2.12",{{"north","WT_LANTERN_BLESSING"}}},
     {"nw","south"},
}},
{anchor={"north","east","east","down"}, stages={2,4,9,11}, flags={"WT_CHALK_ROUTE_DONE","WT_BLUE_LEDGER_DONE","WT_RED_LEVER_DONE","WT_WOODEN_MOUTH_DONE"}, rooms={
{"WT_WARM_POST_STEP","Warm Post Step","hinged slot","open hinged slot","Scrap wire has repaired the spring without covering the chipped paint that reads RETURN.","The slot creaks open, then settles at a finger's breadth.","wt.3.1",{{"west","WT_SNOW_STAIRS"},{"north","WT_EMPTY_NAMEBOARD"},{"east","WT_FORWARDING_CLOCK"},{"up","MAILBOX_CORNER"}}},
     {},
{"WT_SNOW_STAIRS","Snow Stairs","chalk route","read chalk route","A thick arrow means carry to the square. A thin arrow means carry back to the toy who wrote it, whether or not they live at the same address.","Pip finds a thin arrow under a scuff and traces it with one clean fingertip.","wt.3.2",{{"east","WT_WARM_POST_STEP"},{"west","WT_TWINE_COUNTER"}}},
     {"west"},
{"WT_TWINE_COUNTER","Twine Counter","red spool","turn red spool","The thread goes the whole length of the counter before reaching an envelope. A split rim cannot be expected to choose a direction for it.","Pip takes a single turn off the split and rests the good end under the edge.","wt.3.3",{{"east","WT_SNOW_STAIRS"},{"north","WT_DEAD_LETTER_SHELF"}}},
     {"west","west"},
{"WT_DEAD_LETTER_SHELF","Dead Letter Shelf","blue ledger","read blue ledger","A ledger of forwarding addresses, some crossed out. A toy that moved out did not necessarily ask for no more post.","Pip reads: RED FOX, NO NEW ADDRESS. RETURN TO SENDER? The question mark looks pencilled in much later than the rest.","wt.3.4",{{"south","WT_TWINE_COUNTER"},{"north","WT_SORTING_BENCH"}}},
     {"west","west","north"},
{"WT_SORTING_BENCH","Sorting Bench","thin flap","lift thin flap","Under the flap is a joint repair in a different shade of red, the way someone mended it after the first address came off.","Pip turns it just enough to see the old address in all its faded, careful letters.","wt.3.5",{{"south","WT_DEAD_LETTER_SHELF"},{"east","WT_EMPTY_NAMEBOARD"}}},
     {"north","west"},
{"WT_EMPTY_NAMEBOARD","Empty Nameboard","blank slider","push blank slider","An innkeeper's name has been scraped out, but the shape of one letter is still visible beside the slot.","Pip presses the blank over the worn mark. For a moment the missing letter looks like it was put back.","wt.3.6",{{"west","WT_SORTING_BENCH"},{"east","WT_REPLY_STAIR"},{"north","WT_PAPER_MILL_SILL"},{"south","WT_WARM_POST_STEP"}}},
     {"north"},
{"WT_REPLY_STAIR","Reply Stair","stamp pad","touch stamp pad","Only the far right corner takes ink. The stamps in the middle are too dry to recognize an address.","Pip presses lightly. The heel of one hand comes away with a blue crescent.","wt.3.7",{{"west","WT_EMPTY_NAMEBOARD"},{"south","WT_PARCEL_BEND"}}},
     {"north","east"},
{"WT_PARCEL_BEND","Parcel Bend","brass guide","turn brass guide","It has three slots and one smooth space. Someday there may be a package that doesn't fit any slot.","Pip turns the guide around to see how much larger its blank side is.","wt.3.8",{{"north","WT_REPLY_STAIR"},{"south","WT_FORWARDING_CLOCK"}}},
     {"east","north"},
{"WT_FORWARDING_CLOCK","Forwarding Clock","red lever","pull red lever","Pull it only once the dead letter register identifies the sender: Red Fox is a return that still needs somewhere to go.","Pip pulls on the pause. A brass letter F replaces R on the wheel, and the fox's letter stays in the route.","wt.3.9",{{"north","WT_PARCEL_BEND"},{"east","WT_GLUE_KITCHEN"},{"west","WT_WARM_POST_STEP"}}},
     {"east"},
{"WT_GLUE_KITCHEN","Glue Kitchen","cool gluepot","smell cool gluepot","Cooked flour glue is no good once it reeks of vinegar. This one still smells of wheat.","The fresh smell makes Pip remember lunch, which has been a very long time ago.","wt.3.10",{{"west","WT_FORWARDING_CLOCK"},{"north","WT_NIGHT_DISPATCH"}}},
     {"east","east"},
{"WT_NIGHT_DISPATCH","Night Dispatch","wooden mouth","push wooden mouth","The back of the slot opens toward the fox's route only if the forwarding clock has really changed it.","The letter skates too far to reach and drops into the narrow box. Somewhere far below a wooden clapper says delivered.","wt.3.11",{{"south","WT_GLUE_KITCHEN"},{"nw","WT_PAPER_MILL_SILL"}}},
     {"north","north","se"},
{"WT_PAPER_MILL_SILL","Paper Mill Sill","roller frame","turn roller frame","The frame has a spare notch on one side, so a paper too wide for the old form can still be dried.","Pip tries the wide notch and puts no paper in it. The empty gap looks important.","wt.3.12",{{"se","WT_NIGHT_DISPATCH"},{"south","WT_EMPTY_NAMEBOARD"}}},
     {"north","north"},
}},
{anchor={"north","east","south","down"}, stages={3,5,9,11}, flags={"WT_CHECKED_LEDGER_DONE","WT_CAST_SOCKET_DONE","WT_SHORT_JACK_DONE","WT_SIDE_BOLT_DONE"}, rooms={
{"WT_SWARF_STOOP","Swarf Stoop","rung cradle","push rung cradle","A dull step tucked behind the cradle keeps hooves off the metal curls. The lower run is marked for loose joints.","Pip presses the cradle flat against the wall, making the least sharp edge into a foothold.","wt.4.1",{{"east","WT_ODD_PARTS_HOOK"},{"nw","WT_WOOL_CRATE"},{"south","WT_FIRST_STEP_BEND"},{"sw","WT_BRUSH_RINSE"},{"up","SCRAP_YARD"}}},
     {},
{"WT_ODD_PARTS_HOOK","Odd Parts Hook","whisker brush","rub whisker brush","Someone used this brush to tease wool out of a leg joint instead of scraping the wool away.","Pip frees a little grey curl from the brush and leaves it caught on the nail.","wt.4.2",{{"west","WT_SWARF_STOOP"},{"north","WT_BROKEN_TROT_LEDGER"}}},
     {"east"},
{"WT_BROKEN_TROT_LEDGER","Broken Trot Ledger","checked ledger","read checked ledger","A box around the tin mule's name means keep the other legs. The replacement only needs to carry weight, not match.","Two legs bear front weight; the mount at the back must sit sideways. The handwritten comment is 'LET IT BE CROOKED IF IT WILL WALK.'","wt.4.3",{{"south","WT_ODD_PARTS_HOOK"},{"east","WT_CROOKED_HOOP_ALLEY"}}},
     {"east","north"},
{"WT_CROOKED_HOOP_ALLEY","Crooked Hoop Alley","wobble frame","push wobble frame","The third leg's weight moves sideways. See how far the frame gives before the other side has to catch it.","Pip pushes the loose end. It settles only after both bottom shoes are down.","wt.4.4",{{"west","WT_BROKEN_TROT_LEDGER"},{"up","WT_BENT_AXLE_TENT"}}},
     {"east","north","east"},
{"WT_BENT_AXLE_TENT","Bent Axle Tent","cast socket","turn cast socket","Turn the slot sideways for the mule from the ledger. Its new leg will carry weight without crowding the old legs.","The socket turns just until it has a sideways slit bright enough to see through.","wt.4.5",{{"down","WT_CROOKED_HOOP_ALLEY"},{"west","WT_PIVOTING_RACK"}}},
     {"east","north","east","up"},
{"WT_PIVOTING_RACK","Pivoting Rack","pivot pin","pull pivot pin","One broken end is as smooth as bone. The chip looks new, but it has been there for more than a winter.","You settle the pin halfway back. It keeps the hinge from waggling on its far edge.","wt.4.6",{{"east","WT_BENT_AXLE_TENT"},{"west","WT_LAMP_OIL_DRAIN"}}},
     {"nw","up","east"},
{"WT_LAMP_OIL_DRAIN","Lamp Oil Drain","felt filter","raise felt filter","Lifting the filter straight up will lift the metal dust with it. Left loose, it bobs and sends the dust further in.","Pip raises it until the first drops run clear. The rest will take time.","wt.4.7",{{"east","WT_PIVOTING_RACK"},{"down","WT_WOOL_CRATE"}}},
     {"nw","up"},
{"WT_WOOL_CRATE","Wool Crate","wool pad","touch wool pad","The round patch is softer than the rest. It was cut to leave room for a joint, not to hide a stain.","Pip feels a thick seam and runs a thumb around the free hinge space.","wt.4.8",{{"up","WT_LAMP_OIL_DRAIN"},{"south","WT_MULE_TRIAL_PEN"},{"se","WT_SWARF_STOOP"}}},
     {"nw"},
{"WT_MULE_TRIAL_PEN","Mule Trial Pen","short jack","turn short jack","A stubby jack with a flat seat. The hoof would take the weight if the angle were right.","Pip eases the weight onto the replacement. The short hoof touches before the back of the jack touches the boards.","wt.4.9",{{"north","WT_WOOL_CRATE"},{"west","WT_FIRST_STEP_BEND"}}},
     {"nw","south"},
{"WT_FIRST_STEP_BEND","First Step Bend","counter mat","pull counter mat","The lip is worn by rolling, not running. Small wheels used this place before the new shoes were tried here.","Pip pulls the mat to cover the narrowest corner. It stays in place under the flat little jackknife.","wt.4.10",{{"east","WT_MULE_TRIAL_PEN"},{"up","WT_KNEE_HIGH_GATE"},{"north","WT_SWARF_STOOP"}}},
     {"south"},
{"WT_KNEE_HIGH_GATE","Knee-High Gate","side bolt","pull side bolt","When the first step bears weight, open the lower side. A good mended mule can refuse the high gate.","Pip pulls it open. The mended mule walks through with one deliberately wide step.","wt.4.11",{{"down","WT_FIRST_STEP_BEND"},{"west","WT_BRUSH_RINSE"}}},
     {"south","up"},
{"WT_BRUSH_RINSE","Brush Rinse","paste jar","smell paste jar","Damp paste is sour at the rim and milder just beneath it. Today the work can wait until the paste sets.","Pip sniffs and sets the jar back, leaving its water quiet enough to settle.","wt.4.12",{{"east","WT_KNEE_HIGH_GATE"},{"ne","WT_SWARF_STOOP"}}},
     {"sw"},
}},
{anchor={"look under workbench","take oil can","oil ladder","up","up"}, stages={3,6,9,11}, flags={"WT_NOTCHED_CAST_LIST_DONE","WT_HIDDEN_PULLEY_DONE","WT_DIMMER_TONGUE_DONE","WT_PADDED_CLEAT_DONE"}, rooms={
{"WT_RAFTER_NOOK","Rafter Nook","woven hasp","lift woven hasp","The tongue is wool instead of iron. Whoever wanted the box shut expected a little give in the lid.","Pip raises the tongue. The lid opens a breath and smells of cinnamon.","wt.5.1",{{"south","WT_COSTUME_SILL"},{"north","WT_ROLL_OF_APPLAUSE"},{"east","WT_CORNER_PROMPT"},{"west","WT_SEAT_CUSHION"},{"down","STORAGE_LOFT"}}},
     {},
{"WT_COSTUME_SILL","Costume Sill","wooden slipper","touch wooden slipper","Marks on the instep show this shoe was resoled from the inside. Somebody danced right through the first sole.","The wood is cold; the silk lining keeps using the shape of the missing foot.","wt.5.2",{{"north","WT_RAFTER_NOOK"},{"east","WT_NAMES_ON_THE_BEAM"}}},
     {"south"},
{"WT_NAMES_ON_THE_BEAM","Names on the Beam","notched cast list","read notched cast list","The missing role is The Fox. Last time the curtain rose from the side so no one had to enter in full light.","The fox's line, almost rubbed away: IF YOU LEAVE ME A LITTLE DARK, I CAN START.","wt.5.3",{{"west","WT_COSTUME_SILL"},{"up","WT_SOUNDING_SILL"}}},
     {"south","east"},
{"WT_SOUNDING_SILL","Sounding Sill","paper cone","listen to paper cone","Folded card stops the sound going upstairs. A good whisper should run along the curtains, not through the rafters.","Pip hears a tiny creak where a pin goes in and comes out of old wood.","wt.5.4",{{"down","WT_NAMES_ON_THE_BEAM"},{"west","WT_DANCER_S_HOOK"}}},
     {"south","east","up"},
{"WT_DANCER_S_HOOK","Dancer's Hook","iron costume hook","rub iron costume hook","The fox costume was hanging here long enough to polish a patch on the hook. It didn't have to look new to be worth putting back.","Pip rubs the square smooth enough that one loose strand comes off on his sleeve.","wt.5.5",{{"east","WT_SOUNDING_SILL"},{"north","WT_WING_PULLEY"}}},
     {"south","east","up","west"},
{"WT_WING_PULLEY","Wing Pulley","hidden pulley","turn hidden pulley","A small pulley behind the curtain rod. The rope is still rigged for a quick change of light.","The red cloth runs across but leaves a little darkness backstage.","wt.5.6",{{"south","WT_DANCER_S_HOOK"},{"east","WT_FOXTAIL_MAT"}}},
     {"east","up","west"},
{"WT_FOXTAIL_MAT","Foxtail Mat","embroidered tail","rub embroidered tail","One end of the embroidery has three repair knots. Where the thread broke, the fox left the stage a different way.","Pip sets both feet over the tail as if keeping it warm for its owner.","wt.5.7",{{"west","WT_WING_PULLEY"},{"down","WT_CORNER_PROMPT"}}},
     {"east","up"},
{"WT_CORNER_PROMPT","Corner Prompt","backed cue","read backed cue","The next line should be spoken offstage, useful if the listener isn't ready to be seen.","It says in pencil: KEEP ONE FOOT WHERE THE SHADOW IS.","wt.5.8",{{"up","WT_FOXTAIL_MAT"},{"north","WT_HALF_LIGHT_STAGE"},{"west","WT_RAFTER_NOOK"}}},
     {"east"},
{"WT_HALF_LIGHT_STAGE","Half-Light Stage","dimmer tongue","push dimmer tongue","Set this only after the wings are where the cast list says. The fox needs enough light to see, not enough to be seen.","Pip pushes it into the left notch. The floor glows softly, out of the audience's eyes.","wt.5.9",{{"south","WT_CORNER_PROMPT"},{"west","WT_ROLL_OF_APPLAUSE"}}},
     {"north","east"},
{"WT_ROLL_OF_APPLAUSE","Roll of Applause","soft stopper","touch soft stopper","This stopper makes applause come back muffled. It is not a trick: backstage applause does not have to cross the room to count.","Pip tamps the wool down and the knuckle taps disappear.","wt.5.10",{{"east","WT_HALF_LIGHT_STAGE"},{"west","WT_CURTAIN_RETURN"},{"south","WT_RAFTER_NOOK"}}},
     {"north"},
{"WT_CURTAIN_RETURN","Curtain Return","padded cleat","pull padded cleat","Tie off after the stage can be seen without glare. If the rig is ready, make tomorrow's curtain easy for a smaller hand.","The cord lifts smoothly and carries the old curtain into place. At the edge of the stage there is just room for one wooden fox.","wt.5.11",{{"east","WT_ROLL_OF_APPLAUSE"},{"south","WT_SEAT_CUSHION"}}},
     {"north","west"},
{"WT_SEAT_CUSHION","Seat Cushion","velvet scrap","touch velvet scrap","The velvet is still deep green underneath. The worn side has the shape of years of children leaning forward.","Pip folds the green side back into its own darkness and leaves a place to sit.","wt.5.12",{{"north","WT_CURTAIN_RETURN"},{"east","WT_RAFTER_NOOK"}}},
     {"west"},
}}
}
local Walk = require("tests.story_walk")
local function text(out, expected, detail)
    assert(out:find(expected,1,true), detail .. ": " .. out)
end
local function play(w,commands)
    for _,c in ipairs(commands) do w:command(c) end
end
local function reenter(region)
    local w=Walk.new(module)
    play(w,region.anchor)
    return w
end
local reverse={up="down",down="up",north="south", south="north", west="east", east="west", ne="sw", sw="ne", nw="se", se="nw"}
local rooms, objects, actions, cards, exits=0,0,0,0,0
local function select(w,key,expected)
    local choice=w.env.COMPANION_SELECT(key)
    assert(choice.ok, key)
    assert(choice.command==expected,key..": "..tostring(choice.command))
    return w:command(choice.command)
end
for regionIndex,region in ipairs(regions) do
    local function at(w,i)
        local r=region.rooms[i*2-1]
        local route=region.rooms[i*2]
        play(w,route)
        assert(w.env.HERE==w.env[r[1]],module..": failed to reach "..r[2].." ("..w.output..")")
        return r
    end
    local stage={}
    for i,n in ipairs(region.stages) do stage[n]=i end
    for i=1,#region.rooms/2 do
        local w=reenter(region)
        local r=at(w,i)
        assert(w:command("look"):lower():find(r[3]:lower(),1,true),r[1].." focal fixture missing from prose")
        local query=w.env.COMPANION_QUERY()
        assert(query.ok,tostring(query.error))
        text(select(w,r[7]..".inspect","examine "..r[3]),r[5],r[1].." inspect card")
        cards=cards+1
        local out=select(w,r[7]..".action",r[4])
        local progress=stage[i]
        if progress and progress>1 then
            assert(not w.env[region.flags[progress]],r[1].." bypassed prerequisite")
            assert(not out:find(r[6],1,true),r[1].." printed success too soon")
        else
            text(out,r[6],r[1].." action")
            if progress then assert(w.env[region.flags[progress]],r[1].." did not advance") end
        end
        local from=w.env.HERE
        local moves={}
        for _,c in ipairs(w.env.COMPANION_QUERY().choices) do moves[c.id]=true end
        for _,edge in ipairs(r[8]) do
            local dir,dest=edge[1],edge[2]
            local id=r[7].."."..dir
            if moves[id] then select(w,id,dir); cards=cards+1 else w:command(dir) end
            assert(w.env.HERE==w.env[dest],r[1]..": cannot follow "..dir.." to "..dest)
            w:command(assert(reverse[dir],dir))
            assert(w.env.HERE==from,r[1]..": no return from "..dest)
            exits=exits+1
        end
        rooms=rooms+1; objects=objects+1; cards=cards+1
    end
    local w=reenter(region)
    local root=w.env.HERE
    for index,target in ipairs(region.stages) do
        local r=at(w,target)
        text(w:command(r[4]),r[6],r[1].." successful staged action")
        assert(w.env[region.flags[index]],r[1].." transition")
        text(w:command(r[4]),"already set",r[1].." repeat")
        local route=region.rooms[target*2]
        for j=#route,1,-1 do w:command(assert(reverse[route[j]])) end
        assert(w.env.HERE==root,r[1].." cannot return")
        actions=actions+1
    end
    if regionIndex == 1 then
        assert(w.env.INQ(w.env.WT_TIN_DUCK,w.env.WT_DUCK_TEST_TRACK),"the duck did not roll onto the track")
        at(w,9)
        text(w:command("examine tin test duck"),"rests level on two wheels","mended duck")
        for j=#region.rooms[18],1,-1 do w:command(reverse[region.rooms[18][j]]) end
    elseif regionIndex == 4 then
        assert(w.env.INQ(w.env.WT_TIN_MULE,w.env.WT_KNEE_HIGH_GATE),"the mule did not leave the trial pen")
        at(w,11)
        text(w:command("examine tin mule"),"fourth hoof still points outward","mended mule")
        for j=#region.rooms[22],1,-1 do w:command(reverse[region.rooms[22][j]]) end
    end
    local fresh=reenter(region)
    local finalFlag=region.flags[#region.stages]
    assert(not fresh.env[finalFlag],"a fresh engine retained another game's progress")
    if regionIndex == 1 then
        local path=os.tmpname()
        assert(w.env.SAVE(path),"could not save the completed district")
        local ok=fresh.env.RESTORE(path)
        os.remove(path)
        assert(ok and fresh.env[finalFlag] and fresh.env.HERE==root,"the district did not survive reload")
        local r=at(fresh,region.stages[#region.stages])
        text(fresh:command(r[4]),"already set",r[1].." replay after restore")
    end
end
assert(rooms==objects and rooms>=58)
print(module..": "..rooms.." new rooms reached; "..objects.." fixtures inspected and interacted with; "..actions.." staged actions; "..exits.." round-trip exits; "..cards.." authored cards executed")
