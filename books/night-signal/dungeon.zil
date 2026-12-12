<ROOM GATEHOUSE (DESC "Gatehouse") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "The footbridge heads north, the store is west, and the station yard is east.")
	(NORTH TO BRIDGE) (WEST TO STORE) (EAST TO YARD) (ACTION GATEHOUSE-F)>

<ROOM STORE (DESC "Tool Store") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "A square imprint marks the shelf where the sluice parts are kept. The gatehouse is east. A path runs north along the wall.")
	(EAST TO GATEHOUSE) (NORTH TO WALL)>

<ROOM WALL (DESC "Wall Path") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Water laps at the stones below the wall. The store is south and a gap in the railing leads east to the footbridge.")
	(SOUTH TO STORE) (EAST TO BRIDGE)>

<ROOM BRIDGE (DESC "Footbridge") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "The footbridge spans the flooded road. The lookout is north and the gatehouse is south. A gap in the west rail leads to the wall path.")
	(NORTH TO LOOKOUT) (SOUTH TO GATEHOUSE) (WEST TO WALL)>

<ROOM LOOKOUT (DESC "Lookout") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Bus headlights glint on the valley road. The footbridge runs south. The station catwalk runs east.")
	(SOUTH TO BRIDGE) (EAST TO MAST IF CROSSING-OPEN ELSE "The gap is wider than a stride. A plank is hinged on the station side.") (GLOBAL BOARD) (ACTION LOOKOUT-F)>

<ROOM YARD (DESC "Station Yard") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "A tide mark runs across the station wall. The workshop is north, the loading bay is east, and the gatehouse is west.")
	(NORTH TO WORKSHOP) (EAST TO LOADING) (WEST TO GATEHOUSE)>

<ROOM WORKSHOP (DESC "Workshop") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "The workshop benches stand above the high-water mark. A door east leads to the battery room, the stairwell is north, and the yard is south.")
	(EAST TO BATTERY) (NORTH TO STAIR) (SOUTH TO YARD)>

<ROOM BATTERY (DESC "Battery Room") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "A charge meter still ticks. The power failed somewhere past this room. The workshop is west and a service door leads south to the loading bay.")
	(WEST TO WORKSHOP) (SOUTH TO LOADING)>

<ROOM LOADING (DESC "Loading Bay") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Water drips off the edge of the loading bay. A ladder drops to the drain landing. The yard is west and the battery room is north.")
	(WEST TO YARD) (NORTH TO BATTERY) (DOWN TO LANDING)>

<ROOM STAIR (DESC "Stairwell") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "The wooden stairs drum under your feet. They go up to the upper hall and down to the pump room. The workshop is south and the control room is east.")
	(UP TO HALL) (DOWN TO PUMP) (SOUTH TO WORKSHOP) (EAST TO CONTROL)>

<ROOM LANDING (DESC "Drain Landing") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "You stand on a ledge above a culvert. The ladder climbs to the loading bay. The pump room is west and the culvert is south.")
	(UP TO LOADING) (WEST TO PUMP) (SOUTH TO CULVERT) (ACTION DRAIN-LANDING-F) (DOWN TO SLUICE IF GRILLE IS OPEN ELSE "The inspection grille blocks the shaft.")>

<ROOM CULVERT (DESC "Culvert") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "You can walk upright along a ledge over the water. North takes you to the drain landing. The ledge bends west to the sluice.")
	(NORTH TO LANDING) (WEST TO SLUICE)>

<ROOM SLUICE (DESC "Sluice") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "A drain gate sits below a square socket. A ledge leads east into the culvert. The pump room is north. A shaft leads up to the drain landing.")
	(EAST TO CULVERT) (NORTH TO PUMP) (UP TO LANDING IF GRILLE IS OPEN ELSE "The inspection grille blocks the shaft.") (GLOBAL GRILLE)>

<ROOM PUMP (DESC "Pump Room") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "The cable vault is west. The drain landing lies east, the sluice is south, and stairs climb to the stairwell.")
	(WEST TO VAULT IF VAULT-DRAINED ELSE "Water covers the cable vault steps.") (EAST TO LANDING) (SOUTH TO SLUICE) (UP TO STAIR) (ACTION PUMP-F)>

<ROOM VAULT (DESC "Cable Vault") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Wet lines cross the cable racks. The floor is clear now. You can climb to the control room or go east to the pump room.")
	(UP TO CONTROL) (EAST TO PUMP)>

<ROOM CONTROL (DESC "Control Room") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "A service panel stands by the relay door to the east. The studio is north, the stairwell is west, and the service steps go down to the cable vault.")
	(EAST TO RELAY) (NORTH TO STUDIO) (WEST TO STAIR) (DOWN TO VAULT IF VAULT-DRAINED ELSE "Water covers the cable vault steps.")>

<ROOM STUDIO (DESC "Studio") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Mina holds a pencil over the valley map. The control room is south, and a door east opens onto the upper hall.")
	(SOUTH TO CONTROL) (EAST TO HALL)>

<ROOM HALL (DESC "Upper Hall") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Wind rattles the door to the mast walk in the east. The studio is west and the stairs lead back down.")
	(EAST TO MAST) (WEST TO STUDIO) (DOWN TO STAIR)>

<ROOM MAST (DESC "Mast Walk") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "The hall is west and the relay room is east. The lookout lies across the gap to the south.")
	(WEST TO HALL) (EAST TO RELAY) (SOUTH TO LOOKOUT IF CROSSING-OPEN ELSE "The gap is wider than a stride. A plank is hinged on the station side.") (ACTION MAST-F)>

<ROOM RELAY (DESC "Relay Room") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "A coil socket faces the aerial feed. The control room is west. The door north goes out onto the mast walk.")
	(WEST TO CONTROL) (NORTH TO MAST)>

<OBJECT CRANK (IN STORE) (DESC "crank")
	(SYNONYM CRANK HANDLE) (ADJECTIVE SQUARE IRON) (FLAGS TAKEBIT TURNBIT)
	(FDESC "An iron crank has a square end polished flat.") (ACTION CRANK-F)>

<OBJECT CHARGE-METER (IN BATTERY) (DESC "charge meter")
	(SYNONYM METER GAUGE) (ADJECTIVE CHARGE) (FLAGS NDESCBIT) (ACTION METER-F)>

<OBJECT FUSE (IN BATTERY) (DESC "fuse")
	(SYNONYM FUSE) (ADJECTIVE SPARE CERAMIC) (FLAGS TAKEBIT)
	(FDESC "A spare ceramic fuse lies beside the charge meter.")>

<OBJECT TETHER (IN WORKSHOP) (DESC "rope")
	(SYNONYM ROPE LINE TETHER) (ADJECTIVE BRAIDED LONG) (FLAGS TAKEBIT)
	(FDESC "A braided rope has a loop sewn into one end.") (ACTION TETHER-F)>

<OBJECT COIL (IN VAULT) (DESC "coil")
	(SYNONYM COIL) (ADJECTIVE COPPER DRY) (FLAGS TAKEBIT)
	(FDESC "A dry copper coil rests on the highest rack.")>

<OBJECT RADIO (IN GATEHOUSE) (DESC "radio")
	(SYNONYM RADIO) (ADJECTIVE DEAD GATE)
	(FDESC "The radio's speaker gives three soft knocks.") (ACTION RADIO-F)>

<OBJECT RECEIVER (IN LOOKOUT) (DESC "receiver")
	(SYNONYM RECEIVER RADIO) (ADJECTIVE BATTERY)
	(FDESC "A battery receiver picks up the road crew.") (ACTION RECEIVER-F)>

<OBJECT SOCKET (IN SLUICE) (DESC "square socket")
	(SYNONYM SOCKET SLUICE GATE) (ADJECTIVE SQUARE DRAIN) (FLAGS CONTBIT OPENBIT NDESCBIT TURNBIT) (ACTION SOCKET-F)>

<OBJECT PANEL (IN CONTROL) (DESC "service panel")
	(SYNONYM PANEL HOLDER) (ADJECTIVE SERVICE FUSE) (FLAGS CONTBIT OPENBIT NDESCBIT) (ACTION PANEL-F)>

<OBJECT RACK (IN RELAY) (DESC "coil socket")
	(SYNONYM SOCKET RACK) (ADJECTIVE COIL RELAY) (FLAGS CONTBIT OPENBIT NDESCBIT) (ACTION RACK-F)>

<OBJECT AERIAL (IN MAST) (DESC "antenna")
	(SYNONYM ANTENNA AERIAL) (ADJECTIVE SAGGING) (FLAGS NDESCBIT) (ACTION AERIAL-F)>

<OBJECT BOARD (IN MAST) (DESC "plank")
	(SYNONYM PLANK BOARD) (ADJECTIVE BRIDGE LONG)
	(FLAGS NDESCBIT) (ACTION BOARD-F)>

<OBJECT SIREN (IN STUDIO) (DESC "siren button")
	(SYNONYM SIREN BUTTON) (ADJECTIVE SIREN)
	(FDESC "A recessed siren button has three raised dots.") (ACTION SIREN-F)>

<OBJECT MIC (IN STUDIO) (DESC "microphone")
	(SYNONYM MIC MICROPHONE) (ADJECTIVE LIVE STUDIO)
	(FDESC "A microphone has a spring-loaded talk switch.") (ACTION MIC-F)>

<OBJECT MINA (IN STUDIO) (DESC "Mina")
	(SYNONYM MINA) (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (ACTION MINA-F)>

<OBJECT SPANNER (IN WORKSHOP) (DESC "flat spanner")
	(SYNONYM SPANNER WRENCH) (ADJECTIVE FLAT RING)
	(FLAGS TAKEBIT TOOLBIT) (FDESC "A flat spanner rests in a groove on the bench.") (ACTION SPANNER-F)>

<OBJECT GRILLE (IN LANDING) (DESC "inspection grille")
	(SYNONYM GRILLE GRILL GRATE HATCH) (ADJECTIVE INSPECTION STEEL)
	(FLAGS DOORBIT NDESCBIT) (ACTION GRILLE-F)>

<OBJECT LAMP-CELL (IN BATTERY) (DESC "dry cell")
	(SYNONYM CELL BATTERY) (ADJECTIVE DRY SPARE)
	(FLAGS TAKEBIT) (FDESC "A dry cell lies in a ring of chalk.") (ACTION LAMP-CELL-F)>

<OBJECT SIGNAL-LAMP (IN STORE) (DESC "handlamp")
	(SYNONYM HANDLAMP LAMP FLASHLIGHT TORCH) (ADJECTIVE SIGNAL HAND)
	(FLAGS TAKEBIT CONTBIT OPENBIT LIGHTBIT) (FDESC "A handlamp with a hooded lens hangs from a peg.") (ACTION SIGNAL-LAMP-F)>

<OBJECT SIGNAL-CARD (IN BRIDGE) (DESC "signal card")
	(SYNONYM CARD NOTICE) (ADJECTIVE SIGNAL WAXED)
	(FLAGS TAKEBIT READBIT) (FDESC "A waxed signal card is caught on the railing.") (ACTION SIGNAL-CARD-F)>

<OBJECT WEDGE (IN WALL) (DESC "wooden wedge")
	(SYNONYM WEDGE CHOCK) (ADJECTIVE WOOD WOODEN)
	(FLAGS TAKEBIT) (FDESC "A wooden wedge has fallen from the wall rail.") (ACTION WEDGE-F)>

<OBJECT OILCAN (IN PUMP) (DESC "oilcan")
	(SYNONYM OILCAN CAN OILER) (ADJECTIVE OIL NARROW)
	(FLAGS TAKEBIT) (FDESC "A dented oilcan has a spout narrow enough for seams.") (ACTION OILCAN-F)>

<OBJECT HEADSET (IN RELAY) (DESC "headset")
	(SYNONYM HEADSET HEADPHONES) (ADJECTIVE MONITOR PADDED)
	(FLAGS TAKEBIT) (FDESC "A padded headset hangs beside the relay monitor.") (ACTION HEADSET-F)>

<OBJECT VALLEY-MAP (IN STUDIO) (DESC "valley map")
    (SYNONYM MAP ROAD TURNOUT BEND) (ADJECTIVE VALLEY GRAVEL)
    (FLAGS READBIT NDESCBIT) (ACTION VALLEY-MAP-F)>
