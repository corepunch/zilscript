<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT LAND>

<GLOBAL MUG-SEEN <>>

<GLOBAL TALLY-READ <>>

<GLOBAL PLATE-READ <>>

<GLOBAL LENS-READY <>>

<GLOBAL EBB-ENDING <>>

<GLOBAL SCORE-MAX 60>
<GLOBAL RANKINGS
    <LTABLE "Stranger on the Causeway"
         "Keeper's Guest"
         "Tide Watcher"
         "Shore Witness"
         "Rook of the Ebb">>

<ROOM CAUSEWAY (DESC "Drowned Causeway") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (NORTH TO HALL) (SOUTH TO EBB-DRIFT-TONGUE) (WEST TO EBB-SLIP-1) (EAST TO EBB-FARE-1) (ACTION CAUSEWAY-F)>

<ROOM HALL (DESC "The Waiting Hall") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO CAUSEWAY) (WEST TO KITCHEN) (EAST TO OFFICE) (NORTH TO LANTERN-LANDING) (GLOBAL ESTAIRS) (NW TO EBB-KEEP-1) (NE TO EBB-PATTERN-ALCOVE) (ACTION HALL-F)>

<ROOM KITCHEN (DESC "Cold Kitchen") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (EAST TO HALL) (WEST TO EBB-AID-1) (ACTION KITCHEN-F)>

<ROOM OFFICE (DESC "Tally Office") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO HALL) (EAST TO EBB-WIRE-1) (NORTH TO EBB-GLASS-STEP) (ACTION OFFICE-F)>

<ROOM LANTERN-LANDING (DESC "Lantern Landing") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO HALL) (UP TO LANTERN) (GLOBAL ESTAIRS) (EAST TO EBB-PUMP-1) (ACTION EBB-LANTERN-LANDING-F)>

<ROOM LANTERN (DESC "Lantern Room") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (DOWN TO LANTERN-LANDING) (EAST TO GALLERY) (ACTION LANTERN-F)>

<ROOM GALLERY (DESC "The Outside Gallery") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO LANTERN) (EAST TO EBB-WITNESS-1) (ACTION GALLERY-F)>

<OBJECT EBENCH (IN HALL) (DESC "waiting bench")
 (SYNONYM BENCH SEAT WOOD) (ADJECTIVE WAITING WOODEN) (FLAGS NDESCBIT) (ACTION EBENCH-F)>

<OBJECT EKIT (IN CAUSEWAY) (DESC "Kit")
 (SYNONYM KIT BROTHER) (ADJECTIVE YOUNGER) (FLAGS ACTORBIT NDESCBIT) (ACTION EKIT-F)>

<OBJECT EMUG (IN KITCHEN) (DESC "child's mug")
 (SYNONYM MUG CUP HANDLE GLAZE) (ADJECTIVE CHILD CHILD'S WHITE SMALL) (FLAGS NDESCBIT READBIT) (ACTION EMUG-F)>

<OBJECT ETALLY (IN OFFICE) (DESC "tally sheet")
 (SYNONYM SHEET TALLY LIST BOARD LINE MARGIN HANDWRITING INITIALS VINEGAR) (ADJECTIVE OLD TALLY STRUCK THIRD) (FLAGS NDESCBIT READBIT) (ACTION ETALLY-F)>

<OBJECT EPLATE (IN LANTERN-LANDING) (DESC "signal plate")
 (SYNONYM PLATE INSTRUCTION INSTRUCTIONS) (ADJECTIVE SIGNAL BRASS) (FLAGS NDESCBIT READBIT) (ACTION EPLATE-F)>

<OBJECT ESHUT (IN LANTERN) (DESC "shutter")
 (SYNONYM SHUTTER PANEL CATCH) (ADJECTIVE SEAWARD NARROW IRON) (FLAGS NDESCBIT CONTBIT) (ACTION ESHUT-F)>

<OBJECT ELENS (IN LANTERN) (DESC "signal lens")
 (SYNONYM LENS GLASS RIM NOTCH BERTH BEAM) (ADJECTIVE SIGNAL VIOLET EXTRA EMPTY) (FLAGS NDESCBIT TURNBIT) (ACTION ELENS-F)>

<OBJECT EBELL (IN GALLERY) (DESC "witness bell")
 (SYNONYM BELL GONG) (ADJECTIVE WITNESS BRASS) (FLAGS NDESCBIT) (ACTION EBELL-F)>

<OBJECT EBRAKE (IN GALLERY) (DESC "clapper brake")
 (SYNONYM BRAKE CLAPPER HANDLE) (ADJECTIVE CLAPPER BRASS) (FLAGS NDESCBIT INVISIBLE) (ACTION EBRAKE-F)>

<OBJECT ERANGE (IN KITCHEN) (DESC "iron range")
 (SYNONYM RANGE STOVE OVEN LEDGE) (ADJECTIVE IRON BLACK COLD) (FLAGS NDESCBIT) (ACTION ERANGE-F)>

<OBJECT EWATER (IN LANTERN-LANDING) (DESC "water")
 (SYNONYM WATER BEADS DROPS WALL) (ADJECTIVE CREEPING LANDING) (FLAGS NDESCBIT) (ACTION EWATER-F)>

<OBJECT ECAUSE (IN CAUSEWAY) (DESC "causeway")
 (SYNONYM CAUSEWAY ROAD STONES MORTAR SEAWEED WEED) (ADJECTIVE STONE RAISED) (FLAGS NDESCBIT) (ACTION ECAUSE-F)>

<OBJECT ESEA (IN CAUSEWAY) (DESC "sea")
 (SYNONYM SEA WATER FLATS TIDE FERRY BOAT) (ADJECTIVE TIDAL BLACK) (FLAGS NDESCBIT) (ACTION ESEA-F)>

<OBJECT EHOUSE (IN CAUSEWAY) (DESC "house")
 (SYNONYM HOUSE WINDOW) (ADJECTIVE LIT) (FLAGS NDESCBIT) (ACTION EHOUSE-F)>

<OBJECT EPANE (IN HALL) (DESC "broken pane")
 (SYNONYM PANE WINDOW RAIN RAG FRAME) (ADJECTIVE BROKEN) (FLAGS NDESCBIT) (ACTION EPANE-F)>

<OBJECT EBAG (IN HALL) (DESC "bag")
 (SYNONYM BAG) (ADJECTIVE CANVAS KIT'S) (FLAGS NDESCBIT) (ACTION EBAG-F)>

<OBJECT ESTAIRS (IN LOCAL-GLOBALS) (DESC "wooden stairs")
 (SYNONYM STAIRS STAIR STAIRCASE) (ADJECTIVE HALL LANDING WOODEN) (FLAGS NDESCBIT PLURALBIT CLIMBBIT) (ACTION ESTAIRS-F)>

<OBJECT ELADDER (IN LANTERN-LANDING) (DESC "ladder")
 (SYNONYM LADDER RUNGS HATCH) (ADJECTIVE IRON LANDING SHORT) (FLAGS NDESCBIT CLIMBBIT) (ACTION ELADDER-F)>

<OBJECT EMOON (IN KITCHEN) (DESC "moonlight")
 (SYNONYM MOONLIGHT MOON STRIP WINDOW) (ADJECTIVE KITCHEN) (FLAGS NDESCBIT) (ACTION EMOON-F)>

<OBJECT EWINDOWS (IN LANTERN) (DESC "windows")
 (SYNONYM WINDOWS WINDOW RAIN PANES SEA FERRY BOAT) (FLAGS NDESCBIT PLURALBIT) (ACTION EWINDOWS-F)>

<OBJECT EGALLERY (IN GALLERY) (DESC "gallery")
 (SYNONYM GALLERY WALKWAY ROOF RAIL WIND) (ADJECTIVE OUTSIDE NARROW) (FLAGS NDESCBIT) (ACTION EGALLERY-F)>

; The rescue shore

<ROOM EBB-SLIP-1 (IN ROOMS) (DESC "Slipway Steps") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-SLIP-1-LOOK)
 (WEST TO EBB-SLIP-2) (SOUTH TO EBB-SLIP-8 IF EBB-SLIP-8-USED ELSE "The connecting way is still closed. Take the open way around.") (EAST TO CAUSEWAY)>
<OBJECT EBB-SLIP-1-FIX (IN EBB-SLIP-1) (DESC "launch drum")
 (SYNONYM DRUM ROLLER) (ADJECTIVE LAUNCH RUSTED) (FLAGS NDESCBIT TURNBIT)
 (ACTION EBB-SLIP-1-FIX-F)>

<ROOM EBB-SLIP-2 (IN ROOMS) (DESC "Brake Canopy") (FLAGS RLANDBIT ONBIT)
 (LDESC "One plank overhead keeps a strip of weather off the bronze launch pawl. The Slipway Steps are to the east, with the Rescue Shed to the west.")
 (EAST TO EBB-SLIP-1) (WEST TO EBB-SLIP-3)>
<OBJECT EBB-SLIP-2-FIX (IN EBB-SLIP-2) (DESC "launch pawl")
 (SYNONYM PAWL BRAKE) (ADJECTIVE LAUNCH BRONZE) (FLAGS NDESCBIT)
 (ACTION EBB-SLIP-2-FIX-F)>

<ROOM EBB-SLIP-3 (IN ROOMS) (DESC "Rescue Shed") (FLAGS RLANDBIT ONBIT)
 (LDESC "Everything that could float was hung high here. At the height of a child's shoulder hangs one patched cork float. The Brake Canopy is to the east, with the Tally Post to the south.")
 (EAST TO EBB-SLIP-2) (SOUTH TO EBB-SLIP-4)>
<OBJECT EBB-SLIP-3-FIX (IN EBB-SLIP-3) (DESC "cork float")
 (SYNONYM FLOAT CORK LIFEBUOY) (ADJECTIVE CORK PATCHED) (FLAGS NDESCBIT)
 (ACTION EBB-SLIP-3-FIX-F)>

<ROOM EBB-SLIP-4 (IN ROOMS) (DESC "Tally Post") (FLAGS RLANDBIT ONBIT)
 (LDESC "The tide line is drowned in semicircles around a white peg. The Rescue Shed is to the north, with the Life-line Arch to the east.")
 (NORTH TO EBB-SLIP-3) (EAST TO EBB-SLIP-5)>
<OBJECT EBB-SLIP-4-FIX (IN EBB-SLIP-4) (DESC "white peg")
 (SYNONYM PEG TALLY) (ADJECTIVE WHITE WOODEN) (FLAGS NDESCBIT)
 (ACTION EBB-SLIP-4-FIX-F)>

<ROOM EBB-SLIP-5 (IN ROOMS) (DESC "Life-line Arch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Nothing rattles under the arch: a spliced hawser takes even the smallest lash of wind. The Tally Post is to the west, with the Boathook Loft to the east.")
 (WEST TO EBB-SLIP-4) (EAST TO EBB-SLIP-6)>
<OBJECT EBB-SLIP-5-FIX (IN EBB-SLIP-5) (DESC "spliced hawser")
 (SYNONYM HAWSER ROPE LINE) (ADJECTIVE SPLICED HEMP) (FLAGS NDESCBIT)
 (ACTION EBB-SLIP-5-FIX-F)>

<ROOM EBB-SLIP-6 (IN ROOMS) (DESC "Boathook Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "Dry salt stains the ceiling of a loft hardly bigger than a rowing boat. The Life-line Arch is to the west. The Wet Chain Room is above.")
 (WEST TO EBB-SLIP-5) (UP TO EBB-SLIP-7)>
<OBJECT EBB-SLIP-6-FIX (IN EBB-SLIP-6) (DESC "hinged boathook")
 (SYNONYM BOATHOOK HOOK) (ADJECTIVE HINGED BRASS) (FLAGS NDESCBIT CONTBIT)
 (ACTION EBB-SLIP-6-FIX-F)>

<ROOM EBB-SLIP-7 (IN ROOMS) (DESC "Wet Chain Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The dripping chain keeps time against a wall too thick for the sea to get through. The Launch Boundary is to the north. The Boathook Loft is below.")
 (DOWN TO EBB-SLIP-6) (NORTH TO EBB-SLIP-8)>
<OBJECT EBB-SLIP-7-FIX (IN EBB-SLIP-7) (DESC "dripping chain")
 (SYNONYM CHAIN LINKS) (ADJECTIVE DRIPPING WET) (FLAGS NDESCBIT)
 (ACTION EBB-SLIP-7-FIX-F)>

<ROOM EBB-SLIP-8 (IN ROOMS) (DESC "Launch Boundary") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-SLIP-8-LOOK)
 (SOUTH TO EBB-SLIP-7) (WEST TO EBB-SLIP-9) (NORTH TO EBB-SLIP-1 IF EBB-SLIP-8-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT EBB-SLIP-8-FIX (IN EBB-SLIP-8) (DESC "sliding grille")
 (SYNONYM GRILLE BARS SCREEN) (ADJECTIVE SLIDING IRON) (FLAGS NDESCBIT)
 (ACTION EBB-SLIP-8-FIX-F)>

<ROOM EBB-SLIP-9 (IN ROOMS) (DESC "Return Steps") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-BUTTON-LOOK)
 (EAST TO EBB-SLIP-8)
 (NE TO EBB-FARE-8 IF EBB-SLIP-8-USED ELSE "The launch return grille still holds the rope footway across the two shores.")>
<OBJECT EBB-SLIP-9-FIX (IN EBB-SLIP-9) (DESC "soaked button")
 (SYNONYM BUTTON FASTENER) (ADJECTIVE SOAKED COAT) (FLAGS NDESCBIT TAKEBIT) (SIZE 1)
 (ACTION EBB-SLIP-9-FIX-F)>

; The ticket shore

<ROOM EBB-FARE-1 (IN ROOMS) (DESC "Ferry Footbridge") (FLAGS RLANDBIT ONBIT)
 (LDESC "A painted band on the footbridge runs knee-high, where money could be passed from the ferry without stepping ashore. The Ticket Booth is to the east, with the Drowned Causeway to the west.")
 (EAST TO EBB-FARE-2) (WEST TO CAUSEWAY)>
<OBJECT EBB-FARE-1-FIX (IN EBB-FARE-1) (DESC "fare skirting")
 (SYNONYM SKIRTING TRIM BAND) (ADJECTIVE FARE PAINTED BAND) (FLAGS NDESCBIT)
 (ACTION EBB-FARE-1-FIX-F)>

<ROOM EBB-FARE-2 (IN ROOMS) (DESC "Ticket Booth") (FLAGS RLANDBIT ONBIT)
 (LDESC "The horn punch is cold and light against the back of the booth where someone hung it with the jaw open. The Ferry Footbridge is to the west, with the Landing Beam to the east. The Queue Shelter is above.")
 (WEST TO EBB-FARE-1) (UP TO EBB-FARE-3) (EAST TO EBB-FARE-4)>
<OBJECT EBB-FARE-2-FIX (IN EBB-FARE-2) (DESC "horn punch")
 (SYNONYM PUNCH NIPPER) (ADJECTIVE HORN TICKET) (FLAGS NDESCBIT)
 (ACTION EBB-FARE-2-FIX-F)>

<ROOM EBB-FARE-3 (IN ROOMS) (DESC "Queue Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wind combs the wicker screen thinner at the height of a child's head. The way leads down to Ticket Booth.")
 (DOWN TO EBB-FARE-2)>
<OBJECT EBB-FARE-3-FIX (IN EBB-FARE-3) (DESC "wicker screen")
 (SYNONYM SCREEN DIVIDER) (ADJECTIVE WICKER QUEUE) (FLAGS NDESCBIT)
 (ACTION EBB-FARE-3-FIX-F)>

<ROOM EBB-FARE-4 (IN ROOMS) (DESC "Landing Beam") (FLAGS RLANDBIT ONBIT)
 (LDESC "The landing beam is black except at the lead tallyhook, where the ticket collector put his hand every morning. The Ticket Booth is to the west, with the Shore Run to the north. The School Ferry Mooring is below.")
 (WEST TO EBB-FARE-2) (DOWN TO EBB-FARE-5) (NORTH TO EBB-FARE-7)>
<OBJECT EBB-FARE-4-FIX (IN EBB-FARE-4) (DESC "lead tallyhook")
 (SYNONYM TALLYHOOK HOOK) (ADJECTIVE LEAD NUMBERED) (FLAGS NDESCBIT)
 (ACTION EBB-FARE-4-FIX-F)>

<ROOM EBB-FARE-5 (IN ROOMS) (DESC "School Ferry Mooring") (FLAGS RLANDBIT ONBIT)
 (LDESC "An unusually short chain ties the upper rail to a ring at a child's shoulder. Keeper's Turnstile is to the east. The Landing Beam is above.")
 (UP TO EBB-FARE-4) (EAST TO EBB-FARE-6)>
<OBJECT EBB-FARE-5-FIX (IN EBB-FARE-5) (DESC "short chain")
 (SYNONYM CHAIN MOORING) (ADJECTIVE SHORT MOORING) (FLAGS NDESCBIT)
 (ACTION EBB-FARE-5-FIX-F)>

<ROOM EBB-FARE-6 (IN ROOMS) (DESC "Keeper's Turnstile") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-FARE-6-LOOK)
 (WEST TO EBB-FARE-5) (NORTH TO EBB-FARE-9 IF EBB-FARE-4-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT EBB-FARE-6-FIX (IN EBB-FARE-6) (DESC "wooden counter")
 (SYNONYM COUNTER WHEEL) (ADJECTIVE WOODEN FARE) (FLAGS NDESCBIT TURNBIT)
 (ACTION EBB-FARE-6-FIX-F)>

<ROOM EBB-FARE-7 (IN ROOMS) (DESC "Shore Run") (FLAGS RLANDBIT ONBIT)
 (LDESC "Half the chalk arrows on the boards were redrawn at the height of a child's hand. The Landing Beam is to the south, with the Ferry Eaves to the east.")
 (SOUTH TO EBB-FARE-4) (EAST TO EBB-FARE-8)>
<OBJECT EBB-FARE-7-FIX (IN EBB-FARE-7) (DESC "chalk arrows")
 (SYNONYM ARROWS MARKS) (ADJECTIVE CHALK SHORELINE) (FLAGS NDESCBIT)
 (ACTION EBB-FARE-7-FIX-F)>

<ROOM EBB-FARE-8 (IN ROOMS) (DESC "Ferry Eaves") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-FARE-8-LOOK)
 (WEST TO EBB-FARE-7) (DOWN TO EBB-FARE-9)
 (SW TO EBB-SLIP-9 IF EBB-SLIP-8-USED ELSE "The launch return grille still holds the rope footway across the two shores.")>
<OBJECT EBB-FARE-8-FIX (IN EBB-FARE-8) (DESC "pewter raincup")
 (SYNONYM RAINCUP CUP) (ADJECTIVE PEWTER RAIN) (FLAGS NDESCBIT)
 (ACTION EBB-FARE-8-FIX-F)>

<ROOM EBB-FARE-9 (IN ROOMS) (DESC "Ledge at Low Water") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-FARE-9-LOOK)
 (UP TO EBB-FARE-8) (WEST TO EBB-DRIFT-DOORSTONE) (SOUTH TO EBB-FARE-6 IF EBB-FARE-4-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT EBB-FARE-9-FIX (IN EBB-FARE-9) (DESC "fare stub")
 (SYNONYM STUB TICKET) (ADJECTIVE FARE SOAKED) (FLAGS NDESCBIT)
 (ACTION EBB-FARE-9-FIX-F)>

; The keeper's quarters

<ROOM EBB-KEEP-1 (IN ROOMS) (DESC "Keeper's Half Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A strip of wall behind the bleached pegrail has not yellowed with the rest of the house. The Evening Room is to the northwest, with the Waiting Hall to the southeast.")
 (NW TO EBB-KEEP-2) (SE TO HALL)>
<OBJECT EBB-KEEP-1-FIX (IN EBB-KEEP-1) (DESC "bleached pegrail")
 (SYNONYM PEGRAIL PEGS) (ADJECTIVE BLEACHED WOODEN) (FLAGS NDESCBIT)
 (ACTION EBB-KEEP-1-FIX-F)>

<ROOM EBB-KEEP-2 (IN ROOMS) (DESC "Evening Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stone warmer has a circle of ash round it but there is no draught to move the ash. Keeper's Half Landing is to the southeast, with the Mending Niche to the north. The Common Bed is to the west.")
 (SE TO EBB-KEEP-1) (NORTH TO EBB-KEEP-3) (WEST TO EBB-KEEP-4)>
<OBJECT EBB-KEEP-2-FIX (IN EBB-KEEP-2) (DESC "stone warmer")
 (SYNONYM WARMER STOVE) (ADJECTIVE STONE LOW) (FLAGS NDESCBIT CONTBIT)
 (ACTION EBB-KEEP-2-FIX-F)>

<ROOM EBB-KEEP-3 (IN ROOMS) (DESC "Mending Niche") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bone mending shuttle has been wedged in a crack where it will not roll away. The Evening Room is to the south, with the Boot Room to the northeast. The Box Room is to the northwest.")
 (SOUTH TO EBB-KEEP-2) (NE TO EBB-KEEP-6) (NW TO EBB-KEEP-7)>
<OBJECT EBB-KEEP-3-FIX (IN EBB-KEEP-3) (DESC "mending shuttle")
 (SYNONYM SHUTTLE BOBBIN) (ADJECTIVE MENDING BONE) (FLAGS NDESCBIT)
 (ACTION EBB-KEEP-3-FIX-F)>

<ROOM EBB-KEEP-4 (IN ROOMS) (DESC "Common Bed") (FLAGS RLANDBIT ONBIT)
 (LDESC "A folded quilt sits at the foot of the common bed. The Evening Room is to the east. The Round Window Room is above.")
 (EAST TO EBB-KEEP-2) (UP TO EBB-KEEP-5)>
<OBJECT EBB-KEEP-4-FIX (IN EBB-KEEP-4) (DESC "folded quilt")
 (SYNONYM QUILT COVER) (ADJECTIVE FOLDED PATCHWORK) (FLAGS NDESCBIT CONTBIT)
 (ACTION EBB-KEEP-4-FIX-F)>

<ROOM EBB-KEEP-5 (IN ROOMS) (DESC "Round Window Room") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-KEEP-5-LOOK)
 (DOWN TO EBB-KEEP-4) (NORTH TO EBB-KEEP-9 IF EBB-KEEP-8-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT EBB-KEEP-5-FIX (IN EBB-KEEP-5) (DESC "round hasp")
 (SYNONYM HASP CATCH) (ADJECTIVE ROUND IRON) (FLAGS NDESCBIT CONTBIT)
 (ACTION EBB-KEEP-5-FIX-F)>

<ROOM EBB-KEEP-6 (IN ROOMS) (DESC "Boot Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The iron sole clamp is still set too small for either of your boots. The way leads southwest to Mending Niche.")
 (SW TO EBB-KEEP-3)>
<OBJECT EBB-KEEP-6-FIX (IN EBB-KEEP-6) (DESC "sole clamp")
 (SYNONYM CLAMP VISE) (ADJECTIVE SOLE IRON) (FLAGS NDESCBIT TURNBIT)
 (ACTION EBB-KEEP-6-FIX-F)>

<ROOM EBB-KEEP-7 (IN ROOMS) (DESC "Box Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The return trunk smells like cupboard salt. Everything else in the room has long since been taken ashore. The Mending Niche is to the southeast. The Narrow Fire Stair continues up.")
 (SE TO EBB-KEEP-3) (UP TO EBB-KEEP-8)>
<OBJECT EBB-KEEP-7-FIX (IN EBB-KEEP-7) (DESC "return trunk")
 (SYNONYM TRUNK CHEST) (ADJECTIVE RETURN TRAVEL) (FLAGS NDESCBIT CONTBIT)
 (ACTION EBB-KEEP-7-FIX-F)>

<ROOM EBB-KEEP-8 (IN ROOMS) (DESC "Narrow Fire Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "The feather damper shivers when the sea touches the lower steps. Keeper's Desk is to the west. The Box Room is below.")
 (DOWN TO EBB-KEEP-7) (WEST TO EBB-KEEP-9)>
<OBJECT EBB-KEEP-8-FIX (IN EBB-KEEP-8) (DESC "feather damper")
 (SYNONYM DAMPER VENT) (ADJECTIVE FEATHER IRON) (FLAGS NDESCBIT)
 (ACTION EBB-KEEP-8-FIX-F)>

<ROOM EBB-KEEP-9 (IN ROOMS) (DESC "Keeper's Desk") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-KEEP-9-LOOK)
 (EAST TO EBB-KEEP-8) (SOUTH TO EBB-KEEP-5 IF EBB-KEEP-8-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT EBB-KEEP-9-FIX (IN EBB-KEEP-9) (DESC "enameled nameplate")
 (SYNONYM NAMEPLATE PLAQUE) (ADJECTIVE ENAMELED DESK) (FLAGS NDESCBIT)
 (ACTION EBB-KEEP-9-FIX-F)>

; The pantry of first aid

<ROOM EBB-AID-1 (IN ROOMS) (DESC "Dry Crock") (FLAGS RLANDBIT ONBIT)
 (LDESC "The still air smells faintly of a sealed stoneware jar. The Water Shelf is to the west, with the Salt Store to the south. The Cold Kitchen is to the east.")
 (WEST TO EBB-AID-2) (SOUTH TO EBB-AID-3) (EAST TO KITCHEN)>
<OBJECT EBB-AID-1-FIX (IN EBB-AID-1) (DESC "stoneware jar")
 (SYNONYM JAR CROCK) (ADJECTIVE STONEWARE SEALED) (FLAGS NDESCBIT CONTBIT)
 (ACTION EBB-AID-1-FIX-F)>

<ROOM EBB-AID-2 (IN ROOMS) (DESC "Water Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "The copper dipper makes the only clean reflection on the water shelf. The Dry Crock is to the east, with the Towel Niche to the north.")
 (EAST TO EBB-AID-1) (NORTH TO EBB-AID-4)>
<OBJECT EBB-AID-2-FIX (IN EBB-AID-2) (DESC "graduated dipper")
 (SYNONYM DIPPER LADLE) (ADJECTIVE GRADUATED COPPER) (FLAGS NDESCBIT)
 (ACTION EBB-AID-2-FIX-F)>

<ROOM EBB-AID-3 (IN ROOMS) (DESC "Salt Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "The rock salt box has sweated its name out through the grain. The Dry Crock is to the north, with the Medicine Recess to the south.")
 (NORTH TO EBB-AID-1) (SOUTH TO EBB-AID-7)>
<OBJECT EBB-AID-3-FIX (IN EBB-AID-3) (DESC "rock salt box")
 (SYNONYM BOX SALT) (ADJECTIVE ROCK SALT WOODEN) (FLAGS NDESCBIT CONTBIT)
 (ACTION EBB-AID-3-FIX-F)>

<ROOM EBB-AID-4 (IN ROOMS) (DESC "Towel Niche") (FLAGS RLANDBIT ONBIT)
 (LDESC "A hemmed towel spans the only open bit of stone. The Water Shelf is to the south, with the Tissue Cupboard to the west. The Bread Bench is above.")
 (SOUTH TO EBB-AID-2) (WEST TO EBB-AID-5) (UP TO EBB-AID-6)>
<OBJECT EBB-AID-4-FIX (IN EBB-AID-4) (DESC "hemmed towel")
 (SYNONYM TOWEL LINEN) (ADJECTIVE HEMMED LINEN) (FLAGS NDESCBIT)
 (ACTION EBB-AID-4-FIX-F)>

<ROOM EBB-AID-5 (IN ROOMS) (DESC "Tissue Cupboard") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-AID-5-LOOK)
 (EAST TO EBB-AID-4) (SOUTH TO EBB-AID-8 IF EBB-AID-8-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT EBB-AID-5-FIX (IN EBB-AID-5) (DESC "brown wrapping")
 (SYNONYM WRAPPING PAPER) (ADJECTIVE BROWN STIFF) (FLAGS NDESCBIT CONTBIT)
 (ACTION EBB-AID-5-FIX-F)>

<ROOM EBB-AID-6 (IN ROOMS) (DESC "Bread Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "The notched board on the bench has kept a dry streak where a cloth lay over it. The way leads down to Towel Niche.")
 (DOWN TO EBB-AID-4)>
<OBJECT EBB-AID-6-FIX (IN EBB-AID-6) (DESC "notched board")
 (SYNONYM BOARD BREADBOARD) (ADJECTIVE NOTCHED BREAD) (FLAGS NDESCBIT)
 (ACTION EBB-AID-6-FIX-F)>

<ROOM EBB-AID-7 (IN ROOMS) (DESC "Medicine Recess") (FLAGS RLANDBIT ONBIT)
 (LDESC "The clinking vial is small enough to rattle in its last wooden cell. The Salt Store is to the north, with the Aid Washroom to the west.")
 (NORTH TO EBB-AID-3) (WEST TO EBB-AID-8)>
<OBJECT EBB-AID-7-FIX (IN EBB-AID-7) (DESC "clinking vial")
 (SYNONYM VIAL BOTTLE) (ADJECTIVE CLINKING GLASS) (FLAGS NDESCBIT)
 (ACTION EBB-AID-7-FIX-F)>

<ROOM EBB-AID-8 (IN ROOMS) (DESC "Aid Washroom") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-AID-8-LOOK)
 (EAST TO EBB-AID-7) (DOWN TO EBB-AID-9) (NORTH TO EBB-AID-5 IF EBB-AID-8-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT EBB-AID-8-FIX (IN EBB-AID-8) (DESC "lifting basin")
 (SYNONYM BASIN SINK) (ADJECTIVE PORCELAIN LIFTING) (FLAGS NDESCBIT)
 (ACTION EBB-AID-8-FIX-F)>

<ROOM EBB-AID-9 (IN ROOMS) (DESC "Cupboard of Loans") (FLAGS RLANDBIT ONBIT)
 (LDESC "A tin canteen has been allowed to rust round its cap, but not where a child would have gripped it. The way leads up to Aid Washroom.")
 (UP TO EBB-AID-8)>
<OBJECT EBB-AID-9-FIX (IN EBB-AID-9) (DESC "tin canteen")
 (SYNONYM CANTEEN FLASK) (ADJECTIVE TIN LOANED) (FLAGS NDESCBIT)
 (ACTION EBB-AID-9-FIX-F)>

; The station wire

<ROOM EBB-WIRE-1 (IN ROOMS) (DESC "Message Arch") (FLAGS RLANDBIT ONBIT)
 (LDESC "A tin mouthpiece is built into the arch where even a passing deckhand could speak. The Paper Dry Rack is to the east, with the Tally Office to the west.")
 (EAST TO EBB-WIRE-2) (WEST TO OFFICE)>
<OBJECT EBB-WIRE-1-FIX (IN EBB-WIRE-1) (DESC "tin mouthpiece")
 (SYNONYM MOUTHPIECE TUBE) (ADJECTIVE TIN SPEAKING) (FLAGS NDESCBIT)
 (ACTION EBB-WIRE-1-FIX-F)>

<ROOM EBB-WIRE-2 (IN ROOMS) (DESC "Paper Dry Rack") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wind from the wire passage passes evenly between the wooden slats of the drying rack. The Message Arch is to the west, with the Wire Splice to the east.")
 (WEST TO EBB-WIRE-1) (EAST TO EBB-WIRE-3)>
<OBJECT EBB-WIRE-2-FIX (IN EBB-WIRE-2) (DESC "drying rack")
 (SYNONYM RACK SLATS) (ADJECTIVE DRYING PAPER) (FLAGS NDESCBIT)
 (ACTION EBB-WIRE-2-FIX-F)>

<ROOM EBB-WIRE-3 (IN ROOMS) (DESC "Wire Splice") (FLAGS RLANDBIT ONBIT)
 (LDESC "A porcelain bobbin keeps wire off the wet outside wall. The Paper Dry Rack is to the west, with Apprentice's Step to the east. The Wire Bench is below.")
 (WEST TO EBB-WIRE-2) (DOWN TO EBB-WIRE-4) (EAST TO EBB-WIRE-6)>
<OBJECT EBB-WIRE-3-FIX (IN EBB-WIRE-3) (DESC "porcelain bobbin")
 (SYNONYM BOBBIN INSULATOR) (ADJECTIVE PORCELAIN SPOOL) (FLAGS NDESCBIT TURNBIT)
 (ACTION EBB-WIRE-3-FIX-F)>

<ROOM EBB-WIRE-4 (IN ROOMS) (DESC "Wire Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "A spring relay waits beneath a dust plate in the middle of the wire bench. The Copper Desk is to the north. The Wire Splice is above.")
 (UP TO EBB-WIRE-3) (NORTH TO EBB-WIRE-5)>
<OBJECT EBB-WIRE-4-FIX (IN EBB-WIRE-4) (DESC "spring relay")
 (SYNONYM RELAY SPRING) (ADJECTIVE SPRING WIRE) (FLAGS NDESCBIT)
 (ACTION EBB-WIRE-4-FIX-F)>

<ROOM EBB-WIRE-5 (IN ROOMS) (DESC "Copper Desk") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-WIRE-5-LOOK)
 (SOUTH TO EBB-WIRE-4) (EAST TO EBB-WIRE-8 IF EBB-WIRE-4-USED ELSE "The connecting way is still closed. Take the open way around.")
 (DOWN TO EBB-PUMP-7 IF EBB-PUMP-6-USED ELSE "The inspection passage has no airflow. The raised wall blind would make it safe to use.")>
<OBJECT EBB-WIRE-5-FIX (IN EBB-WIRE-5) (DESC "copper negative")
 (SYNONYM NEGATIVE PLATE) (ADJECTIVE COPPER IMPRESSED) (FLAGS NDESCBIT TURNBIT)
 (ACTION EBB-WIRE-5-FIX-F)>

<ROOM EBB-WIRE-6 (IN ROOMS) (DESC "Apprentice's Step") (FLAGS RLANDBIT ONBIT)
 (LDESC "The end of an ear trumpet has been left at a height small enough for an apprentice to reach. The Wire Splice is to the west, with the Cable Room to the south. Repeater's Walk is above.")
 (WEST TO EBB-WIRE-3) (SOUTH TO EBB-WIRE-7) (UP TO EBB-WIRE-8)>
<OBJECT EBB-WIRE-6-FIX (IN EBB-WIRE-6) (DESC "ear trumpet")
 (SYNONYM TRUMPET HORN) (ADJECTIVE EAR CURLED) (FLAGS NDESCBIT)
 (ACTION EBB-WIRE-6-FIX-F)>

<ROOM EBB-WIRE-7 (IN ROOMS) (DESC "Cable Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The shale fuse is in a ceramic bed though the bed is larger than the fuse. The way leads north to Apprentice's Step.")
 (NORTH TO EBB-WIRE-6)>
<OBJECT EBB-WIRE-7-FIX (IN EBB-WIRE-7) (DESC "shale fuse")
 (SYNONYM FUSE SHALE) (ADJECTIVE SHALE SOCKET) (FLAGS NDESCBIT)
 (ACTION EBB-WIRE-7-FIX-F)>

<ROOM EBB-WIRE-8 (IN ROOMS) (DESC "Repeater's Walk") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-WIRE-8-LOOK)
 (DOWN TO EBB-WIRE-6) (NORTH TO EBB-WIRE-9) (WEST TO EBB-WIRE-5 IF EBB-WIRE-4-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT EBB-WIRE-8-FIX (IN EBB-WIRE-8) (DESC "wax receiver")
 (SYNONYM RECEIVER RECORDER) (ADJECTIVE WAX CYLINDRICAL) (FLAGS NDESCBIT)
 (ACTION EBB-WIRE-8-FIX-F)>

<ROOM EBB-WIRE-9 (IN ROOMS) (DESC "Signal Return") (FLAGS RLANDBIT ONBIT)
 (LDESC "The outgoing clipboard is damp on one side and warm on the other. The way leads south to Repeater's Walk.")
 (SOUTH TO EBB-WIRE-8)>
<OBJECT EBB-WIRE-9-FIX (IN EBB-WIRE-9) (DESC "outgoing clipboard")
 (SYNONYM CLIPBOARD CLIP) (ADJECTIVE OUTGOING WOOD) (FLAGS NDESCBIT CONTBIT)
 (ACTION EBB-WIRE-9-FIX-F)>

; Below the floor

<ROOM EBB-PUMP-1 (IN ROOMS) (DESC "Sump Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "A rusty sump chain hangs only an inch above the last clean step. The Lantern Landing is to the west. The Pump Foot is below.")
 (DOWN TO EBB-PUMP-2) (WEST TO LANTERN-LANDING)>
<OBJECT EBB-PUMP-1-FIX (IN EBB-PUMP-1) (DESC "sump chain")
 (SYNONYM CHAIN PULL) (ADJECTIVE SUMP RUSTY) (FLAGS NDESCBIT)
 (ACTION EBB-PUMP-1-FIX-F)>

<ROOM EBB-PUMP-2 (IN ROOMS) (DESC "Pump Foot") (FLAGS RLANDBIT ONBIT)
 (LDESC "The lift valve sighs through a leather cuff. Above it the boards are dry enough to walk on. The Gauge Hall is to the east. The Sump Steps continue up.")
 (UP TO EBB-PUMP-1) (EAST TO EBB-PUMP-3)>
<OBJECT EBB-PUMP-2-FIX (IN EBB-PUMP-2) (DESC "lift valve")
 (SYNONYM VALVE CAP) (ADJECTIVE LIFT LEATHER) (FLAGS NDESCBIT CONTBIT)
 (ACTION EBB-PUMP-2-FIX-F)>

<ROOM EBB-PUMP-3 (IN ROOMS) (DESC "Gauge Hall") (FLAGS RLANDBIT ONBIT)
 (LDESC "The painted gauge is at the height of an adult's knee where the water should seldom have gone. The Pump Foot is to the west. The Underfloor Turn is below.")
 (WEST TO EBB-PUMP-2) (DOWN TO EBB-PUMP-4)>
<OBJECT EBB-PUMP-3-FIX (IN EBB-PUMP-3) (DESC "painted gauge")
 (SYNONYM GAUGE MARK) (ADJECTIVE PAINTED FLOOD) (FLAGS NDESCBIT)
 (ACTION EBB-PUMP-3-FIX-F)>

<ROOM EBB-PUMP-4 (IN ROOMS) (DESC "Underfloor Turn") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bent spanner rests at the turn just short of the largest leak. The Float Chamber is to the north. The Gauge Hall is above.")
 (UP TO EBB-PUMP-3) (NORTH TO EBB-PUMP-5)>
<OBJECT EBB-PUMP-4-FIX (IN EBB-PUMP-4) (DESC "bent spanner")
 (SYNONYM SPANNER WRENCH) (ADJECTIVE BENT STEEL) (FLAGS NDESCBIT)
 (ACTION EBB-PUMP-4-FIX-F)>

<ROOM EBB-PUMP-5 (IN ROOMS) (DESC "Float Chamber") (FLAGS RLANDBIT ONBIT)
 (LDESC "Cedar smells sweet where the swollen float rests on water that should be further down. The Underfloor Turn is to the south, with the Wall Aperture to the east. The Drain Slot is to the west.")
 (SOUTH TO EBB-PUMP-4) (EAST TO EBB-PUMP-6) (WEST TO EBB-PUMP-7)>
<OBJECT EBB-PUMP-5-FIX (IN EBB-PUMP-5) (DESC "cedar float")
 (SYNONYM FLOAT BUOY) (ADJECTIVE CEDAR SWOLLEN) (FLAGS NDESCBIT)
 (ACTION EBB-PUMP-5-FIX-F)>

<ROOM EBB-PUMP-6 (IN ROOMS) (DESC "Wall Aperture") (FLAGS RLANDBIT ONBIT)
 (LDESC "The slats in the wall blind slide out of one another in fractions of an inch. The Float Chamber is to the west. The Underkeep Hatch is below.")
 (WEST TO EBB-PUMP-5) (DOWN TO EBB-PUMP-9)>
<OBJECT EBB-PUMP-6-FIX (IN EBB-PUMP-6) (DESC "wall blind")
 (SYNONYM BLIND SCREEN) (ADJECTIVE WALL SLATTED) (FLAGS NDESCBIT)
 (ACTION EBB-PUMP-6-FIX-F)>

<ROOM EBB-PUMP-7 (IN ROOMS) (DESC "Drain Slot") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-PUMP-7-LOOK)
 (EAST TO EBB-PUMP-5) (NORTH TO EBB-PUMP-8)
 (UP TO EBB-WIRE-5 IF EBB-PUMP-6-USED ELSE "The inspection passage has no airflow. The raised wall blind would make it safe to use.")>
<OBJECT EBB-PUMP-7-FIX (IN EBB-PUMP-7) (DESC "rustling mesh")
 (SYNONYM MESH SCREEN) (ADJECTIVE RUSTLING BRASS) (FLAGS NDESCBIT)
 (ACTION EBB-PUMP-7-FIX-F)>

<ROOM EBB-PUMP-8 (IN ROOMS) (DESC "Dry Valve Porch") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-PUMP-8-LOOK)
 (SOUTH TO EBB-PUMP-7) (EAST TO EBB-PUMP-9 IF EBB-PUMP-6-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT EBB-PUMP-8-FIX (IN EBB-PUMP-8) (DESC "long telltale")
 (SYNONYM TELLTALE PENNANT) (ADJECTIVE LONG RED) (FLAGS NDESCBIT)
 (ACTION EBB-PUMP-8-FIX-F)>

<ROOM EBB-PUMP-9 (IN ROOMS) (DESC "Underkeep Hatch") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-PUMP-9-LOOK)
 (UP TO EBB-PUMP-6) (WEST TO EBB-PUMP-8 IF EBB-PUMP-6-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT EBB-PUMP-9-FIX (IN EBB-PUMP-9) (DESC "salt hatch")
 (SYNONYM HATCH TRAPDOOR) (ADJECTIVE SALT CRUSTED) (FLAGS NDESCBIT CONTBIT)
 (ACTION EBB-PUMP-9-FIX-F)>

; Shore witness walk

<ROOM EBB-WITNESS-1 (IN ROOMS) (DESC "Low Witness Rail") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-WITNESS-1-LOOK)
 (EAST TO EBB-WITNESS-2) (NE TO EBB-WITNESS-9 IF EBB-WITNESS-7-USED ELSE "The connecting way is still closed. Take the open way around.") (WEST TO GALLERY)>
<OBJECT EBB-WITNESS-1-FIX (IN EBB-WITNESS-1) (DESC "rail nick")
 (SYNONYM NICK MARK) (ADJECTIVE RAIL LOW) (FLAGS NDESCBIT)
 (ACTION EBB-WITNESS-1-FIX-F)>

<ROOM EBB-WITNESS-2 (IN ROOMS) (DESC "Second Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A rolled witness list stays dry inside the elbow of the staircase. The Low Witness Rail is to the west. The Beam Well is above.")
 (WEST TO EBB-WITNESS-1) (UP TO EBB-WITNESS-3)>
<OBJECT EBB-WITNESS-2-FIX (IN EBB-WITNESS-2) (DESC "rolled list")
 (SYNONYM LIST SCROLL) (ADJECTIVE ROLLED WITNESS) (FLAGS NDESCBIT CONTBIT)
 (ACTION EBB-WITNESS-2-FIX-F)>

<ROOM EBB-WITNESS-3 (IN ROOMS) (DESC "Beam Well") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bone shutter opens on the underside of the lantern, not on the sea. The Memorial Recess is to the north. The Second Landing is below.")
 (DOWN TO EBB-WITNESS-2) (NORTH TO EBB-WITNESS-4)>
<OBJECT EBB-WITNESS-3-FIX (IN EBB-WITNESS-3) (DESC "bone shutter")
 (SYNONYM SHUTTER BLIND) (ADJECTIVE BONE NARROW) (FLAGS NDESCBIT CONTBIT)
 (ACTION EBB-WITNESS-3-FIX-F)>

<ROOM EBB-WITNESS-4 (IN ROOMS) (DESC "Memorial Recess") (FLAGS RLANDBIT ONBIT)
 (LDESC "A red wool hook under the roof is the one thing wind cannot shake. The Beam Well is to the south. The Back of the Listen Wall is below.")
 (SOUTH TO EBB-WITNESS-3) (DOWN TO EBB-WITNESS-5)>
<OBJECT EBB-WITNESS-4-FIX (IN EBB-WITNESS-4) (DESC "red wool hook")
 (SYNONYM HOOK HANGER) (ADJECTIVE RED WOOL) (FLAGS NDESCBIT)
 (ACTION EBB-WITNESS-4-FIX-F)>

<ROOM EBB-WITNESS-5 (IN ROOMS) (DESC "Back of the Listen Wall") (FLAGS RLANDBIT ONBIT)
 (LDESC "The hollow horn comes through the wall from the listening side, mouth turned inward. The Watcher Seat is to the north. The Memorial Recess is above.")
 (UP TO EBB-WITNESS-4) (NORTH TO EBB-WITNESS-6)>
<OBJECT EBB-WITNESS-5-FIX (IN EBB-WITNESS-5) (DESC "hollow horn")
 (SYNONYM HORN MOUTH) (ADJECTIVE HOLLOW WALL) (FLAGS NDESCBIT)
 (ACTION EBB-WITNESS-5-FIX-F)>

<ROOM EBB-WITNESS-6 (IN ROOMS) (DESC "Watcher Seat") (FLAGS RLANDBIT ONBIT)
 (LDESC "The loose slate on the watcher seat is chipped where a person would lower themselves in the cold. The Back of the Listen Wall is to the south, with Listener's Corner to the west.")
 (SOUTH TO EBB-WITNESS-5) (WEST TO EBB-WITNESS-7)>
<OBJECT EBB-WITNESS-6-FIX (IN EBB-WITNESS-6) (DESC "loose slate")
 (SYNONYM SLATE TILE) (ADJECTIVE LOOSE WRITE) (FLAGS NDESCBIT)
 (ACTION EBB-WITNESS-6-FIX-F)>

<ROOM EBB-WITNESS-7 (IN ROOMS) (DESC "Listener's Corner") (FLAGS RLANDBIT ONBIT)
 (LDESC "The hinged ear is fixed in a position that catches what someone whispers to the roof. The Watcher Seat is to the east. The Bell Keeper's Return is above.")
 (EAST TO EBB-WITNESS-6) (UP TO EBB-WITNESS-8)>
<OBJECT EBB-WITNESS-7-FIX (IN EBB-WITNESS-7) (DESC "hinged ear")
 (SYNONYM EAR FLAP) (ADJECTIVE HINGED LEAD) (FLAGS NDESCBIT TURNBIT)
 (ACTION EBB-WITNESS-7-FIX-F)>

<ROOM EBB-WITNESS-8 (IN ROOMS) (DESC "Bell Keeper's Return") (FLAGS RLANDBIT ONBIT)
 (LDESC "The felt rest still has one dark crease where the clapper used to settle. The Last Walk runs south. Listener's Corner is below.")
 (DOWN TO EBB-WITNESS-7) (SOUTH TO EBB-WITNESS-9)>
<OBJECT EBB-WITNESS-8-FIX (IN EBB-WITNESS-8) (DESC "felt rest")
 (SYNONYM REST BLOCK) (ADJECTIVE FELT CLAPPER) (FLAGS NDESCBIT)
 (ACTION EBB-WITNESS-8-FIX-F)>

<ROOM EBB-WITNESS-9 (IN ROOMS) (DESC "Last Walk") (FLAGS RLANDBIT ONBIT)
 (ACTION EBB-WITNESS-9-LOOK)
 (NORTH TO EBB-WITNESS-8) (SW TO EBB-WITNESS-1 IF EBB-WITNESS-7-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT EBB-WITNESS-9-FIX (IN EBB-WITNESS-9) (DESC "empty peg")
 (SYNONYM PEG HOOK) (ADJECTIVE EMPTY WAITING) (FLAGS NDESCBIT)
 (ACTION EBB-WITNESS-9-FIX-F)>

;"The keeper's training model. This is a walk around the same window."

<ROOM EBB-PATTERN-ALCOVE (IN ROOMS) (DESC "Pattern Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "A model ferry still carries its painted passengers. There is a slot in the bench below. The waiting hall is southwest, and the sight box is east.")
 (SW TO HALL) (EAST TO EBB-SIGHT-BOX)>

<ROOM EBB-SIGHT-BOX (IN ROOMS) (DESC "Sight Box") (FLAGS RLANDBIT ONBIT)
 (LDESC "A deep sight hood stands on the bench at the height of a child's face. A penny of glass in the pivot flap shines like a false moon. The pattern alcove is west and the glass step is south.")
 (WEST TO EBB-PATTERN-ALCOVE) (SOUTH TO EBB-GLASS-STEP)>

<ROOM EBB-GLASS-STEP (IN ROOMS) (DESC "Glass Step") (FLAGS RLANDBIT ONBIT)
 (LDESC "A black canvas screen hangs beside the window. The sight box is north, pointed out over the water. The tally office is back south.")
 (NORTH TO EBB-SIGHT-BOX) (SOUTH TO OFFICE)>

<OBJECT EBB-MODEL-FERRY (IN EBB-PATTERN-ALCOVE) (DESC "model ferry")
 (SYNONYM MODEL FERRY BOAT) (ADJECTIVE PAINTED WOODEN)
 (FLAGS NDESCBIT) (ACTION EBB-MODEL-FERRY-F)>

<OBJECT EBB-SIGHT-CARD (IN EBB-PATTERN-ALCOVE) (DESC "practice card")
 (SYNONYM CARD TICKET PRACTICE) (ADJECTIVE WHITE PRACTICE TRAINING)
 (FLAGS TAKEBIT READBIT) (SIZE 1) (ACTION EBB-SIGHT-CARD-F)
 (LDESC "A practice card stands in the slot below the ferry.")>

<OBJECT EBB-SIGHT-HOOD (IN EBB-SIGHT-BOX) (DESC "sight hood")
 (SYNONYM HOOD VIEWER BOX) (ADJECTIVE SIGHT DEEP)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 4) (ACTION EBB-SIGHT-HOOD-F)>

<OBJECT EBB-SIGHT-FLAP (IN EBB-SIGHT-BOX) (DESC "pivot flap")
 (SYNONYM FLAP MIRROR PIVOT) (ADJECTIVE PIVOT BRASS GLASS)
 (FLAGS NDESCBIT TURNBIT) (ACTION EBB-SIGHT-FLAP-F)>

<OBJECT EBB-SIGHT-WINDOW (IN EBB-GLASS-STEP) (DESC "sight window")
 (SYNONYM WINDOW PANE GLASS) (ADJECTIVE SIGHT NARROW)
 (FLAGS NDESCBIT TRANSBIT) (ACTION EBB-SIGHT-WINDOW-F)>

<OBJECT EBB-SIGHT-SCREEN (IN EBB-GLASS-STEP) (DESC "canvas screen")
 (SYNONYM SCREEN CANVAS) (ADJECTIVE BLACK CANVAS)
 (FLAGS NDESCBIT) (ACTION EBB-SIGHT-SCREEN-F)>

;"Outer channel. Water carries the same object past three places."

<ROOM EBB-DRIFT-TONGUE (IN ROOMS) (DESC "Pebble Tongue") (FLAGS RLANDBIT ONBIT)
 (NORTH TO CAUSEWAY) (EAST TO EBB-DRIFT-RIB) (SW TO EBB-DRIFT-OAR)
 (ACTION EBB-DRIFT-SHORE-F)>

<ROOM EBB-DRIFT-OAR (IN ROOMS) (DESC "Hollow Oar") (FLAGS RLANDBIT ONBIT)
 (NE TO EBB-DRIFT-TONGUE) (EAST TO EBB-DRIFT-GRATE)
 (LDESC "The blade of an old oar has been hollowed out from behind. The sea knocks in it even when nothing is touching it. The pebbles rise to the northeast; to the east the ledge beside the catch grate is just wide enough for a foot.")>

<ROOM EBB-DRIFT-RIB (IN ROOMS) (DESC "Boat Rib") (FLAGS RLANDBIT ONBIT)
 (WEST TO EBB-DRIFT-TONGUE) (SOUTH TO EBB-DRIFT-GRATE) (EAST TO EBB-DRIFT-THREAD)
 (ACTION EBB-DRIFT-SHORE-F)>

<ROOM EBB-DRIFT-THREAD (IN ROOMS) (DESC "Thread Slip") (FLAGS RLANDBIT ONBIT)
 (WEST TO EBB-DRIFT-RIB) (SOUTH TO EBB-DRIFT-BENCH)
 (LDESC "A single blue thread is drawn taut between two nails. Someone has used it to mark how far the water may come before it reaches the dry bench south of here. Under the thread you can see the old boat rib to the west.")>

<ROOM EBB-DRIFT-GRATE (IN ROOMS) (DESC "Catch Grate") (FLAGS RLANDBIT ONBIT)
 (NORTH TO EBB-DRIFT-RIB) (WEST TO EBB-DRIFT-OAR) (EAST TO EBB-DRIFT-BENCH)
 (ACTION EBB-DRIFT-SHORE-F)>

<ROOM EBB-DRIFT-BENCH (IN ROOMS) (DESC "Wax Bench") (FLAGS RLANDBIT ONBIT)
 (NORTH TO EBB-DRIFT-THREAD) (WEST TO EBB-DRIFT-GRATE) (EAST TO EBB-DRIFT-DOORSTONE)
 (LDESC "A round hollow is cut into the wax bench. The grate is west, blue thread leads north, and a step east opens onto the ticket shore.")>

<ROOM EBB-DRIFT-DOORSTONE (IN ROOMS) (DESC "Ferry Doorstone") (FLAGS RLANDBIT ONBIT)
 (WEST TO EBB-DRIFT-BENCH) (EAST TO EBB-FARE-9)
 (LDESC "The door was taken away, but somebody left its stone where a tired foot would expect it. The homeward notch is worn deeper than the outward one. The dry wax bench is west; east, the shore rises to the low-water ledge.")>

<OBJECT EBB-DRIFT-FLOAT (IN EBB-DRIFT-TONGUE) (DESC "cork float")
 (SYNONYM FLOAT CORK RETURN) (ADJECTIVE WHITE CORK NIGHT)
 (FLAGS NDESCBIT) (SIZE 1) (ACTION EBB-DRIFT-FLOAT-F)>

<OBJECT EBB-DRIFT-OAR-FIX (IN EBB-DRIFT-OAR) (DESC "hollow oar")
 (SYNONYM OAR BLADE) (ADJECTIVE HOLLOW OLD) (FLAGS NDESCBIT) (ACTION EBB-DRIFT-OAR-F)>

<OBJECT EBB-DRIFT-RIB-FIX (IN EBB-DRIFT-RIB) (DESC "boat rib")
 (SYNONYM RIB RIBS) (ADJECTIVE BOAT SUBMERGED) (FLAGS NDESCBIT) (ACTION EBB-DRIFT-RIB-F)>

<OBJECT EBB-DRIFT-SWEEP (IN EBB-DRIFT-RIB) (DESC "iron sweep")
 (SYNONYM SWEEP BAR) (ADJECTIVE IRON) (FLAGS NDESCBIT) (ACTION EBB-DRIFT-SWEEP-F)>

<OBJECT EBB-DRIFT-THREAD-FIX (IN EBB-DRIFT-THREAD) (DESC "blue thread")
 (SYNONYM THREAD LINE) (ADJECTIVE BLUE WAXED) (FLAGS NDESCBIT) (ACTION EBB-DRIFT-THREAD-F)>

<OBJECT EBB-DRIFT-GRATE-FIX (IN EBB-DRIFT-GRATE) (DESC "catch grate")
 (SYNONYM GRATE BARS) (ADJECTIVE IRON CATCH) (FLAGS NDESCBIT) (ACTION EBB-DRIFT-GRATE-F)>

<OBJECT EBB-DRIFT-BENCH-FIX (IN EBB-DRIFT-BENCH) (DESC "wax bench")
 (SYNONYM BENCH GROOVE) (ADJECTIVE WAX ROUND) (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 4) (ACTION EBB-DRIFT-BENCH-F)>

<OBJECT EBB-DRIFT-DOORSTONE-FIX (IN EBB-DRIFT-DOORSTONE) (DESC "doorstone")
 (SYNONYM DOORSTONE STONE NOTCH) (ADJECTIVE HOMEWARD OUTWARD) (FLAGS NDESCBIT) (ACTION EBB-DRIFT-DOORSTONE-F)>
