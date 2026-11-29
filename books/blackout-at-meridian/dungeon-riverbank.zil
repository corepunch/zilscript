;"District locations and their parser nouns."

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
