
-- Real parser traversal, action-specific responses, gates, persistence and old ending.
local Walk = require("tests.story_walk")
local module = "books.museum-unsent-signals.museum-unsent-signals"
local w = Walk.new(module)
w.env.require("books.museum-unsent-signals.companion")
local edges, rooms, puzzles, shortcuts, final, finalText, coda = {
  ["ADMISSIONS"] = {{"east", "DEAD-LETTERS"}, {"west", "QUIET-HALL"}, {"north", "SIGNAL-BOOTH"}, {"up", "MS-REGISTER-LANDING"}, {"south", "MS-NIGHT-ENTRANCE"}},
  ["DEAD-LETTERS"] = {{"west", "ADMISSIONS"}, {"east", "MS-ACCESSION-WALK"}, {"north", "MS-WORKERS-GATE"}},
  ["QUIET-HALL"] = {{"east", "ADMISSIONS"}, {"north", "MS-DOME-FOOT"}, {"west", "MS-NIGHT-STAIR"}},
  ["SIGNAL-BOOTH"] = {{"south", "ADMISSIONS"}},
  ["MS-REGISTER-LANDING"] = {{"east", "MS-INSPECTORS-BENCH"}, {"south", "MS-SEAL-BOOTH"}, {"down", "ADMISSIONS"}},
  ["MS-INSPECTORS-BENCH"] = {{"west", "MS-REGISTER-LANDING"}, {"east", "MS-REGISTRY-CAGE"}, {"south", "MS-LEAD-LOCKER"}},
  ["MS-REGISTRY-CAGE"] = {{"west", "MS-INSPECTORS-BENCH"}, {"east", "MS-WINDING-GALLERY"}, {"south", "MS-CIRCUIT-BAY"}},
  ["MS-WINDING-GALLERY"] = {{"west", "MS-REGISTRY-CAGE"}, {"south", "MS-COMPARISON-CELL"}},
  ["MS-SEAL-BOOTH"] = {{"north", "MS-REGISTER-LANDING"}, {"east", "MS-LEAD-LOCKER"}, {"south", "MS-CORK-CORRIDOR"}},
  ["MS-LEAD-LOCKER"] = {{"north", "MS-INSPECTORS-BENCH"}, {"west", "MS-SEAL-BOOTH"}, {"east", "MS-CIRCUIT-BAY"}, {"south", "MS-TONE-FOLD"}},
  ["MS-CIRCUIT-BAY"] = {{"north", "MS-REGISTRY-CAGE"}, {"west", "MS-LEAD-LOCKER"}, {"east", "MS-COMPARISON-CELL"}, {"south", "MS-CLERKS-BALCONY"}},
  ["MS-COMPARISON-CELL"] = {{"north", "MS-WINDING-GALLERY"}, {"west", "MS-CIRCUIT-BAY"}},
  ["MS-CORK-CORRIDOR"] = {{"north", "MS-SEAL-BOOTH"}, {"east", "MS-TONE-FOLD"}},
  ["MS-TONE-FOLD"] = {{"north", "MS-LEAD-LOCKER"}, {"west", "MS-CORK-CORRIDOR"}, {"east", "MS-CLERKS-BALCONY"}},
  ["MS-CLERKS-BALCONY"] = {{"north", "MS-CIRCUIT-BAY"}, {"west", "MS-TONE-FOLD"}},
  ["MS-ACCESSION-WALK"] = {{"east", "MS-PACKING-BENCH"}, {"south", "MS-LACQUER-ROOM"}, {"west", "DEAD-LETTERS"}},
  ["MS-PACKING-BENCH"] = {{"west", "MS-ACCESSION-WALK"}, {"east", "MS-CABINET-OF-LISTS"}, {"south", "MS-LABEL-DRYER"}},
  ["MS-LACQUER-ROOM"] = {{"north", "MS-ACCESSION-WALK"}, {"east", "MS-LABEL-DRYER"}, {"south", "MS-NUMBER-BED"}},
  ["MS-CABINET-OF-LISTS"] = {{"west", "MS-PACKING-BENCH"}, {"south", "MS-GLASS-CUPBOARD"}},
  ["MS-LABEL-DRYER"] = {{"north", "MS-PACKING-BENCH"}, {"west", "MS-LACQUER-ROOM"}, {"east", "MS-GLASS-CUPBOARD"}, {"south", "MS-MASK-BENCH"}},
  ["MS-NUMBER-BED"] = {{"north", "MS-LACQUER-ROOM"}, {"east", "MS-MASK-BENCH"}},
  ["MS-GLASS-CUPBOARD"] = {{"north", "MS-CABINET-OF-LISTS"}, {"west", "MS-LABEL-DRYER"}, {"south", "MS-RED-STAMP-ROOM"}, {"east", "MS-COLD-STORE"}},
  ["MS-MASK-BENCH"] = {{"north", "MS-LABEL-DRYER"}, {"west", "MS-NUMBER-BED"}, {"east", "MS-RED-STAMP-ROOM"}},
  ["MS-RED-STAMP-ROOM"] = {{"north", "MS-GLASS-CUPBOARD"}, {"west", "MS-MASK-BENCH"}, {"east", "MS-SHELVING-TURN"}},
  ["MS-SHELVING-TURN"] = {{"west", "MS-RED-STAMP-ROOM"}, {"north", "MS-COLD-STORE"}},
  ["MS-COLD-STORE"] = {{"south", "MS-SHELVING-TURN"}, {"west", "MS-GLASS-CUPBOARD"}},
  ["MS-DOME-FOOT"] = {{"east", "MS-PUBLIC-STEPS"}, {"south", "QUIET-HALL"}},
  ["MS-PUBLIC-STEPS"] = {{"west", "MS-DOME-FOOT"}, {"east", "MS-PILLAR-TURN"}, {"south", "MS-BLIND-HORN"}},
  ["MS-PILLAR-TURN"] = {{"west", "MS-PUBLIC-STEPS"}, {"east", "MS-SOUND-CAGE"}},
  ["MS-SOUND-CAGE"] = {{"west", "MS-PILLAR-TURN"}, {"south", "MS-SPEAKER-STORE"}},
  ["MS-SPEAKER-STORE"] = {{"north", "MS-SOUND-CAGE"}, {"west", "MS-WIRE-STAIR"}},
  ["MS-WIRE-STAIR"] = {{"east", "MS-SPEAKER-STORE"}, {"west", "MS-BLIND-HORN"}},
  ["MS-BLIND-HORN"] = {{"east", "MS-WIRE-STAIR"}, {"north", "MS-PUBLIC-STEPS"}, {"south", "MS-VISITOR-RAIL"}},
  ["MS-VISITOR-RAIL"] = {{"north", "MS-BLIND-HORN"}, {"west", "MS-TEST-GALLERY"}, {"south", "MS-FAR-DAIS"}},
  ["MS-TEST-GALLERY"] = {{"east", "MS-VISITOR-RAIL"}, {"south", "MS-DOME-SILL"}},
  ["MS-DOME-SILL"] = {{"north", "MS-TEST-GALLERY"}, {"east", "MS-FAR-DAIS"}},
  ["MS-FAR-DAIS"] = {{"west", "MS-DOME-SILL"}, {"north", "MS-VISITOR-RAIL"}},
  ["MS-WORKERS-GATE"] = {{"north", "MS-CUTTING-SHELF"}, {"west", "MS-TUNING-CORNER"}, {"south", "DEAD-LETTERS"}},
  ["MS-CUTTING-SHELF"] = {{"south", "MS-WORKERS-GATE"}, {"north", "MS-PERFORATION-BRIDGE"}, {"west", "MS-FINISHERS-SHOP"}},
  ["MS-TUNING-CORNER"] = {{"east", "MS-WORKERS-GATE"}, {"north", "MS-FINISHERS-SHOP"}},
  ["MS-PERFORATION-BRIDGE"] = {{"south", "MS-CUTTING-SHELF"}, {"west", "MS-PATTERN-WELL"}},
  ["MS-FINISHERS-SHOP"] = {{"east", "MS-CUTTING-SHELF"}, {"south", "MS-TUNING-CORNER"}, {"north", "MS-PATTERN-WELL"}, {"west", "MS-PRACTICE-LOFT"}},
  ["MS-PATTERN-WELL"] = {{"east", "MS-PERFORATION-BRIDGE"}, {"south", "MS-FINISHERS-SHOP"}, {"north", "MS-TOKEN-SHELF"}, {"west", "MS-WORKERS-LANDING"}},
  ["MS-PRACTICE-LOFT"] = {{"east", "MS-FINISHERS-SHOP"}, {"north", "MS-WORKERS-LANDING"}},
  ["MS-TOKEN-SHELF"] = {{"south", "MS-PATTERN-WELL"}, {"west", "MS-OUTPUT-TABLE"}},
  ["MS-WORKERS-LANDING"] = {{"east", "MS-PATTERN-WELL"}, {"south", "MS-PRACTICE-LOFT"}, {"north", "MS-OUTPUT-TABLE"}},
  ["MS-OUTPUT-TABLE"] = {{"east", "MS-TOKEN-SHELF"}, {"south", "MS-WORKERS-LANDING"}, {"west", "MS-GREY-STAIRS"}},
  ["MS-GREY-STAIRS"] = {{"east", "MS-OUTPUT-TABLE"}},
  ["MS-NIGHT-ENTRANCE"] = {{"east", "MS-PARCEL-WALK"}, {"north", "ADMISSIONS"}},
  ["MS-PARCEL-WALK"] = {{"west", "MS-NIGHT-ENTRANCE"}, {"east", "MS-SORTING-STEPS"}, {"south", "MS-WAITING-ROOM"}},
  ["MS-SORTING-STEPS"] = {{"west", "MS-PARCEL-WALK"}, {"south", "MS-COACH-ALCOVE"}},
  ["MS-COACH-ALCOVE"] = {{"north", "MS-SORTING-STEPS"}, {"east", "MS-TRANSIT-CLOCK"}, {"south", "MS-QUIET-CROSSING"}},
  ["MS-TRANSIT-CLOCK"] = {{"west", "MS-COACH-ALCOVE"}, {"south", "MS-LATE-DESK"}},
  ["MS-LATE-DESK"] = {{"north", "MS-TRANSIT-CLOCK"}, {"west", "MS-QUIET-CROSSING"}},
  ["MS-QUIET-CROSSING"] = {{"east", "MS-LATE-DESK"}, {"north", "MS-COACH-ALCOVE"}, {"west", "MS-HALL-OF-PLACES"}},
  ["MS-HALL-OF-PLACES"] = {{"east", "MS-QUIET-CROSSING"}, {"north", "MS-WAITING-ROOM"}, {"west", "MS-OFF-DUTY-ROOM"}},
  ["MS-WAITING-ROOM"] = {{"south", "MS-HALL-OF-PLACES"}, {"west", "MS-LAST-PLATFORM"}, {"north", "MS-PARCEL-WALK"}},
  ["MS-LAST-PLATFORM"] = {{"east", "MS-WAITING-ROOM"}, {"south", "MS-OFF-DUTY-ROOM"}},
  ["MS-OFF-DUTY-ROOM"] = {{"north", "MS-LAST-PLATFORM"}, {"east", "MS-HALL-OF-PLACES"}},
  ["MS-NIGHT-STAIR"] = {{"south", "MS-LAMP-NOOK"}, {"east", "QUIET-HALL"}},
  ["MS-LAMP-NOOK"] = {{"north", "MS-NIGHT-STAIR"}, {"east", "MS-ROOF-CELL"}, {"south", "MS-CABLE-REST"}},
  ["MS-ROOF-CELL"] = {{"west", "MS-LAMP-NOOK"}, {"east", "MS-SIDELINE-WALK"}},
  ["MS-SIDELINE-WALK"] = {{"west", "MS-ROOF-CELL"}, {"south", "MS-ROOFTOP-BOWL"}},
  ["MS-ROOFTOP-BOWL"] = {{"north", "MS-SIDELINE-WALK"}, {"west", "MS-UNSENT-WINDOW"}, {"south", "MS-WATCHMANS-TURN"}},
  ["MS-UNSENT-WINDOW"] = {{"east", "MS-ROOFTOP-BOWL"}, {"west", "MS-CABLE-REST"}},
  ["MS-CABLE-REST"] = {{"east", "MS-UNSENT-WINDOW"}, {"north", "MS-LAMP-NOOK"}, {"south", "MS-COLD-ROOF"}},
  ["MS-COLD-ROOF"] = {{"north", "MS-CABLE-REST"}, {"east", "MS-WATCHKEEPERS-SEAT"}},
  ["MS-WATCHKEEPERS-SEAT"] = {{"west", "MS-COLD-ROOF"}, {"east", "MS-WATCHMANS-TURN"}},
  ["MS-WATCHMANS-TURN"] = {{"west", "MS-WATCHKEEPERS-SEAT"}, {"north", "MS-ROOFTOP-BOWL"}, {"south", "MS-SKY-COURT"}},
  ["MS-SKY-COURT"] = {{"north", "MS-WATCHMANS-TURN"}}
},
{
  {"MS-REGISTER-LANDING", "Register Landing", "register rack", "Address books were kept flat here so a curled edge c", "search", "A divider reads DEPOSIT IS NOT PERMISSION. Under", false},
  {"MS-INSPECTORS-BENCH", "Inspector's Bench", "dummy seal", "It says PRACTICE in raised letters and has a cord so", "rub", "The raised letters are worn almost flat. Trainee", false},
  {"MS-REGISTRY-CAGE", "Registry Cage", "hinged grille", "The delicate hinge is original; the space behind it ", "open", "The grille opens away from your sleeves. A clerk", false},
  {"MS-WINDING-GALLERY", "Winding Gallery", "drum brake", "It is built to rest on the barrel without keeping it", "lower", "You lower the brake, and drag takes the last fra", false},
  {"MS-SEAL-BOOTH", "Seal Booth", "wax slip", "The writing is gray wax rubbed into black paper. No ", "read", "“Use the practice lead to bridge the return sock", false},
  {"MS-LEAD-LOCKER", "Lead Locker", "practice lead", "One end is flat, one round: the round one belongs to", "rub", "The repair is warm at the join. The flat end is ", false},
  {"MS-CIRCUIT-BAY", "Circuit Bay", "return socket", "Two spring contacts sit at different depths. The lab", "listen to", "You hear a shuttle close one contact and leave t", false},
  {"MS-COMPARISON-CELL", "Comparison Cell", "parity glass", "The glass has a pale line on the unlit side. Turning", "turn", "The two traces start together and finish apart. ", false},
  {"MS-CORK-CORRIDOR", "Cork Corridor", "cork panel", "Its corners are much darker than the centre. Someone", "knock on", "Your knock is dull at first. The return from the", false},
  {"MS-TONE-FOLD", "Tone Fold", "verification bell", "Instead of a clapper, a magnetic pin holds a narrow ", "listen to", "A knock might make this bell speak, but only a w", false},
  {"MS-CLERKS-BALCONY", "Clerk's Balcony", "empty inscriber", "Only the part that marks a successful test has been ", "search", "Under the bed is a line of periods. The last tes", false},
  {"MS-ACCESSION-WALK", "Accession Walk", "transfer wrapper", "Three previous labels have been carefully lifted wit", "read", "“A recording has an owner, not a date.” The next", false},
  {"MS-PACKING-BENCH", "Packing Bench", "foam cradle", "Small pieces of foam were trimmed out of its edges t", "press", "Your fingers disappear a little. The cradle does", false},
  {"MS-LACQUER-ROOM", "Lacquer Room", "lacquer brush", "The handle is worn on two opposite sides. It has pas", "smell", "It smells of oil and hard air, like a public poo", false},
  {"MS-CABINET-OF-LISTS", "Cabinet of Lists", "disposal list", "One column says HELD TOO LONG. A second, narrower on", "read", "The second column was introduced by somebody who", true},
  {"MS-LABEL-DRYER", "Label Dryer", "peeling strip", "The old glue has come away cleanly. The reverse is b", "pull", "You lift its edge. The strip is a new practice l", false},
  {"MS-NUMBER-BED", "Number Bed", "impression tray", "The faint marks around the centre rectangle make it ", "look in", "The shallowest slot is the only one with a zero ", false},
  {"MS-GLASS-CUPBOARD", "Glass Cupboard", "blank block", "It was cast with no name on it. A cork back allows i", "rub", "You rub a thumb across the front. Something with", false},
  {"MS-MASK-BENCH", "Mask Bench", "mask frame", "The frame sits upside down so its face can drop into", "lower", "It lowers without changing what lies underneath.", true},
  {"MS-RED-STAMP-ROOM", "Red Stamp Room", "expiry lever", "The lever will set the slip aside without destroying", "pull", "The lever drops. The unnumbered slip lies under ", true},
  {"MS-SHELVING-TURN", "Shelving Turn", "two-way shelf", "One edge is rubbed by hands taking things off. The o", "push", "The shelf shivers and stops against the uprights", false},
  {"MS-COLD-STORE", "Cold Store", "thermometer bulb", "The scale is marked in pencil only, and its highest ", "touch", "For a moment the temperature climbs from your fi", false},
  {"MS-DOME-FOOT", "Dome Foot", "speaker skirt", "Sound once travelled out from all sides. The bottom ", "listen to", "The air under the skirt sounds unfamiliar and sl", false},
  {"MS-PUBLIC-STEPS", "Public Steps", "broadcast diagram", "The test loop is blue. The line to the public speake", "read", "“Drop the black feed before checking the dry ree", false},
  {"MS-PILLAR-TURN", "Pillar Turn", "echo collar", "A thin wedge holds one curve a little farther out th", "turn", "The two echoes draw apart. One is definitely a r", false},
  {"MS-SOUND-CAGE", "Sound Cage", "dry reed", "It can measure a one-second dry interval without sen", "knock on", "Your knock sets the reed swinging; it ends witho", true},
  {"MS-SPEAKER-STORE", "Speaker Store", "cloth speaker", "The outer cloth is softer than the cloth touching it", "rub", "You hear the jacket against your finger and almo", false},
  {"MS-WIRE-STAIR", "Wire Stair", "feed switch", "The label names both ends of the black feed. There i", "lower", "You lower the switch. The black feed stays disco", true},
  {"MS-BLIND-HORN", "Blind Horn", "muted horn", "There is a seam across one quadrant, fitted without ", "listen to", "The horn has no echo of its own. Its designer th", false},
  {"MS-VISITOR-RAIL", "Visitor Rail", "thick strap", "It is cut from a strip originally used to hold a doo", "pull", "It goes taut, then gives slightly. A shelf that ", false},
  {"MS-TEST-GALLERY", "Test Gallery", "isolation stud", "It marks an interval without broadcasting it. Lower ", "press", "One white circle expands and contracts without b", true},
  {"MS-DOME-SILL", "Dome Sill", "silence counter", "The scale runs from ONE PERSON to ROOMFUL. There is ", "read", "The needle is not at zero. It is counting how ma", false},
  {"MS-FAR-DAIS", "Far Dais", "test scorecard", "The embossed line near the bottom leaves room to rec", "look under", "On the back someone wiped away the words PASS or", false},
  {"MS-WORKERS-GATE", "Worker's Gate", "enamel badge", "Some of the last letters have chipped away. They cou", "read", "“Maintenance staff deserve the same quiet as the", false},
  {"MS-CUTTING-SHELF", "Cutting Shelf", "cutting jig", "The jaws have soft edges to avoid marking anything m", "push", "The left jaw moves without the right. This jig c", false},
  {"MS-TUNING-CORNER", "Tuning Corner", "tuning fork", "The two arms are different shades of dull metal beca", "listen to", "Even when it just begins to ring, the repaired a", false},
  {"MS-PERFORATION-BRIDGE", "Perforation Bridge", "perforation screen", "Looking through it, you see more procedure than mess", "read", "One row is meant to be covered. A pencilled inst", false},
  {"MS-FINISHERS-SHOP", "Finisher's Shop", "hand prism", "A bevel was ground off one side so a worker could te", "turn", "Flipped, it makes the brass edge disappear behin", false},
  {"MS-PATTERN-WELL", "Pattern Well", "prism holder", "The felt in its floor is worn flat into the outline ", "touch", "You feel a chipped corner under the lip, left wh", false},
  {"MS-PRACTICE-LOFT", "Practice Loft", "training card", "Two rows resemble an address, but the card has no co", "read", "The two holes differ by one column. It was alway", false},
  {"MS-TOKEN-SHELF", "Token Shelf", "carbon pad", "Dark patches mark the places used by people who alwa", "look under", "A blank scrap was prepared for somebody who did ", false},
  {"MS-WORKERS-LANDING", "Worker's Landing", "nameplate tray", "Marks around the clean patch show that more than one", "search", "One punched letter is caught in the lining. It t", false},
  {"MS-OUTPUT-TABLE", "Output Table", "release catch", "With the hand prism in the holder, the catch release", "pull", "The lamp throws two small spots onto the work su", true},
  {"MS-GREY-STAIRS", "Grey Stairs", "work apron", "The wear at the front has the shape of a bench no lo", "rub", "You feel one rough seam at the corner. The apron", false},
  {"MS-NIGHT-ENTRANCE", "Night Entrance", "timetable sleeve", "The emptiest cells are marked WAIT, not INVALID. The", "read", "“Find the arrival on the transit clock. Leave th", false},
  {"MS-PARCEL-WALK", "Parcel Walk", "parcel scale", "A second pointer measures the weight of the containe", "press", "When pressed, the two pointers move at different", false},
  {"MS-SORTING-STEPS", "Sorting Steps", "sorting tray", "The raised corners catch paper strips when a train m", "search", "A thin slip under the ledge says ARRIVED but doe", false},
  {"MS-COACH-ALCOVE", "Coach Alcove", "window shade", "It finishes with a roll of cloth that would keep a p", "lower", "Lowered halfway, it leaves enough light to see t", false},
  {"MS-TRANSIT-CLOCK", "Transit Clock", "arrival dial", "It labels a particular arrival, but not the person w", "turn", "You turn the arrival to meet the chipped mark. T", true},
  {"MS-LATE-DESK", "Late Desk", "delay ticket", "The paper has been handled more often on one side. S", "read", "“You can wait somewhere without becoming a publi", false},
  {"MS-QUIET-CROSSING", "Quiet Crossing", "crossing mat", "Threads at the bent edge have worn thin. The edges o", "rub", "You rub the thin part until it warms. A steady s", false},
  {"MS-HALL-OF-PLACES", "Hall of Places", "route map", "There is no mark for the seat next to the conductor.", "read", "The route is marked TO BE READ HERE. Someone add", false},
  {"MS-WAITING-ROOM", "Waiting Room", "seat catch", "Somebody engineered it to stay open without needing ", "raise", "Raised, it holds. An empty seat might still be i", false},
  {"MS-LAST-PLATFORM", "Last Platform", "dispatch shutter", "The note on the back says not to approve a name. It ", "open", "The open shutter shows the arrival time and a na", true},
  {"MS-OFF-DUTY-ROOM", "Off-duty Room", "staff mug", "Someone keeps turning the handle inward so it can't ", "smell", "It smells faintly of tea left to cool, not of a ", false},
  {"MS-NIGHT-STAIR", "Night Stair", "night rail", "There is one deep finger mark near the end where eve", "touch", "You feel a small snag to the left of the join. S", false},
  {"MS-LAMP-NOOK", "Lamp Nook", "lamp hood", "It spreads just enough light for a single visitor wi", "close", "You close it down to a slit. The steps stay legi", true},
  {"MS-ROOF-CELL", "Roof Cell", "weather glass", "The line inside the glass is cleanest where the need", "rub", "You clear a little mist with the soft part of yo", false},
  {"MS-SIDELINE-WALK", "Sideline Walk", "sight shutter", "A slant cut lets you see down into the empty sidelin", "open", "You open it and watch the public line give way t", true},
  {"MS-ROOFTOP-BOWL", "Rooftop Bowl", "copper catch", "Older rain has left rings inside it; the nearest rin", "listen to", "A single drop from the roof lands inside the las", false},
  {"MS-UNSENT-WINDOW", "Unsent Window", "window blank", "The board stops a lamp reflection without taking awa", "push", "You push it deeper into its groove. A person cou", false},
  {"MS-CABLE-REST", "Cable Rest", "dummy plug", "Brass contact points are blank. The little sleeve sa", "pull", "It slides out without interrupting anything. You", false},
  {"MS-COLD-ROOF", "Cold Roof", "roof brace", "The new part is lighter. The old part is larger than", "knock on", "The new part answers first; the old one answers ", false},
  {"MS-WATCHKEEPERS-SEAT", "Watchkeeper's Seat", "slotted journal", "Its last pages offer one column for what was checked", "read", "“Leave the sight shutter open. Dim the lamp befo", false},
  {"MS-WATCHMANS-TURN", "Watchman's Turn", "watch flag", "Lowering it ends the watch without drawing attention", "lower", "The watch flag slips out of sight. Anybody who w", true},
  {"MS-SKY-COURT", "Sky Court", "painted baseline", "The paint stops where it would have met a little peg", "rub", "A thumb rubbed all the way along it comes back c", false},
},
{
  {{"MS-LEAD-LOCKER", "practice lead", "MS-PRACTICE-LEAD"}, {{"MS-CIRCUIT-BAY", "put practice lead in return socket", "MS_RETURN_LOOP", "The round end fits. A small test contact springs", false}, {"MS-TONE-FOLD", "knock on verification bell", "MS_RETURN_DONE", "One note goes out. The note that comes back is s", "The bell gives one flat note. Fit the practice lead into the return socket in Circuit Bay; the test requires a return path."}}},
  {false, {{"MS-CABINET-OF-LISTS", "read disposal list", "MS_STORE_CHECK", "The second column was introduced by somebody who", false}, {"MS-MASK-BENCH", "lower mask frame", "MS_STORE_MASK", "It lowers without changing what lies underneath.", false}, {"MS-RED-STAMP-ROOM", "pull expiry lever", "MS_STORE_DONE", "The lever drops. The unnumbered slip lies under ", "You leave the slip where it is. Read the disposal list and lower the mask frame before you pull the expiry lever."}}},
  {false, {{"MS-WIRE-STAIR", "lower feed switch", "MS_DOME_FEED", "You lower the switch. The black feed stays disco", false}, {"MS-SOUND-CAGE", "knock on dry reed", "MS_DOME_REED", "Your knock sets the reed swinging; it ends witho", "The reed’s lower pin is stuck while the public feed is live. First lower the feed switch on the Wire Stair."}, {"MS-TEST-GALLERY", "press isolation stud", "MS_DOME_DONE", "One white circle expands and contracts without b", "The stud doesn’t register: isolate the feed at Wire Stair and then knock on the dry reed in the Sound Cage."}}},
  {{"MS-FINISHERS-SHOP", "hand prism", "MS-HAND-PRISM"}, {{"MS-PATTERN-WELL", "put hand prism in prism holder", "MS_SHOP_GLASS", "The two small corners fit exactly. The tester ho", false}, {"MS-OUTPUT-TABLE", "pull release catch", "MS_SHOP_DONE", "The lamp throws two small spots onto the work su", "The shutter goes up and only shows a square of blank brass. Set the hand prism into its holder in Pattern Well first."}}},
  {false, {{"MS-TRANSIT-CLOCK", "turn arrival dial", "MS_TRANSIT_DIAL", "You turn the arrival to meet the chipped mark. T", false}, {"MS-LAST-PLATFORM", "open dispatch shutter", "MS_TRANSIT_DONE", "The open shutter shows the arrival time and a na", "The display has no arrival to show. Read the timetable and set the arrival dial on the Transit Clock before opening the shutter."}}},
  {false, {{"MS-LAMP-NOOK", "close lamp hood", "MS_ROOF_DIM", "You close it down to a slit. The steps stay legi", false}, {"MS-SIDELINE-WALK", "open sight shutter", "MS_ROOF_SIGHT", "You open it and watch the public line give way t", false}, {"MS-WATCHMANS-TURN", "lower watch flag", "MS_ROOF_DONE", "The watch flag slips out of sight. Anybody who w", "The flag stays raised: see the sideline through the sight shutter and close the lamp hood until the steps are dim."}}},
},
{{"MS-CLERKS-BALCONY", "up", "MS-GREY-STAIRS", "down"}, {"MS-COLD-STORE", "up", "MS-OFF-DUTY-ROOM", "down"}, {"MS-FAR-DAIS", "up", "MS-SKY-COURT", "down"}},
{"east", "tilt lens", "take spool", "west", "north", "put spool in basin", "push stud", "push memorial key"},
"ENDING: A MINUTE FOR THE LIVING",
{"You know now how a reply can differ without erasing what came first.", "You leave the recovered sound present but do not give it a public label.", "The interval is measured without sending another person’s silence through the city.", "The marks show a difference without naming the person who made it.", "For once the register does not treat an empty place as a failure.", "Somebody can stay after the watch without the city having to know."}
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
local current = "ADMISSIONS"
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
    assert(c.id:find("museum.annex.",1,true), "unexpected choice in district: " .. c.id)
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
    if flag == "MS_SHOP_GLASS" then
      fragment("put practice lead in prism holder", "Only the hand prism fits")
      assert(not w.env[flag] and w.env.INQ(w.env.MS_PRACTICE_LEAD, w.env.WINNER))
    elseif flag == "MS_DOME_FEED" then
      fragment("raise feed switch", "safety pin")
      assert(not w.env[flag])
    elseif flag == "MS_ROOF_DONE" then
      visit("MS-LAMP-NOOK")
      fragment("open lamp hood", "lights the opposite stairs")
      visit(id)
      fragment(command, "flag stays raised")
      assert(not w.env[flag])
      visit("MS-LAMP-NOOK")
      fragment("close lamp hood", "close it down to a slit")
      visit(id)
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
    fragment(typed, expected)
    if flag == "MS_TRANSIT_DONE" then
      assert(w.env.FSETQ(w.env.MS_DISPATCH_SHUTTER, w.env.OPENBIT))
      fragment("look", "raised dispatch shutter")
      fragment("close dispatch shutter", "brass catch keeps the shutter raised")
      assert(w.env.MS_TRANSIT_DONE and w.env.FSETQ(w.env.MS_DISPATCH_SHUTTER, w.env.OPENBIT))
    end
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
visit("ADMISSIONS")
for i, command in ipairs(final) do
  local output = w:command(command)
  if i == #final then
    assert(output:find(finalText, 1, true), output)
    for _, line in ipairs(coda) do assert(output:find(line, 1, true), output) end
  end
end
assert(w.finishes == 1)
print(string.format("museum-unsent-signals: %d reachable rooms, %d extra fixture examinations, %d distinct physical responses, %d authored card executions (including %d exits), 6 resolved districts and a full ending",
  n + 4, examined, physical, companion, exits))
