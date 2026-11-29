local Walk = require("tests.story_walk")
local MODULE = "books.the-midnight-ledger.the-midnight-ledger"

local regions = {
 {base="VESTIBULE", enter="west",
  transit={},
  {id="LDG_QUAY_1", state="LDG_QUAY_1_USED", object="folded tariff", command="open folded tariff",
   anchor="The air in the ferry arcade tastes", inspect="The outside lists passenger fares. A staff",
   result="The staff rate is nil before dawn.", repeat_text="The small print is still open at",
   exits={{"west", "LDG_QUAY_2"}, {"east", "VESTIBULE"}}},
  {id="LDG_QUAY_2", state="LDG_QUAY_2_USED", object="dispatch groove", command="search dispatch groove",
   anchor="The cobbled ramp has one clean dispatch", inspect="The groove turns outward toward the holding",
   result="The groove ends at dry dust, not", repeat_text="The dust still breaks in the same",
   exits={{"east", "LDG_QUAY_1"}, {"down", "LDG_QUAY_3"}, {"north", "LDG_QUAY_5"}}},
  {id="LDG_QUAY_3", state="LDG_QUAY_3_USED", object="numbered mooring", command="rub numbered mooring",
   anchor="A numbered mooring stands before the last", inspect="The freight schedules use a different nine:",
   result="Someone has whitewashed the number since the", repeat_text="The edge of the whitewash is sharp",
   exits={{"up", "LDG_QUAY_2"}, {"south", "LDG_QUAY_4"}}},
  {id="LDG_QUAY_4", state="LDG_QUAY_4_USED", object="inspection flag", command="pull inspection flag",
   anchor="A furled inspection flag is kept under", inspect="The flag hangs white end out for",
   result="The loose linen shows the white end", repeat_text="The flag rests ready for the usual",
   exits={{"north", "LDG_QUAY_3"}, {"west", "LDG_QUAY_9", "LDG_QUAY_8_USED"}}},
  {id="LDG_QUAY_5", state="LDG_QUAY_5_USED", object="crane clutch", command="pull crane clutch",
   anchor="The crane clutch holds under a dusty", inspect="The clutch has two stops: a crate",
   result="The clutch clicks once on hand-carry, twice", repeat_text="You leave it in the inspection notch,",
   block="Follow the dispatch groove down the cobbled",
   exits={{"south", "LDG_QUAY_2"}, {"west", "LDG_QUAY_6"}}},
  {id="LDG_QUAY_6", state="LDG_QUAY_6_USED", object="tide pin", command="turn tide pin",
   anchor="On a dry peg under the stair,", inspect="The pin is tagged for use after",
   result="The pin shows the time band for", repeat_text="You leave the stamped side facing out.",
   exits={{"east", "LDG_QUAY_5"}, {"south", "LDG_QUAY_7"}}},
  {id="LDG_QUAY_7", state="LDG_QUAY_7_USED", object="oilskin curtain", command="pull oilskin curtain",
   anchor="Three people could fit behind the frayed", inspect="The curtain hides the space behind the",
   result="You find a porter’s old testimony on", repeat_text="The testimony is terse and you leave",
   exits={{"north", "LDG_QUAY_6"}, {"west", "LDG_QUAY_8"}}},
  {id="LDG_QUAY_8", state="LDG_QUAY_8_USED", object="receipt clip", command="open receipt clip",
   anchor="A sprung receipt clip still clicks in", inspect="The clip holds one impression, not a",
   result="It has one blind notch in the", repeat_text="The notch makes more sense now that",
   block="Check both the inspection flag and the",
   exits={{"east", "LDG_QUAY_7"}, {"down", "LDG_QUAY_9"}}},
  {id="LDG_QUAY_9", state="LDG_QUAY_9_USED", object="worn turnplate", command="turn worn turnplate",
   anchor="Boots have made a wet crescent around", inspect="The plate governs public exit; the quay",
   result="You follow the crescent with your toe.", repeat_text="The plate closes under its own light",
   exits={{"up", "LDG_QUAY_8"}, {"east", "LDG_QUAY_4", "LDG_QUAY_8_USED"}}},
 },
 {base="CLOAKROOM", enter="east",
  transit={{"east", "CLOAKROOM"}},
  {id="LDG_CREW_1", state="LDG_CREW_1_USED", object="darning hoop", command="touch darning hoop",
   anchor="The drying room smells of soap except", inspect="The cloth is marked for a split",
   result="The stitch on the seam matches the", repeat_text="Dry wool warms faster than your fingers.",
   exits={{"east", "LDG_CREW_2"}, {"west", "CLOAKROOM"}}},
  {id="LDG_CREW_2", state="LDG_CREW_2_USED", object="wage card", command="turn wage card",
   anchor="A battered wage card stands in a", inspect="The front lists hours, not sums. The",
   result="“Held until signature” is stamped on the", repeat_text="You keep the stamped side visible.",
   exits={{"west", "LDG_CREW_1"}, {"down", "LDG_CREW_3"}, {"northeast", "LDG_CREW_9", "LDG_CREW_8_USED"}}},
  {id="LDG_CREW_3", state="LDG_CREW_3_USED", object="white chalk bar", command="rub white chalk bar",
   anchor="There is a thin white chalk bar", inspect="The mark has fallen from the pocket",
   result="White powder comes away dry. Whoever handled", repeat_text="The mark wears away without leaving colour.",
   exits={{"up", "LDG_CREW_2"}, {"east", "LDG_CREW_4"}}},
  {id="LDG_CREW_4", state="LDG_CREW_4_USED", object="accordion shelf", command="open accordion shelf",
   anchor="One accordion shelf spreads the width of", inspect="There are stable folds for the people",
   result="The blank fold was for relief workers,", repeat_text="The folds hold their places without your",
   exits={{"west", "LDG_CREW_3"}, {"north", "LDG_CREW_5"}}},
  {id="LDG_CREW_5", state="LDG_CREW_5_USED", object="enamel lid", command="open enamel lid",
   anchor="The enamel lid trembles whenever someone comes", inspect="The small handle was fitted that evening",
   result="You tip the enamel lid upright. Inside", repeat_text="The water stays still.",
   exits={{"south", "LDG_CREW_4"}, {"up", "LDG_CREW_6"}}},
  {id="LDG_CREW_6", state="LDG_CREW_6_USED", object="loose bootplate", command="knock on loose bootplate",
   anchor="A loose bootplate keeps up a knock", inspect="A spot of graphite under the plate",
   result="The reply is hollow, one step ahead", repeat_text="You let the slow knock become part",
   exits={{"down", "LDG_CREW_5"}, {"east", "LDG_CREW_7"}}},
  {id="LDG_CREW_7", state="LDG_CREW_7_USED", object="overtime wheel", command="turn overtime wheel",
   anchor="The overtime wheel advances a click when", inspect="It is not a clock. It indexes",
   result="The wheel brings up six withheld hours.", repeat_text="Six hours are still showing on the",
   block="The wheel indexes the active face of",
   exits={{"west", "LDG_CREW_6"}, {"south", "LDG_CREW_8"}}},
  {id="LDG_CREW_8", state="LDG_CREW_8_USED", object="union tube", command="open union tube",
   anchor="A dull tin union tube protrudes from", inspect="The staff could send a wages appeal",
   result="Someone has left a blank appeal for", repeat_text="The appeal shows the amount held, not",
   block="There is no useful appeal without the",
   exits={{"north", "LDG_CREW_7"}, {"up", "LDG_CREW_9"}}},
  {id="LDG_CREW_9", state="LDG_CREW_9_USED", object="wooden whistle", command="listen to wooden whistle",
   anchor="A wooden whistle sits on the top", inspect="It cannot call a ship; it calls",
   result="The rain across the mouthpiece makes a", repeat_text="You hear it again when you turn",
   exits={{"down", "LDG_CREW_8"}, {"southwest", "LDG_CREW_2", "LDG_CREW_8_USED"}}},
 },
 {base="SCALEHOUSE", enter="west",
  transit={{"west", "VESTIBULE"}, {"north", "CHAMBER"}, {"west", "SCALEHOUSE"}},
  {id="LDG_PULSE_1", state="LDG_PULSE_1_USED", object="pendulum catch", command="pull pendulum catch",
   anchor="A spring catch shines on a pendulum", inspect="The workshop catches the local pendulum for",
   result="The pendulum swings half a beat, then", repeat_text="The pendulum has gone quiet again.",
   exits={{"west", "LDG_PULSE_2"}, {"east", "SCALEHOUSE"}}},
  {id="LDG_PULSE_2", state="LDG_PULSE_2_USED", object="minute socket", command="touch minute socket",
   anchor="A square minute socket is clamped loose", inspect="It fits the missing hand on the",
   result="There is no bruise from a screw.", repeat_text="There is still no mark of the",
   exits={{"east", "LDG_PULSE_1"}, {"north", "LDG_PULSE_3"}, {"up", "LDG_PULSE_4"}}},
  {id="LDG_PULSE_3", state="LDG_PULSE_3_USED", object="amber rotor", command="wind amber rotor",
   anchor="The amber rotor creeps in well-governed quarter", inspect="A wound governor brings a small irregular",
   result="The little red brush settles into an", repeat_text="The rotor seems to have found its",
   exits={{"south", "LDG_PULSE_2"}, {"west", "LDG_PULSE_5"}}},
  {id="LDG_PULSE_4", state="LDG_PULSE_4_USED", object="tone striker", command="listen to tone striker",
   anchor="On a loose length of pipe, a", inspect="The striker reports the regulator tone. It",
   result="You count three equal gaps, and then", repeat_text="The pulse arrives every minute.",
   block="The striker isn't charged yet. Wind the",
   exits={{"down", "LDG_PULSE_2"}, {"north", "LDG_PULSE_9", "LDG_PULSE_7_USED"}}},
  {id="LDG_PULSE_5", state="LDG_PULSE_5_USED", object="printer comb", command="push printer comb",
   anchor="The printer comb is balanced on one", inspect="One tooth leaves a double notch. It",
   result="You press the comb into soft black", repeat_text="The copied double notch can be read",
   block="Listen for an actual pulse at the",
   exits={{"east", "LDG_PULSE_3"}, {"down", "LDG_PULSE_6"}}},
  {id="LDG_PULSE_6", state="LDG_PULSE_6_USED", object="moss gasket", command="touch moss gasket",
   anchor="A green flange has been sealed with", inspect="The gasket keeps the tone cable away",
   result="The moss is wet at the top", repeat_text="It is wet precisely where it should",
   exits={{"up", "LDG_PULSE_5"}, {"north", "LDG_PULSE_7"}}},
  {id="LDG_PULSE_7", state="LDG_PULSE_7_USED", object="punched tape", command="search punched tape",
   anchor="Punched tape runs down the landing and", inspect="The holes repeat in a six-position band.",
   result="The band brackets 11:57 and 12:03. There", repeat_text="The band has no splice in it.",
   block="Compare the double mark from the printer",
   exits={{"south", "LDG_PULSE_6"}, {"west", "LDG_PULSE_8"}}},
  {id="LDG_PULSE_8", state="LDG_PULSE_8_USED", object="stop dial", command="turn stop dial",
   anchor="The stop dial sits behind soundproof felt", inspect="One scale is for pulses; the lower",
   result="Six marks turn under one resting hand.", repeat_text="The testing dial stays fixed at the",
   exits={{"east", "LDG_PULSE_7"}, {"up", "LDG_PULSE_9"}}},
  {id="LDG_PULSE_9", state="LDG_PULSE_9_USED", object="calibrated slide", command="push calibrated slide",
   anchor="A calibrated slide cants toward a light", inspect="The slide holds the accepted standard. The",
   result="You set the pulse test beside both", repeat_text="The comparison remains in the proof window",
   block="Line up the punched tape against the",
   exits={{"down", "LDG_PULSE_8"}, {"south", "LDG_PULSE_4", "LDG_PULSE_7_USED"}}},
 },
 {base="RECORDS", enter="east",
  transit={{"east", "CHAMBER"}, {"east", "RECORDS"}},
  {id="LDG_FILE_1", state="LDG_FILE_1_USED", object="lockbox docket", command="read lockbox docket",
   anchor="A lockbox docket presses a dry rectangle", inspect="The docket assigns one box to a",
   result="Venn's predecessor numbered the copy separately so", repeat_text="The two numbers are distinct, as they",
   exits={{"east", "LDG_FILE_2"}, {"west", "RECORDS"}}},
  {id="LDG_FILE_2", state="LDG_FILE_2_USED", object="double carbon", command="turn double carbon",
   anchor="The copying seat is rubbed smooth where", inspect="Two faces of the same carbon bear",
   result="“Assessor” is on the request side, not", repeat_text="The request side stays face up.",
   exits={{"west", "LDG_FILE_1"}, {"south", "LDG_FILE_3"}, {"north", "LDG_FILE_9", "LDG_FILE_6_USED"}}},
  {id="LDG_FILE_3", state="LDG_FILE_3_USED", object="shutters clause", command="read shutters clause",
   anchor="A clause is rolled into a narrow", inspect="Under the public finding there is one",
   result="You find the line that makes a", repeat_text="There is nothing in the clause that",
   exits={{"north", "LDG_FILE_2"}, {"east", "LDG_FILE_4"}}},
  {id="LDG_FILE_4", state="LDG_FILE_4_USED", object="vent grille", command="open vent grille",
   anchor="A copper grille angles air toward papers", inspect="The grille lets an unauthenticated note fall",
   result="The bottom hook holds an unsigned allegation.", repeat_text="The anonymous note is still outside the",
   exits={{"west", "LDG_FILE_3"}, {"up", "LDG_FILE_5"}}},
  {id="LDG_FILE_5", state="LDG_FILE_5_USED", object="fine red tie", command="pull fine red tie",
   anchor="A red tie lies untied exactly wide", inspect="Rebinding will mark a correction as addendum",
   result="You pull the two ends together without", repeat_text="The knot is on the addendum, leaving",
   block="Check the double carbon before tying a",
   exits={{"down", "LDG_FILE_4"}, {"northeast", "LDG_FILE_6"}}},
  {id="LDG_FILE_6", state="LDG_FILE_6_USED", object="clasp die", command="press clasp die",
   anchor="The bronze clasp die has a polished", inspect="A public copy is made with the",
   result="You stamp the correction separately. Anyone reading", repeat_text="The marks stand beside each other without",
   block="Tie the correction to the proper copy",
   exits={{"southwest", "LDG_FILE_5"}, {"down", "LDG_FILE_7"}}},
  {id="LDG_FILE_7", state="LDG_FILE_7_USED", object="cabinet tally", command="rub cabinet tally",
   anchor="Four private ticks on the cabinet tally", inspect="The cabinet supplies a duplicate for those",
   result="A fifth tick shows through in graphite.", repeat_text="The graphite is just sharp enough to",
   exits={{"up", "LDG_FILE_6"}, {"north", "LDG_FILE_8"}}},
  {id="LDG_FILE_8", state="LDG_FILE_8_USED", object="empty name line", command="touch empty name line",
   anchor="A blank line runs through the faded", inspect="The strip is only for an exhibited",
   result="The bench is cold enough that you", repeat_text="The unfinished line helps you remember not",
   exits={{"south", "LDG_FILE_7"}, {"west", "LDG_FILE_9"}}},
  {id="LDG_FILE_9", state="LDG_FILE_9_USED", object="posted addendum", command="read posted addendum",
   anchor="The posted addendum has a small unlaced", inspect="The addendum records who filed a correction",
   result="There is room to report that someone", repeat_text="The extra matter will not be confused",
   block="A legitimate correction needs an authenticated entry,",
   exits={{"east", "LDG_FILE_8"}, {"south", "LDG_FILE_2", "LDG_FILE_6_USED"}}},
 },
 {base="CAGE", enter="north",
  transit={{"north", "CAGE"}},
  {id="LDG_PACK_1", state="LDG_PACK_1_USED", object="fluted template", command="turn fluted template",
   anchor="A fluted hinge template quivers on a", inspect="The long edge matches the assay hinge,",
   result="The template lies against the grain without", repeat_text="The template still fits along the hinge",
   exits={{"north", "LDG_PACK_2"}, {"south", "CAGE"}}},
  {id="LDG_PACK_2", state="LDG_PACK_2_USED", object="orange oilpot", command="open orange oilpot",
   anchor="The orange oilpot carries a sharp smell", inspect="A bottle of citrus oil was used",
   result="The sharper smell is exactly what hung", repeat_text="The open pot is still too sharp",
   exits={{"south", "LDG_PACK_1"}, {"north", "LDG_PACK_3"}}},
  {id="LDG_PACK_3", state="LDG_PACK_3_USED", object="wooden backing", command="press wooden backing",
   anchor="A block of wooden backing sits under", inspect="The backing keeps the chalk on the",
   result="Pressure raises the assay edge but doesn't", repeat_text="The two ends remain independently supported.",
   block="See which way the fluted template fits",
   exits={{"south", "LDG_PACK_2"}, {"west", "LDG_PACK_4"}, {"northeast", "LDG_PACK_9", "LDG_PACK_6_USED"}}},
  {id="LDG_PACK_4", state="LDG_PACK_4_USED", object="pressed rosette", command="touch pressed rosette",
   anchor="The yellow rosette is crisp at one", inspect="An assay stamp would return to the",
   result="The shallow edge is warm enough to", repeat_text="You leave no print of your own",
   exits={{"east", "LDG_PACK_3"}, {"up", "LDG_PACK_5"}}},
  {id="LDG_PACK_5", state="LDG_PACK_5_USED", object="felt stretcher", command="pull felt stretcher",
   anchor="A felt stretcher keeps a square of", inspect="Four brass corners have already been cut",
   result="The long shape stays true while the", repeat_text="The missing corners are cut clean rather",
   exits={{"down", "LDG_PACK_4"}, {"northeast", "LDG_PACK_6"}}},
  {id="LDG_PACK_6", state="LDG_PACK_6_USED", object="trial board", command="push trial board",
   anchor="At the testing table, a chalk trial", inspect="The two samples let someone examine the",
   result="You make a clean trial on the", repeat_text="The trial traces have not bled into",
   block="Check the oilpot and fit the parcel",
   exits={{"southwest", "LDG_PACK_5"}, {"east", "LDG_PACK_7"}}},
  {id="LDG_PACK_7", state="LDG_PACK_7_USED", object="packing strap", command="pull packing strap",
   anchor="A packing strap holds a door open", inspect="The canvas is fulled smooth along the",
   result="The underside still has clean yarn. Eleven", repeat_text="The old strap returns to its notch.",
   exits={{"west", "LDG_PACK_6"}, {"up", "LDG_PACK_8"}}},
  {id="LDG_PACK_8", state="LDG_PACK_8_USED", object="brass profile", command="turn brass profile",
   anchor="A narrow brass profile places a shadow", inspect="The light makes the shadow for one",
   result="The astrolabe would fit with its ring", repeat_text="The profile has a curved edge that",
   block="Find out how the felt tray collapses",
   exits={{"down", "LDG_PACK_7"}, {"east", "LDG_PACK_9"}}},
  {id="LDG_PACK_9", state="LDG_PACK_9_USED", object="dented practice latch", command="pull dented practice latch",
   anchor="The dented practice latch is the farthest", inspect="Someone cast it deliberately without a lock",
   result="With the trial board laid out in", repeat_text="The free latch has proved the possible",
   block="Do the chalk trial before treating a",
   exits={{"west", "LDG_PACK_8"}, {"southwest", "LDG_PACK_3", "LDG_PACK_6_USED"}}},
 },
 {base="REGISTRY", enter="north",
  transit={{"south", "RECORDS"}, {"west", "CHAMBER"}, {"north", "REGISTRY"}},
  {id="LDG_BID_1", state="LDG_BID_1_USED", object="copper reservation", command="read copper reservation",
   anchor="A copper reservation tag is clipped beneath", inspect="Reservations for Lots 8 and 10 stand",
   result="Lot 9 was pledged for a future", repeat_text="The open line remains a line for",
   exits={{"north", "LDG_BID_2"}, {"south", "REGISTRY"}}},
  {id="LDG_BID_2", state="LDG_BID_2_USED", object="blue opera glasses", command="open blue opera glasses",
   anchor="The blue enamel opera glasses are resting", inspect="The glasses only face the gallery. They",
   result="The halves swing out but point at", repeat_text="You let the glasses rest open, aimed",
   exits={{"south", "LDG_BID_1"}, {"west", "LDG_BID_3"}}},
  {id="LDG_BID_3", state="LDG_BID_3_USED", object="viewing screen", command="pull viewing screen",
   anchor="A pleated viewing screen lets rain shadows", inspect="The panel folds inward so an assessor",
   result="The confirmation space is screened from every", repeat_text="The pleats keep the confirmation desk out",
   exits={{"east", "LDG_BID_2"}, {"up", "LDG_BID_4"}}},
  {id="LDG_BID_4", state="LDG_BID_4_USED", object="paper rostrum", command="unfold paper rostrum",
   anchor="A folded paper rostrum has a square", inspect="You can place a brass instrument here",
   result="There is a pencilled promise under the", repeat_text="The promise is small enough to hide",
   exits={{"down", "LDG_BID_3"}, {"north", "LDG_BID_5"}, {"southwest", "LDG_BID_9", "LDG_BID_7_USED"}}},
  {id="LDG_BID_5", state="LDG_BID_5_USED", object="blue guarantee", command="read blue guarantee",
   anchor="A folded blue guarantee is inside the", inspect="A guarantee names the people who owe",
   result="The receiving party was entitled to inspect", repeat_text="You keep the words “after payment” in",
   block="Read the reservation tag before treating a",
   exits={{"south", "LDG_BID_4"}, {"west", "LDG_BID_6"}}},
  {id="LDG_BID_6", state="LDG_BID_6_USED", object="calling slate", command="rub calling slate",
   anchor="The calling slate holds two columns. In", inspect="The columns record request and authority. A",
   result="The first chalk line shows the request", repeat_text="The empty column stays empty when you",
   exits={{"east", "LDG_BID_5"}, {"down", "LDG_BID_7"}, {"north", "LDG_BID_8"}}},
  {id="LDG_BID_7", state="LDG_BID_7_USED", object="silver clasp", command="open silver clasp",
   anchor="A little silver dealer's clasp joins two", inspect="The clasp opens from the lower end.",
   result="The earlier copy affords no early possession.", repeat_text="The two clauses can both be read",
   block="Check the date on the blue guarantee",
   exits={{"up", "LDG_BID_6"}}},
  {id="LDG_BID_8", state="LDG_BID_8_USED", object="dried brush", command="touch dried brush",
   anchor="The dried brush has been rinsed just", inspect="It is the size of a signature",
   result="It feels like stiff hair, not cloth.", repeat_text="The dried brush is not your source",
   exits={{"south", "LDG_BID_6"}, {"west", "LDG_BID_9"}}},
  {id="LDG_BID_9", state="LDG_BID_9_USED", object="muted schedule", command="read muted schedule",
   anchor="A muted schedule sits in a felt", inspect="It lists who had an advantageous motive.",
   result="You separate motive from custody in the", repeat_text="The question of motive now has its",
   block="Read both contract copies first. An advantageous",
   exits={{"east", "LDG_BID_8"}, {"northeast", "LDG_BID_4", "LDG_BID_7_USED"}}},
 },
 {base="REGISTRY", enter="east",
  transit={},
  {id="LDG_DAWN_1", state="LDG_DAWN_1_USED", object="morning bell rope", command="pull morning bell rope",
   anchor="Coarse rope snakes down into the morning", inspect="The rope calls one shift before dawn.",
   result="One side answers; nobody responds on the", repeat_text="The one reply dies up inside the",
   exits={{"east", "LDG_DAWN_2"}, {"west", "REGISTRY"}}},
  {id="LDG_DAWN_2", state="LDG_DAWN_2_USED", object="divided tray", command="search divided tray",
   anchor="A divided felt tray still keeps wet", inspect="A seam isolates objects in dispute from",
   result="The disputed cell is empty. This lot", repeat_text="Only the signed papers belong on the",
   block="Check which side of the concourse answers",
   exits={{"west", "LDG_DAWN_1"}, {"south", "LDG_DAWN_3"}, {"northeast", "LDG_DAWN_9", "LDG_DAWN_8_USED"}}},
  {id="LDG_DAWN_3", state="LDG_DAWN_3_USED", object="carrier band", command="read carrier band",
   anchor="Every carrier band is hung flat in", inspect="Listening to a porter doesn't establish that",
   result="Ives's mark is on the scale batch,", repeat_text="The linen is folded under the assigned",
   exits={{"north", "LDG_DAWN_2"}, {"up", "LDG_DAWN_4"}}},
  {id="LDG_DAWN_4", state="LDG_DAWN_4_USED", object="hooded lantern", command="open hooded lantern",
   anchor="A hooded outside lantern can reach the", inspect="There is a dry place to stand",
   result="You find a tiny shelter of reflected", repeat_text="You leave the lantern tilted halfway to",
   exits={{"down", "LDG_DAWN_3"}, {"east", "LDG_DAWN_5"}}},
  {id="LDG_DAWN_5", state="LDG_DAWN_5_USED", object="absent dispatch tag", command="rub absent dispatch tag",
   anchor="An empty place in the dispatch tag", inspect="The bright tag edge is for a",
   result="You trace the cutout. Nothing should happen", repeat_text="The unfilled place still means no acceptance.",
   block="Check the disputed cell of the felt",
   exits={{"west", "LDG_DAWN_4"}, {"south", "LDG_DAWN_6"}}},
  {id="LDG_DAWN_6", state="LDG_DAWN_6_USED", object="plain receipt book", command="read plain receipt book",
   anchor="A plain receipt book on a cord", inspect="The last completed column was entered before",
   result="The morning keeper has reserved a line", repeat_text="The return line waits for a real",
   exits={{"north", "LDG_DAWN_5"}, {"up", "LDG_DAWN_7"}}},
  {id="LDG_DAWN_7", state="LDG_DAWN_7_USED", object="tallow marker", command="touch tallow marker",
   anchor="A tallow marker prevents a coat lining", inspect="The wax is worn at the back",
   result="A row of fingertips has softened the", repeat_text="The wax turns matt in the cold",
   exits={{"down", "LDG_DAWN_6"}, {"west", "LDG_DAWN_8"}}},
  {id="LDG_DAWN_8", state="LDG_DAWN_8_USED", object="double catch", command="pull double catch",
   anchor="The double catch at the holding turn", inspect="Disputed tags and completed receipts go through",
   result="You open the return side without releasing", repeat_text="The return slot remains ready for a",
   block="Check the empty dispatch tag and the",
   exits={{"east", "LDG_DAWN_7"}, {"north", "LDG_DAWN_9"}}},
  {id="LDG_DAWN_9", state="LDG_DAWN_9_USED", object="dawn shutter", command="open dawn shutter",
   anchor="Cold light makes a line through the", inspect="The shutter separates the waiting hall from",
   result="Nobody calls for the lot. You return", repeat_text="The shutter holds half-open without putting anyone",
   exits={{"south", "LDG_DAWN_8"}, {"southwest", "LDG_DAWN_2", "LDG_DAWN_8_USED"}}},
 },
}
local conclude = {
 {"read shift register"},
 {"south"},
 {"west"},
 {"examine weigh scale"},
 {"east"},
 {"east"},
 {"read midnight ledger"},
 {"examine key cabinet"},
 {"north"},
 {"examine syndicate seal"},
 {"south"},
 {"west"},
 {"spin evidence panel"},
 {"spin ives tab", "finding unsigned"},
 {"spin orr tab", "public custody"},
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
 LDG_DAWN_9 = {"southeast", "LDG_PACK_9", "northwest", "LDG_DAWN_8_USED", "consignments"},
 LDG_PACK_9 = {"northwest", "LDG_DAWN_9", "southeast", "LDG_DAWN_8_USED", "consignments"},
 LDG_FILE_9 = {"northeast", "LDG_CREW_8", "southwest", "LDG_FILE_6_USED", "authenticated addendum"},
 LDG_CREW_8 = {"southwest", "LDG_FILE_9", "northeast", "LDG_FILE_6_USED", "authenticated addendum"},
}
for ix, region in ipairs(regions) do
 -- Each section reconnects through a real, previously playable address.
 for _, step in ipairs(region.transit) do move("typed", step[1], step[2]) end
 assert(E.HERE == E[region.base])
 local nodes = {}
 for _, n in ipairs(region) do nodes[n.id] = n end
 if ix == 4 then
  assert(E.LDG_IMPRESSION_MATCHED and E.LDG_IMPRESSION_FILED and E.HELDQ(E.LDG_PULSE_IMPRESSION))
 end
 local point = region[1].id
 move("cards", region.enter, point)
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
  if n.id == "LDG_QUAY_1" then
   assert_text(send("typed", "read folded tariff"), "Public crossing, fourpence")
   assert(not E[n.state], "reading the flap gave away its inside")
   assert_text(send("typed", "look under folded tariff"), n.result)
  else
   assert_text(send(i % 2 == 0 and "typed" or "cards", n.command), n.result)
  end
  assert(E[n.state], "missing interaction state: " .. n.object)
  assert_text(send("cards", n.command), n.repeat_text)
  assert(E[n.state] and E.HERE == E[n.id], "repeat resets state or changes room")
  if n.id == "LDG_QUAY_1" then
   assert(E.FSETQ(E.LDG_QUAY_1_FIX, E.OPENBIT))
   assert_text(send("typed", "close folded tariff"), "You close")
   assert(not E.FSETQ(E.LDG_QUAY_1_FIX, E.OPENBIT) and E[n.state])
   send("cards", n.command)
   assert(E.FSETQ(E.LDG_QUAY_1_FIX, E.OPENBIT))
  elseif n.id == "LDG_PULSE_7" then
   send("cards", "take pulse impression")
   assert(E.HELDQ(E.LDG_PULSE_IMPRESSION))
   assert_text(send("typed", "read pulse impression"), "Two double notches")
   send("typed", "drop pulse impression")
   assert(not E.HELDQ(E.LDG_PULSE_IMPRESSION))
   send("cards", "take pulse impression")
   assert(E.HELDQ(E.LDG_PULSE_IMPRESSION))
   assert_text(send("typed", "compare pulse impression with punched tape"), "checked at the scale printer")
   assert(not E.LDG_IMPRESSION_MATCHED)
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
  move("typed", "east", "CHAMBER")
  assert_text(send("typed", "give pulse impression to clerk venn"), "I won't put in another untested clock")
  assert(not E.LDG_IMPRESSION_FILED)
  move("typed", "west", "SCALEHOUSE")
  assert_text(send("cards", "compare pulse impression with weigh scale"), "This corroborates the time")
  assert(E.LDG_IMPRESSION_MATCHED)
  move("typed", "east", "CHAMBER")
  assert_text(send("cards", "give pulse impression to clerk venn"), "independently authenticated interval")
  assert(E.LDG_IMPRESSION_FILED)
  move("typed", "west", "SCALEHOUSE")
 end
end
local function old_detail(cmd, phrase)
 assert_text(send("typed", cmd), phrase)
 props[cmd] = true
end
-- Original evidence and observed results are part of the interactive count.
old_detail("read shift register", "11:55")
old_detail("smell assessor orr", "oranges")
move("typed", "south", "CHAMBER")
old_detail("listen to clerk venn", "pen scratches")
move("typed", "west", "SCALEHOUSE")
old_detail("push weigh scale", "needle twitches")
old_detail("examine wall clock", "minute hand")
move("typed", "east", "CHAMBER")
move("typed", "east", "RECORDS")
old_detail("examine key cabinet", "smeared")
move("typed", "north", "CAGE")
old_detail("knock on transit crate", "hollow")
move("typed", "south", "RECORDS")
move("typed", "west", "CHAMBER")
move("typed", "north", "REGISTRY")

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
