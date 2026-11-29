;"Rooms and objects for Blackout at Meridian."

;"Dispatch, bridge and relay station."

<ROOM DISPATCH (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN DISTANT-TRAM) (ACTION DISPATCH-F)
 (DESC "Dispatch")
 (NORTH TO BRIDGE IF HERO-CLASS ELSE "Dispatch will not send an unregistered hero into the storm. Choose a profile first: Bulwark, Arc or Lens.")
 (OUT TO BRIDGE IF HERO-CLASS ELSE "Dispatch will not send an unregistered hero into the storm. Choose a profile first: Bulwark, Arc or Lens.")>

<ROOM BRIDGE (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR) (ACTION BRIDGE-F)
 (DESC "Meridian Bridge")
 (SOUTH TO DISPATCH)
 (EAST TO RELAY IF RESCUED ELSE "Not while the passengers are hanging over the river. Rescue them first.")
 (DOWN "The crew has the riverbank. The passengers need you up here.")
 (WEST TO MD-RIVER-STAIRS IF MD-RELAY ELSE "Ask the relay console to clear the river stairs first.")>

<ROOM RELAY (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR) (ACTION RELAY-F)
 (DESC "Relay Station")
 (WEST TO BRIDGE)
 (OUT TO BRIDGE)
 (UP TO MD-FEEDER-LANDING IF MD-CLEAR ELSE "The feeder stairs open after the Heights sends clearance.")>

<OBJECT VANGUARD (IN DISPATCH) (FLAGS NDESCBIT) (ACTION PROFILE-F)
 (DESC "Bulwark profile")
 (SYNONYM PROFILE BULWARK CARD)
 (ADJECTIVE BULWARK)>

<OBJECT ARC (IN DISPATCH) (FLAGS NDESCBIT) (ACTION PROFILE-F)
 (DESC "Arc profile")
 (SYNONYM PROFILE ARC CARD)
 (ADJECTIVE ARC)>

<OBJECT LENS (IN DISPATCH) (FLAGS NDESCBIT) (ACTION PROFILE-F)
 (DESC "Lens profile")
 (SYNONYM PROFILE LENS CARD)
 (ADJECTIVE LENS)>

<OBJECT DUTY-BOARD (IN DISPATCH) (FLAGS NDESCBIT) (ACTION DUTY-BOARD-F)
 (DESC "duty board")
 (SYNONYM BOARD)
 (ADJECTIVE DUTY)>

<OBJECT WINDOW (IN DISPATCH) (FLAGS NDESCBIT) (ACTION WINDOW-F)
 (DESC "window")
 (SYNONYM WINDOW GLASS)>

<OBJECT DOSSIER (FLAGS TAKEBIT READBIT) (ACTION SHEET-F)
 (DESC "character sheet")
 (SYNONYM SHEET DOSSIER)
 (ADJECTIVE CHARACTER)>

<OBJECT TRAM (IN BRIDGE) (FLAGS NDESCBIT) (ACTION TRAM-F)
 (DESC "tram")
 (SYNONYM TRAM CARRIAGE PASSENGERS PEOPLE)
 (ADJECTIVE FRONT)>

<OBJECT CREW (IN BRIDGE) (FLAGS NDESCBIT ACTORBIT) (ACTION CREW-F)
 (DESC "rescue crew")
 (SYNONYM CREW RESCUERS NET CHIEF)
 (ADJECTIVE RESCUE)>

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

<OBJECT DRONE (IN RELAY) (FLAGS NDESCBIT ACTORBIT) (ACTION DRONE-F)
 (DESC "guard drone")
 (SYNONYM DRONE EYE)
 (ADJECTIVE GUARD RED)>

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

;"Riverbank."

<ROOM MD-RIVER-STAIRS (IN ROOMS) (DESC "River Stairs") (FLAGS RLANDBIT ONBIT)
 (LDESC "Water carries a paper cup across the bottom step. Look at the flood gauge to see how high it has come. The bridge is east, the quay west and the floodgate yard north. Down, under the stairs, you can reach the tide arcade.")
 (EAST TO BRIDGE)
 (WEST TO MD-QUAY)
 (NORTH TO MD-FLOOD-YARD)
 (DOWN TO MD-X-TIDE-ARCADE)>

<ROOM MD-FLOOD-YARD (IN ROOMS) (DESC "Floodgate Yard") (FLAGS RLANDBIT ONBIT)
 (LDESC "The yard wheel is at shoulder height above the wash. The ferry landing is north beyond the platform, the pump store west and the stairs south.")
 (SOUTH TO MD-RIVER-STAIRS)
 (WEST TO MD-PUMP-STORE)
 (NORTH TO MD-FERRY-LANDING IF MD-PLATFORM ELSE "The platform is too low. Check the flood gauge and turn the yard wheel.")>

<ROOM MD-PUMP-STORE (IN ROOMS) (DESC "Pump Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "You are under the quay road. A pump chest sits where the ceiling is highest. Each passing surge makes it knock against the floor. The yard is east. The pump walk is south, beyond the maintenance gate.")
 (EAST TO MD-FLOOD-YARD)
 (SOUTH TO MD-X-PUMP-WALK IF MD-X-RIVER-OPEN ELSE "The red footbolt still holds the pump walk.")>

<ROOM MD-FERRY-LANDING (IN ROOMS) (DESC "Ferry Landing") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-FERRY-LOOK-F)
 (SOUTH TO MD-FLOOD-YARD IF MD-PLATFORM ELSE "The platform is still down. Return by the signal cabin and quay.")
 (WEST TO MD-SIGNAL-CABIN)>

<ROOM MD-SIGNAL-CABIN (IN ROOMS) (DESC "Signal Cabin") (FLAGS RLANDBIT ONBIT)
 (LDESC "The signal cabin faces two dark districts. Red and white tabs on the two levers spell CLINIC and MARKET. The ferry landing is east and the quay shelter south.")
 (EAST TO MD-FERRY-LANDING)
 (SOUTH TO MD-QUAY)>

<ROOM MD-QUAY (IN ROOMS) (DESC "Quay Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "Rain ticks on the roof of the quay shelter. A quay manifest is clipped up out of the spray. The cabin is north, the stairs east and the footway west.")
 (NORTH TO MD-SIGNAL-CABIN)
 (EAST TO MD-RIVER-STAIRS)
 (WEST TO MD-FOOTWAY)>

<ROOM MD-FOOTWAY (IN ROOMS) (DESC "Footway Arch") (FLAGS RLANDBIT ONBIT)
 (LDESC "The footway arch is just high enough to walk under. A detour board is propped where the paving starts to tilt. The shelter is east and the triage junction west. A stair goes down to a covered cut.")
 (EAST TO MD-QUAY)
 (WEST TO MD-TRIAGE)
 (DOWN TO MD-X-COVERED-CUT)>

<ROOM MD-TRIAGE (IN ROOMS) (DESC "Triage Junction") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-TRIAGE-LOOK-F)
 (EAST TO MD-FOOTWAY)
 (NORTH TO MD-AMBULANCE-BAY)
 (WEST TO MD-MARKET-ARCADE)
 (UP TO MD-HEIGHTS-STEPS IF MD-ROOFS ELSE "The Heights crew needs reports from the clinic and market roofs.")
 (SOUTH TO MD-X-JUNCTION-SHELTER IF MD-X-CIVIC-OPEN ELSE "The shelter bar is still down.")>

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

<OBJECT MD-DECKHAND (IN MD-FERRY-LANDING) (DESC "deckhand")
 (SYNONYM DECKHAND INEZ PASSENGER) (ADJECTIVE STRANDED FERRY)
 (FLAGS NDESCBIT) (ACTION MD-DECKHAND-F)>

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

;"City districts."

<ROOM MD-AMBULANCE-BAY (IN ROOMS) (DESC "Ambulance Bay") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-BAY-LOOK-F)
 (SOUTH TO MD-TRIAGE)
 (NORTH TO MD-RECEIVING-RAMP IF MD-RAMP ELSE "The receiving ramp is down. Try the intercom or the hand pump.")
 (EAST TO MD-X-RAIN-PORCH)>

<ROOM MD-RECEIVING-RAMP (IN ROOMS) (DESC "Receiving Ramp") (FLAGS RLANDBIT ONBIT)
 (LDESC "The receiving ramp is wide enough for two stretchers to pass. The ramp rail rattles whenever someone steps on it. The switch hall is north and the bay south.")
 (SOUTH TO MD-AMBULANCE-BAY)
 (NORTH TO MD-SWITCH-HALL)>

<ROOM MD-SWITCH-HALL (IN ROOMS) (DESC "Switch Hall") (FLAGS RLANDBIT ONBIT)
 (LDESC "Emergency light pools on a ward card pinned low on the wall. The linen store is west, the ward north and the receiving ramp south.")
 (SOUTH TO MD-RECEIVING-RAMP)
 (WEST TO MD-LINEN-STORE)
 (NORTH TO MD-CLINIC-WARD)>

<ROOM MD-LINEN-STORE (IN ROOMS) (DESC "Linen Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "You are where the clinic keeps its clean linen and emergency spares. A locked supply cabinet is raised clear of the floor. The switch hall is east.")
 (EAST TO MD-SWITCH-HALL)>

<ROOM MD-CLINIC-WARD (IN ROOMS) (DESC "Isolation Ward") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-WARD-LOOK-F)
 (SOUTH TO MD-SWITCH-HALL)
 (NORTH TO MD-CLINIC-STAIRS)>

<ROOM MD-CLINIC-STAIRS (IN ROOMS) (DESC "Clinic Roof Stairs") (FLAGS RLANDBIT ONBIT)
 (LDESC "The ward repeater is halfway up the stairs, where the old pulse of the ward bell could once reach it. The clinic roof is north and the ward south.")
 (SOUTH TO MD-CLINIC-WARD)
 (NORTH TO MD-CLINIC-ROOF)>

<ROOM MD-CLINIC-ROOF (IN ROOMS) (DESC "Clinic Roof") (FLAGS RLANDBIT ONBIT)
 (LDESC "The city drops away behind a roof plate bolted to the parapet. From here the market looks as close as the clinic's other wing. The stairs are south. The roof annex is west, beyond the crossing.")
 (SOUTH TO MD-CLINIC-STAIRS)
 (WEST TO MD-X-ROOF-ANNEX IF MD-X-CLINIC-OPEN ELSE "The roof slider still holds the crossing shut.")>

<ROOM MD-MARKET-ARCADE (IN ROOMS) (DESC "Market Arcade") (FLAGS RLANDBIT ONBIT)
 (LDESC "Each gust shakes water off the market roofs. A load board hangs near the doorway to the service court north. The junction is east. A flight runs up to the sign rail.")
 (EAST TO MD-TRIAGE)
 (NORTH TO MD-SERVICE-COURT)
 (UP TO MD-X-SIGN-RAIL)>

<ROOM MD-SERVICE-COURT (IN ROOMS) (DESC "Service Court") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-COURT-LOOK-F)
 (SOUTH TO MD-MARKET-ARCADE)
 (WEST TO MD-TOOL-STALL)
 (NORTH TO MD-STOCK-PASSAGE IF MD-CART ELSE "The cart blocks the passage. Pull its brake when the crew or a chock holds the load.")>

<ROOM MD-TOOL-STALL (IN ROOMS) (DESC "Tool Stall") (FLAGS RLANDBIT ONBIT)
 (LDESC "This stall used to sharpen garden tools. A wheel chock is in the one dry corner. The service court is east.")
 (EAST TO MD-SERVICE-COURT)>

<ROOM MD-STOCK-PASSAGE (IN ROOMS) (DESC "Stock Passage") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-STOCK-LOOK-F)
 (SOUTH TO MD-SERVICE-COURT)
 (NORTH TO MD-MARKET-HALL)>

<ROOM MD-MARKET-HALL (IN ROOMS) (DESC "Market Hall") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-MARKET-LOOK-F)
 (SOUTH TO MD-STOCK-PASSAGE)
 (WEST TO MD-COLD-STORE)
 (NORTH TO MD-MARKET-ROOF)>

<ROOM MD-COLD-STORE (IN ROOMS) (DESC "Cold Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ice has begun to soften in the corners. A battery locker gives off the faint warmth of a sleeping animal. The market hall is east. A cold gallery lies south, beyond the painted catch.")
 (EAST TO MD-MARKET-HALL)
 (SOUTH TO MD-X-COLD-GALLERY IF MD-X-MARKET-OPEN ELSE "The painted catch still holds the cold-store crossing.")>

<ROOM MD-MARKET-ROOF (IN ROOMS) (DESC "Market Roof") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is room to crouch behind the roof beacon. Across the junction the clinic roof is at the same height. The market hall is south.")
 (SOUTH TO MD-MARKET-HALL)>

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

<OBJECT MD-INSULATED-LINK (IN MD-SUPPLY-CABINET) (DESC "insulated link")
 (SYNONYM LINK CONNECTOR) (ADJECTIVE INSULATED CLINIC)
 (FLAGS TAKEBIT) (ACTION MD-INSULATED-LINK-F)>

<OBJECT MD-PATIENTS (IN MD-CLINIC-WARD) (DESC "clinic patients")
 (SYNONYM PATIENT PATIENTS PEOPLE) (ADJECTIVE CLINIC WARD)
 (FLAGS NDESCBIT) (ACTION MD-PATIENTS-F)>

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

<OBJECT MD-STALLHOLDERS (IN MD-MARKET-HALL) (DESC "stallholders")
 (SYNONYM STALLHOLDERS VENDORS PEOPLE) (ADJECTIVE MARKET)
 (FLAGS NDESCBIT) (ACTION MD-STALLHOLDERS-F)>

<OBJECT MD-RESCUE-BENCH (IN MD-MARKET-HALL) (DESC "rescue bench")
 (SYNONYM BENCH SEAT) (ADJECTIVE RESCUE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-RESCUE-BENCH-F)>

<OBJECT MD-BATTERY-LOCKER (IN MD-COLD-STORE) (DESC "battery locker")
 (SYNONYM LOCKER BOX) (ADJECTIVE BATTERY)
 (FLAGS NDESCBIT CONTBIT) (CAPACITY 6) (ACTION MD-BATTERY-LOCKER-F)>

<OBJECT MD-BUFFER-CELL (IN MD-BATTERY-LOCKER) (DESC "buffer cell")
 (SYNONYM CELL BATTERY) (ADJECTIVE BUFFER MARKET)
 (FLAGS TAKEBIT) (ACTION MD-BUFFER-CELL-F)>

<OBJECT MD-ROOF-BEACON (IN MD-MARKET-ROOF) (DESC "roof beacon")
 (SYNONYM BEACON LIGHT) (ADJECTIVE ROOF)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-ROOF-BEACON-F)>

;"Meridian Heights."

<ROOM MD-HEIGHTS-STEPS (IN ROOMS) (DESC "Heights Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "The Heights steps rise through the last breath of warmer air. A circuit ledger rests on a stand at the turn. The gallery is north and the junction down. A second flight leads up to the bell shelf.")
 (DOWN TO MD-TRIAGE)
 (NORTH TO MD-BOOSTER-GALLERY)
 (UP TO MD-X-BELL-SHELF)>

<ROOM MD-BOOSTER-GALLERY (IN ROOMS) (DESC "Booster Gallery") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-BOOSTER-LOOK-F)
 (SOUTH TO MD-HEIGHTS-STEPS)
 (NORTH TO MD-ACCUMULATOR)
 (EAST TO MD-LOOKOUT)>

<ROOM MD-ACCUMULATOR (IN ROOMS) (DESC "Accumulator Hall") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-ACCUMULATOR-LOOK-F)
 (SOUTH TO MD-BOOSTER-GALLERY)
 (NORTH TO MD-LOOKOUT)>

<ROOM MD-LOOKOUT (IN ROOMS) (DESC "Heights Lookout") (FLAGS RLANDBIT ONBIT)
 (LDESC "You can see the two roofs from this ledge, even through the rain. A crossover horn is fixed to the wall. The accumulator hall is south, the booster gallery west and the transfer house north.")
 (SOUTH TO MD-ACCUMULATOR)
 (WEST TO MD-BOOSTER-GALLERY)
 (NORTH TO MD-TRANSFER-HOUSE)>

<ROOM MD-TRANSFER-HOUSE (IN ROOMS) (DESC "Transfer House") (FLAGS RLANDBIT ONBIT)
 (LDESC "The transfer drum fills most of the transfer house. Before you touch it you can feel it vibrating through the floor. The lookout is south and the line walk east.")
 (SOUTH TO MD-LOOKOUT)
 (EAST TO MD-LINE-WALK)>

<ROOM MD-LINE-WALK (IN ROOMS) (DESC "Line Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The line walk hangs above the bridge approach. An inspection latch has a tab broad enough for a gloved hand. The transfer house is west and the feeder landing east. Above, a hatch leads to the counter landing.")
 (WEST TO MD-TRANSFER-HOUSE)
 (EAST TO MD-FEEDER-LANDING IF MD-LATCH ELSE "Lift the inspection latch after testing the transfer drum.")
 (UP TO MD-X-COUNTER-LANDING IF MD-X-HEIGHTS-OPEN ELSE "The gate dog still holds the line-walk shortcut shut.")>

<ROOM MD-FEEDER-LANDING (IN ROOMS) (DESC "Feeder Landing") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-FEEDER-LOOK-F)
 (WEST TO MD-LINE-WALK)
 (DOWN TO RELAY IF MD-CLEAR ELSE "Send your clearance on the feeder handset to open the relay steps.")>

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

;"River route."

<ROOM MD-X-TIDE-ARCADE (IN ROOMS)
 (DESC "Tide Arcade") (FLAGS RLANDBIT ONBIT)
 (LDESC "At the bottom of the stairs, arch bricks hold the last of the day's warmth. A chain ticks against a mooring bollard every time the river lifts. Paths lead east to Net Loft; north to Drowned Reading Room; up to the river stairs.")
 (EAST TO MD-X-NET-LOFT)
 (NORTH TO MD-X-DROWNED-READING-ROOM)
 (UP TO MD-RIVER-STAIRS)>

<OBJECT MD-X-BOLLARD (IN MD-X-TIDE-ARCADE) (DESC "mooring bollard")
 (SYNONYM BOLLARD POST) (ADJECTIVE MOORING)
 (FLAGS NDESCBIT) (ACTION MD-X-BOLLARD-F)>

<OBJECT MD-X-CHAIN (IN MD-X-TIDE-ARCADE) (DESC "mooring chain")
 (SYNONYM CHAIN LINKS) (ADJECTIVE MOORING)
 (FLAGS NDESCBIT) (ACTION MD-X-CHAIN-F)>

<ROOM MD-X-NET-LOFT (IN ROOMS)
 (DESC "Net Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "Nets dry badly in a room full of river air. Tonight the knot frame and a salt scoop are doing their best. Paths lead west to Tide Arcade; north to Eel Steps.")
 (WEST TO MD-X-TIDE-ARCADE)
 (NORTH TO MD-X-EEL-STEPS)>

<OBJECT MD-X-FRAME (IN MD-X-NET-LOFT) (DESC "knot frame")
 (SYNONYM FRAME RACK) (ADJECTIVE KNOT)
 (FLAGS NDESCBIT) (ACTION MD-X-FRAME-F)>

<OBJECT MD-X-SCOOP (IN MD-X-NET-LOFT) (DESC "salt scoop")
 (SYNONYM SCOOP LADLE) (ADJECTIVE SALT)
 (FLAGS NDESCBIT) (ACTION MD-X-SCOOP-F)>

<ROOM MD-X-DROWNED-READING-ROOM (IN ROOMS)
 (DESC "Drowned Reading Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The reading room used to lend books to people waiting for the ferry. Scratches on a tide slate show what the librarian keeps track of now. Paths lead south to Tide Arcade; east to Eel Steps; north to Ropewalk.")
 (SOUTH TO MD-X-TIDE-ARCADE)
 (EAST TO MD-X-EEL-STEPS)
 (NORTH TO MD-X-ROPEWALK)>

<OBJECT MD-X-SLATE (IN MD-X-DROWNED-READING-ROOM) (DESC "tide slate")
 (SYNONYM SLATE TABLET) (ADJECTIVE TIDE)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SLATE-F)>

<OBJECT MD-X-STAMP (IN MD-X-DROWNED-READING-ROOM) (DESC "return stamp")
 (SYNONYM STAMP DATER) (ADJECTIVE RETURN)
 (FLAGS TAKEBIT) (INTERACTIONS "PUT-ON:MD-X-TALLY")
 (ACTION MD-X-STAMP-F)>

<ROOM MD-X-EEL-STEPS (IN ROOMS)
 (DESC "Eel Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "Black water climbs the steps in little gulps. Someone bolted a depth pointer and an iron ladder to the wall. Paths lead south to Net Loft; west to Drowned Reading Room; north to Sluice Kitchen.")
 (SOUTH TO MD-X-NET-LOFT)
 (WEST TO MD-X-DROWNED-READING-ROOM)
 (NORTH TO MD-X-SLUICE-KITCHEN)>

<OBJECT MD-X-POINTER (IN MD-X-EEL-STEPS) (DESC "depth pointer")
 (SYNONYM POINTER NEEDLE) (ADJECTIVE DEPTH)
 (FLAGS NDESCBIT) (ACTION MD-X-POINTER-F)>

<OBJECT MD-X-LADDER (IN MD-X-EEL-STEPS) (DESC "iron ladder")
 (SYNONYM LADDER RUNGS) (ADJECTIVE IRON)
 (FLAGS NDESCBIT) (ACTION MD-X-LADDER-F)>

<ROOM MD-X-ROPEWALK (IN ROOMS)
 (DESC "Ropewalk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Twine lies in loose curls under a bobbin cradle. Rain blows in far enough to darken one end of a tar mat. Paths lead south to Drowned Reading Room; east to Sluice Kitchen; north to Marker Balcony.")
 (SOUTH TO MD-X-DROWNED-READING-ROOM)
 (EAST TO MD-X-SLUICE-KITCHEN)
 (NORTH TO MD-X-MARKER-BALCONY)>

<OBJECT MD-X-CRADLE (IN MD-X-ROPEWALK) (DESC "bobbin cradle")
 (SYNONYM CRADLE SPOOL) (ADJECTIVE BOBBIN)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-CRADLE-F)>

<OBJECT MD-X-MAT (IN MD-X-ROPEWALK) (DESC "tar mat")
 (SYNONYM MAT DOORMAT) (ADJECTIVE TAR)
 (FLAGS NDESCBIT) (ACTION MD-X-MAT-F)>

<ROOM MD-X-SLUICE-KITCHEN (IN ROOMS)
 (DESC "Sluice Kitchen") (FLAGS RLANDBIT ONBIT)
 (LDESC "The shift ate here before the rains. The tin kettle is still warm; a biscuit tin has been pushed away from the window. Paths lead south to Eel Steps; west to Ropewalk; north to Pump Walk.")
 (SOUTH TO MD-X-EEL-STEPS)
 (WEST TO MD-X-ROPEWALK)
 (NORTH TO MD-X-PUMP-WALK)>

<OBJECT MD-X-KETTLE (IN MD-X-SLUICE-KITCHEN) (DESC "tin kettle")
 (SYNONYM KETTLE TEAPOT) (ADJECTIVE TIN)
 (FLAGS NDESCBIT) (ACTION MD-X-KETTLE-F)>

<OBJECT MD-X-TIN (IN MD-X-SLUICE-KITCHEN) (DESC "biscuit tin")
 (SYNONYM TIN CANISTER) (ADJECTIVE BISCUIT)
 (FLAGS NDESCBIT CONTBIT DOORBIT) (ACTION MD-X-TIN-F)>

<ROOM MD-X-MARKER-BALCONY (IN ROOMS)
 (DESC "Marker Balcony") (FLAGS RLANDBIT ONBIT)
 (LDESC "A painted sight vane cuts a red line through the rain. Beneath it a low clapper hangs inside a wooden sounding box. Paths lead south to Ropewalk; east to Pump Walk.")
 (SOUTH TO MD-X-ROPEWALK)
 (EAST TO MD-X-PUMP-WALK)>

<OBJECT MD-X-VANE (IN MD-X-MARKER-BALCONY) (DESC "sight vane")
 (SYNONYM VANE FIN) (ADJECTIVE SIGHT)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-VANE-F)>

<OBJECT MD-X-CLAPPER (IN MD-X-MARKER-BALCONY) (DESC "wooden clapper")
 (SYNONYM CLAPPER KNOCKER) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (ACTION MD-X-CLAPPER-F)>

<ROOM MD-X-PUMP-WALK (IN ROOMS)
 (DESC "Pump Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The last span springs gently under your boots. A red footbolt secures the gate toward the pump store; a wicker basket hangs above the spray. Paths lead south to Sluice Kitchen; west to Marker Balcony. The crossing north leads back to the pump store when open.")
 (SOUTH TO MD-X-SLUICE-KITCHEN)
 (WEST TO MD-X-MARKER-BALCONY)
 (NORTH TO MD-PUMP-STORE IF MD-X-RIVER-OPEN ELSE "The red footbolt still holds the pump walk.")>

<OBJECT MD-X-FOOTBOLT (IN MD-X-PUMP-WALK) (DESC "red footbolt")
 (SYNONYM FOOTBOLT BOLT) (ADJECTIVE RED)
 (FLAGS NDESCBIT) (ACTION MD-X-FOOTBOLT-F)>

<OBJECT MD-X-BASKET (IN MD-X-PUMP-WALK) (DESC "wicker basket")
 (SYNONYM BASKET HAMPER) (ADJECTIVE WICKER)
 (FLAGS NDESCBIT) (ACTION MD-X-BASKET-F)>

;"Clinic route."

<ROOM MD-X-RAIN-PORCH (IN ROOMS)
 (DESC "Rain Porch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Boot marks lead under the porch instead of into the rain. A dosing bowl and a boot scraper have both caught more water than intended. Paths lead east to Night Pharmacy; north to Children's Hall; west to the ambulance bay.")
 (EAST TO MD-X-NIGHT-PHARMACY)
 (NORTH TO MD-X-CHILDRENS-HALL)
 (WEST TO MD-AMBULANCE-BAY)>

<OBJECT MD-X-BOWL (IN MD-X-RAIN-PORCH) (DESC "dosing bowl")
 (SYNONYM BOWL BASIN) (ADJECTIVE DOSING)
 (FLAGS NDESCBIT) (ACTION MD-X-BOWL-F)>

<OBJECT MD-X-SCRAPER (IN MD-X-RAIN-PORCH) (DESC "boot scraper")
 (SYNONYM SCRAPER GRATE) (ADJECTIVE BOOT)
 (FLAGS NDESCBIT) (ACTION MD-X-SCRAPER-F)>

<ROOM MD-X-NIGHT-PHARMACY (IN ROOMS)
 (DESC "Night Pharmacy") (FLAGS RLANDBIT ONBIT)
 (LDESC "The room behind the shutters is brighter than the street. A supply stamp sits beside a box of sealed orders. Paths lead west to Rain Porch; north to Toy Repair Room.")
 (WEST TO MD-X-RAIN-PORCH)
 (NORTH TO MD-X-TOY-REPAIR-ROOM)>

<OBJECT MD-X-PHARMSTAMP (IN MD-X-NIGHT-PHARMACY) (DESC "supply stamp")
 (SYNONYM STAMP SEAL) (ADJECTIVE SUPPLY)
 (FLAGS NDESCBIT) (ACTION MD-X-PHARMSTAMP-F)>

<OBJECT MD-X-ORDERS (IN MD-X-NIGHT-PHARMACY) (DESC "order box")
 (SYNONYM BOX CARTON) (ADJECTIVE ORDER)
 (FLAGS NDESCBIT READBIT CONTBIT DOORBIT) (ACTION MD-X-ORDERS-F)>

<ROOM MD-X-CHILDRENS-HALL (IN ROOMS)
 (DESC "Children's Hall") (FLAGS RLANDBIT ONBIT)
 (LDESC "Someone painted the height marks low enough for children to compare. A call button sits below the shortest mark. Paths lead south to Rain Porch; east to Toy Repair Room; north to Quiet Stair.")
 (SOUTH TO MD-X-RAIN-PORCH)
 (EAST TO MD-X-TOY-REPAIR-ROOM)
 (NORTH TO MD-X-QUIET-STAIR)>

<OBJECT MD-X-HEIGHTMARKS (IN MD-X-CHILDRENS-HALL) (DESC "height marks")
 (SYNONYM MARKS RULER) (ADJECTIVE HEIGHT)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-HEIGHTMARKS-F)>

<OBJECT MD-X-NURSEBUTTON (IN MD-X-CHILDRENS-HALL) (DESC "call button")
 (SYNONYM BUTTON BUZZER) (ADJECTIVE CALL)
 (FLAGS NDESCBIT) (ACTION MD-X-NURSEBUTTON-F)>

<ROOM MD-X-TOY-REPAIR-ROOM (IN ROOMS)
 (DESC "Toy Repair Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Broken playthings come here instead of the bin. A wooden tram and a spring tin stand side by side on a clean patch of bench. Paths lead south to Night Pharmacy; west to Children's Hall; north to Recovery Nook.")
 (SOUTH TO MD-X-NIGHT-PHARMACY)
 (WEST TO MD-X-CHILDRENS-HALL)
 (NORTH TO MD-X-RECOVERY-NOOK)>

<OBJECT MD-X-TOYTRAM (IN MD-X-TOY-REPAIR-ROOM) (DESC "wooden tram")
 (SYNONYM TRAM MODEL) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (ACTION MD-X-TOYTRAM-F)>

<OBJECT MD-X-SPRINGTIN (IN MD-X-TOY-REPAIR-ROOM) (DESC "spring tin")
 (SYNONYM TIN TUB) (ADJECTIVE SPRING)
 (FLAGS NDESCBIT CONTBIT DOORBIT) (ACTION MD-X-SPRINGTIN-F)>

<ROOM MD-X-QUIET-STAIR (IN ROOMS)
 (DESC "Quiet Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stair holds one long breath between the busy floors. An evacuation plan is fixed beneath a hooded lamp. Paths lead south to Children's Hall; east to Recovery Nook; north to Boiler Walk.")
 (SOUTH TO MD-X-CHILDRENS-HALL)
 (EAST TO MD-X-RECOVERY-NOOK)
 (NORTH TO MD-X-BOILER-WALK)>

<OBJECT MD-X-PLAN (IN MD-X-QUIET-STAIR) (DESC "evacuation plan")
 (SYNONYM PLAN DIAGRAM) (ADJECTIVE EVACUATION)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-PLAN-F)>

<OBJECT MD-X-HOOD (IN MD-X-QUIET-STAIR) (DESC "hooded lamp")
 (SYNONYM LAMP SHADE) (ADJECTIVE HOODED)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-HOOD-F)>

<ROOM MD-X-RECOVERY-NOOK (IN ROOMS)
 (DESC "Recovery Nook") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bedroll stand is almost empty. A humming mug sits beside it with the pleasant smell of something that is not disinfectant. Paths lead south to Toy Repair Room; west to Quiet Stair; north to Roof Annex.")
 (SOUTH TO MD-X-TOY-REPAIR-ROOM)
 (WEST TO MD-X-QUIET-STAIR)
 (NORTH TO MD-X-ROOF-ANNEX)>

<OBJECT MD-X-BEDROLL (IN MD-X-RECOVERY-NOOK) (DESC "bedroll stand")
 (SYNONYM STAND SHELF) (ADJECTIVE BEDROLL)
 (FLAGS NDESCBIT) (ACTION MD-X-BEDROLL-F)>

<OBJECT MD-X-HUMMINGMUG (IN MD-X-RECOVERY-NOOK) (DESC "humming mug")
 (SYNONYM MUG CUP) (ADJECTIVE HUMMING)
 (FLAGS NDESCBIT) (ACTION MD-X-HUMMINGMUG-F)>

<ROOM MD-X-BOILER-WALK (IN ROOMS)
 (DESC "Boiler Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hot bricks take the chill off the narrow walk. A spill gong and a pressure ribbon hang where anybody climbing the stairs can reach them. Paths lead south to Quiet Stair; east to Roof Annex.")
 (SOUTH TO MD-X-QUIET-STAIR)
 (EAST TO MD-X-ROOF-ANNEX)>

<OBJECT MD-X-GONG (IN MD-X-BOILER-WALK) (DESC "spill gong")
 (SYNONYM GONG DISC) (ADJECTIVE SPILL)
 (FLAGS NDESCBIT) (ACTION MD-X-GONG-F)>

<OBJECT MD-X-RIBBON (IN MD-X-BOILER-WALK) (DESC "pressure ribbon")
 (SYNONYM RIBBON STREAMER) (ADJECTIVE PRESSURE)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-RIBBON-F)>

<ROOM MD-X-ROOF-ANNEX (IN ROOMS)
 (DESC "Roof Annex") (FLAGS RLANDBIT ONBIT)
 (LDESC "The annex stands at the back of the roof where the wind is weakest. The roof slider and a folded stretcher wait by the crossing east. Paths lead south to Recovery Nook; west to Boiler Walk. The crossing east leads back to the clinic roof when open.")
 (SOUTH TO MD-X-RECOVERY-NOOK)
 (WEST TO MD-X-BOILER-WALK)
 (EAST TO MD-CLINIC-ROOF IF MD-X-CLINIC-OPEN ELSE "The roof slider still holds the crossing shut.")>

<OBJECT MD-X-SLIDER (IN MD-X-ROOF-ANNEX) (DESC "roof slider")
 (SYNONYM SLIDER SLIDE) (ADJECTIVE ROOF)
 (FLAGS NDESCBIT) (ACTION MD-X-SLIDER-F)>

<OBJECT MD-X-FOLDED (IN MD-X-ROOF-ANNEX) (DESC "folded stretcher")
 (SYNONYM STRETCHER LITTER) (ADJECTIVE FOLDED)
 (FLAGS NDESCBIT CONTBIT DOORBIT) (ACTION MD-X-FOLDED-F)>

;"Market route."

<ROOM MD-X-SIGN-RAIL (IN ROOMS)
 (DESC "Sign Rail") (FLAGS RLANDBIT ONBIT)
 (LDESC "A narrow rail runs above the arcade. The old price wheel and a shop sign still turn when the wind leans on them. Paths lead east to Dyer's Balcony; north to Invoice Bridge; down to the market arcade.")
 (EAST TO MD-X-DYERS-BALCONY)
 (NORTH TO MD-X-INVOICE-BRIDGE)
 (DOWN TO MD-MARKET-ARCADE)>

<OBJECT MD-X-PRICEWHEEL (IN MD-X-SIGN-RAIL) (DESC "price wheel")
 (SYNONYM WHEEL DIAL) (ADJECTIVE PRICE)
 (FLAGS NDESCBIT READBIT TURNBIT) (ACTION MD-X-PRICEWHEEL-F)>

<OBJECT MD-X-SHOPSIGN (IN MD-X-SIGN-RAIL) (DESC "painted sign")
 (SYNONYM SIGN SHINGLE) (ADJECTIVE PAINTED)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SHOPSIGN-F)>

<ROOM MD-X-DYERS-BALCONY (IN ROOMS)
 (DESC "Dyer's Balcony") (FLAGS RLANDBIT ONBIT)
 (LDESC "The balcony smells like wet wool. Two strips of different colors hang from a dye rack above a cork tray. Paths lead west to Sign Rail; north to Pigeon Eaves.")
 (WEST TO MD-X-SIGN-RAIL)
 (NORTH TO MD-X-PIGEON-EAVES)>

<OBJECT MD-X-DYERACK (IN MD-X-DYERS-BALCONY) (DESC "dye rack")
 (SYNONYM RACK RAILS) (ADJECTIVE DYE)
 (FLAGS NDESCBIT) (ACTION MD-X-DYERACK-F)>

<OBJECT MD-X-CORKTRAY (IN MD-X-DYERS-BALCONY) (DESC "cork tray")
 (SYNONYM TRAY PLATTER) (ADJECTIVE CORK)
 (FLAGS NDESCBIT) (ACTION MD-X-CORKTRAY-F)>

<ROOM MD-X-INVOICE-BRIDGE (IN ROOMS)
 (DESC "Invoice Bridge") (FLAGS RLANDBIT ONBIT)
 (LDESC "The counting loft used to make people walk its length to settle a bill. A carbon book is chained to a post. Paths lead south to Sign Rail; east to Pigeon Eaves; north to Packing Nursery.")
 (SOUTH TO MD-X-SIGN-RAIL)
 (EAST TO MD-X-PIGEON-EAVES)
 (NORTH TO MD-X-PACKING-NURSERY)>

<OBJECT MD-X-CARBONBOOK (IN MD-X-INVOICE-BRIDGE) (DESC "carbon book")
 (SYNONYM BOOK INVOICES) (ADJECTIVE CARBON)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-CARBONBOOK-F)>

<OBJECT MD-X-PAPERWEIGHT (IN MD-X-INVOICE-BRIDGE) (DESC "brass paperweight")
 (SYNONYM PAPERWEIGHT WEIGHT) (ADJECTIVE BRASS)
 (FLAGS TAKEBIT) (INTERACTIONS "PUT-ON:MD-X-CLOTH")
 (ACTION MD-X-PAPERWEIGHT-F)>

<ROOM MD-X-PIGEON-EAVES (IN ROOMS)
 (DESC "Pigeon Eaves") (FLAGS RLANDBIT ONBIT)
 (LDESC "The flue ledge has been claimed by birds. A bird bowl is braced against a funny little rain flute. Paths lead south to Dyer's Balcony; west to Invoice Bridge; north to Bakery Flue.")
 (SOUTH TO MD-X-DYERS-BALCONY)
 (WEST TO MD-X-INVOICE-BRIDGE)
 (NORTH TO MD-X-BAKERY-FLUE)>

<OBJECT MD-X-BIRDBOWL (IN MD-X-PIGEON-EAVES) (DESC "bird bowl")
 (SYNONYM BOWL DISH) (ADJECTIVE BIRD)
 (FLAGS NDESCBIT) (ACTION MD-X-BIRDBOWL-F)>

<OBJECT MD-X-FLUTE (IN MD-X-PIGEON-EAVES) (DESC "rain flute")
 (SYNONYM FLUTE PIPE) (ADJECTIVE RAIN)
 (FLAGS NDESCBIT) (ACTION MD-X-FLUTE-F)>

<ROOM MD-X-PACKING-NURSERY (IN ROOMS)
 (DESC "Packing Nursery") (FLAGS RLANDBIT ONBIT)
 (LDESC "Small crates lined with paper are stacked where the seedlings used to grow. A seed sieve and a twine reel still have the best light. Paths lead south to Invoice Bridge; east to Bakery Flue; north to Broker's Landing.")
 (SOUTH TO MD-X-INVOICE-BRIDGE)
 (EAST TO MD-X-BAKERY-FLUE)
 (NORTH TO MD-X-BROKERS-LANDING)>

<OBJECT MD-X-SIEVE (IN MD-X-PACKING-NURSERY) (DESC "seed sieve")
 (SYNONYM SIEVE SCREEN) (ADJECTIVE SEED)
 (FLAGS NDESCBIT) (ACTION MD-X-SIEVE-F)>

<OBJECT MD-X-REEL (IN MD-X-PACKING-NURSERY) (DESC "twine reel")
 (SYNONYM REEL ROLLER) (ADJECTIVE TWINE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-REEL-F)>

<ROOM MD-X-BAKERY-FLUE (IN ROOMS)
 (DESC "Bakery Flue") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bakery's old heat lingers up here. A cooling peel sticks out from beneath a brick timer. Paths lead south to Pigeon Eaves; west to Packing Nursery; north to Cold Gallery.")
 (SOUTH TO MD-X-PIGEON-EAVES)
 (WEST TO MD-X-PACKING-NURSERY)
 (NORTH TO MD-X-COLD-GALLERY)>

<OBJECT MD-X-PEEL (IN MD-X-BAKERY-FLUE) (DESC "cooling peel")
 (SYNONYM PEEL PADDLE) (ADJECTIVE COOLING)
 (FLAGS NDESCBIT) (ACTION MD-X-PEEL-F)>

<OBJECT MD-X-TIMER (IN MD-X-BAKERY-FLUE) (DESC "brick timer")
 (SYNONYM TIMER HOURGLASS) (ADJECTIVE BRICK)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-TIMER-F)>

<ROOM MD-X-BROKERS-LANDING (IN ROOMS)
 (DESC "Broker's Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two flights meet at the top of the counting loft. On this landing a whistle hangs over an empty fruit barrow. Paths lead south to Packing Nursery; east to Cold Gallery.")
 (SOUTH TO MD-X-PACKING-NURSERY)
 (EAST TO MD-X-COLD-GALLERY)>

<OBJECT MD-X-WHISTLE (IN MD-X-BROKERS-LANDING) (DESC "trade whistle")
 (SYNONYM WHISTLE PEA) (ADJECTIVE TRADE)
 (FLAGS NDESCBIT) (ACTION MD-X-WHISTLE-F)>

<OBJECT MD-X-BARROW (IN MD-X-BROKERS-LANDING) (DESC "fruit barrow")
 (SYNONYM BARROW TROLLEY) (ADJECTIVE FRUIT)
 (FLAGS NDESCBIT) (ACTION MD-X-BARROW-F)>

<ROOM MD-X-COLD-GALLERY (IN ROOMS)
 (DESC "Cold Gallery") (FLAGS RLANDBIT ONBIT)
 (LDESC "The cold gallery gets its name from the door, not the wind. A painted catch beside it is reachable above the stack of frost cloth. Paths lead south to Bakery Flue; west to Broker's Landing. The crossing north leads back to the cold store when open.")
 (SOUTH TO MD-X-BAKERY-FLUE)
 (WEST TO MD-X-BROKERS-LANDING)
 (NORTH TO MD-COLD-STORE IF MD-X-MARKET-OPEN ELSE "The painted catch still holds the cold-store crossing.")>

<OBJECT MD-X-COLDCATCH (IN MD-X-COLD-GALLERY) (DESC "painted catch")
 (SYNONYM CATCH HOOK) (ADJECTIVE PAINTED)
 (FLAGS NDESCBIT) (ACTION MD-X-COLDCATCH-F)>

<OBJECT MD-X-CLOTH (IN MD-X-COLD-GALLERY) (DESC "frost cloth")
 (SYNONYM CLOTH FABRIC) (ADJECTIVE FROST)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-X-CLOTH-F)>

;"Civic route."

<ROOM MD-X-COVERED-CUT (IN ROOMS)
 (DESC "Covered Cut") (FLAGS RLANDBIT ONBIT)
 (LDESC "An old road runs under the footway. A wall chart keeps it from looking abandoned, though the drip can beneath it does its best in the other direction. Paths lead east to Notice Vault; north to Listening Post; up to the footway.")
 (EAST TO MD-X-NOTICE-VAULT)
 (NORTH TO MD-X-LISTENING-POST)
 (UP TO MD-FOOTWAY)>

<OBJECT MD-X-WALLCHART (IN MD-X-COVERED-CUT) (DESC "wall chart")
 (SYNONYM CHART MAP) (ADJECTIVE WALL)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-WALLCHART-F)>

<OBJECT MD-X-DRIPCAN (IN MD-X-COVERED-CUT) (DESC "drip can")
 (SYNONYM CAN PAIL) (ADJECTIVE DRIP)
 (FLAGS NDESCBIT) (ACTION MD-X-DRIPCAN-F)>

<ROOM MD-X-NOTICE-VAULT (IN ROOMS)
 (DESC "Notice Vault") (FLAGS RLANDBIT ONBIT)
 (LDESC "Water has reached only the first brick inside the vault. A pledge board and a magnifier stand above the mark. Paths lead west to Covered Cut; north to Pocket Garden.")
 (WEST TO MD-X-COVERED-CUT)
 (NORTH TO MD-X-POCKET-GARDEN)>

<OBJECT MD-X-PLEDGE (IN MD-X-NOTICE-VAULT) (DESC "pledge board")
 (SYNONYM BOARD PLACARD) (ADJECTIVE PLEDGE)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-PLEDGE-F)>

<OBJECT MD-X-GLASS (IN MD-X-NOTICE-VAULT) (DESC "brass magnifier")
 (SYNONYM MAGNIFIER LENS) (ADJECTIVE BRASS)
 (FLAGS NDESCBIT) (ACTION MD-X-GLASS-F)>

<ROOM MD-X-LISTENING-POST (IN ROOMS)
 (DESC "Listening Post") (FLAGS RLANDBIT ONBIT)
 (LDESC "The steps curve under the neighboring road. An ear trumpet and a gauge drum are clamped to opposite walls. Paths lead south to Covered Cut; east to Pocket Garden; north to Tea Corner.")
 (SOUTH TO MD-X-COVERED-CUT)
 (EAST TO MD-X-POCKET-GARDEN)
 (NORTH TO MD-X-TEA-CORNER)>

<OBJECT MD-X-TRUMPET (IN MD-X-LISTENING-POST) (DESC "ear trumpet")
 (SYNONYM TRUMPET HORN) (ADJECTIVE EAR)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-TRUMPET-F)>

<OBJECT MD-X-GAUGEDRUM (IN MD-X-LISTENING-POST) (DESC "gauge drum")
 (SYNONYM DRUM ROLLER) (ADJECTIVE GAUGE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-GAUGEDRUM-F)>

<ROOM MD-X-POCKET-GARDEN (IN ROOMS)
 (DESC "Pocket Garden") (FLAGS RLANDBIT ONBIT)
 (LDESC "Under a rectangle of sky, rain has found a small garden. The stone planter almost hides the colors on a pottery pinwheel. Paths lead south to Notice Vault; west to Listening Post; north to Coat Ramp.")
 (SOUTH TO MD-X-NOTICE-VAULT)
 (WEST TO MD-X-LISTENING-POST)
 (NORTH TO MD-X-COAT-RAMP)>

<OBJECT MD-X-PLANTER (IN MD-X-POCKET-GARDEN) (DESC "stone planter")
 (SYNONYM PLANTER POT) (ADJECTIVE STONE)
 (FLAGS NDESCBIT) (ACTION MD-X-PLANTER-F)>

<OBJECT MD-X-PINWHEEL (IN MD-X-POCKET-GARDEN) (DESC "pottery pinwheel")
 (SYNONYM PINWHEEL SPINNER) (ADJECTIVE POTTERY)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-PINWHEEL-F)>

<ROOM MD-X-TEA-CORNER (IN ROOMS)
 (DESC "Tea Corner") (FLAGS RLANDBIT ONBIT)
 (LDESC "A dry window alcove makes a passable tea stand. A thermos and a chalk cup are set out for anyone coming off the wet route. Paths lead south to Listening Post; east to Coat Ramp; north to Junction Shelter.")
 (SOUTH TO MD-X-LISTENING-POST)
 (EAST TO MD-X-COAT-RAMP)
 (NORTH TO MD-X-JUNCTION-SHELTER)>

<OBJECT MD-X-THERMOS (IN MD-X-TEA-CORNER) (DESC "tea thermos")
 (SYNONYM THERMOS FLASK) (ADJECTIVE TEA)
 (FLAGS NDESCBIT CONTBIT DOORBIT) (ACTION MD-X-THERMOS-F)>

<OBJECT MD-X-CUP (IN MD-X-TEA-CORNER) (DESC "chalk cup")
 (SYNONYM CUP HOLDER) (ADJECTIVE CHALK)
 (FLAGS NDESCBIT) (ACTION MD-X-CUP-F)>

<ROOM MD-X-COAT-RAMP (IN ROOMS)
 (DESC "Coat Ramp") (FLAGS RLANDBIT ONBIT)
 (LDESC "Coats hang where the ramp draws a little warm air. A tag rail and a drip rug keep things in order, more or less. Paths lead south to Pocket Garden; west to Tea Corner.")
 (SOUTH TO MD-X-POCKET-GARDEN)
 (WEST TO MD-X-TEA-CORNER)>

<OBJECT MD-X-TAGS (IN MD-X-COAT-RAMP) (DESC "tag rail")
 (SYNONYM RAIL TICKETS) (ADJECTIVE TAG)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-TAGS-F)>

<OBJECT MD-X-RUG (IN MD-X-COAT-RAMP) (DESC "drip rug")
 (SYNONYM RUG RUNNER) (ADJECTIVE DRIP)
 (FLAGS NDESCBIT) (ACTION MD-X-RUG-F)>

<ROOM MD-X-JUNCTION-SHELTER (IN ROOMS)
 (DESC "Junction Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "The exit bar here is painted yellow, a useful color in the dark. A tally tray stands underneath to catch people's arrival slips. Paths lead south to Tea Corner. The crossing north leads back to the triage when open.")
 (SOUTH TO MD-X-TEA-CORNER)
 (NORTH TO MD-TRIAGE IF MD-X-CIVIC-OPEN ELSE "The shelter bar is still down.")>

<OBJECT MD-X-SHELTERBAR (IN MD-X-JUNCTION-SHELTER) (DESC "shelter bar")
 (SYNONYM BAR LEVER) (ADJECTIVE SHELTER)
 (FLAGS NDESCBIT) (ACTION MD-X-SHELTERBAR-F)>

<OBJECT MD-X-TALLY (IN MD-X-JUNCTION-SHELTER) (DESC "tally tray")
 (SYNONYM TRAY) (ADJECTIVE TALLY)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-X-TALLY-F)>

;"Heights route."

<ROOM MD-X-BELL-SHELF (IN ROOMS)
 (DESC "Bell Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "The Heights used to rely on sound to carry a warning downhill. Here a peg bell and a baffle fit closely under a roof too low for any crew to stand. Paths lead east to Survey Loft; north to Insulator Maze; down to the heights steps.")
 (EAST TO MD-X-SURVEY-LOFT)
 (NORTH TO MD-X-INSULATOR-MAZE)
 (DOWN TO MD-HEIGHTS-STEPS)>

<OBJECT MD-X-PEGBELL (IN MD-X-BELL-SHELF) (DESC "peg bell")
 (SYNONYM BELL CHIME) (ADJECTIVE PEG)
 (FLAGS NDESCBIT) (ACTION MD-X-PEGBELL-F)>

<OBJECT MD-X-BAFFLE (IN MD-X-BELL-SHELF) (DESC "felt baffle")
 (SYNONYM BAFFLE PAD) (ADJECTIVE FELT)
 (FLAGS NDESCBIT) (ACTION MD-X-BAFFLE-F)>

<ROOM MD-X-SURVEY-LOFT (IN ROOMS)
 (DESC "Survey Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "Old stepladders stand in the rafters. A wind prism and a typeset survey tablet sit at the only window that will open. Paths lead west to Bell Shelf; north to Watch Alcove.")
 (WEST TO MD-X-BELL-SHELF)
 (NORTH TO MD-X-WATCH-ALCOVE)>

<OBJECT MD-X-SURVEYTAB (IN MD-X-SURVEY-LOFT) (DESC "survey tablet")
 (SYNONYM TABLET) (ADJECTIVE SURVEY)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SURVEYTAB-F)>

<OBJECT MD-X-PRISM (IN MD-X-SURVEY-LOFT) (DESC "wind prism")
 (SYNONYM PRISM CRYSTAL) (ADJECTIVE WIND)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-PRISM-F)>

<ROOM MD-X-INSULATOR-MAZE (IN ROOMS)
 (DESC "Insulator Maze") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is not much of a maze now. The ceramic comb and spark jar are the only things left in their original places. Paths lead south to Bell Shelf; east to Watch Alcove; north to Lightning Cloister.")
 (SOUTH TO MD-X-BELL-SHELF)
 (EAST TO MD-X-WATCH-ALCOVE)
 (NORTH TO MD-X-LIGHTNING-CLOISTER)>

<OBJECT MD-X-COMB (IN MD-X-INSULATOR-MAZE) (DESC "ceramic comb")
 (SYNONYM COMB TEETH) (ADJECTIVE CERAMIC)
 (FLAGS NDESCBIT) (ACTION MD-X-COMB-F)>

<OBJECT MD-X-SPARKJAR (IN MD-X-INSULATOR-MAZE) (DESC "spark jar")
 (SYNONYM JAR GLOBE) (ADJECTIVE SPARK)
 (FLAGS NDESCBIT) (ACTION MD-X-SPARKJAR-F)>

<ROOM MD-X-WATCH-ALCOVE (IN ROOMS)
 (DESC "Watch Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "The watch alcove is deep enough to shelter two people in a squall. A rain chronometer hangs above an upside-down signal cup. Paths lead south to Survey Loft; west to Insulator Maze; north to Siren Landing.")
 (SOUTH TO MD-X-SURVEY-LOFT)
 (WEST TO MD-X-INSULATOR-MAZE)
 (NORTH TO MD-X-SIREN-LANDING)>

<OBJECT MD-X-CHRONOMETER (IN MD-X-WATCH-ALCOVE) (DESC "rain chronometer")
 (SYNONYM CHRONOMETER CLOCK) (ADJECTIVE RAIN)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-CHRONOMETER-F)>

<OBJECT MD-X-SIGNALCUP (IN MD-X-WATCH-ALCOVE) (DESC "signal cup")
 (SYNONYM CUP GOBLET) (ADJECTIVE SIGNAL)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-SIGNALCUP-F)>

<ROOM MD-X-LIGHTNING-CLOISTER (IN ROOMS)
 (DESC "Lightning Cloister") (FLAGS RLANDBIT ONBIT)
 (LDESC "A walkway curves deep under the Heights roof. A crack monitor stands inside an old thunder shield. Paths lead south to Insulator Maze; east to Siren Landing; north to Counter Landing.")
 (SOUTH TO MD-X-INSULATOR-MAZE)
 (EAST TO MD-X-SIREN-LANDING)
 (NORTH TO MD-X-COUNTER-LANDING)>

<OBJECT MD-X-MONITOR (IN MD-X-LIGHTNING-CLOISTER) (DESC "crack monitor")
 (SYNONYM MONITOR STRIP) (ADJECTIVE CRACK)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-MONITOR-F)>

<OBJECT MD-X-SHIELD (IN MD-X-LIGHTNING-CLOISTER) (DESC "thunder shield")
 (SYNONYM SHIELD HOOD) (ADJECTIVE THUNDER)
 (FLAGS NDESCBIT) (ACTION MD-X-SHIELD-F)>

<ROOM MD-X-SIREN-LANDING (IN ROOMS)
 (DESC "Siren Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "On the landing, reflections from two roofs cross each other. The watch uses a shutter flag and a tuning reed to tell which is which. Paths lead south to Watch Alcove; west to Lightning Cloister.")
 (SOUTH TO MD-X-WATCH-ALCOVE)
 (WEST TO MD-X-LIGHTNING-CLOISTER)>

<OBJECT MD-X-SHUTTERFLAG (IN MD-X-SIREN-LANDING) (DESC "shutter flag")
 (SYNONYM FLAG) (ADJECTIVE SHUTTER)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SHUTTERFLAG-F)>

<OBJECT MD-X-REED (IN MD-X-SIREN-LANDING) (DESC "tuning reed")
 (SYNONYM REED) (ADJECTIVE TUNING)
 (FLAGS NDESCBIT) (ACTION MD-X-REED-F)>

<ROOM MD-X-COUNTER-LANDING (IN ROOMS)
 (DESC "Counter Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "This landing shares a wall with the line walk. A gate dog holds its shortcut closed; a spare capstan is stowed where it cannot move. Paths lead south to Lightning Cloister. The crossing down leads back to the line walk when open.")
 (SOUTH TO MD-X-LIGHTNING-CLOISTER)
 (DOWN TO MD-LINE-WALK IF MD-X-HEIGHTS-OPEN ELSE "The gate dog still holds the line-walk shortcut shut.")>

<OBJECT MD-X-DOG (IN MD-X-COUNTER-LANDING) (DESC "gate dog")
 (SYNONYM DOG PAWL) (ADJECTIVE GATE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-DOG-F)>

<OBJECT MD-X-CAPSTAN (IN MD-X-COUNTER-LANDING) (DESC "spare capstan")
 (SYNONYM CAPSTAN WINCH) (ADJECTIVE SPARE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-CAPSTAN-F)>
