;"Physical objects, scenery and their actions."

<OBJECT DUTY-BOARD (IN DISPATCH) (FLAGS NDESCBIT) (ACTION DUTY-BOARD-F)
 (DESC "duty board")
 (SYNONYM BOARD)
 (ADJECTIVE DUTY)>

<OBJECT WINDOW (IN DISPATCH) (FLAGS NDESCBIT) (ACTION WINDOW-F)
 (DESC "window")
 (SYNONYM WINDOW GLASS)>

<OBJECT TRAM (IN BRIDGE) (FLAGS NDESCBIT) (ACTION TRAM-F)
 (DESC "tram")
 (SYNONYM TRAM CARRIAGE PASSENGERS PEOPLE)
 (ADJECTIVE FRONT)>

<OBJECT RAILS (IN BRIDGE) (FLAGS NDESCBIT PLURALBIT OPENBIT) (ACTION RAILS-F)
 (DESC "rails")
 (SYNONYM RAILS RAIL RAILING TRACKS)
 (ADJECTIVE BENT BROKEN)>

<OBJECT MD-RESCUE-STRAP (IN BRIDGE) (DESC "rescue strap")
 (SYNONYM STRAP TETHER) (ADJECTIVE ORANGE RESCUE)
 (FLAGS TAKEBIT NDESCBIT) (ACTION MD-RESCUE-STRAP-F)>

<OBJECT CABLE (IN BRIDGE) (FLAGS NDESCBIT) (ACTION CABLE-F)
 (DESC "cable")
 (SYNONYM CABLE WIRE)
 (ADJECTIVE OVERHEAD SAGGING)>

<OBJECT CONSOLE (IN RELAY) (FLAGS NDESCBIT) (ACTION CONSOLE-F)
 (DESC "relay console")
 (SYNONYM CONSOLE RELAY LEVER SCREENS)
 (ADJECTIVE RELAY MANUAL)>

<OBJECT MD-INSPECTION-LAMP (IN RELAY) (DESC "inspection lamp")
 (SYNONYM LAMP LIGHT SPOTLIGHT) (ADJECTIVE INSPECTION HINGED WORK)
 (FLAGS NDESCBIT) (ACTION MD-INSPECTION-LAMP-F)>

<OBJECT SUPPLIES (IN RELAY) (FLAGS NDESCBIT) (ACTION KIT-F)
 (DESC "emergency kit")
 (SYNONYM KIT)
 (ADJECTIVE EMERGENCY RECOVERY)>

<OBJECT RAIN (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION RAIN-F)
 (DESC "rain")
 (SYNONYM RAIN STORM)>

<OBJECT CITY (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION CITY-F)
 (DESC "city")
 (SYNONYM CITY MERIDIAN SKYLINE POWER)
 (ADJECTIVE DARK)>

<OBJECT RIVER (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION RIVER-F)
 (DESC "river")
 (SYNONYM RIVER CURRENT)>

<OBJECT BRIDGE-SPAN (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION BRIDGE-SPAN-F)
 (DESC "bridge")
 (SYNONYM BRIDGE)
 (ADJECTIVE MERIDIAN)>

<OBJECT DISTANT-TRAM (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION DISTANT-TRAM-F)
 (DESC "tram")
 (SYNONYM TRAM)
 (ADJECTIVE DISTANT)>

<OBJECT STATION (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION STATION-F)
 (DESC "relay station")
 (SYNONYM STATION BUILDING HALL)
 (ADJECTIVE RELAY CONCRETE)>

<OBJECT STATION-DOOR (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION STATION-DOOR-F)
 (DESC "station door")
 (SYNONYM DOOR DOORWAY)
 (ADJECTIVE STATION STEEL)>

<OBJECT STREET-DOOR (IN DISPATCH) (DESC "street door") (SYNONYM DOOR RELEASE PANE) (ADJECTIVE STREET STEEL NARROW) (FLAGS NDESCBIT DOORBIT) (ACTION STREET-DOOR-F)>

<OBJECT MD-FLOOD-GAUGE (IN MD-RIVER-STAIRS) (DESC "flood gauge")
 (SYNONYM GAUGE MARK MARKS) (ADJECTIVE FLOOD)
 (FLAGS NDESCBIT READBIT) (ACTION MD-FLOOD-GAUGE-F)>

<OBJECT MD-YARD-WHEEL (IN MD-FLOOD-YARD) (DESC "yard wheel")
 (SYNONYM WHEEL) (ADJECTIVE YARD FLOODGATE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-YARD-WHEEL-F)>

<OBJECT MD-PUMP-CHEST (IN MD-PUMP-STORE) (DESC "pump chest")
 (SYNONYM CHEST BOX) (ADJECTIVE PUMP)
 (FLAGS NDESCBIT CONTBIT) (CAPACITY 6) (ACTION MD-PUMP-CHEST-F)>

<OBJECT MD-FERRY-HOOK (IN MD-PUMP-CHEST) (DESC "ferry hook")
 (SYNONYM HOOK CATCH) (ADJECTIVE FERRY)
 (FLAGS TAKEBIT) (ACTION MD-FERRY-HOOK-F)>

<OBJECT MD-FERRY-LINE (IN MD-FERRY-LANDING) (DESC "ferry line")
 (SYNONYM LINE ROPE) (ADJECTIVE FERRY)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-FERRY-LINE-F)>

<OBJECT MD-CLINIC-LEVER (IN MD-SIGNAL-CABIN) (DESC "clinic lever")
 (SYNONYM LEVER SIGNAL) (ADJECTIVE CLINIC RED)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-CLINIC-LEVER-F)>

<OBJECT MD-MARKET-LEVER (IN MD-SIGNAL-CABIN) (DESC "market lever")
 (SYNONYM LEVER SIGNAL) (ADJECTIVE MARKET WHITE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-MARKET-LEVER-F)>

<OBJECT MD-MANIFEST (IN MD-QUAY) (DESC "quay manifest")
 (SYNONYM MANIFEST REGISTER) (ADJECTIVE QUAY)
 (FLAGS NDESCBIT READBIT) (ACTION MD-MANIFEST-F)>

<OBJECT MD-DETOUR-BOARD (IN MD-FOOTWAY) (DESC "detour board")
 (SYNONYM BOARD SIGN) (ADJECTIVE DETOUR)
 (FLAGS NDESCBIT READBIT) (ACTION MD-DETOUR-BOARD-F)>

<OBJECT MD-INCIDENT-BOARD (IN MD-TRIAGE) (DESC "incident board")
 (SYNONYM BOARD STATUS) (ADJECTIVE INCIDENT)
 (FLAGS NDESCBIT READBIT) (ACTION MD-INCIDENT-BOARD-F)>

<OBJECT MD-INTERCOM (IN MD-AMBULANCE-BAY) (DESC "bay intercom")
 (SYNONYM INTERCOM SPEAKER) (ADJECTIVE BAY)
 (FLAGS NDESCBIT) (ACTION MD-INTERCOM-F)>

<OBJECT MD-HAND-PUMP (IN MD-AMBULANCE-BAY) (DESC "hand pump")
 (SYNONYM PUMP) (ADJECTIVE HAND)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-HAND-PUMP-F)>

<OBJECT MD-RAMP-RAIL (IN MD-RECEIVING-RAMP) (DESC "ramp rail")
 (SYNONYM RAIL RAILING) (ADJECTIVE RAMP)
 (FLAGS NDESCBIT) (ACTION MD-RAMP-RAIL-F)>

<OBJECT MD-WARD-CARD (IN MD-SWITCH-HALL) (DESC "ward card")
 (SYNONYM CARD NOTICE) (ADJECTIVE WARD)
 (FLAGS NDESCBIT READBIT) (ACTION MD-WARD-CARD-F)>

<OBJECT MD-SUPPLY-CABINET (IN MD-LINEN-STORE) (DESC "supply cabinet")
 (SYNONYM CABINET CUPBOARD) (ADJECTIVE SUPPLY)
 (FLAGS NDESCBIT CONTBIT) (CAPACITY 6) (ACTION MD-SUPPLY-CABINET-F)>

<OBJECT MD-WARD-TROLLEY (IN MD-CLINIC-WARD) (DESC "ward trolley")
 (SYNONYM TROLLEY STRETCHER) (ADJECTIVE WARD)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-WARD-TROLLEY-F)>

<OBJECT MD-WARD-REPEATER (IN MD-CLINIC-STAIRS) (DESC "ward repeater")
 (SYNONYM REPEATER CALLBOX) (ADJECTIVE WARD)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-WARD-REPEATER-F)>

<OBJECT MD-ROOF-PLATE (IN MD-CLINIC-ROOF) (DESC "roof plate")
 (SYNONYM PLATE LABEL STUD BUTTON INDICATOR) (ADJECTIVE ROOF)
 (FLAGS NDESCBIT READBIT) (ACTION MD-ROOF-PLATE-F)>

<OBJECT MD-LOAD-BOARD (IN MD-MARKET-ARCADE) (DESC "load board")
 (SYNONYM BOARD SIGN) (ADJECTIVE LOAD)
 (FLAGS NDESCBIT READBIT) (ACTION MD-LOAD-BOARD-F)>

<OBJECT MD-MARKET-CART (IN MD-SERVICE-COURT) (DESC "market cart")
 (SYNONYM CART BRAKE HANDLE WHEEL) (ADJECTIVE MARKET CART)
 (FLAGS NDESCBIT CONTBIT OPENBIT TURNBIT) (CAPACITY 6) (ACTION MD-MARKET-CART-F)>

<OBJECT MD-WHEEL-CHOCK (IN MD-TOOL-STALL) (DESC "wheel chock")
 (SYNONYM CHOCK WEDGE) (ADJECTIVE WHEEL)
 (FLAGS TAKEBIT) (ACTION MD-WHEEL-CHOCK-F)>

<OBJECT MD-AWNING-STRAP (IN MD-STOCK-PASSAGE) (DESC "awning strap")
 (SYNONYM STRAP TIE) (ADJECTIVE AWNING)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-AWNING-STRAP-F)>

<OBJECT MD-RESCUE-BENCH (IN MD-MARKET-HALL) (DESC "rescue bench")
 (SYNONYM BENCH SEAT) (ADJECTIVE RESCUE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-RESCUE-BENCH-F)>

<OBJECT MD-BATTERY-LOCKER (IN MD-COLD-STORE) (DESC "battery locker")
 (SYNONYM LOCKER BOX) (ADJECTIVE BATTERY)
 (FLAGS NDESCBIT CONTBIT) (CAPACITY 6) (ACTION MD-BATTERY-LOCKER-F)>

<OBJECT MD-ROOF-BEACON (IN MD-MARKET-ROOF) (DESC "roof beacon")
 (SYNONYM BEACON LIGHT) (ADJECTIVE ROOF)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-ROOF-BEACON-F)>

<OBJECT MD-CIRCUIT-LEDGER (IN MD-HEIGHTS-STEPS) (DESC "circuit ledger")
 (SYNONYM LEDGER RECORD) (ADJECTIVE CIRCUIT)
 (FLAGS NDESCBIT READBIT) (ACTION MD-CIRCUIT-LEDGER-F)>

<OBJECT MD-BOOSTER-MOUNT (IN MD-BOOSTER-GALLERY) (DESC "booster mount")
 (SYNONYM MOUNT SOCKET) (ADJECTIVE BOOSTER)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-BOOSTER-MOUNT-F)>

<OBJECT MD-BUFFER-SOCKET (IN MD-ACCUMULATOR) (DESC "buffer socket")
 (SYNONYM SOCKET CONTACT) (ADJECTIVE BUFFER)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-BUFFER-SOCKET-F)>

<OBJECT MD-CROSSOVER-HORN (IN MD-LOOKOUT) (DESC "crossover horn")
 (SYNONYM HORN SIGNAL) (ADJECTIVE CROSSOVER)
 (FLAGS NDESCBIT) (ACTION MD-CROSSOVER-HORN-F)>

<OBJECT MD-TRANSFER-DRUM (IN MD-TRANSFER-HOUSE) (DESC "transfer drum")
 (SYNONYM DRUM CONTROL) (ADJECTIVE TRANSFER)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-TRANSFER-DRUM-F)>

<OBJECT MD-INSPECTION-LATCH (IN MD-LINE-WALK) (DESC "inspection latch")
 (SYNONYM LATCH CATCH) (ADJECTIVE INSPECTION)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-INSPECTION-LATCH-F)>

<OBJECT MD-FEEDER-HANDSET (IN MD-FEEDER-LANDING) (DESC "feeder handset")
 (SYNONYM HANDSET PHONE) (ADJECTIVE FEEDER)
 (FLAGS NDESCBIT) (ACTION MD-FEEDER-HANDSET-F)>

<OBJECT MD-X-BOLLARD (IN MD-X-TIDE-ARCADE) (DESC "mooring bollard")
 (SYNONYM BOLLARD POST) (ADJECTIVE MOORING)
 (FLAGS NDESCBIT) (ACTION MD-X-BOLLARD-F)>

<OBJECT MD-X-CHAIN (IN MD-X-TIDE-ARCADE) (DESC "mooring chain")
 (SYNONYM CHAIN LINKS) (ADJECTIVE MOORING)
 (FLAGS NDESCBIT) (ACTION MD-X-CHAIN-F)>

<OBJECT MD-X-FRAME (IN MD-X-NET-LOFT) (DESC "knot frame")
 (SYNONYM FRAME RACK) (ADJECTIVE KNOT)
 (FLAGS NDESCBIT) (ACTION MD-X-FRAME-F)>

<OBJECT MD-X-SCOOP (IN MD-X-NET-LOFT) (DESC "salt scoop")
 (SYNONYM SCOOP LADLE) (ADJECTIVE SALT)
 (FLAGS NDESCBIT) (ACTION MD-X-SCOOP-F)>

<OBJECT MD-X-SLATE (IN MD-X-DROWNED-READING-ROOM) (DESC "tide slate")
 (SYNONYM SLATE TABLET) (ADJECTIVE TIDE)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SLATE-F)>

<OBJECT MD-X-POINTER (IN MD-X-EEL-STEPS) (DESC "depth pointer")
 (SYNONYM POINTER NEEDLE) (ADJECTIVE DEPTH)
 (FLAGS NDESCBIT) (ACTION MD-X-POINTER-F)>

<OBJECT MD-X-LADDER (IN MD-X-EEL-STEPS) (DESC "iron ladder")
 (SYNONYM LADDER RUNGS) (ADJECTIVE IRON)
 (FLAGS NDESCBIT) (ACTION MD-X-LADDER-F)>

<OBJECT MD-X-CRADLE (IN MD-X-ROPEWALK) (DESC "bobbin cradle")
 (SYNONYM CRADLE SPOOL) (ADJECTIVE BOBBIN)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-CRADLE-F)>

<OBJECT MD-X-MAT (IN MD-X-ROPEWALK) (DESC "tar mat")
 (SYNONYM MAT DOORMAT) (ADJECTIVE TAR)
 (FLAGS NDESCBIT) (ACTION MD-X-MAT-F)>

<OBJECT MD-X-KETTLE (IN MD-X-SLUICE-KITCHEN) (DESC "tin kettle")
 (SYNONYM KETTLE TEAPOT) (ADJECTIVE TIN)
 (FLAGS NDESCBIT) (ACTION MD-X-KETTLE-F)>

<OBJECT MD-X-TIN (IN MD-X-SLUICE-KITCHEN) (DESC "biscuit tin")
 (SYNONYM TIN CANISTER) (ADJECTIVE BISCUIT)
 (FLAGS NDESCBIT CONTBIT DOORBIT) (ACTION MD-X-TIN-F)>

<OBJECT MD-X-VANE (IN MD-X-MARKER-BALCONY) (DESC "sight vane")
 (SYNONYM VANE FIN) (ADJECTIVE SIGHT)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-VANE-F)>

<OBJECT MD-X-CLAPPER (IN MD-X-MARKER-BALCONY) (DESC "wooden clapper")
 (SYNONYM CLAPPER KNOCKER) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (ACTION MD-X-CLAPPER-F)>

<OBJECT MD-X-FOOTBOLT (IN MD-X-PUMP-WALK) (DESC "red footbolt")
 (SYNONYM FOOTBOLT BOLT) (ADJECTIVE RED)
 (FLAGS NDESCBIT) (ACTION MD-X-FOOTBOLT-F)>

<OBJECT MD-X-BASKET (IN MD-X-PUMP-WALK) (DESC "wicker basket")
 (SYNONYM BASKET HAMPER) (ADJECTIVE WICKER)
 (FLAGS NDESCBIT) (ACTION MD-X-BASKET-F)>

<OBJECT MD-X-BOWL (IN MD-X-RAIN-PORCH) (DESC "dosing bowl")
 (SYNONYM BOWL BASIN) (ADJECTIVE DOSING)
 (FLAGS NDESCBIT) (ACTION MD-X-BOWL-F)>

<OBJECT MD-X-SCRAPER (IN MD-X-RAIN-PORCH) (DESC "boot scraper")
 (SYNONYM SCRAPER GRATE) (ADJECTIVE BOOT)
 (FLAGS NDESCBIT) (ACTION MD-X-SCRAPER-F)>

<OBJECT MD-X-PHARMSTAMP (IN MD-X-NIGHT-PHARMACY) (DESC "supply stamp")
 (SYNONYM STAMP SEAL) (ADJECTIVE SUPPLY)
 (FLAGS NDESCBIT) (ACTION MD-X-PHARMSTAMP-F)>

<OBJECT MD-X-ORDERS (IN MD-X-NIGHT-PHARMACY) (DESC "order box")
 (SYNONYM BOX CARTON) (ADJECTIVE ORDER)
 (FLAGS NDESCBIT READBIT CONTBIT DOORBIT) (ACTION MD-X-ORDERS-F)>

<OBJECT MD-X-HEIGHTMARKS (IN MD-X-CHILDRENS-HALL) (DESC "height marks")
 (SYNONYM MARKS RULER) (ADJECTIVE HEIGHT)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-HEIGHTMARKS-F)>

<OBJECT MD-X-NURSEBUTTON (IN MD-X-CHILDRENS-HALL) (DESC "call button")
 (SYNONYM BUTTON BUZZER) (ADJECTIVE CALL)
 (FLAGS NDESCBIT) (ACTION MD-X-NURSEBUTTON-F)>

<OBJECT MD-X-TOYTRAM (IN MD-X-TOY-REPAIR-ROOM) (DESC "wooden tram")
 (SYNONYM TRAM MODEL) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (ACTION MD-X-TOYTRAM-F)>

<OBJECT MD-X-SPRINGTIN (IN MD-X-TOY-REPAIR-ROOM) (DESC "spring tin")
 (SYNONYM TIN TUB) (ADJECTIVE SPRING)
 (FLAGS NDESCBIT CONTBIT DOORBIT) (ACTION MD-X-SPRINGTIN-F)>

<OBJECT MD-X-PLAN (IN MD-X-QUIET-STAIR) (DESC "evacuation plan")
 (SYNONYM PLAN DIAGRAM) (ADJECTIVE EVACUATION)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-PLAN-F)>

<OBJECT MD-X-HOOD (IN MD-X-QUIET-STAIR) (DESC "hooded lamp")
 (SYNONYM LAMP SHADE) (ADJECTIVE HOODED)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-HOOD-F)>

<OBJECT MD-X-BEDROLL (IN MD-X-RECOVERY-NOOK) (DESC "bedroll stand")
 (SYNONYM STAND SHELF) (ADJECTIVE BEDROLL)
 (FLAGS NDESCBIT) (ACTION MD-X-BEDROLL-F)>

<OBJECT MD-X-HUMMINGMUG (IN MD-X-RECOVERY-NOOK) (DESC "humming mug")
 (SYNONYM MUG CUP) (ADJECTIVE HUMMING)
 (FLAGS NDESCBIT) (ACTION MD-X-HUMMINGMUG-F)>

<OBJECT MD-X-GONG (IN MD-X-BOILER-WALK) (DESC "spill gong")
 (SYNONYM GONG DISC) (ADJECTIVE SPILL)
 (FLAGS NDESCBIT) (ACTION MD-X-GONG-F)>

<OBJECT MD-X-RIBBON (IN MD-X-BOILER-WALK) (DESC "pressure ribbon")
 (SYNONYM RIBBON STREAMER) (ADJECTIVE PRESSURE)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-RIBBON-F)>

<OBJECT MD-X-SLIDER (IN MD-X-ROOF-ANNEX) (DESC "roof slider")
 (SYNONYM SLIDER SLIDE) (ADJECTIVE ROOF)
 (FLAGS NDESCBIT) (ACTION MD-X-SLIDER-F)>

<OBJECT MD-X-FOLDED (IN MD-X-ROOF-ANNEX) (DESC "folded stretcher")
 (SYNONYM STRETCHER LITTER) (ADJECTIVE FOLDED)
 (FLAGS NDESCBIT CONTBIT DOORBIT) (ACTION MD-X-FOLDED-F)>

<OBJECT MD-X-PRICEWHEEL (IN MD-X-SIGN-RAIL) (DESC "price wheel")
 (SYNONYM WHEEL DIAL) (ADJECTIVE PRICE)
 (FLAGS NDESCBIT READBIT TURNBIT) (ACTION MD-X-PRICEWHEEL-F)>

<OBJECT MD-X-SHOPSIGN (IN MD-X-SIGN-RAIL) (DESC "painted sign")
 (SYNONYM SIGN SHINGLE) (ADJECTIVE PAINTED)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SHOPSIGN-F)>

<OBJECT MD-X-DYERACK (IN MD-X-DYERS-BALCONY) (DESC "dye rack")
 (SYNONYM RACK RAILS) (ADJECTIVE DYE)
 (FLAGS NDESCBIT) (ACTION MD-X-DYERACK-F)>

<OBJECT MD-X-CORKTRAY (IN MD-X-DYERS-BALCONY) (DESC "cork tray")
 (SYNONYM TRAY PLATTER) (ADJECTIVE CORK)
 (FLAGS NDESCBIT) (ACTION MD-X-CORKTRAY-F)>

<OBJECT MD-X-CARBONBOOK (IN MD-X-INVOICE-BRIDGE) (DESC "carbon book")
 (SYNONYM BOOK INVOICES) (ADJECTIVE CARBON)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-CARBONBOOK-F)>

<OBJECT MD-X-BIRDBOWL (IN MD-X-PIGEON-EAVES) (DESC "bird bowl")
 (SYNONYM BOWL DISH) (ADJECTIVE BIRD)
 (FLAGS NDESCBIT) (ACTION MD-X-BIRDBOWL-F)>

<OBJECT MD-X-FLUTE (IN MD-X-PIGEON-EAVES) (DESC "rain flute")
 (SYNONYM FLUTE PIPE) (ADJECTIVE RAIN)
 (FLAGS NDESCBIT) (ACTION MD-X-FLUTE-F)>

<OBJECT MD-X-SIEVE (IN MD-X-PACKING-NURSERY) (DESC "seed sieve")
 (SYNONYM SIEVE SCREEN) (ADJECTIVE SEED)
 (FLAGS NDESCBIT) (ACTION MD-X-SIEVE-F)>

<OBJECT MD-X-REEL (IN MD-X-PACKING-NURSERY) (DESC "twine reel")
 (SYNONYM REEL ROLLER) (ADJECTIVE TWINE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-REEL-F)>

<OBJECT MD-X-PEEL (IN MD-X-BAKERY-FLUE) (DESC "cooling peel")
 (SYNONYM PEEL PADDLE) (ADJECTIVE COOLING)
 (FLAGS NDESCBIT) (ACTION MD-X-PEEL-F)>

<OBJECT MD-X-TIMER (IN MD-X-BAKERY-FLUE) (DESC "brick timer")
 (SYNONYM TIMER HOURGLASS) (ADJECTIVE BRICK)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-TIMER-F)>

<OBJECT MD-X-WHISTLE (IN MD-X-BROKERS-LANDING) (DESC "trade whistle")
 (SYNONYM WHISTLE PEA) (ADJECTIVE TRADE)
 (FLAGS NDESCBIT) (ACTION MD-X-WHISTLE-F)>

<OBJECT MD-X-BARROW (IN MD-X-BROKERS-LANDING) (DESC "fruit barrow")
 (SYNONYM BARROW TROLLEY) (ADJECTIVE FRUIT)
 (FLAGS NDESCBIT) (ACTION MD-X-BARROW-F)>

<OBJECT MD-X-COLDCATCH (IN MD-X-COLD-GALLERY) (DESC "painted catch")
 (SYNONYM CATCH HOOK) (ADJECTIVE PAINTED)
 (FLAGS NDESCBIT) (ACTION MD-X-COLDCATCH-F)>

<OBJECT MD-X-CLOTH (IN MD-X-COLD-GALLERY) (DESC "frost cloth")
 (SYNONYM CLOTH FABRIC) (ADJECTIVE FROST)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-X-CLOTH-F)>

<OBJECT MD-X-WALLCHART (IN MD-X-COVERED-CUT) (DESC "wall chart")
 (SYNONYM CHART MAP) (ADJECTIVE WALL)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-WALLCHART-F)>

<OBJECT MD-X-DRIPCAN (IN MD-X-COVERED-CUT) (DESC "drip can")
 (SYNONYM CAN PAIL) (ADJECTIVE DRIP)
 (FLAGS NDESCBIT) (ACTION MD-X-DRIPCAN-F)>

<OBJECT MD-X-PLEDGE (IN MD-X-NOTICE-VAULT) (DESC "pledge board")
 (SYNONYM BOARD PLACARD) (ADJECTIVE PLEDGE)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-PLEDGE-F)>

<OBJECT MD-X-GLASS (IN MD-X-NOTICE-VAULT) (DESC "brass magnifier")
 (SYNONYM MAGNIFIER LENS) (ADJECTIVE BRASS)
 (FLAGS NDESCBIT) (ACTION MD-X-GLASS-F)>

<OBJECT MD-X-TRUMPET (IN MD-X-LISTENING-POST) (DESC "ear trumpet")
 (SYNONYM TRUMPET HORN) (ADJECTIVE EAR)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-TRUMPET-F)>

<OBJECT MD-X-GAUGEDRUM (IN MD-X-LISTENING-POST) (DESC "gauge drum")
 (SYNONYM DRUM ROLLER) (ADJECTIVE GAUGE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-GAUGEDRUM-F)>

<OBJECT MD-X-PLANTER (IN MD-X-POCKET-GARDEN) (DESC "stone planter")
 (SYNONYM PLANTER POT) (ADJECTIVE STONE)
 (FLAGS NDESCBIT) (ACTION MD-X-PLANTER-F)>

<OBJECT MD-X-PINWHEEL (IN MD-X-POCKET-GARDEN) (DESC "pottery pinwheel")
 (SYNONYM PINWHEEL SPINNER) (ADJECTIVE POTTERY)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-PINWHEEL-F)>

<OBJECT MD-X-THERMOS (IN MD-X-TEA-CORNER) (DESC "tea thermos")
 (SYNONYM THERMOS FLASK) (ADJECTIVE TEA)
 (FLAGS NDESCBIT CONTBIT DOORBIT) (ACTION MD-X-THERMOS-F)>

<OBJECT MD-X-CUP (IN MD-X-TEA-CORNER) (DESC "chalk cup")
 (SYNONYM CUP HOLDER) (ADJECTIVE CHALK)
 (FLAGS NDESCBIT) (ACTION MD-X-CUP-F)>

<OBJECT MD-X-TAGS (IN MD-X-COAT-RAMP) (DESC "tag rail")
 (SYNONYM RAIL TICKETS) (ADJECTIVE TAG)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-TAGS-F)>

<OBJECT MD-X-RUG (IN MD-X-COAT-RAMP) (DESC "drip rug")
 (SYNONYM RUG RUNNER) (ADJECTIVE DRIP)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 10) (ACTION MD-X-RUG-F)>

<OBJECT MD-X-SHELTERBAR (IN MD-X-JUNCTION-SHELTER) (DESC "shelter bar")
 (SYNONYM BAR LEVER) (ADJECTIVE SHELTER)
 (FLAGS NDESCBIT) (ACTION MD-X-SHELTERBAR-F)>

<OBJECT MD-X-TALLY (IN MD-X-JUNCTION-SHELTER) (DESC "tally tray")
 (SYNONYM TRAY) (ADJECTIVE TALLY)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-X-TALLY-F)>

<OBJECT MD-X-PEGBELL (IN MD-X-BELL-SHELF) (DESC "peg bell")
 (SYNONYM BELL CHIME) (ADJECTIVE PEG)
 (FLAGS NDESCBIT) (ACTION MD-X-PEGBELL-F)>

<OBJECT MD-X-BAFFLE (IN MD-X-BELL-SHELF) (DESC "felt baffle")
 (SYNONYM BAFFLE PAD) (ADJECTIVE FELT)
 (FLAGS NDESCBIT) (ACTION MD-X-BAFFLE-F)>

<OBJECT MD-X-SURVEYTAB (IN MD-X-SURVEY-LOFT) (DESC "survey tablet")
 (SYNONYM TABLET) (ADJECTIVE SURVEY)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SURVEYTAB-F)>

<OBJECT MD-X-PRISM (IN MD-X-SURVEY-LOFT) (DESC "wind prism")
 (SYNONYM PRISM CRYSTAL) (ADJECTIVE WIND)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-PRISM-F)>

<OBJECT MD-X-COMB (IN MD-X-INSULATOR-MAZE) (DESC "ceramic comb")
 (SYNONYM COMB TEETH) (ADJECTIVE CERAMIC)
 (FLAGS NDESCBIT) (ACTION MD-X-COMB-F)>

<OBJECT MD-X-SPARKJAR (IN MD-X-INSULATOR-MAZE) (DESC "spark jar")
 (SYNONYM JAR GLOBE) (ADJECTIVE SPARK)
 (FLAGS NDESCBIT) (ACTION MD-X-SPARKJAR-F)>

<OBJECT MD-X-CHRONOMETER (IN MD-X-WATCH-ALCOVE) (DESC "rain chronometer")
 (SYNONYM CHRONOMETER CLOCK) (ADJECTIVE RAIN)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-CHRONOMETER-F)>

<OBJECT MD-X-SIGNALCUP (IN MD-X-WATCH-ALCOVE) (DESC "signal cup")
 (SYNONYM CUP GOBLET) (ADJECTIVE SIGNAL)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-SIGNALCUP-F)>

<OBJECT MD-X-MONITOR (IN MD-X-LIGHTNING-CLOISTER) (DESC "crack monitor")
 (SYNONYM MONITOR STRIP) (ADJECTIVE CRACK)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-MONITOR-F)>

<OBJECT MD-X-SHIELD (IN MD-X-LIGHTNING-CLOISTER) (DESC "thunder shield")
 (SYNONYM SHIELD HOOD) (ADJECTIVE THUNDER)
 (FLAGS NDESCBIT) (ACTION MD-X-SHIELD-F)>

<OBJECT MD-X-SHUTTERFLAG (IN MD-X-SIREN-LANDING) (DESC "shutter flag")
 (SYNONYM FLAG) (ADJECTIVE SHUTTER)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SHUTTERFLAG-F)>

<OBJECT MD-X-REED (IN MD-X-SIREN-LANDING) (DESC "tuning reed")
 (SYNONYM REED) (ADJECTIVE TUNING)
 (FLAGS NDESCBIT) (ACTION MD-X-REED-F)>

<OBJECT MD-X-DOG (IN MD-X-COUNTER-LANDING) (DESC "gate dog")
 (SYNONYM DOG PAWL) (ADJECTIVE GATE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-DOG-F)>

<OBJECT MD-X-CAPSTAN (IN MD-X-COUNTER-LANDING) (DESC "spare capstan")
 (SYNONYM CAPSTAN WINCH) (ADJECTIVE SPARE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-CAPSTAN-F)>

<ROUTINE WINDOW-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <MSG-WINDOW-EXAMINE>)
       (<VERB? OPEN> <MSG-WINDOW-OPEN>)
       (<VERB? CLOSE> <MSG-WINDOW-CLOSE>)
       (<VERB? RUB> <MSG-WINDOW-RUB>)
       (<VERB? RPG-ATTACK> <MSG-WINDOW-ATTACK>)>>

<ROUTINE MD-RESCUE-STRAP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-RESCUE-STRAP>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (<MD-STRAP-TAUT?>
               <TELL "The strap holds the tram against the rail. The old cable no longer jerks when the carriage moves" ,PERIOD>)
              (T <TELL "A bright orange strap with a hook at each end. One fits the tram's grab bar; the other could clip around an unbroken rail" ,PERIOD>)>)
       (<AND <MD-STRAP-TAUT?> <VERB? TAKE UNTIE>>
        <COND (,RESCUED <TELL "Leave the strap in place for the repair crew" ,PERIOD>)
              (<ITAKE> <TELL "You unclip the strap. The tram swings again" ,PERIOD>)>
        <RTRUE>)
       (<VERB? TIE PUT-ON>
        <COND (,RESCUED <TELL "The passengers are safe. Leave the tram for the repair crew" ,PERIOD>)
              (<NOT <EQUAL? ,PRSI ,RAILS>>
               <TELL "The strap needs something solid that won't swing along with the tram. Try a rail on the bridge" ,PERIOD>)
              (<MD-STRAP-TAUT?> <TELL "The strap is already holding the tram steady" ,PERIOD>)
              (<NOT <HELD? ,MD-RESCUE-STRAP>> <TELL "Pick up the orange strap first" ,PERIOD>)
              (T <MOVE ,MD-RESCUE-STRAP ,RAILS>
                 <FSET ,MD-RESCUE-STRAP ,NDESCBIT>
                 <TELL "You clip one hook to the tram's grab bar and the other to a solid rail. The carriage stops swinging. Below you, the chief moves the net underneath the children and gives you a thumbs-up" ,PERIOD>)>)
       (<VERB? USE> <TELL "Tie the strap to the rail to steady the carriage" ,PERIOD>)>>

<ROUTINE TRAM-F ()
 <COND (<NOT <EQUAL? ,PRSO ,TRAM>> <RFALSE>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (,RESCUED <MSG-TRAM-EXAMINE-RESCUED>)
              (T <MSG-TRAM-EXAMINE>)>)
       (<VERB? LISTEN>
        <COND (,RESCUED <MSG-TRAM-LISTEN-RESCUED>)
              (T <MSG-TRAM-LISTEN>)>)
       (<VERB? PUSH> <MSG-TRAM-PUSH>)
       (<VERB? RPG-ATTACK> <MSG-TRAM-ATTACK>)
       (<VERB? TAKE CLIMB-ON CLIMB-FOO THROUGH USE>
        <COND (,RESCUED <MSG-TRAM-RESCUE-RESCUED>)
              (T <MSG-TRAM-TRY-RESCUE>)>)
       (<VERB? RPG-RESCUE PULL MOVE RAISE>
        <COND (,RESCUED <MSG-TRAM-RESCUE-RESCUED>)
              (<OR <MD-STRAP-TAUT?> <HERO-RESCUE-CHECK>>
               <SETG RESCUED T> <GAIN ,HERO ,A-KARMA 10>
               <MSG-TRAM-RESCUED-NOW>)
              (T <MSG-TRAM-RESCUE-FAILED> <HERO-HURT 5>)>
        <RTRUE>)>>

<ROUTINE RAILS-F ()
 <COND (<VERB? EXAMINE> <MSG-RAILS-EXAMINE>)
       (<AND <EQUAL? ,PRSO ,RAILS> <VERB? KNOCK>>
        <COND (<MD-BRIDGE-CALL-AVAILABLE?>
               <SETG MD-BRIDGE-CALL 2>
               <TELL "You knock twice on the rail. The boy below knocks twice on the rail post, then lets go of his foil blanket long enough to wave. This time you can see him smile" ,PERIOD>)
              (T <TELL "The steel rings once and the wind takes it" ,PERIOD>)>)
       (<VERB? LEAP> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)
       (<VERB? CLIMB-ON CLIMB-FOO CLIMB-UP> <MSG-RAILS-CLIMB-ON>)
       (<VERB? TAKE PULL MOVE PUSH RAISE> <MSG-RAILS-TAKE>)
       (<VERB? RUB> <MSG-RAILS-RUB>)
       (<VERB? RPG-ATTACK> <MSG-RAILS-ATTACK>)>>

<ROUTINE CABLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,CABLE>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,RESCUED <MSG-CABLE-EXAMINE-RESCUED>)
              (T <MSG-CABLE-EXAMINE>)>)
       (<VERB? LISTEN> <MSG-CABLE-LISTEN>)
       (<VERB? RUB> <MSG-CABLE-RUB>)
       (<VERB? RPG-ATTACK> <MSG-CABLE-ATTACK>)
       (<VERB? TAKE CLIMB-ON CLIMB-FOO CLIMB-UP>
        <COND (,RESCUED <MSG-CABLE-TAKE-RESCUED>)
              (T <MSG-CABLE-TRY-RESCUE>)>)
       (<VERB? PULL MOVE RAISE RPG-RESCUE>
        <COND (,RESCUED <MSG-CABLE-TAKE-RESCUED>)
              (T <PERFORM ,V?RPG-RESCUE ,TRAM>)>
        <RTRUE>)>>

<ROUTINE MD-INSPECTION-LAMP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-INSPECTION-LAMP>> <RFALSE>)
       (<VERB? EXAMINE LOOK-BEHIND>
        <COND (,MD-LAMP-AIMED
               <TELL "Its bright oval is on the far wall. The hinge can swing back toward the doorway" ,PERIOD>)
              (T <TELL "It throws a sharp oval across the threshold. The drone's red eye flicks to the beam each time rain crosses it. The lamp swivels on a hinge" ,PERIOD>)>)
       (<AND <VERB? MOVE PUSH TURN> <NOT ,PRSI>>
        <COND (,MD-LAMP-AIMED
               <SETG MD-LAMP-AIMED <>>
               <TELL "You swing the lamp back to the doorway.">
               <COND (<NOT ,DISABLED> <TELL " The drone leaves the wall and hangs in front of the lever again.">)>
               <CRLF>)
              (T <SETG MD-LAMP-AIMED T>
                 <TELL "You swing the lamp toward the far wall. The patch of light skates across the concrete.">
                 <COND (<NOT ,DISABLED>
                        <TELL " The red eye follows it, then stays there, searching the wall. The lever is clear.">)>
                 <CRLF>)>
        <RTRUE>)
       (<VERB? TAKE> <TELL "It's fixed to the wall, but the hinge moves" ,PERIOD>)>>

<ROUTINE CONSOLE-F ("AUX" DISTRACTED)
 <COND (<NOT <EQUAL? ,PRSO ,CONSOLE>> <RFALSE>)
       (<VERB? EXAMINE OPEN LOOK-INSIDE SEARCH>
        <MSG-CONSOLE-EXAMINE>
        <COND (<MD-DRONE-WATCHING-WALL?>
               <TELL " The drone is watching the light on the far wall. You can reach the lever while it looks away" ,PERIOD>)
              (<NOT ,DISABLED> <MSG-CONSOLE-EXAMINE-NOT-DISABLED> <CRLF>)
              (T <CRLF>)>)
       (<VERB? RUB LISTEN> <MSG-CONSOLE-RUB>)
       (<VERB? TAKE> <MSG-CONSOLE-TAKE>)
       (<VERB? RPG-ATTACK> <MSG-CONSOLE-ATTACK>)
       (<VERB? RPG-DISABLE PULL MOVE PUSH TURN USE>
        <COND (,MD-CLEAR
               <MD-CITY-ENDING>
               <MSG-CONSOLE-WIN>
               <FINISH>)
              (,MD-RELAY
               <TELL "The relay is waiting for the city's clearance. The river stairs are west from the bridge." CR>
               <MD-CITY-HELP>)
              (<OR ,DISABLED <SET DISTRACTED <MD-DRONE-WATCHING-WALL?>> <HERO-CHECK-REASON>>
               <COND (.DISTRACTED
                      <TELL "You reach the lever while the drone searches the wall. As the bypass takes over, it folds its rotors and settles to the floor without a shot" ,PERIOD>)>
               <SETG DISABLED T> <SET-STAT ,DRONE-STATS ,A-HEALTH 0> <GAIN ,HERO ,A-KARMA 20>
               <SETG MD-RELAY T>
               <TELL "The console wakes. The guard's last order was to hold the relay until the streets were clear. The crews need to clear both district feeds before the city can take power. The rescue crew opens the river stairs west from the bridge." CR>
               <COND (<NOT <0? ,LAST-ROLL>> <TELL "(Karma +20.)" CR>)>
               <RTRUE>)
              (T <MSG-CONSOLE-COUNTER> <HERO-HURT 10>)>
        <RTRUE>)>>

<ROUTINE KIT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,SUPPLIES>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,BOOSTED <MSG-KIT-EXAMINE-BOOSTED>)
              (T <MSG-KIT-EXAMINE>)>)
       (<VERB? OPEN LOOK-INSIDE SEARCH>
        <COND (,BOOSTED <MSG-KIT-EXAMINE-BOOSTED>)
              (T <MSG-KIT-OPEN>)>)
       (<VERB? TAKE> <MSG-KIT-TAKE>)
       (<VERB? RPG-ATTACK> <MSG-KIT-ATTACK>)
       (<VERB? RPG-POWER USE>
        <COND (,BOOSTED <MSG-KIT-POWER-BOOSTED>)
              (<NOT <L? <STAT ,HERO ,A-HEALTH> <MAX-STAT ,HERO ,A-HEALTH>>> <MSG-KIT-UNHURT>)
              (<SPEND ,HERO ,A-KARMA 10>
               <SETG BOOSTED T>
               <MSG-KIT-USED <GAIN ,HERO ,A-HEALTH 20> <STAT ,HERO ,A-HEALTH> <MAX-STAT ,HERO ,A-HEALTH> <STAT ,HERO ,A-KARMA>>)
              (T <MSG-KIT-NO-KARMA <STAT ,HERO ,A-KARMA>>)>
        <RTRUE>)>>

<ROUTINE RAIN-F ()
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? ,HERE ,DISPATCH> <MSG-RAIN-DISPATCH>)
              (<EQUAL? ,HERE ,BRIDGE> <MSG-RAIN-BRIDGE>)
              (T <MSG-RAIN-EXAMINE>)>)
       (<VERB? LISTEN> <MSG-RAIN-LISTEN>)
       (<VERB? SMELL> <MSG-RAIN-SMELL>)
       (<VERB? TAKE RUB> <MSG-RAIN-TAKE>)>>

<ROUTINE CITY-F ()
 <COND (<VERB? EXAMINE> <MSG-CITY-EXAMINE>)
       (<VERB? LISTEN> <MSG-CITY-LISTEN>)>>

<ROUTINE RIVER-F ()
 <COND (<VERB? EXAMINE> <MSG-RIVER-EXAMINE>)
       (<VERB? SWIM LEAP THROUGH> <MSG-RIVER-SWIM>)
       (<VERB? DRINK> <MSG-RIVER-DRINK>)
       (<VERB? LISTEN> <MSG-RIVER-LISTEN>)>>

<ROUTINE BRIDGE-SPAN-F ()
 <COND (<AND <EQUAL? ,HERE ,BRIDGE> <VERB? LOOK-UNDER>>
        <COND (,RESCUED
               <TELL "The crew's stair runs down alongside the bridge. Below it someone put foil under the last rung so it wouldn't blow away." CR>)
              (T <TELL "You see the crew's net under the swinging carriage. Keep to the rails until the passengers are free." CR>)>)
       (<VERB? EXAMINE>
        <COND (<EQUAL? ,HERE ,DISPATCH> <MSG-BRIDGE-SPAN-DISPATCH>)
              (<EQUAL? ,HERE ,BRIDGE> <MSG-BRIDGE-SPAN-BRIDGE>)
              (T <MSG-BRIDGE-SPAN-EXAMINE>)>)
       (<VERB? THROUGH CLIMB-ON WALK-TO>
        <COND (<EQUAL? ,HERE ,DISPATCH> <WALK-TO-BRIDGE>)
              (<EQUAL? ,HERE ,RELAY> <WALK-TO-BRIDGE>)
              (T <MSG-BRIDGE-SPAN-THROUGH>)>
        <RTRUE>)
       (<VERB? LEAP> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)>>

<ROUTINE DISTANT-TRAM-F ()
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? ,HERE ,MD-HANDOVER-PORCH ,MD-HANDWHEEL-ARCH>
               <TELL "The bridge deck is between you and the tram. The last sound from its cable comes down through the steel, not through an opening you could climb." CR>)
              (T <MSG-DISTANT-TRAM-EXAMINE>)>)
       (<VERB? RPG-RESCUE> <MSG-DISTANT-TRAM-RESCUE>)>>

<ROUTINE STATION-F ()
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? ,HERE ,RELAY> <MSG-STATION-INSIDE>)
              (T <MSG-STATION-EXAMINE>)>)
       (<VERB? THROUGH WALK-TO>
        <COND (<EQUAL? ,HERE ,RELAY> <MSG-STATION-ALREADY-INSIDE>) (T <WALK-TO-RELAY>)>
        <RTRUE>)
       (<VERB? LISTEN> <MSG-STATION-LISTEN>)>>

<ROUTINE STATION-DOOR-F ()
 <COND (<VERB? EXAMINE> <MSG-STATION-DOOR-EXAMINE>)
       (<VERB? CLOSE LOCK> <MSG-STATION-DOOR-CLOSE>)
       (<VERB? OPEN> <MSG-STATION-DOOR-OPEN>)
       (<VERB? KNOCK> <MSG-STATION-DOOR-KNOCK>)
       (<VERB? THROUGH>
        <COND (<EQUAL? ,HERE ,RELAY> <WALK-TO-BRIDGE>) (T <WALK-TO-RELAY>)>
        <RTRUE>)>>

<ROUTINE DUTY-BOARD-F ()
 <COND (<VERB? EXAMINE READ> <MSG-DUTY-BOARD>)
       (<VERB? TAKE MOVE PUSH> <MSG-DUTY-BOARD-TAKE>)
       (<VERB? RPG-ATTACK> <MSG-DUTY-BOARD-ATTACK>)>>

<ROUTINE MD-FLOOD-GAUGE-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG MD-GAUGE T>
        <TELL "Water is above the lower mark. Someone has scored SAFE beside the upper mark and drawn the yard wheel beside it. Bring the ferry platform up to that mark." CR>)>>

<ROUTINE MD-YARD-WHEEL-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-PLATFORM <TELL "The wheel is stopped at the upper mark. The ferry platform is level with the landing." CR>)
              (T <TELL "The platform is too low to reach the ferry. Read the flood gauge at the stairs for the right level." CR>)>)
       (<VERB? MOVE PUSH PULL TURN USE>
        <COND (,MD-PLATFORM <TELL "The platform is already level." CR>)
              (<NOT ,MD-GAUGE> <TELL "There are two stops. Check the flood gauge before choosing one." CR>)
              (T <SETG MD-PLATFORM T>
                 <TELL "The platform rises past the wash and comes level with the path north to the ferry landing." CR>)>)>>

<ROUTINE MD-PUMP-CHEST-F ()
 <COND (<VERB? OPEN>
        <FSET ,MD-PUMP-CHEST ,OPENBIT>
        <COND (<IN? ,MD-FERRY-HOOK ,MD-PUMP-CHEST> <TELL "A ferry hook lies inside the chest." CR>)
              (T <TELL "The recess for the ferry hook is empty." CR>)>)
       (<VERB? EXAMINE>
        <TELL "There is a ferry emblem on the lid. The chest opens by hand." CR>)>>

<ROUTINE MD-FERRY-HOOK-F ()
 <COND (<AND <VERB? TAKE> <IN? ,MD-FERRY-HOOK ,MD-FERRY-LINE>>
        <TELL "Leave the hook in the line. It is holding the ferry." CR>)
       (<VERB? EXAMINE> <TELL "The hook catches the eye at the end of a ferry line. Fitted to that line, it can hold the boat against the landing." CR>)>>

<ROUTINE MD-FERRY-LINE-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,MD-FERRY-HOOK> <EQUAL? ,PRSI ,MD-FERRY-LINE>>
        <COND (,MD-LINE <TELL "The ferry is already secured." CR>)
              (T <MOVE ,MD-FERRY-HOOK ,MD-FERRY-LINE>
                 <SETG MD-LINE T>
                 <TELL "You catch the loose eye with the hook. The boat comes alongside. Now you can RESCUE DECKHAND." CR>)>)
       (<AND <VERB? EXAMINE PULL MOVE> <EQUAL? ,PRSO ,MD-FERRY-LINE>>
        <COND (,MD-LINE <TELL "The line holds the ferry against the landing." CR>)
              (T <TELL "The line needs a ferry hook. Put the hook in the ferry line to hold the boat." CR>)>)>>

<ROUTINE MD-CLINIC-LEVER-F ()
 <MD-SEND-CREW 1>>

<ROUTINE MD-MARKET-LEVER-F ()
 <MD-SEND-CREW 2>>

<ROUTINE MD-SEND-CREW (ROUTE)
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? .ROUTE 1> <TELL "This signal sends Inez's crew to the clinic. They can raise the receiving ramp while you work inside." CR>)
              (T <TELL "This signal sends Inez's crew to the market. They can steady the cart and clear the stock passage." CR>)>
        <TELL "The crew can take one call. The other district has a way through by hand." CR>)
       (<VERB? PULL PUSH MOVE TURN USE>
        <COND (,MD-CREW <TELL "The crew is out on the call. The other district has a manual way through." CR>)
              (<NOT ,MD-FERRY> <TELL "You need a crew to answer this signal. Rescue the deckhand at the ferry landing first." CR>)
              (T
               <MD-DISPATCH-CREW .ROUTE>
               <COND (<EQUAL? .ROUTE 1> <TELL "Inez answers from the quay. Her crew is heading to the clinic. When you get there, use the bay intercom to coordinate the lift." CR>)
                     (T <TELL "Inez answers from the quay. Her crew is heading to the market. When you get there, pull the cart brake while they hold the load." CR>)>)>)>>

<ROUTINE MD-MANIFEST-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,MD-FERRY> <TELL "There is a space for the ferry deckhand. Her boat is still at the landing." CR>)
              (<NOT ,MD-CREW> <TELL "Inez has signed in and is waiting for your choice from the signal cabin." CR>)
              (T <SETG MD-MANIFEST-READ T>
                 <TELL "Inez signed in. Her notes say Mara is holding the clinic together and Tomas is looking after the market. The clinic moved its patients to the trolley. The market needs something to bridge the last gap below the stalls." CR>)>)>>

<ROUTINE MD-DETOUR-BOARD-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "The sign marks a dry walk to Triage Junction west. From there the clinic is north and the market west. The steps to the Heights need calls from both roofs." CR>)>>

<ROUTINE MD-INCIDENT-BOARD-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "Crew: ">
        <COND (<EQUAL? ,MD-CREW 1> <TELL "clinic">)
              (<EQUAL? ,MD-CREW 2> <TELL "market">)
              (T <TELL "waiting for a signal">)>
        <COND (<AND ,MD-CREW <L? ,MD-CREW-PHASE 3>>
               <TELL " (on the way)">)>
        <TELL ". Clinic roof: ">
        <COND (,MD-CLINIC-REPORT <TELL "checked in">) (T <TELL "unconfirmed">)>
        <TELL ". Market roof: ">
        <COND (,MD-MARKET-REPORT <TELL "checked in">) (T <TELL "unconfirmed">)>
        <TELL "." CR>)>>

<ROUTINE MD-INTERCOM-F ()
 <COND (<VERB? EXAMINE LISTEN> <TELL "The intercom connects to the ramp crew. Use it to ask them to raise the ramp." CR>)
       (<VERB? USE PUSH TALK RPG-POWER>
        <COND (,MD-RAMP <TELL "'The ramp is up. Mara's got the ward,' someone answers." CR>)
              (<AND <EQUAL? ,MD-CREW 1> <G=? ,MD-CREW-PHASE 3>>
               <SETG MD-RAMP T>
               <TELL "Inez answers through the intercom. The crew raises the ramp together. You hear Mara clearing a path for the first trolley." CR>)
              (<EQUAL? ,MD-CREW 1>
               <TELL "Footsteps on the other end. The crew is still on its way. You can raise the ramp with the hand pump instead of waiting." CR>)
              (T <TELL "'Nobody's on the lift yet,' says Mara. 'Turn the hand pump here at the bay and I'll meet you inside.'" CR>)>)>>

<ROUTINE MD-HAND-PUMP-F ()
 <COND (<VERB? EXAMINE> <TELL "The hand pump raises the receiving ramp from the bay. Its handle is within reach." CR>)
       (<VERB? TURN USE MOVE PULL PUSH>
        <COND (,MD-RAMP <TELL "The ramp is up and holding." CR>)
              (T <SETG MD-RAMP T>
                 <TELL "You work the pump until the ramp rises flush with the floor. Mara calls that she can roll a trolley over it now." CR>)>)>>

<ROUTINE MD-RAMP-RAIL-F ()
 <COND (<VERB? EXAMINE LISTEN PUSH>
        <SETG MD-RAIL T>
        <TELL "The guard rail is along the wall. The outer edge is exposed. The trolley's outer wheel needs its catch set before Mara takes it onto the ramp." CR>)>>

<ROUTINE MD-WARD-CARD-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG MD-WARD-CARD-READ T>
        <TELL "Mara's instructions are still legible. Check the ramp rail south of here to see which trolley wheel needs its catch. After everyone is safe upstairs, push the ward repeater." CR>)>>

<ROUTINE MD-WARD-TROLLEY-F ()
 <COND (<VERB? EXAMINE> <TELL "The trolley has a catch at each wheel. Check the guard rail on the receiving ramp, then push the trolley to set the appropriate catch." CR>)
       (<VERB? PUSH MOVE TURN USE>
        <COND (,MD-TROLLEY <TELL "The trolley is under control." CR>)
              (<NOT ,MD-RAIL> <TELL "Check the ramp rail first so you know which wheel to lock." CR>)
              (T <SETG MD-TROLLEY T>
                 <TELL "You set the catch at the outer wheel. The trolley will turn away from the open edge." CR>)>)>>

<ROUTINE MD-SUPPLY-CABINET-F ()
 <COND (<VERB? EXAMINE> <TELL "The cabinet holds the clinic's spare link. Mara has asked people to leave it here until the patients are upstairs." CR>)
       (<VERB? OPEN>
        <COND (<NOT ,MD-CLINIC> <TELL "Mara is still using the emergency spares. Help with the ward rescue first." CR>)
              (T <FSET ,MD-SUPPLY-CABINET ,OPENBIT>
                 <COND (<IN? ,MD-INSULATED-LINK ,MD-SUPPLY-CABINET> <TELL "The insulated link lies inside the cabinet." CR>)
                       (T <TELL "The slot for the link is empty." CR>)>)>)>>

<ROUTINE MD-WARD-REPEATER-F ()
 <COND (<VERB? EXAMINE> <TELL "The ward repeater sends the ward's all-clear to the roof plate. Push it once Mara's patients are safe." CR>)
       (<VERB? PUSH MOVE USE TURN>
        <COND (<NOT ,MD-CLINIC> <TELL "The ward is still occupied. Help the patients downstairs before sending an all-clear." CR>)
              (,MD-WARD-CALL <TELL "The repeater has already sent the all-clear up to the roof." CR>)
              (T <SETG MD-WARD-CALL T>
                 <TELL "The repeater clicks twice. The roof plate can send the ward's all-clear to the Heights now." CR>)>)>>

<ROUTINE MD-CHECK-ROOFS ()
 <COND (<AND ,MD-CLINIC-REPORT ,MD-MARKET-REPORT>
        <SETG MD-ROOFS T>
        <TELL "Both roofs have called in. The steps up from Triage Junction are open." CR>)>
 <RTRUE>>

<ROUTINE MD-ROOF-PLATE-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "The roof plate lists an insulated link for the Heights booster. ">
        <COND (,MD-CLINIC-REPORT <TELL "The indicator shows that the Heights received your report." CR>)
              (T <TELL "A stud beside the indicator forwards the all-clear. Use the roof plate to press it." CR>)>)
       (<VERB? USE PUSH>
        <COND (,MD-CLINIC-REPORT <TELL "The clinic report is already on the line. The Heights booster takes the clinic's insulated link." CR>)
              (<NOT ,MD-WARD-CALL> <TELL "The plate is waiting for the ward repeater on the roof stairs. It can forward the all-clear once the patients are safe." CR>)
              (T <SETG MD-CLINIC-REPORT T>
                 <TELL "You acknowledge the raised plate. The Heights can see that the clinic patients are clear. The plate also names the booster mount for the clinic's insulated link." CR>
                 <MD-CHECK-ROOFS>)>)>>

<ROUTINE MD-LOAD-BOARD-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG MD-LOAD T>
        <TELL "Brace the cart before you pull its brake. Inez's crew can hold the load. If they are elsewhere, take the wheel chock from the tool stall and PUT CHOCK UNDER CART." CR>)>>

<ROUTINE MD-WHEEL-CHOCK-F ()
 <COND (<AND <VERB? TAKE> <IN? ,MD-WHEEL-CHOCK ,MD-MARKET-CART>>
        <TELL "The cart is resting on the chock. Leave it in place for the people crossing." CR>)
       (<VERB? EXAMINE>
        <TELL "The wedge is cut to brace a heavy wheel. Put it under the market cart if the crew is elsewhere." CR>)>>

<ROUTINE MD-MARKET-CART-F ()
 <COND (<AND <VERB? PUT-UNDER PUT> <EQUAL? ,PRSO ,MD-WHEEL-CHOCK> <EQUAL? ,PRSI ,MD-MARKET-CART>>
        <COND (,MD-CART <TELL "The cart is already secured clear of the passage." CR>)
              (T <MOVE ,MD-WHEEL-CHOCK ,MD-MARKET-CART>
                 <TELL "You seat the chock under the loaded wheel. You can pull the cart brake safely now." CR>)>)
       (<VERB? EXAMINE>
        <COND (,MD-CART <TELL "The cart is clear of the stock passage." CR>)
              (T <TELL "The brake is holding a loaded cart. The load board in the arcade explains how to brace it." CR>)>)
       (<VERB? MOVE PULL PUSH TURN UNTIE USE>
        <COND (,MD-CART <TELL "The cart is already clear of the passage." CR>)
              (<NOT ,MD-LOAD> <TELL "The cart could roll toward you. Read the load board in the arcade before you pull the brake." CR>)
              (<AND <EQUAL? ,MD-CREW 2> <G=? ,MD-CREW-PHASE 3>>
               <SETG MD-CART T>
               <TELL "Inez's crew takes the weight. You pull the brake and they walk the cart aside, opening the stock passage north." CR>)
              (<IN? ,MD-WHEEL-CHOCK ,MD-MARKET-CART>
               <SETG MD-CART T>
               <TELL "The chock takes the weight. You ease back the brake, swing the cart aside and set it down on the chock. The stock passage is open." CR>)
              (T <TELL "No crew is on the cart. Fetch the wheel chock from the tool stall and put it under the cart first." CR>)>)>>

<ROUTINE MD-AWNING-STRAP-F ()
 <COND (<VERB? EXAMINE> <TELL "The loose strap pulls across the walkway with each gust. Pull it tight to clear the way for the stallholders." CR>)
       (<VERB? MOVE PULL PUSH USE>
        <COND (,MD-AWNING <TELL "The strap is tied back." CR>)
              (T <SETG MD-AWNING T>
                 <TELL "You tie the loose strap back. The awning leaves a clear path through the stock passage." CR>)>)>>

<ROUTINE MD-RESCUE-BENCH-F ()
 <COND (<VERB? EXAMINE> <TELL "The bench will reach from the high row to dry floor if you push it onto its feet." CR>)
       (<VERB? MOVE PUSH PULL TURN USE>
        <COND (,MD-BENCH <TELL "The bench is already steady beneath the stalls." CR>)
              (T <SETG MD-BENCH T>
                 <TELL "The bench settles on its feet, close enough for two people to steady a third as they climb down." CR>)>)>>

<ROUTINE MD-BATTERY-LOCKER-F ()
 <COND (<VERB? EXAMINE> <TELL "The locker keeps a charged buffer cell. The market needs that backup until the stallholders are safe." CR>)
       (<VERB? OPEN>
        <COND (<NOT ,MD-MARKET> <TELL "Leave the backup here until Tomas has brought the stallholders out." CR>)
              (T <FSET ,MD-BATTERY-LOCKER ,OPENBIT>
                 <COND (<IN? ,MD-BUFFER-CELL ,MD-BATTERY-LOCKER> <TELL "A charged buffer cell lies in the locker." CR>)
                       (T <TELL "The recess for the buffer cell is empty." CR>)>)>)>>

<ROUTINE MD-ROOF-BEACON-F ()
 <COND (<VERB? EXAMINE> <TELL "The beacon is the market's way to call the Heights. Pull its handle when the stallholders are clear." CR>)
       (<VERB? MOVE PULL PUSH TURN USE>
        <COND (,MD-MARKET-REPORT <TELL "The beacon is reporting the market clear." CR>)
              (<NOT ,MD-MARKET> <TELL "Tomas is still counting people down in the hall. Free the stallholders before you signal." CR>)
              (T <SETG MD-MARKET-REPORT T>
                 <TELL "The beacon flashes over the roofs. The Heights repeats the signal. Tomas says the word 'everyone' quietly, as if he has just counted to it." CR>
                 <MD-CHECK-ROOFS>)>)>>

<ROUTINE MD-CIRCUIT-LEDGER-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG MD-LEDGER T>
        <TELL "The clinic has sent an insulated link for the booster mount. The market cell belongs in the accumulator hall. Once both are in, listen for a reply at the lookout. The reply tells you when to turn the transfer drum." CR>)>>

<ROUTINE MD-BOOSTER-MOUNT-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,MD-BOOSTER-MOUNT>>
        <COND (<EQUAL? ,PRSO ,MD-BUFFER-CELL> <TELL "The buffer cell belongs in the accumulator hall to the north. This mount takes " THE ,MD-INSULATED-LINK ,PERIOD>)
              (<NOT <EQUAL? ,PRSO ,MD-INSULATED-LINK>> <TELL "The mount only takes the clinic's insulated link." CR>)
              (,MD-LINK <TELL "The clinic link is seated." CR>)
              (<NOT ,MD-LEDGER> <TELL "Check the circuit ledger at Heights Steps before fitting the link." CR>)
              (T <SETG MD-LINK T>
                 <MOVE ,MD-INSULATED-LINK ,MD-BOOSTER-MOUNT>
                 <TELL "The clinic link seats in its mount. Warm light travels out toward the clinic roof." CR>)>)
       (<VERB? EXAMINE>
        <COND (,MD-LINK <TELL "The clinic's insulated link is in place." CR>)
              (T <TELL "The empty booster mount takes the clinic's insulated link." CR>)>)>>

<ROUTINE MD-BUFFER-SOCKET-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,MD-BUFFER-SOCKET>>
        <COND (<EQUAL? ,PRSO ,MD-INSULATED-LINK> <TELL "The insulated link belongs in the booster gallery to the south. This socket takes " THE ,MD-BUFFER-CELL ,PERIOD>)
              (<NOT <EQUAL? ,PRSO ,MD-BUFFER-CELL>> <TELL "The socket only takes the market's buffer cell." CR>)
              (,MD-BUFFER <TELL "The market cell is seated." CR>)
              (<NOT ,MD-LEDGER> <TELL "Check the circuit ledger at Heights Steps before fitting the cell." CR>)
              (T <SETG MD-BUFFER T>
                 <MOVE ,MD-BUFFER-CELL ,MD-BUFFER-SOCKET>
                 <TELL "The buffer cell drops into the socket and takes the load. The room holds its light through the next gust." CR>)>)
       (<VERB? EXAMINE>
        <COND (,MD-BUFFER <TELL "The market's buffer cell is holding a steady load." CR>)
              (T <TELL "The empty socket takes the charged buffer cell from the market." CR>)>)>>

<ROUTINE MD-CROSSOVER-HORN-F ()
 <COND (<VERB? LISTEN EXAMINE USE>
        <COND (<NOT <AND ,MD-LINK ,MD-BUFFER>>
               <TELL "You hear the wind and a thin whine. The horn will carry the crews' replies once the booster and accumulator are ready." CR>)
              (T <SETG MD-HORN T>
                 <COND (<EQUAL? ,MD-CREW 1>
                        <TELL "Mara comes through first. She's holding Inez's radio. 'The clinic is clear. Wait for Tomas.' A second voice answers from the market. Both roofs are ready." CR>)
                       (T <TELL "Tomas comes through first on Inez's radio. 'The market is clear. Give Mara a moment.' Then the clinic answers. Both roofs are ready." CR>)>
                 <TELL "The two short notes are the cue to turn " THE ,MD-TRANSFER-DRUM ,PERIOD>)>)>>

<ROUTINE MD-TRANSFER-DRUM-F ()
 <COND (<VERB? EXAMINE> <TELL "The drum transfers the live circuit to the main feeder. The lookout horn relays the crews' ready signal." CR>)
       (<VERB? TURN MOVE PULL PUSH USE>
        <COND (,MD-TRANSFER <TELL "The main feeder is holding steady." CR>)
              (<NOT ,MD-HORN> <TELL "Listen at the lookout before transferring. You need both roofs to answer." CR>)
              (T <SETG MD-TRANSFER T>
                 <TELL "The drum catches on the second note. The feeder holds under load. Head east along the line walk for " THE ,MD-INSPECTION-LATCH ,PERIOD>)>)>>

<ROUTINE MD-INSPECTION-LATCH-F ()
 <COND (<VERB? EXAMINE> <TELL "The inspection latch holds the feeder path shut while the circuit is untested." CR>)
       (<VERB? OPEN MOVE PUSH PULL USE>
        <COND (,MD-LATCH <TELL "The feeder path is already clear." CR>)
              (<NOT ,MD-TRANSFER> <TELL "Test the feed with the transfer drum first." CR>)
              (T <SETG MD-LATCH T>
                 <TELL "The latch lifts. The feeder path is clear all the way to the landing." CR>)>)>>

<ROUTINE MD-FEEDER-HANDSET-F ()
 <COND (<VERB? EXAMINE LISTEN> <TELL "Use the handset to tell the relay you have checked the feeder. The relay crew will open the steps down." CR>)
       (<VERB? USE TALK PUSH>
        <COND (,MD-CLEAR <TELL "The relay is ready for you. The steps are open down to the console." CR>)
              (T <SETG MD-CLEAR T>
                 <TELL "'Both districts safe, feeder steady,' you tell dispatch. The steps down to the relay open. At the console you can bring the city back onto the line." CR>)>)>>

<ROUTINE MD-CITY-HELP ()
 <COND (,MD-CLEAR <TELL "Go down from the feeder landing or east from the bridge. DISABLE CONSOLE at the relay to bring power back." CR>)
       (,MD-ROOFS
        <COND (<NOT <AND ,MD-LINK ,MD-BUFFER>>
               <TELL "Go UP at Triage Junction. Read the circuit ledger, then fit the insulated link from the clinic and buffer cell from the market." CR>)
              (<NOT ,MD-HORN> <TELL "LISTEN TO CROSSOVER HORN at the Heights lookout for both crews to answer." CR>)
              (<NOT ,MD-TRANSFER> <TELL "TURN TRANSFER DRUM in the transfer house north of the lookout." CR>)
              (<NOT ,MD-LATCH> <TELL "PULL INSPECTION LATCH on the line walk to reach the feeder landing." CR>)
              (T <TELL "USE FEEDER HANDSET at the landing to clear the relay for the final switch." CR>)>)
       (<NOT ,MD-GAUGE> <TELL "Go west from the bridge to the river stairs and READ FLOOD GAUGE." CR>)
       (<NOT ,MD-PLATFORM> <TELL "TURN YARD WHEEL in the floodgate yard, north of the river stairs." CR>)
       (<NOT ,MD-LINE>
        <COND (<IN? ,MD-FERRY-HOOK ,WINNER> <TELL "PUT FERRY HOOK IN FERRY LINE at the ferry landing north of the yard." CR>)
              (T <TELL "Find the ferry hook. Look in the pump chest west of the floodgate yard if you haven't opened it yet." CR>)>)
       (<NOT ,MD-FERRY> <TELL "The ferry is alongside. RESCUE DECKHAND at the landing." CR>)
       (<NOT ,MD-CREW> <TELL "PULL CLINIC LEVER or PULL MARKET LEVER in the signal cabin. The crew can take one call. Read the quay manifest afterward." CR>)
       (<NOT ,MD-MANIFEST-READ> <TELL "READ QUAY MANIFEST south of the signal cabin, then take the footway west." CR>)
       (<NOT ,MD-CLINIC-REPORT> <TELL "The clinic is north from Triage Junction. Use the intercom or pump at the ambulance bay. Rescue the patients and report from the clinic roof." CR>)
       (T <TELL "The market is west from Triage Junction. Read the load board, clear the cart and rescue the stallholders. Report from the market roof." CR>)>>

<ROUTINE MSG-DUTY-BOARD-TAKE ()
 <TELL "The board is screwed to the wall. The cards are what matter." CR>>

<ROUTINE MSG-DUTY-BOARD-ATTACK ()
 <TELL "Tearing up the duty board will not get anyone off the bridge." CR>>

<ROUTINE MSG-WINDOW-EXAMINE ()
 <TELL "Through the streaked glass the city is a black shape under the clouds. ">
 <COND (,RESCUED
        <TELL "The tram light still swings, but rescue lamps on the near bank pick out a row of foil blankets." CR>)
       (T <TELL "Out over the river, the red warning light of a stalled tram swings in the wind." CR>)>>

<ROUTINE MSG-WINDOW-OPEN ()
 <TELL "The window is painted shut, and the storm can stay outside." CR>>

<ROUTINE MSG-WINDOW-CLOSE ()
 <TELL "It is already shut." CR>>

<ROUTINE MSG-WINDOW-RUB ()
 <TELL "The glass is cold. The rain is on the other side of it." CR>>

<ROUTINE MSG-WINDOW-ATTACK ()
 <TELL "Dispatch has enough to repair tonight." CR>>

<ROUTINE MSG-TRAM-EXAMINE-RESCUED ()
 <TELL "The empty carriage creaks on its cable. Nobody is inside now." CR>>

<ROUTINE MSG-TRAM-EXAMINE ()
 <TELL "The front carriage has jumped the rails and hangs nose-down over the river. Only the cable holds it. People are still inside, waving at you." CR>>

<ROUTINE MSG-TRAM-LISTEN-RESCUED ()
 <TELL "Only the cable, creaking." CR>>

<ROUTINE MSG-TRAM-LISTEN ()
 <TELL "Over the rain you hear a child crying and someone counting out loud to stay calm." CR>>

<ROUTINE MSG-TRAM-PUSH ()
 <COND (,RESCUED <TELL "The carriage shifts just enough to pull the cable taut again. Leave it for the repair crew." CR>)
       (T <TELL "Push it, and it falls. The passengers need it held, not pushed." CR>)>>

<ROUTINE MSG-TRAM-ATTACK ()
 <COND (,RESCUED <TELL "No one is aboard now, but there are still people under the bridge. Leave the carriage hanging." CR>)
       (T <TELL "There are people inside it." CR>)>>

<ROUTINE MSG-TRAM-TRY-RESCUE ()
 <TELL "The whole carriage would lurch. RESCUE THE PASSENGERS and hand them down to the crew one at a time." CR>>

<ROUTINE MSG-TRAM-RESCUE-RESCUED ()
 <TELL "Everyone is already safe." CR>>

<ROUTINE MSG-TRAM-RESCUE-FAILED ()
 <TELL "The cable slips and the carriage lurches. A passenger cries out; you take a hit, but the crew braces its net below. You can try again, or steady the tram with the orange strap first.">>

<ROUTINE MSG-RAILS-EXAMINE ()
 <TELL "The steel rails are bent outward where the carriage went through. Beyond the gap there is only rain and the river." CR>>

<ROUTINE MSG-RAILS-CLIMB-ON ()
 <TELL "You lean out over the gap. It is a long way down to the river." CR>>

<ROUTINE MSG-RAILS-TAKE ()
 <TELL "The rails are bolted into the bridge and bent past repair." CR>>

<ROUTINE MSG-RAILS-RUB ()
 <TELL "Cold, wet steel, still humming with the strain of the carriage." CR>>

<ROUTINE MSG-RAILS-ATTACK ()
 <TELL "The rails have taken enough damage tonight." CR>>

<ROUTINE MSG-CABLE-EXAMINE-RESCUED ()
 <TELL "With the carriage empty, the overhead cable has stopped singing in the wind." CR>>

<ROUTINE MSG-CABLE-EXAMINE ()
 <COND (<MD-STRAP-TAUT?>
        <TELL "The overhead cable still bears the weight. The orange strap keeps the carriage from wrenching it sideways" ,PERIOD>)
       (T <TELL "The overhead cable sags under the carriage. As you watch, another strand snaps." CR>)>>

<ROUTINE MSG-CABLE-LISTEN ()
 <COND (,RESCUED <TELL "The cable has gone quiet. You hear the foil blankets rustling below." CR>)
       (<MD-STRAP-TAUT?> <TELL "The cable no longer sings. A passenger has started counting the children" ,PERIOD>)
       (T <TELL "It creaks and sings in the wind." CR>)>>

<ROUTINE MSG-CABLE-RUB ()
 <TELL "It is dead. No power runs through it tonight, which is the one piece of luck in this storm." CR>>

<ROUTINE MSG-CABLE-ATTACK ()
 <TELL "That cable is all that holds the tram up." CR>>

<ROUTINE MSG-CABLE-TRY-RESCUE ()
 <TELL "You don't take hold. The cable is keeping an entire carriage out of the river. The rescue crew can catch the passengers if you pass them down." CR>>

<ROUTINE MSG-CABLE-TAKE-RESCUED ()
 <TELL "The cable can hang there until the city has power to repair it." CR>>

<ROUTINE MSG-CONSOLE-EXAMINE ()
 <COND (,MD-CLEAR
        <TELL "The clinic and market lights are both green. The feeder has called in. Pull the manual bypass lever to restore power.">)
       (,MD-RELAY
        <TELL "The manual bypass lever is live. The clinic and market still need to clear their feeds before the lever can restore power. Take the river stairs west from the bridge.">)
       (T <TELL "The ready lamp shines above a single manual bypass lever. The district screens are dark. Pull the lever to take control of the relay.">)>>

<ROUTINE MSG-CONSOLE-EXAMINE-NOT-DISABLED ()
 <TELL " The guard drone hovers where you need to stand. Its eye swivels every time the inspection lamp moves.">>

<ROUTINE MSG-CONSOLE-RUB ()
 <TELL "It is warm and trembling under the load it should not be carrying." CR>>

<ROUTINE MSG-CONSOLE-TAKE ()
 <TELL "It is bolted into the concrete." CR>>

<ROUTINE MSG-CONSOLE-ATTACK ()
 <TELL "Smash the console and the city stays dark for weeks. The lever will do." CR>>

<ROUTINE MSG-CONSOLE-COUNTER ()
 <TELL "The drone's beam catches you before you reach the lever.">>

<ROUTINE MSG-KIT-EXAMINE-BOOSTED ()
 <TELL "The kit hangs open and empty." CR>>

<ROUTINE MSG-KIT-EXAMINE ()
 <TELL "A red emergency recovery kit, clipped to the wall. It works once, costs 10 Karma to activate, and restores up to 20 Health." CR>>

<ROUTINE MSG-KIT-OPEN ()
 <TELL "Through the clear flap you can see a single dose. You can inspect it without breaking the seal. USE KIT when you're ready to spend 10 Karma." CR>>

<ROUTINE MSG-KIT-TAKE ()
 <TELL "It is clipped to the wall. Use it where it hangs." CR>>

<ROUTINE MSG-KIT-ATTACK ()
 <TELL "You may need what is inside it." CR>>

<ROUTINE MSG-KIT-POWER-BOOSTED ()
 <TELL "The kit is empty." CR>>

<ROUTINE MSG-KIT-UNHURT ()
 <TELL "You are unhurt. Keep the kit for when you need it." CR>>

<ROUTINE MSG-KIT-USED (GAINED HEALTH MAX KARMA)
 <TELL "You crack the kit open and press the patch to your ribs. You recover " N .GAINED " Health. (Health " N .HEALTH " of " N .MAX ", Karma " N .KARMA ".)" CR>>

<ROUTINE MSG-KIT-NO-KARMA (KARMA)
 <TELL "Activating the kit takes 10 Karma, and you have " N .KARMA "." CR>>

<ROUTINE MSG-RAIN-DISPATCH ()
 <TELL "Rain runs down the window in silver lines." CR>>

<ROUTINE MSG-RAIN-BRIDGE ()
 <TELL "The rain comes sideways across the bridge, cold enough to sting." CR>>

<ROUTINE MSG-RAIN-EXAMINE ()
 <TELL "Rain drums on the concrete roof of the hall." CR>>

<ROUTINE MSG-RAIN-LISTEN ()
 <TELL "A steady roar, broken only by thunder." CR>>

<ROUTINE MSG-RAIN-SMELL ()
 <TELL "Wet stone and the sharp smell of burned wiring." CR>>

<ROUTINE MSG-RAIN-TAKE ()
 <TELL "It runs through your fingers." CR>>

<ROUTINE MSG-CITY-EXAMINE ()
 <TELL "Meridian is dark from the river to the hills: no streetlights, no lit windows, only the storm." CR>>

<ROUTINE MSG-CITY-LISTEN ()
 <TELL "Car alarms, far away, and nothing else but the rain." CR>>

<ROUTINE MSG-RIVER-EXAMINE ()
 <TELL "The river is high and fast, brown with the storm." CR>>

<ROUTINE MSG-RIVER-SWIM ()
 <TELL "The current would take you under the bridge in seconds. The city needs you dry and alive." CR>>

<ROUTINE MSG-RIVER-DRINK ()
 <TELL "Not tonight, and not ever." CR>>

<ROUTINE MSG-RIVER-LISTEN ()
 <TELL "It roars against the piers of the bridge." CR>>

<ROUTINE MSG-STATION-INSIDE ()
 <TELL "You are inside it. All of the city's power runs through this hall." CR>>

<ROUTINE MSG-STATION-EXAMINE ()
 <TELL "A squat concrete building at the east end of the bridge, humming with power it should not have. Its steel door has been forced open." CR>>

<ROUTINE MSG-STATION-ALREADY-INSIDE ()
 <TELL "You are already inside." CR>>

<ROUTINE MSG-STATION-LISTEN ()
 <TELL "A deep electric hum, louder than the rain." CR>>

<ROUTINE MSG-STATION-DOOR-EXAMINE ()
 <TELL "The steel door of the relay station has been torn off its lock from the inside." CR>>

<ROUTINE MSG-STATION-DOOR-CLOSE ()
 <TELL "It is wrecked and will not close." CR>>

<ROUTINE MSG-STATION-DOOR-OPEN ()
 <TELL "It is already open, and it will stay that way." CR>>

<ROUTINE MSG-STATION-DOOR-KNOCK ()
 <TELL "Nobody inside is going to answer." CR>>

<ROUTINE STREET-DOOR-F ()
 <COND (<OR <NOT <EQUAL? ,PRSO ,STREET-DOOR>> ,PRSI> <RFALSE>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "A steel street door, bowed inward a little by the wind. Through the narrow pane you can see Meridian Bridge. The release is on this side." CR>)
       (<VERB? THROUGH WALK-TO> <WALK-TO-BRIDGE> <RTRUE>)
       (<VERB? OPEN>
        <TELL "You test the release. The wind tries to take the door from your hand; you let it swing shut until you're ready to step outside." CR>)
       (<VERB? CLOSE LOCK> <TELL "The door leans hard against its frame. Nothing is getting through it without a hand on the release." CR>)
       (<VERB? KNOCK LISTEN> <TELL "A loose fitting rattles against the pane. On the other side, the rain doesn't stop long enough to knock back." CR>)>>

<ROUTINE MSG-DUTY-BOARD ()
 <TELL "The first red circle is around Meridian Bridge. Under it, someone has written PASSENGERS STILL ABOARD. A second line marks the relay at the east end of the bridge." CR>>

<ROUTINE MD-X-BOLLARD-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BOLLARD>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A bronze cap protects an old timber post with a hollow side." CR>)
       (<VERB? PUSH> <TELL "The cap won't budge; the ferry has been trying all night." CR>)
       (<VERB? LISTEN> <TELL "The loose chain beats in pairs. A single hard knock comes from farther north." CR>)>>

<ROUTINE MD-X-CHAIN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CHAIN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The chain runs below the paving, not into the river." CR>)
       (<VERB? MOVE PULL> <TELL "You lift a fistful of chain. The bollard's ticking stops until you set it back." CR>)
       (<VERB? RUB> <TELL "Black grease comes off on your glove. Somebody oiled this before the rain." CR>)>>

<ROUTINE MD-X-FRAME-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-FRAME>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The line on the frame is worked into one knot and left loose at the other end." CR>)
       (<VERB? SEARCH> <TELL "The only finished knot is a bowline. Someone has marked the loop to show where to pull." CR>)
       (<VERB? MOVE PULL> <TELL "The loose end slips through your hand; the loop holds fast." CR>)>>

<ROUTINE MD-X-SCOOP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SCOOP>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The scoop is pinned beneath a split bag with a brass rivet." CR>)
       (<VERB? SMELL> <TELL "It smells like a packet of chips left too long open on the pier." CR>)
       (<VERB? PUSH> <TELL "You pack spilled salt back above the wet floor. One less mess for the morning shift." CR>)>>

<ROUTINE MD-X-SLATE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SLATE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Chalk strokes end at a small drawing of the pump walk." CR>)
       (<VERB? READ> <SETG MD-X-RIVER-READY T> <TELL "The last entry is for a rising tide: lift the red footbolt only after the ferry platform is up." CR>)
       (<VERB? RUB> <TELL "The rainfall washed everything off except the lines deep in the stone." CR>)>>

<ROUTINE MD-X-POINTER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-POINTER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The pointer floats at the end of a sealed arm. Its yellow tip follows the water." CR>)
       (<VERB? PUSH> <TELL "It dips and comes straight back up. The river refuses your correction." CR>)
       (<VERB? LISTEN> <TELL "The arm knocks once at the crest and not at the bottom of each swell." CR>)>>

<ROUTINE MD-X-LADDER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-LADDER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Every third rung is worn to silver; the others were added later." CR>)
       (<VERB? MOVE PULL> <TELL "The river pulls harder in the other direction. The ladder holds." CR>)
       (<VERB? KNOCK> <TELL "Your knock sounds up the wall. Somewhere above, water answers it." CR>)>>

<ROUTINE MD-X-CRADLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CRADLE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The cradle is an old frame for winding straight lengths of rope." CR>)
       (<VERB? TURN MOVE> <TELL "The loaded spindle unwinds half a turn, then winds itself back." CR>)
       (<VERB? LISTEN> <TELL "The bobbin whirs like an impatient cat." CR>)>>

<ROUTINE MD-X-MAT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-MAT>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A spot of orange paint signals where the mat is meant to end." CR>)
       (<VERB? MOVE PULL> <TELL "You haul the damp edge back to the mark. The ropewalk's footing improves by one step." CR>)
       (<VERB? SMELL> <TELL "It smells of new boots warming up after a very long walk." CR>)>>

<ROUTINE MD-X-KETTLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-KETTLE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The kettle's bent spout points inland. A dry circle shows it was filled a while ago." CR>)
       (<VERB? LISTEN> <TELL "Water knocks once under the loose lid. There is just enough for the next shift." CR>)
       (<VERB? MOVE PULL> <TELL "The kettle slides into the middle of the trivet, safely away from the window." CR>)>>

<ROUTINE MD-X-TIN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-TIN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "This battered tin doesn't match the rest of the kitchen. The lid wears a round dent." CR>)
       (<VERB? OPEN> <COND (<FSET? ,MD-X-TIN ,OPENBIT> <TELL "It is already open." CR>)
                            (T <FSET ,MD-X-TIN ,OPENBIT> <TELL "The lid lifts on a hinge. A survivor of the last tea break lies in the corner, soggy and brave." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,MD-X-TIN ,OPENBIT>
               <FCLEAR ,MD-X-TIN ,OPENBIT> <TELL "You snap the lid over the brave soggy biscuit." CR>)
              (T <TELL "It is already closed." CR>)>)
       (<VERB? SMELL> <TELL "Butter wins a close contest with wet cardboard." CR>)>>

<ROUTINE MD-X-VANE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-VANE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The red fin was made to be seen from the pump store." CR>)
       (<VERB? TURN MOVE> <TELL "It swings in its bracket. A beam from the flood yard briefly picks out the pump walk." CR>)
       (<VERB? LISTEN> <TELL "It squeaks on every turn except the one that faces the ferry." CR>)>>

<ROUTINE MD-X-CLAPPER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CLAPPER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The clapper's handle has been shortened, the better to use with mittens." CR>)
       (<VERB? MOVE PULL> <TELL "Two quick knocks answer one from under the quay." CR>)
       (<VERB? KNOCK> <TELL "A gust steals the first knock but leaves the second for the crew." CR>)>>

<ROUTINE MD-X-FOOTBOLT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-FOOTBOLT>> <RFALSE>)
       (<VERB? EXAMINE> <COND (,MD-X-RIVER-OPEN <TELL "The crossing is open and holding." CR>) (T <TELL "The footbolt holds the pump gate closed. The tide slate in the reading room records when it is safe to lift." CR>)>)
       (<VERB? MOVE PULL USE>
        <COND (,MD-X-RIVER-OPEN <TELL "The crossing is already open." CR>)
              (<NOT ,MD-X-RIVER-READY> <TELL "Check the tide slate in the reading room first." CR>)
              (<NOT ,MD-PLATFORM> <TELL "The ferry platform is still down. If you open the pump walk now, the wash will run across it." CR>)
              (T <SETG MD-X-RIVER-OPEN T> <TELL "The red footbolt rises and stays up. The pump walk is open. Someone from the ferry crew follows your dry route carrying blankets." CR>)>)
       (<VERB? LISTEN> <TELL "Under the gate, you can hear water passing without breaking." CR>)>>

<ROUTINE MD-X-BASKET-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BASKET>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "An old length of cord holds the basket above the reach of smaller waves." CR>)
       (<VERB? SEARCH> <TELL "Inside there are loose feathers and a single wooden clothes peg. Nothing precious, unless you are a bird." CR>)
       (<VERB? MOVE PULL> <TELL "You draw it out of the spray; the cord runs back as soon as you let go." CR>)>>

<ROUTINE MD-X-BOWL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BOWL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The bowl is marked in spoonfuls. None of the marks says 'rain'." CR>)
       (<VERB? PUSH> <TELL "The overflow runs into the drain instead of over the boot marks." CR>)
       (<VERB? LISTEN> <TELL "The drops make a different note each time the wind changes." CR>)>>

<ROUTINE MD-X-SCRAPER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SCRAPER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Dry grit is lodged between two steel teeth." CR>)
       (<VERB? RUB> <TELL "You knock out most of the grit. The next pair of boots will be a little quieter." CR>)
       (<VERB? MOVE PULL> <TELL "The scraper shifts between two raised tiles, not enough to lift it out." CR>)>>

<ROUTINE MD-X-PHARMSTAMP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PHARMSTAMP>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The stamp is worn where people press on it with their thumbs." CR>)
       (<VERB? PUSH> <TELL "It prints a wobbly cross on the blotter. The ink pad is still good." CR>)
       (<VERB? SMELL> <TELL "It smells reassuringly of rubber." CR>)>>

<ROUTINE MD-X-ORDERS-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-ORDERS>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The box has a thumb notch. All of its orders are still sealed." CR>)
       (<VERB? OPEN> <COND (<FSET? ,MD-X-ORDERS ,OPENBIT> <TELL "It is already open." CR>)
                            (T <FSET ,MD-X-ORDERS ,OPENBIT> <TELL "You lift the lid. The top envelope is marked for the roof shelter, not for opening here." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,MD-X-ORDERS ,OPENBIT>
               <FCLEAR ,MD-X-ORDERS ,OPENBIT> <TELL "You close the lid over the still-sealed orders." CR>)
              (T <TELL "It is already closed." CR>)>)
       (<VERB? READ> <TELL "The big letters on the lid say KEEP DRY. The little letters supply three reasons why." CR>)>>

<ROUTINE MD-X-HEIGHTMARKS-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-HEIGHTMARKS>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Years of little pencil lines climb the inside wall." CR>)
       (<VERB? READ> <TELL "Someone has written SAME AS THE RABBIT next to the tiniest mark." CR>)
       (<VERB? RUB> <TELL "One loose pencil line fades. The one with the rabbit has been painted over to protect it." CR>)>>

<ROUTINE MD-X-NURSEBUTTON-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-NURSEBUTTON>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A bell-shaped button sits where a child can reach it." CR>)
       (<VERB? PUSH> <TELL "There is silence, then a voice calls down, 'You're allowed to be scared. Keep talking.'" CR>)
       (<VERB? LISTEN> <TELL "The little speaker keeps an open line. From upstairs comes the sound of someone counting breaths." CR>)>>

<ROUTINE MD-X-TOYTRAM-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-TOYTRAM>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The tram has crooked wheels and its driver is a painted egg." CR>)
       (<VERB? PUSH> <TELL "You send it across the bench. The driver nods at every rail joint." CR>)
       (<VERB? MOVE PULL> <TELL "It rolls home on a piece of elastic. The egg driver takes this in her stride." CR>)>>

<ROUTINE MD-X-SPRINGTIN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SPRINGTIN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A spring trapped in the lid has dented the tin into a smile." CR>)
       (<VERB? OPEN> <COND (<FSET? ,MD-X-SPRINGTIN ,OPENBIT> <TELL "It is already open." CR>)
                            (T <FSET ,MD-X-SPRINGTIN ,OPENBIT> <TELL "The lid jumps, the springs stay put, and for once the tin looks surprised." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,MD-X-SPRINGTIN ,OPENBIT>
               <FCLEAR ,MD-X-SPRINGTIN ,OPENBIT> <TELL "You press down gently until the smiling lid catches." CR>)
              (T <TELL "It is already closed." CR>)>)
       (<VERB? LISTEN> <TELL "Several small springs settle with a sound like polite applause." CR>)>>

<ROUTINE MD-X-PLAN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PLAN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The plan follows a dry landing to a second route onto the roof." CR>)
       (<VERB? READ> <SETG MD-X-CLINIC-READY T> <TELL "The roof slider should be moved only after the ward all-clear: then companions can rejoin the patients without crossing the ward." CR>)
       (<VERB? SEARCH> <TELL "Someone added a bright mark at the end of the route. That is where the rooftop blanket cots stand." CR>)>>

<ROUTINE MD-X-HOOD-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-HOOD>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Somebody has angled the shade so it doesn't shine straight into children's faces." CR>)
       (<VERB? TURN MOVE> <TELL "You direct the last of the light down the steps. The line of dry treads appears." CR>)
       (<VERB? LISTEN> <TELL "The lamp is quiet. One floor up a blanket is being shaken open." CR>)>>

<ROUTINE MD-X-BEDROLL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BEDROLL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "There are two brackets but only one tightly rolled blanket." CR>)
       (<VERB? SEARCH> <TELL "The lower bracket is warm. Someone came for a blanket very recently." CR>)
       (<VERB? MOVE PULL> <TELL "The lower bracket folds up neatly, out of the path from the stairs." CR>)>>

<ROUTINE MD-X-HUMMINGMUG-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-HUMMINGMUG>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The handle vibrates against the edge of the stand." CR>)
       (<VERB? LISTEN> <TELL "A tiny note comes from the handle whenever the mug shifts." CR>)
       (<VERB? SMELL> <TELL "It smells of mint and a great deal of honey." CR>)>>

<ROUTINE MD-X-GONG-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-GONG>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A felt pad behind the gong keeps it from ringing through the wards." CR>)
       (<VERB? KNOCK> <TELL "You get a soft note followed by a soft echo, exactly as intended." CR>)
       (<VERB? LISTEN> <TELL "The felt keeps even the storm quiet on this side of the wall." CR>)>>

<ROUTINE MD-X-RIBBON-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-RIBBON>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The strip is pinned to the dry side of a sealed gauge." CR>)
       (<VERB? MOVE PULL> <TELL "You straighten the ribbon. It tends inland in the warm draft." CR>)
       (<VERB? READ> <TELL "The outer end says HOT WALK. The other end has been scorched blank." CR>)>>

<ROUTINE MD-X-SLIDER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SLIDER>> <RFALSE>)
       (<VERB? EXAMINE> <COND (,MD-X-CLINIC-OPEN <TELL "The crossing is open and holding." CR>) (T <TELL "The slider opens a crossing to the roof. The evacuation plan explains when the ward can give it up." CR>)>)
       (<VERB? PUSH USE>
        <COND (,MD-X-CLINIC-OPEN <TELL "The crossing is already open." CR>)
              (<NOT ,MD-X-CLINIC-READY> <TELL "Read the evacuation plan on the quiet stair first." CR>)
              (<NOT ,MD-CLINIC-REPORT> <TELL "The ward has not sent its all-clear yet. Leave the roof crossing free for Mara." CR>)
              (T <SETG MD-X-CLINIC-OPEN T> <TELL "The slider seats and opens the roof crossing. A commissioner would call it a route; the families simply call to each other." CR>)>)
       (<VERB? MOVE PULL> <TELL "It stops at an end ridge. The useful direction is along the wall, not away from it." CR>)>>

<ROUTINE MD-X-FOLDED-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-FOLDED>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The stretcher is clean, dry and folded small enough for one person to carry here." CR>)
       (<VERB? OPEN> <COND (<FSET? ,MD-X-FOLDED ,OPENBIT> <TELL "It is already open." CR>)
                            (T <FSET ,MD-X-FOLDED ,OPENBIT> <TELL "It unfolds straight away. Both locks click. There is still room to pass with it open." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,MD-X-FOLDED ,OPENBIT>
               <FCLEAR ,MD-X-FOLDED ,OPENBIT> <TELL "You fold it tight and the catches click." CR>)
              (T <TELL "It is already closed." CR>)>)
       (<VERB? MOVE PULL> <TELL "It comes a finger's width forward, then seats in the safety bracket." CR>)>>

<ROUTINE MD-X-PRICEWHEEL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PRICEWHEEL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Six prices remain on the wheel. Only the one for pears is still legible." CR>)
       (<VERB? TURN MOVE> <TELL "Pears become free for a moment before the spring resets the price." CR>)
       (<VERB? READ> <TELL "The smallest tag says ASK ABOUT BRUISED PEARS. The seller had a practical mind." CR>)>>

<ROUTINE MD-X-SHOPSIGN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SHOPSIGN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Two hooks carry a sign painted on a bread board." CR>)
       (<VERB? MOVE PULL> <TELL "The sign swings far enough to cut the wind from your face." CR>)
       (<VERB? READ> <TELL "BACK IN TEN. The letters don't say ten what." CR>)>>

<ROUTINE MD-X-DYERACK-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-DYERACK>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The rack carries one stubborn red strip and one blue strip that has given up." CR>)
       (<VERB? MOVE PULL> <TELL "You move both strips out of the drip. Perhaps by morning they will agree on a color." CR>)
       (<VERB? SMELL> <TELL "The blue cloth smells faintly of blackberries." CR>)>>

<ROUTINE MD-X-CORKTRAY-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CORKTRAY>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The cork tray is cut with a deep channel." CR>)
       (<VERB? SEARCH> <TELL "You find the start of the channel under a curl of dried cloth. No one is going to lose a spool through it now." CR>)
       (<VERB? PUSH> <TELL "It slides until it catches at the safety lip." CR>)>>

<ROUTINE MD-X-CARBONBOOK-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CARBONBOOK>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The last carbon leaves the goods unsigned but the cold gallery clearly marked." CR>)
       (<VERB? READ> <SETG MD-X-MARKET-READY T> <TELL "A duplicate docket says that after the stallholders are sheltered, the cold-store catch can open the other end of this bridge." CR>)
       (<VERB? SEARCH> <TELL "Between the carbon sheets is the imprint of a child's palm in red paint." CR>)>>

<ROUTINE MD-X-BIRDBOWL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BIRDBOWL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The bowl is heavy only because the rain got there first." CR>)
       (<VERB? PUSH> <TELL "Enough of it spills to leave a shallow pool. The pigeons will approve." CR>)
       (<VERB? LISTEN> <TELL "One drop hits the rim for every two in the water." CR>)>>

<ROUTINE MD-X-FLUTE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-FLUTE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Hole after hole in the pipe is uncovered as the rain drains away." CR>)
       (<VERB? LISTEN> <TELL "The pipe plays a very slow two-note tune. It has not learned the end." CR>)
       (<VERB? MOVE PULL> <TELL "The note rises while you stretch its cloth joint, then sinks when you let go." CR>)>>

<ROUTINE MD-X-SIEVE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SIEVE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A square of mesh was pressed into an old shallow frame." CR>)
       (<VERB? SEARCH> <TELL "In the corner one dry bean survived the sorting. It is already split and on its way to becoming a plant." CR>)
       (<VERB? PUSH> <TELL "The kernels jump in a shallow wave. The light husks finish on top." CR>)>>

<ROUTINE MD-X-REEL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-REEL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The reel is fat on one side where the string was wound in a hurry." CR>)
       (<VERB? TURN MOVE> <TELL "The loose end comes through, not quite in a knot. You rewind it in an even layer." CR>)
       (<VERB? LISTEN> <TELL "The thumb brake gives one sharp click each time string slips past." CR>)>>

<ROUTINE MD-X-PEEL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PEEL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A broad wooden blade keeps the last trays away from the cooling wall." CR>)
       (<VERB? MOVE PULL> <TELL "It slides cleanly clear of the wall. Flour remains like a faint map on the wood." CR>)
       (<VERB? SMELL> <TELL "The handle still smells of orange buns." CR>)>>

<ROUTINE MD-X-TIMER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-TIMER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The timer is smaller than a fist and full of very coarse grains." CR>)
       (<VERB? TURN MOVE> <TELL "The grains fall two at a time. Nobody is going to hurry the baker." CR>)
       (<VERB? LISTEN> <TELL "Between gusts you can hear sand but not the clock downstairs." CR>)>>

<ROUTINE MD-X-WHISTLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-WHISTLE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The dark wooden whistle is marked with an old guild symbol." CR>)
       (<VERB? USE> <TELL "A sound like a scolding blackbird goes down the loft. Somebody answers with a laugh." CR>)
       (<VERB? LISTEN> <TELL "The wind catches the slit and sings too low to carry." CR>)>>

<ROUTINE MD-X-BARROW-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BARROW>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The barrow has wells for soft fruit and wheels made for stairs." CR>)
       (<VERB? PUSH> <TELL "Each wheel climbs a small lip with a bump. You leave it where it will not block the flight." CR>)
       (<VERB? SEARCH> <TELL "A tiny sun is scratched inside each well." CR>)>>

<ROUTINE MD-X-COLDCATCH-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-COLDCATCH>> <RFALSE>)
       (<VERB? EXAMINE> <COND (,MD-X-MARKET-OPEN <TELL "The crossing is open and holding." CR>) (T <TELL "The catch opens the cold store from this side. There is an instruction in the carbon book at Invoice Bridge." CR>)>)
       (<VERB? MOVE PULL USE>
        <COND (,MD-X-MARKET-OPEN <TELL "The crossing is already open." CR>)
              (<NOT ,MD-X-MARKET-READY> <TELL "Read the carbon book at Invoice Bridge first." CR>)
              (<NOT ,MD-MARKET> <TELL "The stallholders are still in the market. Leave this crossing free for their rescue." CR>)
              (T <SETG MD-X-MARKET-OPEN T> <TELL "The catch folds back. The cold-store crossing is clear. The baker rolls her dough through instead of lifting it up the hall steps." CR>)>)
       (<VERB? RUB> <TELL "The paint takes your glove print, then the cold eats the print away." CR>)>>

<ROUTINE MD-X-CLOTH-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CLOTH>> <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "The cloth keeps the peach crates apart from the cold wall.">
        <COND (<IN? ,MD-X-PAPERWEIGHT ,MD-X-CLOTH>
               <TELL " The brass pear keeps it from moving.">)>
        <CRLF> <RTRUE>)
       (<VERB? MOVE PULL>
        <COND (<IN? ,MD-X-PAPERWEIGHT ,MD-X-CLOTH>
               <TELL "The brass pear holds the cloth flat. Take the pear first if you need to move it." CR>)
              (T <TELL "You catch the corner just long enough to see how easily it could be held down." CR>)>)
       (<VERB? SMELL> <TELL "It smells of peaches, not enough to eat and too much to forget." CR>)>>

<ROUTINE MD-X-WALLCHART-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-WALLCHART>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The chart shows three shelter colors and a turn marked in chalk." CR>)
       (<VERB? READ> <SETG MD-X-CIVIC-READY T> <TELL "A yellow route runs from the underpass to the junction. At the other end, lift the shelter bar to let the volunteers point it out." CR>)
       (<VERB? RUB> <TELL "Your glove wipes the glass clean but leaves every route where it belongs." CR>)>>

<ROUTINE MD-X-DRIPCAN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-DRIPCAN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The can is round, but the top has gone oval from years of drops." CR>)
       (<VERB? LISTEN> <TELL "You count to four between drops, then a gust changes the count." CR>)
       (<VERB? PUSH> <TELL "You shift it a little to catch where the ceiling has started to drip again." CR>)>>

<ROUTINE MD-X-PLEDGE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PLEDGE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The board asks every person leaving shelter to leave one promise." CR>)
       (<VERB? READ> <TELL "PICK UP ROSA is underlined. BRING HER DOG has been drawn around with a heart." CR>)
       (<VERB? KNOCK> <TELL "The old plank gives a comforting dull thud instead of a rattle." CR>)>>

<ROUTINE MD-X-GLASS-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-GLASS>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The lens is fixed to a brass arm that can reach over all of the board." CR>)
       (<VERB? SEARCH> <TELL "A name below the others is small but legible: a resident has volunteered to sweep the crossing in daylight." CR>)
       (<VERB? MOVE PULL> <TELL "The arm follows your hand. It has generous joints and never leaves the board." CR>)>>

<ROUTINE MD-X-TRUMPET-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-TRUMPET>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The copper mouth is aimed at the lower ramp instead of upward." CR>)
       (<VERB? LISTEN> <TELL "You hear the shelter door swing on the far side and the volunteers call, 'One more, plenty of space.'" CR>)
       (<VERB? TURN MOVE> <TELL "The joint pivots just far enough to pick up the river. You set it back toward the voices." CR>)>>

<ROUTINE MD-X-GAUGEDRUM-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-GAUGEDRUM>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Marks on the drum show whether the pipe behind the wall is still draining." CR>)
       (<VERB? TURN MOVE> <TELL "It advances one mark, then returns under its own weight. The flow is steady." CR>)
       (<VERB? KNOCK> <TELL "A tap sounds low and hollow. The floodwater is nowhere near this course yet." CR>)>>

<ROUTINE MD-X-PLANTER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PLANTER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Even the lowest leaves are upright. Something is just breaking the soil by the rim." CR>)
       (<VERB? SEARCH> <TELL "A new shoot has pushed a curled red leaf into the rain. The storm may be the best part of its week." CR>)
       (<VERB? SMELL> <TELL "Wet mint grows strong enough to make you forget the river." CR>)>>

<ROUTINE MD-X-PINWHEEL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PINWHEEL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The blades are dull pottery, painted bright on the outside." CR>)
       (<VERB? TURN MOVE> <TELL "The tail gives the blades one slow turn. One face is the color of the clinic roof." CR>)
       (<VERB? PUSH> <TELL "The stem flexes, then rights itself like a very stubborn tulip." CR>)>>

<ROUTINE MD-X-THERMOS-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-THERMOS>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The thermos is upright in a cutout lest a hurried hand tip the whole thing." CR>)
       (<VERB? OPEN> <COND (<FSET? ,MD-X-THERMOS ,OPENBIT> <TELL "It is already open." CR>)
                            (T <FSET ,MD-X-THERMOS ,OPENBIT> <TELL "The stopper lifts and lets out a curl of steam. The lemon slice floats to the surface." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,MD-X-THERMOS ,OPENBIT>
               <FCLEAR ,MD-X-THERMOS ,OPENBIT> <TELL "You press the stopper in, saving the heat for the next arrival." CR>)
              (T <TELL "It is already closed." CR>)>)
       (<VERB? SMELL> <TELL "Tea first, then a peel of lemon somebody found in the market." CR>)>>

<ROUTINE MD-X-CUP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CUP>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Before the flood this was a paint pot. Its new label is in chalk." CR>)
       (<VERB? SEARCH> <TELL "The cup holds a stub of yellow chalk and two scraps of purple. This explains a great deal about the path markers." CR>)
       (<VERB? PUSH> <TELL "You set it farther in the alcove, where tomorrow's directions can stay dry." CR>)>>

<ROUTINE MD-X-TAGS-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-TAGS>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The two ends of the rail are painted to distinguish dry things from wet." CR>)
       (<VERB? READ> <TELL "One of the tags bears a drawing of a rabbit. There isn't a rule against coats having aliases." CR>)
       (<VERB? MOVE PULL> <TELL "The tags run along their rail in a long uneven line. None has fallen between the boards." CR>)>>

<ROUTINE MD-X-RUG-F ()
 <COND (<EQUAL? ,PRSI ,MD-X-RUG>
        <COND (<AND <VERB? PUT PUT-ON> ,MD-DRIP-RUG-UP>
               <TELL "The rug is folded against the rail. There is no level part to put anything on." CR>)
              (<VERB? PUT-UNDER>
               <TELL "The warm grille takes up the space under the rug. Raise the rug if you want to get at it." CR>)>)
       (<NOT <EQUAL? ,PRSO ,MD-X-RUG>> <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "The rug has been cut to fit the curve of the ramp.">
        <COND (,MD-DRIP-RUG-UP <TELL " It is clipped upright, clear of the warm grille.">)
              (T <TELL " One corner lifts against a clip each time a warm draught pushes it.">)>
        <CRLF>)
       (<VERB? SEARCH LOOK-UNDER>
        <COND (,MD-DRIP-RUG-UP
               <TELL CTHE ,MD-DRYING-GRILLE " is in full view, with warm air rising through the slots." CR>)
              (T <TELL "The edge lifts just enough to show a slotted grille. The rug drops back before you can fit a hand under it." CR>)>)
       (<VERB? RAISE UNTIE>
        <COND (,MD-DRIP-RUG-UP <TELL "The corner is already clipped upright." CR>)
              (<FIRST? ,MD-X-RUG>
               <TELL "Take " THE <FIRST? ,MD-X-RUG> " off first, or it will slide straight into the wet." CR>)
              (T
               <SETG MD-DRIP-RUG-UP T> <FCLEAR ,MD-DRYING-GRILLE ,INVISIBLE>
               <TELL "You fold the corner back against the rail. Warm air lifts the loose ends of your sleeves. Beneath is " A ,MD-DRYING-GRILLE ,PERIOD>)>)
       (<VERB? MOVE PULL>
        <COND (<AND ,MD-DRIP-RUG-UP <FIRST? ,MD-DRYING-GRILLE>>
               <TELL "The rug would cover " THE <FIRST? ,MD-DRYING-GRILLE> ". Take it off the grille first." CR>)
              (T <SETG MD-DRIP-RUG-UP <>> <FSET ,MD-DRYING-GRILLE ,INVISIBLE>
                 <TELL "You put the corner back under its clip. No one else needs to trip on the way to a warm room." CR>)>)
       (<VERB? CROSS CLIMB-ON>
        <COND (,MD-DRIP-RUG-UP <TELL "You step around the folded rug. A draught climbs through the stitches of your boots." CR>)
              (T <TELL "The rug drinks the water from your boots one foot at a time. After the last step, the wet prints start to fade." CR>)>)
       (<VERB? TOUCH RUB> <TELL "The wool is cold above and warm below. You can feel the draught in the gaps between the stitches." CR>)
       (<VERB? SMELL> <TELL "Wool, rain, and just a trace of lemon from the tea stand." CR>)>>

<ROUTINE MD-X-SHELTERBAR-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SHELTERBAR>> <RFALSE>)
       (<VERB? EXAMINE> <COND (,MD-X-CIVIC-OPEN <TELL "The crossing is open and holding." CR>) (T <TELL "The bar holds the junction shortcut shut. There is a wall chart at the Covered Cut." CR>)>)
       (<VERB? MOVE PULL USE>
        <COND (,MD-X-CIVIC-OPEN <TELL "The crossing is already open." CR>)
              (<NOT ,MD-X-CIVIC-READY> <TELL "Read the wall chart at the Covered Cut first." CR>)
              (T <SETG MD-X-CIVIC-OPEN T> <TELL "The shelter bar settles above your head. The junction shortcut is open, and the volunteers start bringing people through the dry cut." CR>)>)
       (<VERB? KNOCK> <TELL "The knock carries to the junction. Someone taps back once, then waits." CR>)>>

<ROUTINE MD-X-TALLY-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-TALLY>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The tray is shallow enough for damp slips to dry one at a time." CR>)
       (<VERB? SEARCH>
        <COND (<IN? ,MD-X-STAMP ,MD-X-TALLY>
               <TELL "Every slip now has a little rabbit beside the date." CR>)
              (T <TELL "There are fresh paper impressions but no names yet. The volunteers take the names inside, out of the rain." CR>)>)
       (<VERB? PUSH> <TELL "It fits the edge of the opening exactly. You leave room for at least one wet set of mittens." CR>)>>

<ROUTINE MD-X-PEGBELL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PEGBELL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Six iron pegs let this bell ring down the slope but not into the circuit rooms." CR>)
       (<VERB? KNOCK> <TELL "A single tidy note slides through the louvers. The storm does not bother to answer." CR>)
       (<VERB? LISTEN> <TELL "The iron gives its note back to the hill, a little late and a little flat." CR>)>>

<ROUTINE MD-X-BAFFLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BAFFLE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Thick old felt softens the sound that travels toward the Heights houses." CR>)
       (<VERB? MOVE PULL> <TELL "An extra note slips through before you set it back." CR>)
       (<VERB? RUB> <TELL "The felt feels driest at the corners, where the sound hardly reaches." CR>)>>

<ROUTINE MD-X-SURVEYTAB-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SURVEYTAB>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The tablet's last line is darker than the rest. Someone reprinted it by hand." CR>)
       (<VERB? READ> <SETG MD-X-HEIGHTS-READY T> <TELL "Open the counter gate only after the drum passes its transfer test. Then the Signal Watch can come down the loft route instead of crossing the exposed span." CR>)
       (<VERB? RUB> <TELL "Ink comes away from the engraved date, but not from the more recent correction." CR>)>>

<ROUTINE MD-X-PRISM-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PRISM>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Three sides throw back the row of lit rooms below. The fourth is blank." CR>)
       (<VERB? TURN MOVE> <TELL "For a heartbeat the fourth side finds a point of yellow on a roof below. Meridian is starting to answer itself." CR>)
       (<VERB? SEARCH> <TELL "Below the frame are tiny repairs in three different colors of glass." CR>)>>

<ROUTINE MD-X-COMB-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-COMB>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The white teeth were put here to keep signal runs apart." CR>)
       (<VERB? KNOCK> <TELL "The long tooth rings at a different pitch. It was made in another kiln." CR>)
       (<VERB? RUB> <TELL "Each tooth gives up a white streak. The new dust is only chalk." CR>)>>

<ROUTINE MD-X-SPARKJAR-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SPARKJAR>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The sealed jar picks up stray changes in the air and is quite safe to leave alone." CR>)
       (<VERB? LISTEN> <TELL "A crackle sounds exactly when the next gust hits the roof." CR>)
       (<VERB? RUB> <TELL "The glass picks up a bright thumbprint and immediately forgets it." CR>)>>

<ROUTINE MD-X-CHRONOMETER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CHRONOMETER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A chain drives both hands off a gutter. Time here has very little to do with minutes." CR>)
       (<VERB? LISTEN> <TELL "It marks a gust by hurrying its ticking, then slows right down." CR>)
       (<VERB? READ> <TELL "The largest graduation doesn't say twelve. It says ENOUGH." CR>)>>

<ROUTINE MD-X-SIGNALCUP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SIGNALCUP>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The cup works well in the hand and makes a much better bell upside down." CR>)
       (<VERB? TURN MOVE> <TELL "You turn it right side up. Whoever set it here was saving the last drops for themselves." CR>)
       (<VERB? KNOCK> <TELL "The cup answers like a doorbell in the house next door." CR>)>>

<ROUTINE MD-X-MONITOR-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-MONITOR>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "One hairline splits the paint. Three squares record when to check it again." CR>)
       (<VERB? READ> <TELL "The last inspection found the crack had stopped moving after the city built the dry service walk." CR>)
       (<VERB? LISTEN> <TELL "From here the rain sounds farther away than it really is." CR>)>>

<ROUTINE MD-X-SHIELD-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SHIELD>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The shield is shaped to carry a clap out toward the hill without troubling the loft." CR>)
       (<VERB? KNOCK> <TELL "The knock throws a modest echo as far as the opposite wall." CR>)
       (<VERB? MOVE PULL> <TELL "The lower rim moves only against old felt. It is not meant to swing." CR>)>>

<ROUTINE MD-X-SHUTTERFLAG-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SHUTTERFLAG>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The patchwork flag flashes a different color depending on which side faces the wind." CR>)
       (<VERB? MOVE PULL> <TELL "A flap of blue catches a reflected light. The clinic is below you, not behind you." CR>)
       (<VERB? READ> <TELL "The stitches read SIGHT FROM SHELF. No one likes explaining directions in a storm." CR>)>>

<ROUTINE MD-X-REED-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-REED>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "This thin strip sings best in the slot cut in its case." CR>)
       (<VERB? LISTEN> <TELL "A steady note meets one from the roof below. They never quite match." CR>)
       (<VERB? PUSH> <TELL "The pitch sharpens and the shadow of the sound falls out of step." CR>)>>

<ROUTINE MD-X-DOG-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-DOG>> <RFALSE>)
       (<VERB? EXAMINE> <COND (,MD-X-HEIGHTS-OPEN <TELL "The crossing is open and holding." CR>) (T <TELL "The dog is a little pivot that closes the link to the line walk. The survey tablet explains when to open the link." CR>)>)
       (<VERB? TURN MOVE USE>
        <COND (,MD-X-HEIGHTS-OPEN <TELL "The crossing is already open." CR>)
              (<NOT ,MD-X-HEIGHTS-READY> <TELL "Read the survey tablet in the survey loft first." CR>)
              (<NOT ,MD-TRANSFER> <TELL "The transfer has not passed its test. Wait for clearance before opening the shortcut." CR>)
              (T <SETG MD-X-HEIGHTS-OPEN T> <TELL "The gate dog swings clear. The line-walk shortcut is open. The Watch can now walk an enclosed route to the line." CR>)>)
       (<VERB? LISTEN> <TELL "The dog knocks in its socket on each gust; it is not locked by power." CR>)>>

<ROUTINE MD-X-CAPSTAN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CAPSTAN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The capstan is loose enough to turn but bolted into a rack so it cannot roll away." CR>)
       (<VERB? TURN MOVE> <TELL "It advances on its loose pin and turns backward when released." CR>)
       (<VERB? KNOCK> <TELL "The hub is hollow on one side. You can hear the joint through it." CR>)>>

<ROUTINE MD-EXTRA-ENDING ()
 <COND (,MD-X-RIVER-OPEN <TELL "Below the bridge, the ferry crew strings blankets all the way along the dry pump walk." CR>)>
 <COND (,MD-X-CLINIC-OPEN <TELL "At the roof crossing, a parent calls a child by the only name loud enough to reach over the rain." CR>)>
 <COND (,MD-X-MARKET-OPEN <TELL "On the cold-store crossing somebody carries bread high. From here it looks like a lantern." CR>)>
 <COND (,MD-X-CIVIC-OPEN <TELL "A line of little chalk suns leads the shelter volunteers up to the junction." CR>)>
 <COND (<IN? ,MD-X-STAMP ,MD-X-TALLY>
        <TELL "The first shelter slip has two blurry ears stamped next to the date." CR>)>
 <COND (<IN? ,MD-X-PAPERWEIGHT ,MD-X-CLOTH>
        <TELL "The baker leaves a paper star on the brass pear in the cold gallery." CR>)>
 <COND (,MD-X-HEIGHTS-OPEN <TELL "The Signal Watch answers from the enclosed line walk; they never had to cross the open span." CR>)>>

<OBJECT MD-DRYING-GRILLE (IN MD-X-COAT-RAMP) (DESC "warm grille")
 (SYNONYM GRILLE GRATE VENT) (ADJECTIVE DRYING WARM SLOTTED)
 (FLAGS NDESCBIT INVISIBLE SURFACEBIT CONTBIT OPENBIT)
 (CAPACITY 5) (ACTION MD-DRYING-GRILLE-F)>

<OBJECT MD-SORTING-HOOKS (IN MD-SORTING-LOFT) (DESC "coat hooks")
 (SYNONYM HOOK HOOKS PEGS) (ADJECTIVE COAT SORTING)
 (FLAGS PLURALBIT NDESCBIT) (ACTION MD-SORTING-HOOKS-F)>

<OBJECT MD-WET-CLOTHESLINE (IN MD-DRYING-BRIDGE) (DESC "clothesline")
 (SYNONYM LINE CLOTHESLINE CORD) (ADJECTIVE WET LAUNDRY)
 (FLAGS NDESCBIT) (ACTION MD-WET-CLOTHESLINE-F)>

<OBJECT MD-RETURN-CLIPS (IN MD-RETURN-NOOK) (DESC "return clips")
 (SYNONYM CLIP CLIPS) (ADJECTIVE BRASS RETURN CLAIM)
 (FLAGS PLURALBIT NDESCBIT SURFACEBIT CONTBIT OPENBIT)
 (CAPACITY 6) (ACTION MD-RETURN-CLIPS-F)>

<ROUTINE MD-DRYING-GRILLE-F ()
 <COND (<EQUAL? ,PRSI ,MD-DRYING-GRILLE>
        <COND (<VERB? PUT PUT-ON>
               <COND (<EQUAL? ,PRSO ,MD-COAT-CLAIM>
                      <COND (<NOT <HELD? ,PRSO>> <TELL "Pick up the claim first; its edge is too soft to drag." CR>)
                            (T <MOVE ,PRSO ,PRSI>
                               <TELL "The claim settles flat across the slots.">
                               <COND (<NOT ,MD-CLAIM-DRY>
                                      <TELL " A ring of damp still hides the ink. It will take a little time.">
                                      <MD-ARM-CLAIM-DRY>)>
                               <CRLF>)>)
                     (T <TELL "The slots are safe for a scrap of paper, not a place to leave your things." CR>)>)>)
       (<NOT <EQUAL? ,PRSO ,MD-DRYING-GRILLE>> <RFALSE>)
       (<VERB? EXAMINE LISTEN LOOK-ON>
        <TELL "Dry air hums through the slots.">
        <COND (<IN? ,MD-COAT-CLAIM ,MD-DRYING-GRILLE>
               <TELL " The coat claim rests on top.">
               <COND (,MD-CLAIM-DRY <TELL " Its corners have curled, and the ink is clear.">)>)>
        <CRLF>)
       (<VERB? TAKE PUSH>
        <TELL "The grille is let into the boards so a heel cannot catch it." CR>)>>

<ROUTINE MD-SORTING-HOOKS-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Each hook has two slips: a number for the coat and a name for the person. One empty hook still has a blue thread round its neck." CR>)
       (<VERB? PULL MOVE>
        <TELL "The empty hook shakes, and Jude catches it without looking. He has done that all night." CR>)>>

<ROUTINE MD-WET-CLOTHESLINE-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "The line slopes to this end so the drips all land on the same plank.">
        <COND (<IN? ,MD-COAT-CLAIM ,HERE> <TELL " Something flat and blue is stuck to the boards underneath.">)
              (T <TELL " The damp outline of a rectangular slip is still there.">)>
        <CRLF>)
       (<VERB? PULL MOVE>
        <COND (<IN? ,MD-COAT-CLAIM ,HERE>
               <TELL "The line shivers. Its shadow lifts from " THE ,MD-COAT-CLAIM " for an instant." CR>)
              (T <TELL "The line shivers and flings a single drop up your sleeve." CR>)>)>>

<ROUTINE MD-RETURN-CLIPS-F ()
 <COND (<EQUAL? ,PRSI ,MD-RETURN-CLIPS>
        <COND (<VERB? PUT PUT-ON>
               <COND (<NOT <EQUAL? ,PRSO ,MD-COAT-CLAIM>>
                      <TELL "Only paper claims are kept here; everything else would fall through." CR>)
                     (<NOT ,MD-CLAIM-DRY>
                      <TELL "The clip would tear straight through the wet paper. Dry the claim first." CR>)
                     (<NOT <HELD? ,MD-COAT-CLAIM>>
                      <TELL "Pick up the claim before putting it on the clips." CR>)
                     (T <MOVE ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
                        <TELL "You clip the old claim beside the gap in the wall, with RED BUTTON facing the queue. The next person needn't speak above the rain to be understood." CR>)>)>)
       (<NOT <EQUAL? ,PRSO ,MD-RETURN-CLIPS>> <RFALSE>)
       (<VERB? EXAMINE SEARCH LOOK-ON>
        <COND (<IN? ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
               <TELL "Only the dry blue claim is here. Its red-button mark faces the queue." CR>)
              (T <TELL "Each clip holds a dry claim where someone on either side of the hatch can read it. The last clip is empty." CR>)>)>>

<OBJECT MD-LOW-CALL (IN MD-CRADLE-FOOT) (DESC "call chain")
 (SYNONYM CHAIN CALL) (ADJECTIVE LOWER CALL)
 (FLAGS NDESCBIT) (ACTION MD-LOW-CALL-F)>

<OBJECT MD-HIGH-CALL (IN MD-CRADLE-HEAD) (DESC "return chain")
 (SYNONYM CHAIN RETURN) (ADJECTIVE UPPER RETURN)
 (FLAGS NDESCBIT) (ACTION MD-HIGH-CALL-F)>

<OBJECT MD-CAGE-CONTROL (IN MD-INSPECTION-CRADLE) (DESC "travel handle")
 (SYNONYM HANDLE LEVER) (ADJECTIVE TRAVEL HOIST)
 (FLAGS NDESCBIT) (ACTION MD-CAGE-CONTROL-F)>

<OBJECT MD-CAGE-KEEPER (IN MD-INSPECTION-CRADLE) (DESC "brass keeper")
 (SYNONYM KEEPER CATCH FASTENER) (ADJECTIVE BRASS TOOL)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 2) (ACTION MD-CAGE-KEEPER-F)>

<OBJECT MD-TOOL-CUP (IN MD-INSPECTION-CRADLE) (DESC "tool cup")
 (SYNONYM CUP HOLDER) (ADJECTIVE TOOL)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 5) (ACTION MD-TOOL-CUP-F)>

<OBJECT MD-HOIST-NET (IN MD-BEAM-WALK) (DESC "safety net")
 (SYNONYM NET MESH) (ADJECTIVE SAFETY)
 (FLAGS CONTBIT OPENBIT) (CAPACITY 8) (DESCFCN MD-HOIST-NET-F) (ACTION MD-HOIST-NET-F)>

<OBJECT MD-INSPECTION-BENCH (IN MD-SIGNAL-BALCONY) (DESC "survey bench")
 (SYNONYM BENCH TABLE) (ADJECTIVE SURVEY NARROW)
 (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT) (CAPACITY 8) (ACTION MD-INSPECTION-BENCH-F)>

<OBJECT MD-HOIST-BELL (IN MD-SIGNAL-BALCONY) (DESC "hand bell")
 (SYNONYM BELL) (ADJECTIVE HAND SIGNAL)
 (FLAGS NDESCBIT) (ACTION MD-HOIST-BELL-F)>

<OBJECT MD-HOIST-SIGHT (IN MD-SIGHT-SHELF) (DESC "sight plate")
 (SYNONYM PLATE MARK SIGHT) (ADJECTIVE SIGHT LOW)
 (FLAGS NDESCBIT READBIT) (ACTION MD-HOIST-SIGHT-F)>

<OBJECT MD-SHEAVE-MARK (IN MD-CABLE-WELL) (DESC "sheave sight mark")
 (SYNONYM SHEAVE MARK GUARD) (ADJECTIVE BRASS SIGHT)
 (FLAGS NDESCBIT) (ACTION MD-SHEAVE-MARK-F)>

<ROUTINE MD-LOW-CALL-F () <MD-HOIST-CALL <>>>
<ROUTINE MD-HIGH-CALL-F () <MD-HOIST-CALL T>>

<ROUTINE MD-HOIST-CALL (HIGH)
 <COND (<VERB? EXAMINE>
        <TELL "The chain connects to the latch, not the motor. One pull requests this landing when the cradle is stopped." CR>)
       (<VERB? PULL MOVE USE>
        <COND (<NOT <0? ,MD-CAGE-PHASE>>
               <TELL "The chain jerks back against your hand. A request is already running; wait for the cradle to stop." CR>)
              (<OR <AND .HIGH ,MD-CAGE-HIGH> <AND <NOT .HIGH> ,MD-CAGE-LOW>>
               <TELL "The cradle is already level with this sill." CR>)
              (T <MD-HOIST-START .HIGH>
                 <TELL "You pull. Far down the track a latch lifts off its hook." CR>)>)>>

<ROUTINE MD-CAGE-CONTROL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The spring behind the handle only releases it when the cage is level at one end. Pulling it sends the cradle toward the other landing." CR>)
       (<VERB? PULL MOVE USE>
        <COND (<0? ,MD-CAGE-PHASE>
               <TELL "Salma lifts her boot away from the board. “Going. Fingers inside, please.”" CR>
               <MD-HOIST-START ,MD-CAGE-LOW>)
              (T <TELL "The handle is held until the hoist docks." CR>)>)>>

<ROUTINE MD-CAGE-KEEPER-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-CAGE-KEEPER> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-CAGE-PIN>>
               <TELL "The two holes need a pin, not something balanced over them." CR>)
              (<NOT <0? ,MD-CAGE-PHASE>>
               <TELL "Brass knocks against brass. Wait until the rocker is still before fitting the pin." CR>)
              (<NOT <HELD? ,PRSO>>
               <TELL "You need to hold the pin first." CR>)
              (T <MOVE ,PRSO ,PRSI>
                 <TELL "The pin goes through both holes. The keeper closes over the end of the tool cup." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-CAGE-KEEPER> <VERB? EXAMINE SEARCH>>
        <COND (<IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>
               <TELL "You can see steel through both brass holes. The keeper will hold the contents of the tool cup." CR>)
              (T <TELL "Two empty holes line up over the cup. Without a pin, nothing stops the keeper opening on the curve." CR>)>)>>

<ROUTINE MD-TOOL-CUP-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-TOOL-CUP> <VERB? EXAMINE SEARCH>>
        <COND (<IN? ,MD-CHALK-TUBE ,MD-TOOL-CUP>
               <TELL "The chalk tube is lying in the cup with its flat side out, ready to roll unless the keeper holds it." CR>)
              (T <TELL "There is a line of chalk around the rim where the tube used to sit." CR>)>)>>

<ROUTINE MD-HOIST-NET-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,MD-CHALK-TUBE ,MD-HOIST-NET>
               <TELL CTHE ,MD-HOIST-NET " has sagged around something cylindrical. The chalk tube is caught by its cap, just below the beam." CR>
               <THIS-IS-IT ,MD-CHALK-TUBE>)
              (T <TELL CTHE ,MD-HOIST-NET " hangs loose from the beam. Wind lifts the bottom, an empty pocket in the mesh." CR>)>
        <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-HOIST-NET> <VERB? EXAMINE SEARCH LOOK-INSIDE>>
        <COND (<IN? ,MD-CHALK-TUBE ,MD-HOIST-NET>
               <TELL "In the low corner of the safety net, the chalk tube is tangled by its cap. You can reach it from the beam." CR>)
              (T <TELL "One knot makes a little cup where the lowest part of the net has sagged. Nothing is in it now." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-HOIST-NET> <VERB? TAKE MOVE>>
        <TELL "If you untie the net, the next thing it catches will go straight into the river." CR>)>>

<ROUTINE MD-INSPECTION-BENCH-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-INSPECTION-BENCH> <VERB? PUT PUT-ON>>
        <COND (<AND <EQUAL? ,PRSO ,MD-CHALK-TUBE> <HELD? ,PRSO>>
               <MOVE ,PRSO ,PRSI>
               <TELL "You rest the chalk tube with its flat side to the bench. The next inspector won't have to hang out over the beam looking for it." CR>)
              (<EQUAL? ,PRSO ,MD-CHALK-TUBE>
               <TELL "Take the tube before trying to lay it flat here." CR>)
              (T <RFALSE>)>)
       (<AND <EQUAL? ,PRSO ,MD-INSPECTION-BENCH> <VERB? EXAMINE SEARCH>>
        <TELL "The bench is level enough for an open chalk tube. An older white line starts at the end and runs along the beam." CR>)>>

<ROUTINE MD-HOIST-BELL-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <TELL "A slit in the wall points the bell's sound down the track. It is small enough for someone on the cage to hear without frightening the people on the ground." CR>)
       (<VERB? RING KNOCK>
        <COND (,MD-CAGE-HIGH <TELL "Salma raises one open hand from the docked cage. Not a signal, just an answer." CR>)
              (T <TELL "The note goes down the slit. No hand appears above the sill." CR>)>)>>

<ROUTINE MD-HOIST-SIGHT-F ()
 <COND (<VERB? EXAMINE READ LOOK-INSIDE>
        <COND (,MD-CAGE-HIGH <TELL "The two painted lines meet: the sill and cage are level." CR>)
              (,MD-CAGE-LOW <TELL "The upper line is empty. Looking down past it, you can see the cage at the lower sill." CR>)
              (T <TELL "The line on the cage moves past the fixed one. They have not met." CR>)>)>>

<ROUTINE MD-SHEAVE-MARK-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,MD-CAGE-LOW <TELL "The rotating seam meets the brass mark. The hoist is resting level with the lower landing." CR>)
              (,MD-CAGE-HIGH <TELL "The seam is in the other half of the guard. From here you can tell the cradle has stopped high." CR>)
              (T <TELL "A thread of grease crawls toward the brass mark as the cradle moves." CR>)>)>>

<OBJECT MD-STAIR-RAIL (IN MD-HOIST-STAIR) (DESC "stair handrail")
 (SYNONYM HANDRAIL RAIL) (ADJECTIVE STAIR IRON)
 (FLAGS NDESCBIT) (ACTION MD-STAIR-RAIL-F)>

<ROUTINE MD-STAIR-RAIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The rail has bright scallops on the inner face, one for each place a painter could stop without looking down." CR>)
       (<VERB? TOUCH RUB>
        <TELL "The outside is cold. The inside holds just enough warmth from the pipe below to make you keep your hand on it." CR>)
       (<VERB? LISTEN>
        <COND (<0? ,MD-CAGE-PHASE>
               <TELL "Even the rail has stopped humming; the cradle is docked." CR>)
              (T <TELL "The rail hums back as the counterweight crosses the level of your feet." CR>)>)>>

<OBJECT MD-PEG-HOOKS (IN MD-PEG-LANDING) (DESC "peg hooks")
 (SYNONYM PEG PEGS HOOK HOOKS) (ADJECTIVE PEG LOWEST)
 (FLAGS NDESCBIT) (ACTION MD-PEG-HOOKS-F)>

<ROUTINE MD-PEG-HOOKS-F ()
 <COND (<VERB? EXAMINE TOUCH RUB>
        <TELL "The lowest hook is rounded on the underside. People have kept catching it with their hand until they were tall enough for the next one." CR>)
       (<VERB? PUT PUT-ON>
        <COND (<EQUAL? ,PRSI ,MD-PEG-HOOKS>
               <TELL "Anything left here would stick out over the ramp. The low bell hook at the rehearsal landing is set back for a reason." CR>)>)>>

<OBJECT MD-BELL-MOULD (IN MD-BELL-BENCH) (DESC "bell mould")
 (SYNONYM MOULD MOLD VISE JAWS) (ADJECTIVE BELL EMPTY)
 (FLAGS NDESCBIT) (ACTION MD-BELL-MOULD-F)>

<ROUTINE MD-BELL-MOULD-F ()
 <COND (<VERB? EXAMINE TOUCH>
        <TELL "Edda has lined both vise jaws with pale felt. The little bell could be lined the same way. Only one crescent would fit under its rim." CR>)
       (<VERB? OPEN PULL>
        <TELL "The screw comes a quarter turn and stops against its pin. It closes as quietly as before." CR>)>>

<OBJECT MD-FELT-CUTTER (IN MD-FELT-CUPBOARD) (DESC "cutting board")
 (SYNONYM CUTTER BOARD NOTCH) (ADJECTIVE CUTTING CRESCENT)
 (FLAGS NDESCBIT) (ACTION MD-FELT-CUTTER-F)>

<ROUTINE MD-FELT-CUTTER-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "Someone has cut one crescent against the grain. It fits below a rounded edge, leaving the middle free to move." CR>)
       (<VERB? TOUCH RUB>
        <TELL "The cut is as thin as an eyelid. Pieces this small are easier to lift than to sweep." CR>)>>

<OBJECT MD-ENAMEL-SINK (IN MD-ECHO-WASH) (DESC "enamel sink")
 (SYNONYM SINK ENAMEL FISH BASIN) (ADJECTIVE ENAMEL CRACKED PAINTED)
 (FLAGS NDESCBIT) (ACTION MD-ENAMEL-SINK-F)>

<ROUTINE MD-ENAMEL-SINK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The crack runs across the fish's mouth. All the other enamel is smooth; someone has borrowed it to test how sounds travel toward the curtain." CR>)
       (<VERB? LISTEN KNOCK TOUCH>
        <TELL "You hear one hollow tick, and then the old drain repeats it at a distance, so neatly you turn to see who answered." CR>)>>

<OBJECT MD-GREEN-STRIPE (IN MD-RAMP-GALLERY) (DESC "green stripe")
 (SYNONYM STRIPE LINE MARK) (ADJECTIVE GREEN PAINTED)
 (FLAGS NDESCBIT) (ACTION MD-GREEN-STRIPE-F)>

<ROUTINE MD-GREEN-STRIPE-F ()
 <COND (<VERB? EXAMINE FOLLOW>
        <TELL "The paint takes the wide path to the rehearsal turn, not the short one. Two people holding hands could follow it without letting go." CR>)
       (<VERB? CROSS>
        <TELL "You step over " THE ,MD-GREEN-STRIPE ". From the other side it points exactly where it did before." CR>)>>

<OBJECT MD-REHEARSAL-CURTAIN (IN MD-REHEARSAL-TURN) (DESC "rehearsal curtain")
 (SYNONYM CURTAIN CLOTH DRAPE) (ADJECTIVE HEAVY REHEARSAL)
 (FLAGS NDESCBIT) (ACTION MD-REHEARSAL-CURTAIN-F)>

<ROUTINE MD-REHEARSAL-CURTAIN-F ()
 <COND (<VERB? EXAMINE LOOK-BEHIND>
        <TELL "There is nothing hidden behind the curtain except a stretch where your steps don't echo. It brushes against one shoulder; the other half of the way is wide open." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Under the top layer you feel the seams of old sleeves, thick enough to keep two notes from turning into four." CR>)
       (<VERB? LISTEN>
        <COND (,MD-PRACTICE-HEARD
               <TELL "You hear the scrape of Mina repositioning her feet on the landing. The bell has stopped and nobody needs to raise their voice." CR>)
              (T <TELL "On this side of the curtain you can just make out the creak from the drain. The sound doesn't follow you." CR>)>)>>

<OBJECT MD-REHEARSAL-HOOK (IN MD-COMMON-LANDING) (DESC "bell hook")
 (SYNONYM HOOK HANGER) (ADJECTIVE LOW BELL)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 10)
 (ACTION MD-REHEARSAL-HOOK-F)>

<ROUTINE MD-REHEARSAL-HOOK-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-REHEARSAL-HOOK> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,MD-PRACTICE-BELL> <MD-HANG-PRACTICE-BELL>)
              (T <TELL "This hook takes a bell by its handle. Anything else would end up where feet are supposed to go." CR>)>)
       (<VERB? EXAMINE SEARCH>
        <COND (<IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
               <TELL "The practice bell hangs just within Mina's reach. The hook leaves room for her knuckles." CR>)
              (T <TELL "The empty hook is low enough for Mina's hand without a stretch. There is room to get a bell on and off by its handle." CR>)>)>>

<ROUTINE MD-HANG-PRACTICE-BELL ()
 <COND (<NOT <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
        <TELL "Mina listens to the bare lip click against the hook. “Not this way. Can you make it quiet at the edge?” You keep the bell." CR>)
       (<NOT ,MD-PRACTICE-HEARD>
        <TELL "Mina cups one hand under the bell but doesn't take it. “Ring it by the curtain first. I want to know if I can still hear my feet.”" CR>)
       (T <MOVE ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
          <TELL "Mina takes it with both hands and hangs it where she can reach. She taps the hook, just to check she'll find it without the lights." CR>)>
 <RTRUE>>

<OBJECT MD-RAIL-CORD (IN MD-FLOOD-RAIL) (DESC "red rail cord")
 (SYNONYM CORD RAIL) (ADJECTIVE RED RAIL)
 (FLAGS NDESCBIT) (ACTION MD-RAIL-CORD-F)>
<ROUTINE MD-RAIL-CORD-F ()
 <COND (<VERB? EXAMINE TOUCH RUB>
        <TELL "The knot keeps one loop clear, just big enough for two wet fingers. It marks the side of the rail where there are still stones underfoot." CR>)
       (<VERB? PULL MOVE>
        <TELL "The loop tightens against the rail. Whoever tied it meant somebody heavier than you to trust it." CR>)>>

<OBJECT MD-POLE-RACK (IN MD-STICK-RACK) (DESC "slanting rack")
 (SYNONYM RACK SLOT HOLES) (ADJECTIVE SLANTING POLE)
 (FLAGS NDESCBIT) (ACTION MD-POLE-RACK-F)>
<ROUTINE MD-POLE-RACK-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Long poles would hit the ceiling. A shorter crook can slide out along the slant. Someone has chalked the word CLOTH near its slot." CR>)
       (<VERB? TOUCH RUB>
        <TELL "The inside of the slot has been worn slick by people in a hurry." CR>)>>

<OBJECT MD-RIVER-CHANNEL (IN MD-REACH-GALLERY) (DESC "main current")
 (SYNONYM RIVER CHANNEL CURRENT WATER) (ADJECTIVE MAIN RIVER)
 (FLAGS NDESCBIT CONTBIT OPENBIT TRANSBIT) (ACTION MD-RIVER-CHANNEL-F)>
<ROUTINE MD-RIVER-CHANNEL-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-RIVER-CHANNEL> <VERB? PUT PUT-ON>>
        <TELL "The current will not keep what you give it. There is a wire basket farther down on the dry side, if you meant to put something somewhere." CR>)
       (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<IN? ,MD-RIVER-PENNANT ,MD-RIVER-CHANNEL>
               <TELL "A white pennant is visible below the rail. Its loose corner keeps lifting; the cloth is below the last place you could put a foot or reach a hand." CR>)
              (T <TELL "The water is empty here now. It runs through a gap in the wall into the counterpool." CR>)>)
       (<VERB? TOUCH RUB>
        <TELL "Spray touches your knuckles before you can put a finger anywhere near the surface." CR>)>>

<OBJECT MD-EDDY-VIEW (IN MD-COUNTERPOOL) (DESC "backflow pool")
 (SYNONYM POOL EDDY BACKFLOW WATER) (ADJECTIVE BACKFLOW COUNTER)
 (FLAGS NDESCBIT CONTBIT OPENBIT TRANSBIT) (ACTION MD-EDDY-VIEW-F)>
<ROUTINE MD-EDDY-VIEW-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-EDDY-VIEW> <VERB? PUT PUT-ON>>
        <TELL "The eddy is deep and quick. The basket to the south is on dry boards." CR>)
       (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<IN? ,MD-RIVER-PENNANT ,MD-EDDY-VIEW>
               <TELL "The white pennant is going round in the far half of the pool. The outlet gets a little of the cloth with every turn." CR>)
              (T <TELL "A leaf circles once and sinks into the outlet. Anything wide enough will come to rest in the pier basket to the south." CR>)>)
       (<VERB? TOUCH RUB>
        <TELL "The wet mark on the nearest step has not moved. Everything that reaches it is travelling the other way." CR>)>>

<OBJECT MD-SILT-BASKET (IN MD-BASKET-PIER) (DESC "wire basket")
 (SYNONYM BASKET CATCHER WIRE) (ADJECTIVE WIRE OUTLET)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 9) (ACTION MD-SILT-BASKET-F)>
<ROUTINE MD-SILT-BASKET-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-SILT-BASKET> <VERB? EXAMINE SEARCH LOOK-INSIDE>>
        <COND (<IN? ,MD-RIVER-PENNANT ,MD-SILT-BASKET>
               <TELL "The bottom has stopped dripping. The pennant has folded itself between two loops but is easy to lift out by hand." CR>)
              (T <TELL "The wire basket rests against the dry side of the wall. Long things settle across it; the narrow ones pass through." CR>)>)
       (<VERB? PULL MOVE>
        <TELL "The two knots keep the basket upright. You can reach its contents without untying it." CR>)>>

<OBJECT MD-BOOT-PLANTER (IN MD-SILT-GARDEN) (DESC "boot planter")
 (SYNONYM PLANTER BOOT BOOTS SHOOT ONION) (ADJECTIVE OLD GREEN BOOT)
 (FLAGS NDESCBIT) (ACTION MD-BOOT-PLANTER-F)>
<ROUTINE MD-BOOT-PLANTER-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "The shoot has come up through an eyelet, not through the top, where the silt is thickest. It is the only green thing level with your boots." CR>)
       (<VERB? TOUCH RUB TAKE>
        <TELL "It bends away without breaking. You leave it its one way out." CR>)>>

<OBJECT MD-SIGNAL-ARM (IN MD-SIGNAL-APRON) (DESC "signal arm")
 (SYNONYM ARM SIGNAL POST BRACKET) (ADJECTIVE SIGNAL IRON)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 8) (ACTION MD-SIGNAL-ARM-F)>
<ROUTINE MD-SIGNAL-ARM-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-SIGNAL-ARM> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-RIVER-PENNANT>>
               <TELL "Only a pennant will catch the wind on the far side of the pier stone." CR>)
              (T <MOVE ,PRSO ,PRSI>
                 <TELL "The wet loop lies snug against the arm. Wind draws the white cloth out across the pier stone, so someone across the gate can see it." CR>
                 <MD-ARM-LOW-WALK> <RTRUE>)>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>
               <TELL "The white cloth is the only bright thing beyond the pier stone. Its blue repair is too small for anyone across the arch to see." CR>)
              (T <TELL "There is no cloth on the old signal arm. A slot at the tip would hold a loop at the right height to be seen from the turn arch." CR>)>)>>

<OBJECT MD-TURN-GATE (IN MD-TURN-ARCH) (DESC "turn gate")
 (SYNONYM GATE LATCH) (ADJECTIVE TURN LOW)
 (FLAGS NDESCBIT) (ACTION MD-TURN-GATE-F)>
<ROUTINE MD-TURN-GATE-F ()
 <COND (<VERB? EXAMINE OPEN PULL PUSH>
        <COND (,MD-LOW-WALK-OPEN
               <TELL "Nabil has tied the open gate against the wall. It leaves enough room to turn a person who wants to come through sideways." CR>)
              (T <TELL "The gate stays latched until the warden can confirm the low step is clear. The signal arm is where he can see it from this side." CR>)>)>>

<OBJECT MD-MASONS-STONE (IN MD-MASONS-STOOP) (DESC "last stone")
 (SYNONYM STONE BRICK THUMBPRINT) (ADJECTIVE LAST MASON WHITE)
 (FLAGS NDESCBIT) (ACTION MD-MASONS-STONE-F)>
<ROUTINE MD-MASONS-STONE-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "The mark is a thumbprint all the way down to its ridges. Below it, a second set of worn places belongs to people who are shorter than the mason." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Your thumb finds the bottom of the print, but the stone always stays a little colder than a hand." CR>)>>

<OBJECT MD-WARM-FOIL (IN MD-FOIL-LANDING) (DESC "foil square")
 (SYNONYM FOIL SQUARE BLANKET) (ADJECTIVE USED SILVER)
 (FLAGS NDESCBIT) (ACTION MD-WARM-FOIL-F)>
<ROUTINE MD-WARM-FOIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The foil has held the shape of one little shoulder. The lowest rung has just enough weight on it to keep the square in place." CR>)
       (<VERB? RUB TOUCH>
        <TELL "It crackles once, then lies still. On this side you don't need it to keep the rain out." CR>)
       (<VERB? TAKE PULL MOVE>
        <TELL "The rung pins one corner. Someone coming down will see the light catch it before they see where to put a foot." CR>)>>

<OBJECT MD-HANDOVER-SLATE (IN MD-HANDOVER-PORCH) (DESC "handover slate")
 (SYNONYM SLATE BOARD) (ADJECTIVE HANDOVER CHALK)
 (FLAGS NDESCBIT READBIT) (ACTION MD-HANDOVER-SLATE-F)>
<ROUTINE MD-HANDOVER-SLATE-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Under the erased names someone wrote: COT STOPS ON THE HATCH TO KEEP IT DRY. RELEASE FOOT BRAKE TO MOVE IT. PUT HANDWHEEL BACK AFTER USE." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Chalk dust sticks more thickly where someone wrote a name in big letters." CR>)>>

<OBJECT MD-SUPPLY-WELL (IN MD-COT-ROOM) (DESC "recessed hatch")
 (SYNONYM HATCH RECESS WELL) (ADJECTIVE RECESSED SUPPLY)
 (FLAGS NDESCBIT CONTBIT OPENBIT TRANSBIT)
 (ACTION MD-SUPPLY-WELL-F) (CONTFCN MD-SUPPLY-WELL-CONT)>
<ROUTINE MD-SUPPLY-WELL-CONT ()
 ;"Zork invokes this on a direct object inside the hatch."
 <COND (<AND <IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
             <NOT <EQUAL? ,PRSO ,MD-RESCUE-COT>>>
        <COND (<VERB? EXAMINE>
               <TELL "Between the rails of the cot, you can make out three spokes. There isn't room for a hand." CR>)
              (T <TELL "The occupied mouth of the hatch is too narrow. Release the foot brake and roll the cot clear, then you can reach " THE ,PRSO ,PERIOD>)>
        <RTRUE>)>>
<ROUTINE MD-SUPPLY-WELL-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-SUPPLY-WELL> <VERB? PUT PUT-ON>>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <TELL "The cot covers the mouth of the hatch. Move it before putting anything in." CR>)
              (<EQUAL? ,PRSO ,MD-ESCAPE-WHEEL>
               <MOVE ,PRSO ,PRSI>
               <TELL "The handwheel settles into its three old marks. It will be here when someone else needs it." CR>)
              (T <TELL "That's a narrow tool recess, not a place to leave loose gear." CR>)>)
       (<VERB? OPEN CLOSE>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <TELL "There is no lid to lift or lower. The cot is the only thing covering the recess." CR>)
              (T <TELL "There's no lid on the recess. Park the cot over it if you want it covered." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                      <TELL "The cot lies across the hatch. The far edge shows a red iron spoke, but you can't reach it from above." CR>)
                     (T <TELL "The cot covers the hatch. At the far edge you can see the empty shelf where the handwheel had been." CR>)>)
              (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
               <TELL "The open hatch is shallower than it looks. A red handwheel lies inside." CR>)
              (T <TELL "The recess is empty. Its three dents mark the places where the wheel used to rest." CR>)>)>>

<OBJECT MD-RESCUE-COT (IN MD-SUPPLY-WELL) (DESC "rescue cot")
 (SYNONYM COT STRETCHER BED) (ADJECTIVE RESCUE CANVAS)
 (FLAGS NDESCBIT VEHBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 16)
 (ACTION MD-RESCUE-COT-F)>
<ROUTINE MD-RESCUE-COT-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-BEG>
        <COND (<VERB? WALK>
               <TELL "Step off the cot before walking into the next room." CR> <RTRUE>)>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSI ,MD-RESCUE-COT> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,ADVENTURER>
               <TELL "You can stand on the cot directly." CR>)
              (T <RFALSE>)>)
       (<VERB? OPEN CLOSE>
        <TELL "This cot rolls as it is. Try the foot brake rather than folding it." CR>)
       (<VERB? EXAMINE>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <TELL "The folded edge of the canvas reaches over the sharp lip of the hatch. A foot brake holds the nearest wheel." CR>)
              (T <TELL "The cot is clear of the hatch. The wheels line up with the dry track that goes back to it." CR>)>)
       (<VERB? LOOK-UNDER LOOK-BEHIND>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                      <TELL "From this side, you can see one red spoke through the frame. The cot is flush with the hatch and your hand won't fit." CR>)
                     (T <TELL "Through the frame you see an empty corner of the hatch. The cot covers the rest of it." CR>)>)
              (T <TELL "The space below the canvas is quite empty, and unexpectedly warm." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RESCUE-COT> <VERB? MD-MOUNT BOARD CLIMB-ON>>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <TELL "You are already on the cot." CR>)
              (T <MOVE ,WINNER ,MD-RESCUE-COT>
                 <TELL "You put one foot on the rail and step on. The canvas slowly stops shaking." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RESCUE-COT> <VERB? EXIT DISEMBARK>>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <MOVE ,WINNER ,HERE> <TELL "You step down onto the dry boards." CR>)
              (T <TELL "Both feet are already on the boards." CR>)>)
       (<VERB? CROSS>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <TELL "You take two careful steps and the canvas barely gives. You're still on the cot." CR>)
              (T <TELL "You step over the low side of the cot and back onto the boards without disturbing it." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RESCUE-COT> <VERB? PUSH MOVE>>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <TELL "You can't move the cot while standing on it. Step off first." CR>)
              (<NOT <FSET? ,MD-COT-BRAKE ,OPENBIT>>
               <TELL "The nearest wheel tries to turn and the foot brake checks it." CR>)
              (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <MOVE ,MD-RESCUE-COT ,HERE>
               <FSET ,MD-ESCAPE-WHEEL ,TAKEBIT>
               <FCLEAR ,MD-ESCAPE-WHEEL ,NDESCBIT>
               <TELL "The casters follow their grooves and the old hatch is clear." CR>)
              (T <MOVE ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
                 <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                        <FCLEAR ,MD-ESCAPE-WHEEL ,TAKEBIT>
                        <FSET ,MD-ESCAPE-WHEEL ,NDESCBIT>)>
                 <TELL "The cot noses into its old place over the hatch, where the canvas keeps the water out." CR>)>)
       (<VERB? TAKE>
        <TELL "It's a wheeled cot, not something to put under your arm. Release the brake if you want to move it." CR>)>>

<OBJECT MD-COT-BRAKE (IN MD-COT-ROOM) (DESC "foot brake")
 (SYNONYM BRAKE PEDAL) (ADJECTIVE FOOT)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-COT-BRAKE-F)>
<ROUTINE MD-COT-BRAKE-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT> <TELL "The pedal is up. The wheel is free." CR>)
              (T <TELL "The pedal is down. When you pull it up, the cot can roll." CR>)>)
       (<VERB? PUSH>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT>
               <FCLEAR ,MD-COT-BRAKE ,OPENBIT>
               <TELL "The pedal clicks down onto the wheel." CR>)
              (T <TELL "The pedal is already down; the wheel cannot turn." CR>)>)
       (<VERB? PULL MOVE RAISE USE>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT>
               <TELL "The pedal is already up. The cot is free to roll." CR>)
              (T <FSET ,MD-COT-BRAKE ,OPENBIT>
                 <TELL "The pedal comes up with a hard click. The cot is ready to roll." CR>)>)>>

<OBJECT MD-FOLDED-BLANKETS (IN MD-WOOL-STORE) (DESC "folded blankets")
 (SYNONYM BLANKETS WOOL PILE) (ADJECTIVE FOLDED WOOLLEN)
 (FLAGS NDESCBIT) (ACTION MD-FOLDED-BLANKETS-F)>
<ROUTINE MD-FOLDED-BLANKETS-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Some blankets have been folded into small squares, others long enough to share. The pile is waiting for the people coming down the stair." CR>)
       (<VERB? RUB TOUCH>
        <TELL "The wool is rough if you rub against it and soft if you stay still." CR>)>>

<OBJECT MD-WHITE-FOOTPRINTS (IN MD-NARROW-STEPS) (DESC "white shoeprints")
 (SYNONYM PRINTS SHOEPRINTS FOOTPRINTS) (ADJECTIVE WHITE)
 (FLAGS NDESCBIT) (ACTION MD-WHITE-FOOTPRINTS-F)>
<ROUTINE MD-WHITE-FOOTPRINTS-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "The white soles begin where the steps turn blind, leaving the nearest wall free for a hand." CR>)
       (<VERB? CROSS>
        <TELL "You walk across the painted prints. Your feet are larger, but the place to turn still works." CR>)>>

<OBJECT MD-GREASE-CARD (IN MD-PUMP-SHELF) (DESC "grease card")
 (SYNONYM CARD PENCIL) (ADJECTIVE GREASE TIED)
 (FLAGS NDESCBIT READBIT) (ACTION MD-GREASE-CARD-F)>
<ROUTINE MD-GREASE-CARD-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Someone has written in thick pencil: IF THE TOP RELAY IS STILL RED, KEEP THE UNDERBRIDGE DOOR SHUT. THEY'LL BE WORKING IN THE DARK AT THE QUAY." CR>)
       (<VERB? PULL TAKE>
        <TELL "It has to be readable here in the storm. Whoever tied the pencil wants it to stay with the card." CR>)>>

<OBJECT MD-BALCONY-TILE (IN MD-SILL-BALCONY) (DESC "bright square tile")
 (SYNONYM TILE SQUARE MARKER) (ADJECTIVE BRIGHT SQUARE)
 (FLAGS NDESCBIT) (ACTION MD-BALCONY-TILE-F)>
<ROUTINE MD-BALCONY-TILE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The tile is rough on one edge. You can find that edge along the parapet without needing to see the river." CR>)
       (<VERB? RUB TOUCH>
        <TELL "You find the rough edge exactly where your fingers expect the corner to be. Then the boards under your feet stop feeling quite so narrow." CR>)>>

<OBJECT MD-RUN-SLATE (IN MD-REFLECTION-RUN) (DESC "flat slate")
 (SYNONYM SLATE MIRROR) (ADJECTIVE FLAT)
 (FLAGS NDESCBIT) (ACTION MD-RUN-SLATE-F)>
<ROUTINE MD-RUN-SLATE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "It's the one place where the moving stripes don't meet. You can keep your eyes on the slate until the feeling that the bridge is moving passes." CR>)
       (<VERB? RUB TOUCH>
        <TELL "It feels just as solid when the reflected river vanishes altogether." CR>)>>

<OBJECT MD-LOW-CANVAS (IN MD-CANVAS-WALL) (DESC "low canvas handhold")
 (SYNONYM HANDHOLD CANVAS LOOP) (ADJECTIVE LOW CANVAS)
 (FLAGS NDESCBIT) (ACTION MD-LOW-CANVAS-F)>
<ROUTINE MD-LOW-CANVAS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The low loop is not a cut-back copy of the high loop. Someone moved it sideways so a small person can go around the canvas instead of under it." CR>)
       (<VERB? PULL MOVE RUB TOUCH>
        <TELL "The seam holds. You could find it again even if you let it fall." CR>)>>

<OBJECT MD-WHITE-VALVE (IN MD-VALVE-PORCH) (DESC "white valve")
 (SYNONYM VALVE STEM) (ADJECTIVE WHITE LOWER)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-WHITE-VALVE-F)>
<ROUTINE MD-WHITE-VALVE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The paint bridges the gap under the spindle. If the valve had turned, the mark would be broken." CR>)
       (<VERB? TURN MOVE PUSH PULL>
        <TELL "That shut valve protects this dry walk from the main river. It's the bare square stem at the barred door that needs a separate handwheel." CR>)>>

<OBJECT MD-DRY-PRINT (IN MD-BOOT-END) (DESC "dry boot print")
 (SYNONYM PRINT BOOTPRINT BOOT) (ADJECTIVE DRY)
 (FLAGS NDESCBIT) (ACTION MD-DRY-PRINT-F)>
<ROUTINE MD-DRY-PRINT-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "The next print should have been on the other side of the low door. Whoever wore these boots turned back as soon as they saw the bar." CR>)
       (<VERB? CROSS RUB TOUCH>
        <TELL "The dry part is only a thin shape. You can cover it with a wet footprint without getting any closer to the quay." CR>)>>

<OBJECT MD-ROUND-BENCH (IN MD-TRESTLE-NOOK) (DESC "round bench")
 (SYNONYM BENCH SEAT) (ADJECTIVE ROUND TRESTLE)
 (FLAGS NDESCBIT) (ACTION MD-ROUND-BENCH-F)>
<ROUTINE MD-ROUND-BENCH-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "All of the space below the bench is open. It is the first place under the bridge where you could sit and see both ends of the room." CR>)
       (<VERB? RUB TOUCH>
        <TELL "The dry side of the bench is just warm enough to make you want to stay." CR>)>>

<OBJECT MD-DOOR-STEM (IN MD-HANDWHEEL-ARCH) (DESC "square stem")
 (SYNONYM STEM SPINDLE SOCKET SHAFT) (ADJECTIVE SQUARE DOOR)
 (FLAGS NDESCBIT CONTBIT OPENBIT TURNBIT) (CAPACITY 6)
 (ACTION MD-DOOR-STEM-F)>
<ROUTINE MD-DOOR-STEM-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-DOOR-STEM> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,MD-ESCAPE-WHEEL>
               <MOVE ,PRSO ,PRSI>
               <TELL "The red handwheel fits all four faces of the square stem." CR>)
              (T <TELL "The square stem needs the separate handwheel, not " THE ,PRSO ,PERIOD>)>)
       (<VERB? EXAMINE READ>
        <TELL "Four flat faces, no usable grip. Fit the red handwheel on the stem and turn it to release the escape bar." CR>)
       (<VERB? TURN MOVE USE>
        <MD-TURN-ESCAPE-STEM>)>>

<ROUTINE MD-TURN-ESCAPE-STEM ()
 <COND (,MD-UNDERBRIDGE-OPEN
        <TELL "The bar is already clipped open; it can't fall back across the doorway." CR>)
       (<NOT <IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM>>
        <TELL "The bare shaft won't turn by hand. Fit the red handwheel onto it first." CR>)
       (<NOT ,MD-RELAY>
        <TELL "You feel the bar move. The grease card warned the emergency stairs must be clear first; let the relay crew give the all-clear." CR>)
       (T
        <SETG MD-UNDERBRIDGE-OPEN T>
        <FSET ,MD-UNDERBRIDGE-DOOR ,OPENBIT>
        <MOVE ,MD-YELLOW-BOY ,MD-HANDWHEEL-ARCH>
        <TELL "The bar comes up heavy and then takes its own weight. A catch clips it against the wall. The dry way to River Stairs is open." CR>)>
 <RTRUE>>

<OBJECT MD-UNDERBRIDGE-DOOR (IN MD-HANDWHEEL-ARCH) (DESC "underbridge door")
 (SYNONYM DOOR BAR ESCAPE) (ADJECTIVE UNDERBRIDGE BARRED HEAVY LOW)
 (FLAGS NDESCBIT DOORBIT) (ACTION MD-UNDERBRIDGE-DOOR-F)>
<ROUTINE MD-UNDERBRIDGE-DOOR-F ()
 <COND (<VERB? EXAMINE LOOK-AT>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "The bar is clipped upright so it can't fall while someone has a hand on the door." CR>)
              (<EQUAL? ,HERE ,MD-HANDWHEEL-ARCH>
               <TELL "The horizontal bar acts like a bolt. It will lift if you turn the square stem without losing your grip." CR>)
              (T <TELL "The bar is on the far side. From here, all you can reach is the smooth board." CR>)>)
       (<VERB? OPEN PULL MOVE>
        <COND (,MD-UNDERBRIDGE-OPEN <TELL "It is open and safely caught against the wall." CR>)
              (<EQUAL? ,HERE ,MD-HANDWHEEL-ARCH> <MD-TURN-ESCAPE-STEM>)
              (T <TELL "The gear is under the bridge. From the river stairs you can't reach it." CR>)>)
       (<VERB? CLOSE>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "Leave the dry route open; the catch is set back where it can't be bumped." CR>)
              (T <TELL "The door is already held shut by the bar." CR>)>)
       (<VERB? KNOCK>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "It only sounds from the side your hand is on. With the way open you could just call through." CR>)
              (T <TELL "The thick latch sends back a lower knock of its own." CR>)>)>>
