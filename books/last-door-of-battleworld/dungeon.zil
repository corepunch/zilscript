;"Rooms and objects for The Last Door of Battleworld."

;"Setup desk, camp, span, market, workshop and tower."

<ROOM SETUP-DESK (IN ROOMS) (FLAGS RLANDBIT ONBIT) (ACTION BW-SETUP-F)
 (DESC "Signal Desk")>

<ROOM CAMP (IN ROOMS) (FLAGS RLANDBIT ONBIT) (NORTH TO SPAN) (SOUTH TO RIDGE)
 (UP TO BWX-GATEHOUSE IF BW-SIGNAL-ROUTE ELSE "The gatehouse steps open after a route signal is sent.") (ACTION BW-CAMP-F)
 (DESC "The Makeshift Camp")>

<ROOM SPAN (IN ROOMS) (FLAGS RLANDBIT ONBIT) (SOUTH TO CAMP)
 (NORTH PER BW-MARKET-EXIT) (ACTION BW-SPAN-F)
 (DESC "The Hanging Span")>

<ROOM MARKET (IN ROOMS) (FLAGS RLANDBIT ONBIT) (SOUTH TO SPAN) (WEST TO VILLAGE) (EAST TO WORKSHOP)
 (NORTH TO TOWER) (UP TO BWX-RECEIVING-HOUSE) (ACTION BW-MARKET-F)
 (DESC "The Tilted Market")>

<ROOM WORKSHOP (IN ROOMS) (FLAGS RLANDBIT ONBIT) (WEST TO MARKET) (NORTH TO BWX-DISPATCH-YARD) (ACTION BW-WORKSHOP-F)
 (DESC "The Repair Shop")>

<ROOM TOWER (IN ROOMS) (FLAGS RLANDBIT ONBIT) (SOUTH TO MARKET) (NORTH TO BW-WORLDSHIP) (ACTION BW-TOWER-F)
 (DESC "The Loom Tower")>

<OBJECT CARD-SPIDER (IN SETUP-DESK) (FLAGS NDESCBIT) (ACTION BW-CARD-F)
 (DESC "Spider-Man profile")
 (SYNONYM SPIDER-MAN SPIDER SPIDERMAN MAN)
 (ADJECTIVE SPIDER)>

<OBJECT CARD-STORM (IN SETUP-DESK) (FLAGS NDESCBIT) (ACTION BW-CARD-F)
 (DESC "Storm profile")
 (SYNONYM STORM)>

<OBJECT CARD-IRON (IN SETUP-DESK) (FLAGS NDESCBIT) (ACTION BW-CARD-F)
 (DESC "Iron Man profile")
 (SYNONYM IRON MAN IRONMAN)
 (ADJECTIVE IRON)>

<OBJECT HELPER (IN CAMP) (FLAGS NDESCBIT ACTORBIT) (ACTION BW-HELPER-F)
 (DESC "Ms. Marvel")
 (SYNONYM MARVEL HELPER HERO)
 (ADJECTIVE MS)>

<OBJECT BEACON (IN CAMP) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-BEACON-F)
 (DESC "brass beacon")
 (SYNONYM BEACON RADIO RECEIVER)
 (ADJECTIVE BRASS)>

<OBJECT SKIFF (IN SPAN) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-SKIFF-F)
 (DESC "rescue skiff")
 (SYNONYM SKIFF BOAT PASSENGERS CIVILIANS)
 (ADJECTIVE RESCUE STRANDED)>

<OBJECT WINCH (IN SPAN) (FLAGS NDESCBIT TURNBIT TRYTAKEBIT) (ACTION BW-WINCH-F)
 (DESC "hand winch")
 (SYNONYM WINCH CRANK REEL HANDLE)
 (ADJECTIVE HAND MANUAL)>

<OBJECT MARKET-TAGS (IN MARKET) (FLAGS NDESCBIT READBIT TRYTAKEBIT) (ACTION BW-TAGS-F)
 (DESC "market tags")
 (SYNONYM TAG TAGS LABEL LABELS STALL)
 (ADJECTIVE MARKET)>

<OBJECT MIRROR (IN MARKET) (FLAGS NDESCBIT TURNBIT READBIT TRYTAKEBIT) (ACTION BW-MIRROR-F)
 (DESC "signal mirror")
 (SYNONYM MIRROR GLASS REFLECTOR)
 (ADJECTIVE SIGNAL TILTED)>

<OBJECT CACHE (IN MARKET) (FLAGS NDESCBIT CONTBIT TRYTAKEBIT) (CAPACITY 12) (ACTION BW-CACHE-F)
 (DESC "supply chest")
 (SYNONYM CACHE CHEST BOX CRATE)
 (ADJECTIVE SUPPLY)>

<OBJECT CELL (IN CACHE) (FLAGS TAKEBIT) (SIZE 2) (ACTION BW-CELL-F)
 (DESC "power cell")
 (SYNONYM CELL BATTERY)
 (ADJECTIVE POWER)>

<OBJECT SOCKET (IN WORKSHOP) (FLAGS NDESCBIT TRYTAKEBIT CONTBIT OPENBIT) (CAPACITY 12) (ACTION BW-SOCKET-F)
 (DESC "emergency socket")
 (SYNONYM SOCKET PORT)
 (ADJECTIVE EMERGENCY POWER)>

<OBJECT LOOM (IN TOWER) (FLAGS NDESCBIT TURNBIT TRYTAKEBIT) (ACTION BW-LOOM-F)
 (DESC "Loom")
 (SYNONYM LOOM MACHINE)
 (ADJECTIVE STITCHING REALITY)>

<OBJECT BW-HOME-DOOR (IN TOWER) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-HOME-DOOR-F)
 (DESC "last door")
 (SYNONYM DOOR DOORWAY)
 (ADJECTIVE LAST HOME)>

<OBJECT DOOM (IN TOWER) (FLAGS NDESCBIT ACTORBIT) (ACTION BW-DOOM-F)
 (DESC "Doctor Doom")
 (SYNONYM DOOM PROJECTION)
 (ADJECTIVE DOCTOR DR)>

;"Landing and ridge."

<ROOM LANDING (IN ROOMS) (FLAGS RLANDBIT ONBIT) (NORTH TO RIDGE) (ACTION BW-LANDING-F)
 (DESC "The Heroes' Plain")>

<ROOM RIDGE (IN ROOMS) (FLAGS RLANDBIT ONBIT) (SOUTH TO LANDING)
 (NORTH PER BW-CAMP-EXIT)
 (EAST TO BWD-HINGE IF BW-SHIELD ELSE "Repair the ridge shield before walking the exposed path east.") (ACTION BW-RIDGE-F)
 (DESC "The Ridge")>

<OBJECT MAGNETO (IN LANDING) (FLAGS NDESCBIT ACTORBIT) (ACTION BW-MAGNETO-F)
 (DESC "Magneto")
 (SYNONYM MAGNETO)>

<OBJECT BW-WRECK (IN LANDING) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-WRECK-F)
 (DESC "wreck")
 (SYNONYM WRECK MACHINE MACHINERY SHIP RING CIRCLE)>

<OBJECT COIL (IN LANDING) (FLAGS TAKEBIT) (SIZE 2) (ACTION BW-COIL-F)
 (DESC "copper coil")
 (SYNONYM COIL WIRE)
 (ADJECTIVE COPPER)>

<OBJECT RELAY (IN RIDGE) (FLAGS NDESCBIT TRYTAKEBIT CONTBIT OPENBIT) (CAPACITY 12) (ACTION BW-RELAY-F)
 (DESC "shield relay")
 (SYNONYM RELAY PANEL SOCKET)
 (ADJECTIVE SHIELD)>

<OBJECT RIDGE-ATTACK (IN RIDGE) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-ATTACK-F)
 (DESC "villains")
 (SYNONYM VILLAINS KANG ATTACK)>

;"Village."

<ROOM VILLAGE (IN ROOMS) (FLAGS RLANDBIT ONBIT) (EAST TO MARKET) (NORTH TO BWX-COMMONS) (WEST TO BWD-CHALK) (ACTION BW-VILLAGE-F)
 (DESC "Zsaji's Village")>

<OBJECT SCALES (IN MARKET) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-SCALES-F)
 (DESC "market scales")
 (ADJECTIVE MARKET)
 (SYNONYM SCALES SCALE PAN WEIGHTS)>

<OBJECT CLAPPER (FLAGS TAKEBIT) (SIZE 1) (ACTION BW-CLAPPER-F)
 (DESC "brass clapper")
 (SYNONYM CLAPPER WEIGHT TONGUE)
 (ADJECTIVE BRASS)>

<OBJECT BELL (IN VILLAGE) (FLAGS NDESCBIT TRYTAKEBIT CONTBIT OPENBIT)
 (CAPACITY 1) (ACTION BW-BELL-F)
 (DESC "village bell")
 (SYNONYM BELL ROPE)
 (ADJECTIVE VILLAGE)>

<OBJECT ZSAJI (IN VILLAGE) (FLAGS ACTORBIT NDESCBIT) (ACTION BW-HEALER-F)
 (DESC "Zsaji")
 (SYNONYM ZSAJI HEALER)>

;"Taa II."

<ROOM BW-WORLDSHIP (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO TOWER) (NORTH TO BW-CONVERTER) (EAST TO BWX-DOCK-LANDING) (UP TO BWD-WAKE) (ACTION BW-WORLDSHIP-F)
 (DESC "Taa II: Sound Gallery")>

<ROOM BW-CONVERTER (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BW-WORLDSHIP) (EAST TO BWX-RETURN-STATION) (ACTION BW-CONVERTER-F)
 (DESC "Taa II: Converter Chamber")>

<OBJECT BW-OFFER (IN TOWER) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-OFFER-F)
 (DESC "offer")
 (SYNONYM OFFER BARGAIN DEAL SIGN INSCRIPTION)>

<OBJECT BW-KLAW (IN BW-WORLDSHIP) (FLAGS NDESCBIT ACTORBIT) (ACTION BW-KLAW-F)
 (DESC "Klaw")
 (SYNONYM KLAW)>

<OBJECT BW-PRISM (IN BW-WORLDSHIP) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-PRISM-F)
 (DESC "sound prism")
 (SYNONYM PRISM CAGE CATCH)
 (ADJECTIVE SOUND)>

<OBJECT BW-PLANS (IN BW-CONVERTER) (FLAGS NDESCBIT READBIT TRYTAKEBIT) (ACTION BW-PLANS-F)
 (DESC "Doom's plans")
 (SYNONYM PLANS PLAN DIAGRAMS DIAGRAM)
 (ADJECTIVE DOOM REVERSE)>

<OBJECT BW-REVERSE (IN BW-CONVERTER) (FLAGS NDESCBIT TURNBIT TRYTAKEBIT) (ACTION BW-REVERSE-F)
 (DESC "reverse control")
 (SYNONYM CONTROL LEVER CONVERTER SIPHON)
 (ADJECTIVE REVERSE)>

;"Evacuation districts and the Worldship return route."

<ROOM BWX-DISPATCH-YARD
 (IN ROOMS) (DESC "Dispatch Yard") (FLAGS RLANDBIT ONBIT)
 (LDESC "An old bus stop stands in a yard of broken paving. The passenger board has a column for anyone who needs a hand. The cistern is north and the repair shop south. An arch made of two different sorts of brick leads east.")
 (NORTH TO BWX-RAIN-CISTERN) (SOUTH TO WORKSHOP) (EAST TO BW-PARCEL-ARCH)>

<ROOM BWX-RAIN-CISTERN
 (IN ROOMS) (DESC "Rain Cistern") (FLAGS RLANDBIT ONBIT)
 (LDESC "A waterwheel stands half in a stone cistern. Every few seconds the wind blows a skein of rain back up over the rim. The crossing is north and the dispatch yard south.")
 (NORTH TO BWX-DRY-CROSSING) (SOUTH TO BWX-DISPATCH-YARD)>

<ROOM BWX-DRY-CROSSING
 (IN ROOMS) (DESC "Dry Crossing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A gangplank stands upright. Someone has drawn a procession of boots across its underside. The survey station is north across the gap and the cistern south.")
 (NORTH TO BWX-SURVEY-STATION IF BW-PLANK-DOWN ELSE "Lower the gangplank before crossing.") (SOUTH TO BWX-RAIN-CISTERN)>

<ROOM BWX-SURVEY-STATION
 (IN ROOMS) (DESC "Survey Station") (FLAGS RLANDBIT ONBIT)
 (LDESC "This was a streetcar stop on some other world. A survey chart has been pinned where the timetable used to hang. Beacon Bluff is north and the crossing south.")
 (NORTH TO BWX-BEACON-BLUFF) (SOUTH TO BWX-DRY-CROSSING)>

<ROOM BWX-BEACON-BLUFF
 (IN ROOMS) (DESC "Beacon Bluff") (FLAGS RLANDBIT ONBIT)
 (LDESC "On the bluff a weather vane points straight down. There is a clean handprint on its shaft where someone tested it. Flare Court is north and the survey station south.")
 (NORTH TO BWX-FLARE-COURT) (SOUTH TO BWX-SURVEY-STATION)>

<ROOM BWX-FLARE-COURT
 (IN ROOMS) (DESC "Flare Court") (FLAGS RLANDBIT ONBIT)
 (LDESC "A sandstone court holds a flare locker, stenciled with a flag that can be seen from far below. The signal loft is north and the bluff south.")
 (NORTH TO BWX-SIGNAL-LOFT) (SOUTH TO BWX-BEACON-BLUFF)>

<ROOM BWX-SIGNAL-LOFT
 (IN ROOMS) (DESC "Signal Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "A signal mast rises through the roof. At this height a shout dies before it reaches the next room. The gatehouse is north and the flare court south.")
 (NORTH TO BWX-GATEHOUSE) (SOUTH TO BWX-FLARE-COURT)>

<ROOM BWX-GATEHOUSE
 (IN ROOMS) (DESC "Gatehouse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two painted levers stand in this gatehouse, one marked RIDGE and one CANAL. Through the open wall you can see how the two paths diverge below. The signal loft is south. Steps down to camp open once a route is sent.")
 (SOUTH TO BWX-SIGNAL-LOFT) (DOWN TO CAMP IF BW-SIGNAL-ROUTE ELSE "Send a route signal before taking the camp steps.")>

<ROOM BWX-COMMONS
 (IN ROOMS) (DESC "The Village Commons") (FLAGS RLANDBIT ONBIT)
 (LDESC "A family board stands where four pieces of roadway meet. Someone has rubbed out the word STRANGERS. The village is south, the ridge path north, and the canal path east. A gap behind a short bench leads west. The signal determines which path the dispatch crew can reach.")
 (SOUTH TO VILLAGE) (NORTH PER BW-RIDGE-PATH) (EAST PER BW-CANAL-PATH) (WEST TO BW-SHORT-BENCH)>

<ROOM BWX-MILL-WALK
 (IN ROOMS) (DESC "Mill Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "A wind screen leans over a narrow walk on the ridge. You can hear the people below over the noise of the wind. The commons is south and the granary east.")
 (SOUTH TO BWX-COMMONS) (EAST TO BWX-GRANARY)>

<ROOM BWX-REED-PATH
 (IN ROOMS) (DESC "Reed Path") (FLAGS RLANDBIT ONBIT)
 (LDESC "Water laps softly against the ferry chain. The reeds keep the canal out of the wind. The commons is west and the granary north.")
 (WEST TO BWX-COMMONS) (NORTH TO BWX-GRANARY)>

<ROOM BWX-GRANARY
 (IN ROOMS) (DESC "The Granary") (FLAGS RLANDBIT ONBIT)
 (LDESC "It smells of warm grain. A grain scoop hangs low, where a child can reach it. The assembly room is north. The walk to the ridge is west and the reed path south.")
 (NORTH TO BWX-ASSEMBLY-ROOM) (WEST PER BW-RIDGE-PATH) (SOUTH PER BW-CANAL-PATH)>

<ROOM BWX-ASSEMBLY-ROOM
 (IN ROOMS) (DESC "Assembly Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is a ration chest in the middle of this room and room for a circle of people around it. Muster Court is north and the granary south.")
 (NORTH TO BWX-MUSTER-COURT) (SOUTH TO BWX-GRANARY)>

<ROOM BWX-MUSTER-COURT
 (IN ROOMS) (DESC "Muster Court") (FLAGS RLANDBIT ONBIT)
 (LDESC "A muster roll lies on a bench. At the bottom someone left a blank line for a person who had not decided whether to stay. The receiving house is east and the assembly room south.")
 (EAST TO BWX-RECEIVING-HOUSE) (SOUTH TO BWX-ASSEMBLY-ROOM)>

<ROOM BWX-RECEIVING-HOUSE
 (IN ROOMS) (DESC "Receiving House") (FLAGS RLANDBIT ONBIT)
 (LDESC "Through the receiving gate you can see a covered place to sit. The muster court is west and a stair goes down to the market.")
 (WEST TO BWX-MUSTER-COURT) (DOWN TO MARKET)>

<ROOM BWX-DOCK-LANDING
 (IN ROOMS) (DESC "Dock Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A dock slate is strapped to the landing rail. Beyond it the Worldship holds unnaturally still against the moving sky. The counterweight walk is north and the sound gallery west.")
 (NORTH TO BWX-COUNTERWEIGHT-WALK) (WEST TO BW-WORLDSHIP)>

<ROOM BWX-COUNTERWEIGHT-WALK
 (IN ROOMS) (DESC "Counterweight Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bridge brake is built into the deck. Beyond, the floor rocks in time with a far-off pulse. The cargo hold is north and the dock landing south.")
 (NORTH TO BWX-CARGO-HOLD IF BW-BRAKE-SET ELSE "The deck is moving. Set the bridge brake first.") (SOUTH TO BWX-DOCK-LANDING)>

<ROOM BWX-CARGO-HOLD
 (IN ROOMS) (DESC "The Cargo Hold") (FLAGS RLANDBIT ONBIT)
 (LDESC "A cargo drawer has been left halfway out. A chalk diagram on its face shows a small piece that can join two separated lines. The map vault is north and the counterweight walk south.")
 (NORTH TO BWX-MAP-VAULT) (SOUTH TO BWX-COUNTERWEIGHT-WALK)>

<ROOM BWX-MAP-VAULT
 (IN ROOMS) (DESC "Map Vault") (FLAGS RLANDBIT ONBIT)
 (LDESC "A return chart hangs against a wall that seems too thin to keep out the sky. The echo hall is north and the cargo hold south.")
 (NORTH TO BWX-ECHO-HALL) (SOUTH TO BWX-CARGO-HOLD)>

<ROOM BWX-ECHO-HALL
 (IN ROOMS) (DESC "Echo Hall") (FLAGS RLANDBIT ONBIT)
 (LDESC "An echo grille repeats the sound of your shoes a beat late. The ballast walk is north and the map vault south.")
 (NORTH TO BWX-BALLAST-WALK) (SOUTH TO BWX-MAP-VAULT)>

<ROOM BWX-BALLAST-WALK
 (IN ROOMS) (DESC "Ballast Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "A ballast socket stops just short of a bright line. Someone has drawn two little arrows toward the gap. The return station is north and the echo hall south.")
 (NORTH TO BWX-RETURN-STATION) (SOUTH TO BWX-ECHO-HALL)>

<ROOM BWX-RETURN-STATION
 (IN ROOMS) (DESC "Return Station") (FLAGS RLANDBIT ONBIT)
 (LDESC "A return dial has two empty positions at the edge of a tiny map. Through a west passage comes the low hum of the converter. The ballast walk is south.")
 (WEST TO BW-CONVERTER)
 (SOUTH TO BWX-BALLAST-WALK IF BW-BRAKE-SET ELSE "The walkway is moving. Set the bridge brake from the dock side first.")>

<OBJECT BWX-PASSENGER-BOARD
 (IN BWX-DISPATCH-YARD) (DESC "passenger board") (SYNONYM BOARD) (ADJECTIVE PASSENGER)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-PASSENGERS-F)>

<OBJECT BWX-WATERWHEEL
 (IN BWX-RAIN-CISTERN) (DESC "waterwheel") (SYNONYM WATERWHEEL WHEEL) (ADJECTIVE WATER)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-WATER-F)>

<OBJECT BWX-GANGPLANK
 (IN BWX-DRY-CROSSING) (DESC "gangplank") (SYNONYM GANGPLANK PLANK)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-PLANK-F)>

<OBJECT BWX-SURVEY-CHART
 (IN BWX-SURVEY-STATION) (DESC "survey chart") (SYNONYM CHART MAP) (ADJECTIVE SURVEY)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-SURVEY-F)>

<OBJECT BWX-WEATHER-VANE
 (IN BWX-BEACON-BLUFF) (DESC "weather vane") (SYNONYM VANE) (ADJECTIVE WEATHER)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-VANE-F)>

<OBJECT BWX-FLARE-LOCKER
 (IN BWX-FLARE-COURT) (DESC "flare locker") (SYNONYM LOCKER) (ADJECTIVE FLARE)
 (FLAGS NDESCBIT CONTBIT) (CAPACITY 4) (ACTION BWX-FLARE-F)>

<OBJECT BWX-SIGNAL-FLAG
 (IN BWX-FLARE-LOCKER) (DESC "signal flag") (SYNONYM FLAG PENNANT) (ADJECTIVE SIGNAL)
 (FLAGS TAKEBIT) (ACTION BWX-FLAG-F)>

<OBJECT BWX-SIGNAL-MAST
 (IN BWX-SIGNAL-LOFT) (DESC "signal mast") (SYNONYM MAST) (ADJECTIVE SIGNAL)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 4) (ACTION BWX-MAST-F)>

<OBJECT BWX-RIDGE-LEVER
 (IN BWX-GATEHOUSE) (DESC "ridge lever") (SYNONYM LEVER) (ADJECTIVE RIDGE)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-ROUTE-LEVER-F)>

<OBJECT BWX-CANAL-LEVER
 (IN BWX-GATEHOUSE) (DESC "canal lever") (SYNONYM LEVER) (ADJECTIVE CANAL)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-ROUTE-LEVER-F)>

<OBJECT BWX-FAMILY-BOARD
 (IN BWX-COMMONS) (DESC "family board") (SYNONYM BOARD) (ADJECTIVE FAMILY)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-FAMILY-F)>

<OBJECT BWX-WIND-SCREEN
 (IN BWX-MILL-WALK) (DESC "wind screen") (SYNONYM SCREEN) (ADJECTIVE WIND)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-SCREEN-F)>

<OBJECT BWX-FERRY-CHAIN
 (IN BWX-REED-PATH) (DESC "ferry chain") (SYNONYM CHAIN) (ADJECTIVE FERRY)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-FERRY-F)>

<OBJECT BWX-GRAIN-SCOOP
 (IN BWX-GRANARY) (DESC "grain scoop") (SYNONYM SCOOP) (ADJECTIVE GRAIN)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-GRAIN-F)>

<OBJECT BWX-RATION-CHEST
 (IN BWX-ASSEMBLY-ROOM) (DESC "ration chest") (SYNONYM CHEST) (ADJECTIVE RATION)
 (FLAGS NDESCBIT CONTBIT) (CAPACITY 4) (ACTION BWX-RATIONS-F)>

<OBJECT BWX-MUSTER-ROLL
 (IN BWX-MUSTER-COURT) (DESC "muster roll") (SYNONYM ROLL REGISTER) (ADJECTIVE MUSTER)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-MUSTER-F)>

<OBJECT BWX-RECEIVING-GATE
 (IN BWX-RECEIVING-HOUSE) (DESC "receiving gate") (SYNONYM GATE) (ADJECTIVE RECEIVING)
 (FLAGS NDESCBIT DOORBIT) (ACTION BWX-RECEIVE-F)>

<OBJECT BWX-DOCK-SLATE
 (IN BWX-DOCK-LANDING) (DESC "dock slate") (SYNONYM SLATE) (ADJECTIVE DOCK)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-DOCK-F)>

<OBJECT BWX-BRIDGE-BRAKE
 (IN BWX-COUNTERWEIGHT-WALK) (DESC "bridge brake") (SYNONYM BRAKE) (ADJECTIVE BRIDGE)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-BRAKE-F)>

<OBJECT BWX-CARGO-DRAWER
 (IN BWX-CARGO-HOLD) (DESC "cargo drawer") (SYNONYM DRAWER) (ADJECTIVE CARGO)
 (FLAGS NDESCBIT CONTBIT) (CAPACITY 4) (ACTION BWX-DRAWER-F)>

<OBJECT BWX-BRASS-SHUNT
 (IN BWX-CARGO-DRAWER) (DESC "brass shunt") (SYNONYM SHUNT) (ADJECTIVE BRASS)
 (FLAGS TAKEBIT) (ACTION BWX-SHUNT-F)>

<OBJECT BWX-RETURN-CHART
 (IN BWX-MAP-VAULT) (DESC "return chart") (SYNONYM CHART MAP) (ADJECTIVE RETURN)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-CHART-F)>

<OBJECT BWX-ECHO-GRILLE
 (IN BWX-ECHO-HALL) (DESC "echo grille") (SYNONYM GRILLE GRILL) (ADJECTIVE ECHO)
 (FLAGS NDESCBIT) (ACTION BWX-GRILLE-F)>

<OBJECT BWX-BALLAST-SOCKET
 (IN BWX-BALLAST-WALK) (DESC "ballast socket") (SYNONYM SOCKET) (ADJECTIVE BALLAST)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 4) (ACTION BWX-BALLAST-F)>

<OBJECT BWX-RETURN-DIAL
 (IN BWX-RETURN-STATION) (DESC "return dial") (SYNONYM DIAL) (ADJECTIVE RETURN)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-DIAL-F)>

;"==== The ridge shelters ===="

<ROOM BWD-HINGE
 (IN ROOMS) (DESC "Hinge Mouth") (FLAGS RLANDBIT ONBIT)
 (LDESC "An iron hinge clicks in the mouth of an old storm shelter. Air comes through the crack warm enough to dry your eyelashes. Nail Hall lies east. Steps go down to the Drain Pit, and the ridge lies west.")
 (EAST TO BWD-NAILS)
 (DOWN TO BWD-DRAIN)
 (WEST TO RIDGE)>

<OBJECT BWD-HINGE-PROP
 (IN BWD-HINGE) (DESC "iron hinge") (SYNONYM HINGE) (ADJECTIVE IRON)
 (FLAGS NDESCBIT) (ACTION BWD-HINGE-F)>

<ROOM BWD-NAILS
 (IN ROOMS) (DESC "Nail Hall") (FLAGS RLANDBIT ONBIT)
 (LDESC "Flood nails driven sideways into the wall mark how high the last flood came. They ring quietly every time the ridge shield takes a hit. The hinge is west; a shelf rises north above the sluice, and the bench is east.")
 (WEST TO BWD-HINGE)
 (NORTH TO BWD-SLUICE)
 (EAST TO BWD-BENCH)>

<OBJECT BWD-NAILS-PROP
 (IN BWD-NAILS) (DESC "flood nails") (SYNONYM NAILS NAIL) (ADJECTIVE FLOOD)
 (FLAGS NDESCBIT) (ACTION BWD-NAILS-F)>

<ROOM BWD-SLUICE
 (IN ROOMS) (DESC "Sluice Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "The sluice gauge hangs close enough to the stone to scrape it. A thin line of brown water stains the wall. Nail Hall is south. You can head east to the alcove or west to the intake counter.")
 (SOUTH TO BWD-NAILS)
 (EAST TO BWD-MEASURE)
 (WEST TO BWD-COUNTER)
 (ACTION BWD-SLUICE-ROOM)>

<OBJECT BWD-SLUICE-PROP
 (IN BWD-SLUICE) (DESC "sluice gauge") (SYNONYM GAUGE) (ADJECTIVE SLUICE)
 (FLAGS NDESCBIT) (ACTION BWD-SLUICE-F)>

<ROOM BWD-COUNTER
 (IN ROOMS) (DESC "Intake Counter") (FLAGS RLANDBIT ONBIT)
 (LDESC "The intake counter was made for someone sitting down. On your side, the lip is padded with felt. East is the sluice shelf; the steps south descend to the drain.")
 (EAST TO BWD-SLUICE)
 (SOUTH TO BWD-DRAIN)>

<OBJECT BWD-COUNTER-PROP
 (IN BWD-COUNTER) (DESC "intake counter") (SYNONYM COUNTER) (ADJECTIVE INTAKE)
 (FLAGS NDESCBIT) (ACTION BWD-COUNTER-F)>

<ROOM BWD-DRAIN
 (IN ROOMS) (DESC "Drain Pit") (FLAGS RLANDBIT ONBIT)
 (LDESC "A piston pump stands in the shallow end of the drain pit. The water moves slowly around your ankles. The hinge is up the steps. The intake counter stands north of here.")
 (UP TO BWD-HINGE)
 (NORTH TO BWD-COUNTER)>

<OBJECT BWD-DRAIN-PROP
 (IN BWD-DRAIN) (DESC "piston pump") (SYNONYM PUMP) (ADJECTIVE PISTON)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWD-DRAIN-F)>

<ROOM BWD-BENCH
 (IN ROOMS) (DESC "Wire Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "A groove runs along the wire bench. The wood is blue where a thin wire once rubbed it smooth. Nail Hall is west and the measuring alcove is north. The reed cupboard is set in a niche east of here.")
 (WEST TO BWD-NAILS)
 (NORTH TO BWD-MEASURE)
 (EAST TO BWD-CABINET)>

<OBJECT BWD-BENCH-PROP
 (IN BWD-BENCH) (DESC "wire bench") (SYNONYM BENCH) (ADJECTIVE WIRE)
 (FLAGS NDESCBIT) (ACTION BWD-BENCH-F)>

<ROOM BWD-MEASURE
 (IN ROOMS) (DESC "Measuring Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "A depth peg leans out over the black edge of a low crossing. Drops from it land a beat apart. The sluice shelf is west and the wire bench south. The low crossing points north toward Rag Grating.")
 (WEST TO BWD-SLUICE)
 (SOUTH TO BWD-BENCH)
 (NORTH TO BWD-RAG IF BWD-DRAIN-LOW ELSE "The near treads are submerged. Lower the water at the piston pump.")
 (ACTION BWD-CROSSING-ROOM)>

<OBJECT BWD-MEASURE-PROP
 (IN BWD-MEASURE) (DESC "depth peg") (SYNONYM PEG) (ADJECTIVE DEPTH)
 (FLAGS NDESCBIT) (ACTION BWD-MEASURE-F)>

<ROOM BWD-CABINET
 (IN ROOMS) (DESC "Reed Cupboard") (FLAGS RLANDBIT ONBIT)
 (LDESC "A reed cupboard stands in a shallow niche. Its spring makes a little plucked note if the door moves. The workbench is west. A draft comes down from the telltale to the north.")
 (WEST TO BWD-BENCH)
 (NORTH TO BWD-TELLTALE)>

<OBJECT BWD-CABINET-PROP
 (IN BWD-CABINET) (DESC "reed cupboard") (SYNONYM CUPBOARD) (ADJECTIVE REED)
 (FLAGS NDESCBIT CONTBIT) (ACTION BWD-CABINET-F) (CAPACITY 5)>

<ROOM BWD-TELLTALE
 (IN ROOMS) (DESC "Pressure Telltale") (FLAGS RLANDBIT ONBIT)
 (LDESC "A pressure strip stitched to the wall lifts in the draft. Its run of quiet clicks ends in a long pause. The cupboard is south and the rotor is north. The low crossing points west toward Rag Grating.")
 (SOUTH TO BWD-CABINET)
 (WEST TO BWD-RAG IF BWD-DRAIN-LOW ELSE "The crossing is too deep. Lower the water at the piston pump.")
 (NORTH TO BWD-ROTOR)
 (ACTION BWD-CROSSING-ROOM)>

<OBJECT BWD-TELLTALE-PROP
 (IN BWD-TELLTALE) (DESC "pressure strip") (SYNONYM STRIP) (ADJECTIVE PRESSURE)
 (FLAGS NDESCBIT) (ACTION BWD-TELLTALE-F)>

<ROOM BWD-RAG
 (IN ROOMS) (DESC "Rag Grating") (FLAGS RLANDBIT ONBIT)
 (LDESC "A rag grating keeps scraps out of a freshly cut trench. Its wet cloth gives off a faint soap smell. A still-air recess lies north. The low crossing runs south to Measuring Alcove and east to Pressure Telltale.")
 (SOUTH TO BWD-MEASURE IF BWD-DRAIN-LOW ELSE "The near treads are submerged. Lower the water at the piston pump.")
 (EAST TO BWD-TELLTALE IF BWD-DRAIN-LOW ELSE "The crossing is too deep. Lower the water at the piston pump.")
 (NORTH TO BWD-WIND)
 (ACTION BWD-CROSSING-ROOM)>

<OBJECT BWD-RAG-PROP
 (IN BWD-RAG) (DESC "rag grating") (SYNONYM GRATING GRATE) (ADJECTIVE RAG)
 (FLAGS NDESCBIT) (ACTION BWD-RAG-F)>

<ROOM BWD-ROTOR
 (IN ROOMS) (DESC "Wind Rotor") (FLAGS RLANDBIT ONBIT)
 (LDESC "Tiny slots cut into a wind rotor pick out the noise of the storm. The nearest lies in reach. West is quiet enough to listen; south is the telltale, north the lookout.")
 (SOUTH TO BWD-TELLTALE)
 (WEST TO BWD-WIND)
 (NORTH TO BWD-LOOKOUT)>

<OBJECT BWD-ROTOR-PROP
 (IN BWD-ROTOR) (DESC "wind rotor") (SYNONYM ROTOR) (ADJECTIVE WIND)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (ACTION BWD-ROTOR-F) (CAPACITY 5)>

<ROOM BWD-WIND
 (IN ROOMS) (DESC "Still-Air Recess") (FLAGS RLANDBIT ONBIT)
 (LDESC "A little paper wind sock is limp in this pocket of still air. Two footsteps through the outer corridor sound like four here. The grating is south and the rotor east.")
 (SOUTH TO BWD-RAG)
 (EAST TO BWD-ROTOR)>

<OBJECT BWD-WIND-PROP
 (IN BWD-WIND) (DESC "paper wind sock") (SYNONYM SOCK WINDSOCK) (ADJECTIVE PAPER WIND)
 (FLAGS NDESCBIT) (ACTION BWD-WIND-F)>

<ROOM BWD-LOOKOUT
 (IN ROOMS) (DESC "Line Lookout") (FLAGS RLANDBIT ONBIT)
 (LDESC "A shelter crank points out over the slump in the ridge. Beyond it the camp dimples like a set of thumbprints. The rotor is just south.")
 (SOUTH TO BWD-ROTOR)
 (ACTION BWD-LOOKOUT-ROOM)>

<OBJECT BWD-LOOKOUT-PROP
 (IN BWD-LOOKOUT) (DESC "shelter crank") (SYNONYM CRANK) (ADJECTIVE SHELTER)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWD-LOOKOUT-F)>

<OBJECT BWD-REED
 (IN BWD-CABINET-PROP) (DESC "ceramic reed") (SYNONYM REED) (ADJECTIVE CERAMIC)
 (SIZE 1) (FLAGS TAKEBIT) (ACTION BWD-REED-F)>

;"==== Village bedding district ===="

<ROOM BWD-CHALK
 (IN ROOMS) (DESC "Chalk Court") (FLAGS RLANDBIT ONBIT)
 (LDESC "Near the village, a chalk slate is set across two stones. The chalk sits where a child can reach it. East lies the village and west the warming bench. The bedding ward is north.")
 (WEST TO BWD-WARM)
 (NORTH TO BWD-TALLY)
 (EAST TO VILLAGE)>

<OBJECT BWD-CHALK-PROP
 (IN BWD-CHALK) (DESC "chalk slate") (SYNONYM SLATE) (ADJECTIVE CHALK)
 (FLAGS NDESCBIT READBIT) (ACTION BWD-CHALK-F)>

<ROOM BWD-WARM
 (IN ROOMS) (DESC "Warming Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "A stone warmer underneath the bench holds the heat of the bread oven. You can set your palms against it. East is Chalk Court. Bread Steps climb north and the rookery is tucked away west.")
 (EAST TO BWD-CHALK)
 (NORTH TO BWD-BREAD)
 (WEST TO BWD-ROOK)>

<OBJECT BWD-WARM-PROP
 (IN BWD-WARM) (DESC "stone warmer") (SYNONYM WARMER) (ADJECTIVE STONE)
 (FLAGS NDESCBIT) (ACTION BWD-WARM-F)>

<ROOM BWD-TALLY
 (IN ROOMS) (DESC "Bedding Ward") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bedding tally hangs beside a low threshold. A square on the sheet has been marked twice. Back south is Chalk Court. The blanket store lies east and the bread steps west.")
 (SOUTH TO BWD-CHALK)
 (EAST TO BWD-SLEEP)
 (WEST TO BWD-BREAD)>

<OBJECT BWD-TALLY-PROP
 (IN BWD-TALLY) (DESC "bedding tally") (SYNONYM TALLY REGISTER) (ADJECTIVE BEDDING)
 (FLAGS NDESCBIT READBIT) (ACTION BWD-TALLY-F)>

<ROOM BWD-SLEEP
 (IN ROOMS) (DESC "Blanket Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "The edge of a bedding basket shows under a slatted shelf. The room smells of linen stored with soap. The tally in the bedding ward is west. North is the child’s sill.")
 (WEST TO BWD-TALLY)
 (NORTH TO BWD-SILL)
 (ACTION BWD-SLEEP-ROOM)>

<OBJECT BWD-SLEEP-PROP
 (IN BWD-SLEEP) (DESC "bedding basket") (SYNONYM BASKET) (ADJECTIVE BEDDING)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (ACTION BWD-SLEEP-F) (CAPACITY 5)>

<ROOM BWD-SILL
 (IN ROOMS) (DESC "Child’s Sill") (FLAGS RLANDBIT ONBIT)
 (LDESC "A measuring ribbon runs up a south-facing sill. A tiny grubby knot has been moved up and up. The blankets are south. A short stair leads down to Play Court.")
 (SOUTH TO BWD-SLEEP)
 (DOWN TO BWD-PLAY)>

<OBJECT BWD-SILL-PROP
 (IN BWD-SILL) (DESC "measuring ribbon") (SYNONYM RIBBON) (ADJECTIVE MEASURING)
 (FLAGS NDESCBIT) (ACTION BWD-SILL-F)>

<ROOM BWD-BREAD
 (IN ROOMS) (DESC "Bread Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "A heel of bread is pinned to a bread clamp above the warm steps. Somebody without hands free must have asked for that. The queue shelter starts north. The ward is east and the warming bench south.")
 (SOUTH TO BWD-WARM)
 (EAST TO BWD-TALLY)
 (NORTH TO BWD-QUEUE)>

<OBJECT BWD-BREAD-PROP
 (IN BWD-BREAD) (DESC "bread clamp") (SYNONYM CLAMP) (ADJECTIVE BREAD)
 (FLAGS NDESCBIT) (ACTION BWD-BREAD-F)>

<ROOM BWD-ROOK
 (IN ROOMS) (DESC "The Rookery") (FLAGS RLANDBIT ONBIT)
 (LDESC "A nest cord dangles from two hooks in a dry corner, the bottom loop picked out in red thread. The warming bench is east and the rain apron lies north.")
 (EAST TO BWD-WARM)
 (NORTH TO BWD-APRON)>

<OBJECT BWD-ROOK-PROP
 (IN BWD-ROOK) (DESC "nest cord") (SYNONYM CORD) (ADJECTIVE NEST)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (ACTION BWD-ROOK-F) (CAPACITY 5)>

<ROOM BWD-APRON
 (IN ROOMS) (DESC "Rain Apron") (FLAGS RLANDBIT ONBIT)
 (LDESC "Rainwater runs down an apron chain into a small stone gutter. You can make out queue voices through the splashing. The rookery shelters you south, the queue east. The window north faces the river.")
 (SOUTH TO BWD-ROOK)
 (EAST TO BWD-QUEUE)
 (NORTH TO BWD-RIVER)>

<OBJECT BWD-APRON-PROP
 (IN BWD-APRON) (DESC "apron chain") (SYNONYM CHAIN) (ADJECTIVE APRON)
 (FLAGS NDESCBIT) (ACTION BWD-APRON-F)>

<ROOM BWD-QUEUE
 (IN ROOMS) (DESC "Queue Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "The queue rail is smooth at the height of a child’s hand. No one has been asked to stand on a mark. The queue stretches between the apron west and the chapel east. The bread steps are south, Play Court north.")
 (SOUTH TO BWD-BREAD)
 (WEST TO BWD-APRON)
 (EAST TO BWD-CHAPEL)
 (NORTH TO BWD-PLAY)>

<OBJECT BWD-QUEUE-PROP
 (IN BWD-QUEUE) (DESC "queue rail") (SYNONYM RAIL) (ADJECTIVE QUEUE)
 (FLAGS NDESCBIT) (ACTION BWD-QUEUE-F)>

<ROOM BWD-CHAPEL
 (IN ROOMS) (DESC "Mending Chapel") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is a mending needle held upright in a piece of cork. The chapel is quiet enough that the cork creaks. The queue is west; the quilt table is north under the same roof.")
 (WEST TO BWD-QUEUE)
 (NORTH TO BWD-QUILT)>

<OBJECT BWD-CHAPEL-PROP
 (IN BWD-CHAPEL) (DESC "mending needle") (SYNONYM NEEDLE) (ADJECTIVE MENDING)
 (FLAGS NDESCBIT) (ACTION BWD-CHAPEL-F)>

<ROOM BWD-QUILT
 (IN ROOMS) (DESC "Quilt Table") (FLAGS RLANDBIT ONBIT)
 (LDESC "A quilt frame rests above a padded table. That makes it possible to mend and talk at the same height. The chapel is south and Play Court west.")
 (SOUTH TO BWD-CHAPEL)
 (WEST TO BWD-PLAY)
 (ACTION BWD-QUILT-ROOM)>

<OBJECT BWD-QUILT-PROP
 (IN BWD-QUILT) (DESC "quilt frame") (SYNONYM FRAME) (ADJECTIVE QUILT)
 (FLAGS NDESCBIT) (ACTION BWD-QUILT-F)>

<ROOM BWD-PLAY
 (IN ROOMS) (DESC "Play Court") (FLAGS RLANDBIT ONBIT)
 (LDESC "A shallow hopscotch line slopes toward a drain. Whoever drew it skipped number seven and crowded a new square in later. Steps rise to the child’s sill. The quilt table is east, the queue south, and the river window west.")
 (UP TO BWD-SILL)
 (SOUTH TO BWD-QUEUE)
 (EAST TO BWD-QUILT)
 (WEST TO BWD-RIVER)>

<OBJECT BWD-PLAY-PROP
 (IN BWD-PLAY) (DESC "hopscotch line") (SYNONYM LINE HOPSCOTCH) (ADJECTIVE HOPSCOTCH)
 (FLAGS NDESCBIT) (ACTION BWD-PLAY-F)>

<ROOM BWD-RIVER
 (IN ROOMS) (DESC "River Window") (FLAGS RLANDBIT ONBIT)
 (LDESC "From the low window the river looks flat enough to fold. A crew hook swings where it can signal people coming from the queue. The apron is south and Play Court east.")
 (SOUTH TO BWD-APRON)
 (EAST TO BWD-PLAY)
 (ACTION BWD-RIVER-ROOM)>

<OBJECT BWD-RIVER-PROP
 (IN BWD-RIVER) (DESC "crew hook") (SYNONYM HOOK) (ADJECTIVE CREW)
 (FLAGS NDESCBIT) (ACTION BWD-RIVER-F)>

<OBJECT BWD-TAG
 (IN BWD-ROOK-PROP) (DESC "red bird tag") (SYNONYM TAG) (ADJECTIVE RED BIRD)
 (SIZE 1) (FLAGS TAKEBIT) (ACTION BWD-TAG-F)>

;"==== Taa II records deck ===="

<ROOM BWD-WAKE
 (IN ROOMS) (DESC "Wake Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The upper deck trembles, then catches itself. A bit of tape on the wake handrail peels up in time with the motion. A ladder goes down to the sound gallery. The lens stair starts north; the supply cradle is east.")
 (NORTH TO BWD-LENS)
 (EAST TO BWD-CHEST)
 (DOWN TO BW-WORLDSHIP)>

<OBJECT BWD-WAKE-PROP
 (IN BWD-WAKE) (DESC "wake handrail") (SYNONYM HANDRAIL RAIL) (ADJECTIVE WAKE)
 (FLAGS NDESCBIT) (ACTION BWD-WAKE-F)>

<ROOM BWD-LENS
 (IN ROOMS) (DESC "Lens Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "A glass eye sits at the turn in the stair. It switches its attention between the sound gallery and the rooms above. The wake walk stretches south. Inkless Hall is up the stair to the north, the print queue east.")
 (SOUTH TO BWD-WAKE)
 (NORTH TO BWD-HALL)
 (EAST TO BWD-PRINT)>

<OBJECT BWD-LENS-PROP
 (IN BWD-LENS) (DESC "glass eye") (SYNONYM EYE) (ADJECTIVE GLASS)
 (FLAGS NDESCBIT) (ACTION BWD-LENS-F)>

<ROOM BWD-CHEST
 (IN ROOMS) (DESC "Supply Cradle") (FLAGS RLANDBIT ONBIT)
 (LDESC "A paper sleeve hangs in a cradle by the wall. Many deliveries have worn the edge of the cradle smooth. West lies the wake walk. The print queue begins north.")
 (WEST TO BWD-WAKE)
 (NORTH TO BWD-PRINT)>

<OBJECT BWD-CHEST-PROP
 (IN BWD-CHEST) (DESC "paper sleeve") (SYNONYM SLEEVE) (ADJECTIVE PAPER)
 (FLAGS NDESCBIT CONTBIT) (ACTION BWD-CHEST-F) (CAPACITY 5)>

<ROOM BWD-HALL
 (IN ROOMS) (DESC "Inkless Hall") (FLAGS RLANDBIT ONBIT)
 (LDESC "A row of impressions runs through a pressure ruler that smells faintly of ozone. No ink was used here. The stair is south. A listening booth opens east, and the custody drawer is north.")
 (SOUTH TO BWD-LENS)
 (EAST TO BWD-WHISPER)
 (NORTH TO BWD-CUSTODY)>

<OBJECT BWD-HALL-PROP
 (IN BWD-HALL) (DESC "pressure ruler") (SYNONYM RULER) (ADJECTIVE PRESSURE)
 (FLAGS NDESCBIT) (ACTION BWD-HALL-F)>

<ROOM BWD-PRINT
 (IN ROOMS) (DESC "Print Queue") (FLAGS RLANDBIT ONBIT)
 (LDESC "A printing rack clicks every few seconds. Each pulse moves an empty clip as neatly as a real delivery. The stair is west, the supply cradle south. The booth for listening is north, where the sound carries.")
 (WEST TO BWD-LENS)
 (SOUTH TO BWD-CHEST)
 (NORTH TO BWD-WHISPER)>

<OBJECT BWD-PRINT-PROP
 (IN BWD-PRINT) (DESC "printing rack") (SYNONYM RACK) (ADJECTIVE PRINTING)
 (FLAGS NDESCBIT) (ACTION BWD-PRINT-F)>

<ROOM BWD-WHISPER
 (IN ROOMS) (DESC "Listening Booth") (FLAGS RLANDBIT ONBIT)
 (LDESC "A copper ear trumpet points back into its own mouth. It repeats a tiny click after each click in the printing rack. The booth is between Inkless Hall west and the voice register north. The print queue is south and the cloak pocket east.")
 (WEST TO BWD-HALL)
 (SOUTH TO BWD-PRINT)
 (NORTH TO BWD-REGISTER)
 (EAST TO BWD-CLOAK)>

<OBJECT BWD-WHISPER-PROP
 (IN BWD-WHISPER) (DESC "copper ear trumpet") (SYNONYM TRUMPET) (ADJECTIVE COPPER EAR)
 (FLAGS NDESCBIT) (ACTION BWD-WHISPER-F)>

<ROOM BWD-CLOAK
 (IN ROOMS) (DESC "Cloak Pocket") (FLAGS RLANDBIT ONBIT)
 (LDESC "Someone left a conductor sleeve rolled around a hook. The air is cool and there is just room to sit. The listening booth is west. The printing bed is just north, out of the draft.")
 (WEST TO BWD-WHISPER)
 (NORTH TO BWD-REDACTOR)>

<OBJECT BWD-CLOAK-PROP
 (IN BWD-CLOAK) (DESC "conductor sleeve") (SYNONYM SLEEVE) (ADJECTIVE CONDUCTOR)
 (FLAGS NDESCBIT) (ACTION BWD-CLOAK-F)>

<ROOM BWD-CUSTODY
 (IN ROOMS) (DESC "Custody Drawer") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bolt holds the stamped custody plate halfway out of a slot. Its marks are just inside the light. The impressions start in Inkless Hall south. Westward is solid bulkhead; the voice register is east and the counterfoil cage north.")
 (SOUTH TO BWD-HALL)
 (EAST TO BWD-REGISTER)
 (NORTH TO BWD-COUNTERFOIL)>

<OBJECT BWD-CUSTODY-PROP
 (IN BWD-CUSTODY) (DESC "custody plate") (SYNONYM PLATE) (ADJECTIVE CUSTODY)
 (FLAGS NDESCBIT READBIT) (ACTION BWD-CUSTODY-F)>

<ROOM BWD-REGISTER
 (IN ROOMS) (DESC "Voice Register") (FLAGS RLANDBIT ONBIT)
 (LDESC "A voice register waits under a glass pressure bar. The marks at the far end appear exactly one after another. The listening booth is south. Originals stay at the custody drawer west, samples are made at the printing bed east.")
 (SOUTH TO BWD-WHISPER)
 (WEST TO BWD-CUSTODY)
 (EAST TO BWD-REDACTOR)
 (ACTION BWD-REGISTER-ROOM)>

<OBJECT BWD-REGISTER-PROP
 (IN BWD-REGISTER) (DESC "voice register") (SYNONYM REGISTER) (ADJECTIVE VOICE)
 (FLAGS NDESCBIT READBIT) (ACTION BWD-REGISTER-F)>

<ROOM BWD-REDACTOR
 (IN ROOMS) (DESC "Printing Bed") (FLAGS RLANDBIT ONBIT)
 (LDESC "A shallow printing bed sits under a press. Two stops mark where a blank strip should lie. South is the cloak pocket, west the register. The service hatch lets you speak down to the crew from the north.")
 (SOUTH TO BWD-CLOAK)
 (WEST TO BWD-REGISTER)
 (NORTH TO BWD-SERVICE)>

<OBJECT BWD-REDACTOR-PROP
 (IN BWD-REDACTOR) (DESC "printing bed") (SYNONYM BED PRESS) (ADJECTIVE PRINTING)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (ACTION BWD-REDACTOR-F) (CAPACITY 5)>

<ROOM BWD-COUNTERFOIL
 (IN ROOMS) (DESC "Counterfoil Cage") (FLAGS RLANDBIT ONBIT)
 (LDESC "A narrow window lets you see a counterfoil spool through a grate. The spool turns out one clean loop at a time. The custody drawer is south of the cage; the service hatch is east.")
 (SOUTH TO BWD-CUSTODY)
 (EAST TO BWD-SERVICE)>

<OBJECT BWD-COUNTERFOIL-PROP
 (IN BWD-COUNTERFOIL) (DESC "counterfoil spool") (SYNONYM SPOOL) (ADJECTIVE COUNTERFOIL)
 (FLAGS NDESCBIT) (ACTION BWD-COUNTERFOIL-F)>

<ROOM BWD-SERVICE
 (IN ROOMS) (DESC "Service Hatch") (FLAGS RLANDBIT ONBIT)
 (LDESC "A slot under the service speaker opens to the deck below. This part of the ship sounds like an empty room after a meeting. The bed is south; past the bulkhead to the west sits the counterfoil cage.")
 (SOUTH TO BWD-REDACTOR)
 (WEST TO BWD-COUNTERFOIL)
 (ACTION BWD-SERVICE-ROOM)>

<OBJECT BWD-SERVICE-PROP
 (IN BWD-SERVICE) (DESC "service speaker") (SYNONYM SPEAKER SLOT) (ADJECTIVE SERVICE)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (ACTION BWD-SERVICE-F) (CAPACITY 5)>

<OBJECT BWD-SAMPLE
 (IN BWD-CHEST-PROP) (DESC "blank strip") (SYNONYM STRIP SAMPLE) (ADJECTIVE BLANK PRINTED)
 (SIZE 1) (FLAGS TAKEBIT READBIT) (DESCFCN BWD-SAMPLE-DESC) (ACTION BWD-SAMPLE-F)>

;"A borrowed horse on the old parcel shelf."

<ROOM BW-PARCEL-ARCH (IN ROOMS) (DESC "Parcel Arch") (FLAGS RLANDBIT ONBIT)
 (WEST TO BWX-DISPATCH-YARD) (EAST TO BW-COUNTER-SHELF) (DOWN TO BW-LOAN-STAIRS)
 (LDESC "The two halves of the old station don't agree about where a passage ought to end. Someone has set a small parcel scale over the join. The dispatch yard is west. The old parcel shelf is east, and loan stairs go down beneath it.")>

<ROOM BW-COUNTER-SHELF (IN ROOMS) (DESC "Counter Shelf") (FLAGS RLANDBIT ONBIT)
 (WEST TO BW-PARCEL-ARCH) (EAST TO BW-TAG-PASSAGE) (DOWN TO BW-RETURN-TRAY)
 (ACTION BW-COUNTER-SHELF-F)>

<ROOM BW-LOAN-STAIRS (IN ROOMS) (DESC "Loan Stairs") (FLAGS RLANDBIT ONBIT)
 (UP TO BW-PARCEL-ARCH) (EAST TO BW-RETURN-TRAY)
 (LDESC "The station wall is from a seaside town. One stair still smells of wet salt, though there isn't so much as a puddle in the room. A painted arrow points east along the steps to the return tray. The parcel arch is up.")>

<ROOM BW-RETURN-TRAY (IN ROOMS) (DESC "Return Tray") (FLAGS RLANDBIT ONBIT)
 (UP TO BW-COUNTER-SHELF) (WEST TO BW-LOAN-STAIRS) (EAST TO BW-SHORT-BENCH)
 (LDESC "The underside of the shelf is faced with felt to quiet dropped parcels. A return tray sticks out below it. On the wall beside the tray is a thick wooden slider. The counter shelf is up, the loan stairs west and the short bench east.")>

<ROOM BW-TAG-PASSAGE (IN ROOMS) (DESC "Tag Passage") (FLAGS RLANDBIT ONBIT)
 (WEST TO BW-COUNTER-SHELF) (SOUTH TO BW-SHORT-BENCH)
 (LDESC "People once fitted their claim tags into a row of brass clips. Now somebody has left a row of names here for families to read from the bench. The counter shelf is west and the short bench south.")>

<ROOM BW-SHORT-BENCH (IN ROOMS) (DESC "Short Bench") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BW-TAG-PASSAGE) (WEST TO BW-RETURN-TRAY) (EAST TO BWX-COMMONS)
 (ACTION BW-SHORT-BENCH-F)>

<OBJECT BW-PARCEL-SCALE (IN BW-PARCEL-ARCH) (DESC "parcel scale")
 (SYNONYM SCALE SCALES PAN) (ADJECTIVE PARCEL STATION)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 20) (ACTION BW-PARCEL-SCALE-F)>

<OBJECT BW-PARCEL-WEIGHT (IN BW-PARCEL-SCALE) (DESC "iron parcel weight")
 (SYNONYM WEIGHT BLOCK) (ADJECTIVE IRON PARCEL)
 (SIZE 2) (FLAGS TAKEBIT)
 (INTERACTIONS "PUT:BW-HATCH-DISH;PUT-ON:BW-HATCH-DISH;PUT-ON:BW-PARCEL-SCALE")
 (ACTION BW-PARCEL-WEIGHT-F)>

<OBJECT BW-PARCEL-HATCH (IN BW-COUNTER-SHELF) (DESC "parcel hatch")
 (SYNONYM HATCH GRILLE GRATE) (ADJECTIVE PARCEL BARRED)
 (FLAGS NDESCBIT CONTBIT SEARCHBIT TRANSBIT DOORBIT) (CAPACITY 8)
 (ACTION BW-PARCEL-HATCH-F)>

<OBJECT BW-HATCH-DISH (IN BW-COUNTER-SHELF) (DESC "shallow dish")
 (SYNONYM DISH SAUCER) (ADJECTIVE SHALLOW BRASS)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 10) (ACTION BW-HATCH-DISH-F)>

<OBJECT BW-TIN-HORSE (IN BW-PARCEL-HATCH) (DESC "tin horse")
 (SYNONYM HORSE TOY PONY) (ADJECTIVE TIN WHEELED BORROWED)
 (FLAGS TAKEBIT) (SIZE 2) (INTERACTIONS "GIVE:BW-TAVI") (ACTION BW-TIN-HORSE-F)>

<OBJECT BW-PARCEL-TRAY (IN BW-RETURN-TRAY) (DESC "return tray")
 (SYNONYM TRAY) (ADJECTIVE RETURN FELT)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT SEARCHBIT) (CAPACITY 12)
 (ACTION BW-PARCEL-TRAY-F)>

<OBJECT BW-PARCEL-SLIDER (IN BW-RETURN-TRAY) (DESC "wooden slider")
 (SYNONYM SLIDER BOARD) (ADJECTIVE WOODEN RETURN)
 (FLAGS NDESCBIT) (ACTION BW-PARCEL-SLIDER-F)>

<OBJECT BW-LOAN-ARROW (IN BW-LOAN-STAIRS) (DESC "painted arrow")
 (SYNONYM ARROW) (ADJECTIVE PAINTED BLUE)
 (FLAGS NDESCBIT READBIT) (ACTION BW-LOAN-ARROW-F)>

<OBJECT BW-CLAIM-CLIPS (IN BW-TAG-PASSAGE) (DESC "claim clips")
 (SYNONYM CLIPS NAMES TAGS) (ADJECTIVE CLAIM BRASS)
 (FLAGS NDESCBIT PLURALBIT READBIT) (ACTION BW-CLAIM-CLIPS-F)>

<OBJECT BW-TAVI (IN BW-SHORT-BENCH) (DESC "Tavi")
 (SYNONYM TAVI CHILD BOY) (ADJECTIVE WAITING)
 (FLAGS NDESCBIT ACTORBIT) (INTERACTIONS "GIVE:BW-TIN-HORSE") (ACTION BW-TAVI-F)>

<OBJECT BW-TAVI-BENCH (IN BW-SHORT-BENCH) (DESC "waiting bench")
 (SYNONYM BENCH SEAT) (ADJECTIVE WAITING SHORT)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 10) (ACTION BW-TAVI-BENCH-F)>
