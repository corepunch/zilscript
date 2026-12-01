local Walk = require("tests.story_walk")
local MODULE = "books.house-of-the-ebb.house-of-the-ebb"

local regions = {
 {base="CAUSEWAY", enter="west",
  transit={},
  {id="EBB_SLIP_1", state="EBB_SLIP_1_USED", object="launch drum", command="push launch drum",
   anchor="The steps have sea grass caught halfway", inspect="The drum still has half a turn",
   result="The drum gives up its half-turn; an", repeat_text="The line lies on the dry side",
   exits={{"west", "EBB_SLIP_2"}, {"south", "EBB_SLIP_8", "EBB_SLIP_8_USED"}, {"east", "CAUSEWAY"}}},
  {id="EBB_SLIP_2", state="EBB_SLIP_2_USED", object="launch pawl", command="pull launch pawl",
   anchor="One plank overhead keeps a strip of", inspect="The pawl holds a line that has",
   result="You pull the pawl into the spare", repeat_text="The pawl is out of the old",
   block="The pawl is under load.",
   exits={{"east", "EBB_SLIP_1"}, {"west", "EBB_SLIP_3"}}},
  {id="EBB_SLIP_3", state="EBB_SLIP_3_USED", object="cork float", command="search cork float",
   anchor="Everything that could float was hung high", inspect="The patch hides a seam. The float",
   result="Under the patch are the stitches of", repeat_text="The three stitch patterns catch the light",
   exits={{"east", "EBB_SLIP_2"}, {"south", "EBB_SLIP_4"}}},
  {id="EBB_SLIP_4", state="EBB_SLIP_4_USED", object="white peg", command="touch white peg",
   anchor="The tide line is drowned in semicircles", inspect="White pegs meant a person had been",
   result="The peg feels polished all round. You", repeat_text="You take your hand off the peg",
   exits={{"north", "EBB_SLIP_3"}, {"east", "EBB_SLIP_5"}}},
  {id="EBB_SLIP_5", state="EBB_SLIP_5_USED", object="spliced hawser", command="pull spliced hawser",
   anchor="Nothing rattles under the arch: a spliced", inspect="The splice was done from shore. It",
   result="The splice holds, and you recognise the", repeat_text="The splice takes your weight without a",
   exits={{"west", "EBB_SLIP_4"}, {"east", "EBB_SLIP_6"}}},
  {id="EBB_SLIP_6", state="EBB_SLIP_6_USED", object="hinged boathook", command="open hinged boathook",
   anchor="Dry salt stains the ceiling of a", inspect="The boathook hinge lets one person reach",
   result="You lift the joint straight. A length", repeat_text="The hinge folds smoothly now.",
   exits={{"west", "EBB_SLIP_5"}, {"up", "EBB_SLIP_7"}}},
  {id="EBB_SLIP_7", state="EBB_SLIP_7_USED", object="dripping chain", command="listen to dripping chain",
   anchor="The dripping chain keeps time against a", inspect="This is a return chain. It would",
   result="The chain repeats a double click and", repeat_text="The rhythm is never quite as quick",
   exits={{"down", "EBB_SLIP_6"}, {"north", "EBB_SLIP_8"}}},
  {id="EBB_SLIP_8", state="EBB_SLIP_8_USED", object="sliding grille", command="push sliding grille",
   anchor="Black water shows through a sliding grille", inspect="The grille is not the sea gate.",
   result="The grille slides into the dry wall.", repeat_text="The emergency chart is still in the",
   block="The return line holds the grille shut.",
   exits={{"south", "EBB_SLIP_7"}, {"west", "EBB_SLIP_9"}, {"north", "EBB_SLIP_1", "EBB_SLIP_8_USED"}}},
  {id="EBB_SLIP_9", state="EBB_SLIP_9_USED", object="soaked button", command="touch soaked button",
   anchor="The edge of each step is round", inspect="The button is too small for a",
   result="You lay a finger across the thread.", repeat_text="There is room beside it for a",
   exits={{"east", "EBB_SLIP_8"}}},
 },
 {base="CAUSEWAY", enter="east",
  transit={},
  {id="EBB_FARE_1", state="EBB_FARE_1_USED", object="fare skirting", command="search fare skirting",
   anchor="A painted band on the footbridge runs", inspect="The lowest strip is the fare skirting.",
   result="Seven thumb marks bow out the lip", repeat_text="The trim never quite sits straight at",
   exits={{"east", "EBB_FARE_2"}, {"west", "CAUSEWAY"}}},
  {id="EBB_FARE_2", state="EBB_FARE_2_USED", object="horn punch", command="press horn punch",
   anchor="The horn punch is cold and light", inspect="The punch makes a different shape for",
   result="The punch prints a crescent on the", repeat_text="The crescent is still clean against the",
   exits={{"west", "EBB_FARE_1"}, {"up", "EBB_FARE_3"}, {"east", "EBB_FARE_4"}}},
  {id="EBB_FARE_3", state="EBB_FARE_3_USED", object="wicker screen", command="listen to wicker screen",
   anchor="Wind combs the wicker screen thinner at", inspect="The screen let small people hear the",
   result="You hear the shelter talk: two adults", repeat_text="The shelter goes quiet when you stop",
   exits={{"down", "EBB_FARE_2"}}},
  {id="EBB_FARE_4", state="EBB_FARE_4_USED", object="lead tallyhook", command="search lead tallyhook",
   anchor="The landing beam is black except at", inspect="Each fare was once hung here by",
   result="One short fare was hung between two", repeat_text="The short-fare impression remains between the two",
   block="The tiny crescent is hard to distinguish",
   exits={{"west", "EBB_FARE_2"}, {"down", "EBB_FARE_5"}, {"north", "EBB_FARE_7"}}},
  {id="EBB_FARE_5", state="EBB_FARE_5_USED", object="short chain", command="pull short chain",
   anchor="An unusually short chain ties the upper", inspect="The school boat was tethered closer to",
   result="The chain gives exactly one link. Somebody", repeat_text="The added link is a fraction brighter",
   exits={{"up", "EBB_FARE_4"}, {"east", "EBB_FARE_6"}}},
  {id="EBB_FARE_6", state="EBB_FARE_6_USED", object="wooden counter", command="turn wooden counter",
   anchor="The wooden counter ticks in a polite,", inspect="It counts turns rather than people. The",
   result="It records your hand, then refuses the", repeat_text="The counter has a fresh wooden notch",
   exits={{"west", "EBB_FARE_5"}, {"north", "EBB_FARE_9", "EBB_FARE_4_USED"}}},
  {id="EBB_FARE_7", state="EBB_FARE_7_USED", object="chalk arrows", command="rub chalk arrows",
   anchor="Half the chalk arrows on the boards", inspect="They point to the booth by the",
   result="One arrow leaves a skin of slate", repeat_text="The shortest dry route is still easy",
   exits={{"south", "EBB_FARE_4"}, {"east", "EBB_FARE_8"}}},
  {id="EBB_FARE_8", state="EBB_FARE_8_USED", object="pewter raincup", command="knock on pewter raincup",
   anchor="A pewter raincup catches slow drops", inspect="The cup catches the leak just beyond",
   result="The cup answers in the same note", repeat_text="You don't knock it a second time.",
   exits={{"west", "EBB_FARE_7"}, {"down", "EBB_FARE_9"}}},
  {id="EBB_FARE_9", state="EBB_FARE_9_USED", object="fare stub", command="pull fare stub",
   anchor="From the low-water ledge you can reach", inspect="The corner visible in the gap looks",
   result="The stub slides out dry on the", repeat_text="The proof is in your memory; you",
   block="You could ruin it pulling blind. Study",
   exits={{"up", "EBB_FARE_8"}, {"south", "EBB_FARE_6", "EBB_FARE_4_USED"}}},
 },
 {base="HALL", enter="northwest",
  transit={{"north", "HALL"}},
  {id="EBB_KEEP_1", state="EBB_KEEP_1_USED", object="bleached pegrail", command="touch bleached pegrail",
   anchor="A strip of wall behind the bleached", inspect="The two lowest pegs have shadows of",
   result="Both pegs have softened at the end.", repeat_text="The ends have lost their splinters.",
   exits={{"northwest", "EBB_KEEP_2"}, {"southeast", "HALL"}}},
  {id="EBB_KEEP_2", state="EBB_KEEP_2_USED", object="stone warmer", command="open stone warmer",
   anchor="The stone warmer has a circle of", inspect="The stove closes an iron sleeve around",
   result="A grain of warm dust falls into", repeat_text="The open sleeve has finally started to",
   exits={{"southeast", "EBB_KEEP_1"}, {"north", "EBB_KEEP_3"}, {"west", "EBB_KEEP_4"}}},
  {id="EBB_KEEP_3", state="EBB_KEEP_3_USED", object="mending shuttle", command="pull mending shuttle",
   anchor="A bone mending shuttle has been wedged", inspect="The shuttle holds two ends of one",
   result="You pull one end loose and the", repeat_text="Both loose ends hang to the floor",
   exits={{"south", "EBB_KEEP_2"}, {"northeast", "EBB_KEEP_6"}, {"northwest", "EBB_KEEP_7"}}},
  {id="EBB_KEEP_4", state="EBB_KEEP_4_USED", object="folded quilt", command="unfold folded quilt",
   anchor="A folded quilt sits at the foot", inspect="No patch repeats. A small square of",
   result="You lift the fold flat. The corners", repeat_text="The corners stay on the top side,",
   exits={{"east", "EBB_KEEP_2"}, {"up", "EBB_KEEP_5"}}},
  {id="EBB_KEEP_5", state="EBB_KEEP_5_USED", object="round hasp", command="open round hasp",
   anchor="The round hasp gives up a pin", inspect="This is the hasp on a window",
   result="The hasp swings inward. Someone painted a", repeat_text="The little painted boat is unlit but",
   exits={{"down", "EBB_KEEP_4"}, {"north", "EBB_KEEP_9", "EBB_KEEP_8_USED"}}},
  {id="EBB_KEEP_6", state="EBB_KEEP_6_USED", object="sole clamp", command="turn sole clamp",
   anchor="The iron sole clamp is still set", inspect="A heel was repaired in this clamp,",
   result="The screw lets go of a thin", repeat_text="The clamp no longer seems as small",
   exits={{"southwest", "EBB_KEEP_3"}}},
  {id="EBB_KEEP_7", state="EBB_KEEP_7_USED", object="return trunk", command="open return trunk",
   anchor="The return trunk smells like cupboard salt.", inspect="The trunk has a lid and two",
   result="Inside are two bundles, folded the same", repeat_text="You have not disturbed the bundles.",
   exits={{"southeast", "EBB_KEEP_3"}, {"up", "EBB_KEEP_8"}}},
  {id="EBB_KEEP_8", state="EBB_KEEP_8_USED", object="feather damper", command="pull feather damper",
   anchor="The feather damper shivers when the sea", inspect="It once sent kitchen heat all the",
   result="Heat from the evening-room stone rises once", repeat_text="The damper stays open into the cooling",
   block="The wall is cold. Nothing has warmed these stones",
   exits={{"down", "EBB_KEEP_7"}, {"west", "EBB_KEEP_9"}}},
  {id="EBB_KEEP_9", state="EBB_KEEP_9_USED", object="enameled nameplate", command="rub enameled nameplate",
   anchor="The enameled nameplate catches a rectangle of", inspect="Its screws were painted over more than",
   result="You wipe away the room's salt. The", repeat_text="The second space remains clear on the",
   block="The salt is stuck hard.",
   exits={{"east", "EBB_KEEP_8"}, {"south", "EBB_KEEP_5", "EBB_KEEP_8_USED"}}},
 },
 {base="KITCHEN", enter="west",
  transit={{"west", "KITCHEN"}},
  {id="EBB_AID_1", state="EBB_AID_1_USED", object="stoneware jar", command="open stoneware jar",
   anchor="The still air smells faintly of a", inspect="The lid says only that it must",
   result="The jar contains three perfectly dry linen", repeat_text="You leave the dry linen folded where",
   exits={{"west", "EBB_AID_2"}, {"south", "EBB_AID_3"}, {"east", "KITCHEN"}}},
  {id="EBB_AID_2", state="EBB_AID_2_USED", object="graduated dipper", command="search graduated dipper",
   anchor="The copper dipper makes the only clean", inspect="Three marks inside the dipper measure drinking",
   result="You find a fourth mark scratched on", repeat_text="The scratch is far too shallow to",
   exits={{"east", "EBB_AID_1"}, {"north", "EBB_AID_4"}}},
  {id="EBB_AID_3", state="EBB_AID_3_USED", object="rock salt box", command="open rock salt box",
   anchor="The rock salt box has sweated its", inspect="The box has two slats. The inner",
   result="The reserve side is full. Whoever fed", repeat_text="The dry salt rasps under the slat.",
   exits={{"north", "EBB_AID_1"}, {"south", "EBB_AID_7"}}},
  {id="EBB_AID_4", state="EBB_AID_4_USED", object="hemmed towel", command="pull hemmed towel",
   anchor="A hemmed towel spans the only open", inspect="One edge is doubled with sail thread.",
   result="You open a small hitch and see", repeat_text="The hitch is still loose; it would",
   exits={{"south", "EBB_AID_2"}, {"west", "EBB_AID_5"}, {"up", "EBB_AID_6"}}},
  {id="EBB_AID_5", state="EBB_AID_5_USED", object="brown wrapping", command="unfold brown wrapping",
   anchor="A brown wrapping lies flat against the", inspect="It was folded and refolded around something",
   result="Inside is a pressed canteen receipt for", repeat_text="The receipt goes back between the folds.",
   exits={{"east", "EBB_AID_4"}, {"south", "EBB_AID_8", "EBB_AID_8_USED"}}},
  {id="EBB_AID_6", state="EBB_AID_6_USED", object="notched board", command="touch notched board",
   anchor="The notched board on the bench has", inspect="The deep cut in it is made",
   result="You find the nick with a fingertip", repeat_text="There is no loaf to straighten, so",
   exits={{"down", "EBB_AID_4"}}},
  {id="EBB_AID_7", state="EBB_AID_7_USED", object="clinking vial", command="listen to clinking vial",
   anchor="The clinking vial is small enough to", inspect="It contains no medicine now. The stopper",
   result="The sound isn't glass on wood. Somebody", repeat_text="The warning rattles again, perfectly clear.",
   exits={{"north", "EBB_AID_3"}, {"west", "EBB_AID_8"}}},
  {id="EBB_AID_8", state="EBB_AID_8_USED", object="lifting basin", command="push lifting basin",
   anchor="A well-used tap hangs over the lifting basin", inspect="The basin can be raised as a",
   result="The basin clicks upright. Under it someone", repeat_text="The clean shelf is ready to use",
   block="There is no sense raising a shelf",
   exits={{"east", "EBB_AID_7"}, {"down", "EBB_AID_9"}, {"north", "EBB_AID_5", "EBB_AID_8_USED"}}},
  {id="EBB_AID_9", state="EBB_AID_9_USED", object="tin canteen", command="search tin canteen",
   anchor="A tin canteen has been allowed to", inspect="Its sleeve was sewn over a hired",
   result="You turn the sleeve far enough to", repeat_text="You can still read the little loan",
   block="Check who had the clean shift at",
   exits={{"up", "EBB_AID_8"}}},
 },
 {base="OFFICE", enter="east",
  transit={{"east", "HALL"}, {"east", "OFFICE"}},
  {id="EBB_WIRE_1", state="EBB_WIRE_1_USED", object="tin mouthpiece", command="listen to tin mouthpiece",
   anchor="A tin mouthpiece is built into the", inspect="It is a speaking tube to the",
   result="Two breaths come down the tube before", repeat_text="The tube gives the wind a throat.",
   exits={{"east", "EBB_WIRE_2"}, {"west", "OFFICE"}}},
  {id="EBB_WIRE_2", state="EBB_WIRE_2_USED", object="drying rack", command="pull drying rack",
   anchor="Wind from the wire passage passes evenly", inspect="Wet signal forms are put between two",
   result="You spread the slats. An old form", repeat_text="The little clause has outlasted its paper.",
   exits={{"west", "EBB_WIRE_1"}, {"east", "EBB_WIRE_3"}}},
  {id="EBB_WIRE_3", state="EBB_WIRE_3_USED", object="porcelain bobbin", command="turn porcelain bobbin",
   anchor="A porcelain bobbin keeps wire off the", inspect="The bobbin was wound backwards after the",
   result="You follow the end for half a", repeat_text="The backed-out winding shows where the circuit",
   exits={{"west", "EBB_WIRE_2"}, {"down", "EBB_WIRE_4"}, {"east", "EBB_WIRE_6"}}},
  {id="EBB_WIRE_4", state="EBB_WIRE_4_USED", object="spring relay", command="wind spring relay",
   anchor="A spring relay waits beneath a dust", inspect="The relay spring can carry a pulse",
   result="You wind it and a small finger", repeat_text="The spring is wound. Its one tiny",
   block="This end cannot take a signal blind;",
   exits={{"up", "EBB_WIRE_3"}, {"north", "EBB_WIRE_5"}}},
  {id="EBB_WIRE_5", state="EBB_WIRE_5_USED", object="copper negative", command="turn copper negative",
   anchor="A copper negative sits with its damaged", inspect="The plate was for stamping messages in",
   result="The reverse is perfectly readable when you", repeat_text="The prewritten denial is still recessed in",
   exits={{"south", "EBB_WIRE_4"}, {"east", "EBB_WIRE_8", "EBB_WIRE_4_USED"}}},
  {id="EBB_WIRE_6", state="EBB_WIRE_6_USED", object="ear trumpet", command="listen to ear trumpet",
   anchor="The end of an ear trumpet has", inspect="The curved end was for hearing the",
   result="You hear the child scrape once at", repeat_text="You let the horn tip away toward",
   exits={{"west", "EBB_WIRE_3"}, {"south", "EBB_WIRE_7"}, {"up", "EBB_WIRE_8"}}},
  {id="EBB_WIRE_7", state="EBB_WIRE_7_USED", object="shale fuse", command="touch shale fuse",
   anchor="The shale fuse is in a ceramic", inspect="This fuse is a brace for a",
   result="The notch is still rough. There is", repeat_text="There is no use running your thumb",
   exits={{"north", "EBB_WIRE_6"}}},
  {id="EBB_WIRE_8", state="EBB_WIRE_8_USED", object="wax receiver", command="wind wax receiver",
   anchor="Shallow marks show on the wax receiver", inspect="A receiver was kept wound only as",
   result="The receiver plays the unanswered repeat: “Kit", repeat_text="The repeat has gone back into the",
   block="The receiver has no spare pulse. Wind",
   exits={{"down", "EBB_WIRE_6"}, {"north", "EBB_WIRE_9"}, {"west", "EBB_WIRE_5", "EBB_WIRE_4_USED"}}},
  {id="EBB_WIRE_9", state="EBB_WIRE_9_USED", object="outgoing clipboard", command="open outgoing clipboard",
   anchor="The outgoing clipboard is damp on one", inspect="The clip holds a blind strip under",
   result="You lift the clip to see the", repeat_text="The old answer is still caught safely",
   block="Something answered this call, but you have not heard it yet",
   exits={{"south", "EBB_WIRE_8"}}},
 },
 {base="LANTERN_LANDING", enter="east",
  transit={{"west", "HALL"}, {"north", "LANTERN_LANDING"}},
  {id="EBB_PUMP_1", state="EBB_PUMP_1_USED", object="sump chain", command="pull sump chain",
   anchor="A rusty sump chain hangs only an", inspect="You can lift a float by the",
   result="The float pops and a dry click", repeat_text="The float has dropped without a shiver.",
   exits={{"down", "EBB_PUMP_2"}, {"west", "LANTERN_LANDING"}}},
  {id="EBB_PUMP_2", state="EBB_PUMP_2_USED", object="lift valve", command="open lift valve",
   anchor="The lift valve sighs through a leather", inspect="The valve lifts clear where the sump",
   result="The leather cuff stretches around a pocket", repeat_text="The cap is up and the leather",
   block="Test the float at the sump steps;",
   exits={{"up", "EBB_PUMP_1"}, {"east", "EBB_PUMP_3"}}},
  {id="EBB_PUMP_3", state="EBB_PUMP_3_USED", object="painted gauge", command="rub painted gauge",
   anchor="The painted gauge is at the height", inspect="Tonight's water stands below where they reported",
   result="The new mark comes away powdery. Someone", repeat_text="The old gauge is now the only",
   exits={{"west", "EBB_PUMP_2"}, {"down", "EBB_PUMP_4"}}},
  {id="EBB_PUMP_4", state="EBB_PUMP_4_USED", object="bent spanner", command="pull bent spanner",
   anchor="A bent spanner rests at the turn", inspect="The narrow end was bent on purpose",
   result="It moves far enough to show the", repeat_text="You leave the spanner round the one",
   exits={{"up", "EBB_PUMP_3"}, {"north", "EBB_PUMP_5"}}},
  {id="EBB_PUMP_5", state="EBB_PUMP_5_USED", object="cedar float", command="push cedar float",
   anchor="Cedar smells sweet where the swollen float", inspect="Its stem is furred with salt. The",
   result="The float sinks until a line of", repeat_text="The float travels its full height easily.",
   block="Raise the lift valve at the pump",
   exits={{"south", "EBB_PUMP_4"}, {"east", "EBB_PUMP_6"}, {"west", "EBB_PUMP_7"}}},
  {id="EBB_PUMP_6", state="EBB_PUMP_6_USED", object="wall blind", command="pull wall blind",
   anchor="The slats in the wall blind slide", inspect="The blind is meant to be raised",
   result="The wall opens on a passage lit", repeat_text="The line through the relief tube stays",
   block="The float is still holding the blind's",
   exits={{"west", "EBB_PUMP_5"}, {"down", "EBB_PUMP_9"}}},
  {id="EBB_PUMP_7", state="EBB_PUMP_7_USED", object="rustling mesh", command="search rustling mesh",
   anchor="Mesh rustles in the drain slot", inspect="The mesh catches things from the relief",
   result="A splinter has two blue stripes from", repeat_text="The stripes are too clean to be",
   exits={{"east", "EBB_PUMP_5"}, {"north", "EBB_PUMP_8"}}},
  {id="EBB_PUMP_8", state="EBB_PUMP_8_USED", object="long telltale", command="touch long telltale",
   anchor="The long telltale is red only at", inspect="The painted tip reports absence of a",
   result="The cloth lifts in the draft now.", repeat_text="Air is still moving at the red",
   exits={{"south", "EBB_PUMP_7"}, {"east", "EBB_PUMP_9", "EBB_PUMP_6_USED"}}},
  {id="EBB_PUMP_9", state="EBB_PUMP_9_USED", object="salt hatch", command="open salt hatch",
   anchor="The salt hatch squeaks once even though", inspect="Its seal is stuck without a draft",
   result="The hatch lets you look all the", repeat_text="The hatch covers no new secrets; the",
   block="The wall blind still cuts off the",
   exits={{"up", "EBB_PUMP_6"}, {"west", "EBB_PUMP_8", "EBB_PUMP_6_USED"}}},
 },
 {base="GALLERY", enter="east",
  transit={{"up", "LANTERN"}, {"east", "GALLERY"}},
  {id="EBB_WITNESS_1", state="EBB_WITNESS_1_USED", object="rail nick", command="touch rail nick",
   anchor="the nick in the low witness rail", inspect="The mark was cut right where shore",
   result="There is salt inside the mark, not", repeat_text="The cut is old, even with the",
   exits={{"east", "EBB_WITNESS_2"}, {"northeast", "EBB_WITNESS_9", "EBB_WITNESS_7_USED"}, {"west", "GALLERY"}}},
  {id="EBB_WITNESS_2", state="EBB_WITNESS_2_USED", object="rolled list", command="unroll rolled list",
   anchor="A rolled witness list stays dry inside", inspect="The weights at its ends are mismatched.",
   result="Two names follow the keeper's on the", repeat_text="The right corner keeps trying to roll",
   exits={{"west", "EBB_WITNESS_1"}, {"up", "EBB_WITNESS_3"}}},
  {id="EBB_WITNESS_3", state="EBB_WITNESS_3_USED", object="bone shutter", command="open bone shutter",
   anchor="A bone shutter opens on the underside", inspect="Anyone who wanted to keep a private",
   result="The mechanism makes no noise at all.", repeat_text="The little shutter leaves room for a",
   exits={{"down", "EBB_WITNESS_2"}, {"north", "EBB_WITNESS_4"}}},
  {id="EBB_WITNESS_4", state="EBB_WITNESS_4_USED", object="red wool hook", command="pull red wool hook",
   anchor="A red wool hook under the roof", inspect="A scarf once hung here to signal",
   result="The hook slides in its slot. The", repeat_text="You have brought the red thread out",
   exits={{"south", "EBB_WITNESS_3"}, {"down", "EBB_WITNESS_5"}}},
  {id="EBB_WITNESS_5", state="EBB_WITNESS_5_USED", object="hollow horn", command="listen to hollow horn",
   anchor="The hollow horn comes through the wall", inspect="It gathers the voice of anyone saying",
   result="The sea does carry names in this", repeat_text="The wind is a little louder than",
   exits={{"up", "EBB_WITNESS_4"}, {"north", "EBB_WITNESS_6"}}},
  {id="EBB_WITNESS_6", state="EBB_WITNESS_6_USED", object="loose slate", command="rub loose slate",
   anchor="The loose slate on the watcher seat", inspect="There are chalk marks near both ends.",
   result="You rub off the newer rhythm. There", repeat_text="The shorter rhythm is still there.",
   exits={{"south", "EBB_WITNESS_5"}, {"west", "EBB_WITNESS_7"}}},
  {id="EBB_WITNESS_7", state="EBB_WITNESS_7_USED", object="hinged ear", command="turn hinged ear",
   anchor="The hinged ear is fixed in a", inspect="The flap can be set toward land",
   result="The ear settles in the landward notch.", repeat_text="The flap points toward the two unnamed",
   block="You do not yet know who was asked to listen",
   exits={{"east", "EBB_WITNESS_6"}, {"up", "EBB_WITNESS_8"}}},
  {id="EBB_WITNESS_8", state="EBB_WITNESS_8_USED", object="felt rest", command="push felt rest",
   anchor="The felt rest still has one dark", inspect="People who asked for privacy put the",
   result="The rest makes no sound as it", repeat_text="The felt is still in place, dry",
   block="You can't tell where it fits until",
   exits={{"down", "EBB_WITNESS_7"}, {"south", "EBB_WITNESS_9"}}},
  {id="EBB_WITNESS_9", state="EBB_WITNESS_9_USED", object="empty peg", command="touch empty peg",
   anchor="The empty peg is the only one", inspect="There was a place for either kind",
   result="It is warmer than the wall. You", repeat_text="You leave it waiting for the morning.",
   exits={{"north", "EBB_WITNESS_8"}, {"southwest", "EBB_WITNESS_1", "EBB_WITNESS_7_USED"}}},
 },
}
local conclude = {
 {"west"},
 {"down"},
 {"read signal plate"},
 {"south"},
 {"west"},
 {"examine child mug"},
 {"east"},
 {"east"},
 {"read old sheet"},
 {"west"},
 {"north"},
 {"up"},
 {"open seaward shutter"},
 {"spin signal lens"},
 {"east"},
 {"ring witness bell", "emergency scratch chart"},
}
local function assert_text(out, expected)
 assert(out:find(expected, 1, true), ("expected %q, got %q"):format(expected, out))
end

local run = Walk.new(MODULE)
local E = run.env
local function send(mode, cmd)
 if mode == "typed" then return run:command(cmd) end
 local choices = E.COMPANION_QUERY()
 assert(choices.ok, "choices unavailable")
 for _, c in ipairs(choices.choices) do
  assert(not c.id:match("^fallback"), "unauthored choices in " .. run:room())
  if c.command == cmd then
   local choice = E.COMPANION_SELECT(c.id)
   assert(choice.ok and choice.command == cmd)
   local output = run.game:resume(choice.command)
   assert(type(output) == "string" and output:match("%S"), cmd)
   return output
  end
 end
 error("missing card for " .. cmd .. " at room " .. run:room())
end

local function move(mode, dir, id)
 send(mode, dir)
 assert(E.HERE == E[id], ("exited %s but did not reach %s"):format(dir, id))
end

local traversed, props, doors, adversarial = {}, {}, 0, 0
local crossed = {}
local crosslinks = {
 EBB_SLIP_9 = {"northeast", "EBB_FARE_8", "southwest", "EBB_SLIP_8_USED", "footway"},
 EBB_FARE_8 = {"southwest", "EBB_SLIP_9", "northeast", "EBB_SLIP_8_USED", "footway"},
 EBB_PUMP_7 = {"up", "EBB_WIRE_5", "down", "EBB_PUMP_6_USED", "airflow"},
 EBB_WIRE_5 = {"down", "EBB_PUMP_7", "up", "EBB_PUMP_6_USED", "airflow"},
}
for ix, region in ipairs(regions) do
 -- Each section reconnects through a real, previously playable address.
 for _, step in ipairs(region.transit) do move("typed", step[1], step[2]) end
 assert(E.HERE == E[region.base])
 local nodes = {}
 for _, n in ipairs(region) do nodes[n.id] = n end
 local point = region[1].id
 if ix == 3 then
  assert_text(send("typed", "give soaked button to kit"), "Find out where it belongs first")
  assert(not E.EBB_KEEPSAKE_GIVEN, "Kit shouldn't take the button before the comparison")
 end
 move("cards", region.enter, point)
 if ix == 2 then
  assert_text(send("typed", "listen"), "Water slaps under the planks")
  assert_text(send("typed", "smell"), "Cold iron and washed-out paper")
  assert_text(send("typed", "examine painted band"), "The lowest strip is the fare skirting")
 end
 local function route(dest, mode)
  if point == dest then return end
  local visited = {[point] = true}
  local queue = {{point, {}}}
  local path
  for _, row in ipairs(queue) do
   if row[1] == dest then path = row[2]; break end
   for _, edge in ipairs(nodes[row[1]].exits) do
    if nodes[edge[2]] and not visited[edge[2]] and (not edge[3] or E[edge[3]]) then
     visited[edge[2]] = true
     local append = {table.unpack(row[2])}
     append[#append + 1] = edge
     queue[#queue + 1] = {edge[2], append}
    end
   end
  end
  assert(path, "no route to " .. dest)
  for _, edge in ipairs(path) do move(mode, edge[1], edge[2]) end
  point = dest
 end
 -- Before touch, every dependency must actually block; every shortcuts's
 -- two endpoints must resist typed movement and never offer a stale card.
 for _, n in ipairs(region) do
  route(n.id, "typed")
  local cross = crosslinks[n.id]
  if cross and not E[cross[4]] then
   for _, card in ipairs(E.COMPANION_QUERY().choices) do assert(card.command ~= cross[1], "closed regional loop offered") end
   assert_text(send("typed", cross[1]), cross[5])
   assert(E.HERE == E[n.id], "crossed a closed regional passage")
  end
  if n.block then
   local expected = assert(n.block)
   assert_text(send("cards", n.command), expected)
   assert(not E[n.state], n.object .. ": wrong order changed story state")
   adversarial = adversarial + 1
  end
  for _, edge in ipairs(n.exits) do
   if edge[3] then
    for _, card in ipairs(E.COMPANION_QUERY().choices) do assert(card.command ~= edge[1], "closed way offered") end
    assert_text(send("typed", edge[1]), "connecting way is still closed")
    assert(E.HERE == E[n.id], "crossed closed way")
    adversarial = adversarial + 1
   end
  end
 end
 for i, n in ipairs(region) do
  route(n.id, "cards")
  assert_text(send("typed", "look"), n.anchor)
  assert_text(send("typed", "examine " .. n.object), n.inspect)
  assert_text(send("cards", "examine " .. n.object), n.inspect)
  if n.id == "EBB_SLIP_1" then
   assert_text(send("typed", "turn launch drum"), n.result)
  else
   assert_text(send(i % 2 == 0 and "typed" or "cards", n.command), n.result)
  end
  assert(E[n.state], "missing interaction state: " .. n.object)
  assert_text(send("cards", n.command), n.repeat_text)
  assert(E[n.state] and E.HERE == E[n.id], "repeat resets state or changes room")
  if n.id == "EBB_SLIP_1" then
   assert_text(send("typed", "turn launch drum"), n.repeat_text)
  elseif n.id == "EBB_AID_1" then
   assert(E.FSETQ(E.EBB_AID_1_FIX, E.OPENBIT))
   assert_text(send("typed", "close stoneware jar"), "You close")
   assert(not E.FSETQ(E.EBB_AID_1_FIX, E.OPENBIT) and E[n.state])
   send("cards", n.command)
   assert(E.FSETQ(E.EBB_AID_1_FIX, E.OPENBIT))
  elseif n.id == "EBB_SLIP_9" then
   send("cards", "take soaked button")
   assert(E.HELDQ(E.EBB_SLIP_9_FIX))
   assert_text(send("typed", "look"), "A round impression is all that is left")
   send("typed", "drop soaked button")
   assert(not E.HELDQ(E.EBB_SLIP_9_FIX))
   send("cards", "take soaked button")
   assert(E.HELDQ(E.EBB_SLIP_9_FIX))
  elseif n.id == "EBB_KEEP_9" then
   assert_text(send("cards", "compare soaked button with enameled nameplate"), "the small coat he still expected to mend")
   assert(E.EBB_KEEPSAKE_MATCHED)
  end
  props[n.object], traversed[n.id] = true, true
  if n.block then
   -- The gates are challenge, not deadline: an extra LOOK/inventory and a
   -- trip out and back can't reset a successfully authored response.
   local saved = os.tmpname()
   assert(E.SAVE(saved))
   E[n.state] = false
   assert(E.RESTORE(saved) and E[n.state])
   os.remove(saved)
  end
 end
 for _, n in ipairs(region) do
  route(n.id, "cards")
  local cross = crosslinks[n.id]
  if cross and E[cross[4]] then
   assert_text(send("typed", "look"), "An open passage")
   move("cards", cross[1], cross[2])
   move("typed", cross[3], n.id)
   crossed[cross[4]] = true
  end
  for _, edge in ipairs(n.exits) do
   if nodes[edge[2]] then
    if edge[3] then assert(E[edge[3]], "solved route did not release shortcut") end
    move("cards", edge[1], edge[2])
    local back
    for _, e in ipairs(nodes[edge[2]].exits) do if e[2] == n.id then back = e[1] end end
    move("typed", assert(back), n.id)
    doors = doors + 1
   end
  end
 end
 route(region[1].id, "cards")
 for _, edge in ipairs(region[1].exits) do
  if edge[2] == region.base then move("cards", edge[1], region.base) end
 end
 if ix == 3 then
  assert_text(send("cards", "give soaked button to kit"), "It won't make the coat any heavier now")
  assert(E.EBB_KEEPSAKE_GIVEN and E.HELDQ(E.EBB_SLIP_9_FIX))
 end
end
local function old_detail(cmd, phrase)
 assert_text(send("typed", cmd), phrase)
 props[cmd] = true
end
-- Opt in to some original purpose-built affordances as well as the annexes.
-- These are assertions on prose, not counts of merely declared objects.
move("typed", "west", "LANTERN")
old_detail("examine signal lens", "signal lens")
old_detail("listen to shutter", "wind")
move("typed", "down", "LANTERN_LANDING")
old_detail("touch water", "water")
old_detail("examine ladder", "ladder")
move("typed", "south", "HALL")
old_detail("sit on bench", "left room")
old_detail("examine broken pane", "pane")
move("typed", "west", "KITCHEN")
old_detail("open iron range", "ash")
move("typed", "east", "HALL")
move("typed", "north", "LANTERN_LANDING")
move("typed", "up", "LANTERN")
move("typed", "east", "GALLERY")

local function tally(t)
 local n = 0
 for _ in pairs(t) do n = n + 1 end
 return n
end
assert(tally(traversed) == 63 and tally(props) >= 70)
assert(adversarial >= 22 and doors == 126 and tally(crossed) == 2)
for _, c in ipairs(conclude) do
 local s = send("cards", c[1])
 if c[2] then assert_text(s, c[2]) end
end
assert(run.finishes == 1 and not run:running(), "the side routes broke the old ending")
print(("%s: %d new rooms, %d bespoke object interactions exercised, %d reversed edges, %d adversarial checks and a companion ending")
 :format(MODULE, tally(traversed), tally(props), doors, adversarial))
