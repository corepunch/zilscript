
-- Real parser traversal, action-specific responses, gates, persistence and old ending.
local Walk = require("tests.story_walk")
local module = "books.borrowed-tomorrows.borrowed-tomorrows"
local w = Walk.new(module)

local edges, rooms, puzzles, shortcuts, final, finalText, coda = {
  ["LENDING"] = {{"east", "FOLDING"}, {"north", "BASIN"}, {"west", "BT-WITNESS-PORCH"}, {"down", "BT-FLOUR-STAIR"}},
  ["FOLDING"] = {{"west", "LENDING"}, {"north", "TERRACE"}, {"east", "BT-SECOND-FLOOR"}, {"south", "BT-SCRAP-STEPS"}},
  ["BASIN"] = {{"south", "LENDING"}, {"east", "TERRACE"}, {"north", "BT-WATER-STAIR"}},
  ["TERRACE"] = {{"south", "FOLDING"}, {"west", "BASIN"}, {"east", "BT-MOON-TURN"}},
  ["BT-WITNESS-PORCH"] = {{"south", "BT-COPYING-ALCOVE"}, {"west", "BT-PETITION-NICHE"}, {"east", "LENDING"}},
  ["BT-COPYING-ALCOVE"] = {{"north", "BT-WITNESS-PORCH"}, {"south", "BT-SCRIBES-STEP"}, {"west", "BT-WITNESS-RAIL"}},
  ["BT-SCRIBES-STEP"] = {{"north", "BT-COPYING-ALCOVE"}, {"south", "BT-INDEX-BRIDGE"}, {"west", "BT-PAGE-TURN"}},
  ["BT-INDEX-BRIDGE"] = {{"north", "BT-SCRIBES-STEP"}, {"west", "BT-APPEALS-SEAT"}},
  ["BT-PETITION-NICHE"] = {{"east", "BT-WITNESS-PORCH"}, {"south", "BT-WITNESS-RAIL"}, {"west", "BT-SEAL-PASSAGE"}},
  ["BT-WITNESS-RAIL"] = {{"east", "BT-COPYING-ALCOVE"}, {"north", "BT-PETITION-NICHE"}, {"south", "BT-PAGE-TURN"}, {"west", "BT-WITNESS-DESK"}},
  ["BT-PAGE-TURN"] = {{"east", "BT-SCRIBES-STEP"}, {"north", "BT-WITNESS-RAIL"}, {"south", "BT-APPEALS-SEAT"}, {"west", "BT-SEAL-LANDING"}},
  ["BT-APPEALS-SEAT"] = {{"east", "BT-INDEX-BRIDGE"}, {"north", "BT-PAGE-TURN"}},
  ["BT-SEAL-PASSAGE"] = {{"east", "BT-PETITION-NICHE"}, {"south", "BT-WITNESS-DESK"}},
  ["BT-WITNESS-DESK"] = {{"east", "BT-WITNESS-RAIL"}, {"north", "BT-SEAL-PASSAGE"}, {"south", "BT-SEAL-LANDING"}},
  ["BT-SEAL-LANDING"] = {{"east", "BT-PAGE-TURN"}, {"north", "BT-WITNESS-DESK"}},
  ["BT-FLOUR-STAIR"] = {{"east", "BT-DOUGH-ROOM"}, {"south", "BT-EMBER-SHELF"}, {"up", "LENDING"}},
  ["BT-DOUGH-ROOM"] = {{"west", "BT-FLOUR-STAIR"}, {"east", "BT-TILE-LOCKER"}, {"south", "BT-LOAF-WALK"}},
  ["BT-EMBER-SHELF"] = {{"north", "BT-FLOUR-STAIR"}, {"east", "BT-LOAF-WALK"}, {"south", "BT-OVERBURNT-OVEN"}},
  ["BT-TILE-LOCKER"] = {{"west", "BT-DOUGH-ROOM"}, {"south", "BT-PROOF-LANDING"}},
  ["BT-LOAF-WALK"] = {{"north", "BT-DOUGH-ROOM"}, {"west", "BT-EMBER-SHELF"}, {"east", "BT-PROOF-LANDING"}, {"south", "BT-COMMON-OVEN"}},
  ["BT-OVERBURNT-OVEN"] = {{"north", "BT-EMBER-SHELF"}, {"east", "BT-COMMON-OVEN"}},
  ["BT-PROOF-LANDING"] = {{"north", "BT-TILE-LOCKER"}, {"west", "BT-LOAF-WALK"}, {"south", "BT-OVEN-LEDGER"}, {"east", "BT-BREAD-COURT"}},
  ["BT-COMMON-OVEN"] = {{"north", "BT-LOAF-WALK"}, {"west", "BT-OVERBURNT-OVEN"}, {"east", "BT-OVEN-LEDGER"}},
  ["BT-OVEN-LEDGER"] = {{"north", "BT-PROOF-LANDING"}, {"west", "BT-COMMON-OVEN"}, {"east", "BT-PANNING-WINDOW"}},
  ["BT-PANNING-WINDOW"] = {{"west", "BT-OVEN-LEDGER"}, {"north", "BT-BREAD-COURT"}},
  ["BT-BREAD-COURT"] = {{"south", "BT-PANNING-WINDOW"}, {"west", "BT-PROOF-LANDING"}},
  ["BT-WATER-STAIR"] = {{"east", "BT-STRAINER-COURT"}, {"south", "BASIN"}},
  ["BT-STRAINER-COURT"] = {{"west", "BT-WATER-STAIR"}, {"east", "BT-GREENHOUSE-FOLD"}, {"south", "BT-SEED-KITCHEN"}},
  ["BT-GREENHOUSE-FOLD"] = {{"west", "BT-STRAINER-COURT"}, {"east", "BT-FIRST-PLOT"}},
  ["BT-FIRST-PLOT"] = {{"west", "BT-GREENHOUSE-FOLD"}, {"south", "BT-VALVE-STEP"}},
  ["BT-VALVE-STEP"] = {{"north", "BT-FIRST-PLOT"}, {"west", "BT-TAILRACE"}},
  ["BT-TAILRACE"] = {{"east", "BT-VALVE-STEP"}, {"west", "BT-SEED-KITCHEN"}},
  ["BT-SEED-KITCHEN"] = {{"east", "BT-TAILRACE"}, {"north", "BT-STRAINER-COURT"}, {"south", "BT-PARALLEL-RILL"}},
  ["BT-PARALLEL-RILL"] = {{"north", "BT-SEED-KITCHEN"}, {"west", "BT-NETTLE-WALK"}, {"south", "BT-ROOF-OUTLET"}},
  ["BT-NETTLE-WALK"] = {{"east", "BT-PARALLEL-RILL"}, {"south", "BT-RAIN-SHELF"}},
  ["BT-RAIN-SHELF"] = {{"north", "BT-NETTLE-WALK"}, {"east", "BT-ROOF-OUTLET"}},
  ["BT-ROOF-OUTLET"] = {{"west", "BT-RAIN-SHELF"}, {"north", "BT-PARALLEL-RILL"}},
  ["BT-SECOND-FLOOR"] = {{"south", "BT-HALF-LANDING"}, {"east", "BT-WEIGHT-STAIR"}, {"west", "FOLDING"}},
  ["BT-HALF-LANDING"] = {{"north", "BT-SECOND-FLOOR"}, {"south", "BT-WEIGH-BEAM"}, {"east", "BT-SLOW-SEAT"}},
  ["BT-WEIGHT-STAIR"] = {{"west", "BT-SECOND-FLOOR"}, {"south", "BT-SLOW-SEAT"}},
  ["BT-WEIGH-BEAM"] = {{"north", "BT-HALF-LANDING"}, {"east", "BT-KEY-SHELF"}},
  ["BT-SLOW-SEAT"] = {{"west", "BT-HALF-LANDING"}, {"north", "BT-WEIGHT-STAIR"}, {"south", "BT-KEY-SHELF"}, {"east", "BT-PRACTICE-FACE"}},
  ["BT-KEY-SHELF"] = {{"west", "BT-WEIGH-BEAM"}, {"north", "BT-SLOW-SEAT"}, {"south", "BT-MINUTE-FRAME"}, {"east", "BT-DAY-DRUM"}},
  ["BT-PRACTICE-FACE"] = {{"west", "BT-SLOW-SEAT"}, {"south", "BT-DAY-DRUM"}},
  ["BT-MINUTE-FRAME"] = {{"north", "BT-KEY-SHELF"}, {"east", "BT-WIND-ROOM"}},
  ["BT-DAY-DRUM"] = {{"west", "BT-KEY-SHELF"}, {"north", "BT-PRACTICE-FACE"}, {"south", "BT-WIND-ROOM"}},
  ["BT-WIND-ROOM"] = {{"west", "BT-MINUTE-FRAME"}, {"north", "BT-DAY-DRUM"}, {"east", "BT-OPEN-DIALS"}},
  ["BT-OPEN-DIALS"] = {{"west", "BT-WIND-ROOM"}},
  ["BT-SCRAP-STEPS"] = {{"east", "BT-RAG-TABLE"}, {"north", "FOLDING"}},
  ["BT-RAG-TABLE"] = {{"west", "BT-SCRAP-STEPS"}, {"east", "BT-THREAD-ARCH"}, {"south", "BT-MENDERS-SEAT"}},
  ["BT-THREAD-ARCH"] = {{"west", "BT-RAG-TABLE"}, {"south", "BT-PASTE-CORNER"}},
  ["BT-PASTE-CORNER"] = {{"north", "BT-THREAD-ARCH"}, {"east", "BT-NARROW-PRESS"}, {"south", "BT-MAP-DARN"}},
  ["BT-NARROW-PRESS"] = {{"west", "BT-PASTE-CORNER"}, {"south", "BT-DARNING-BAY"}},
  ["BT-DARNING-BAY"] = {{"north", "BT-NARROW-PRESS"}, {"west", "BT-MAP-DARN"}},
  ["BT-MAP-DARN"] = {{"east", "BT-DARNING-BAY"}, {"north", "BT-PASTE-CORNER"}, {"west", "BT-YARN-TURN"}},
  ["BT-YARN-TURN"] = {{"east", "BT-MAP-DARN"}, {"north", "BT-MENDERS-SEAT"}, {"west", "BT-CABINET-LEDGE"}},
  ["BT-MENDERS-SEAT"] = {{"south", "BT-YARN-TURN"}, {"west", "BT-LAST-SEAM"}, {"north", "BT-RAG-TABLE"}},
  ["BT-LAST-SEAM"] = {{"east", "BT-MENDERS-SEAT"}, {"south", "BT-CABINET-LEDGE"}},
  ["BT-CABINET-LEDGE"] = {{"north", "BT-LAST-SEAM"}, {"east", "BT-YARN-TURN"}},
  ["BT-MOON-TURN"] = {{"south", "BT-ROOF-SHELTER"}, {"west", "TERRACE"}},
  ["BT-ROOF-SHELTER"] = {{"north", "BT-MOON-TURN"}, {"east", "BT-HIGH-VENT"}, {"south", "BT-PARAPET-CORNER"}},
  ["BT-HIGH-VENT"] = {{"west", "BT-ROOF-SHELTER"}, {"east", "BT-DUSK-WATCH"}},
  ["BT-DUSK-WATCH"] = {{"west", "BT-HIGH-VENT"}, {"south", "BT-BELL-WALK"}},
  ["BT-BELL-WALK"] = {{"north", "BT-DUSK-WATCH"}, {"west", "BT-GUARD-COT"}, {"south", "BT-STORY-WALL"}},
  ["BT-GUARD-COT"] = {{"east", "BT-BELL-WALK"}, {"west", "BT-PARAPET-CORNER"}},
  ["BT-PARAPET-CORNER"] = {{"east", "BT-GUARD-COT"}, {"north", "BT-ROOF-SHELTER"}, {"south", "BT-WHOLE-SKY-COURT"}},
  ["BT-WHOLE-SKY-COURT"] = {{"north", "BT-PARAPET-CORNER"}, {"east", "BT-STAR-SHELF"}},
  ["BT-STAR-SHELF"] = {{"west", "BT-WHOLE-SKY-COURT"}, {"east", "BT-STORY-WALL"}},
  ["BT-STORY-WALL"] = {{"west", "BT-STAR-SHELF"}, {"north", "BT-BELL-WALK"}, {"south", "BT-LAST-LEDGE"}},
  ["BT-LAST-LEDGE"] = {{"north", "BT-STORY-WALL"}}
},
{
  {"BT-WITNESS-PORCH", "Witness Porch", "name rack", "Name tags fill the rack except at the bottom, where ", "search", "Three slits along the bottom were never labelled", false},
  {"BT-COPYING-ALCOVE", "Copying Alcove", "carbon book", "The spine reads LOAN COPIES, NOT BORROWER COPIES. So", "look under", "Underneath is the corner of a rejected copy. A l", false},
  {"BT-SCRIBES-STEP", "Scribes' Step", "short stool", "The feet have been cut down and made level by hand. ", "rub", "One rough edge still has bark on it. Someone cut", false},
  {"BT-INDEX-BRIDGE", "Index Bridge", "split index", "The left leaves list people by name. The right leave", "turn", "Turned together, BAKER lands beside FIRST OVEN, ", false},
  {"BT-PETITION-NICHE", "Petition Niche", "folded petition", "The paper has been folded and unfolded so often that", "read", "“I did not learn to write until this afternoon. ", false},
  {"BT-WITNESS-RAIL", "Witness Rail", "counting beads", "One bead is glass, all the rest clay. It is a stoppi", "push", "The beads push it along with them. There is alwa", false},
  {"BT-PAGE-TURN", "Page Turn", "hinged leafrest", "The narrow stop is polished. The wide stop has penci", "lower", "You lower the leafrest to the wide stop. It does", false},
  {"BT-APPEALS-SEAT", "Appeals Seat", "waiting cushion", "One piece has a knee patch. Another has a stitched l", "pat", "You pat the cushion flat. Something that feels l", false},
  {"BT-SEAL-PASSAGE", "Seal Passage", "uncut die", "Someone prepared this die for a name, then carefully", "listen to", "A tiny rattle comes from under it. The bail can ", false},
  {"BT-WITNESS-DESK", "Witness Desk", "blank stamp", "No letters remain in its face. A slack bail beneath ", "push", "The stamp makes a circle without a name; somebod", true},
  {"BT-SEAL-LANDING", "Seal Landing", "return placard", "Its painted arrow has been rubbed off and redrawn to", "read", "“You do not have to be first to be counted.” The", false},
  {"BT-FLOUR-STAIR", "Flour Stair", "flour rail", "The flour has collected on the warmer side of the ra", "rub", "You rub a little flour between your fingers. It ", false},
  {"BT-DOUGH-ROOM", "Dough Room", "rising bowl", "The bowl has three rings in it, each left by a diffe", "look in", "The lowest ring is barely above the bottom. A wh", false},
  {"BT-EMBER-SHELF", "Ember Shelf", "ember rake", "A flat hook at its tip will pull things toward you w", "pull", "The tines scratch the floor not far from the she", false},
  {"BT-TILE-LOCKER", "Tile Locker", "proof tile", "Two scratched marks on the rim distinguish the share", "knock on", "It answers with a high, clear note, like the las", false},
  {"BT-LOAF-WALK", "Loaf Walk", "loaf paddle", "Its lower edge is scorched and has been pared back t", "lift", "When you lift its handle the far end balances ag", false},
  {"BT-OVERBURNT-OVEN", "Overburnt Oven", "charred grate", "The middle is bowed, as if a single fire once worked", "knock on", "It sounds flat at the centre and bright at the c", false},
  {"BT-PROOF-LANDING", "Proof Landing", "hanging cloth", "There is a square darn in one corner and a whole sec", "smell", "It smells of yesterday's starter: sour first, th", false},
  {"BT-COMMON-OVEN", "Common Oven", "communal trivet", "The shallow square in it is shaped for the proof til", "touch", "It is nearly as warm at either edge as in the mi", false},
  {"BT-OVEN-LEDGER", "Oven Ledger", "heat register", "Its earliest column has one name per firing. Later r", "read", "“Set the proof tile on the communal trivet. If t", false},
  {"BT-PANNING-WINDOW", "Panning Window", "sift screen", "The mesh is finer where somebody repeatedly mended i", "knock on", "A small dust cloud falls onto the sill instead o", false},
  {"BT-BREAD-COURT", "Bread Court", "bread tray", "A knife mark stops at each sixth loaf. Nobody though", "search", "Below the tray is a shallow ledge for crumbs. Ev", false},
  {"BT-WATER-STAIR", "Water Stair", "wash gauge", "The bowl-shaped marks are lower here than they are o", "read", "“After water leaves the seed house, check it at ", false},
  {"BT-STRAINER-COURT", "Strainer Court", "seed sieve", "One hole is plugged with a twist of waxed thread. Th", "search", "The plug was sewn in from the back. Whoever did ", false},
  {"BT-GREENHOUSE-FOLD", "Greenhouse Fold", "frost board", "A shallow line made by a nail marks the height water", "rub", "The old line feels raised under your thumb. At t", false},
  {"BT-FIRST-PLOT", "First Plot", "seed drawer", "A quilt of little dividers separates beans so simila", "look in", "The farthest slot is deliberately empty. There i", false},
  {"BT-VALVE-STEP", "Valve Step", "grain screw", "It has a stop marked RETURN and a rough spot where s", "turn", "Dry seeds roll down, hit the stop, and settle wi", false},
  {"BT-TAILRACE", "Tailrace", "wax cork", "A tuft of waxed string protrudes where small fingers", "pull", "The plug comes free on its string. Water remembe", true},
  {"BT-SEED-KITCHEN", "Seed Kitchen", "steeping jar", "Beans have swollen halfway up the jar. The room is w", "smell", "You smell fresh soil, a smell the library usuall", false},
  {"BT-PARALLEL-RILL", "Parallel Rill", "stone splitter", "Its lower corner is rounded so it can be moved sligh", "push", "A narrow stream peels away from the other. It re", false},
  {"BT-NETTLE-WALK", "Nettle Walk", "root comb", "The tines are curved away from the new growth so the", "pull", "The comb catches a dead strand and lets a living", false},
  {"BT-RAIN-SHELF", "Rain Shelf", "louver cord", "Its pulley connects the roof louvers to the seed ril", "pull", "The louvers tip and water reaches both channels.", true},
  {"BT-ROOF-OUTLET", "Roof Outlet", "copper spout", "Water has worn a thin crescent into the lower lip. T", "listen to", "A low answer comes from the wall. It is an even,", false},
  {"BT-SECOND-FLOOR", "Second Floor", "second pendulum", "The arc has been drawn as if someone expected every ", "push", "You hold it still for an instant. The chalk line", false},
  {"BT-HALF-LANDING", "Half Landing", "half-minute glass", "Somebody inked two different halfway marks, then lef", "turn", "The grains fall at the same speed even if you tu", false},
  {"BT-WEIGHT-STAIR", "Weight Stair", "shadow crank", "The handle goes all the way around. The counting mec", "turn", "You carry it back past noon and hear a weight sh", true},
  {"BT-WEIGH-BEAM", "Weigh Beam", "counterweight chain", "Some links are dark and smooth, but the one that car", "listen to", "One link settles after another. The keeper allow", false},
  {"BT-SLOW-SEAT", "Slow Seat", "clock chair", "A child has glued a strip under one short leg so the", "sit on", "You sit, and for the first time the next tick is", false},
  {"BT-KEY-SHELF", "Key Shelf", "instruction cog", "A mark on one spoke says WIND ONLY AFTER RETURN. The", "look under", "The returned weight will carry the larger tooth ", false},
  {"BT-PRACTICE-FACE", "Practice Face", "practice hand", "It moves independently from any clock. A low mark at", "turn", "Set there, the metal hand points at the way out ", false},
  {"BT-MINUTE-FRAME", "Minute Frame", "pause lever", "A little play in the lever keeps one missed beat fro", "pull", "When you pull, the small teeth disengage but the", false},
  {"BT-DAY-DRUM", "Day Drum", "wooden drum", "Its head is made of end grain. There is a narrow pat", "knock on", "The sound is not faster or louder than the tick ", false},
  {"BT-WIND-ROOM", "Wind Room", "return spring", "The spring winds the instruction cog, but only after", "wind", "You wind until the two clocks agree to leave a s", true},
  {"BT-OPEN-DIALS", "Open Dials", "double dial", "One is marked FOR THE READER, one WAIT FOR THE SQUAR", "read", "The lower hand waits at the far rim for the uppe", false},
  {"BT-SCRAP-STEPS", "Scrap Steps", "scrap bucket", "Pieces of sturdy cloth are sorted by width, not colo", "search", "At the bottom is the piece nobody wanted to cut,", false},
  {"BT-RAG-TABLE", "Rag Table", "linen ribbon", "Rather than hem the worn edges, someone worked a sec", "rub", "Its centre is tougher than its edge. It could co", false},
  {"BT-THREAD-ARCH", "Thread Arch", "thread guide", "Somebody pencilled arrows at the turns so one person", "pull", "A short piece of old thread runs free through ev", false},
  {"BT-PASTE-CORNER", "Paste Corner", "paste stone", "The paste around the print is nearly transparent. Wh", "smell", "You smell flour, just slightly sweet, and the we", false},
  {"BT-NARROW-PRESS", "Narrow Press", "repair press", "The pressure plate has a hollow in the centre so it ", "raise", "You raise it by the end of the handle. At the ot", false},
  {"BT-DARNING-BAY", "Darning Bay", "mending comb", "Its teeth hold cloth without piercing the paper bene", "touch", "The teeth bend, then gently return. Enough grip ", false},
  {"BT-MAP-DARN", "Map Darn", "street sampler", "The stitches look like roads: one route was moved sl", "read", "The short stitch marked “turn back” seems meant ", false},
  {"BT-YARN-TURN", "Yarn Turn", "loose bobbin", "There is a little more thread left on it than you ca", "knock on", "It rattles once, then rolls against the stop. Wh", false},
  {"BT-MENDERS-SEAT", "Menders' Seat", "two-hand cushion", "A red thread crosses a blue one without either disap", "pat", "Patting it leaves two faint dimples. Neither can", false},
  {"BT-LAST-SEAM", "Last Seam", "empty binding", "The bottom stitch is missing on purpose. A binding l", "open", "It opens gently. A broad cloth repair would make", true},
  {"BT-CABINET-LEDGE", "Cabinet Ledge", "repair tally", "The last maker recorded a repair with a mark but lef", "read", "“A page mended, not a page owned.” The blank und", false},
  {"BT-MOON-TURN", "Moon Turn", "moon hook", "It once held a shade so people below could keep look", "touch", "The hook rattles gently when the wind shifts. It", false},
  {"BT-ROOF-SHELTER", "Roof Shelter", "lamp hood", "The hood has a lip at the bottom, to stop the last o", "open", "You open it just far enough to see that the refl", false},
  {"BT-HIGH-VENT", "High Vent", "sash weight", "A warning was written here and softened to a suggest", "listen to", "It taps once coming down and twice going back up", false},
  {"BT-DUSK-WATCH", "Dusk Watch", "watchman's pad", "Rather than counting visitors, the writer has record", "read", "“Knock on the bell on Bell Walk. Let both knocks ", false},
  {"BT-BELL-WALK", "Bell Walk", "louver bell", "Knock on the bell and the wood mount will sound twice", "knock on", "Two distinct knocks pass down through town. Ther", true},
  {"BT-GUARD-COT", "Guard Cot", "bell guard", "It is high enough to let sound out but can be lowere", "lower", "You lower it until the ringing goes soft. It tra", true},
  {"BT-PARAPET-CORNER", "Parapet Corner", "night rail", "The bend is older than the straight bronze installed", "rub", "You feel two repairs that do not meet. The older", false},
  {"BT-WHOLE-SKY-COURT", "Whole-Sky Court", "sky shutter", "It swings toward the market. Wait for the louver bel", "open", "You open the shutter and a broad patch of light ", true},
  {"BT-STAR-SHELF", "Star Shelf", "clear slate", "The scratches mark one bright star and everything th", "rub", "You rub away the grease from a previous hand. No", false},
  {"BT-STORY-WALL", "Story Wall", "wall mirror", "No name has been engraved on its trim. There is one ", "turn", "You set it at a shallower angle. The farthest wi", false},
  {"BT-LAST-LEDGE", "Last Ledge", "night list", "Two entirely different hands labelled the list WHAT ", "read", "“Don't keep new light for yourself if a window i", false},
},
{
  {false, {{"BT-SEAL-PASSAGE", "raise uncut die", "BT_WITNESS_LIFT", "You lift the bail. Above it the uncut die rises ", false}, {"BT-WITNESS-DESK", "push blank stamp", "BT_WITNESS_DONE", "The stamp makes a circle without a name; somebod", "The stamp stops short of the paper. Lift the bail on the uncut die in the Seal Passage first."}}},
  {{"BT-TILE-LOCKER", "proof tile", "BT-PROOF-TILE"}, {{"BT-COMMON-OVEN", "put proof tile on communal trivet", "BT_HEAT_DONE", "You settle the proof tile into the communal triv", false}}},
  {false, {{"BT-TAILRACE", "pull wax cork", "BT_SEED_OPEN", "The plug comes free on its string. Water remembe", false}, {"BT-RAIN-SHELF", "pull louver cord", "BT_SEED_DONE", "The louvers tip and water reaches both channels.", "You stop before pulling hard: a blocked tailrace would flood the smaller beds. Clear the wax cork in the Tailrace first."}}},
  {false, {{"BT-WEIGHT-STAIR", "turn shadow crank", "BT_CLOCK_RETURN", "You carry it back past noon and hear a weight sh", false}, {"BT-WIND-ROOM", "wind return spring", "BT_CLOCK_DONE", "You wind until the two clocks agree to leave a s", "The spring slips loose. At Weight Stair, turn the shadow crank back past noon before winding the return spring."}}},
  {{"BT-RAG-TABLE", "linen ribbon", "BT-LINEN-RIBBON"}, {{"BT-DARNING-BAY", "put linen ribbon on mending comb", "BT_MEND_CLOTH", "The mending comb grips the linen. It turns out t", false}, {"BT-LAST-SEAM", "open empty binding", "BT_MEND_DONE", "The empty binding opens as wide as your arms wit", "The unstitched edge opens and slips. Fit the linen ribbon on the mending comb before you try again."}}},
  {false, {{"BT-BELL-WALK", "knock on louver bell", "BT_ROOF_HEARD", "Two distinct knocks pass down through town. Ther", false}, {"BT-GUARD-COT", "lower bell guard", "BT_ROOF_GUARD", "You lower it until the ringing goes soft. It tra", "You could lower it, but the people below would miss the two knocks. Knock on the louver bell on Bell Walk first."}, {"BT-WHOLE-SKY-COURT", "open sky shutter", "BT_ROOF_DONE", "You open the shutter and a broad patch of light ", "The shutter cannot swing out quietly until the louver bell has sounded and the felt bell guard has been lowered."}}},
},
{{"BT-SEAL-LANDING", "up", "BT-DAY-DRUM", "down"}, {"BT-BREAD-COURT", "up", "BT-ROOF-OUTLET", "down"}, {"BT-CABINET-LEDGE", "up", "BT-LAST-LEDGE", "down"}},
{"open lending cabinet", "take tomorrow leaf", "east", "put tomorrow leaf on folding board", "north", "put tomorrow leaf in reading frame", "read reading frame"},
"THE END -- ROOM FOR EVERY NAME",
{"A new circle without anyone’s name in it comes back on the page.", "Warmth reaches the shoulders of both benches.", "Below the terrace you hear the two seed channels answering each other.", "The street clock leaves a big enough pause for the shyest voice.", "The menders’ wide seam catches the light without closing up.", "From the narrowest alley a bright window sends back its own square of light."}
local function here(id) return w.env[id:gsub("-", "_")] end
local function spot(id)
  assert(w.env.HERE == here(id), id .. ": " .. w.output)
end
local function path(from, to)
  local pred, q = {[from] = false}, {from}
  local at = 1
  while q[at] do
    local room = q[at]
    if room == to then break end
    for _, link in ipairs(edges[room]) do
      if pred[link[2]] == nil then
        pred[link[2]] = {room, link[1]}
        q[#q + 1] = link[2]
      end
    end
    at = at + 1
  end
  assert(pred[to] ~= nil, to)
  local result = {}
  while pred[to] do
    local p = pred[to]
    table.insert(result, 1, {p[2], to})
    to = p[1]
  end
  return result
end
local current = "LENDING"
local function visit(id)
  for _, leg in ipairs(path(current, id)) do
    w:command(leg[1])
    spot(leg[2])
  end
  current = id
end
local function fragment(cmd, line)
  local output = w:command(cmd)
  assert(output:find(line, 1, true), cmd .. ": " .. output .. "\nExpected: " .. line)
  return output
end
local function readChoices()
  local q = w.env.COMPANION_QUERY()
  assert(q.ok and #q.choices > 0, tostring(q.error))
  local result = {}
  for _, c in ipairs(q.choices) do
    assert(c.id:find("bt.annex.",1,true), "unexpected choice in district: " .. c.id)
    assert(not result[c.command], "duplicate choice " .. c.command)
    result[c.command] = c
  end
  return result
end
local function exerciseChoice(c)
  local output = w.env.COMPANION_SELECT(c.id)
  assert(output.ok and output.command == c.command)
  return w:command(output.command)
end
-- The first two named fixtures must retain their own model responses
-- under natural input, not just the preselected reader cards.
visit("BT-WITNESS-PORCH")
fragment("examine waist-high name rack", "Name tags fill the rack")
visit("BT-COPYING-ALCOVE")
fragment("examine carbon book", "LOAN COPIES, NOT BORROWER COPIES")
fragment("read carbon book", "the space for the borrower is blank")
visit("LENDING")

local covered, examined, physical, companion, exits = {}, 0, 0, 0, 0
for _, room in ipairs(rooms) do
  local id, title, name, examine, verb, gesture, mutable = table.unpack(room)
  visit(id)
  fragment("look", name)
  local moves = w.env.MOVES
  local cards = readChoices()
  assert(w.env.MOVES == moves, "observing the menu should not take a turn")
  local ex = "examine " .. name
  local card = assert(cards[ex], "missing fixture card: " .. ex)
  local response = exerciseChoice(card)
  assert(response:find(examine, 1, true), ex .. ": " .. response)
  examined = examined + 1
  companion = companion + 1
  if not mutable then
    local command = verb .. " " .. name
    local action = assert(cards[command], "missing action card: " .. command)
    local response = exerciseChoice(action)
    assert(response:find(gesture, 1, true), command .. ": " .. response)
    physical = physical + 1
    companion = companion + 1
  end
  for _, edge in ipairs(edges[id]) do
    local direction, destination = table.unpack(edge)
    exerciseChoice(assert(cards[direction], "missing direction: " .. direction .. " at " .. id))
    spot(destination)
    local reverse
    for _, back in ipairs(edges[destination]) do
      if back[2] == id then reverse = back[1] end
    end
    assert(reverse, "one-way exit: " .. id .. " to " .. destination)
    w:command(reverse)
    spot(id)
    companion, exits = companion + 1, exits + 1
  end
  covered[id] = true
end
for _, shortcut in ipairs(shortcuts) do
  visit(shortcut[1])
  assert(not readChoices()[shortcut[2]], "unearned shortcut offered")
  w:command(shortcut[2])
  spot(shortcut[1])
end
for _, arc in ipairs(puzzles) do
  local tool, stages = arc[1], arc[2]
  -- Attempt the last step before prerequisites; if the fitting itself needs the
  -- tool, test the missing inventory guard instead of activating it.
  local last = stages[#stages]
  visit(last[1])
  if last[5] and not (tool and #stages == 1) then
    fragment(last[2], last[5])
    assert(not w.env[last[3]], "an incomplete puzzle advanced")
  end
  if tool then
    for _, phase in ipairs(stages) do
      if phase[2]:match("^put ") then
        visit(phase[1])
        assert(not readChoices()[phase[2]], "fitting offered without its instrument")
        w:command(phase[2])
        assert(not w.env[phase[3]], "fitting succeeded without its instrument")
      end
    end
    visit(tool[1])
    w:command("take " .. tool[2])
    assert(w.env.INQ(here(tool[3]), w.env.WINNER))
    w:command("drop " .. tool[2])
    assert(w.env.INQ(here(tool[3]), w.env.HERE))
    w:command("take " .. tool[2])
    assert(w.env.INQ(here(tool[3]), w.env.WINNER))
  end
  for _, phase in ipairs(stages) do
    local id, command, flag, expected = table.unpack(phase)
    visit(id)
    if flag == "BT_MEND_CLOTH" then
      fragment("put proof tile on mending comb", "needs a strip of cloth")
      assert(not w.env[flag] and w.env.INQ(w.env.BT_PROOF_TILE, w.env.WINNER))
    end
    local state = os.tmpname()
    assert(w.env.SAVE(state))
    local card = assert(readChoices()[command], "missing progress card: " .. command)
    local response = exerciseChoice(card)
    assert(response:find(expected, 1, true), command .. ": " .. response)
    assert(w.env[flag], "the parser did not update " .. flag)
    assert(not readChoices()[command], "completed step still appears as unused")
    w:command(command)
    assert(w.env[flag], "repeating a step reversed " .. flag)
    assert(w.env.RESTORE(state) and not w.env[flag], "restore skipped a prerequisite")
    os.remove(state)
    -- The natural author-facing FIT spelling must reach the same native
    -- action and must not lose a carried tool on a wrong socket.
    local typed = command:gsub("^put ", "fit ")
    if flag == "BT_WITNESS_LIFT" then typed = "lift bail" end
    fragment(typed, expected)
    if flag == "BT_WITNESS_LIFT" then fragment("examine bail", "The bail is up") end
    companion = companion + 1
  end
end
for _, shortcut in ipairs(shortcuts) do
  visit(shortcut[1])
  exerciseChoice(assert(readChoices()[shortcut[2]], "earned shortcut has no card"))
  spot(shortcut[3]); current = shortcut[3]
  exerciseChoice(assert(readChoices()[shortcut[4]], "shortcut has no return"))
  spot(shortcut[1]); current = shortcut[1]
end
local n = 0
for _ in pairs(covered) do n = n + 1 end
assert(n == 66 and examined == 66, "not all district rooms and objects were reached")
visit("LENDING")
for i, command in ipairs(final) do
  local output = w:command(command)
  if i == #final then
    assert(output:find(finalText, 1, true), output)
    for _, line in ipairs(coda) do assert(output:find(line, 1, true), output) end
  end
end
assert(w.finishes == 1)
print(string.format("borrowed-tomorrows: %d reachable rooms, %d extra fixture examinations, %d distinct physical responses, %d authored card executions (including %d exits), 6 resolved districts and a full ending",
  n + 4, examined, physical, companion, exits))
