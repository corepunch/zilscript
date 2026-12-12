<ROOM PROFILE-DESK (IN ROOMS) (DESC "Case file") (FLAGS RLANDBIT ONBIT) (ACTION PROFILE-DESK-F)>

<OBJECT CARD-DOCTOR (IN PROFILE-DESK) (DESC "doctor") (SYNONYM DOCTOR) (FLAGS NDESCBIT) (ACTION CHOOSE-F)>

<OBJECT CARD-REPORTER (IN PROFILE-DESK) (DESC "reporter") (SYNONYM REPORTER) (FLAGS NDESCBIT) (ACTION CHOOSE-F)>

<OBJECT CARD-MECHANIC (IN PROFILE-DESK) (DESC "mechanic") (SYNONYM MECHANIC) (FLAGS NDESCBIT) (ACTION CHOOSE-F)>

<ROOM PUMP-ROOM
 (SOUTH TO WT-SWITCH-BAY) (IN ROOMS) (DESC "Pumping station") (FLAGS RLANDBIT ONBIT)
  (EAST TO PUMP-LANDING) (ACTION PUMP-ROOM-F)>

<ROOM PUMP-LANDING
 (DOWN TO WT-SURVEY-LANDING)
 (UP TO WT-SIGNAL-SHELTER) (IN ROOMS) (DESC "Landing") (FLAGS RLANDBIT ONBIT)
  (WEST TO PUMP-ROOM) (ACTION LANDING-F)>

<OBJECT TAPE (IN PUMP-ROOM) (DESC "tape") (SYNONYM TAPE RECORDER RECORDING) (FLAGS NDESCBIT) (ACTION TAPE-F)>

<OBJECT TRACK (IN PUMP-ROOM) (DESC "second track") (SYNONYM TRACK) (ADJECTIVE SECOND)
 (FLAGS NDESCBIT) (ACTION TRACK-F)>

<OBJECT RELAY-BOX (IN PUMP-ROOM) (DESC "relay cover") (SYNONYM COVER) (ADJECTIVE RELAY)
 (FLAGS NDESCBIT TOUCHBIT) (ACTION COVER-F)>

<OBJECT TELEPHONE (IN PUMP-LANDING) (DESC "telephone") (SYNONYM TELEPHONE PHONE) (FLAGS NDESCBIT) (ACTION PHONE-F)>

; End of the room and object declarations.

; === Playable expansion districts ===

; === SWITCHBOARDS ===

<ROOM WT-SWITCH-BAY
 (IN ROOMS) (DESC "Switch Bay") (FLAGS RLANDBIT ONBIT)
 (LDESC "A white porcelain backboard hangs where the fresh cable ends. The Meter Bank is to the south. The Pumping station is to the north.")
 (SOUTH TO WT-METER-BANK)
 (NORTH TO PUMP-ROOM)>

<OBJECT WT-SWITCH-BAY-PROP
 (IN WT-SWITCH-BAY) (DESC "wiring chart") (SYNONYM CHART BACKBOARD) (ADJECTIVE WIRING WHITE PORCELAIN)
 (FLAGS NDESCBIT READBIT) (ACTION WT-SWITCH-BAY-PROP-F)>

<ROOM WT-METER-BANK
 (IN ROOMS) (DESC "Meter Bank") (FLAGS RLANDBIT ONBIT)
 (LDESC "One meter stands a little proud of a row of square holes. The Fuse Room is to the east, with the Switch Bay to the north.")
 (EAST TO WT-FUSE-ROOM)
 (NORTH TO WT-SWITCH-BAY)>

<OBJECT WT-METER-BANK-PROP
 (IN WT-METER-BANK) (DESC "spare meter") (SYNONYM METER METERS NEEDLE) (ADJECTIVE SPARE WHITE)
 (FLAGS NDESCBIT) (ACTION WT-METER-BANK-PROP-F)>

<ROOM WT-FUSE-ROOM
 (IN ROOMS) (DESC "Fuse Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The wire has been lashed to an empty fuse frame rather than run behind it. The Meter Bank is west and the Counter Relay is east.")
 (WEST TO WT-METER-BANK) (EAST TO WT-COUNTER-RELAY)>

<OBJECT WT-FUSE-ROOM-PROP
 (IN WT-FUSE-ROOM) (DESC "bypass fuse") (SYNONYM FUSE FRAME JUMPER) (ADJECTIVE BYPASS EMPTY COPPER)
 (FLAGS NDESCBIT) (ACTION WT-FUSE-ROOM-PROP-F)>

<ROOM WT-COUNTER-RELAY
 (IN ROOMS) (DESC "Counter Relay") (FLAGS RLANDBIT ONBIT)
 (LDESC "The floor hums without vibrating. A Bakelite divider keeps an air gap between the rails. The Fuse Room is west.")
 (WEST TO WT-FUSE-ROOM)>

<OBJECT WT-COUNTER-RELAY-PROP
 (IN WT-COUNTER-RELAY) (DESC "numbered shunt") (SYNONYM SHUNT) (ADJECTIVE NUMBERED BRASS BAKELITE)
 (FDESC "You can reach a numbered shunt here.") (FLAGS TAKEBIT) (ACTION WT-COUNTER-RELAY-PROP-F)>

; === SURVEYORS' PASSAGE ===

<ROOM WT-SURVEY-LANDING
 (IN ROOMS) (DESC "Survey Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stairs flatten into a passage smelling of wet chalk, with a relief plan at the rail. The Landing is above and the Map Cabinet is east.")
 (UP TO PUMP-LANDING) (EAST TO WT-MAP-CABINET)>

<OBJECT WT-SURVEY-LANDING-PROP
 (IN WT-SURVEY-LANDING) (DESC "raised plan") (SYNONYM PLAN MAP) (ADJECTIVE RAISED RELIEF)
 (FLAGS NDESCBIT) (ACTION WT-SURVEY-LANDING-PROP-F)>

<ROOM WT-MAP-CABINET
 (IN ROOMS) (DESC "Map Cabinet") (FLAGS RLANDBIT ONBIT)
 (LDESC "A steel map cabinet stands under a little enamel mushroom of light. Survey Landing is west, and the Washdown Rack is east.")
 (WEST TO WT-SURVEY-LANDING) (EAST TO WT-WASHDOWN-RACK)>

<OBJECT WT-MAP-CABINET-PROP
 (IN WT-MAP-CABINET) (DESC "steel cabinet") (SYNONYM CABINET TRACING) (ADJECTIVE STEEL MAP)
 (FLAGS NDESCBIT) (ACTION WT-MAP-CABINET-PROP-F)>

; === TRAINING RANGE ===

<ROOM WT-WASHDOWN-RACK
 (IN ROOMS) (DESC "Washdown Rack") (FLAGS RLANDBIT ONBIT)
 (LDESC "A narrow shelf under bent spray heads has a clean square between old water marks. The Map Cabinet is west and the Samplers' Nook east.")
 (WEST TO WT-MAP-CABINET) (EAST TO WT-SAMPLERS-NOOK)>

<OBJECT WT-WASHDOWN-RACK-PROP
 (IN WT-WASHDOWN-RACK) (DESC "name patch") (SYNONYM PATCH) (ADJECTIVE NAME WHITE CLOTH)
 (FDESC "You can reach a name patch here.") (FLAGS TAKEBIT) (ACTION WT-WASHDOWN-RACK-PROP-F)>

; === LITTLE ISLAND ===

<ROOM WT-SAMPLERS-NOOK
 (IN ROOMS) (DESC "Samplers' Nook") (FLAGS RLANDBIT ONBIT)
 (LDESC "A sampler with a black socket is clipped to the slate wall. The Washdown Rack is west.")
 (WEST TO WT-WASHDOWN-RACK)>

<OBJECT WT-SAMPLERS-NOOK-PROP
 (IN WT-SAMPLERS-NOOK) (DESC "sampler knob") (SYNONYM KNOB SOCKET SAMPLER) (ADJECTIVE SAMPLER BLACK)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-SAMPLERS-NOOK-PROP-F)>

; === SIGNAL DEPOT ===

<ROOM WT-RELAY-STAIR
 (IN ROOMS) (DESC "Relay Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stair nosing is copper all the way up. One step has a row of little black coils pinned to it. Signal Shelter is north and Hand Latch is south.")
 (NORTH TO WT-SIGNAL-SHELTER) (SOUTH TO WT-HAND-LATCH)>

<OBJECT WT-RELAY-STAIR-PROP
 (IN WT-RELAY-STAIR) (DESC "induction coil") (SYNONYM COIL COILS) (ADJECTIVE INDUCTION BLACK)
 (FLAGS NDESCBIT) (ACTION WT-RELAY-STAIR-PROP-F)>

; === GATE CHAMBERS ===

<ROOM WT-HAND-LATCH
 (IN ROOMS) (DESC "Hand Latch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two rings of brass wood-screw marks surround a hand-operated latch. Relay Stair is north.")
 (NORTH TO WT-RELAY-STAIR)>

<OBJECT WT-HAND-LATCH-PROP
 (IN WT-HAND-LATCH) (DESC "gate latch") (SYNONYM LATCH RELEASE) (ADJECTIVE GATE MANUAL)
 (FLAGS NDESCBIT) (ACTION WT-HAND-LATCH-PROP-F)>

; === OUTSIDE WITNESS NETWORK ===

<ROOM WT-SIGNAL-SHELTER
 (IN ROOMS) (DESC "Signal Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "A frosted shelter light makes the painted numbers seem to float above the bench. The Relay Stair is south, the Fog Lookout west, and the Landing is below.")
 (DOWN TO PUMP-LANDING) (SOUTH TO WT-RELAY-STAIR) (WEST TO WT-FOG-LOOKOUT)>

<OBJECT WT-SIGNAL-SHELTER-PROP
 (IN WT-SIGNAL-SHELTER) (DESC "splintered bench") (SYNONYM BENCH SHELTER) (ADJECTIVE SPLINTERED)
 (FLAGS NDESCBIT) (ACTION WT-SIGNAL-SHELTER-PROP-F)>

<ROOM WT-FOG-LOOKOUT
 (IN ROOMS) (DESC "Fog Lookout") (FLAGS RLANDBIT ONBIT)
 (LDESC "A shutter sticks where white paint has run down into its guide. The Signal Shelter is east and the Dispatch Alcove is south.")
 (EAST TO WT-SIGNAL-SHELTER) (SOUTH TO WT-DISPATCH-ALCOVE)>

<OBJECT WT-FOG-LOOKOUT-PROP
 (IN WT-FOG-LOOKOUT) (DESC "lookout shutter") (SYNONYM SHUTTER WINDOW) (ADJECTIVE LOOKOUT SMALL)
 (FLAGS NDESCBIT) (ACTION WT-FOG-LOOKOUT-PROP-F)>

<ROOM WT-DISPATCH-ALCOVE
 (IN ROOMS) (DESC "Dispatch Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "The corner where a fire used to burn holds an enamel microphone housing. The Fog Lookout is to the north. The Quay Turn is to the east.")
 (NORTH TO WT-FOG-LOOKOUT)
 (EAST TO WT-QUAY-TURN)>

<OBJECT WT-DISPATCH-ALCOVE-PROP
 (IN WT-DISPATCH-ALCOVE) (DESC "emergency horn") (SYNONYM HORN HOUSING MICROPHONE) (ADJECTIVE EMERGENCY ENAMEL)
 (FLAGS NDESCBIT) (ACTION WT-DISPATCH-ALCOVE-PROP-F)>

; === THE OLD PUBLIC LINE ===

<ROOM WT-RETURN-VANE
 (IN ROOMS) (DESC "Return Vane") (FLAGS RLANDBIT ONBIT)
 (LDESC "The weather-board of the open shed has been rubbed clean by one thin reaching rod. The Tally Porch is east and the Bypass Stair south.")
 (EAST TO WT-TALLY-PORCH) (SOUTH TO WT-BYPASS-STAIR)>

<OBJECT WT-RETURN-VANE-PROP
 (IN WT-RETURN-VANE) (DESC "return vane") (SYNONYM VANE ROD) (ADJECTIVE RETURN)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-RETURN-VANE-PROP-F)>

<ROOM WT-BYPASS-STAIR
 (IN ROOMS) (DESC "Bypass Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "At the edge of the platform, a young lead plate lies on an old round banister. The Return Vane is north.")
 (NORTH TO WT-RETURN-VANE)>

<OBJECT WT-BYPASS-STAIR-PROP
 (IN WT-BYPASS-STAIR) (DESC "lead plate") (SYNONYM PLATE) (ADJECTIVE LEAD YOUNG)
 (FLAGS NDESCBIT READBIT) (ACTION WT-BYPASS-STAIR-PROP-F)>

<ROOM WT-TALLY-PORCH (IN ROOMS) (DESC "Tally Porch") (FLAGS RLANDBIT ONBIT)
 (WEST TO WT-RETURN-VANE) (SOUTH TO WT-QUAY-TURN)
 (LDESC "A dry rope has been hung up leaving one loose end at the height of your wrist. Here it's easier to picture the hand that tied it than the boat it tied. The Return Vane is west and the Quay Turn south.")>

<ROOM WT-QUAY-TURN (IN ROOMS) (DESC "Quay Turn") (FLAGS RLANDBIT ONBIT)
 (WEST TO WT-DISPATCH-ALCOVE) (NORTH TO WT-TALLY-PORCH)
 (LDESC "The wall takes the weather here. From the turn you can see where a boat would stop. Dispatch Alcove is west and Tally Porch north.")>

<OBJECT WT-QUAY-ROPE (IN WT-TALLY-PORCH) (DESC "dry rope")
 (SYNONYM ROPE LINE) (ADJECTIVE DRY) (FLAGS NDESCBIT) (ACTION WT-QUAY-ROPE-F)>
<OBJECT WT-RISA (IN WT-QUAY-TURN) (DESC "Risa")
 (SYNONYM RISA WATCHER WARDEN) (ADJECTIVE QUAY)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN WT-RISA-F) (ACTION WT-RISA-F)>

<OBJECT WT-DIVIDER (IN WT-COUNTER-RELAY) (DESC "divider")
 (SYNONYM DIVIDER RAILS) (ADJECTIVE BAKELITE) (FLAGS NDESCBIT) (ACTION WT-FIXTURE-F)>
<OBJECT WT-SHELF (IN WT-WASHDOWN-RACK) (DESC "shelf")
 (SYNONYM SHELF RACK) (ADJECTIVE NARROW) (FLAGS NDESCBIT) (ACTION WT-FIXTURE-F)>
