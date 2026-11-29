<ROOM COURT (DESC "Bell Court") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (EAST TO STORE) (NORTH TO SPRING)
 (SOUTH "The path down into the village is behind you. The bell is your job today, so you stay up here in the court.")
 (GLOBAL FOG HOLLOW) (ACTION COURT-F)
      (DOWN TO BL-LOWER-GATE)
      (UP TO BL-FROST-TRELLIS)>
<ROOM STORE (DESC "Reed Store") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO COURT) (ACTION STORE-F)
      (DOWN TO BL-DAMP-STORE-FOOT)
      (UP TO BL-SHELF-HATCH)>
<ROOM SPRING (DESC "Spring Walk") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO COURT) (EAST TO LANDING) (GLOBAL FOG) (ACTION SPRING-F)
      (UP TO BL-WARMING-HUT)>
<ROOM LANDING (DESC "Shutter Landing") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO SPRING)
 (EAST "Beyond the wall the hill drops straight down into the fog. You stay safely on the landing.")
 (GLOBAL FOG HOLLOW) (ACTION LANDING-F)
      (UP TO BL-SHARDS-OF-LIGHT)>


<OBJECT BELL (IN COURT) (DESC "root bell") (SYNONYM BELL ROOT ROOTS SOCKET WOOD RIM HOLE BEAM LEAF LEAVES)
 (ADJECTIVE ROOT THIN OLD HOLLOW)
 (FLAGS NDESCBIT CONTBIT SEARCHBIT OPENBIT SURFACEBIT) (CAPACITY 20)
 (INTERACTIONS "ring,listen,rub,smell,knock") (ACTION BELL-F)>

<OBJECT WICK (IN STORE) (DESC "reed wick") (SYNONYM WICK WICKS REED)
 (ADJECTIVE REED DRY WET DAMP)
 (FDESC "A short reed wick has been laid on the shelf underneath the tile.")
 (FLAGS TAKEBIT) (SIZE 4)
 (INTERACTIONS "wave,smell;PUT:TROUGH,BELL") (ACTION WICK-F)>

<OBJECT TILE (IN STORE) (DESC "signal tile") (SYNONYM TILE SIGN DIAGRAM PICTURE PICTURES PAINT)
 (ADJECTIVE SIGNAL PAINTED OLD)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read,rub,knock") (ACTION TILE-F)>

<OBJECT SPOUT (IN SPRING) (DESC "turning spout") (SYNONYM SPOUT TAP PIPE PIN MOUTH)
 (ADJECTIVE BRASS TURNING SPRING)
 (FLAGS NDESCBIT) (INTERACTIONS "turn,listen,rub") (ACTION SPOUT-F)>

<OBJECT TROUGH (IN SPRING) (DESC "soaking bowl") (SYNONYM BOWL BASIN TROUGH CRACK)
 (ADJECTIVE SOAKING STONE EMPTY FULL)
 (FLAGS NDESCBIT CONTBIT SEARCHBIT OPENBIT SURFACEBIT) (CAPACITY 20)
 (INTERACTIONS "listen,drink") (ACTION TROUGH-F)>

<OBJECT SHUTTER (IN LANDING) (DESC "frost shutter") (SYNONYM SHUTTER HATCH PEG FROST)
 (ADJECTIVE FROST OLD SQUARE)
 (FLAGS NDESCBIT DOORBIT)
 (INTERACTIONS "open,close,listen,knock") (ACTION SHUTTER-F)>

<OBJECT BUNDLES (IN STORE) (DESC "reed bundles") (SYNONYM BUNDLES BUNDLE REEDS)
 (ADJECTIVE REED CUT TIED)
 (FLAGS NDESCBIT PLURALBIT) (ACTION BUNDLES-F)>

<OBJECT FOG (IN LOCAL-GLOBALS) (DESC "fog") (SYNONYM FOG MIST DRAFT SKY)
 (ADJECTIVE WHITE COLD)
 (FLAGS NDESCBIT) (INTERACTIONS "listen,smell,rub") (ACTION FOG-F)>

<OBJECT HOLLOW (IN LOCAL-GLOBALS) (DESC "hollow") (SYNONYM HOLLOW VILLAGE NEIGHBORS LAMP)
 (ADJECTIVE FOGGY OTHER)
 (FLAGS NDESCBIT) (ACTION HOLLOW-F)>

<OBJECT COURT-YARD (IN COURT) (DESC "cobbled yard") (SYNONYM YARD COURT COBBLES WALLS WALL MOSS DOORWAY)
 (ADJECTIVE COBBLED STONE LOW MOSSY)
 (FLAGS NDESCBIT) (ACTION COURT-YARD-F)>

<OBJECT STORE-SHED (IN STORE) (DESC "shed") (SYNONYM SHED STORE SHELF CORNERS WALL GRASS ROOF)
 (ADJECTIVE NARROW DUSTY DRY)
 (FLAGS NDESCBIT) (ACTION STORE-SHED-F)>

<OBJECT SPRING-LEDGE (IN SPRING) (DESC "mossy ledge") (SYNONYM LEDGE HILLSIDE HILL ROCK ROCKS STEPS MOSS)
 (ADJECTIVE MOSSY STONE)
 (FLAGS NDESCBIT) (ACTION SPRING-LEDGE-F)>

<OBJECT WATER (IN SPRING) (DESC "spring water") (SYNONYM WATER SPRING STREAM PICTURE)
 (ADJECTIVE SPRING COLD RUNNING)
 (FLAGS NDESCBIT) (ACTION WATER-F)>

<OBJECT PLATFORM (IN LANDING) (DESC "stone platform") (SYNONYM PLATFORM LANDING EDGE STEPS WALL CORNERS)
 (ADJECTIVE STONE LITTLE)
 (FLAGS NDESCBIT) (ACTION PLATFORM-F)>

;"End of world data."

; === VILLAGES OF THE HOLLOW ===

; === LAMPS OF THE NEAR VILLAGE ===

<ROOM BL-LOWER-GATE (IN ROOMS) (DESC "Lower Gate") (FLAGS RLANDBIT ONBIT)
 (LDESC "Soft fog gathers in the grooves where the new gate meets the old wall. A rope handle hangs close to the children's side. Paths lead north to Ash Bakehouse, east to Shaded Jeweler, south to Elbow Wall, west to Hand Lamp Bridge, and up to Bell Court.")
 (NORTH TO BL-ASH-BAKEHOUSE) (EAST TO BL-SHADED-JEWELER) (SOUTH TO BL-ELBOW-WALL) (WEST TO BL-HAND-LAMP-BRIDGE) (UP TO COURT)>

<ROOM BL-ASH-BAKEHOUSE (IN ROOMS) (DESC "Ash Bakehouse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Warm ash smells sweeter than the bread that was baked in it. An iron peel leans across the oven opening, holding up a little brick. To the west your mother is working at the kneading table. Paths lead south to Lower Gate and north to Notches in the Stair.")
 (SOUTH TO BL-LOWER-GATE) (NORTH TO BL-NOTCHES-IN-THE-STAIR) (WEST TO BL-KNEADING-ROOM)>

<ROOM BL-NOTCHES-IN-THE-STAIR (IN ROOMS) (DESC "Notches in the Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stone has been rubbed shiny in three separate places near the base. A white boundary tablet stands flush with the last step. Paths lead south to Ash Bakehouse and east to First Lamp Step.")
 (SOUTH TO BL-ASH-BAKEHOUSE) (EAST TO BL-FIRST-LAMP-STEP)>

<ROOM BL-FIRST-LAMP-STEP (IN ROOMS) (DESC "First Lamp Step") (FLAGS RLANDBIT ONBIT)
 (LDESC "A wind warms one ankle and chills the other. A low lamp cup sits in a scraped cradle where a big flame would not fit. Paths lead west to Notches in the Stair and south to Shaded Jeweler.")
 (WEST TO BL-NOTCHES-IN-THE-STAIR) (SOUTH TO BL-SHADED-JEWELER)>

<ROOM BL-SHADED-JEWELER (IN ROOMS) (DESC "Shaded Jeweler") (FLAGS RLANDBIT ONBIT)
 (LDESC "A stray thread burns like copper when it catches the afternoon light. A tin lantern hood has a slit too wide for one flame. Paths lead north to First Lamp Step, west to Lower Gate, and east to Chalk Crawl.")
 (NORTH TO BL-FIRST-LAMP-STEP) (WEST TO BL-LOWER-GATE) (EAST TO BL-CHALK-CRAWL)>

<ROOM BL-CHALK-CRAWL (IN ROOMS) (DESC "Chalk Crawl") (FLAGS RLANDBIT ONBIT)
 (LDESC "The ground is warm enough to smell of wet chalk. A wax span line is stretched against the spongy wall. Paths lead west to Shaded Jeweler and south to Bridge Alcove.")
 (WEST TO BL-SHADED-JEWELER) (SOUTH TO BL-BRIDGE-ALCOVE)>

<ROOM BL-BRIDGE-ALCOVE (IN ROOMS) (DESC "Bridge Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "Someone carved a foot-sized hollow to stand in out of the wind. A square mask covers part of one square opening. Paths lead north to Chalk Crawl and west to Elbow Wall.")
 (NORTH TO BL-CHALK-CRAWL) (WEST TO BL-ELBOW-WALL)>

<ROOM BL-ELBOW-WALL (IN ROOMS) (DESC "Elbow Wall") (FLAGS RLANDBIT ONBIT)
 (LDESC "One stone points into the path like a bent elbow. A spare brass collar is warm from the day's last light. Paths lead east to Bridge Alcove, north to Lower Gate, and south to Rest Seat.")
 (EAST TO BL-BRIDGE-ALCOVE) (NORTH TO BL-LOWER-GATE) (SOUTH TO BL-REST-SEAT)>

<ROOM BL-REST-SEAT (IN ROOMS) (DESC "Rest Seat") (FLAGS RLANDBIT ONBIT)
 (LDESC "The seat stands far enough back from the path for two feet to meet without touching. A heavy felt footpad preserves a strip of dry stone. Paths lead north to Elbow Wall and west to Watchman's Nook.")
 (NORTH TO BL-ELBOW-WALL) (WEST TO BL-WATCHMAN-S-NOOK)>

<ROOM BL-WATCHMAN-S-NOOK (IN ROOMS) (DESC "Watchman's Nook") (FLAGS RLANDBIT ONBIT)
 (LDESC "Damp rings widen around a series of little peg holes. A dark rattle holds three dry pebbles. Paths lead east to Rest Seat and north to Hand Lamp Bridge.")
 (EAST TO BL-REST-SEAT) (NORTH TO BL-HAND-LAMP-BRIDGE)>

<ROOM BL-HAND-LAMP-BRIDGE (IN ROOMS) (DESC "Hand Lamp Bridge") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bridge rail is mottled green where everyone has crossed with a wet sleeve. A three-window cover rests on the lit near lamp. A little ramp goes north under the rail. Paths lead south to Watchman's Nook and east to Lower Gate.")
 (SOUTH TO BL-WATCHMAN-S-NOOK) (EAST TO BL-LOWER-GATE) (NORTH TO BL-SLOPING-RAMP)>

; === ROOF GARDENS ===

<ROOM BL-FROST-TRELLIS (IN ROOMS) (DESC "Frost Trellis") (FLAGS RLANDBIT ONBIT)
 (LDESC "The upright wood smells of a wet green bean. One pliant rib has slipped free of the highest weaving. Paths lead north to Green Tile Shelf, east to Garden Sink, northwest to Roof Bed Signal, and down to Bell Court.")
 (NORTH TO BL-GREEN-TILE-SHELF) (EAST TO BL-GARDEN-SINK) (NW TO BL-ROOF-BED-SIGNAL) (DOWN TO COURT)>

<ROOM BL-GREEN-TILE-SHELF (IN ROOMS) (DESC "Green Tile Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Frost is white on the shaded side of the shelf, translucent in the sun. A green tile lies against the living branch. Paths lead south to Frost Trellis and up to Shadow Stool.")
 (SOUTH TO BL-FROST-TRELLIS) (UP TO BL-SHADOW-STOOL)>

<ROOM BL-SHADOW-STOOL (IN ROOMS) (DESC "Shadow Stool") (FLAGS RLANDBIT ONBIT)
 (LDESC "Each leg touches a different dry mark. A narrow turntable lifts the stool one slat higher than the rest of the roof. Paths lead down to Green Tile Shelf and east to Passage of Tangles.")
 (DOWN TO BL-GREEN-TILE-SHELF) (EAST TO BL-PASSAGE-OF-TANGLES)>

<ROOM BL-PASSAGE-OF-TANGLES (IN ROOMS) (DESC "Passage of Tangles") (FLAGS RLANDBIT ONBIT)
 (LDESC "A billow of damp grass breaks into the shape of the passage. A frayed tassel stretches across it at waist height. Paths lead west to Shadow Stool and down to Walled Pots.")
 (WEST TO BL-SHADOW-STOOL) (DOWN TO BL-WALLED-POTS)>

<ROOM BL-WALLED-POTS (IN ROOMS) (DESC "Walled Pots") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pebbles rattle even under the softest wind. An unglazed trough sits in a shallow groove, warmer than the wall. Paths lead up to Passage of Tangles and east to Practice Leaf Rail.")
 (UP TO BL-PASSAGE-OF-TANGLES) (EAST TO BL-PRACTICE-LEAF-RAIL)>

<ROOM BL-PRACTICE-LEAF-RAIL (IN ROOMS) (DESC "Practice Leaf Rail") (FLAGS RLANDBIT ONBIT)
 (LDESC "The rail is just damp enough to darken a sleeve. A folded test leaf rests under the thinnest of three clips. Paths lead west to Walled Pots and south to Garden Sink. The rail extends east through a roof slit.")
 (WEST TO BL-WALLED-POTS) (SOUTH TO BL-GARDEN-SINK) (EAST TO BL-WIND-SLOT)>

<ROOM BL-GARDEN-SINK (IN ROOMS) (DESC "Garden Sink") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stone pipe is warm at the end, icy further up. A stiff rose tap moves against a felt cushion. Paths lead north to Practice Leaf Rail, south to Pale Leeward, and west to Frost Trellis.")
 (NORTH TO BL-PRACTICE-LEAF-RAIL) (SOUTH TO BL-PALE-LEEWARD) (WEST TO BL-FROST-TRELLIS)>

<ROOM BL-PALE-LEEWARD (IN ROOMS) (DESC "Pale Leeward") (FLAGS RLANDBIT ONBIT)
 (LDESC "The fog leaves the top of the wall and runs slowly back to the plants. A glass baffle stops it reaching the lowest tender stem. Paths lead north to Garden Sink and west to Leaf Catcher.")
 (NORTH TO BL-GARDEN-SINK) (WEST TO BL-LEAF-CATCHER)>

<ROOM BL-LEAF-CATCHER (IN ROOMS) (DESC "Leaf Catcher") (FLAGS RLANDBIT ONBIT)
 (LDESC "The air goes still between two low banks of pots. A knit landing net wears one white strand across the top. Paths lead east to Pale Leeward and north to Dew Watch. A narrow stair descends behind the net.")
 (EAST TO BL-PALE-LEEWARD) (NORTH TO BL-DEW-WATCH) (DOWN TO BL-KNITTER-STEP)>

<ROOM BL-DEW-WATCH (IN ROOMS) (DESC "Dew Watch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Droplets stand one deep along a narrow wooden ridge. A silver gutter runs out on the first side facing the hollow. Paths lead south to Leaf Catcher and west to Roof Bed Signal.")
 (SOUTH TO BL-LEAF-CATCHER) (WEST TO BL-ROOF-BED-SIGNAL)>

<ROOM BL-ROOF-BED-SIGNAL (IN ROOMS) (DESC "Roof Bed Signal") (FLAGS RLANDBIT ONBIT)
 (LDESC "A faded groove in the soil follows the shape of an S. A woven marker has a pale turn of thread showing on only one side. Paths lead east to Dew Watch and southeast to Frost Trellis.")
 (EAST TO BL-DEW-WATCH) (SE TO BL-FROST-TRELLIS)>

; === CANAL REEDS ===

<ROOM BL-DAMP-STORE-FOOT (IN ROOMS) (DESC "Damp Store Foot") (FLAGS RLANDBIT ONBIT)
 (LDESC "The wooden steps smell of river water, not rain. A boot scraper wears a dark green band half way up its teeth. Paths lead west to Tile Weir, north to Sleeve Rack, east to Bend Pedal, and up to Reed Store.")
 (WEST TO BL-TILE-WEIR) (NORTH TO BL-SLEEVE-RACK) (EAST TO BL-BEND-PEDAL) (UP TO STORE)>

<ROOM BL-TILE-WEIR (IN ROOMS) (DESC "Tile Weir") (FLAGS RLANDBIT ONBIT)
 (LDESC "River grit circles softly on the bedrock. A rounded gate marker moves when a strong eddy hits the foot of the bank. Paths lead east to Damp Store Foot and west to Reed Ledger.")
 (EAST TO BL-DAMP-STORE-FOOT) (WEST TO BL-REED-LEDGER)>

<ROOM BL-REED-LEDGER (IN ROOMS) (DESC "Reed Ledger") (FLAGS RLANDBIT ONBIT)
 (LDESC "The cover of the book has a faint stiff crest where it got wet once. A plank ledger rests in a carved slot above the wet line. Paths lead east to Tile Weir and north to Quiet Sonar.")
 (EAST TO BL-TILE-WEIR) (NORTH TO BL-QUIET-SONAR)>

<ROOM BL-QUIET-SONAR (IN ROOMS) (DESC "Quiet Sonar") (FLAGS RLANDBIT ONBIT)
 (LDESC "A stone's bounce returns in a low hollow sound. The small plumb bob on its cord rests against a shallow scratch. Paths lead south to Reed Ledger and north to Reed Splitter.")
 (SOUTH TO BL-REED-LEDGER) (NORTH TO BL-REED-SPLITTER)>

<ROOM BL-REED-SPLITTER (IN ROOMS) (DESC "Reed Splitter") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bed of long curls keeps feet dry on the damp stone. A bone separator lies flat on a warm burlap wrap. Paths lead south to Quiet Sonar and east to Sleeve Rack.")
 (SOUTH TO BL-QUIET-SONAR) (EAST TO BL-SLEEVE-RACK)>

<ROOM BL-SLEEVE-RACK (IN ROOMS) (DESC "Sleeve Rack") (FLAGS RLANDBIT ONBIT)
 (LDESC "Bundles click quietly enough to sound like rain on a far-off roof. A brown binding lies wrapped beside one slender straight reed. Paths lead west to Reed Splitter, east to Wet Test Chair, and south to Damp Store Foot.")
 (WEST TO BL-REED-SPLITTER) (EAST TO BL-WET-TEST-CHAIR) (SOUTH TO BL-DAMP-STORE-FOOT)>

<ROOM BL-WET-TEST-CHAIR (IN ROOMS) (DESC "Wet Test Chair") (FLAGS RLANDBIT ONBIT)
 (LDESC "A worn seat stays dry only along the inside seam. A tin basin sits where the next drop catches the most sun. Paths lead west to Sleeve Rack and south to Moored Sketch.")
 (WEST TO BL-SLEEVE-RACK) (SOUTH TO BL-MOORED-SKETCH)>

<ROOM BL-MOORED-SKETCH (IN ROOMS) (DESC "Moored Sketch") (FLAGS RLANDBIT ONBIT)
 (LDESC "The paper smells like a glove lost in the river. A slate outline has been retouched wherever the horn gave way. Paths lead north to Wet Test Chair and south to Bend Pedal.")
 (NORTH TO BL-WET-TEST-CHAIR) (SOUTH TO BL-BEND-PEDAL)>

<ROOM BL-BEND-PEDAL (IN ROOMS) (DESC "Bend Pedal") (FLAGS RLANDBIT ONBIT)
 (LDESC "The planking shines where feet can't dry. A beech treadle leans on a mounting bone rubbed smooth by bindings. Paths lead north to Moored Sketch, east to Far Post Cradle, and west to Damp Store Foot.")
 (NORTH TO BL-MOORED-SKETCH) (EAST TO BL-FAR-POST-CRADLE) (WEST TO BL-DAMP-STORE-FOOT)>

<ROOM BL-FAR-POST-CRADLE (IN ROOMS) (DESC "Far Post Cradle") (FLAGS RLANDBIT ONBIT)
 (LDESC "The dark wraps leave red shadows in the bend of the white cord. A curved holder can spin without pulling on the bank. Paths lead west to Bend Pedal and north to Reedkeeper's Pole.")
 (WEST TO BL-BEND-PEDAL) (NORTH TO BL-REEDKEEPER-S-POLE)>

<ROOM BL-REEDKEEPER-S-POLE (IN ROOMS) (DESC "Reedkeeper's Pole") (FLAGS RLANDBIT ONBIT)
 (LDESC "Dry splinters make the holder rough on its high side. A heel latch keeps the reedkeepers' signal below their deck. Paths lead south to Far Post Cradle.")
 (SOUTH TO BL-FAR-POST-CRADLE)>

; === UPPER REED WALK ===

<ROOM BL-SHELF-HATCH (IN ROOMS) (DESC "Shelf Hatch") (FLAGS RLANDBIT ONBIT)
 (LDESC "A thin dust of reeds lies where a warm loft starts above a closed store. A slotted hatch is hinged along its short side. Paths lead east to Wrap Crossing, northwest to Shelter Table, south to Upturned Tile, and down to Reed Store.")
 (EAST TO BL-WRAP-CROSSING) (NW TO BL-SHELTER-TABLE) (SOUTH TO BL-UPTURNED-TILE) (DOWN TO STORE)>

<ROOM BL-WRAP-CROSSING (IN ROOMS) (DESC "Wrap Crossing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bundle skids like an eel whenever the loft breathes. A wool binding crosses the loose ends without folding any of them. Paths lead west to Shelf Hatch and north to Lot Marks.")
 (WEST TO BL-SHELF-HATCH) (NORTH TO BL-LOT-MARKS)>

<ROOM BL-LOT-MARKS (IN ROOMS) (DESC "Lot Marks") (FLAGS RLANDBIT ONBIT)
 (LDESC "Names are scratched in an unusually low board. A dove-grey tag hangs below the word SHELTER, not below the numbered marks. Paths lead south to Wrap Crossing and east to Drying Beam.")
 (SOUTH TO BL-WRAP-CROSSING) (EAST TO BL-DRYING-BEAM)>

<ROOM BL-DRYING-BEAM (IN ROOMS) (DESC "Drying Beam") (FLAGS RLANDBIT ONBIT)
 (LDESC "One line of reeds dry faster than the rest when the wind gets under it. A flat elbow peg sticks out below the thinnest one. Paths lead west to Lot Marks and up to Rib Bed.")
 (WEST TO BL-LOT-MARKS) (UP TO BL-RIB-BED)>

<ROOM BL-RIB-BED (IN ROOMS) (DESC "Rib Bed") (FLAGS RLANDBIT ONBIT)
 (LDESC "Sweeping the floor here would bury the very small shoots beneath the dust. A grooved rib bed holds marks for little fingers. Paths lead down to Drying Beam and west to Felt Lid Case.")
 (DOWN TO BL-DRYING-BEAM) (WEST TO BL-FELT-LID-CASE)>

<ROOM BL-FELT-LID-CASE (IN ROOMS) (DESC "Felt Lid Case") (FLAGS RLANDBIT ONBIT)
 (LDESC "Old glue leaves a stripe under the felt. A sewn bellows sits in a gap no wider than a wrist. Paths lead east to Rib Bed and west to Rain Silk.")
 (EAST TO BL-RIB-BED) (WEST TO BL-RAIN-SILK)>

<ROOM BL-RAIN-SILK (IN ROOMS) (DESC "Rain Silk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The curtain lets enough water in to make long drips without letting the drops hit anyone. A hem weight is smooth on its dry side. Paths lead east to Felt Lid Case and down to Shelter Table.")
 (EAST TO BL-FELT-LID-CASE) (DOWN TO BL-SHELTER-TABLE)>

<ROOM BL-SHELTER-TABLE (IN ROOMS) (DESC "Shelter Table") (FLAGS RLANDBIT ONBIT)
 (LDESC "Three tiny bowls keep the table from pulling toward the wall. A notched reed comb stands upright in the shallowest one. Paths lead up to Rain Silk, south to White Curtain, and southeast to Shelf Hatch.")
 (UP TO BL-RAIN-SILK) (SOUTH TO BL-WHITE-CURTAIN) (SE TO BL-SHELF-HATCH)>

<ROOM BL-WHITE-CURTAIN (IN ROOMS) (DESC "White Curtain") (FLAGS RLANDBIT ONBIT)
 (LDESC "A square of unlaced cloth is warm as cheek skin in the sheltered air. A loose shuttle hangs between two loops. Paths lead north to Shelter Table and west to Upturned Tile.")
 (NORTH TO BL-SHELTER-TABLE) (WEST TO BL-UPTURNED-TILE)>

<ROOM BL-UPTURNED-TILE (IN ROOMS) (DESC "Upturned Tile") (FLAGS RLANDBIT ONBIT)
 (LDESC "A grey tile has its painted side pressed into warm wood. A three-toothed rake lies in its shallow groove. Paths lead east to White Curtain, up to Waiting Arch, and north to Shelf Hatch.")
 (EAST TO BL-WHITE-CURTAIN) (UP TO BL-WAITING-ARCH) (NORTH TO BL-SHELF-HATCH)>

<ROOM BL-WAITING-ARCH (IN ROOMS) (DESC "Waiting Arch") (FLAGS RLANDBIT ONBIT)
 (LDESC "A sound reaches you here gently, like someone speaking under their breath. A soft armature holds three bands open on the dry side. Paths lead down to Upturned Tile.")
 (DOWN TO BL-UPTURNED-TILE)>

; === SPRING HOUSES ===

<ROOM BL-WARMING-HUT (IN ROOMS) (DESC "Warming Hut") (FLAGS RLANDBIT ONBIT)
 (LDESC "A rock retains the day's warmth behind the hut, even as its front cools. A small thermometer has two knots where the cord rubbed against the rock. Paths lead south to Spring Secret, north to Day-Seal Lane, east to Cottage Thread, and down to Spring Walk.")
 (SOUTH TO BL-SPRING-SECRET) (NORTH TO BL-DAY-SEAL-LANE) (EAST TO BL-COTTAGE-THREAD) (DOWN TO SPRING)>

<ROOM BL-SPRING-SECRET (IN ROOMS) (DESC "Spring Secret") (FLAGS RLANDBIT ONBIT)
 (LDESC "A second thread of water vanishes under a dry ledge. A fluted pipe is stamped with an unreadable line of tiny dots. Paths lead north to Warming Hut and east to Drop Cell.")
 (NORTH TO BL-WARMING-HUT) (EAST TO BL-DROP-CELL)>

<ROOM BL-DROP-CELL (IN ROOMS) (DESC "Drop Cell") (FLAGS RLANDBIT ONBIT)
 (LDESC "A stone panel sweats into clear air. A drip pan is lower on one side by just one lump of clay. Paths lead west to Spring Secret and up to Stepping Stone.")
 (WEST TO BL-SPRING-SECRET) (UP TO BL-STEPPING-STONE)>

<ROOM BL-STEPPING-STONE (IN ROOMS) (DESC "Stepping Stone") (FLAGS RLANDBIT ONBIT)
 (LDESC "The middle of the stone is warmer than both edges. A birch splint wedges the near end away from the spongy floor. Paths lead down to Drop Cell and west to Roundhouse Gauge.")
 (DOWN TO BL-DROP-CELL) (WEST TO BL-ROUNDHOUSE-GAUGE)>

<ROOM BL-ROUNDHOUSE-GAUGE (IN ROOMS) (DESC "Roundhouse Gauge") (FLAGS RLANDBIT ONBIT)
 (LDESC "The inside wall glows a little where the sun hit it at noon. A two-way screw belongs to the spur that crosses the hollow. Paths lead east to Stepping Stone and north to Ice Screw Yard.")
 (EAST TO BL-STEPPING-STONE) (NORTH TO BL-ICE-SCREW-YARD)>

<ROOM BL-ICE-SCREW-YARD (IN ROOMS) (DESC "Ice Screw Yard") (FLAGS RLANDBIT ONBIT)
 (LDESC "Clear grains of old ice look like grains of sugar. A cork collar fits loosely around a seized peg. Paths lead south to Roundhouse Gauge and east to Sluice Steps.")
 (SOUTH TO BL-ROUNDHOUSE-GAUGE) (EAST TO BL-SLUICE-STEPS)>

<ROOM BL-SLUICE-STEPS (IN ROOMS) (DESC "Sluice Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "The sound of running water grows louder as the steps get lower. An elbow stopper carries a crosshatch groove on its wet side. Paths lead west to Ice Screw Yard and down to Cottage Thread.")
 (WEST TO BL-ICE-SCREW-YARD) (DOWN TO BL-COTTAGE-THREAD)>

<ROOM BL-COTTAGE-THREAD (IN ROOMS) (DESC "Cottage Thread") (FLAGS RLANDBIT ONBIT)
 (LDESC "A brick has its dry side up in the middle of the flow. A grooved lever keeps the silver water from disappearing before it reaches the low spurs. Paths lead up to Sluice Steps, north to Wet Foot Cup, and west to Warming Hut.")
 (UP TO BL-SLUICE-STEPS) (NORTH TO BL-WET-FOOT-CUP) (WEST TO BL-WARMING-HUT)>

<ROOM BL-WET-FOOT-CUP (IN ROOMS) (DESC "Wet Foot Cup") (FLAGS RLANDBIT ONBIT)
 (LDESC "Water leaves small waves on the wood that a hand can follow. A brown dipping cup stands on the dry half. Paths lead south to Cottage Thread and west to Day-Seal Lane.")
 (SOUTH TO BL-COTTAGE-THREAD) (WEST TO BL-DAY-SEAL-LANE)>

<ROOM BL-DAY-SEAL-LANE (IN ROOMS) (DESC "Day-Seal Lane") (FLAGS RLANDBIT ONBIT)
 (LDESC "Three red roof tiles stand where the cottage gate used to be. A small sealing stamp rests above the plate for the final check. Paths lead east to Wet Foot Cup, west to Far-Cottage Valve, and south to Warming Hut.")
 (EAST TO BL-WET-FOOT-CUP) (WEST TO BL-FAR-COTTAGE-VALVE) (SOUTH TO BL-WARMING-HUT)>

<ROOM BL-FAR-COTTAGE-VALVE (IN ROOMS) (DESC "Far-Cottage Valve") (FLAGS RLANDBIT ONBIT)
 (LDESC "A line of ripples reaches the border of dry land. A final balance valve holds the spurs even on both sides of the hollow. Paths lead east to Day-Seal Lane.")
 (EAST TO BL-DAY-SEAL-LANE)>

; === RIDGE OF LISTENING ===

<ROOM BL-SHARDS-OF-LIGHT (IN ROOMS) (DESC "Shards of Light") (FLAGS RLANDBIT ONBIT)
 (LDESC "Gravel clicks through the cracks and leaves small triangles of light. A rope cleat is stiff on the side that faces down. Paths lead west to Double Echo Case, east to Quiet Turn, north to Ridge Listening Rail, and down to Shutter Landing.")
 (WEST TO BL-DOUBLE-ECHO-CASE) (EAST TO BL-QUIET-TURN) (NORTH TO BL-RIDGE-LISTENING-RAIL) (DOWN TO LANDING)>

<ROOM BL-DOUBLE-ECHO-CASE (IN ROOMS) (DESC "Double Echo Case") (FLAGS RLANDBIT ONBIT)
 (LDESC "The air is clear enough to hear the grain in the wood. A copper sounding plate stands at the end of the least windy path. Paths lead east to Shards of Light and up to Hanging Grip.")
 (EAST TO BL-SHARDS-OF-LIGHT) (UP TO BL-HANGING-GRIP)>

<ROOM BL-HANGING-GRIP (IN ROOMS) (DESC "Hanging Grip") (FLAGS RLANDBIT ONBIT)
 (LDESC "The ladder smells of flax after the wet air gets into it. A loose hand-loop lies flat below the most slippery step. Paths lead down to Double Echo Case and east to Weather Seat.")
 (DOWN TO BL-DOUBLE-ECHO-CASE) (EAST TO BL-WEATHER-SEAT)>

<ROOM BL-WEATHER-SEAT (IN ROOMS) (DESC "Weather Seat") (FLAGS RLANDBIT ONBIT)
 (LDESC "A folding seat swings as far as the cold side of the rail. A hinge pin is low enough to touch without leaving the step. Paths lead west to Hanging Grip and north to Second-Sound Frame.")
 (WEST TO BL-HANGING-GRIP) (NORTH TO BL-SECOND-SOUND-FRAME)>

<ROOM BL-SECOND-SOUND-FRAME (IN ROOMS) (DESC "Second-Sound Frame") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bright window opens through the fog only one breath at a time. A horn pivot faces down toward your own bell. Paths lead south to Weather Seat and up to Counting Wall.")
 (SOUTH TO BL-WEATHER-SEAT) (UP TO BL-COUNTING-WALL)>

<ROOM BL-COUNTING-WALL (IN ROOMS) (DESC "Counting Wall") (FLAGS RLANDBIT ONBIT)
 (LDESC "Stone dust sweetens the air like a sharpened piece of chalk. A scored board has a deep channel down its left side. Paths lead down to Second-Sound Frame and east to Hanging Sleeve.")
 (DOWN TO BL-SECOND-SOUND-FRAME) (EAST TO BL-HANGING-SLEEVE)>

<ROOM BL-HANGING-SLEEVE (IN ROOMS) (DESC "Hanging Sleeve") (FLAGS RLANDBIT ONBIT)
 (LDESC "The ridge air comes through a sleeve with a soft snoring sound. A black gasket wraps its mouth like a worn-out collar. Paths lead west to Counting Wall and south to Watcher Seat.")
 (WEST TO BL-COUNTING-WALL) (SOUTH TO BL-WATCHER-SEAT)>

<ROOM BL-WATCHER-SEAT (IN ROOMS) (DESC "Watcher Seat") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two smooth steps reach a seat out of the white air. A willow baffle protects the far side without closing it. Paths lead north to Hanging Sleeve and down to Shelter Coat Rail.")
 (NORTH TO BL-HANGING-SLEEVE) (DOWN TO BL-SHELTER-COAT-RAIL)>

<ROOM BL-SHELTER-COAT-RAIL (IN ROOMS) (DESC "Shelter Coat Rail") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stone keeps the rain from the inward edge of the rail. A felt coat patch is still attached where no coat hangs. Paths lead up to Watcher Seat and west to Quiet Turn.")
 (UP TO BL-WATCHER-SEAT) (WEST TO BL-QUIET-TURN)>

<ROOM BL-QUIET-TURN (IN ROOMS) (DESC "Quiet Turn") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wet footprints turn together away from the steepest edge. A red hood lies collapsed across one square of dry wood. Paths lead east to Shelter Coat Rail, south to Ridge Listening Rail, and west to Shards of Light.")
 (EAST TO BL-SHELTER-COAT-RAIL) (SOUTH TO BL-RIDGE-LISTENING-RAIL) (WEST TO BL-SHARDS-OF-LIGHT)>

<ROOM BL-RIDGE-LISTENING-RAIL (IN ROOMS) (DESC "Ridge Listening Rail") (FLAGS RLANDBIT ONBIT)
 (LDESC "A sheltered rail feels warm against the stiff side of your hand. A grooved listening reed points the other way from the expected echo. Paths lead north to Quiet Turn and south to Shards of Light. East, a narrow Felt Walk follows a low shelter wall.")
 (NORTH TO BL-QUIET-TURN) (SOUTH TO BL-SHARDS-OF-LIGHT) (EAST TO BL-FELT-WALK)>


; === FIXTURES: VILLAGES OF THE HOLLOW ===

; === LAMPS OF THE NEAR VILLAGE FIXTURES ===

<OBJECT BL-ROPE-HANDLE (IN BL-LOWER-GATE) (DESC "rope handle")
 (SYNONYM HANDLE LOOP PULL) (ADJECTIVE ROPE)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-ROPE-HANDLE-F)>

<OBJECT BL-IRON-PEEL (IN BL-ASH-BAKEHOUSE) (DESC "iron peel")
 (SYNONYM PADDLE PEEL SHOVEL) (ADJECTIVE IRON)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION BL-IRON-PEEL-F)>

<OBJECT BL-WHITE-BOUNDARY-TABLET (IN BL-NOTCHES-IN-THE-STAIR) (DESC "white boundary tablet")
 (SYNONYM PLAQUE STONE TABLET) (ADJECTIVE BOUNDARY WHITE)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION BL-WHITE-BOUNDARY-TABLET-F)>

<OBJECT BL-LOW-LAMP-CUP (IN BL-FIRST-LAMP-STEP) (DESC "low lamp cup")
 (SYNONYM CUP LAMP VESSEL) (ADJECTIVE LAMP LOW)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-LOW-LAMP-CUP-F)>

<OBJECT BL-TIN-LANTERN-HOOD (IN BL-SHADED-JEWELER) (DESC "tin lantern hood")
 (SYNONYM HOOD SHADE) (ADJECTIVE LANTERN TIN)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-TIN-LANTERN-HOOD-F)>

<OBJECT BL-WAX-SPAN-LINE (IN BL-CHALK-CRAWL) (DESC "wax span line")
 (SYNONYM LINE STRING) (ADJECTIVE SPAN WAX)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-WAX-SPAN-LINE-F)>

<OBJECT BL-SQUARE-MASK (IN BL-BRIDGE-ALCOVE) (DESC "square mask")
 (SYNONYM MASK MODEL) (ADJECTIVE SQUARE)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION BL-SQUARE-MASK-F)>

<OBJECT BL-BRASS-COLLAR (IN BL-ELBOW-WALL) (DESC "brass collar")
 (SYNONYM BAND COLLAR SLEEVE) (ADJECTIVE BRASS)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-BRASS-COLLAR-F)>

<OBJECT BL-FELT-FOOTPAD (IN BL-REST-SEAT) (DESC "felt footpad")
 (SYNONYM FOOTPAD MAT PAD) (ADJECTIVE FELT)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-FELT-FOOTPAD-F)>

<OBJECT BL-DARK-RATTLE (IN BL-WATCHMAN-S-NOOK) (DESC "dark rattle")
 (SYNONYM RATTLE SHAKER SIGNAL) (ADJECTIVE DARK)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION BL-DARK-RATTLE-F)>

<OBJECT BL-THREE-WINDOW-COVER (IN BL-HAND-LAMP-BRIDGE) (DESC "three-window cover")
 (SYNONYM COVER LID SCREEN) (ADJECTIVE THREE-WINDOW)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-THREE-WINDOW-COVER-F)>

; === ROOF GARDENS FIXTURES ===

<OBJECT BL-PLIANT-RIB (IN BL-FROST-TRELLIS) (DESC "pliant rib")
 (SYNONYM RIB SLAT STRIP) (ADJECTIVE PLIANT)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-PLIANT-RIB-F)>

<OBJECT BL-GREEN-TILE (IN BL-GREEN-TILE-SHELF) (DESC "green tile")
 (SYNONYM DIAGRAM MARKER TILE) (ADJECTIVE GREEN)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION BL-GREEN-TILE-F)>

<OBJECT BL-NARROW-TURNTABLE (IN BL-SHADOW-STOOL) (DESC "narrow turntable")
 (SYNONYM DISC SWIVEL TURNTABLE) (ADJECTIVE NARROW)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-NARROW-TURNTABLE-F)>

<OBJECT BL-FRAYED-TASSEL (IN BL-PASSAGE-OF-TANGLES) (DESC "frayed tassel")
 (SYNONYM MARKER RIBBON TASSEL) (ADJECTIVE FRAYED)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-FRAYED-TASSEL-F)>

<OBJECT BL-UNGLAZED-TROUGH (IN BL-WALLED-POTS) (DESC "unglazed trough")
 (SYNONYM PLANTER TROUGH) (ADJECTIVE UNGLAZED)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-UNGLAZED-TROUGH-F)>

<OBJECT BL-PRACTICE-RAIL (IN BL-PRACTICE-LEAF-RAIL) (DESC "practice rail")
 (SYNONYM RAIL CLIP CLIPS) (ADJECTIVE PRACTICE LEAF THIN LOOSE)
 (FLAGS NDESCBIT) (ACTION BL-PRACTICE-RAIL-F)>

<OBJECT BL-FOLDED-TEST-LEAF (IN BL-PRACTICE-LEAF-RAIL) (DESC "folded test leaf")
 (SYNONYM DUMMY LEAF PRACTICE) (ADJECTIVE FOLDED TEST)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-FOLDED-TEST-LEAF-F)>

<OBJECT BL-STIFF-ROSE-TAP (IN BL-GARDEN-SINK) (DESC "stiff rose tap")
 (SYNONYM SPIGOT TAP VALVE) (ADJECTIVE ROSE STIFF)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-STIFF-ROSE-TAP-F)>

<OBJECT BL-GLASS-BAFFLE (IN BL-PALE-LEEWARD) (DESC "glass baffle")
 (SYNONYM BAFFLE PANEL SHIELD) (ADJECTIVE GLASS)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-GLASS-BAFFLE-F)>

<OBJECT BL-KNIT-LANDING-NET (IN BL-LEAF-CATCHER) (DESC "knit landing net")
 (SYNONYM BASKET MESH NET STRAND) (ADJECTIVE KNIT LANDING WHITE)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 20) (INTERACTIONS "raise") (ACTION BL-KNIT-LANDING-NET-F)>

<OBJECT BL-SILVER-GUTTER (IN BL-DEW-WATCH) (DESC "silver gutter")
 (SYNONYM CHANNEL GUTTER) (ADJECTIVE SILVER)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION BL-SILVER-GUTTER-F)>

<OBJECT BL-WOVEN-MARKER (IN BL-ROOF-BED-SIGNAL) (DESC "woven marker")
 (SYNONYM INDICATOR MARKER RIBBON) (ADJECTIVE WOVEN)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-WOVEN-MARKER-F)>

; === CANAL REEDS FIXTURES ===

<OBJECT BL-BOOT-SCRAPER (IN BL-DAMP-STORE-FOOT) (DESC "boot scraper")
 (SYNONYM COMB GRATE SCRAPER) (ADJECTIVE BOOT)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-BOOT-SCRAPER-F)>

<OBJECT BL-ROUNDED-GATE-MARKER (IN BL-TILE-WEIR) (DESC "rounded gate marker")
 (SYNONYM MARKER POST SIGN) (ADJECTIVE GATE ROUNDED)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-ROUNDED-GATE-MARKER-F)>

<OBJECT BL-PLANK-LEDGER (IN BL-REED-LEDGER) (DESC "plank ledger")
 (SYNONYM LEDGER LOG REGISTER) (ADJECTIVE PLANK)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION BL-PLANK-LEDGER-F)>

<OBJECT BL-SMALL-PLUMB-BOB (IN BL-QUIET-SONAR) (DESC "small plumb bob")
 (SYNONYM BOB SINKER WEIGHT) (ADJECTIVE PLUMB SMALL)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION BL-SMALL-PLUMB-BOB-F)>

<OBJECT BL-BONE-SEPARATOR (IN BL-REED-SPLITTER) (DESC "bone separator")
 (SYNONYM SEPARATOR SPREADER TOOL) (ADJECTIVE BONE)
 (FLAGS NDESCBIT) (INTERACTIONS "raise") (ACTION BL-BONE-SEPARATOR-F)>

<OBJECT BL-BROWN-BINDING (IN BL-SLEEVE-RACK) (DESC "brown binding")
 (SYNONYM BINDING SLEEVE WRAP) (ADJECTIVE BROWN)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-BROWN-BINDING-F)>

<OBJECT BL-TIN-BASIN (IN BL-WET-TEST-CHAIR) (DESC "tin basin")
 (SYNONYM BASIN BATH BOWL) (ADJECTIVE TIN)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-TIN-BASIN-F)>

<OBJECT BL-SLATE-OUTLINE (IN BL-MOORED-SKETCH) (DESC "slate outline")
 (SYNONYM DRAWING OUTLINE SLATE) (ADJECTIVE SLATE)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-SLATE-OUTLINE-F)>

<OBJECT BL-BEECH-TREADLE (IN BL-BEND-PEDAL) (DESC "beech treadle")
 (SYNONYM PEDAL STEP TREADLE) (ADJECTIVE BEECH)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-BEECH-TREADLE-F)>

<OBJECT BL-CURVED-HOLDER (IN BL-FAR-POST-CRADLE) (DESC "curved holder")
 (SYNONYM CRADLE HOLDER STAND) (ADJECTIVE CURVED)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-CURVED-HOLDER-F)>

<OBJECT BL-HEEL-LATCH (IN BL-REEDKEEPER-S-POLE) (DESC "heel latch")
 (SYNONYM CATCH LATCH LOCK) (ADJECTIVE HEEL)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION BL-HEEL-LATCH-F)>

; === UPPER REED WALK FIXTURES ===

<OBJECT BL-SLOTTED-HATCH (IN BL-SHELF-HATCH) (DESC "slotted hatch")
 (SYNONYM HATCH LID PANEL) (ADJECTIVE SLOTTED)
 (FLAGS NDESCBIT DOORBIT) (INTERACTIONS "open") (ACTION BL-SLOTTED-HATCH-F)>

<OBJECT BL-WOOL-BINDING (IN BL-WRAP-CROSSING) (DESC "wool binding")
 (SYNONYM BAND BINDING WRAP) (ADJECTIVE WOOL)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-WOOL-BINDING-F)>

<OBJECT BL-DOVE-GREY-TAG (IN BL-LOT-MARKS) (DESC "dove-grey tag")
 (SYNONYM LABEL TAG TICKET) (ADJECTIVE DOVE-GREY)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION BL-DOVE-GREY-TAG-F)>

<OBJECT BL-FLAT-ELBOW-PEG (IN BL-DRYING-BEAM) (DESC "flat elbow peg")
 (SYNONYM BRACE PEG PIN) (ADJECTIVE ELBOW FLAT)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-FLAT-ELBOW-PEG-F)>

<OBJECT BL-GROOVED-RIB-BED (IN BL-RIB-BED) (DESC "grooved rib bed")
 (SYNONYM BED BOARD RACK) (ADJECTIVE GROOVED RIB)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-GROOVED-RIB-BED-F)>

<OBJECT BL-SEWN-BELLOWS (IN BL-FELT-LID-CASE) (DESC "sewn bellows")
 (SYNONYM BELLOWS POUCH PUFFER) (ADJECTIVE SEWN)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-SEWN-BELLOWS-F)>

<OBJECT BL-HEM-WEIGHT (IN BL-RAIN-SILK) (DESC "hem weight")
 (SYNONYM LEAD SINK WEIGHT) (ADJECTIVE HEM)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION BL-HEM-WEIGHT-F)>

<OBJECT BL-NOTCHED-REED-COMB (IN BL-SHELTER-TABLE) (DESC "notched reed comb")
 (SYNONYM COMB SPACER) (ADJECTIVE NOTCHED REED)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-NOTCHED-REED-COMB-F)>

<OBJECT BL-LOOSE-SHUTTLE (IN BL-WHITE-CURTAIN) (DESC "loose shuttle")
 (SYNONYM BOBBIN SHUTTLE) (ADJECTIVE LOOSE)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-LOOSE-SHUTTLE-F)>

<OBJECT BL-THREE-TOOTHED-RAKE (IN BL-UPTURNED-TILE) (DESC "three-toothed rake")
 (SYNONYM PRONG RAKE) (ADJECTIVE THREE-TOOTHED)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-THREE-TOOTHED-RAKE-F)>

<OBJECT BL-SOFT-ARMATURE (IN BL-WAITING-ARCH) (DESC "soft armature")
 (SYNONYM ARMATURE FRAME RIB) (ADJECTIVE SOFT)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-SOFT-ARMATURE-F)>

; === SPRING HOUSES FIXTURES ===

<OBJECT BL-SMALL-THERMOMETER (IN BL-WARMING-HUT) (DESC "small thermometer")
 (SYNONYM GLASS METER THERMOMETER) (ADJECTIVE SMALL)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION BL-SMALL-THERMOMETER-F)>

<OBJECT BL-FLUTED-PIPE (IN BL-SPRING-SECRET) (DESC "fluted pipe")
 (SYNONYM CONDUIT PIPE TUBE) (ADJECTIVE FLUTED)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION BL-FLUTED-PIPE-F)>

<OBJECT BL-DRIP-PAN (IN BL-DROP-CELL) (DESC "drip pan")
 (SYNONYM PAN PLATE TRAY) (ADJECTIVE DRIP)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-DRIP-PAN-F)>

<OBJECT BL-BIRCH-SPLINT (IN BL-STEPPING-STONE) (DESC "birch splint")
 (SYNONYM SHIM SPLINT WEDGE) (ADJECTIVE BIRCH)
 (FLAGS NDESCBIT) (INTERACTIONS "raise") (ACTION BL-BIRCH-SPLINT-F)>

<OBJECT BL-TWO-WAY-SCREW (IN BL-ROUNDHOUSE-GAUGE) (DESC "two-way screw")
 (SYNONYM SCREW VALVE) (ADJECTIVE TWO-WAY)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-TWO-WAY-SCREW-F)>

<OBJECT BL-CORK-COLLAR (IN BL-ICE-SCREW-YARD) (DESC "cork collar")
 (SYNONYM COLLAR RING SLEEVE) (ADJECTIVE CORK)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-CORK-COLLAR-F)>

<OBJECT BL-ELBOW-STOPPER (IN BL-SLUICE-STEPS) (DESC "elbow stopper")
 (SYNONYM PLUG STOP STOPPER) (ADJECTIVE ELBOW)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-ELBOW-STOPPER-F)>

<OBJECT BL-GROOVED-LEVER (IN BL-COTTAGE-THREAD) (DESC "grooved lever")
 (SYNONYM HANDLE LEVER) (ADJECTIVE GROOVED)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-GROOVED-LEVER-F)>

<OBJECT BL-BROWN-DIPPING-CUP (IN BL-WET-FOOT-CUP) (DESC "brown dipping cup")
 (SYNONYM CUP LADLE SCOOP) (ADJECTIVE BROWN DIPPING)
 (FLAGS NDESCBIT) (INTERACTIONS "smell") (ACTION BL-BROWN-DIPPING-CUP-F)>

<OBJECT BL-SMALL-SEALING-STAMP (IN BL-DAY-SEAL-LANE) (DESC "small sealing stamp")
 (SYNONYM DIE MARK STAMP) (ADJECTIVE SEALING SMALL)
 (FLAGS NDESCBIT) (INTERACTIONS "press") (ACTION BL-SMALL-SEALING-STAMP-F)>

<OBJECT BL-FINAL-BALANCE-VALVE (IN BL-FAR-COTTAGE-VALVE) (DESC "final balance valve")
 (SYNONYM COCK DIVIDER VALVE) (ADJECTIVE BALANCE FINAL)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-FINAL-BALANCE-VALVE-F)>

; === RIDGE OF LISTENING FIXTURES ===

<OBJECT BL-ROPE-CLEAT (IN BL-SHARDS-OF-LIGHT) (DESC "rope cleat")
 (SYNONYM ANCHOR CLEAT HOLDER) (ADJECTIVE ROPE)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-ROPE-CLEAT-F)>

<OBJECT BL-COPPER-SOUNDING-PLATE (IN BL-DOUBLE-ECHO-CASE) (DESC "copper sounding plate")
 (SYNONYM DISC GONG PLATE) (ADJECTIVE COPPER SOUNDING)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION BL-COPPER-SOUNDING-PLATE-F)>

<OBJECT BL-LOOSE-HAND-LOOP (IN BL-HANGING-GRIP) (DESC "loose hand-loop")
 (SYNONYM GRIP HAND-LOOP STRAP) (ADJECTIVE LOOSE)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-LOOSE-HAND-LOOP-F)>

<OBJECT BL-HINGE-PIN (IN BL-WEATHER-SEAT) (DESC "hinge pin")
 (SYNONYM AXLE PIN) (ADJECTIVE HINGE)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-HINGE-PIN-F)>

<OBJECT BL-HORN-PIVOT (IN BL-SECOND-SOUND-FRAME) (DESC "horn pivot")
 (SYNONYM HORN MOUNT PIVOT) (ADJECTIVE HORN)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-HORN-PIVOT-F)>

<OBJECT BL-SCORED-BOARD (IN BL-COUNTING-WALL) (DESC "scored board")
 (SYNONYM BOARD SCORE TALLY) (ADJECTIVE SCORED)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION BL-SCORED-BOARD-F)>

<OBJECT BL-BLACK-GASKET (IN BL-HANGING-SLEEVE) (DESC "black gasket")
 (SYNONYM GASKET RUBBER SEAL) (ADJECTIVE BLACK)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-BLACK-GASKET-F)>

<OBJECT BL-WILLOW-BAFFLE (IN BL-WATCHER-SEAT) (DESC "willow baffle")
 (SYNONYM BAFFLE SCREEN SHIELD) (ADJECTIVE WILLOW)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-WILLOW-BAFFLE-F)>

<OBJECT BL-FELT-COAT-PATCH (IN BL-SHELTER-COAT-RAIL) (DESC "felt coat patch")
 (SYNONYM CLOTH PATCH) (ADJECTIVE COAT FELT)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-FELT-COAT-PATCH-F)>

<OBJECT BL-RED-HOOD (IN BL-QUIET-TURN) (DESC "red hood")
 (SYNONYM COVER HOOD SHADE) (ADJECTIVE RED)
 (FLAGS NDESCBIT) (INTERACTIONS "raise") (ACTION BL-RED-HOOD-F)>

<OBJECT BL-GROOVED-LISTENING-REED (IN BL-RIDGE-LISTENING-RAIL) (DESC "grooved listening reed")
 (SYNONYM HORN REED) (ADJECTIVE GROOVED LISTENING)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION BL-GROOVED-LISTENING-REED-F)>

;"The roof's small, walkable test range."

<ROOM BL-WIND-SLOT (IN ROOMS) (DESC "Wind Slot") (FLAGS RLANDBIT ONBIT)
 (LDESC "The roof slit is closed to birds but open to wind. Below it, a launch board carries three fingernail dents where children once held their practice leaves down. A curved wooden catch sticks out from the board. The rail steps back west. Across the roof south is a knitter’s stair.")
 (WEST TO BL-PRACTICE-LEAF-RAIL) (SOUTH TO BL-KNITTER-STEP)>

<ROOM BL-KNITTER-STEP (IN ROOMS) (DESC "Knitter’s Step") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two cords run through a split ring here. The white cord climbs west and up to the landing net. The dun one hangs down to a snarl of twigs on the snag shelf. You can climb up to the net, go down to the shelf, or return north to the wind slot.")
 (UP TO BL-LEAF-CATCHER) (DOWN TO BL-SNAG-SHELF) (NORTH TO BL-WIND-SLOT)>

<ROOM BL-SNAG-SHELF (IN ROOMS) (DESC "Snag Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "You are below the lip of the pots. From here the roof looks less like a garden than a shelf of muddy bottoms. Knitting cord is loosely wound beside the lower step, where windblown leaves snag. The knitter’s step is up.")
 (UP TO BL-KNITTER-STEP)>

<OBJECT BL-LAUNCH-BOARD (IN BL-WIND-SLOT) (DESC "launch board")
 (SYNONYM BOARD RAMP) (ADJECTIVE LAUNCH WOODEN)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 20) (ACTION BL-LAUNCH-BOARD-F)>

<OBJECT BL-THUMB-CATCH (IN BL-WIND-SLOT) (DESC "wooden catch")
 (SYNONYM CATCH RELEASE) (ADJECTIVE WOODEN CURVED)
 (FLAGS NDESCBIT) (ACTION BL-THUMB-CATCH-F)>

<OBJECT BL-RUSSET-LEAF (IN BL-LAUNCH-BOARD) (DESC "russet practice leaf")
 (SYNONYM LEAF PRACTICE) (ADJECTIVE RUSSET PRACTICE PAPER)
 (FLAGS TAKEBIT) (INTERACTIONS "PUT-ON:BL-LAUNCH-BOARD") (ACTION BL-RUSSET-LEAF-F)>

<OBJECT BL-SPLIT-RING (IN BL-KNITTER-STEP) (DESC "split ring")
 (SYNONYM RING GUIDE) (ADJECTIVE SPLIT)
 (FLAGS NDESCBIT) (ACTION BL-SPLIT-RING-F)>

<OBJECT BL-WHITE-LINE (IN BL-KNITTER-STEP) (DESC "white cord")
 (SYNONYM CORD LINE) (ADJECTIVE WHITE UPPER)
 (FLAGS NDESCBIT) (ACTION BL-KNITTER-LINE-F)>

<OBJECT BL-DUN-LINE (IN BL-KNITTER-STEP) (DESC "dun cord")
 (SYNONYM CORD LINE) (ADJECTIVE DUN LOWER)
 (FLAGS NDESCBIT) (ACTION BL-KNITTER-LINE-F)>

<OBJECT BL-SNAG-CORD (IN BL-SNAG-SHELF) (DESC "dun snag cord")
 (SYNONYM CORD TWINE TWIGS) (ADJECTIVE DUN SNAG KNITTING)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 20) (ACTION BL-SNAG-CORD-F)>

;"The tapping walk. No new barriers between these paths."

<ROOM BL-FELT-WALK (IN ROOMS) (DESC "Felt Walk") (FLAGS RLANDBIT ONBIT)
 (WEST TO BL-RIDGE-LISTENING-RAIL) (EAST TO BL-KNOCKING-ARCH) (NORTH TO BL-DRY-CUBBY)
 (LDESC "The shelter wall comes only to your shoulder, but its far face is padded thickly. Someone has set a heel stone where two people could stop without blocking the path. The ridge listening rail is west, the old knocking arch east, and a dry cubby in the wall opens north.")>

<OBJECT BL-HEEL-STONE (IN BL-FELT-WALK) (DESC "heel stone")
 (SYNONYM STONE) (ADJECTIVE HEEL FLAT)
 (FLAGS NDESCBIT) (ACTION BL-HEEL-STONE-F)>

<ROOM BL-DRY-CUBBY (IN ROOMS) (DESC "Dry Cubby") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BL-FELT-WALK) (EAST TO BL-WAITERS-LEDGE)
 (LDESC "A stitched felt tongue rests on a drying peg, far enough under the low ceiling to stay out of the rain. The path back to Felt Walk is south; a shallow step goes east to the waiters' ledge.")>

<OBJECT BL-FELT-TONGUE (IN BL-DRY-CUBBY) (DESC "felt tongue")
 (SYNONYM TONGUE PAD) (ADJECTIVE FELT STITCHED DRY)
 (FLAGS NDESCBIT TAKEBIT) (SIZE 2)
 (INTERACTIONS "PUT:BL-TAP-BLOCK") (ACTION BL-FELT-TONGUE-F)>

<ROOM BL-KNOCKING-ARCH (IN ROOMS) (DESC "Knocking Arch") (FLAGS RLANDBIT ONBIT)
 (WEST TO BL-FELT-WALK) (EAST TO BL-REED-MOUTH) (NORTH TO BL-WAITERS-LEDGE)
 (LDESC "Someone has rounded the top of this little arch to the height of a child. A pearwood tapping block is set into its curve. A hand can cover its little socket, but wind comes through the deep gap below. Felt Walk is west, the reed mouth east, and the waiters' ledge north.")>

<OBJECT BL-TAP-BLOCK (IN BL-KNOCKING-ARCH) (DESC "tapping block")
 (SYNONYM BLOCK SOCKET WOOD) (ADJECTIVE TAPPING TAP PEARWOOD)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION BL-TAP-BLOCK-F)>

<ROOM BL-REED-MOUTH (IN ROOMS) (DESC "Reed Mouth") (FLAGS RLANDBIT ONBIT)
 (WEST TO BL-KNOCKING-ARCH) (NORTH TO BL-SLEEPERS-WINDOW)
 (LDESC "A bundle of fixed reeds points out and down, no more than a hand's length beyond the stone. The old arch is west. North, past a corner of the shelter, a shuttered window faces the near village.")>

<OBJECT BL-FIXED-REEDS (IN BL-REED-MOUTH) (DESC "fixed reeds")
 (SYNONYM REEDS REED MOUTH) (ADJECTIVE FIXED REED BOUND)
 (FLAGS NDESCBIT PLURALBIT) (ACTION BL-FIXED-REEDS-F)>

<ROOM BL-SLEEPERS-WINDOW (IN ROOMS) (DESC "Sleepers' Window") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BL-REED-MOUTH) (WEST TO BL-WAITERS-LEDGE)
 (LDESC "The lower half of this little window is clouded by someone's breath on the inside. A piece of folded cloth keeps the top pane from rattling. The reed mouth is south. The waiters' ledge is west.")>

<OBJECT BL-SLEEPERS-PANE (IN BL-SLEEPERS-WINDOW) (DESC "clouded pane")
 (SYNONYM PANE WINDOW GLASS) (ADJECTIVE CLOUDED LOWER)
 (FLAGS NDESCBIT) (ACTION BL-SLEEPERS-PANE-F)>

<ROOM BL-WAITERS-LEDGE (IN ROOMS) (DESC "Waiters' Ledge") (FLAGS RLANDBIT ONBIT)
 (WEST TO BL-DRY-CUBBY) (SOUTH TO BL-KNOCKING-ARCH) (EAST TO BL-SLEEPERS-WINDOW)
 (LDESC "There is just room to stand still with your hands in your sleeves. Someone has set a little sounding bowl on the wall, lips turned out across the hollow. The dry cubby is west, the knocking arch south, and the sleepers' window east.")>

<OBJECT BL-SOUNDING-BOWL (IN BL-WAITERS-LEDGE) (DESC "sounding bowl")
 (SYNONYM BOWL DISH) (ADJECTIVE SOUNDING LITTLE)
 (FLAGS NDESCBIT) (ACTION BL-SOUNDING-BOWL-F)>

;"The corner where bread cools slowly."

<ROOM BL-KNEADING-ROOM (IN ROOMS) (DESC "Kneading Room") (FLAGS RLANDBIT ONBIT)
 (EAST TO BL-ASH-BAKEHOUSE) (WEST TO BL-FLOUR-THRESHOLD)
 (LDESC "Your mother is rubbing the flour off the kneading table with the flat of her hand. The loaves used to reach the table's little scar. Today's made a floury outline barely bigger than a saucer. East is the bakehouse. A threshold white with flour leads west.")>

<ROOM BL-FLOUR-THRESHOLD (IN ROOMS) (DESC "Flour Threshold") (FLAGS RLANDBIT ONBIT)
 (EAST TO BL-KNEADING-ROOM) (WEST TO BL-PANTRY-WINDOW) (DOWN TO BL-LOW-BENCH)
 (LDESC "Small footprints in the flour go halfway towards the sill and then turn back to the warm boards. The kneading room is east. A window niche is west, or you can take the two shallow steps down to a bench.")>

<ROOM BL-PANTRY-WINDOW (IN ROOMS) (DESC "Pantry Window") (FLAGS RLANDBIT ONBIT)
 (EAST TO BL-FLOUR-THRESHOLD) (GLOBAL BL-GRAN BL-SUPPER-SPARROW BL-SUPPER-CRUMBS) (ACTION BL-GRAN-VIEW-F)>

<ROOM BL-LOW-BENCH (IN ROOMS) (DESC "Low Bench") (FLAGS RLANDBIT ONBIT)
 (UP TO BL-FLOUR-THRESHOLD) (SOUTH TO BL-SLOPING-RAMP)
 (GLOBAL BL-SUPPER-SPARROW BL-SUPPER-CRUMBS) (ACTION BL-GRAN-VIEW-F)>

<ROOM BL-SLOPING-RAMP (IN ROOMS) (DESC "Sloping Ramp") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BL-LOW-BENCH) (SOUTH TO BL-HAND-LAMP-BRIDGE)
 (LDESC "Two of the floorboards have been laid rough side up, so wet boots can get a hold without anyone having to ask for a hand. The low bench is north. Hand Lamp Bridge is down the slope to the south.")>

<OBJECT BL-MOTHER (IN BL-KNEADING-ROOM) (DESC "Mother")
 (SYNONYM MOTHER MUM BAKER) (FLAGS ACTORBIT NDESCBIT) (ACTION BL-MOTHER-F)>

<OBJECT BL-GRAN (IN BL-LOW-BENCH) (DESC "Gran")
 (SYNONYM GRAN GRANDMA GRANDMOTHER)
 (FLAGS ACTORBIT NDESCBIT) (INTERACTIONS "GIVE:BL-SUPPER-LOAF,BL-LOAF-HEEL,BL-LOAF-HEART")
 (ACTION BL-GRAN-F)>

<OBJECT BL-SILL-WICKET (IN BL-PANTRY-WINDOW) (DESC "open wicket")
 (SYNONYM WICKET SILL) (ADJECTIVE OPEN LITTLE PANTRY)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 30) (ACTION BL-SILL-WICKET-F)>

<OBJECT BL-SUPPER-LOAF (IN BL-KNEADING-ROOM) (DESC "little loaf")
 (SYNONYM LOAF BREAD) (ADJECTIVE LITTLE WARM SUPPER)
 (FDESC "A little loaf is cooling near the scar.")
 (FLAGS TAKEBIT FOODBIT) (ACTION BL-SUPPER-LOAF-F)>

<OBJECT BL-LOAF-HEEL (DESC "crusty heel")
 (SYNONYM CRUST HEEL END) (ADJECTIVE HARD CRUSTY)
 (FLAGS TAKEBIT FOODBIT) (ACTION BL-LOAF-HEEL-F)>

<OBJECT BL-LOAF-HEART (DESC "soft middle")
 (SYNONYM MIDDLE CENTER CENTRE) (ADJECTIVE SOFT FLUFFY)
 (FLAGS TAKEBIT FOODBIT) (ACTION BL-LOAF-HEART-F)>

;"BREAD first names an actual loaf. When it is divided, the topic becomes available to ASK without entering physical scope."
<OBJECT BL-BREAD-TOPIC (DESC "bread") (SYNONYM BREAD) (FLAGS NDESCBIT)>

<OBJECT BL-SUPPER-SPARROW (IN LOCAL-GLOBALS) (DESC "sparrow")
 (SYNONYM SPARROW BIRD) (ADJECTIVE LITTLE SMALL)
 (FLAGS NDESCBIT INVISIBLE) (ACTION BL-SUPPER-SPARROW-F)>

<OBJECT BL-SUPPER-CRUMBS (IN LOCAL-GLOBALS) (DESC "bread crumbs")
 (SYNONYM CRUMBS CRUMB) (ADJECTIVE BREAD LITTLE)
 (FLAGS NDESCBIT INVISIBLE PLURALBIT) (ACTION BL-SUPPER-CRUMBS-F)>
