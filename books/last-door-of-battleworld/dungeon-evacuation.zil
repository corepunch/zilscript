;"The original evacuation districts and the new Worldship route."

<ROOM BWX-DISPATCH-YARD
 (IN ROOMS) (DESC "Dispatch Yard") (FLAGS RLANDBIT ONBIT)
 (LDESC "An old bus stop stands in a yard of broken paving. The passenger board has a column for anyone who needs a hand. The cistern is north and the repair shop south.")
 (NORTH TO BWX-RAIN-CISTERN) (SOUTH TO WORKSHOP)>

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
 (LDESC "A family board stands where four pieces of roadway meet. Someone has rubbed out the word STRANGERS. The village is south, the ridge path north, and the canal path east. The signal determines which path the dispatch crew can reach.")
 (SOUTH TO VILLAGE) (NORTH PER BW-RIDGE-PATH) (EAST PER BW-CANAL-PATH)>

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
