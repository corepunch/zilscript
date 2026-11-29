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
 (LDESC "A white porcelain backboard hangs where the fresh cable ends. Paths: east to Operator Booth; south to Meter Bank; north to Pumping station.")
 (EAST TO WT-OPERATOR-BOOTH)
 (SOUTH TO WT-METER-BANK)
 (NORTH TO PUMP-ROOM)>

<OBJECT WT-SWITCH-BAY-PROP
 (IN WT-SWITCH-BAY) (DESC "wiring chart") (SYNONYM CHART BACKBOARD) (ADJECTIVE WIRING WHITE PORCELAIN)
 (FLAGS NDESCBIT READBIT) (ACTION WT-SWITCH-BAY-PROP-F)>

<ROOM WT-OPERATOR-BOOTH
 (IN ROOMS) (DESC "Operator Booth") (FLAGS RLANDBIT ONBIT)
 (LDESC "A padded headset rests on a folded tea towel, clear of the damp wall. Paths: west to Switch Bay; east to Clock Gallery; south to Fuse Room.")
 (WEST TO WT-SWITCH-BAY)
 (EAST TO WT-CLOCK-GALLERY)
 (SOUTH TO WT-FUSE-ROOM)>

<OBJECT WT-OPERATOR-BOOTH-PROP
 (IN WT-OPERATOR-BOOTH) (DESC "cracked headset") (SYNONYM HEADSET HEADPHONES) (ADJECTIVE CRACKED PADDED)
 (FLAGS NDESCBIT) (ACTION WT-OPERATOR-BOOTH-PROP-F)>

<ROOM WT-CLOCK-GALLERY
 (IN ROOMS) (DESC "Clock Gallery") (FLAGS RLANDBIT ONBIT)
 (LDESC "Three clocks share a chain, with the middle clock turned to face the wall. Paths: west to Operator Booth; south to Cable Well.")
 (WEST TO WT-OPERATOR-BOOTH)
 (SOUTH TO WT-CABLE-WELL)>

<OBJECT WT-CLOCK-GALLERY-PROP
 (IN WT-CLOCK-GALLERY) (DESC "brass clock") (SYNONYM CLOCK CLOCKS) (ADJECTIVE BRASS MIDDLE)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-CLOCK-GALLERY-PROP-F)>

<ROOM WT-METER-BANK
 (IN ROOMS) (DESC "Meter Bank") (FLAGS RLANDBIT ONBIT)
 (LDESC "One meter stands a little proud of a row of square holes. Paths: east to Fuse Room; north to Switch Bay; south to Patch Balcony.")
 (EAST TO WT-FUSE-ROOM)
 (NORTH TO WT-SWITCH-BAY)
 (SOUTH TO WT-PATCH-BALCONY)>

<OBJECT WT-METER-BANK-PROP
 (IN WT-METER-BANK) (DESC "spare meter") (SYNONYM METER METERS NEEDLE) (ADJECTIVE SPARE WHITE)
 (FLAGS NDESCBIT) (ACTION WT-METER-BANK-PROP-F)>

<ROOM WT-FUSE-ROOM
 (IN ROOMS) (DESC "Fuse Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The wire has been lashed to an empty fuse frame rather than run behind it. Paths: west to Meter Bank; east to Cable Well; north to Operator Booth.")
 (WEST TO WT-METER-BANK)
 (EAST TO WT-CABLE-WELL)
 (NORTH TO WT-OPERATOR-BOOTH)>

<OBJECT WT-FUSE-ROOM-PROP
 (IN WT-FUSE-ROOM) (DESC "bypass fuse") (SYNONYM FUSE FRAME JUMPER) (ADJECTIVE BYPASS EMPTY COPPER)
 (FLAGS NDESCBIT) (ACTION WT-FUSE-ROOM-PROP-F)>

<ROOM WT-CABLE-WELL
 (IN ROOMS) (DESC "Cable Well") (FLAGS RLANDBIT ONBIT)
 (LDESC "The ducts bend into the floor at equal intervals, except for one that comes back up. Paths: west to Fuse Room; north to Clock Gallery; south to Telephone Walk.")
 (WEST TO WT-FUSE-ROOM)
 (NORTH TO WT-CLOCK-GALLERY)
 (SOUTH TO WT-TELEPHONE-WALK)>

<OBJECT WT-CABLE-WELL-PROP
 (IN WT-CABLE-WELL) (DESC "return duct") (SYNONYM DUCT CONDUIT DUCTS) (ADJECTIVE RETURN BROKEN)
 (FLAGS NDESCBIT) (ACTION WT-CABLE-WELL-PROP-F)>

<ROOM WT-PATCH-BALCONY
 (IN ROOMS) (DESC "Patch Balcony") (FLAGS RLANDBIT ONBIT)
 (LDESC "A balcony runs along the top of the switching frames, with a selector at eye height. Paths: east to Counter Relay; north to Meter Bank.")
 (EAST TO WT-COUNTER-RELAY)
 (NORTH TO WT-METER-BANK)>

<OBJECT WT-PATCH-BALCONY-PROP
 (IN WT-PATCH-BALCONY) (DESC "patch lever") (SYNONYM LEVER SELECTOR) (ADJECTIVE PATCH CHALK)
 (FLAGS NDESCBIT) (ACTION WT-PATCH-BALCONY-PROP-F)>

<ROOM WT-COUNTER-RELAY
 (IN ROOMS) (DESC "Counter Relay") (FLAGS RLANDBIT ONBIT)
 (LDESC "The floor hums without vibrating. A Bakelite divider keeps an air gap between the rails. Paths: west to Patch Balcony; east to Telephone Walk.")
 (WEST TO WT-PATCH-BALCONY)
 (EAST TO WT-TELEPHONE-WALK)>

<OBJECT WT-COUNTER-RELAY-PROP
 (IN WT-COUNTER-RELAY) (DESC "numbered shunt") (SYNONYM SHUNT DIVIDER) (ADJECTIVE NUMBERED BRASS BAKELITE)
 (FDESC "You can reach a numbered shunt here.") (FLAGS TAKEBIT) (ACTION WT-COUNTER-RELAY-PROP-F)>

<ROOM WT-TELEPHONE-WALK
 (IN ROOMS) (DESC "Telephone Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "A waxed cord runs behind a hand plate the size of a postcard. Paths: west to Counter Relay; north to Cable Well; up to Billing Room.")
 (WEST TO WT-COUNTER-RELAY)
 (NORTH TO WT-CABLE-WELL)
 (UP TO WT-BILLING-ROOM)>

<OBJECT WT-TELEPHONE-WALK-PROP
 (IN WT-TELEPHONE-WALK) (DESC "inspection plate") (SYNONYM PLATE CORD) (ADJECTIVE INSPECTION HAND WAXED)
 (FLAGS NDESCBIT) (ACTION WT-TELEPHONE-WALK-PROP-F)>

; === SURVEYORS' PASSAGE ===

<ROOM WT-SURVEY-LANDING
 (IN ROOMS) (DESC "Survey Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stairs flatten into a passage smelling of wet chalk, with a relief plan at the rail. Paths: east to High Mark; south to Flood Door; up to Landing.")
 (EAST TO WT-HIGH-MARK)
 (SOUTH TO WT-FLOOD-DOOR)
 (UP TO PUMP-LANDING)>

<OBJECT WT-SURVEY-LANDING-PROP
 (IN WT-SURVEY-LANDING) (DESC "raised plan") (SYNONYM PLAN MAP) (ADJECTIVE RAISED RELIEF)
 (FLAGS NDESCBIT) (ACTION WT-SURVEY-LANDING-PROP-F)>

<ROOM WT-HIGH-MARK
 (IN ROOMS) (DESC "High Mark") (FLAGS RLANDBIT ONBIT)
 (LDESC "A ruled oak stave stands ankle deep in a white mineral crust. Paths: west to Survey Landing; east to Stone Gage.")
 (WEST TO WT-SURVEY-LANDING)
 (EAST TO WT-STONE-GAGE)>

<OBJECT WT-HIGH-MARK-PROP
 (IN WT-HIGH-MARK) (DESC "oak stave") (SYNONYM STAVE MARK STAFF) (ADJECTIVE OAK RULED)
 (FLAGS NDESCBIT READBIT) (ACTION WT-HIGH-MARK-PROP-F)>

<ROOM WT-STONE-GAGE
 (IN ROOMS) (DESC "Stone Gage") (FLAGS RLANDBIT ONBIT)
 (LDESC "The wall is pale to waist level and black above it. A boxed measuring face sits halfway between. Paths: west to High Mark; south to Crack Room.")
 (WEST TO WT-HIGH-MARK)
 (SOUTH TO WT-CRACK-ROOM)>

<OBJECT WT-STONE-GAGE-PROP
 (IN WT-STONE-GAGE) (DESC "wall gauge") (SYNONYM GAUGE GAGE FACE) (ADJECTIVE WALL MEASURING BOXED)
 (FLAGS NDESCBIT) (ACTION WT-STONE-GAGE-PROP-F)>

<ROOM WT-FLOOD-DOOR
 (IN ROOMS) (DESC "Flood Door") (FLAGS RLANDBIT ONBIT)
 (LDESC "Here the raised granite sill is big enough to stand on with both feet. Paths: east to Survey Bed; north to Survey Landing; south to Outflow Bend.")
 (EAST TO WT-SURVEY-BED)
 (NORTH TO WT-SURVEY-LANDING)
 (SOUTH TO WT-OUTFLOW-BEND)>

<OBJECT WT-FLOOD-DOOR-PROP
 (IN WT-FLOOD-DOOR) (DESC "iron tidegate") (SYNONYM TIDEGATE DOOR SILL) (ADJECTIVE IRON CAST GRANITE)
 (FLAGS NDESCBIT) (ACTION WT-FLOOD-DOOR-PROP-F)>

<ROOM WT-SURVEY-BED
 (IN ROOMS) (DESC "Survey Bed") (FLAGS RLANDBIT ONBIT)
 (LDESC "Copper marks have been pressed into the mouth of a dry channel. Paths: west to Flood Door; east to Crack Room; south to Roost.")
 (WEST TO WT-FLOOD-DOOR)
 (EAST TO WT-CRACK-ROOM)
 (SOUTH TO WT-ROOST)>

<OBJECT WT-SURVEY-BED-PROP
 (IN WT-SURVEY-BED) (DESC "datum peg") (SYNONYM PEG STUD MARKS) (ADJECTIVE DATUM COPPER REFERENCE)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-SURVEY-BED-PROP-F)>

<ROOM WT-CRACK-ROOM
 (IN ROOMS) (DESC "Crack Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Every hairline leads to a sheet of glass clipped over one joint. Paths: west to Survey Bed; north to Stone Gage; south to Map Cabinet; up to Island Approach.")
 (WEST TO WT-SURVEY-BED)
 (NORTH TO WT-STONE-GAGE)
 (SOUTH TO WT-MAP-CABINET)
 (UP TO WT-ISLAND-APPROACH)>

<OBJECT WT-CRACK-ROOM-PROP
 (IN WT-CRACK-ROOM) (DESC "travel glass") (SYNONYM GLASS GAUGE SHEET) (ADJECTIVE TRAVEL MICROMETER)
 (FLAGS NDESCBIT) (ACTION WT-CRACK-ROOM-PROP-F)>

<ROOM WT-OUTFLOW-BEND
 (IN ROOMS) (DESC "Outflow Bend") (FLAGS RLANDBIT ONBIT)
 (LDESC "The channel curves into a set of deep spoon marks. A rubber bellows is left pinned under a block. Paths: east to Roost; north to Flood Door.")
 (EAST TO WT-ROOST)
 (NORTH TO WT-FLOOD-DOOR)>

<OBJECT WT-OUTFLOW-BEND-PROP
 (IN WT-OUTFLOW-BEND) (DESC "test bellows") (SYNONYM BELLOWS PIPE) (ADJECTIVE TEST RUBBER DRY)
 (FLAGS NDESCBIT) (ACTION WT-OUTFLOW-BEND-PROP-F)>

<ROOM WT-ROOST
 (IN ROOMS) (DESC "Roost") (FLAGS RLANDBIT ONBIT)
 (LDESC "High on the walkway a line of tiny white marks stops at a painted rung. Paths: west to Outflow Bend; east to Map Cabinet; north to Survey Bed.")
 (WEST TO WT-OUTFLOW-BEND)
 (EAST TO WT-MAP-CABINET)
 (NORTH TO WT-SURVEY-BED)>

<OBJECT WT-ROOST-PROP
 (IN WT-ROOST) (DESC "height strip") (SYNONYM STRIP MARKS RUNGS) (ADJECTIVE HEIGHT PAINTED)
 (FLAGS NDESCBIT READBIT) (ACTION WT-ROOST-PROP-F)>

<ROOM WT-MAP-CABINET
 (IN ROOMS) (DESC "Map Cabinet") (FLAGS RLANDBIT ONBIT)
 (LDESC "A steel map cabinet stands closed under a little enamel mushroom of light. Paths: west to Roost; north to Crack Room; south to Instruction Hall.")
 (WEST TO WT-ROOST)
 (NORTH TO WT-CRACK-ROOM)
 (SOUTH TO WT-INSTRUCTION-HALL)>

<OBJECT WT-MAP-CABINET-PROP
 (IN WT-MAP-CABINET) (DESC "steel cabinet") (SYNONYM CABINET TRACING) (ADJECTIVE STEEL MAP)
 (FLAGS NDESCBIT) (ACTION WT-MAP-CABINET-PROP-F)>

; === TRAINING RANGE ===

<ROOM WT-INSTRUCTION-HALL
 (IN ROOMS) (DESC "Instruction Hall") (FLAGS RLANDBIT ONBIT)
 (LDESC "Rubber footprints stop at a waist-high demonstration stand. Paths: east to Hearing Bench; south to Lifeline Store; north to Map Cabinet.")
 (EAST TO WT-HEARING-BENCH)
 (SOUTH TO WT-LIFELINE-STORE)
 (NORTH TO WT-MAP-CABINET)>

<OBJECT WT-INSTRUCTION-HALL-PROP
 (IN WT-INSTRUCTION-HALL) (DESC "demonstration stand") (SYNONYM STAND RIG) (ADJECTIVE DEMONSTRATION MOCK)
 (FLAGS NDESCBIT) (ACTION WT-INSTRUCTION-HALL-PROP-F)>

<ROOM WT-HEARING-BENCH
 (IN ROOMS) (DESC "Hearing Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "Cotton wool has gone yellow in the cups of a tabletop hearing rig. Paths: west to Instruction Hall; east to Rescue Mockup.")
 (WEST TO WT-INSTRUCTION-HALL)
 (EAST TO WT-RESCUE-MOCKUP)>

<OBJECT WT-HEARING-BENCH-PROP
 (IN WT-HEARING-BENCH) (DESC "hearing fork") (SYNONYM FORK RIG) (ADJECTIVE HEARING TABLETOP)
 (FLAGS NDESCBIT) (ACTION WT-HEARING-BENCH-PROP-F)>

<ROOM WT-RESCUE-MOCKUP
 (IN ROOMS) (DESC "Rescue Mockup") (FLAGS RLANDBIT ONBIT)
 (LDESC "A dry manhole sits in a plywood floor. A harness is stretched out beside it. Paths: west to Hearing Bench; south to Breathing Rig.")
 (WEST TO WT-HEARING-BENCH)
 (SOUTH TO WT-BREATHING-RIG)>

<OBJECT WT-RESCUE-MOCKUP-PROP
 (IN WT-RESCUE-MOCKUP) (DESC "rescue harness") (SYNONYM HARNESS WEBBING) (ADJECTIVE RESCUE RETURN)
 (FLAGS NDESCBIT) (ACTION WT-RESCUE-MOCKUP-PROP-F)>

<ROOM WT-LIFELINE-STORE
 (IN ROOMS) (DESC "Lifeline Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "A small winding drum stands where the line could be reeled out without crossing the doorway. Paths: east to Instructor Box; north to Instruction Hall; south to Launch Gantry.")
 (EAST TO WT-INSTRUCTOR-BOX)
 (NORTH TO WT-INSTRUCTION-HALL)
 (SOUTH TO WT-LAUNCH-GANTRY)>

<OBJECT WT-LIFELINE-STORE-PROP
 (IN WT-LIFELINE-STORE) (DESC "winding drum") (SYNONYM DRUM CRANK WINCH) (ADJECTIVE WINDING SMALL)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-LIFELINE-STORE-PROP-F)>

<ROOM WT-INSTRUCTOR-BOX
 (IN ROOMS) (DESC "Instructor Box") (FLAGS RLANDBIT ONBIT)
 (LDESC "A tin pointer has been pinned beside the stub of a marked-up slate. Paths: west to Lifeline Store; east to Breathing Rig.")
 (WEST TO WT-LIFELINE-STORE)
 (EAST TO WT-BREATHING-RIG)>

<OBJECT WT-INSTRUCTOR-BOX-PROP
 (IN WT-INSTRUCTOR-BOX) (DESC "instruction slate") (SYNONYM SLATE POINTER) (ADJECTIVE INSTRUCTION TIN MARKED)
 (FLAGS NDESCBIT READBIT) (ACTION WT-INSTRUCTOR-BOX-PROP-F)>

<ROOM WT-BREATHING-RIG
 (IN ROOMS) (DESC "Breathing Rig") (FLAGS RLANDBIT ONBIT)
 (LDESC "A canvas hood sags beside a gauge thick with dust. Paths: west to Instructor Box; north to Rescue Mockup; south to Assessment Desk.")
 (WEST TO WT-INSTRUCTOR-BOX)
 (NORTH TO WT-RESCUE-MOCKUP)
 (SOUTH TO WT-ASSESSMENT-DESK)>

<OBJECT WT-BREATHING-RIG-PROP
 (IN WT-BREATHING-RIG) (DESC "canvas hood") (SYNONYM HOOD PATCH) (ADJECTIVE CANVAS)
 (FLAGS NDESCBIT) (ACTION WT-BREATHING-RIG-PROP-F)>

<ROOM WT-LAUNCH-GANTRY
 (IN ROOMS) (DESC "Launch Gantry") (FLAGS RLANDBIT ONBIT)
 (LDESC "The little boat trainer hangs from a monorail painted yellow down one side. Paths: east to Washdown Rack; north to Lifeline Store.")
 (EAST TO WT-WASHDOWN-RACK)
 (NORTH TO WT-LIFELINE-STORE)>

<OBJECT WT-LAUNCH-GANTRY-PROP
 (IN WT-LAUNCH-GANTRY) (DESC "launch catch") (SYNONYM CATCH SPRING) (ADJECTIVE LAUNCH SPRING)
 (FLAGS NDESCBIT) (ACTION WT-LAUNCH-GANTRY-PROP-F)>

<ROOM WT-WASHDOWN-RACK
 (IN ROOMS) (DESC "Washdown Rack") (FLAGS RLANDBIT ONBIT)
 (LDESC "A narrow shelf under bent spray heads has a clean square between old water marks. Paths: west to Launch Gantry; east to Assessment Desk.")
 (WEST TO WT-LAUNCH-GANTRY)
 (EAST TO WT-ASSESSMENT-DESK)>

<OBJECT WT-WASHDOWN-RACK-PROP
 (IN WT-WASHDOWN-RACK) (DESC "name patch") (SYNONYM PATCH RACK SHELF) (ADJECTIVE NAME WHITE CLOTH)
 (FDESC "You can reach a name patch here.") (FLAGS TAKEBIT) (ACTION WT-WASHDOWN-RACK-PROP-F)>

<ROOM WT-ASSESSMENT-DESK
 (IN ROOMS) (DESC "Assessment Desk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The inventory count is scratched into an iron frame that is bolted directly to the wall. Paths: west to Washdown Rack; north to Breathing Rig.")
 (WEST TO WT-WASHDOWN-RACK)
 (NORTH TO WT-BREATHING-RIG)>

<OBJECT WT-ASSESSMENT-DESK-PROP
 (IN WT-ASSESSMENT-DESK) (DESC "training register") (SYNONYM REGISTER FRAME) (ADJECTIVE TRAINING IRON SAFETY)
 (FLAGS NDESCBIT READBIT) (ACTION WT-ASSESSMENT-DESK-PROP-F)>

; === LITTLE ISLAND ===

<ROOM WT-ISLAND-APPROACH
 (IN ROOMS) (DESC "Island Approach") (FLAGS RLANDBIT ONBIT)
 (LDESC "The station shrinks behind you through a round hatch. A wind-split marker hangs over the short crossing. Paths: east to Rubble Slip; south to Reed Bed; down to Crack Room.")
 (EAST TO WT-RUBBLE-SLIP)
 (SOUTH TO WT-REED-BED)
 (DOWN TO WT-CRACK-ROOM)>

<OBJECT WT-ISLAND-APPROACH-PROP
 (IN WT-ISLAND-APPROACH) (DESC "split marker") (SYNONYM MARKER PLATE) (ADJECTIVE SPLIT WIND-SPLIT IRON)
 (FLAGS NDESCBIT READBIT) (ACTION WT-ISLAND-APPROACH-PROP-F)>

<ROOM WT-RUBBLE-SLIP
 (IN ROOMS) (DESC "Rubble Slip") (FLAGS RLANDBIT ONBIT)
 (LDESC "Small stones have been brushed out of the launch track by a heavy rubber shoe. Paths: west to Island Approach; east to Samplers' Nook.")
 (WEST TO WT-ISLAND-APPROACH)
 (EAST TO WT-SAMPLERS-NOOK)>

<OBJECT WT-RUBBLE-SLIP-PROP
 (IN WT-RUBBLE-SLIP) (DESC "iron cradle") (SYNONYM CRADLE TRACK) (ADJECTIVE IRON SLOPING)
 (FLAGS NDESCBIT) (ACTION WT-RUBBLE-SLIP-PROP-F)>

<ROOM WT-SAMPLERS-NOOK
 (IN ROOMS) (DESC "Samplers' Nook") (FLAGS RLANDBIT ONBIT)
 (LDESC "A sampler with a black socket is clipped to the slate wall. Paths: west to Rubble Slip; south to Hide of Bells.")
 (WEST TO WT-RUBBLE-SLIP)
 (SOUTH TO WT-HIDE-OF-BELLS)>

<OBJECT WT-SAMPLERS-NOOK-PROP
 (IN WT-SAMPLERS-NOOK) (DESC "sampler knob") (SYNONYM KNOB SOCKET SAMPLER) (ADJECTIVE SAMPLER BLACK)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-SAMPLERS-NOOK-PROP-F)>

<ROOM WT-REED-BED
 (IN ROOMS) (DESC "Reed Bed") (FLAGS RLANDBIT ONBIT)
 (LDESC "The reedy edge of a gravel ledge moves from east to west without any wind. Paths: east to Span Footing; north to Island Approach; south to Rescue Slip.")
 (EAST TO WT-SPAN-FOOTING)
 (NORTH TO WT-ISLAND-APPROACH)
 (SOUTH TO WT-RESCUE-SLIP)>

<OBJECT WT-REED-BED-PROP
 (IN WT-REED-BED) (DESC "reed screen") (SYNONYM SCREEN TIE REEDS) (ADJECTIVE REED WILLOW)
 (FLAGS NDESCBIT) (ACTION WT-REED-BED-PROP-F)>

<ROOM WT-SPAN-FOOTING
 (IN ROOMS) (DESC "Span Footing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A brass bearing foot is polished by an almost invisible run of water. Paths: west to Reed Bed; east to Hide of Bells.")
 (WEST TO WT-REED-BED)
 (EAST TO WT-HIDE-OF-BELLS)>

<OBJECT WT-SPAN-FOOTING-PROP
 (IN WT-SPAN-FOOTING) (DESC "bearing foot") (SYNONYM FOOT BEARING) (ADJECTIVE BEARING BRASS)
 (FLAGS NDESCBIT) (ACTION WT-SPAN-FOOTING-PROP-F)>

<ROOM WT-HIDE-OF-BELLS
 (IN ROOMS) (DESC "Hide of Bells") (FLAGS RLANDBIT ONBIT)
 (LDESC "A child's glass jar has been set upside down over an electric bell. Paths: west to Span Footing; north to Samplers' Nook; south to Shingle Perch.")
 (WEST TO WT-SPAN-FOOTING)
 (NORTH TO WT-SAMPLERS-NOOK)
 (SOUTH TO WT-SHINGLE-PERCH)>

<OBJECT WT-HIDE-OF-BELLS-PROP
 (IN WT-HIDE-OF-BELLS) (DESC "glass jar") (SYNONYM JAR BELL) (ADJECTIVE GLASS ELECTRIC)
 (FLAGS NDESCBIT) (ACTION WT-HIDE-OF-BELLS-PROP-F)>

<ROOM WT-RESCUE-SLIP
 (IN ROOMS) (DESC "Rescue Slip") (FLAGS RLANDBIT ONBIT)
 (LDESC "The floor slopes toward a narrow landing and carries a long rubber skid mark. Paths: east to Rope Loft; north to Reed Bed.")
 (EAST TO WT-ROPE-LOFT)
 (NORTH TO WT-REED-BED)>

<OBJECT WT-RESCUE-SLIP-PROP
 (IN WT-RESCUE-SLIP) (DESC "ring buoy") (SYNONYM BUOY ROPE) (ADJECTIVE RING LIFEBUOY)
 (FLAGS NDESCBIT) (ACTION WT-RESCUE-SLIP-PROP-F)>

<ROOM WT-ROPE-LOFT
 (IN ROOMS) (DESC "Rope Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "Up here is the first dry rope in the station. A rolled jacket sits where the slates meet. Paths: west to Rescue Slip; east to Shingle Perch; up to Fog Lookout.")
 (WEST TO WT-RESCUE-SLIP)
 (EAST TO WT-SHINGLE-PERCH)
 (UP TO WT-FOG-LOOKOUT)>

<OBJECT WT-ROPE-LOFT-PROP
 (IN WT-ROPE-LOFT) (DESC "rolled jacket") (SYNONYM JACKET CUFF) (ADJECTIVE ROLLED)
 (FLAGS NDESCBIT) (ACTION WT-ROPE-LOFT-PROP-F)>

<ROOM WT-SHINGLE-PERCH
 (IN ROOMS) (DESC "Shingle Perch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pebbles click below without disappearing beneath the surface. A vane brushes the parapet. Paths: west to Rope Loft; north to Hide of Bells; east to Relay Stair.")
 (WEST TO WT-ROPE-LOFT)
 (NORTH TO WT-HIDE-OF-BELLS)
 (EAST TO WT-RELAY-STAIR)>

<OBJECT WT-SHINGLE-PERCH-PROP
 (IN WT-SHINGLE-PERCH) (DESC "parapet vane") (SYNONYM VANE PLATE) (ADJECTIVE PARAPET SHORT)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-SHINGLE-PERCH-PROP-F)>

; === SIGNAL DEPOT ===

<ROOM WT-RELAY-STAIR
 (IN ROOMS) (DESC "Relay Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stair nosing is copper all the way up. One step has a row of little black coils pinned to it. Paths: east to Message Landing; south to Interlock Cage; west to Shingle Perch.")
 (EAST TO WT-MESSAGE-LANDING)
 (SOUTH TO WT-INTERLOCK-CAGE)
 (WEST TO WT-SHINGLE-PERCH)>

<OBJECT WT-RELAY-STAIR-PROP
 (IN WT-RELAY-STAIR) (DESC "induction coil") (SYNONYM COIL COILS) (ADJECTIVE INDUCTION BLACK)
 (FLAGS NDESCBIT) (ACTION WT-RELAY-STAIR-PROP-F)>

<ROOM WT-MESSAGE-LANDING
 (IN ROOMS) (DESC "Message Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A tin lip sticks out under a numbered window. Behind it a fresh paper strip moves slowly... or seems to. Paths: west to Relay Stair; east to Capstan Crown; south to Call Register.")
 (WEST TO WT-RELAY-STAIR)
 (EAST TO WT-CAPSTAN-CROWN)
 (SOUTH TO WT-CALL-REGISTER)>

<OBJECT WT-MESSAGE-LANDING-PROP
 (IN WT-MESSAGE-LANDING) (DESC "teletype slip") (SYNONYM SLIP STRIP CARRIAGE) (ADJECTIVE TELETYPE PAPER TIN)
 (FLAGS NDESCBIT READBIT) (ACTION WT-MESSAGE-LANDING-PROP-F)>

<ROOM WT-CAPSTAN-CROWN
 (IN ROOMS) (DESC "Capstan Crown") (FLAGS RLANDBIT ONBIT)
 (LDESC "A flat roof opens just enough for a squat spindle that has rubbed against the tiles. Paths: west to Message Landing; south to Drain Loom.")
 (WEST TO WT-MESSAGE-LANDING)
 (SOUTH TO WT-DRAIN-LOOM)>

<OBJECT WT-CAPSTAN-CROWN-PROP
 (IN WT-CAPSTAN-CROWN) (DESC "roof capstan") (SYNONYM CAPSTAN SPINDLE) (ADJECTIVE ROOF SQUAT)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-CAPSTAN-CROWN-PROP-F)>

<ROOM WT-INTERLOCK-CAGE
 (IN ROOMS) (DESC "Interlock Cage") (FLAGS RLANDBIT ONBIT)
 (LDESC "A network of bronze rods ends in one short catch like a crooked finger. Paths: east to Call Register; north to Relay Stair; south to Lamp Test.")
 (EAST TO WT-CALL-REGISTER)
 (NORTH TO WT-RELAY-STAIR)
 (SOUTH TO WT-LAMP-TEST)>

<OBJECT WT-INTERLOCK-CAGE-PROP
 (IN WT-INTERLOCK-CAGE) (DESC "interlock pawl") (SYNONYM PAWL CATCH ROD) (ADJECTIVE INTERLOCK BRONZE)
 (FLAGS NDESCBIT) (ACTION WT-INTERLOCK-CAGE-PROP-F)>

<ROOM WT-CALL-REGISTER
 (IN ROOMS) (DESC "Call Register") (FLAGS RLANDBIT ONBIT)
 (LDESC "A lit porcelain panel has a reflected line where every little screw head looks doubled. Paths: west to Interlock Cage; east to Drain Loom; north to Message Landing.")
 (WEST TO WT-INTERLOCK-CAGE)
 (EAST TO WT-DRAIN-LOOM)
 (NORTH TO WT-MESSAGE-LANDING)>

<OBJECT WT-CALL-REGISTER-PROP
 (IN WT-CALL-REGISTER) (DESC "call counter") (SYNONYM COUNTER PANEL) (ADJECTIVE CALL PORCELAIN LIT)
 (FLAGS NDESCBIT READBIT) (ACTION WT-CALL-REGISTER-PROP-F)>

<ROOM WT-DRAIN-LOOM
 (IN ROOMS) (DESC "Drain Loom") (FLAGS RLANDBIT ONBIT)
 (LDESC "Here the wire turns from green to brown along a set of horizontal fingers. Paths: west to Call Register; north to Capstan Crown; south to Copper Cistern.")
 (WEST TO WT-CALL-REGISTER)
 (NORTH TO WT-CAPSTAN-CROWN)
 (SOUTH TO WT-COPPER-CISTERN)>

<OBJECT WT-DRAIN-LOOM-PROP
 (IN WT-DRAIN-LOOM) (DESC "copper comb") (SYNONYM COMB LOOM) (ADJECTIVE COPPER)
 (FLAGS NDESCBIT) (ACTION WT-DRAIN-LOOM-PROP-F)>

<ROOM WT-LAMP-TEST
 (IN ROOMS) (DESC "Lamp Test") (FLAGS RLANDBIT ONBIT)
 (LDESC "A single emergency lightbulb stands in a ruined socket box. Paths: east to Recorder Niche; north to Interlock Cage.")
 (EAST TO WT-RECORDER-NICHE)
 (NORTH TO WT-INTERLOCK-CAGE)>

<OBJECT WT-LAMP-TEST-PROP
 (IN WT-LAMP-TEST) (DESC "amber lamp") (SYNONYM LAMP LIGHTBULB SOCKET) (ADJECTIVE AMBER EMERGENCY)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-LAMP-TEST-PROP-F)>

<ROOM WT-RECORDER-NICHE
 (IN ROOMS) (DESC "Recorder Niche") (FLAGS RLANDBIT ONBIT)
 (LDESC "One guide roller sits out of line with the others. Paths: west to Lamp Test; east to Copper Cistern.")
 (WEST TO WT-LAMP-TEST)
 (EAST TO WT-COPPER-CISTERN)>

<OBJECT WT-RECORDER-NICHE-PROP
 (IN WT-RECORDER-NICHE) (DESC "blue leader") (SYNONYM LEADER TAPE ROLLER) (ADJECTIVE BLUE LOOSE)
 (FDESC "You can reach a blue leader here.") (FLAGS TAKEBIT) (ACTION WT-RECORDER-NICHE-PROP-F)>

<ROOM WT-COPPER-CISTERN
 (IN ROOMS) (DESC "Copper Cistern") (FLAGS RLANDBIT ONBIT)
 (LDESC "A covered water basin is roofed in thin hammered copper. Paths: west to Recorder Niche; north to Drain Loom; down to Sill Corridor.")
 (WEST TO WT-RECORDER-NICHE)
 (NORTH TO WT-DRAIN-LOOM)
 (DOWN TO WT-SILL-CORRIDOR)>

<OBJECT WT-COPPER-CISTERN-PROP
 (IN WT-COPPER-CISTERN) (DESC "float arm") (SYNONYM ARM FLOAT) (ADJECTIVE FLOAT HAMMERED COPPER)
 (FLAGS NDESCBIT) (ACTION WT-COPPER-CISTERN-PROP-F)>

; === GATE CHAMBERS ===

<ROOM WT-SILL-CORRIDOR
 (IN ROOMS) (DESC "Sill Corridor") (FLAGS RLANDBIT ONBIT)
 (LDESC "The whitewashed passage gets perceptibly narrower toward a broad wooden disk hanging at your shoulder. Paths: east to Balancing Pit; south to Relief Channel; up to Copper Cistern.")
 (EAST TO WT-BALANCING-PIT)
 (SOUTH TO WT-RELIEF-CHANNEL)
 (UP TO WT-COPPER-CISTERN)>

<OBJECT WT-SILL-CORRIDOR-PROP
 (IN WT-SILL-CORRIDOR) (DESC "wooden disk") (SYNONYM DISK DISC BOARD) (ADJECTIVE WOODEN WARNING)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-SILL-CORRIDOR-PROP-F)>

<ROOM WT-BALANCING-PIT
 (IN ROOMS) (DESC "Balancing Pit") (FLAGS RLANDBIT ONBIT)
 (LDESC "A counterweight hangs one step above the concrete where the shut gate should leave it. Paths: west to Sill Corridor; east to Hand Latch.")
 (WEST TO WT-SILL-CORRIDOR)
 (EAST TO WT-HAND-LATCH)>

<OBJECT WT-BALANCING-PIT-PROP
 (IN WT-BALANCING-PIT) (DESC "suspended weight") (SYNONYM WEIGHT COUNTERWEIGHT) (ADJECTIVE SUSPENDED CONCRETE)
 (FLAGS NDESCBIT) (ACTION WT-BALANCING-PIT-PROP-F)>

<ROOM WT-HAND-LATCH
 (IN ROOMS) (DESC "Hand Latch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two rings of brass wood-screw marks surround a hand-operated latch. Paths: west to Balancing Pit; south to Bearing Walk.")
 (WEST TO WT-BALANCING-PIT)
 (SOUTH TO WT-BEARING-WALK)>

<OBJECT WT-HAND-LATCH-PROP
 (IN WT-HAND-LATCH) (DESC "gate latch") (SYNONYM LATCH RELEASE) (ADJECTIVE GATE MANUAL)
 (FLAGS NDESCBIT) (ACTION WT-HAND-LATCH-PROP-F)>

<ROOM WT-RELIEF-CHANNEL
 (IN ROOMS) (DESC "Relief Channel") (FLAGS RLANDBIT ONBIT)
 (LDESC "A little jet has carved a groove around a shut bypass wheel. Paths: east to Gate Tunnel; north to Sill Corridor; south to Weir Bridge.")
 (EAST TO WT-GATE-TUNNEL)
 (NORTH TO WT-SILL-CORRIDOR)
 (SOUTH TO WT-WEIR-BRIDGE)>

<OBJECT WT-RELIEF-CHANNEL-PROP
 (IN WT-RELIEF-CHANNEL) (DESC "relief wheel") (SYNONYM WHEEL BYPASS) (ADJECTIVE RELIEF SHUT)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-RELIEF-CHANNEL-PROP-F)>

<ROOM WT-GATE-TUNNEL
 (IN ROOMS) (DESC "Gate Tunnel") (FLAGS RLANDBIT ONBIT)
 (LDESC "The smell of river mud here is sharp as a struck match. A thin bronze bush lies where a drive shaft ran. Paths: west to Relief Channel; east to Bearing Walk; south to Blind Opening.")
 (WEST TO WT-RELIEF-CHANNEL)
 (EAST TO WT-BEARING-WALK)
 (SOUTH TO WT-BLIND-OPENING)>

<OBJECT WT-GATE-TUNNEL-PROP
 (IN WT-GATE-TUNNEL) (DESC "bronze collar") (SYNONYM COLLAR BUSH SHAFT) (ADJECTIVE BRONZE DRIVE)
 (FLAGS NDESCBIT) (ACTION WT-GATE-TUNNEL-PROP-F)>

<ROOM WT-BEARING-WALK
 (IN ROOMS) (DESC "Bearing Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Here the grating waves just above a steel slide marked in old enamel numbers. Paths: west to Gate Tunnel; north to Hand Latch; south to Baffle Yard.")
 (WEST TO WT-GATE-TUNNEL)
 (NORTH TO WT-HAND-LATCH)
 (SOUTH TO WT-BAFFLE-YARD)>

<OBJECT WT-BEARING-WALK-PROP
 (IN WT-BEARING-WALK) (DESC "bearing slide") (SYNONYM SLIDE GRATING) (ADJECTIVE BEARING STEEL)
 (FLAGS NDESCBIT) (ACTION WT-BEARING-WALK-PROP-F)>

<ROOM WT-WEIR-BRIDGE
 (IN ROOMS) (DESC "Weir Bridge") (FLAGS RLANDBIT ONBIT)
 (LDESC "A short trestle crosses the lost drain. A bucket hangs from a loose chain. Paths: east to Blind Opening; north to Relief Channel.")
 (EAST TO WT-BLIND-OPENING)
 (NORTH TO WT-RELIEF-CHANNEL)>

<OBJECT WT-WEIR-BRIDGE-PROP
 (IN WT-WEIR-BRIDGE) (DESC "sounding bucket") (SYNONYM BUCKET CHAIN) (ADJECTIVE SOUNDING LOOSE)
 (FLAGS NDESCBIT) (ACTION WT-WEIR-BRIDGE-PROP-F)>

<ROOM WT-BLIND-OPENING
 (IN ROOMS) (DESC "Blind Opening") (FLAGS RLANDBIT ONBIT)
 (LDESC "Here the original portal is almost completely walled across. A small sample brick sticks starkly out of the mortar. Paths: west to Weir Bridge; east to Baffle Yard; north to Gate Tunnel.")
 (WEST TO WT-WEIR-BRIDGE)
 (EAST TO WT-BAFFLE-YARD)
 (NORTH TO WT-GATE-TUNNEL)>

<OBJECT WT-BLIND-OPENING-PROP
 (IN WT-BLIND-OPENING) (DESC "sample brick") (SYNONYM BRICK PATCH) (ADJECTIVE SAMPLE)
 (FLAGS NDESCBIT) (ACTION WT-BLIND-OPENING-PROP-F)>

<ROOM WT-BAFFLE-YARD
 (IN ROOMS) (DESC "Baffle Yard") (FLAGS RLANDBIT ONBIT)
 (LDESC "Flowing air flattens soggy leaves against a low screen, then falls completely quiet. Paths: west to Blind Opening; north to Bearing Walk; up to Bypass Stair.")
 (WEST TO WT-BLIND-OPENING)
 (NORTH TO WT-BEARING-WALK)
 (UP TO WT-BYPASS-STAIR)>

<OBJECT WT-BAFFLE-YARD-PROP
 (IN WT-BAFFLE-YARD) (DESC "mesh baffle") (SYNONYM BAFFLE SCREEN) (ADJECTIVE MESH LOW)
 (FLAGS NDESCBIT) (ACTION WT-BAFFLE-YARD-PROP-F)>

; === OUTSIDE WITNESS NETWORK ===

<ROOM WT-SIGNAL-SHELTER
 (IN ROOMS) (DESC "Signal Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "A frosted shelter light makes the painted numbers seem to float above the bench. Paths: east to Watch Walk; south to Ferryman's Steps; down to Landing.")
 (EAST TO WT-WATCH-WALK)
 (SOUTH TO WT-FERRYMAN-S-STEPS)
 (DOWN TO PUMP-LANDING)>

<OBJECT WT-SIGNAL-SHELTER-PROP
 (IN WT-SIGNAL-SHELTER) (DESC "splintered bench") (SYNONYM BENCH SHELTER) (ADJECTIVE SPLINTERED)
 (FLAGS NDESCBIT) (ACTION WT-SIGNAL-SHELTER-PROP-F)>

<ROOM WT-WATCH-WALK
 (IN ROOMS) (DESC "Watch Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Fresh wire passes above an old mechanical alarm. The two do not touch. Paths: west to Signal Shelter; east to Night Hut.")
 (WEST TO WT-SIGNAL-SHELTER)
 (EAST TO WT-NIGHT-HUT)>

<OBJECT WT-WATCH-WALK-PROP
 (IN WT-WATCH-WALK) (DESC "alarm wire") (SYNONYM WIRE BELL ALARM) (ADJECTIVE ALARM FRESH MECHANICAL)
 (FLAGS NDESCBIT) (ACTION WT-WATCH-WALK-PROP-F)>

<ROOM WT-NIGHT-HUT
 (IN ROOMS) (DESC "Night Hut") (FLAGS RLANDBIT ONBIT)
 (LDESC "A railway peg hangs crookedly underneath a round dial. Paths: west to Watch Walk; south to Fog Lookout.")
 (WEST TO WT-WATCH-WALK)
 (SOUTH TO WT-FOG-LOOKOUT)>

<OBJECT WT-NIGHT-HUT-PROP
 (IN WT-NIGHT-HUT) (DESC "railway cap") (SYNONYM CAP DIAL) (ADJECTIVE RAILWAY ROUND)
 (FDESC "You can reach a railway cap here.") (FLAGS TAKEBIT) (ACTION WT-NIGHT-HUT-PROP-F)>

<ROOM WT-FERRYMAN-S-STEPS
 (IN ROOMS) (DESC "Ferryman's Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bottom step is dry. A blue beam has been dragged across the upper step to keep out a vehicle. Paths: east to Boat Office; north to Signal Shelter; south to Staithe Store.")
 (EAST TO WT-BOAT-OFFICE)
 (NORTH TO WT-SIGNAL-SHELTER)
 (SOUTH TO WT-STAITHE-STORE)>

<OBJECT WT-FERRYMAN-S-STEPS-PROP
 (IN WT-FERRYMAN-S-STEPS) (DESC "launch beam") (SYNONYM BEAM TRACK) (ADJECTIVE LAUNCH BLUE)
 (FLAGS NDESCBIT) (ACTION WT-FERRYMAN-S-STEPS-PROP-F)>

<ROOM WT-BOAT-OFFICE
 (IN ROOMS) (DESC "Boat Office") (FLAGS RLANDBIT ONBIT)
 (LDESC "A clay cup dries beside a narrow hatch, the only one of the job windows left open. Paths: west to Ferryman's Steps; east to Fog Lookout; north to the tally porch.")
 (WEST TO WT-FERRYMAN-S-STEPS)
 (EAST TO WT-FOG-LOOKOUT) (NORTH TO WT-TALLY-PORCH)>

<OBJECT WT-BOAT-OFFICE-PROP
 (IN WT-BOAT-OFFICE) (DESC "job docket") (SYNONYM DOCKET ACCOUNT) (ADJECTIVE JOB RETURN)
 (FLAGS NDESCBIT READBIT) (ACTION WT-BOAT-OFFICE-PROP-F)>

<ROOM WT-FOG-LOOKOUT
 (IN ROOMS) (DESC "Fog Lookout") (FLAGS RLANDBIT ONBIT)
 (LDESC "A shutter sticks where white paint has run down into its guide. Paths: west to Boat Office; north to Night Hut; south to Dispatch Alcove; down to Rope Loft.")
 (WEST TO WT-BOAT-OFFICE)
 (NORTH TO WT-NIGHT-HUT)
 (SOUTH TO WT-DISPATCH-ALCOVE)
 (DOWN TO WT-ROPE-LOFT)>

<OBJECT WT-FOG-LOOKOUT-PROP
 (IN WT-FOG-LOOKOUT) (DESC "lookout shutter") (SYNONYM SHUTTER WINDOW) (ADJECTIVE LOOKOUT SMALL)
 (FLAGS NDESCBIT) (ACTION WT-FOG-LOOKOUT-PROP-F)>

<ROOM WT-STAITHE-STORE
 (IN ROOMS) (DESC "Staithe Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "The roof is too low to stand straight, but the service handrail carries on at shoulder height. Paths: east to Boathouse; north to Ferryman's Steps.")
 (EAST TO WT-BOATHOUSE)
 (NORTH TO WT-FERRYMAN-S-STEPS)>

<OBJECT WT-STAITHE-STORE-PROP
 (IN WT-STAITHE-STORE) (DESC "service handrail") (SYNONYM HANDRAIL TUBE) (ADJECTIVE SERVICE LOW)
 (FLAGS NDESCBIT) (ACTION WT-STAITHE-STORE-PROP-F)>

<ROOM WT-BOATHOUSE
 (IN ROOMS) (DESC "Boathouse") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bench carries a tea tin with an everyday lid. Water knocks against the wall from somewhere underneath. Paths: west to Staithe Store; east to Dispatch Alcove; north to Cup Step.")
 (WEST TO WT-STAITHE-STORE)
 (EAST TO WT-DISPATCH-ALCOVE) (NORTH TO WT-CUP-STEP)>

<OBJECT WT-BOATHOUSE-PROP
 (IN WT-BOATHOUSE) (DESC "tea tin") (SYNONYM TIN LID) (ADJECTIVE TEA)
 (FLAGS NDESCBIT) (ACTION WT-BOATHOUSE-PROP-F)>

<ROOM WT-DISPATCH-ALCOVE
 (IN ROOMS) (DESC "Dispatch Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "The corner where a fire used to burn holds an enamel microphone housing. Paths: west to Boathouse; north to Fog Lookout; up to Public Repeater; east to Quay Turn.")
 (WEST TO WT-BOATHOUSE)
 (NORTH TO WT-FOG-LOOKOUT)
 (UP TO WT-PUBLIC-REPEATER) (EAST TO WT-QUAY-TURN)>

<OBJECT WT-DISPATCH-ALCOVE-PROP
 (IN WT-DISPATCH-ALCOVE) (DESC "emergency horn") (SYNONYM HORN HOUSING MICROPHONE) (ADJECTIVE EMERGENCY ENAMEL)
 (FLAGS NDESCBIT) (ACTION WT-DISPATCH-ALCOVE-PROP-F)>

; === THE OLD PUBLIC LINE ===

<ROOM WT-BILLING-ROOM
 (IN ROOMS) (DESC "Billing Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "An old counter divides account windows from a weather-stripped box fixed to the wall. Paths: east to Mail Cache; south to Band Chamber; down to Telephone Walk.")
 (EAST TO WT-MAIL-CACHE)
 (SOUTH TO WT-BAND-CHAMBER)
 (DOWN TO WT-TELEPHONE-WALK)>

<OBJECT WT-BILLING-ROOM-PROP
 (IN WT-BILLING-ROOM) (DESC "account ledger") (SYNONYM LEDGER BOX) (ADJECTIVE ACCOUNT WEATHER-STRIPPED)
 (FLAGS NDESCBIT READBIT) (ACTION WT-BILLING-ROOM-PROP-F)>

<ROOM WT-MAIL-CACHE
 (IN ROOMS) (DESC "Mail Cache") (FLAGS RLANDBIT ONBIT)
 (LDESC "Old carbide scratches a black corner into the underside of a battered postal rack. Paths: west to Billing Room; east to Public Repeater.")
 (WEST TO WT-BILLING-ROOM)
 (EAST TO WT-PUBLIC-REPEATER)>

<OBJECT WT-MAIL-CACHE-PROP
 (IN WT-MAIL-CACHE) (DESC "postmark sleeve") (SYNONYM SLEEVE RACK) (ADJECTIVE POSTMARK POSTAL BATTERED)
 (FLAGS NDESCBIT READBIT) (ACTION WT-MAIL-CACHE-PROP-F)>

<ROOM WT-PUBLIC-REPEATER
 (IN ROOMS) (DESC "Public Repeater") (FLAGS RLANDBIT ONBIT)
 (LDESC "A repeater stands in a service bracket that holds it off the damp wall. Paths: west to Mail Cache; south to Proving Room; down to Dispatch Alcove.")
 (WEST TO WT-MAIL-CACHE)
 (SOUTH TO WT-PROVING-ROOM)
 (DOWN TO WT-DISPATCH-ALCOVE)>

<OBJECT WT-PUBLIC-REPEATER-PROP
 (IN WT-PUBLIC-REPEATER) (DESC "public repeater") (SYNONYM REPEATER BRACKET) (ADJECTIVE PUBLIC SERVICE)
 (FLAGS NDESCBIT) (ACTION WT-PUBLIC-REPEATER-PROP-F)>

<ROOM WT-BAND-CHAMBER
 (IN ROOMS) (DESC "Band Chamber") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is space to stand in the middle of a thick white loop of wire laid in the wall. Paths: east to Line Shop; north to Billing Room; south to Return Vane.")
 (EAST TO WT-LINE-SHOP)
 (NORTH TO WT-BILLING-ROOM)
 (SOUTH TO WT-RETURN-VANE)>

<OBJECT WT-BAND-CHAMBER-PROP
 (IN WT-BAND-CHAMBER) (DESC "white loop") (SYNONYM LOOP BAND ANTENNA) (ADJECTIVE WHITE INSULATED)
 (FLAGS NDESCBIT) (ACTION WT-BAND-CHAMBER-PROP-F)>

<ROOM WT-LINE-SHOP
 (IN ROOMS) (DESC "Line Shop") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bench with an old planer's gouges now has a tall frame for cutting cable. Paths: west to Band Chamber; east to Proving Room.")
 (WEST TO WT-BAND-CHAMBER)
 (EAST TO WT-PROVING-ROOM)>

<OBJECT WT-LINE-SHOP-PROP
 (IN WT-LINE-SHOP) (DESC "service cutter") (SYNONYM CUTTER FRAME) (ADJECTIVE SERVICE CABLE)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-LINE-SHOP-PROP-F)>

<ROOM WT-PROVING-ROOM
 (IN ROOMS) (DESC "Proving Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "A round seal can be swung down over a concrete test hole. Paths: west to Line Shop; north to Public Repeater; south to Bypass Stair.")
 (WEST TO WT-LINE-SHOP)
 (NORTH TO WT-PUBLIC-REPEATER)
 (SOUTH TO WT-BYPASS-STAIR)>

<OBJECT WT-PROVING-ROOM-PROP
 (IN WT-PROVING-ROOM) (DESC "rubber seal") (SYNONYM SEAL HOLE) (ADJECTIVE RUBBER CONCRETE)
 (FLAGS NDESCBIT) (ACTION WT-PROVING-ROOM-PROP-F)>

<ROOM WT-RETURN-VANE
 (IN ROOMS) (DESC "Return Vane") (FLAGS RLANDBIT ONBIT)
 (LDESC "The weather-board of the open shed has been rubbed clean by one thin reaching rod. Paths: east to Answer Bench; north to Band Chamber.")
 (EAST TO WT-ANSWER-BENCH)
 (NORTH TO WT-BAND-CHAMBER)>

<OBJECT WT-RETURN-VANE-PROP
 (IN WT-RETURN-VANE) (DESC "return vane") (SYNONYM VANE ROD) (ADJECTIVE RETURN)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-RETURN-VANE-PROP-F)>

<ROOM WT-ANSWER-BENCH
 (IN ROOMS) (DESC "Answer Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "A spring seat dips beside a clay writing tablet covered in negatives. Paths: west to Return Vane; east to Bypass Stair.")
 (WEST TO WT-RETURN-VANE)
 (EAST TO WT-BYPASS-STAIR)>

<OBJECT WT-ANSWER-BENCH-PROP
 (IN WT-ANSWER-BENCH) (DESC "clay tablet") (SYNONYM TABLET SEAT) (ADJECTIVE CLAY WRITING)
 (FLAGS NDESCBIT) (ACTION WT-ANSWER-BENCH-PROP-F)>

<ROOM WT-BYPASS-STAIR
 (IN ROOMS) (DESC "Bypass Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "At the edge of the platform, a young lead plate lies on an old round banister. Paths: west to Answer Bench; north to Proving Room; down to Baffle Yard.")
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
 (LDESC "From the turn you can see where a boat would stop but not who is in it. The old wall turns here to take the weather instead of the people. Dispatch Alcove is west and the viewing slit south.")>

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
