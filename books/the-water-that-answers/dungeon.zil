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
 (LDESC "A white porcelain backboard hangs where the fresh cable ends. The Operator Booth is to the east, with the Meter Bank to the south. The Pumping station is to the north.")
 (EAST TO WT-OPERATOR-BOOTH)
 (SOUTH TO WT-METER-BANK)
 (NORTH TO PUMP-ROOM)>

<OBJECT WT-SWITCH-BAY-PROP
 (IN WT-SWITCH-BAY) (DESC "wiring chart") (SYNONYM CHART BACKBOARD) (ADJECTIVE WIRING WHITE PORCELAIN)
 (FLAGS NDESCBIT READBIT) (ACTION WT-SWITCH-BAY-PROP-F)>

<ROOM WT-OPERATOR-BOOTH
 (IN ROOMS) (DESC "Operator Booth") (FLAGS RLANDBIT ONBIT)
 (LDESC "A padded headset rests on a folded tea towel, clear of the damp wall. The Switch Bay is to the west, with the Clock Gallery to the east. The Fuse Room is to the south.")
 (WEST TO WT-SWITCH-BAY)
 (EAST TO WT-CLOCK-GALLERY)
 (SOUTH TO WT-FUSE-ROOM)>

<OBJECT WT-OPERATOR-BOOTH-PROP
 (IN WT-OPERATOR-BOOTH) (DESC "cracked headset") (SYNONYM HEADSET HEADPHONES) (ADJECTIVE CRACKED PADDED)
 (FLAGS NDESCBIT) (ACTION WT-OPERATOR-BOOTH-PROP-F)>

<ROOM WT-CLOCK-GALLERY
 (IN ROOMS) (DESC "Clock Gallery") (FLAGS RLANDBIT ONBIT)
 (LDESC "Three clocks share a chain, with the middle clock turned to face the wall. The Operator Booth is to the west, with the Cable Well to the south.")
 (WEST TO WT-OPERATOR-BOOTH)
 (SOUTH TO WT-CABLE-WELL)>

<OBJECT WT-CLOCK-GALLERY-PROP
 (IN WT-CLOCK-GALLERY) (DESC "brass clock") (SYNONYM CLOCK CLOCKS) (ADJECTIVE BRASS MIDDLE)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-CLOCK-GALLERY-PROP-F)>

<ROOM WT-METER-BANK
 (IN ROOMS) (DESC "Meter Bank") (FLAGS RLANDBIT ONBIT)
 (LDESC "One meter stands a little proud of a row of square holes. The Fuse Room is to the east, with the Switch Bay to the north. The Patch Balcony is to the south.")
 (EAST TO WT-FUSE-ROOM)
 (NORTH TO WT-SWITCH-BAY)
 (SOUTH TO WT-PATCH-BALCONY)>

<OBJECT WT-METER-BANK-PROP
 (IN WT-METER-BANK) (DESC "spare meter") (SYNONYM METER METERS NEEDLE) (ADJECTIVE SPARE WHITE)
 (FLAGS NDESCBIT) (ACTION WT-METER-BANK-PROP-F)>

<ROOM WT-FUSE-ROOM
 (IN ROOMS) (DESC "Fuse Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The wire has been lashed to an empty fuse frame rather than run behind it. The Meter Bank is to the west, with the Cable Well to the east. The Operator Booth is to the north.")
 (WEST TO WT-METER-BANK)
 (EAST TO WT-CABLE-WELL)
 (NORTH TO WT-OPERATOR-BOOTH)>

<OBJECT WT-FUSE-ROOM-PROP
 (IN WT-FUSE-ROOM) (DESC "bypass fuse") (SYNONYM FUSE FRAME JUMPER) (ADJECTIVE BYPASS EMPTY COPPER)
 (FLAGS NDESCBIT) (ACTION WT-FUSE-ROOM-PROP-F)>

<ROOM WT-CABLE-WELL
 (IN ROOMS) (DESC "Cable Well") (FLAGS RLANDBIT ONBIT)
 (LDESC "The ducts bend into the floor at equal intervals, except for one that comes back up. The Fuse Room is to the west, with the Clock Gallery to the north. The Telephone Walk runs south.")
 (WEST TO WT-FUSE-ROOM)
 (NORTH TO WT-CLOCK-GALLERY)
 (SOUTH TO WT-TELEPHONE-WALK)>

<OBJECT WT-CABLE-WELL-PROP
 (IN WT-CABLE-WELL) (DESC "return duct") (SYNONYM DUCT CONDUIT DUCTS) (ADJECTIVE RETURN BROKEN)
 (FLAGS NDESCBIT) (ACTION WT-CABLE-WELL-PROP-F)>

<ROOM WT-PATCH-BALCONY
 (IN ROOMS) (DESC "Patch Balcony") (FLAGS RLANDBIT ONBIT)
 (LDESC "A balcony runs along the top of the switching frames, with a selector at eye height. The Counter Relay is to the east, with the Meter Bank to the north.")
 (EAST TO WT-COUNTER-RELAY)
 (NORTH TO WT-METER-BANK)>

<OBJECT WT-PATCH-BALCONY-PROP
 (IN WT-PATCH-BALCONY) (DESC "patch lever") (SYNONYM LEVER SELECTOR) (ADJECTIVE PATCH CHALK)
 (FLAGS NDESCBIT) (ACTION WT-PATCH-BALCONY-PROP-F)>

<ROOM WT-COUNTER-RELAY
 (IN ROOMS) (DESC "Counter Relay") (FLAGS RLANDBIT ONBIT)
 (LDESC "The floor hums without vibrating. A Bakelite divider keeps an air gap between the rails. The Patch Balcony is to the west, with the Telephone Walk to the east.")
 (WEST TO WT-PATCH-BALCONY)
 (EAST TO WT-TELEPHONE-WALK)>

<OBJECT WT-COUNTER-RELAY-PROP
 (IN WT-COUNTER-RELAY) (DESC "numbered shunt") (SYNONYM SHUNT DIVIDER) (ADJECTIVE NUMBERED BRASS BAKELITE)
 (FDESC "You can reach a numbered shunt here.") (FLAGS TAKEBIT) (ACTION WT-COUNTER-RELAY-PROP-F)>

<ROOM WT-TELEPHONE-WALK
 (IN ROOMS) (DESC "Telephone Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "A waxed cord runs behind a hand plate the size of a postcard. The Counter Relay is to the west, with the Cable Well to the north. The Billing Room is above.")
 (WEST TO WT-COUNTER-RELAY)
 (NORTH TO WT-CABLE-WELL)
 (UP TO WT-BILLING-ROOM)>

<OBJECT WT-TELEPHONE-WALK-PROP
 (IN WT-TELEPHONE-WALK) (DESC "inspection plate") (SYNONYM PLATE CORD) (ADJECTIVE INSPECTION HAND WAXED)
 (FLAGS NDESCBIT) (ACTION WT-TELEPHONE-WALK-PROP-F)>

; === SURVEYORS' PASSAGE ===

<ROOM WT-SURVEY-LANDING
 (IN ROOMS) (DESC "Survey Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stairs flatten into a passage smelling of wet chalk, with a relief plan at the rail. The way forks east to the High Mark and south to the Flood Door. The Landing is above.")
 (EAST TO WT-HIGH-MARK)
 (SOUTH TO WT-FLOOD-DOOR)
 (UP TO PUMP-LANDING)>

<OBJECT WT-SURVEY-LANDING-PROP
 (IN WT-SURVEY-LANDING) (DESC "raised plan") (SYNONYM PLAN MAP) (ADJECTIVE RAISED RELIEF)
 (FLAGS NDESCBIT) (ACTION WT-SURVEY-LANDING-PROP-F)>

<ROOM WT-HIGH-MARK
 (IN ROOMS) (DESC "High Mark") (FLAGS RLANDBIT ONBIT)
 (LDESC "A ruled oak stave stands ankle deep in a white mineral crust. The Survey Landing is to the west, with the Stone Gage to the east.")
 (WEST TO WT-SURVEY-LANDING)
 (EAST TO WT-STONE-GAGE)>

<OBJECT WT-HIGH-MARK-PROP
 (IN WT-HIGH-MARK) (DESC "oak stave") (SYNONYM STAVE MARK STAFF) (ADJECTIVE OAK RULED)
 (FLAGS NDESCBIT READBIT) (ACTION WT-HIGH-MARK-PROP-F)>

<ROOM WT-STONE-GAGE
 (IN ROOMS) (DESC "Stone Gage") (FLAGS RLANDBIT ONBIT)
 (LDESC "The wall is pale to waist level and black above it. A boxed measuring face sits halfway between. The High Mark is to the west, with the Crack Room to the south.")
 (WEST TO WT-HIGH-MARK)
 (SOUTH TO WT-CRACK-ROOM)>

<OBJECT WT-STONE-GAGE-PROP
 (IN WT-STONE-GAGE) (DESC "wall gauge") (SYNONYM GAUGE GAGE FACE) (ADJECTIVE WALL MEASURING BOXED)
 (FLAGS NDESCBIT) (ACTION WT-STONE-GAGE-PROP-F)>

<ROOM WT-FLOOD-DOOR
 (IN ROOMS) (DESC "Flood Door") (FLAGS RLANDBIT ONBIT)
 (LDESC "Here the raised granite sill is big enough to stand on with both feet. The way forks east to Survey Bed and north to the Survey Landing. The Outflow Bend is to the south.")
 (EAST TO WT-SURVEY-BED)
 (NORTH TO WT-SURVEY-LANDING)
 (SOUTH TO WT-OUTFLOW-BEND)>

<OBJECT WT-FLOOD-DOOR-PROP
 (IN WT-FLOOD-DOOR) (DESC "iron tidegate") (SYNONYM TIDEGATE DOOR SILL) (ADJECTIVE IRON CAST GRANITE)
 (FLAGS NDESCBIT) (ACTION WT-FLOOD-DOOR-PROP-F)>

<ROOM WT-SURVEY-BED
 (IN ROOMS) (DESC "Survey Bed") (FLAGS RLANDBIT ONBIT)
 (LDESC "Copper marks have been pressed into the mouth of a dry channel. The Flood Door stands to the west, with the Crack Room to the east. The Roost is to the south.")
 (WEST TO WT-FLOOD-DOOR)
 (EAST TO WT-CRACK-ROOM)
 (SOUTH TO WT-ROOST)>

<OBJECT WT-SURVEY-BED-PROP
 (IN WT-SURVEY-BED) (DESC "datum peg") (SYNONYM PEG STUD MARKS) (ADJECTIVE DATUM COPPER REFERENCE)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-SURVEY-BED-PROP-F)>

<ROOM WT-CRACK-ROOM
 (IN ROOMS) (DESC "Crack Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Every hairline leads to a sheet of glass clipped over one joint. Survey Bed is to the west, with the Stone Gage to the north. The Map Cabinet is to the south. The Island Approach is above.")
 (WEST TO WT-SURVEY-BED)
 (NORTH TO WT-STONE-GAGE)
 (SOUTH TO WT-MAP-CABINET)
 (UP TO WT-ISLAND-APPROACH)>

<OBJECT WT-CRACK-ROOM-PROP
 (IN WT-CRACK-ROOM) (DESC "travel glass") (SYNONYM GLASS GAUGE SHEET) (ADJECTIVE TRAVEL MICROMETER)
 (FLAGS NDESCBIT) (ACTION WT-CRACK-ROOM-PROP-F)>

<ROOM WT-OUTFLOW-BEND
 (IN ROOMS) (DESC "Outflow Bend") (FLAGS RLANDBIT ONBIT)
 (LDESC "The channel curves into a set of deep spoon marks. A rubber bellows is left pinned under a block. The Roost is to the east, with the Flood Door to the north.")
 (EAST TO WT-ROOST)
 (NORTH TO WT-FLOOD-DOOR)>

<OBJECT WT-OUTFLOW-BEND-PROP
 (IN WT-OUTFLOW-BEND) (DESC "test bellows") (SYNONYM BELLOWS PIPE) (ADJECTIVE TEST RUBBER DRY)
 (FLAGS NDESCBIT) (ACTION WT-OUTFLOW-BEND-PROP-F)>

<ROOM WT-ROOST
 (IN ROOMS) (DESC "Roost") (FLAGS RLANDBIT ONBIT)
 (LDESC "High on the walkway a line of tiny white marks stops at a painted rung. The Outflow Bend is to the west, with the Map Cabinet to the east. Survey Bed is to the north.")
 (WEST TO WT-OUTFLOW-BEND)
 (EAST TO WT-MAP-CABINET)
 (NORTH TO WT-SURVEY-BED)>

<OBJECT WT-ROOST-PROP
 (IN WT-ROOST) (DESC "height strip") (SYNONYM STRIP MARKS RUNGS) (ADJECTIVE HEIGHT PAINTED)
 (FLAGS NDESCBIT READBIT) (ACTION WT-ROOST-PROP-F)>

<ROOM WT-MAP-CABINET
 (IN ROOMS) (DESC "Map Cabinet") (FLAGS RLANDBIT ONBIT)
 (LDESC "A steel map cabinet stands closed under a little enamel mushroom of light. The Roost is to the west, with the Crack Room to the north. The Instruction Hall is to the south.")
 (WEST TO WT-ROOST)
 (NORTH TO WT-CRACK-ROOM)
 (SOUTH TO WT-INSTRUCTION-HALL)>

<OBJECT WT-MAP-CABINET-PROP
 (IN WT-MAP-CABINET) (DESC "steel cabinet") (SYNONYM CABINET TRACING) (ADJECTIVE STEEL MAP)
 (FLAGS NDESCBIT) (ACTION WT-MAP-CABINET-PROP-F)>

; === TRAINING RANGE ===

<ROOM WT-INSTRUCTION-HALL
 (IN ROOMS) (DESC "Instruction Hall") (FLAGS RLANDBIT ONBIT)
 (LDESC "Rubber footprints stop at a waist-high demonstration stand. The Hearing Bench is to the east, with the Lifeline Store to the south. The Map Cabinet is to the north.")
 (EAST TO WT-HEARING-BENCH)
 (SOUTH TO WT-LIFELINE-STORE)
 (NORTH TO WT-MAP-CABINET)>

<OBJECT WT-INSTRUCTION-HALL-PROP
 (IN WT-INSTRUCTION-HALL) (DESC "demonstration stand") (SYNONYM STAND RIG) (ADJECTIVE DEMONSTRATION MOCK)
 (FLAGS NDESCBIT) (ACTION WT-INSTRUCTION-HALL-PROP-F)>

<ROOM WT-HEARING-BENCH
 (IN ROOMS) (DESC "Hearing Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "Cotton wool has gone yellow in the cups of a tabletop hearing rig. The Instruction Hall is to the west, with the Rescue Mockup to the east.")
 (WEST TO WT-INSTRUCTION-HALL)
 (EAST TO WT-RESCUE-MOCKUP)>

<OBJECT WT-HEARING-BENCH-PROP
 (IN WT-HEARING-BENCH) (DESC "hearing fork") (SYNONYM FORK RIG) (ADJECTIVE HEARING TABLETOP)
 (FLAGS NDESCBIT) (ACTION WT-HEARING-BENCH-PROP-F)>

<ROOM WT-RESCUE-MOCKUP
 (IN ROOMS) (DESC "Rescue Mockup") (FLAGS RLANDBIT ONBIT)
 (LDESC "A dry manhole sits in a plywood floor. A harness is stretched out beside it. The Hearing Bench is to the west, with the Breathing Rig to the south.")
 (WEST TO WT-HEARING-BENCH)
 (SOUTH TO WT-BREATHING-RIG)>

<OBJECT WT-RESCUE-MOCKUP-PROP
 (IN WT-RESCUE-MOCKUP) (DESC "rescue harness") (SYNONYM HARNESS WEBBING) (ADJECTIVE RESCUE RETURN)
 (FLAGS NDESCBIT) (ACTION WT-RESCUE-MOCKUP-PROP-F)>

<ROOM WT-LIFELINE-STORE
 (IN ROOMS) (DESC "Lifeline Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "A small winding drum stands where the line could be reeled out without crossing the doorway. The Instructor Box is to the east, with the Instruction Hall to the north. The Launch Gantry is to the south.")
 (EAST TO WT-INSTRUCTOR-BOX)
 (NORTH TO WT-INSTRUCTION-HALL)
 (SOUTH TO WT-LAUNCH-GANTRY)>

<OBJECT WT-LIFELINE-STORE-PROP
 (IN WT-LIFELINE-STORE) (DESC "winding drum") (SYNONYM DRUM CRANK WINCH) (ADJECTIVE WINDING SMALL)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-LIFELINE-STORE-PROP-F)>

<ROOM WT-INSTRUCTOR-BOX
 (IN ROOMS) (DESC "Instructor Box") (FLAGS RLANDBIT ONBIT)
 (LDESC "A tin pointer has been pinned beside the stub of a marked-up slate. The Lifeline Store is to the west, with the Breathing Rig to the east.")
 (WEST TO WT-LIFELINE-STORE)
 (EAST TO WT-BREATHING-RIG)>

<OBJECT WT-INSTRUCTOR-BOX-PROP
 (IN WT-INSTRUCTOR-BOX) (DESC "instruction slate") (SYNONYM SLATE POINTER) (ADJECTIVE INSTRUCTION TIN MARKED)
 (FLAGS NDESCBIT READBIT) (ACTION WT-INSTRUCTOR-BOX-PROP-F)>

<ROOM WT-BREATHING-RIG
 (IN ROOMS) (DESC "Breathing Rig") (FLAGS RLANDBIT ONBIT)
 (LDESC "A canvas hood sags beside a gauge thick with dust. The Instructor Box is to the west, with the Rescue Mockup to the north. The Assessment Desk is to the south.")
 (WEST TO WT-INSTRUCTOR-BOX)
 (NORTH TO WT-RESCUE-MOCKUP)
 (SOUTH TO WT-ASSESSMENT-DESK)>

<OBJECT WT-BREATHING-RIG-PROP
 (IN WT-BREATHING-RIG) (DESC "canvas hood") (SYNONYM HOOD PATCH) (ADJECTIVE CANVAS)
 (FLAGS NDESCBIT) (ACTION WT-BREATHING-RIG-PROP-F)>

<ROOM WT-LAUNCH-GANTRY
 (IN ROOMS) (DESC "Launch Gantry") (FLAGS RLANDBIT ONBIT)
 (LDESC "The little boat trainer hangs from a monorail painted yellow down one side. The Washdown Rack is to the east, with the Lifeline Store to the north.")
 (EAST TO WT-WASHDOWN-RACK)
 (NORTH TO WT-LIFELINE-STORE)>

<OBJECT WT-LAUNCH-GANTRY-PROP
 (IN WT-LAUNCH-GANTRY) (DESC "launch catch") (SYNONYM CATCH SPRING) (ADJECTIVE LAUNCH SPRING)
 (FLAGS NDESCBIT) (ACTION WT-LAUNCH-GANTRY-PROP-F)>

<ROOM WT-WASHDOWN-RACK
 (IN ROOMS) (DESC "Washdown Rack") (FLAGS RLANDBIT ONBIT)
 (LDESC "A narrow shelf under bent spray heads has a clean square between old water marks. The Launch Gantry is to the west, with the Assessment Desk to the east.")
 (WEST TO WT-LAUNCH-GANTRY)
 (EAST TO WT-ASSESSMENT-DESK)>

<OBJECT WT-WASHDOWN-RACK-PROP
 (IN WT-WASHDOWN-RACK) (DESC "name patch") (SYNONYM PATCH RACK SHELF) (ADJECTIVE NAME WHITE CLOTH)
 (FDESC "You can reach a name patch here.") (FLAGS TAKEBIT) (ACTION WT-WASHDOWN-RACK-PROP-F)>

<ROOM WT-ASSESSMENT-DESK
 (IN ROOMS) (DESC "Assessment Desk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The inventory count is scratched into an iron frame that is bolted directly to the wall. The Washdown Rack is to the west, with the Breathing Rig to the north.")
 (WEST TO WT-WASHDOWN-RACK)
 (NORTH TO WT-BREATHING-RIG)>

<OBJECT WT-ASSESSMENT-DESK-PROP
 (IN WT-ASSESSMENT-DESK) (DESC "training register") (SYNONYM REGISTER FRAME) (ADJECTIVE TRAINING IRON SAFETY)
 (FLAGS NDESCBIT READBIT) (ACTION WT-ASSESSMENT-DESK-PROP-F)>

; === LITTLE ISLAND ===

<ROOM WT-ISLAND-APPROACH
 (IN ROOMS) (DESC "Island Approach") (FLAGS RLANDBIT ONBIT)
 (LDESC "The station shrinks behind you through a round hatch. A wind-split marker hangs over the short crossing. The Rubble Slip is to the east, with the Reed Bed to the south. The Crack Room is below.")
 (EAST TO WT-RUBBLE-SLIP)
 (SOUTH TO WT-REED-BED)
 (DOWN TO WT-CRACK-ROOM)>

<OBJECT WT-ISLAND-APPROACH-PROP
 (IN WT-ISLAND-APPROACH) (DESC "split marker") (SYNONYM MARKER PLATE) (ADJECTIVE SPLIT WIND-SPLIT IRON)
 (FLAGS NDESCBIT READBIT) (ACTION WT-ISLAND-APPROACH-PROP-F)>

<ROOM WT-RUBBLE-SLIP
 (IN ROOMS) (DESC "Rubble Slip") (FLAGS RLANDBIT ONBIT)
 (LDESC "Small stones have been brushed out of the launch track by a heavy rubber shoe. The Island Approach is to the west, with the Samplers' Nook to the east.")
 (WEST TO WT-ISLAND-APPROACH)
 (EAST TO WT-SAMPLERS-NOOK)>

<OBJECT WT-RUBBLE-SLIP-PROP
 (IN WT-RUBBLE-SLIP) (DESC "iron cradle") (SYNONYM CRADLE TRACK) (ADJECTIVE IRON SLOPING)
 (FLAGS NDESCBIT) (ACTION WT-RUBBLE-SLIP-PROP-F)>

<ROOM WT-SAMPLERS-NOOK
 (IN ROOMS) (DESC "Samplers' Nook") (FLAGS RLANDBIT ONBIT)
 (LDESC "A sampler with a black socket is clipped to the slate wall. The Rubble Slip is to the west, with the Hide of Bells to the south.")
 (WEST TO WT-RUBBLE-SLIP)
 (SOUTH TO WT-HIDE-OF-BELLS)>

<OBJECT WT-SAMPLERS-NOOK-PROP
 (IN WT-SAMPLERS-NOOK) (DESC "sampler knob") (SYNONYM KNOB SOCKET SAMPLER) (ADJECTIVE SAMPLER BLACK)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-SAMPLERS-NOOK-PROP-F)>

<ROOM WT-REED-BED
 (IN ROOMS) (DESC "Reed Bed") (FLAGS RLANDBIT ONBIT)
 (LDESC "The reedy edge of a gravel ledge moves from east to west without any wind. The Span Footing is to the east, with the Island Approach to the north. The Rescue Slip is to the south.")
 (EAST TO WT-SPAN-FOOTING)
 (NORTH TO WT-ISLAND-APPROACH)
 (SOUTH TO WT-RESCUE-SLIP)>

<OBJECT WT-REED-BED-PROP
 (IN WT-REED-BED) (DESC "reed screen") (SYNONYM SCREEN TIE REEDS) (ADJECTIVE REED WILLOW)
 (FLAGS NDESCBIT) (ACTION WT-REED-BED-PROP-F)>

<ROOM WT-SPAN-FOOTING
 (IN ROOMS) (DESC "Span Footing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A brass bearing foot is polished by an almost invisible run of water. The Reed Bed is to the west, with the Hide of Bells to the east.")
 (WEST TO WT-REED-BED)
 (EAST TO WT-HIDE-OF-BELLS)>

<OBJECT WT-SPAN-FOOTING-PROP
 (IN WT-SPAN-FOOTING) (DESC "bearing foot") (SYNONYM FOOT BEARING) (ADJECTIVE BEARING BRASS)
 (FLAGS NDESCBIT) (ACTION WT-SPAN-FOOTING-PROP-F)>

<ROOM WT-HIDE-OF-BELLS
 (IN ROOMS) (DESC "Hide of Bells") (FLAGS RLANDBIT ONBIT)
 (LDESC "A child's glass jar has been set upside down over an electric bell. The Span Footing is to the west, with the Samplers' Nook to the north. The Shingle Perch is to the south.")
 (WEST TO WT-SPAN-FOOTING)
 (NORTH TO WT-SAMPLERS-NOOK)
 (SOUTH TO WT-SHINGLE-PERCH)>

<OBJECT WT-HIDE-OF-BELLS-PROP
 (IN WT-HIDE-OF-BELLS) (DESC "glass jar") (SYNONYM JAR BELL) (ADJECTIVE GLASS ELECTRIC)
 (FLAGS NDESCBIT) (ACTION WT-HIDE-OF-BELLS-PROP-F)>

<ROOM WT-RESCUE-SLIP
 (IN ROOMS) (DESC "Rescue Slip") (FLAGS RLANDBIT ONBIT)
 (LDESC "The floor slopes toward a narrow landing and carries a long rubber skid mark. The Rope Loft is to the east, with the Reed Bed to the north.")
 (EAST TO WT-ROPE-LOFT)
 (NORTH TO WT-REED-BED)>

<OBJECT WT-RESCUE-SLIP-PROP
 (IN WT-RESCUE-SLIP) (DESC "ring buoy") (SYNONYM BUOY ROPE) (ADJECTIVE RING LIFEBUOY)
 (FLAGS NDESCBIT) (ACTION WT-RESCUE-SLIP-PROP-F)>

<ROOM WT-ROPE-LOFT
 (IN ROOMS) (DESC "Rope Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "Up here is the first dry rope in the station. A rolled jacket sits where the slates meet. The Rescue Slip is to the west, with the Shingle Perch to the east. The Fog Lookout is above.")
 (WEST TO WT-RESCUE-SLIP)
 (EAST TO WT-SHINGLE-PERCH)
 (UP TO WT-FOG-LOOKOUT)>

<OBJECT WT-ROPE-LOFT-PROP
 (IN WT-ROPE-LOFT) (DESC "rolled jacket") (SYNONYM JACKET CUFF) (ADJECTIVE ROLLED)
 (FLAGS NDESCBIT) (ACTION WT-ROPE-LOFT-PROP-F)>

<ROOM WT-SHINGLE-PERCH
 (IN ROOMS) (DESC "Shingle Perch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pebbles click below without disappearing beneath the surface. A vane brushes the parapet. The Rope Loft is to the west, with the Hide of Bells to the north. The Relay Stair stands to the east.")
 (WEST TO WT-ROPE-LOFT)
 (NORTH TO WT-HIDE-OF-BELLS)
 (EAST TO WT-RELAY-STAIR)>

<OBJECT WT-SHINGLE-PERCH-PROP
 (IN WT-SHINGLE-PERCH) (DESC "parapet vane") (SYNONYM VANE PLATE) (ADJECTIVE PARAPET SHORT)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-SHINGLE-PERCH-PROP-F)>

; === SIGNAL DEPOT ===

<ROOM WT-RELAY-STAIR
 (IN ROOMS) (DESC "Relay Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stair nosing is copper all the way up. One step has a row of little black coils pinned to it. The Message Landing is to the east, with the Interlock Cage to the south. The Shingle Perch is to the west.")
 (EAST TO WT-MESSAGE-LANDING)
 (SOUTH TO WT-INTERLOCK-CAGE)
 (WEST TO WT-SHINGLE-PERCH)>

<OBJECT WT-RELAY-STAIR-PROP
 (IN WT-RELAY-STAIR) (DESC "induction coil") (SYNONYM COIL COILS) (ADJECTIVE INDUCTION BLACK)
 (FLAGS NDESCBIT) (ACTION WT-RELAY-STAIR-PROP-F)>

<ROOM WT-MESSAGE-LANDING
 (IN ROOMS) (DESC "Message Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A tin lip sticks out under a numbered window. Behind it a fresh paper strip moves slowly... or seems to. The Relay Stair stands to the west, with the Capstan Crown to the east. The Call Register is to the south.")
 (WEST TO WT-RELAY-STAIR)
 (EAST TO WT-CAPSTAN-CROWN)
 (SOUTH TO WT-CALL-REGISTER)>

<OBJECT WT-MESSAGE-LANDING-PROP
 (IN WT-MESSAGE-LANDING) (DESC "teletype slip") (SYNONYM SLIP STRIP CARRIAGE) (ADJECTIVE TELETYPE PAPER TIN)
 (FLAGS NDESCBIT READBIT) (ACTION WT-MESSAGE-LANDING-PROP-F)>

<ROOM WT-CAPSTAN-CROWN
 (IN ROOMS) (DESC "Capstan Crown") (FLAGS RLANDBIT ONBIT)
 (LDESC "A flat roof opens just enough for a squat spindle that has rubbed against the tiles. The way forks west to the Message Landing and south to the Drain Loom.")
 (WEST TO WT-MESSAGE-LANDING)
 (SOUTH TO WT-DRAIN-LOOM)>

<OBJECT WT-CAPSTAN-CROWN-PROP
 (IN WT-CAPSTAN-CROWN) (DESC "roof capstan") (SYNONYM CAPSTAN SPINDLE) (ADJECTIVE ROOF SQUAT)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-CAPSTAN-CROWN-PROP-F)>

<ROOM WT-INTERLOCK-CAGE
 (IN ROOMS) (DESC "Interlock Cage") (FLAGS RLANDBIT ONBIT)
 (LDESC "A network of bronze rods ends in one short catch like a crooked finger. The Call Register is to the east, with the Relay Stair to the north. The Lamp Test is to the south.")
 (EAST TO WT-CALL-REGISTER)
 (NORTH TO WT-RELAY-STAIR)
 (SOUTH TO WT-LAMP-TEST)>

<OBJECT WT-INTERLOCK-CAGE-PROP
 (IN WT-INTERLOCK-CAGE) (DESC "interlock pawl") (SYNONYM PAWL CATCH ROD) (ADJECTIVE INTERLOCK BRONZE)
 (FLAGS NDESCBIT) (ACTION WT-INTERLOCK-CAGE-PROP-F)>

<ROOM WT-CALL-REGISTER
 (IN ROOMS) (DESC "Call Register") (FLAGS RLANDBIT ONBIT)
 (LDESC "A lit porcelain panel has a reflected line where every little screw head looks doubled. The Interlock Cage is to the west, with the Drain Loom to the east. The Message Landing is to the north.")
 (WEST TO WT-INTERLOCK-CAGE)
 (EAST TO WT-DRAIN-LOOM)
 (NORTH TO WT-MESSAGE-LANDING)>

<OBJECT WT-CALL-REGISTER-PROP
 (IN WT-CALL-REGISTER) (DESC "call counter") (SYNONYM COUNTER PANEL) (ADJECTIVE CALL PORCELAIN LIT)
 (FLAGS NDESCBIT READBIT) (ACTION WT-CALL-REGISTER-PROP-F)>

<ROOM WT-DRAIN-LOOM
 (IN ROOMS) (DESC "Drain Loom") (FLAGS RLANDBIT ONBIT)
 (LDESC "Here the wire turns from green to brown along a set of horizontal fingers. The Call Register is to the west, with the Capstan Crown to the north. The Copper Cistern is to the south.")
 (WEST TO WT-CALL-REGISTER)
 (NORTH TO WT-CAPSTAN-CROWN)
 (SOUTH TO WT-COPPER-CISTERN)>

<OBJECT WT-DRAIN-LOOM-PROP
 (IN WT-DRAIN-LOOM) (DESC "copper comb") (SYNONYM COMB LOOM) (ADJECTIVE COPPER)
 (FLAGS NDESCBIT) (ACTION WT-DRAIN-LOOM-PROP-F)>

<ROOM WT-LAMP-TEST
 (IN ROOMS) (DESC "Lamp Test") (FLAGS RLANDBIT ONBIT)
 (LDESC "A single emergency lightbulb stands in a ruined socket box. The Recorder Niche is to the east, with the Interlock Cage to the north.")
 (EAST TO WT-RECORDER-NICHE)
 (NORTH TO WT-INTERLOCK-CAGE)>

<OBJECT WT-LAMP-TEST-PROP
 (IN WT-LAMP-TEST) (DESC "amber lamp") (SYNONYM LAMP LIGHTBULB SOCKET) (ADJECTIVE AMBER EMERGENCY)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-LAMP-TEST-PROP-F)>

<ROOM WT-RECORDER-NICHE
 (IN ROOMS) (DESC "Recorder Niche") (FLAGS RLANDBIT ONBIT)
 (LDESC "One guide roller sits out of line with the others. The Lamp Test is to the west, with the Copper Cistern to the east.")
 (WEST TO WT-LAMP-TEST)
 (EAST TO WT-COPPER-CISTERN)>

<OBJECT WT-RECORDER-NICHE-PROP
 (IN WT-RECORDER-NICHE) (DESC "blue leader") (SYNONYM LEADER TAPE ROLLER) (ADJECTIVE BLUE LOOSE)
 (FDESC "You can reach a blue leader here.") (FLAGS TAKEBIT) (ACTION WT-RECORDER-NICHE-PROP-F)>

<ROOM WT-COPPER-CISTERN
 (IN ROOMS) (DESC "Copper Cistern") (FLAGS RLANDBIT ONBIT)
 (LDESC "A covered water basin is roofed in thin hammered copper. The Recorder Niche is to the west, with the Drain Loom to the north. The Sill Corridor is below.")
 (WEST TO WT-RECORDER-NICHE)
 (NORTH TO WT-DRAIN-LOOM)
 (DOWN TO WT-SILL-CORRIDOR)>

<OBJECT WT-COPPER-CISTERN-PROP
 (IN WT-COPPER-CISTERN) (DESC "float arm") (SYNONYM ARM FLOAT) (ADJECTIVE FLOAT HAMMERED COPPER)
 (FLAGS NDESCBIT) (ACTION WT-COPPER-CISTERN-PROP-F)>

; === GATE CHAMBERS ===

<ROOM WT-SILL-CORRIDOR
 (IN ROOMS) (DESC "Sill Corridor") (FLAGS RLANDBIT ONBIT)
 (LDESC "The whitewashed passage gets perceptibly narrower toward a broad wooden disk hanging at your shoulder. The Balancing Pit is to the east, with the Relief Channel to the south. The Copper Cistern is above.")
 (EAST TO WT-BALANCING-PIT)
 (SOUTH TO WT-RELIEF-CHANNEL)
 (UP TO WT-COPPER-CISTERN)>

<OBJECT WT-SILL-CORRIDOR-PROP
 (IN WT-SILL-CORRIDOR) (DESC "wooden disk") (SYNONYM DISK DISC BOARD) (ADJECTIVE WOODEN WARNING)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-SILL-CORRIDOR-PROP-F)>

<ROOM WT-BALANCING-PIT
 (IN ROOMS) (DESC "Balancing Pit") (FLAGS RLANDBIT ONBIT)
 (LDESC "A counterweight hangs one step above the concrete where the shut gate should leave it. The Sill Corridor runs west, with the Hand Latch to the east.")
 (WEST TO WT-SILL-CORRIDOR)
 (EAST TO WT-HAND-LATCH)>

<OBJECT WT-BALANCING-PIT-PROP
 (IN WT-BALANCING-PIT) (DESC "suspended weight") (SYNONYM WEIGHT COUNTERWEIGHT) (ADJECTIVE SUSPENDED CONCRETE)
 (FLAGS NDESCBIT) (ACTION WT-BALANCING-PIT-PROP-F)>

<ROOM WT-HAND-LATCH
 (IN ROOMS) (DESC "Hand Latch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two rings of brass wood-screw marks surround a hand-operated latch. The Balancing Pit is to the west, with the Bearing Walk to the south.")
 (WEST TO WT-BALANCING-PIT)
 (SOUTH TO WT-BEARING-WALK)>

<OBJECT WT-HAND-LATCH-PROP
 (IN WT-HAND-LATCH) (DESC "gate latch") (SYNONYM LATCH RELEASE) (ADJECTIVE GATE MANUAL)
 (FLAGS NDESCBIT) (ACTION WT-HAND-LATCH-PROP-F)>

<ROOM WT-RELIEF-CHANNEL
 (IN ROOMS) (DESC "Relief Channel") (FLAGS RLANDBIT ONBIT)
 (LDESC "A little jet has carved a groove around a shut bypass wheel. The Gate Tunnel stands to the east, with the Sill Corridor to the north. The Weir Bridge runs south.")
 (EAST TO WT-GATE-TUNNEL)
 (NORTH TO WT-SILL-CORRIDOR)
 (SOUTH TO WT-WEIR-BRIDGE)>

<OBJECT WT-RELIEF-CHANNEL-PROP
 (IN WT-RELIEF-CHANNEL) (DESC "relief wheel") (SYNONYM WHEEL BYPASS) (ADJECTIVE RELIEF SHUT)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-RELIEF-CHANNEL-PROP-F)>

<ROOM WT-GATE-TUNNEL
 (IN ROOMS) (DESC "Gate Tunnel") (FLAGS RLANDBIT ONBIT)
 (LDESC "The smell of river mud here is sharp as a struck match. A thin bronze bush lies where a drive shaft ran. The Relief Channel is to the west, with the Bearing Walk to the east. The Blind Opening stands to the south.")
 (WEST TO WT-RELIEF-CHANNEL)
 (EAST TO WT-BEARING-WALK)
 (SOUTH TO WT-BLIND-OPENING)>

<OBJECT WT-GATE-TUNNEL-PROP
 (IN WT-GATE-TUNNEL) (DESC "bronze collar") (SYNONYM COLLAR BUSH SHAFT) (ADJECTIVE BRONZE DRIVE)
 (FLAGS NDESCBIT) (ACTION WT-GATE-TUNNEL-PROP-F)>

<ROOM WT-BEARING-WALK
 (IN ROOMS) (DESC "Bearing Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Here the grating waves just above a steel slide marked in old enamel numbers. The Gate Tunnel stands to the west, with the Hand Latch to the north. The Baffle Yard is to the south.")
 (WEST TO WT-GATE-TUNNEL)
 (NORTH TO WT-HAND-LATCH)
 (SOUTH TO WT-BAFFLE-YARD)>

<OBJECT WT-BEARING-WALK-PROP
 (IN WT-BEARING-WALK) (DESC "bearing slide") (SYNONYM SLIDE GRATING) (ADJECTIVE BEARING STEEL)
 (FLAGS NDESCBIT) (ACTION WT-BEARING-WALK-PROP-F)>

<ROOM WT-WEIR-BRIDGE
 (IN ROOMS) (DESC "Weir Bridge") (FLAGS RLANDBIT ONBIT)
 (LDESC "A short trestle crosses the lost drain. A bucket hangs from a loose chain. The Blind Opening stands to the east, with the Relief Channel to the north.")
 (EAST TO WT-BLIND-OPENING)
 (NORTH TO WT-RELIEF-CHANNEL)>

<OBJECT WT-WEIR-BRIDGE-PROP
 (IN WT-WEIR-BRIDGE) (DESC "sounding bucket") (SYNONYM BUCKET CHAIN) (ADJECTIVE SOUNDING LOOSE)
 (FLAGS NDESCBIT) (ACTION WT-WEIR-BRIDGE-PROP-F)>

<ROOM WT-BLIND-OPENING
 (IN ROOMS) (DESC "Blind Opening") (FLAGS RLANDBIT ONBIT)
 (LDESC "Here the original portal is almost completely walled across. A small sample brick sticks starkly out of the mortar. The Weir Bridge runs west, with the Baffle Yard to the east. The Gate Tunnel stands to the north.")
 (WEST TO WT-WEIR-BRIDGE)
 (EAST TO WT-BAFFLE-YARD)
 (NORTH TO WT-GATE-TUNNEL)>

<OBJECT WT-BLIND-OPENING-PROP
 (IN WT-BLIND-OPENING) (DESC "sample brick") (SYNONYM BRICK PATCH) (ADJECTIVE SAMPLE)
 (FLAGS NDESCBIT) (ACTION WT-BLIND-OPENING-PROP-F)>

<ROOM WT-BAFFLE-YARD
 (IN ROOMS) (DESC "Baffle Yard") (FLAGS RLANDBIT ONBIT)
 (LDESC "Flowing air flattens soggy leaves against a low screen, then falls completely quiet. The Blind Opening stands to the west, with the Bearing Walk to the north. The Bypass Stair continues up.")
 (WEST TO WT-BLIND-OPENING)
 (NORTH TO WT-BEARING-WALK)
 (UP TO WT-BYPASS-STAIR)>

<OBJECT WT-BAFFLE-YARD-PROP
 (IN WT-BAFFLE-YARD) (DESC "mesh baffle") (SYNONYM BAFFLE SCREEN) (ADJECTIVE MESH LOW)
 (FLAGS NDESCBIT) (ACTION WT-BAFFLE-YARD-PROP-F)>

; === OUTSIDE WITNESS NETWORK ===

<ROOM WT-SIGNAL-SHELTER
 (IN ROOMS) (DESC "Signal Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "A frosted shelter light makes the painted numbers seem to float above the bench. The Watch Walk runs east, with Ferryman's Steps to the south. The Landing is below.")
 (EAST TO WT-WATCH-WALK)
 (SOUTH TO WT-FERRYMAN-S-STEPS)
 (DOWN TO PUMP-LANDING)>

<OBJECT WT-SIGNAL-SHELTER-PROP
 (IN WT-SIGNAL-SHELTER) (DESC "splintered bench") (SYNONYM BENCH SHELTER) (ADJECTIVE SPLINTERED)
 (FLAGS NDESCBIT) (ACTION WT-SIGNAL-SHELTER-PROP-F)>

<ROOM WT-WATCH-WALK
 (IN ROOMS) (DESC "Watch Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Fresh wire passes above an old mechanical alarm. The two do not touch. The Signal Shelter is to the west, with the Night Hut to the east.")
 (WEST TO WT-SIGNAL-SHELTER)
 (EAST TO WT-NIGHT-HUT)>

<OBJECT WT-WATCH-WALK-PROP
 (IN WT-WATCH-WALK) (DESC "alarm wire") (SYNONYM WIRE BELL ALARM) (ADJECTIVE ALARM FRESH MECHANICAL)
 (FLAGS NDESCBIT) (ACTION WT-WATCH-WALK-PROP-F)>

<ROOM WT-NIGHT-HUT
 (IN ROOMS) (DESC "Night Hut") (FLAGS RLANDBIT ONBIT)
 (LDESC "A railway peg hangs crookedly underneath a round dial. The Watch Walk runs west, with the Fog Lookout to the south.")
 (WEST TO WT-WATCH-WALK)
 (SOUTH TO WT-FOG-LOOKOUT)>

<OBJECT WT-NIGHT-HUT-PROP
 (IN WT-NIGHT-HUT) (DESC "railway cap") (SYNONYM CAP DIAL) (ADJECTIVE RAILWAY ROUND)
 (FDESC "You can reach a railway cap here.") (FLAGS TAKEBIT) (ACTION WT-NIGHT-HUT-PROP-F)>

<ROOM WT-FERRYMAN-S-STEPS
 (IN ROOMS) (DESC "Ferryman's Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bottom step is dry. A blue beam has been dragged across the upper step to keep out a vehicle. The Boat Office is to the east, with the Signal Shelter to the north. The Staithe Store is to the south.")
 (EAST TO WT-BOAT-OFFICE)
 (NORTH TO WT-SIGNAL-SHELTER)
 (SOUTH TO WT-STAITHE-STORE)>

<OBJECT WT-FERRYMAN-S-STEPS-PROP
 (IN WT-FERRYMAN-S-STEPS) (DESC "launch beam") (SYNONYM BEAM TRACK) (ADJECTIVE LAUNCH BLUE)
 (FLAGS NDESCBIT) (ACTION WT-FERRYMAN-S-STEPS-PROP-F)>

<ROOM WT-BOAT-OFFICE
 (IN ROOMS) (DESC "Boat Office") (FLAGS RLANDBIT ONBIT)
 (LDESC "A clay cup dries beside a narrow hatch, the only one of the job windows left open. Ferryman's Steps are to the west, with the Fog Lookout to the east. The tally porch is to the north.")
 (WEST TO WT-FERRYMAN-S-STEPS)
 (EAST TO WT-FOG-LOOKOUT) (NORTH TO WT-TALLY-PORCH)>

<OBJECT WT-BOAT-OFFICE-PROP
 (IN WT-BOAT-OFFICE) (DESC "job docket") (SYNONYM DOCKET ACCOUNT) (ADJECTIVE JOB RETURN)
 (FLAGS NDESCBIT READBIT) (ACTION WT-BOAT-OFFICE-PROP-F)>

<ROOM WT-FOG-LOOKOUT
 (IN ROOMS) (DESC "Fog Lookout") (FLAGS RLANDBIT ONBIT)
 (LDESC "A shutter sticks where white paint has run down into its guide. The Boat Office is to the west, with the Night Hut to the north. The Dispatch Alcove is to the south. The Rope Loft is below.")
 (WEST TO WT-BOAT-OFFICE)
 (NORTH TO WT-NIGHT-HUT)
 (SOUTH TO WT-DISPATCH-ALCOVE)
 (DOWN TO WT-ROPE-LOFT)>

<OBJECT WT-FOG-LOOKOUT-PROP
 (IN WT-FOG-LOOKOUT) (DESC "lookout shutter") (SYNONYM SHUTTER WINDOW) (ADJECTIVE LOOKOUT SMALL)
 (FLAGS NDESCBIT) (ACTION WT-FOG-LOOKOUT-PROP-F)>

<ROOM WT-STAITHE-STORE
 (IN ROOMS) (DESC "Staithe Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "The roof is too low to stand straight, but the service handrail carries on at shoulder height. The way forks east to the Boathouse and north to Ferryman's Steps.")
 (EAST TO WT-BOATHOUSE)
 (NORTH TO WT-FERRYMAN-S-STEPS)>

<OBJECT WT-STAITHE-STORE-PROP
 (IN WT-STAITHE-STORE) (DESC "service handrail") (SYNONYM HANDRAIL TUBE) (ADJECTIVE SERVICE LOW)
 (FLAGS NDESCBIT) (ACTION WT-STAITHE-STORE-PROP-F)>

<ROOM WT-BOATHOUSE
 (IN ROOMS) (DESC "Boathouse") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bench carries a tea tin with an everyday lid. Water knocks against the wall from somewhere underneath. The Staithe Store is to the west, with the Dispatch Alcove to the east. The Cup Step is to the north.")
 (WEST TO WT-STAITHE-STORE)
 (EAST TO WT-DISPATCH-ALCOVE) (NORTH TO WT-CUP-STEP)>

<OBJECT WT-BOATHOUSE-PROP
 (IN WT-BOATHOUSE) (DESC "tea tin") (SYNONYM TIN LID) (ADJECTIVE TEA)
 (FLAGS NDESCBIT) (ACTION WT-BOATHOUSE-PROP-F)>

<ROOM WT-DISPATCH-ALCOVE
 (IN ROOMS) (DESC "Dispatch Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "The corner where a fire used to burn holds an enamel microphone housing. The Boathouse is to the west, with the Fog Lookout to the north. The Quay Turn is to the east. The Public Repeater is above.")
 (WEST TO WT-BOATHOUSE)
 (NORTH TO WT-FOG-LOOKOUT)
 (UP TO WT-PUBLIC-REPEATER) (EAST TO WT-QUAY-TURN)>

<OBJECT WT-DISPATCH-ALCOVE-PROP
 (IN WT-DISPATCH-ALCOVE) (DESC "emergency horn") (SYNONYM HORN HOUSING MICROPHONE) (ADJECTIVE EMERGENCY ENAMEL)
 (FLAGS NDESCBIT) (ACTION WT-DISPATCH-ALCOVE-PROP-F)>

; === THE OLD PUBLIC LINE ===

<ROOM WT-BILLING-ROOM
 (IN ROOMS) (DESC "Billing Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "An old counter divides account windows from a weather-stripped box fixed to the wall. The Mail Cache is to the east, with the Band Chamber to the south. The Telephone Walk is below.")
 (EAST TO WT-MAIL-CACHE)
 (SOUTH TO WT-BAND-CHAMBER)
 (DOWN TO WT-TELEPHONE-WALK)>

<OBJECT WT-BILLING-ROOM-PROP
 (IN WT-BILLING-ROOM) (DESC "account ledger") (SYNONYM LEDGER BOX) (ADJECTIVE ACCOUNT WEATHER-STRIPPED)
 (FLAGS NDESCBIT READBIT) (ACTION WT-BILLING-ROOM-PROP-F)>

<ROOM WT-MAIL-CACHE
 (IN ROOMS) (DESC "Mail Cache") (FLAGS RLANDBIT ONBIT)
 (LDESC "Old carbide scratches a black corner into the underside of a battered postal rack. The Billing Room is to the west, with the Public Repeater to the east.")
 (WEST TO WT-BILLING-ROOM)
 (EAST TO WT-PUBLIC-REPEATER)>

<OBJECT WT-MAIL-CACHE-PROP
 (IN WT-MAIL-CACHE) (DESC "postmark sleeve") (SYNONYM SLEEVE RACK) (ADJECTIVE POSTMARK POSTAL BATTERED)
 (FLAGS NDESCBIT READBIT) (ACTION WT-MAIL-CACHE-PROP-F)>

<ROOM WT-PUBLIC-REPEATER
 (IN ROOMS) (DESC "Public Repeater") (FLAGS RLANDBIT ONBIT)
 (LDESC "A repeater stands in a service bracket that holds it off the damp wall. The Mail Cache is to the west, with the Proving Room to the south. The Dispatch Alcove is below.")
 (WEST TO WT-MAIL-CACHE)
 (SOUTH TO WT-PROVING-ROOM)
 (DOWN TO WT-DISPATCH-ALCOVE)>

<OBJECT WT-PUBLIC-REPEATER-PROP
 (IN WT-PUBLIC-REPEATER) (DESC "public repeater") (SYNONYM REPEATER BRACKET) (ADJECTIVE PUBLIC SERVICE)
 (FLAGS NDESCBIT) (ACTION WT-PUBLIC-REPEATER-PROP-F)>

<ROOM WT-BAND-CHAMBER
 (IN ROOMS) (DESC "Band Chamber") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is space to stand in the middle of a thick white loop of wire laid in the wall. The Line Shop is to the east, with the Billing Room to the north. The Return Vane is to the south.")
 (EAST TO WT-LINE-SHOP)
 (NORTH TO WT-BILLING-ROOM)
 (SOUTH TO WT-RETURN-VANE)>

<OBJECT WT-BAND-CHAMBER-PROP
 (IN WT-BAND-CHAMBER) (DESC "white loop") (SYNONYM LOOP BAND ANTENNA) (ADJECTIVE WHITE INSULATED)
 (FLAGS NDESCBIT) (ACTION WT-BAND-CHAMBER-PROP-F)>

<ROOM WT-LINE-SHOP
 (IN ROOMS) (DESC "Line Shop") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bench with an old planer's gouges now has a tall frame for cutting cable. The Band Chamber is to the west, with the Proving Room to the east.")
 (WEST TO WT-BAND-CHAMBER)
 (EAST TO WT-PROVING-ROOM)>

<OBJECT WT-LINE-SHOP-PROP
 (IN WT-LINE-SHOP) (DESC "service cutter") (SYNONYM CUTTER FRAME) (ADJECTIVE SERVICE CABLE)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-LINE-SHOP-PROP-F)>

<ROOM WT-PROVING-ROOM
 (IN ROOMS) (DESC "Proving Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "A round seal can be swung down over a concrete test hole. The Line Shop is to the west, with the Public Repeater to the north. The Bypass Stair stands to the south.")
 (WEST TO WT-LINE-SHOP)
 (NORTH TO WT-PUBLIC-REPEATER)
 (SOUTH TO WT-BYPASS-STAIR)>

<OBJECT WT-PROVING-ROOM-PROP
 (IN WT-PROVING-ROOM) (DESC "rubber seal") (SYNONYM SEAL HOLE) (ADJECTIVE RUBBER CONCRETE)
 (FLAGS NDESCBIT) (ACTION WT-PROVING-ROOM-PROP-F)>

<ROOM WT-RETURN-VANE
 (IN ROOMS) (DESC "Return Vane") (FLAGS RLANDBIT ONBIT)
 (LDESC "The weather-board of the open shed has been rubbed clean by one thin reaching rod. The Answer Bench is to the east, with the Band Chamber to the north.")
 (EAST TO WT-ANSWER-BENCH)
 (NORTH TO WT-BAND-CHAMBER)>

<OBJECT WT-RETURN-VANE-PROP
 (IN WT-RETURN-VANE) (DESC "return vane") (SYNONYM VANE ROD) (ADJECTIVE RETURN)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-RETURN-VANE-PROP-F)>

<ROOM WT-ANSWER-BENCH
 (IN ROOMS) (DESC "Answer Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "A spring seat dips beside a clay writing tablet covered in negatives. The Return Vane is to the west, with the Bypass Stair to the east.")
 (WEST TO WT-RETURN-VANE)
 (EAST TO WT-BYPASS-STAIR)>

<OBJECT WT-ANSWER-BENCH-PROP
 (IN WT-ANSWER-BENCH) (DESC "clay tablet") (SYNONYM TABLET SEAT) (ADJECTIVE CLAY WRITING)
 (FLAGS NDESCBIT) (ACTION WT-ANSWER-BENCH-PROP-F)>

<ROOM WT-BYPASS-STAIR
 (IN ROOMS) (DESC "Bypass Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "At the edge of the platform, a young lead plate lies on an old round banister. The way forks west to the Answer Bench and north to the Proving Room. The Baffle Yard is below.")
 (WEST TO WT-ANSWER-BENCH)
 (NORTH TO WT-PROVING-ROOM)
 (DOWN TO WT-BAFFLE-YARD)>

<OBJECT WT-BYPASS-STAIR-PROP
 (IN WT-BYPASS-STAIR) (DESC "lead plate") (SYNONYM PLATE) (ADJECTIVE LEAD YOUNG)
 (FLAGS NDESCBIT READBIT) (ACTION WT-BYPASS-STAIR-PROP-F)>

;"The tally gallery is optional. Its marks belong to people crossing,
  not to the Gate Four work order or the numbered shunt."

<ROOM WT-TALLY-PORCH (IN ROOMS) (DESC "Tally Porch") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO WT-BOAT-OFFICE) (NORTH TO WT-PEG-SHELF) (EAST TO WT-CHALK-CORRIDOR)
 (LDESC "A dry rope has been hung up leaving one loose end at the height of your wrist. Here it's easier to picture the hand that tied it than the boat it tied. Boat Office is south, the peg shelf north and the chalk corridor east.")>

<ROOM WT-PEG-SHELF (IN ROOMS) (DESC "Peg Shelf") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO WT-TALLY-PORCH) (EAST TO WT-TALLY-LANDING)
 (LDESC "A pale square on the shelf matches a board that has been set on its edge. Someone left a space to get a finger under it without scraping the paint. Tally Porch is south and the tally landing east.")>

<ROOM WT-CHALK-CORRIDOR (IN ROOMS) (DESC "Chalk Corridor") (FLAGS RLANDBIT ONBIT)
 (WEST TO WT-TALLY-PORCH) (NORTH TO WT-TALLY-LANDING) (EAST TO WT-CUP-STEP)
 (LDESC "The wall is dark with water, except for a chalk strip above the rising line. The tally porch is west, the tally landing north and Cup Step east.")>

<ROOM WT-TALLY-LANDING (IN ROOMS) (DESC "Tally Landing") (FLAGS RLANDBIT ONBIT)
 (WEST TO WT-PEG-SHELF) (SOUTH TO WT-CHALK-CORRIDOR) (EAST TO WT-VIEWING-SLIT)
 (LDESC "Two short hooks face away from you, set back where they will not catch a wet coat. The board would face the quay here, on the other side of the stone. The peg shelf is west, the chalk corridor south and the viewing slit east.")>

<ROOM WT-VIEWING-SLIT (IN ROOMS) (DESC "Viewing Slit") (FLAGS RLANDBIT ONBIT)
 (WEST TO WT-TALLY-LANDING) (SOUTH TO WT-CUP-STEP) (NORTH TO WT-QUAY-TURN)
 (LDESC "A thin slit in the stone opens at the height of a person standing in a moored boat. The tally landing is west, Cup Step south and Quay Turn north.")>

<ROOM WT-CUP-STEP (IN ROOMS) (DESC "Cup Step") (FLAGS RLANDBIT ONBIT)
 (WEST TO WT-CHALK-CORRIDOR) (NORTH TO WT-VIEWING-SLIT) (SOUTH TO WT-BOATHOUSE)
 (LDESC "A little step is wide enough for one cup and narrow enough to make you put it down carefully. The chalk corridor is west, the slit north and Boathouse south.")>

<ROOM WT-QUAY-TURN (IN ROOMS) (DESC "Quay Turn") (FLAGS RLANDBIT ONBIT)
 (WEST TO WT-DISPATCH-ALCOVE) (SOUTH TO WT-VIEWING-SLIT)
 (LDESC "The wall takes the weather here. From the turn you can see where a boat would stop. Dispatch Alcove is west, and the viewing slit is south.")>

<OBJECT WT-QUAY-ROPE (IN WT-TALLY-PORCH) (DESC "dry rope")
 (SYNONYM ROPE LINE) (ADJECTIVE DRY) (FLAGS NDESCBIT) (ACTION WT-QUAY-ROPE-F)>
<OBJECT WT-TALLY-BOARD (IN WT-PEG-SHELF) (DESC "tally board")
 (SYNONYM BOARD TALLY SIGN) (ADJECTIVE TALLY PAINTED)
 (FLAGS TURNBIT TAKEBIT READBIT) (SIZE 3) (ACTION WT-TALLY-BOARD-F)>
<OBJECT WT-BOARD-SHELF (IN WT-PEG-SHELF) (DESC "peg shelf")
 (SYNONYM SHELF PEG) (ADJECTIVE PEG) (FLAGS NDESCBIT) (ACTION WT-BOARD-SHELF-F)>
<OBJECT WT-CHALK-STRIP (IN WT-CHALK-CORRIDOR) (DESC "chalk strip")
 (SYNONYM CHALK STRIP MARKS) (ADJECTIVE CHALK)
 (FLAGS NDESCBIT READBIT) (ACTION WT-CHALK-STRIP-F)>
<OBJECT WT-TALLY-HOOKS (IN WT-TALLY-LANDING) (DESC "tally hooks")
 (SYNONYM HOOK HOOKS CLIP CLIPS) (ADJECTIVE TALLY SHORT)
 (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT) (CAPACITY 6) (ACTION WT-TALLY-HOOKS-F)>
<OBJECT WT-QUAY-SLIT (IN WT-VIEWING-SLIT) (DESC "sight slit")
 (SYNONYM SLIT SLOT OPENING) (ADJECTIVE SIGHT THIN)
 (FLAGS NDESCBIT) (ACTION WT-QUAY-SLIT-F)>
<OBJECT WT-WAITING-CUP (IN WT-CUP-STEP) (DESC "waiting cup")
 (SYNONYM CUP MUG) (ADJECTIVE WAITING CUP EMPTY)
 (FLAGS NDESCBIT) (ACTION WT-WAITING-CUP-F)>
<OBJECT WT-RISA (IN WT-QUAY-TURN) (DESC "Risa")
 (SYNONYM RISA WATCHER WARDEN) (ADJECTIVE QUAY)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN WT-RISA-F) (ACTION WT-RISA-F)>
