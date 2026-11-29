local module = "books.bell-grew-leaves.bell-grew-leaves"
local regions={
{anchor={"down"}, stages={3,7,5,11}, flags={"BL_WHITE_BOUNDARY_TABLET_DONE","BL_SQUARE_MASK_DONE","BL_TIN_LANTERN_HOOD_DONE","BL_THREE_WINDOW_COVER_DONE"}, rooms={
{"BL_LOWER_GATE","Lower Gate","rope handle","pull rope handle","A child can open the gate without reaching the iron bolt. On the hill side, a knot makes the handle impossible to pull through.","You tighten the tiny knot. The hollow sounds a little closer when the gate opens.","bl.1.1",{{"north","BL_ASH_BAKEHOUSE"},{"east","BL_SHADED_JEWELER"},{"south","BL_ELBOW_WALL"},{"west","BL_HAND_LAMP_BRIDGE"},{"up","COURT"}}},
     {},
{"BL_ASH_BAKEHOUSE","Ash Bakehouse","iron peel","lift iron peel","Without the brick, the opening is big enough to let in enough fog to put the flame out.","The end lifts; one dull orange stripe comes back into the brick.","bl.1.2",{{"south","BL_LOWER_GATE"},{"north","BL_NOTCHES_IN_THE_STAIR"}}},
     {"north"},
{"BL_NOTCHES_IN_THE_STAIR","Notches in the Stair","white boundary tablet","read white boundary tablet","Light no higher than this tablet in fog. Anyone looking up sees only the fog; anyone looking down can count the flames.","The lamp signs mark three locations along the safe side of the bridge. One, two, and three, not a fourth.","bl.1.3",{{"south","BL_ASH_BAKEHOUSE"},{"east","BL_FIRST_LAMP_STEP"}}},
     {"north","north"},
{"BL_FIRST_LAMP_STEP","First Lamp Step","low lamp cup","turn low lamp cup","The old soot shows that the lamp was set with its light facing the path. You can turn it without touching the flame.","You turn its little clear side toward the wall. The soot inside looks like a paper mountain.","bl.1.4",{{"west","BL_NOTCHES_IN_THE_STAIR"},{"south","BL_SHADED_JEWELER"}}},
     {"east","north"},
{"BL_SHADED_JEWELER","Shaded Jeweler","tin lantern hood","turn tin lantern hood","The watchman once shortened this slit to take the light off the bridge railing. A small second wing screws in underneath.","The narrow slit faces downhill without showing a glare above the retaining wall.","bl.1.5",{{"north","BL_FIRST_LAMP_STEP"},{"west","BL_LOWER_GATE"},{"east","BL_CHALK_CRAWL"}}},
     {"east"},
{"BL_CHALK_CRAWL","Chalk Crawl","wax span line","touch wax span line","The wax resists the damp on one side but not the other. Two knots send counting fingers toward the bridge.","You take the weight off the middle until the line can fall back into its groove.","bl.1.6",{{"west","BL_SHADED_JEWELER"},{"south","BL_BRIDGE_ALCOVE"}}},
     {"east","east"},
{"BL_BRIDGE_ALCOVE","Bridge Alcove","square mask","lift square mask","The shorter slit shows a footstep without showing a face. The instruction on the riser calls this the second light.","Behind the mask is a slit, narrow side down. You carry its shape in your mind back to the hood.","bl.1.7",{{"north","BL_CHALK_CRAWL"},{"west","BL_ELBOW_WALL"}}},
     {"south","east"},
{"BL_ELBOW_WALL","Elbow Wall","brass collar","rub brass collar","It fits under a lamp tube, where metal that is too thick sends heat into the stone.","Your finger takes a crescent of grime off the collar. The rest is the same soft golden color.","bl.1.8",{{"east","BL_BRIDGE_ALCOVE"},{"north","BL_LOWER_GATE"},{"south","BL_REST_SEAT"}}},
     {"south"},
{"BL_REST_SEAT","Rest Seat","felt footpad","touch felt footpad","A short seam stops the rain wicked in from the path from crossing the mat. A wet person can stay put here.","Your forefinger disappears into soft felt. Someone remembered the person who would wait.","bl.1.9",{{"north","BL_ELBOW_WALL"},{"west","BL_WATCHMAN_S_NOOK"}}},
     {"south","south"},
{"BL_WATCHMAN_S_NOOK","Watchman's Nook","dark rattle","listen to dark rattle","The smallest pebble is too light to make a sound until you hold the whole thing close to your ear.","Three taps, the last half the size of the first. The rattle was made to sound only to one person at once.","bl.1.10",{{"east","BL_REST_SEAT"},{"north","BL_HAND_LAMP_BRIDGE"}}},
     {"west","south"},
{"BL_HAND_LAMP_BRIDGE","Hand Lamp Bridge","three-window cover","pull three-window cover","Lift when the narrow hood lets the bridge reflect the safe path. The three windows each show one of the low lights.","Three light squares slide open at floor level. They keep the people crossing low and visible until their feet are back on stone.","bl.1.11",{{"south","BL_WATCHMAN_S_NOOK"},{"east","BL_LOWER_GATE"}}},
     {"west"},
}},
{anchor={"up"}, stages={2,6,9,11}, flags={"BL_GREEN_TILE_DONE","BL_FOLDED_TEST_LEAF_DONE","BL_KNIT_LANDING_NET_DONE","BL_WOVEN_MARKER_DONE"}, rooms={
{"BL_FROST_TRELLIS","Frost Trellis","pliant rib","pull pliant rib","The break points away from the wind. Someone wove one soft rib between two hard ones so the strongest piece would not have to hold alone.","You tuck the loose end through the first gap. The whole trellis gives a small comfortable sigh.","bl.2.1",{{"north","BL_GREEN_TILE_SHELF"},{"east","BL_GARDEN_SINK"},{"nw","BL_ROOF_BED_SIGNAL"},{"down","COURT"}}},
     {},
{"BL_GREEN_TILE_SHELF","Green Tile Shelf","green tile","read green tile","Leaf sides are marked Pale for Answer and Green for Wait. Hold each edge in the same wind before moving a leaf one way or the other.","The old mark means answer with the white underside facing the hollow. That is how you tell it from a leaf that fell on its own.","bl.2.2",{{"south","BL_FROST_TRELLIS"},{"up","BL_SHADOW_STOOL"}}},
     {"north"},
{"BL_SHADOW_STOOL","Shadow Stool","narrow turntable","turn narrow turntable","It does not have a lock. A gardener can watch the direction of a twig without standing up after every turn.","You rotate it until there is room for the shadow to fall behind the armrest.","bl.2.3",{{"down","BL_GREEN_TILE_SHELF"},{"east","BL_PASSAGE_OF_TANGLES"}}},
     {"north","up"},
{"BL_PASSAGE_OF_TANGLES","Passage of Tangles","frayed tassel","rub frayed tassel","A handful of old leaves has rubbed a smooth place in the tassel. This is a corner where the fog rests.","You tease out a leaf and leave the rest to move where they like.","bl.2.4",{{"west","BL_SHADOW_STOOL"},{"down","BL_WALLED_POTS"}}},
     {"north","up","east"},
{"BL_WALLED_POTS","Walled Pots","unglazed trough","touch unglazed trough","The soil cracks at its edges, though the centre is wet. A roof garden takes its time drinking.","You feel a cool bead move to the drier edge.","bl.2.5",{{"up","BL_PASSAGE_OF_TANGLES"},{"east","BL_PRACTICE_LEAF_RAIL"}}},
     {"east","north","west"},
{"BL_PRACTICE_LEAF_RAIL","Practice Leaf Rail","folded test leaf","turn folded test leaf","Turn it pale-side-up as the green tile showed. The leaf must travel on the wind toward the hollow, not slap its face into the court.","The folded leaf turns once, pale-side-up, and travels half a rail's length before dropping softly.","bl.2.6",{{"west","BL_WALLED_POTS"},{"south","BL_GARDEN_SINK"}}},
     {"east","north"},
{"BL_GARDEN_SINK","Garden Sink","stiff rose tap","turn stiff rose tap","The small holes have worn down enough to make drops, not needles. Someone worked on that instead of buying a new tap.","The first round drop comes out of the largest corner. The rose gives the smallest drop last.","bl.2.7",{{"north","BL_PRACTICE_LEAF_RAIL"},{"south","BL_PALE_LEEWARD"},{"west","BL_FROST_TRELLIS"}}},
     {"east"},
{"BL_PALE_LEEWARD","Pale Leeward","glass baffle","push glass baffle","A corner of the baffle is clear; the old gardener left exactly one hand-height unpainted.","You push the glass flush to the frame. Two shadowy faces of a leaf overlap.","bl.2.8",{{"north","BL_GARDEN_SINK"},{"west","BL_LEAF_CATCHER"}}},
     {"east","south"},
{"BL_LEAF_CATCHER","Leaf Catcher","knit landing net","raise knit landing net","Windblown leaves tumble over the net. Pale-side-up answers stick in the white strand if you raise it after the practice leaf behaves.","The dummy floats flat onto the strand. It would be easy to pinch a real answer without tearing it.","bl.2.9",{{"east","BL_PALE_LEEWARD"},{"north","BL_DEW_WATCH"}}},
     {"east","south","west"},
{"BL_DEW_WATCH","Dew Watch","silver gutter","listen to silver gutter","The drain makes a high note when its slope is clear. Fog gathers silently if there is a bend in a pipe.","The note arrives from below rather than behind the cloud.","bl.2.10",{{"south","BL_LEAF_CATCHER"},{"west","BL_ROOF_BED_SIGNAL"}}},
     {"nw","east"},
{"BL_ROOF_BED_SIGNAL","Roof Bed Signal","woven marker","turn woven marker","Set pale on purpose once the rail and catcher agree. This will answer the gardener's question without blowing too far down the hollow.","The pale turn catches the small breeze. Someone behind a wall sets down a pair of shears to watch.","bl.2.11",{{"east","BL_DEW_WATCH"},{"se","BL_FROST_TRELLIS"}}},
     {"nw"},
}},
{anchor={"east","down"}, stages={3,6,9,11}, flags={"BL_PLANK_LEDGER_DONE","BL_BROWN_BINDING_DONE","BL_BEECH_TREADLE_DONE","BL_HEEL_LATCH_DONE"}, rooms={
{"BL_DAMP_STORE_FOOT","Damp Store Foot","boot scraper","rub boot scraper","The upper teeth remain clean. Mud stopped washing over this step when the slips stopped trying to go too deep.","Your finger comes away with a thin strip of transparent green.","bl.3.1",{{"west","BL_TILE_WEIR"},{"north","BL_SLEEVE_RACK"},{"east","BL_BEND_PEDAL"},{"up","STORE"}}},
     {},
{"BL_TILE_WEIR","Tile Weir","rounded gate marker","push rounded gate marker","The mark leans into the quiet route. A hand can feel its narrow side without seeing the water.","You press it back. The inside eddy carries the water less than a thumb's width inward.","bl.3.2",{{"east","BL_DAMP_STORE_FOOT"},{"west","BL_REED_LEDGER"}}},
     {"west"},
{"BL_REED_LEDGER","Reed Ledger","plank ledger","read plank ledger","Do not join a strong reed to another strong reed: together they split. The boat signal is a soft sleeve with one hard upright in it.","A little picture shows the sleeve going over the rib rather than under it. The far end of the picture is nicked like a river bend.","bl.3.3",{{"east","BL_TILE_WEIR"},{"north","BL_QUIET_SONAR"}}},
     {"west","west"},
{"BL_QUIET_SONAR","Quiet Sonar","small plumb bob","listen to small plumb bob","Its maker flattened the side facing the weir. When you turn it backward it makes the wrong kind of hollow noise.","One low tap. It must be shallower on the side facing you.","bl.3.4",{{"south","BL_REED_LEDGER"},{"north","BL_REED_SPLITTER"}}},
     {"west","west","north"},
{"BL_REED_SPLITTER","Reed Splitter","bone separator","raise bone separator","Hold it low and the reed can curve with its own ribs. A short wedging motion hurts the skin but leaves the stem whole.","You raise it slowly. The first curl you pull clear has three intact ribs.","bl.3.5",{{"south","BL_QUIET_SONAR"},{"east","BL_SLEEVE_RACK"}}},
     {"north","west"},
{"BL_SLEEVE_RACK","Sleeve Rack","brown binding","pull brown binding","Draw this over the hard upright the way the ledger picture showed. Tying it below the bend will crack the wet stalk.","You pull the sleeve over the raised end. The stalk bends and goes straight again without a click.","bl.3.6",{{"west","BL_REED_SPLITTER"},{"east","BL_WET_TEST_CHAIR"},{"south","BL_DAMP_STORE_FOOT"}}},
     {"north"},
{"BL_WET_TEST_CHAIR","Wet Test Chair","tin basin","touch tin basin","Copper flecks in the basin are swept all the way to one side. Almost no water in the canal takes the other way.","The water is colder along the lined edge. You can feel movement only there.","bl.3.7",{{"west","BL_SLEEVE_RACK"},{"south","BL_MOORED_SKETCH"}}},
     {"north","east"},
{"BL_MOORED_SKETCH","Moored Sketch","slate outline","rub slate outline","The top line used to read No Use. Someone drew a boat under it instead.","Your finger finds the chewed edge of the old words. The boat breaks straight across them.","bl.3.8",{{"north","BL_WET_TEST_CHAIR"},{"south","BL_BEND_PEDAL"}}},
     {"east","north"},
{"BL_BEND_PEDAL","Bend Pedal","beech treadle","push beech treadle","Only press after the sleeve bends without splitting. It lets the mounting bone grip the pole without biting through the new sleeve.","One quiet crease ripples up the sleeve. You press no further when it stops.","bl.3.9",{{"north","BL_MOORED_SKETCH"},{"east","BL_FAR_POST_CRADLE"},{"west","BL_DAMP_STORE_FOOT"}}},
     {"east"},
{"BL_FAR_POST_CRADLE","Far Post Cradle","curved holder","turn curved holder","The curved end follows the boat after it passes. A straight end would suggest the boat must turn back.","You let the cradle turn around one notch, feeling it try to follow your finger.","bl.3.10",{{"west","BL_BEND_PEDAL"},{"north","BL_REEDKEEPER_S_POLE"}}},
     {"east","east"},
{"BL_REEDKEEPER_S_POLE","Reedkeeper's Pole","heel latch","lift heel latch","Lift this only when the binding has taken the load on the bend pedal. Otherwise the signal won't survive the first bow wave.","The sleeve takes the bend without splitting. A little flag tilts toward the waiting boat and she answers with a low wave.","bl.3.11",{{"south","BL_FAR_POST_CRADLE"}}},
     {"east","east","north"},
}},
{anchor={"east","up"}, stages={3,5,8,11}, flags={"BL_DOVE_GREY_TAG_DONE","BL_GROOVED_RIB_BED_DONE","BL_NOTCHED_REED_COMB_DONE","BL_SOFT_ARMATURE_DONE"}, rooms={
{"BL_SHELF_HATCH","Shelf Hatch","slotted hatch","open slotted hatch","Air runs out of the slots sideways. Open the lid too far and the fresh reeds along the loft would dry at their tips before their roots.","It opens two fingers' width and seats on a soft wooden tongue.","bl.4.1",{{"east","BL_WRAP_CROSSING"},{"nw","BL_SHELTER_TABLE"},{"south","BL_UPTURNED_TILE"},{"down","STORE"}}},
     {},
{"BL_WRAP_CROSSING","Wrap Crossing","wool binding","rub wool binding","It looks tight, but the inside face is brushed loose. New reeds do not like a knot touching their skin.","It warms under your fingers and springs back from the soft edge when you let go.","bl.4.2",{{"west","BL_SHELF_HATCH"},{"north","BL_LOT_MARKS"}}},
     {"east"},
{"BL_LOT_MARKS","Lot Marks","dove-grey tag","read dove-grey tag","Set three reeds out together and roll their tips down under their own weight; a broken tip can't tell waiting from leaving.","The bottom line names the shelter reeds as the only ones soft enough to make a bow.","bl.4.3",{{"south","BL_WRAP_CROSSING"},{"east","BL_DRYING_BEAM"}}},
     {"east","north"},
{"BL_DRYING_BEAM","Drying Beam","flat elbow peg","push flat elbow peg","The peg holds the wet end steady. It should not press it dry.","You move it far enough to keep the soft end from rocking.","bl.4.4",{{"west","BL_LOT_MARKS"},{"up","BL_RIB_BED"}}},
     {"east","north","east"},
{"BL_RIB_BED","Rib Bed","grooved rib bed","turn grooved rib bed","The tag distinguishes shelter stock from signal stock. Line the gentle groove with reeds from the shelter bundle.","The grooves slide together into one quiet shape. Water peeps up between three bent strips.","bl.4.5",{{"down","BL_DRYING_BEAM"},{"west","BL_FELT_LID_CASE"}}},
     {"east","north","east","up"},
{"BL_FELT_LID_CASE","Felt Lid Case","sewn bellows","push sewn bellows","Push gradually. A quick puff spins out the damp fibres and makes the reeds look rotten when they aren't.","Air runs along the felt with a faint percussive sound, then leaves the good fibre where it is.","bl.4.6",{{"east","BL_RIB_BED"},{"west","BL_RAIN_SILK"}}},
     {"nw","up","east"},
{"BL_RAIN_SILK","Rain Silk","hem weight","lift hem weight","The weight follows the wind until the water can fall behind it. Pull it off all the way and the wet side will fly inward.","You raise it half an inch, and the drips fall outside the line of worn footprints.","bl.4.7",{{"east","BL_FELT_LID_CASE"},{"down","BL_SHELTER_TABLE"}}},
     {"nw","up"},
{"BL_SHELTER_TABLE","Shelter Table","notched reed comb","pull notched reed comb","Once the soft grooves bend together, draw the comb past the top to keep them even. The three smallest teeth go last.","The shelter reeds bend together and throw an arch wide enough to hide a crouching child.","bl.4.8",{{"up","BL_RAIN_SILK"},{"south","BL_WHITE_CURTAIN"},{"se","BL_SHELF_HATCH"}}},
     {"nw"},
{"BL_WHITE_CURTAIN","White Curtain","loose shuttle","touch loose shuttle","Someone left enough thread at the end to tie the cloth back without cutting either side.","You press the fresh thread into one loop. The cloth settles a little more evenly.","bl.4.9",{{"north","BL_SHELTER_TABLE"},{"west","BL_UPTURNED_TILE"}}},
     {"nw","south"},
{"BL_UPTURNED_TILE","Upturned Tile","three-toothed rake","rub three-toothed rake","One tooth went blunt from pushing away wet reed curls. The two sharp ones have hardly touched the ground.","You rub the back and feel the two unused points without cutting a finger.","bl.4.10",{{"east","BL_WHITE_CURTAIN"},{"up","BL_WAITING_ARCH"},{"north","BL_SHELF_HATCH"}}},
     {"south"},
{"BL_WAITING_ARCH","Waiting Arch","soft armature","push soft armature","Shape the shelter once the comb has made its arch. Leave three gaps so the people beneath can see an answer without having to stand.","You ease the reed arch into place. Three pearly pieces of the hollow show through it.","bl.4.11",{{"down","BL_UPTURNED_TILE"}}},
     {"south","up"},
}},
{anchor={"north","up"}, stages={2,5,8,11}, flags={"BL_FLUTED_PIPE_DONE","BL_TWO_WAY_SCREW_DONE","BL_GROOVED_LEVER_DONE","BL_FINAL_BALANCE_VALVE_DONE"}, rooms={
{"BL_WARMING_HUT","Warming Hut","small thermometer","read small thermometer","Blue below the stone means freeze. Red in the water is shallow sunlight, not enough heat to loosen a knot in a pipe.","The little red thread stops exactly at the dividing line.","bl.5.1",{{"south","BL_SPRING_SECRET"},{"north","BL_DAY_SEAL_LANE"},{"east","BL_COTTAGE_THREAD"},{"down","SPRING"}}},
     {},
{"BL_SPRING_SECRET","Spring Secret","fluted pipe","listen to fluted pipe","The high side conducts the fast stream; the fluting makes a lower note when the cottages have water too.","You hear a dry top note and a very thin low note. The cottages should hear more than that.","bl.5.2",{{"north","BL_WARMING_HUT"},{"east","BL_DROP_CELL"}}},
     {"south"},
{"BL_DROP_CELL","Drop Cell","drip pan","push drip pan","Drips are supposed to run out of the pan vaguely in the right direction. If the clay lump is too high, drips become somebody else's ice.","The pan straightens, and a tiny runnel finds the clear groove at the back.","bl.5.3",{{"west","BL_SPRING_SECRET"},{"up","BL_STEPPING_STONE"}}},
     {"south","east"},
{"BL_STEPPING_STONE","Stepping Stone","birch splint","raise birch splint","The inside grain makes a hollow that can catch a heel. It was cut for fingers, not a carpenter's hammer.","You lift the splint and manage to hold the stone steady with your foot.","bl.5.4",{{"down","BL_DROP_CELL"},{"west","BL_ROUNDHOUSE_GAUGE"}}},
     {"south","east","up"},
{"BL_ROUNDHOUSE_GAUGE","Roundhouse Gauge","two-way screw","turn two-way screw","The low-note route gets a quarter turn only. More would send all the water away from the bowl in the court.","A deeper low note moves along the flutes without changing the hurried top sound.","bl.5.5",{{"east","BL_STEPPING_STONE"},{"north","BL_ICE_SCREW_YARD"}}},
     {"south","east","up","west"},
{"BL_ICE_SCREW_YARD","Ice Screw Yard","cork collar","rub cork collar","A little gap between collar and iron lets the soft cork stay dry when ice grows underneath it.","You rub away one clear block. The cork stays loose.","bl.5.6",{{"south","BL_ROUNDHOUSE_GAUGE"},{"east","BL_SLUICE_STEPS"}}},
     {"east","up","west"},
{"BL_SLUICE_STEPS","Sluice Steps","elbow stopper","pull elbow stopper","The crosshatch drains excess from the downhill bank when the cottage route is open. The groove should just barely show.","You pull a finger-width and see a little water take the dry edge of the downhill cut.","bl.5.7",{{"west","BL_ICE_SCREW_YARD"},{"down","BL_COTTAGE_THREAD"}}},
     {"east","up"},
{"BL_COTTAGE_THREAD","Cottage Thread","grooved lever","pull grooved lever","Once set at the gauge, move this lever to hold a thin flow. The high stream and the low stream should each have a way onward.","The water thickens just until a narrow bead will hold. Both small channels remain alive.","bl.5.8",{{"up","BL_SLUICE_STEPS"},{"north","BL_WET_FOOT_CUP"},{"west","BL_WARMING_HUT"}}},
     {"east"},
{"BL_WET_FOOT_CUP","Wet Foot Cup","brown dipping cup","smell brown dipping cup","The wet side of the cup smells like a hazelnut split in rain. The dry side used to carry hot porridge.","You warm the handle and bring up a hint of toasted nuts.","bl.5.9",{{"south","BL_COTTAGE_THREAD"},{"west","BL_DAY_SEAL_LANE"}}},
     {"north","east"},
{"BL_DAY_SEAL_LANE","Day-Seal Lane","small sealing stamp","press small sealing stamp","One side says enough, the other side says more. More is not welcome if it arrives before anyone is ready.","You press on the uninked side; one mark on your palm says exactly enough.","bl.5.10",{{"east","BL_WET_FOOT_CUP"},{"west","BL_FAR_COTTAGE_VALVE"},{"south","BL_WARMING_HUT"}}},
     {"north"},
{"BL_FAR_COTTAGE_VALVE","Far-Cottage Valve","final balance valve","turn final balance valve","Release once the cottage thread is steady. A shared supply should be small but not broken.","The valve settles level. Water threads down to the far cottages without taking a drop from the bowl in the court.","bl.5.11",{{"east","BL_DAY_SEAL_LANE"}}},
     {"north","west"},
}},
{anchor={"north","east","up"}, stages={2,5,8,11}, flags={"BL_COPPER_SOUNDING_PLATE_DONE","BL_HORN_PIVOT_DONE","BL_WILLOW_BAFFLE_DONE","BL_GROOVED_LISTENING_REED_DONE"}, rooms={
{"BL_SHARDS_OF_LIGHT","Shards of Light","rope cleat","touch rope cleat","The hard half holds the ridge guide, the soft half lets go if someone falls against it. Safety has two faces here.","Its outer ridge catches your palm, but your sleeve comes away loose.","bl.6.1",{{"west","BL_DOUBLE_ECHO_CASE"},{"east","BL_QUIET_TURN"},{"north","BL_RIDGE_LISTENING_RAIL"},{"down","LANDING"}}},
     {},
{"BL_DOUBLE_ECHO_CASE","Double Echo Case","copper sounding plate","listen to copper sounding plate","After the bell, two returning sounds have different shapes. The second arrives from below, not from nearer the bell.","A hard click comes back too quickly to be a voice. A little later, there is a soft tap in the hollow's own rhythm.","bl.6.2",{{"east","BL_SHARDS_OF_LIGHT"},{"up","BL_HANGING_GRIP"}}},
     {"west"},
{"BL_HANGING_GRIP","Hanging Grip","loose hand-loop","pull loose hand-loop","Its bottom knot is one fist below where a person would grab in a hurry.","You pull the slack through from below. The knot comes to the safe step on the first pull.","bl.6.3",{{"down","BL_DOUBLE_ECHO_CASE"},{"east","BL_WEATHER_SEAT"}}},
     {"west","up"},
{"BL_WEATHER_SEAT","Weather Seat","hinge pin","rub hinge pin","Grease has gone black around the corner, leaving the middle clear. Cut it too short and the seat wags in the wind.","You trace the worn part in the middle and leave the dark grease where it is.","bl.6.4",{{"west","BL_HANGING_GRIP"},{"north","BL_SECOND_SOUND_FRAME"}}},
     {"west","up","east"},
{"BL_SECOND_SOUND_FRAME","Second-Sound Frame","horn pivot","turn horn pivot","Point it for the delayed answer, away from the quick echo of your own bell. Lower and a little left.","The echo falls away. A little uneven tap still comes up out of the hollow.","bl.6.5",{{"south","BL_WEATHER_SEAT"},{"up","BL_COUNTING_WALL"}}},
     {"west","up","east","north"},
{"BL_COUNTING_WALL","Counting Wall","scored board","read scored board","A single high line was for the village that talks. The lower three lines are a space left for the other voice.","You count one early mark and three late ones. Whoever waited scratched the deeper lines.","bl.6.6",{{"down","BL_SECOND_SOUND_FRAME"},{"east","BL_HANGING_SLEEVE"}}},
     {"west","up","east","north","up"},
{"BL_HANGING_SLEEVE","Hanging Sleeve","black gasket","push black gasket","Push it onto the quiet edge without shutting all the wind out. A little air needs to reach the horn to carry its sound.","You flatten a rough corner and hear the sleeve breathe without a tick.","bl.6.7",{{"west","BL_COUNTING_WALL"},{"south","BL_WATCHER_SEAT"}}},
     {"east","east","up","north"},
{"BL_WATCHER_SEAT","Watcher Seat","willow baffle","turn willow baffle","After aiming the horn, turn the baffle against the abrupt side gusts. The far side should stay open for the late tap.","The willow curves just until your own footsteps stop bouncing off the wall. The other village still reaches you.","bl.6.8",{{"north","BL_HANGING_SLEEVE"},{"down","BL_SHELTER_COAT_RAIL"}}},
     {"east","east","up"},
{"BL_SHELTER_COAT_RAIL","Shelter Coat Rail","felt coat patch","touch felt coat patch","You can slip one finger underneath the patch without lifting a label that has been washed clean.","There is a warm inch of wall behind the felt even up here.","bl.6.9",{{"up","BL_WATCHER_SEAT"},{"west","BL_QUIET_TURN"}}},
     {"east","east"},
{"BL_QUIET_TURN","Quiet Turn","red hood","raise red hood","The hood is there for the listener, not the horn. Raise its dry end first and the wet end won't wet your hair.","You lift the dry end and for a moment stand in a little space of still air.","bl.6.10",{{"east","BL_SHELTER_COAT_RAIL"},{"south","BL_RIDGE_LISTENING_RAIL"},{"west","BL_SHARDS_OF_LIGHT"}}},
     {"east"},
{"BL_RIDGE_LISTENING_RAIL","Ridge Listening Rail","grooved listening reed","listen to grooved listening reed","The horn and baffle can send the late note here. Wait for it instead of answering your own quick tap.","You wait beyond the easy first tap. Three irregular taps reach the rail. Somebody over there knows when you've stopped making your own noise.","bl.6.11",{{"north","BL_QUIET_TURN"},{"south","BL_SHARDS_OF_LIGHT"}}},
     {"north"},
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
