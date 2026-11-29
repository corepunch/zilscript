<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT LAND>
<ROOM CRADLE (IN ROOMS) (DESC "Restraint Cradle") (ACTION CRADLE-F)
	(NORTH PER CRADLE-NORTH) (FLAGS RLANDBIT ONBIT)>
<OBJECT BREAKER
	(INTERACTIONS "") (IN CRADLE) (DESC "habitat breaker") (SYNONYM BREAKER SWITCH RESET HOUSING PRESSURE) (ADJECTIVE HABITAT PRESSURE MECHANICAL TRIPPED BROAD)
	(FLAGS NDESCBIT) (ACTION BREAKER-F)>

<ROOM HUB (IN ROOMS) (DESC "Habitat Junction")
 (NE TO VX-LATTICE)
	(ACTION HUB-F)
	(GLOBAL LADDER)
	(SOUTH TO CRADLE)
	(WEST TO WORKSHOP)
	(EAST TO GALLEY)
	(NORTH TO CLINIC)
	(DOWN TO SERVICE)
	(UP TO LAUNCH)
	(FLAGS RLANDBIT ONBIT)>

<ROOM WORKSHOP (IN ROOMS) (DESC "Torque Shop")
	(LDESC "You are in the Torque Shop, where the station's hand tools are kept. The walls are covered in warm insulation, and shaped tool recesses are cut into it below a laminated protocol card. Everything smells faintly of machine oil. The only way out is east, back to the junction.")
	(EAST TO HUB)
	(FLAGS RLANDBIT ONBIT)>

<ROOM GALLEY (IN ROOMS) (DESC "Galley")
 (SOUTH TO VX-ROOTS)
	(ACTION GALLEY-F)
	(WEST TO HUB)
	(EAST TO RECORDS)
	(GLOBAL TOPIC-SIGNAL TOPIC-CREW TOPIC-DAUGHTER)
	(FLAGS RLANDBIT ONBIT)>

<ROOM RECORDS (IN ROOMS) (ACTION RECORDS-LOOK) (DESC "Physical Archive")
 (NORTH TO VX-OBS)
	(WEST TO GALLEY)
	(FLAGS RLANDBIT ONBIT)>

<ROOM CLINIC (IN ROOMS) (DESC "Clinic")
 (EAST TO VX-BED)
	(ACTION CLINIC-F)
	(WEST TO SV-WARD-LOCK)
	(SOUTH TO HUB)
	(NORTH TO LAB)
	(GLOBAL TOPIC-SIGNAL TOPIC-CREW TOPIC-DAUGHTER)
	(FLAGS RLANDBIT ONBIT)>

<ROOM LAB (IN ROOMS) (DESC "Comparison Laboratory")
	(ACTION LAB-F)
	(SOUTH TO CLINIC)
	(EAST TO QUARANTINE)
	(FLAGS RLANDBIT ONBIT)>

<ROOM SERVICE (IN ROOMS) (DESC "Service Spine")
 (NORTH TO VX-ANTER)
	(LDESC "You are in the Service Spine, a cramped crawlway of pipes and cable trays beneath the habitat. A steady draught rattles a ventilation grille, and the pipes tick softly overhead. To the west lies the coolant well, and the receive relay is to the east. A ladder climbs up to the junction. North lies Air Plenum Lobby.")
	(WEST TO COOLANT)
	(EAST TO RELAY)
	(UP TO HUB)
	(GLOBAL LADDER SPINE-PIPES)
	(FLAGS RLANDBIT ONBIT)>

<ROOM COOLANT (IN ROOMS) (DESC "Coolant Well")
	(ACTION COOLANT-F)
	(EAST TO SERVICE)
	(GLOBAL SPINE-PIPES)
	(FLAGS RLANDBIT ONBIT)>

<ROOM RELAY (IN ROOMS) (DESC "Receive Relay")
 (EAST TO VX-STUTTER)
	(ACTION RELAY-F)
	(WEST TO SERVICE)
	(NORTH TO RECEPTION)
	(FLAGS RLANDBIT ONBIT)>

<ROOM RECEPTION (IN ROOMS) (DESC "Receiver Vault")
	(ACTION RECEPTION-F)
	(SOUTH TO RELAY)
	(FLAGS RLANDBIT ONBIT)>

<ROOM QUARANTINE (IN ROOMS) (DESC "Screened Quarantine")
	(ACTION QUARANTINE-F)
	(WEST TO LAB)
	(NORTH PER CORE-NORTH)
	(GLOBAL TOPIC-SIGNAL TOPIC-CREW TOPIC-DAUGHTER)
	(FLAGS RLANDBIT ONBIT)>

<ROOM CORE (IN ROOMS) (DESC "Cold Core")
	(ACTION CORE-F)
	(SOUTH TO QUARANTINE)
	(FLAGS RLANDBIT ONBIT)>

<ROOM LAUNCH (IN ROOMS) (DESC "Launch Cupola")
 (UP TO VX-WIND)
	(ACTION LAUNCH-F)
	(DOWN TO HUB)
	(GLOBAL TOPIC-SIGNAL TOPIC-CREW TOPIC-DAUGHTER LADDER)
	(FLAGS RLANDBIT ONBIT)>

<OBJECT COPPER-STRIP
	(IN HUB) (DESC "copper strip")
	(SYNONYM RAIL COPPER STRIP MARK MARKS) (ADJECTIVE COPPER BARE WORN FOUR FINGER)
	(INTERACTIONS "") (FLAGS NDESCBIT)
	(ACTION COPPER-STRIP-F)>

<OBJECT WRENCH
	(INTERACTIONS "PUT:COLD-ARCHIVE") (IN WORKSHOP) (DESC "torque wrench")
	(SYNONYM WRENCH DRIVER GRIP SPANNER) (ADJECTIVE TORQUE CALIBRATED WORN SQUARE)
	(FLAGS NDESCBIT TAKEBIT TOOLBIT) (ACTION WRENCH-F)
	(LDESC "A torque wrench lies here.")>

<OBJECT SPOOL
	(INTERACTIONS "FIT:BUS;PUT:BUS") (IN WORKSHOP) (DESC "null spool")
	(SYNONYM SPOOL TERMINATOR) (ADJECTIVE NULL PASSIVE MATCHED)
	(FLAGS NDESCBIT TAKEBIT) (ACTION SPOOL-F)
	(LDESC "A null spool lies here.")>

<OBJECT SPINE-GRILLE
	(IN SERVICE) (DESC "ventilation grille")
	(SYNONYM GRILLE VENT GRATE DRAUGHT DRAFT) (ADJECTIVE VENTILATION METAL)
	(INTERACTIONS "") (FLAGS NDESCBIT)
	(TEXT "One screw has shaken loose. A narrow strip of foil tied to the grille lifts in the draught toward the habitat above.")
	(ACTION GRILLE-F)>

<OBJECT SHEARS
	(INTERACTIONS "") (IN CLINIC) (DESC "pair of ceramic shears")
	(SYNONYM SHEARS CUTTER BLADES EDGES PAIR SHEAR SCISSORS) (ADJECTIVE CERAMIC NONCONDUCTIVE STERILE)
	(FLAGS NDESCBIT TAKEBIT TOOLBIT WEAPONBIT) (ACTION SHEARS-F)
	(LDESC "A pair of ceramic shears lies here.")>

<OBJECT PROTOCOL
	(INTERACTIONS "") (IN WORKSHOP) (DESC "protocol card")
	(SYNONYM CARD PROTOCOL INSTRUCTIONS PROCEDURE)
	(ADJECTIVE PROTOCOL ISOLATION)
	(FLAGS NDESCBIT READBIT) (ACTION PROTOCOL-F)>

<OBJECT PORTRAIT
	(INTERACTIONS "") (IN GALLEY) (DESC "droplet portrait")
	(SYNONYM PORTRAIT PICTURE PHOTOGRAPH PHOTO FIELD) (ADJECTIVE DROPLET FAMILY CLEAR CHILD)
	(FLAGS NDESCBIT) (ACTION PORTRAIT-F)>

<OBJECT RECORDER
	(INTERACTIONS "") (IN RECORDS) (DESC "witness recorder")
	(SYNONYM RECORDER DRUM LID FOOTFALL FOOTSTEPS FEET) (ADJECTIVE WITNESS PHYSICAL SEALED MECHANICAL DISCONNECTED EXPOSED)
	(FLAGS NDESCBIT CONTBIT SEARCHBIT) (ACTION RECORDER-F)
	(CAPACITY 30)>

<OBJECT STRIP
	(INTERACTIONS "COMPARE:COMPARATOR,PUMP;SHOW:MARA,IVO,SENN;PUT:RECORDER,COLD-ARCHIVE") (IN RECORDER) (DESC "witness strip")
	(SYNONYM STRIP FOIL REFERENCE TRACE TRACES HANDSTAMP) (ADJECTIVE WITNESS PHYSICAL FOIL MEASURED ORIGINAL OPTICAL)
	(FLAGS TAKEBIT READBIT) (ACTION STRIP-F)
	(LDESC "A witness strip lies here.")>

<OBJECT LEDGER
	(INTERACTIONS "") (IN RECORDS) (DESC "mass ledger")
	(SYNONYM LEDGER MANIFEST BOOK) (ADJECTIVE MASS HANDWRITTEN INDENTED DEPARTURE)
	(FLAGS NDESCBIT READBIT) (ACTION LEDGER-F)>

<OBJECT LOG
	(INTERACTIONS "") (IN CLINIC) (DESC "clinical log")
	(SYNONYM LOG CHART RECORD) (ADJECTIVE CLINICAL MEDICAL)
	(FLAGS NDESCBIT READBIT) (ACTION LOG-F)>

<OBJECT COMPARATOR
	(INTERACTIONS "COMPARE:STRIP,WRENCH") (IN LAB) (DESC "optical comparator")
	(SYNONYM COMPARATOR READER INSTRUMENT READOUT DISPLAY) (ADJECTIVE OPTICAL INDEPENDENT PHYSICAL LABORATORY)
	(FLAGS NDESCBIT) (ACTION COMPARATOR-F)>

<OBJECT PUMP
	(INTERACTIONS "TURN:WRENCH,SHEARS") (IN COOLANT) (DESC "coolant pump")
	(SYNONYM PUMP FITTING MIST COOLANT) (ADJECTIVE COOLANT TORQUE SQUARE LOOSE SEALED COLD)
	(FLAGS NDESCBIT TURNBIT) (ACTION PUMP-F)>

<OBJECT BUS
	(INTERACTIONS "FIT:SPOOL,WRENCH;CUT:SHEARS,WRENCH;PUT:SPOOL") (IN RELAY) (DESC "incoming bus")
	(SYNONYM BUS LINE CIRCUIT SOCKET CONTACTS CABLE) (ADJECTIVE INCOMING LIVE SEVERED TERMINATED EXPOSED)
	(FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION BUS-F)
	(CAPACITY 10)>

<OBJECT RECEIVER
	(INTERACTIONS "") (IN RECEPTION) (DESC "signal receiver")
	(SYNONYM RECEIVER HOUSING VAULT) (ADJECTIVE SIGNAL LIVE DEAD MECHANICAL ISOLATED)
	(FLAGS NDESCBIT CONTBIT SEARCHBIT) (ACTION RECEIVER-F)
	(CAPACITY 30)>

<OBJECT WAFER
	(INTERACTIONS "PUT:COLD-ARCHIVE,RECEIVER;SHOW:MARA,IVO,SENN") (IN RECEIVER) (DESC "memory wafer")
	(SYNONYM WAFER SAMPLE MEMORY DOMAINS SPECIMEN) (ADJECTIVE MEMORY PASSIVE UNPOWERED ENGRAVED)
	(FLAGS TAKEBIT OPENBIT SEARCHBIT) (ACTION WAFER-F)
	(LDESC "A memory wafer lies here.")>

<OBJECT COLD-ARCHIVE
	(INTERACTIONS "") (IN CORE) (DESC "cold archive")
	(SYNONYM ARCHIVE DEGAUSSER CHAMBER FROST SLEEVE) (ADJECTIVE COLD COOLED WARM EMPTY ACCESS)
	(FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION ARCHIVE-F)
	(CAPACITY 30)>

<OBJECT CONSOLE
	(INTERACTIONS "") (IN CORE) (DESC "decision console")
	(SYNONYM CONSOLE COMMITMENTS PANEL) (ADJECTIVE DECISION FINAL COLD-CORE)
	(FLAGS NDESCBIT) (ACTION CONSOLE-F)>

<OBJECT BEACON
	(INTERACTIONS "") (IN LAUNCH) (DESC "rendezvous beacon")
	(SYNONYM BEACON LAUNCHER REFLECTOR) (ADJECTIVE MECHANICAL RENDEZVOUS PASSIVE BALLISTIC ARMED STORAGE)
	(FLAGS NDESCBIT) (ACTION BEACON-F)>

<OBJECT MARA
	(INTERACTIONS "TELL:TOPIC-SIGNAL,TOPIC-CREW,TOPIC-DAUGHTER,WAFER;SHOW:STRIP,WAFER") (IN CLINIC) (DESC "Mara Vale")
	(SYNONYM MARA VALE DOCTOR PHYSICIAN) (ADJECTIVE DOCTOR DR)
	(FLAGS NDESCBIT ACTORBIT) (ACTION MARA-F)>

<OBJECT IVO
	(INTERACTIONS "TELL:TOPIC-SIGNAL,TOPIC-CREW,TOPIC-DAUGHTER,WAFER;SHOW:STRIP,WAFER") (IN GALLEY) (DESC "Ivo Chen")
	(SYNONYM IVO CHEN OPERATOR) (ADJECTIVE OPERATOR)
	(FLAGS NDESCBIT ACTORBIT) (ACTION IVO-F)>

<OBJECT SENN
	(INTERACTIONS "TELL:TOPIC-SIGNAL,TOPIC-CREW,TOPIC-DAUGHTER,WAFER;SHOW:STRIP,WAFER") (IN QUARANTINE) (DESC "Senn Orlov")
	(SYNONYM SENN ORLOV RESEARCHER SCIENTIST) (ADJECTIVE RESEARCHER)
	(FLAGS NDESCBIT ACTORBIT) (ACTION SENN-F)>

<OBJECT TOPIC-SIGNAL
	(INTERACTIONS "") (IN LOCAL-GLOBALS) (DESC "signal")
	(SYNONYM SIGNAL TRANSMISSION CARRIER) (ADJECTIVE RECEIVED RESCUE)
	(FLAGS NDESCBIT) (ACTION TOPIC-F)>

<OBJECT TOPIC-CREW
	(INTERACTIONS "") (IN LOCAL-GLOBALS) (DESC "crew")
	(SYNONYM CREW PEOPLE PERSON FIFTH PASSENGERS) (ADJECTIVE PHYSICAL LIVING)
	(FLAGS NDESCBIT) (ACTION TOPIC-F)>

<OBJECT TOPIC-DAUGHTER
	(INTERACTIONS "") (IN LOCAL-GLOBALS) (DESC "daughter")
	(SYNONYM DAUGHTER LENA CHILD) (ADJECTIVE MISSING SENN LOST)
	(FLAGS NDESCBIT) (ACTION TOPIC-F)>

<OBJECT CRADLE-FRAME
	(INTERACTIONS "") (IN CRADLE) (DESC "restraint frame")
	(SYNONYM FRAME CRADLE RESTRAINT GRIPS PADDING DOOR INTERLOCK DOORWAY CLICK NICHE)
	(ADJECTIVE RESTRAINT PRESSURE MECHANICAL WORN DRY) (FLAGS NDESCBIT DOORBIT) (ACTION FRAME-F)>
<OBJECT RECESSES
	(INTERACTIONS "") (IN WORKSHOP) (DESC "tool recesses")
	(SYNONYM RECESSES RECESS INSULATION SLOTS SLOT TOOLS WALLS WALL) (ADJECTIVE TOOL SHAPED EMPTY) (FLAGS NDESCBIT PLURALBIT) (ACTION RECESSES-F)>
<OBJECT EXAM-AREA
	(INTERACTIONS "") (IN CLINIC) (DESC "exam bed")
	(SYNONYM BED AREA SOAP LAMP SHEET) (ADJECTIVE EXAM CLINIC MEDICAL CLEAN WHITE) (FLAGS NDESCBIT) (ACTION EXAM-AREA-F)>
<OBJECT STARFIELD
	(INTERACTIONS "") (IN LAUNCH) (DESC "distant stars")
	(SYNONYM STARS STARFIELD SPACE STAR DOME GLASS) (ADJECTIVE DISTANT) (FLAGS NDESCBIT PLURALBIT) (ACTION STARFIELD-F)>
<OBJECT LAUNCH-HARDWARE
	(INTERACTIONS "") (IN LAUNCH) (DESC "evacuation restraints")
	(SYNONYM RESTRAINTS RESTRAINT CUPOLA PLACES SEATS SEAT) (ADJECTIVE EVACUATION PHYSICAL PASSIVE FOUR EMPTY)
	(FLAGS NDESCBIT PLURALBIT) (ACTION HARDWARE-F)>

<OBJECT CORE-INTERLOCK (IN QUARANTINE) (DESC "core interlock")
    (SYNONYM INTERLOCK SEAL DOOR) (ADJECTIVE CORE PRESSURE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION CORE-INTERLOCK-F)>

<OBJECT DETAIL-BUCKLE (IN CRADLE) (DESC "buckle")
    (SYNONYM BUCKLE CLASP RELEASE TONGUE) (ADJECTIVE RESTRAINT METAL POLISHED)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION DETAIL-BUCKLE-F)>

<OBJECT DETAIL-STRIP-OF-FOIL (IN SERVICE) (DESC "foil streamer")
    (SYNONYM FOIL STREAMER) (ADJECTIVE NARROW FOIL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "One end is folded twice around the grille. The free end points uphill even when you hold your breath.")>

<OBJECT DETAIL-DROPLETS (IN GALLEY) (DESC "droplets")
    (SYNONYM DROPLETS DROPS) (ADJECTIVE CLEAR)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Shift your head a little. A cheek breaks up into separate beads and then comes together again when you lean back.")
	(ACTION DROPLETS-F)>

<OBJECT DETAIL-INSPECTION-FLAGS (IN QUARANTINE) (DESC "interlock flags")
    (SYNONYM FLAGS FLAG TABS INSPECTION) (ADJECTIVE INTERLOCK TWO BOLT)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (ACTION FLAGS-DETAIL-F)>

<OBJECT DETAIL-TELLTALE (IN CRADLE) (DESC "telltale")
    (SYNONYM TELLTALE NEEDLE GAUGE) (ADJECTIVE MECHANICAL PRESSURE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION GAUGE-DETAIL-F)>

<OBJECT WAFER-CLIPS (IN RECEIVER) (DESC "spring clips")
    (SYNONYM CLIPS CLIP JAWS) (ADJECTIVE SPRING METAL)
    (SIZE 0) (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (ACTION WAFER-CLIPS-F)>

<OBJECT ENGRAVED-INDEX (IN WAFER) (DESC "engraved index")
    (SYNONYM INDEX INSCRIPTION LETTERING) (ADJECTIVE ENGRAVED)
    (SIZE 0) (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (ACTION INDEX-DETAIL-F)>

<OBJECT RETURN-STAMP (IN WAFER) (DESC "return stamp")
    (SYNONYM STAMP SERIAL OVERPRINT) (ADJECTIVE RETURN OUTER-RELAY)
    (SIZE 0) (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (TEXT "At the crossing, the raised edge of the serial is flattened. The relay stamp was put on second.")
    (ACTION RETURN-STAMP-F)>

<OBJECT JUNCTION (IN HUB) (DESC "junction")
	(SYNONYM JUNCTION HUB WALL WALLS STATION HATCHES) (ADJECTIVE HABITAT SIX-WAY PADDED)
	(FLAGS NDESCBIT) (INTERACTIONS "")
	(TEXT "Six hatches open off the round junction, each stencilled with a name worn soft by hands: shop, galley, clinic, cradle, spine, cupola. The walls between them are padded.")
	(ACTION JUNCTION-F)>

<OBJECT LADDER (IN LOCAL-GLOBALS) (DESC "ladder")
	(SYNONYM LADDER RUNGS RUNG) (ADJECTIVE STEEL)
	(FLAGS NDESCBIT) (INTERACTIONS "")
	(TEXT "A steel ladder runs through the junction, from the service spine below to the launch cupola above.")
	(ACTION LADDER-F)>

<OBJECT GALLEY-TABLE (IN GALLEY) (DESC "galley table")
	(SYNONYM TABLE RICE COFFEE MUGS MUG TRAYS) (ADJECTIVE GALLEY BOLTED SINGLE COLD)
	(FLAGS NDESCBIT) (INTERACTIONS "")
	(TEXT "A single table bolted to the deck, with four mugs clipped to its rim and the remains of a meal nobody finished.")
	(ACTION GALLEY-TABLE-F)>

<OBJECT SHELVES (IN RECORDS) (DESC "paper shelves")
	(SYNONYM SHELVES SHELF STOREROOM CASES) (ADJECTIVE PAPER SEALED)
	(FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
	(TEXT "Sealed cases of paper records line the shelves, each labelled by year. They are the station's memory, written down where nothing can rewrite it.")
	(ACTION SHELVES-F)>

<OBJECT BENCHES (IN LAB) (DESC "steel benches")
	(SYNONYM BENCHES BENCH) (ADJECTIVE STEEL LABORATORY)
	(FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
	(TEXT "Long steel benches, bare except for the instruments bolted to them. Everything here is built to measure, not to listen.")
	(ACTION BENCHES-F)>

<OBJECT SPINE-PIPES (IN LOCAL-GLOBALS) (DESC "pipes")
	(SYNONYM PIPES PIPE TRAYS CRAWLWAY SHAFT LOOP DECK) (ADJECTIVE COOLANT COOLING CABLE)
	(FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
	(TEXT "Insulated coolant pipes and cable trays run the length of the station's underside, close enough to touch.")
	(ACTION PIPES-F)>

<OBJECT RELAY-BAY (IN RELAY) (DESC "relay bay")
	(SYNONYM BAY CONDUIT ANTENNAS) (ADJECTIVE RELAY NARROW)
	(FLAGS NDESCBIT) (INTERACTIONS "")
	(TEXT "A narrow bay of grey panels. The only thing in it that matters is the cable coming out of its conduit.")
	(ACTION BAY-F)>

<OBJECT SHIELDING (IN QUARANTINE) (DESC "shielding")
	(SYNONYM SHIELDING CELL WALLS WALL BENCH) (ADJECTIVE GREY DULL HEAVY)
	(FLAGS NDESCBIT) (INTERACTIONS "")
	(TEXT "Heavy grey shielding hangs on every wall, seamed like quilting. The only furniture is a single steel bench.")
	(ACTION SHIELDING-F)>

;"===== Additional authored districts ====="

;"Outside the restraint ward"

<ROOM VX-LATTICE (IN ROOMS) (DESC "Thermal Lattice") (FLAGS RLANDBIT ONBIT)
 (LDESC "The warm wall stops at a row of short black braces. A joint card sits head down between the first two braces. Ways lead southwest to Habitat Junction, east to Ceramic Yard and south to Switch Dressing.")
 (SW TO HUB)
 (EAST TO VX-CERAM)
 (SOUTH TO VX-MASK)>

<OBJECT VX-LATTICE-PROP (IN VX-LATTICE) (DESC "joint card")
 (SYNONYM CARD JOINT CHART) (ADJECTIVE JOINT)
 (FLAGS NDESCBIT READBIT) (ACTION VX-LATTICE-PROP-F)>

<ROOM VX-CERAM (IN ROOMS) (DESC "Ceramic Yard") (FLAGS RLANDBIT ONBIT)
 (LDESC "Around the sort pan the paving is a dark net of fine cracks. A ceramic sample has been planted in its edge like a little sign. Ways lead west to Thermal Lattice and north to Jig Loft.")
 (WEST TO VX-LATTICE)
 (NORTH TO VX-SPOOLTURN)>

<OBJECT VX-CERAM-PROP (IN VX-CERAM) (DESC "ceramic sample")
 (SYNONYM SAMPLE CERAMIC COUPON) (ADJECTIVE CERAMIC)
 (FLAGS NDESCBIT) (ACTION VX-CERAM-PROP-F)>

<ROOM VX-SPOOLTURN (IN ROOMS) (DESC "Jig Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "The ceiling is close over a tool jig. Its little adjusting fork looks too slender to survive a load. Ways lead south to Ceramic Yard, west to Tool Audit and north to Root Tray.")
 (SOUTH TO VX-CERAM)
 (WEST TO VX-STENCIL)
 (NORTH TO VX-ROOTS)>

<OBJECT VX-SPOOLTURN-PROP (IN VX-SPOOLTURN) (DESC "adjusting fork")
 (SYNONYM FORK JIG TOOL) (ADJECTIVE ADJUSTING)
 (FLAGS NDESCBIT) (ACTION VX-SPOOLTURN-PROP-F)>

<ROOM VX-STENCIL (IN ROOMS) (DESC "Tool Audit") (FLAGS RLANDBIT ONBIT)
 (LDESC "Someone has drawn outlines of the clinic tools on the backing board. One stencil is on top instead of underneath. Ways lead east to Jig Loft, west to Switch Dressing and south to Crop Record.")
 (EAST TO VX-SPOOLTURN)
 (WEST TO VX-MASK)
 (SOUTH TO VX-CRESS)>

<OBJECT VX-STENCIL-PROP (IN VX-STENCIL) (DESC "audit stencil")
 (SYNONYM STENCIL OUTLINE AUDIT) (ADJECTIVE AUDIT)
 (FLAGS NDESCBIT) (ACTION VX-STENCIL-PROP-F)>

<ROOM VX-MASK (IN ROOMS) (DESC "Switch Dressing") (FLAGS RLANDBIT ONBIT)
 (LDESC "Here old insulating jackets hang in a single long row. A thin orange sleeve has its cuff rolled up twice. Ways lead east to Tool Audit, south to Balance Bay and north to Thermal Lattice.")
 (EAST TO VX-STENCIL)
 (SOUTH TO VX-SURVEYOR)
 (NORTH TO VX-LATTICE)>

<OBJECT VX-MASK-PROP (IN VX-MASK) (DESC "orange sleeve")
 (SYNONYM SLEEVE CUFF INSULATOR) (ADJECTIVE ORANGE)
 (FLAGS NDESCBIT) (ACTION VX-MASK-PROP-F)>

<ROOM VX-SURVEYOR (IN ROOMS) (DESC "Balance Bay") (FLAGS RLANDBIT ONBIT)
 (LDESC "A cage of four weights hangs just clear of the floor. A loose balance weight knocks lightly against the side strip. Ways lead north to Switch Dressing and west to Fine Fittings.")
 (NORTH TO VX-MASK)
 (WEST TO VX-CLIPJOINT)>

<OBJECT VX-SURVEYOR-PROP (IN VX-SURVEYOR) (DESC "balance weight")
 (SYNONYM WEIGHT SCALE TAB) (ADJECTIVE BALANCE)
 (FLAGS NDESCBIT) (ACTION VX-SURVEYOR-PROP-F)>

<ROOM VX-CLIPJOINT (IN ROOMS) (DESC "Fine Fittings") (FLAGS RLANDBIT ONBIT)
 (LDESC "The benches are covered by little circles of clean metal. An insulating clip has lost the rubber coating in a patch exactly under its jaw. Ways lead east to Balance Bay, north to Anchor Test and west to Air Plenum Lobby.")
 (EAST TO VX-SURVEYOR)
 (NORTH TO VX-TRIM)
 (WEST TO VX-ANTER)>

<OBJECT VX-CLIPJOINT-PROP (IN VX-CLIPJOINT) (DESC "insulating clip")
 (SYNONYM CLIP JAW CLAMP) (ADJECTIVE INSULATING)
 (FLAGS NDESCBIT) (ACTION VX-CLIPJOINT-PROP-F)>

<ROOM VX-TRIM (IN ROOMS) (DESC "Anchor Test") (FLAGS RLANDBIT ONBIT)
 (LDESC "You can look along three braces all the way to the pressure wall. A motion pointer has its recording strip half twisted round. Ways lead south to Fine Fittings and north to Handwriting Booth.")
 (SOUTH TO VX-CLIPJOINT)
 (NORTH TO VX-WRITING)>

<OBJECT VX-TRIM-PROP (IN VX-TRIM) (DESC "motion pointer")
 (SYNONYM POINTER STRIP MOTION) (ADJECTIVE MOTION)
 (FLAGS NDESCBIT READBIT) (ACTION VX-TRIM-PROP-F)>


;"The station grew around a garden"

<ROOM VX-ROOTS (IN ROOMS) (DESC "Root Tray") (FLAGS RLANDBIT ONBIT)
 (LDESC "Water trickles in a path so shallow you can hear it turn a corner. A root tray shelters a white mat of tiny living hairs. Ways lead north to Galley, west to Crop Record and south to Jig Loft.")
 (NORTH TO GALLEY)
 (WEST TO VX-CRESS)
 (SOUTH TO VX-SPOOLTURN)>

<OBJECT VX-ROOTS-PROP (IN VX-ROOTS) (DESC "root tray")
 (SYNONYM TRAY ROOTS MAT) (ADJECTIVE ROOT)
 (FLAGS NDESCBIT) (ACTION VX-ROOTS-PROP-F)>

<ROOM VX-CRESS (IN ROOMS) (DESC "Crop Record") (FLAGS RLANDBIT ONBIT)
 (LDESC "The tile smells of bruised stems. A crop card is clipped to a bundle of water readings. Ways lead east to Root Tray, south to Cradled Orchard and north to Tool Audit.")
 (EAST TO VX-ROOTS)
 (SOUTH TO VX-SLEEVE)
 (NORTH TO VX-STENCIL)>

<OBJECT VX-CRESS-PROP (IN VX-CRESS) (DESC "crop card")
 (SYNONYM CARD CROP RECORD) (ADJECTIVE CROP)
 (FLAGS NDESCBIT READBIT) (ACTION VX-CRESS-PROP-F)>

<ROOM VX-SLEEVE (IN ROOMS) (DESC "Cradled Orchard") (FLAGS RLANDBIT ONBIT)
 (LDESC "A warm plastic mesh has been raised around one dwarf pear tree. Its graft sleeve is cut back from a line of rough grey bark. Ways lead north to Crop Record and east to Mist Manifold.")
 (NORTH TO VX-CRESS)
 (EAST TO VX-MIST)>

<OBJECT VX-SLEEVE-PROP (IN VX-SLEEVE) (DESC "graft sleeve")
 (SYNONYM SLEEVE GRAFT WRAP) (ADJECTIVE GRAFT)
 (FLAGS NDESCBIT) (ACTION VX-SLEEVE-PROP-F)>

<ROOM VX-MIST (IN ROOMS) (DESC "Mist Manifold") (FLAGS RLANDBIT ONBIT)
 (LDESC "The air here makes your teeth damp. The small mist dial is set to a colder temperature than the dial in the galley. Ways lead west to Cradled Orchard, south to Dry Seed Vault and east to Plant Drain.")
 (WEST TO VX-SLEEVE)
 (SOUTH TO VX-FOODTAG)
 (EAST TO VX-SOIL)>

<OBJECT VX-MIST-PROP (IN VX-MIST) (DESC "mist dial")
 (SYNONYM DIAL MIST VALVE) (ADJECTIVE MIST)
 (FLAGS NDESCBIT) (ACTION VX-MIST-PROP-F)>

<ROOM VX-FOODTAG (IN ROOMS) (DESC "Dry Seed Vault") (FLAGS RLANDBIT ONBIT)
 (LDESC "The seed case smells exactly like paper that has dried in the sun. One peeled seed seal has folded into a tiny arch. Ways lead north to Mist Manifold and east to Lunch Bench.")
 (NORTH TO VX-MIST)
 (EAST TO VX-TRAY)>

<OBJECT VX-FOODTAG-PROP (IN VX-FOODTAG) (DESC "seed seal")
 (SYNONYM SEAL TAG WRAPPER) (ADJECTIVE SEED)
 (FLAGS NDESCBIT) (ACTION VX-FOODTAG-PROP-F)>

<ROOM VX-TRAY (IN ROOMS) (DESC "Lunch Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bench has a little concavity where hot containers have been held while the station rolls. A rice tin is propped up beside it. Ways lead west to Dry Seed Vault, north to Plant Drain and east to Bored Ring.")
 (WEST TO VX-FOODTAG)
 (NORTH TO VX-SOIL)
 (EAST TO VX-OBS)>

<OBJECT VX-TRAY-PROP (IN VX-TRAY) (DESC "rice tin")
 (SYNONYM TIN CAN CUP) (ADJECTIVE RICE)
 (FLAGS NDESCBIT) (ACTION VX-TRAY-PROP-F)>

<ROOM VX-SOIL (IN ROOMS) (DESC "Plant Drain") (FLAGS RLANDBIT ONBIT)
 (LDESC "Water has dried dark against the rise between the walkway and the drain. A float stem sinks by a millimetre at regular intervals. Ways lead south to Lunch Bench, east to Pollination Bench and west to Mist Manifold.")
 (SOUTH TO VX-TRAY)
 (EAST TO VX-PERCH)
 (WEST TO VX-MIST)>

<OBJECT VX-SOIL-PROP (IN VX-SOIL) (DESC "float stem")
 (SYNONYM STEM FLOAT ROD) (ADJECTIVE FLOAT)
 (FLAGS NDESCBIT) (ACTION VX-SOIL-PROP-F)>

<ROOM VX-PERCH (IN ROOMS) (DESC "Pollination Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "Yellow dust makes a trail like a bad paint job around the level plate. A dead brush sits with its smallest bristle out from the rest. Ways lead west to Plant Drain, east to Unpowered Duct and north to First Rehearsal Berth.")
 (WEST TO VX-SOIL)
 (EAST TO VX-SOUND)
 (NORTH TO VX-BED)>

<OBJECT VX-PERCH-PROP (IN VX-PERCH) (DESC "little brush")
 (SYNONYM BRUSH BRISTLE BROOM) (ADJECTIVE LITTLE)
 (FLAGS NDESCBIT) (ACTION VX-PERCH-PROP-F)>


;"Respiratory service"

<ROOM VX-ANTER (IN ROOMS) (DESC "Air Plenum Lobby") (FLAGS RLANDBIT ONBIT)
 (LDESC "The warmth here comes from behind you, rather than from the ventilator grille ahead. A lint pad has an edge that stirs against the grille. Ways lead south to Service Spine, north to Unpowered Duct, east to Fine Fittings and west to Suit Service. A step drops into the Manometer Walk.")
 (DOWN TO SV-MANOMETER)
 (SOUTH TO SERVICE)
 (NORTH TO VX-SOUND)
 (EAST TO VX-CLIPJOINT)
 (WEST TO VX-BASTION)>

<OBJECT VX-ANTER-PROP (IN VX-ANTER) (DESC "lint pad")
 (SYNONYM PAD LINT FILTER) (ADJECTIVE LINT)
 (FLAGS NDESCBIT) (ACTION VX-ANTER-PROP-F)>

<ROOM VX-SOUND (IN ROOMS) (DESC "Unpowered Duct") (FLAGS RLANDBIT ONBIT)
 (LDESC "At the bottom of the duct the moisture has frozen on the ribs. An unpowered vane is hanging off its seat. Ways lead south to Air Plenum Lobby, east to Suit Service and west to Pollination Bench.")
 (SOUTH TO VX-ANTER)
 (EAST TO VX-BASTION)
 (WEST TO VX-PERCH)>

<OBJECT VX-SOUND-PROP (IN VX-SOUND) (DESC "unpowered vane")
 (SYNONYM VANE FAN BLADE) (ADJECTIVE UNPOWERED)
 (FLAGS NDESCBIT) (ACTION VX-SOUND-PROP-F)>

<ROOM VX-BASTION (IN ROOMS) (DESC "Suit Service") (FLAGS RLANDBIT ONBIT)
 (LDESC "The suit racks curve away on either hand. An empty umbilical nozzle sticks up from the last pedestal. Ways lead west to Unpowered Duct, north to Seal Laboratory and east to Air Plenum Lobby.")
 (WEST TO VX-SOUND)
 (NORTH TO VX-CASE)
 (EAST TO VX-ANTER)>

<OBJECT VX-BASTION-PROP (IN VX-BASTION) (DESC "umbilical nozzle")
 (SYNONYM NOZZLE UMBILICAL CONNECTOR) (ADJECTIVE UMBILICAL)
 (FLAGS NDESCBIT) (ACTION VX-BASTION-PROP-F)>

<ROOM VX-CASE (IN ROOMS) (DESC "Seal Laboratory") (FLAGS RLANDBIT ONBIT)
 (LDESC "Cold resin smells sharp through your gloves. A reference gasket is clamped between window glass and an open iron ring. Ways lead south to Suit Service, west to Pressure Recorder and east to Dry Manifold.")
 (SOUTH TO VX-BASTION)
 (WEST TO VX-COUNTER)
 (EAST TO VX-VALVE)>

<OBJECT VX-CASE-PROP (IN VX-CASE) (DESC "reference gasket")
 (SYNONYM GASKET SEAL RUBBER) (ADJECTIVE REFERENCE)
 (FLAGS NDESCBIT) (ACTION VX-CASE-PROP-F)>

<ROOM VX-COUNTER (IN ROOMS) (DESC "Pressure Recorder") (FLAGS RLANDBIT ONBIT)
 (LDESC "The archive is cut straight into a structural plate. A mechanical counter prints figures onto an aluminium strip. Ways lead east to Seal Laboratory, north to Dry Manifold and west to Return Test Booth.")
 (EAST TO VX-CASE)
 (NORTH TO VX-VALVE)
 (WEST TO VX-STUTTER)>

<OBJECT VX-COUNTER-PROP (IN VX-COUNTER) (DESC "mechanical counter")
 (SYNONYM COUNTER TICKER DIALS) (ADJECTIVE MECHANICAL)
 (FLAGS NDESCBIT READBIT) (ACTION VX-COUNTER-PROP-F)>

<ROOM VX-VALVE (IN ROOMS) (DESC "Dry Manifold") (FLAGS RLANDBIT ONBIT)
 (LDESC "Air comes out so dry it raises goosebumps. A drain lever is chained against opening any live circuit. Ways lead south to Pressure Recorder, east to Mask Shelf and west to Seal Laboratory.")
 (SOUTH TO VX-COUNTER)
 (EAST TO VX-BREATH)
 (WEST TO VX-CASE)>

<OBJECT VX-VALVE-PROP (IN VX-VALVE) (DESC "drain lever")
 (SYNONYM LEVER DRAIN HANDLE) (ADJECTIVE DRAIN)
 (FLAGS NDESCBIT) (ACTION VX-VALVE-PROP-F)>

<ROOM VX-BREATH (IN ROOMS) (DESC "Mask Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Fine white grit has fallen onto a shelf of empty bins. A breathing mask is hung by both loops. Ways lead west to Dry Manifold, east to Pressure Hatch Step and north to Med Prep Alcove.")
 (WEST TO VX-VALVE)
 (EAST TO VX-TRAP)
 (NORTH TO VX-MARAWASH)>

<OBJECT VX-BREATH-PROP (IN VX-BREATH) (DESC "breathing mask")
 (SYNONYM MASK BREATHER LOOPS) (ADJECTIVE BREATHING)
 (FLAGS NDESCBIT) (ACTION VX-BREATH-PROP-F)>

<ROOM VX-TRAP (IN ROOMS) (DESC "Pressure Hatch Step") (FLAGS RLANDBIT ONBIT)
 (LDESC "At the foot of the steps you can look into a pressure hatch without touching the viewing pane. An interlock bar sits across its access slot. Ways lead west to Mask Shelf and north to Time Base.")
 (WEST TO VX-BREATH)
 (NORTH TO VX-DIAL2 IF VX-READBACK-OPEN ELSE "The interlock bar on the Pressure Hatch Step still holds the reference cut closed.")>

<OBJECT VX-TRAP-PROP (IN VX-TRAP) (DESC "interlock bar")
 (SYNONYM BAR INTERLOCK BOLT) (ADJECTIVE INTERLOCK)
 (FLAGS NDESCBIT) (ACTION VX-TRAP-PROP-F)>


;"Accommodation and acquired habits"

<ROOM VX-BED (IN ROOMS) (DESC "First Rehearsal Berth") (FLAGS RLANDBIT ONBIT)
 (LDESC "The berth is the right width for someone asleep if they know not to turn over. A stitched strip holds one end of the pillow in place. Ways lead west to Clinic, east to Handwriting Booth, south to Pollination Bench and north to Sleep Chart Room.")
 (WEST TO CLINIC)
 (EAST TO VX-WRITING)
 (SOUTH TO VX-PERCH)
 (NORTH TO VX-MATTRESS)>

<OBJECT VX-BED-PROP (IN VX-BED) (DESC "stitched strip")
 (SYNONYM STRIP PILLOW STITCHING) (ADJECTIVE STITCHED)
 (FLAGS NDESCBIT) (ACTION VX-BED-PROP-F)>

<ROOM VX-WRITING (IN ROOMS) (DESC "Handwriting Booth") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is room for one hand on the little writing pad. A signature plate is propped up where it catches the light at a slant. Ways lead west to First Rehearsal Berth, north to Padded Locker, south to Anchor Test and east to Loss Index.")
 (WEST TO VX-BED)
 (NORTH TO VX-SOUNDCLOTH)
 (SOUTH TO VX-TRIM)
 (EAST TO VX-NUMBERS)>

<OBJECT VX-WRITING-PROP (IN VX-WRITING) (DESC "signature plate")
 (SYNONYM PLATE SIGNATURE SHEET) (ADJECTIVE SIGNATURE)
 (FLAGS NDESCBIT READBIT) (ACTION VX-WRITING-PROP-F)>

<ROOM VX-SOUNDCLOTH (IN ROOMS) (DESC "Padded Locker") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pinholes have appeared in the felt at the height of your face. A padded hood hangs heavily on its clip. Ways lead south to Handwriting Booth and east to Collector's Wall.")
 (SOUTH TO VX-WRITING)
 (EAST TO VX-COINS)>

<OBJECT VX-SOUNDCLOTH-PROP (IN VX-SOUNDCLOTH) (DESC "padded hood")
 (SYNONYM HOOD CLOTH LINING) (ADJECTIVE PADDED)
 (FLAGS NDESCBIT) (ACTION VX-SOUNDCLOTH-PROP-F)>

<ROOM VX-COINS (IN ROOMS) (DESC "Collector's Wall") (FLAGS RLANDBIT ONBIT)
 (LDESC "Something flickers from a narrow case on the handrail. A scratched coin has been glued around its edge to the retaining foam. Ways lead west to Padded Locker, south to Sleep Chart Room and east to Readback Niche.")
 (WEST TO VX-SOUNDCLOTH)
 (SOUTH TO VX-MATTRESS)
 (EAST TO VX-SHARD)>

<OBJECT VX-COINS-PROP (IN VX-COINS) (DESC "scratched coin")
 (SYNONYM COIN TOKEN MONEY) (ADJECTIVE SCRATCHED)
 (FLAGS NDESCBIT) (ACTION VX-COINS-PROP-F)>

<ROOM VX-MATTRESS (IN ROOMS) (DESC "Sleep Chart Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The floor is clean except for lines from rolling wheels. A paper sleep chart has curled round its holder. Ways lead north to Collector's Wall, east to Med Prep Alcove and south to First Rehearsal Berth.")
 (NORTH TO VX-COINS)
 (EAST TO VX-MARAWASH)
 (SOUTH TO VX-BED)>

<OBJECT VX-MATTRESS-PROP (IN VX-MATTRESS) (DESC "sleep chart")
 (SYNONYM CHART SLEEP STRIP) (ADJECTIVE SLEEP)
 (FLAGS NDESCBIT READBIT) (ACTION VX-MATTRESS-PROP-F)>

<ROOM VX-MARAWASH (IN ROOMS) (DESC "Med Prep Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "A white washbasin hurts to look at under the direct lamp. A dated blotter holds the edge of a packet folded into four. Ways lead west to Sleep Chart Room, north to Under the Ward and south to Mask Shelf.")
 (WEST TO VX-MATTRESS)
 (NORTH TO VX-INSOCK)
 (SOUTH TO VX-BREATH)>

<OBJECT VX-MARAWASH-PROP (IN VX-MARAWASH) (DESC "dated blotter")
 (SYNONYM BLOTTER PAD PACKET) (ADJECTIVE DATED)
 (FLAGS NDESCBIT) (ACTION VX-MARAWASH-PROP-F)>

<ROOM VX-INSOCK (IN ROOMS) (DESC "Under the Ward") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two sleeves of foam leave a walking space wide enough for a crouch. A patient sock is rolled inside a stainless tray. Ways lead south to Med Prep Alcove and east to Observation Seat.")
 (SOUTH TO VX-MARAWASH)
 (EAST TO VX-OUTLINE)>

<OBJECT VX-INSOCK-PROP (IN VX-INSOCK) (DESC "patient sock")
 (SYNONYM SOCK KNIT CLOTHING) (ADJECTIVE PATIENT)
 (FLAGS NDESCBIT) (ACTION VX-INSOCK-PROP-F)>

<ROOM VX-OUTLINE (IN ROOMS) (DESC "Observation Seat") (FLAGS RLANDBIT ONBIT)
 (LDESC "You face the cabin through two panes, with a curve of metal between them. An observation tally lies crossways on the near sill. Ways lead west to Under the Ward and south to Unpowered Ladder.")
 (WEST TO VX-INSOCK)
 (SOUTH TO VX-RISER IF VX-LADDER-OPEN ELSE "The safety catch on the Unpowered Ladder is still set.")>

<OBJECT VX-OUTLINE-PROP (IN VX-OUTLINE) (DESC "observation tally")
 (SYNONYM TALLY COUNT NOTE) (ADJECTIVE OBSERVATION)
 (FLAGS NDESCBIT READBIT) (ACTION VX-OUTLINE-PROP-F)>


;"Reconstruction without playback"

<ROOM VX-STUTTER (IN ROOMS) (DESC "Return Test Booth") (FLAGS RLANDBIT ONBIT)
 (LDESC "A stepped insulator carries the test line across the booth. A cutback diode is brown at its soldered edge. Ways lead west to Receive Relay, north to Foil Reader and east to Pressure Recorder.")
 (WEST TO RELAY)
 (NORTH TO VX-EDGE)
 (EAST TO VX-COUNTER)>

<OBJECT VX-STUTTER-PROP (IN VX-STUTTER) (DESC "cutback diode")
 (SYNONYM DIODE STOP) (ADJECTIVE CUTBACK)
 (FLAGS NDESCBIT) (ACTION VX-STUTTER-PROP-F)>

<ROOM VX-EDGE (IN ROOMS) (DESC "Foil Reader") (FLAGS RLANDBIT ONBIT)
 (LDESC "The floor makes steel links sound like small glass breaking. A narrow foil cassette has been mounted with its writing outward. Ways lead south to Return Test Booth, east to Time Base and north to Manual Signal Reach.")
 (SOUTH TO VX-STUTTER)
 (EAST TO VX-DIAL2)
 (NORTH TO VX-WIND)>

<OBJECT VX-EDGE-PROP (IN VX-EDGE) (DESC "foil cassette")
 (SYNONYM CASSETTE FOIL SHELL) (ADJECTIVE FOIL)
 (FLAGS NDESCBIT READBIT) (ACTION VX-EDGE-PROP-F)>

<ROOM VX-DIAL2 (IN ROOMS) (DESC "Time Base") (FLAGS RLANDBIT ONBIT)
 (LDESC "A razor of light crosses a dial almost too deep to look into. A phase dial on the other side has an ordinary screw drive. Ways lead west to Foil Reader, east to Training Haul, south to Pressure Hatch Step and north to Shield Bench.")
 (WEST TO VX-EDGE)
 (EAST TO VX-TRIAL)
 (SOUTH TO VX-TRAP IF VX-READBACK-OPEN ELSE "The interlock bar on the Pressure Hatch Step still holds the reference cut closed.")
 (NORTH TO VX-MUTE)>

<OBJECT VX-DIAL2-PROP (IN VX-DIAL2) (DESC "phase dial")
 (SYNONYM DIAL PHASE GEAR) (ADJECTIVE PHASE)
 (FLAGS NDESCBIT) (ACTION VX-DIAL2-PROP-F)>

<ROOM VX-TRIAL (IN ROOMS) (DESC "Training Haul") (FLAGS RLANDBIT ONBIT)
 (LDESC "The leftmost cabinet leans well away from the walkway. A hinged cue card faces the wall like an ostracised thing. Ways lead west to Time Base and south to Pickup Drawer.")
 (WEST TO VX-DIAL2)
 (SOUTH TO VX-POCHE)>

<OBJECT VX-TRIAL-PROP (IN VX-TRIAL) (DESC "hinged cue card")
 (SYNONYM CARD TRAINING CUE) (ADJECTIVE HINGED CUE)
 (FLAGS NDESCBIT READBIT) (ACTION VX-TRIAL-PROP-F)>

<ROOM VX-POCHE (IN ROOMS) (DESC "Pickup Drawer") (FLAGS RLANDBIT ONBIT)
 (LDESC "The drawer is heavier at the near end. A passive pickup is bolted against one of its stops. Ways lead north to Training Haul and east to Shield Bench.")
 (NORTH TO VX-TRIAL)
 (EAST TO VX-MUTE)>

<OBJECT VX-POCHE-PROP (IN VX-POCHE) (DESC "passive pickup")
 (SYNONYM PICKUP COIL SENSOR) (ADJECTIVE PASSIVE)
 (FLAGS NDESCBIT) (ACTION VX-POCHE-PROP-F)>

<ROOM VX-MUTE (IN ROOMS) (DESC "Shield Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bench is lined with copper bars set into a black soft pad. A grounding braid lies over the only exit for the old receiver line. Ways lead west to Pickup Drawer, north to Readback Niche, northeast to Bored Ring and south to Time Base.")
 (WEST TO VX-POCHE)
 (NORTH TO VX-SHARD)
 (NE TO VX-OBS)
 (SOUTH TO VX-DIAL2)>

<OBJECT VX-MUTE-PROP (IN VX-MUTE) (DESC "grounding braid")
 (SYNONYM BRAID STRAP EARTH) (ADJECTIVE GROUNDING)
 (FLAGS NDESCBIT) (ACTION VX-MUTE-PROP-F)>

<ROOM VX-SHARD (IN ROOMS) (DESC "Readback Niche") (FLAGS RLANDBIT ONBIT)
 (LDESC "An unlit screen seems an especially polite thing to have in the dark. A readback strip lies clipped to the optical edge reader instead. Ways lead south to Shield Bench, east to Envelope Test, west to Collector's Wall and northeast to Capsule Rack.")
 (SOUTH TO VX-MUTE)
 (EAST TO VX-MEMENTO)
 (WEST TO VX-COINS)
 (NE TO VX-CARGO)>

<OBJECT VX-SHARD-PROP (IN VX-SHARD) (DESC "readback strip")
 (SYNONYM STRIP READBACK SAMPLE) (ADJECTIVE READBACK)
 (FLAGS NDESCBIT READBIT) (ACTION VX-SHARD-PROP-F)>

<ROOM VX-MEMENTO (IN ROOMS) (DESC "Envelope Test") (FLAGS RLANDBIT ONBIT)
 (LDESC "In a plastic box nearly too big for the test bench a row of envelopes is still flat. A numbered envelope has its rear flap half undone. Ways lead west to Readback Niche and south to Passive Evidence Press.")
 (WEST TO VX-SHARD)
 (SOUTH TO VX-TRANSFER)>

<OBJECT VX-MEMENTO-PROP (IN VX-MEMENTO) (DESC "numbered envelope")
 (SYNONYM NOTE ENVELOPE) (ADJECTIVE NUMBERED)
 (FLAGS NDESCBIT) (ACTION VX-MEMENTO-PROP-F)>


;"Rendezvous preparations"

<ROOM VX-WIND (IN ROOMS) (DESC "Manual Signal Reach") (FLAGS RLANDBIT ONBIT)
 (LDESC "The light at the window falls without warming your sleeve. A signal ribbon is tied round a narrow copper spindle away from the pane. Ways lead down to Launch Cupola, north to Beacon Winch and south to Foil Reader.")
 (DOWN TO LAUNCH)
 (NORTH TO VX-CRANK)
 (SOUTH TO VX-EDGE)>

<OBJECT VX-WIND-PROP (IN VX-WIND) (DESC "signal ribbon")
 (SYNONYM RIBBON SIGNAL CLOTH) (ADJECTIVE SIGNAL)
 (FLAGS NDESCBIT) (ACTION VX-WIND-PROP-F)>

<ROOM VX-CRANK (IN ROOMS) (DESC "Beacon Winch") (FLAGS RLANDBIT ONBIT)
 (LDESC "A short stair coils round the beacon axle. A hand crank leans out beyond the end of the safety plate. Ways lead south to Manual Signal Reach and east to Capsule Rack.")
 (SOUTH TO VX-WIND)
 (EAST TO VX-CARGO)>

<OBJECT VX-CRANK-PROP (IN VX-CRANK) (DESC "hand crank")
 (SYNONYM CRANK WINCH HANDLE) (ADJECTIVE HAND)
 (FLAGS NDESCBIT) (ACTION VX-CRANK-PROP-F)>

<ROOM VX-CARGO (IN ROOMS) (DESC "Capsule Rack") (FLAGS RLANDBIT ONBIT)
 (LDESC "There are holes to stand in where a much larger cage once turned. A capsule saddle holds a spare retaining collar. Ways lead west to Beacon Winch, south to Cargo Console, southwest to Readback Niche and north to Transfer Vestibule.")
 (WEST TO VX-CRANK)
 (SOUTH TO VX-LATCH)
 (SW TO VX-SHARD)
 (NORTH TO VX-VEST)>

<OBJECT VX-CARGO-PROP (IN VX-CARGO) (DESC "retaining collar")
 (SYNONYM COLLAR SADDLE RING) (ADJECTIVE RETAINING)
 (FLAGS NDESCBIT) (ACTION VX-CARGO-PROP-F)>

<ROOM VX-LATCH (IN ROOMS) (DESC "Cargo Console") (FLAGS RLANDBIT ONBIT)
 (LDESC "The left shutter hides a label that traces its own cable run. A separate red cargo shutter is suspended above the holding tray. Ways lead north to Capsule Rack, east to Write-only Shelf and south to Isolated Storage.")
 (NORTH TO VX-CARGO)
 (EAST TO VX-FLAG)
 (SOUTH TO VX-ASH)>

<OBJECT VX-LATCH-PROP (IN VX-LATCH) (DESC "cargo shutter")
 (SYNONYM SHUTTER CARGO SCREEN) (ADJECTIVE CARGO)
 (FLAGS NDESCBIT) (ACTION VX-LATCH-PROP-F)>

<ROOM VX-FLAG (IN ROOMS) (DESC "Write-only Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is a row of compressed paper blocks with all the edges square. A hand-lettered transfer card lies between struts. Ways lead west to Cargo Console and north to Stores Flagging.")
 (WEST TO VX-LATCH)
 (NORTH TO VX-LIBRAR)>

<OBJECT VX-FLAG-PROP (IN VX-FLAG) (DESC "transfer card")
 (SYNONYM CARD TRANSFER ROUTE) (ADJECTIVE TRANSFER)
 (FLAGS NDESCBIT READBIT) (ACTION VX-FLAG-PROP-F)>

<ROOM VX-LIBRAR (IN ROOMS) (DESC "Stores Flagging") (FLAGS RLANDBIT ONBIT)
 (LDESC "Under the steel shelf you can hear each tick of the beacon mechanism. A stores punch rests behind a little stop plate. Ways lead south to Write-only Shelf and east to Unpowered Ladder.")
 (SOUTH TO VX-FLAG)
 (EAST TO VX-RISER)>

<OBJECT VX-LIBRAR-PROP (IN VX-LIBRAR) (DESC "stores punch")
 (SYNONYM PUNCH MARK) (ADJECTIVE STORES)
 (FLAGS NDESCBIT) (ACTION VX-LIBRAR-PROP-F)>

<ROOM VX-RISER (IN ROOMS) (DESC "Unpowered Ladder") (FLAGS RLANDBIT ONBIT)
 (LDESC "The lower rungs are metal and the upper ones ceramic. A dry safety catch keeps a service path from shaking at its hinge. Ways lead west to Stores Flagging, south to Transfer Vestibule and north to Observation Seat.")
 (WEST TO VX-LIBRAR)
 (SOUTH TO VX-VEST)
 (NORTH TO VX-OUTLINE IF VX-LADDER-OPEN ELSE "The safety catch on the Unpowered Ladder is still set.")>

<OBJECT VX-RISER-PROP (IN VX-RISER) (DESC "safety catch")
 (SYNONYM CATCH SAFETY LEVER) (ADJECTIVE SAFETY)
 (FLAGS NDESCBIT) (ACTION VX-RISER-PROP-F)>

<ROOM VX-VEST (IN ROOMS) (DESC "Transfer Vestibule") (FLAGS RLANDBIT ONBIT)
 (LDESC "Warm air from the capsule circuit leaves a dry stripe across the floor. A manifest plate has room for one line after the signatures. Ways lead north to Unpowered Ladder, south to Capsule Rack and east to Passive Evidence Press.")
 (NORTH TO VX-RISER)
 (SOUTH TO VX-CARGO)
 (EAST TO VX-TRANSFER)>

<OBJECT VX-VEST-PROP (IN VX-VEST) (DESC "manifest plate")
 (SYNONYM PLATE MANIFEST NAMES) (ADJECTIVE MANIFEST)
 (FLAGS NDESCBIT READBIT) (ACTION VX-VEST-PROP-F)>


;"Material record beneath the centre"

<ROOM VX-OBS (IN ROOMS) (DESC "Bored Ring") (FLAGS RLANDBIT ONBIT)
 (LDESC "A circle of old bolt holes marks where a partition once divided the deck. A witness cylinder is kept inside the farthest hole. Ways lead south to Physical Archive, north to Loss Index, west to Lunch Bench, southwest to Shield Bench and east to Calibration Gate.")
 (SOUTH TO RECORDS)
 (NORTH TO VX-NUMBERS)
 (WEST TO VX-TRAY)
 (SW TO VX-MUTE)
 (EAST TO VX-STILE)>

<OBJECT VX-OBS-PROP (IN VX-OBS) (DESC "witness cylinder")
 (SYNONYM CYLINDER WITNESS PLUG) (ADJECTIVE WITNESS)
 (FLAGS NDESCBIT) (ACTION VX-OBS-PROP-F)>

<ROOM VX-NUMBERS (IN ROOMS) (DESC "Loss Index") (FLAGS RLANDBIT ONBIT)
 (LDESC "Above a black shelf a dry funnel has been turned on its side. An accession fold is propped open under the edge. Ways lead south to Bored Ring, east to Photo Dark and west to Handwriting Booth.")
 (SOUTH TO VX-OBS)
 (EAST TO VX-SILVER)
 (WEST TO VX-WRITING)>

<OBJECT VX-NUMBERS-PROP (IN VX-NUMBERS) (DESC "accession fold")
 (SYNONYM FOLD INDEX RECORD) (ADJECTIVE ACCESSION)
 (FLAGS NDESCBIT READBIT) (ACTION VX-NUMBERS-PROP-F)>

<ROOM VX-SILVER (IN ROOMS) (DESC "Photo Dark") (FLAGS RLANDBIT ONBIT)
 (LDESC "The dark here has a grey rather than a blue edge. A silver print leans backwards at the end of the developer frame. Ways lead west to Loss Index and south to Calibration Gate.")
 (WEST TO VX-NUMBERS)
 (SOUTH TO VX-STILE)>

<OBJECT VX-SILVER-PROP (IN VX-SILVER) (DESC "silver print")
 (SYNONYM PRINT PHOTO PICTURE) (ADJECTIVE SILVER)
 (FLAGS NDESCBIT) (ACTION VX-SILVER-PROP-F)>

<ROOM VX-STILE (IN ROOMS) (DESC "Calibration Gate") (FLAGS RLANDBIT ONBIT)
 (LDESC "Your hand can reach every rail of the turnstile at once. A calibration latch stays open exactly as wide as the peg beside it. Ways lead north to Photo Dark, east to Isolated Storage and west to Bored Ring.")
 (NORTH TO VX-SILVER)
 (EAST TO VX-ASH)
 (WEST TO VX-OBS)>

<OBJECT VX-STILE-PROP (IN VX-STILE) (DESC "calibration latch")
 (SYNONYM LATCH CALIBRATION CATCH) (ADJECTIVE CALIBRATION)
 (FLAGS NDESCBIT) (ACTION VX-STILE-PROP-F)>

<ROOM VX-ASH (IN ROOMS) (DESC "Isolated Storage") (FLAGS RLANDBIT ONBIT)
 (LDESC "The cabinets bear paper labels the same colour as the air inside. A plain insulated tin sits alone in a cross of latches. Ways lead west to Calibration Gate, south to Record Cut and north to Cargo Console.")
 (WEST TO VX-STILE)
 (SOUTH TO VX-SHUTTER)
 (NORTH TO VX-LATCH)>

<OBJECT VX-ASH-PROP (IN VX-ASH) (DESC "insulated tin")
 (SYNONYM TIN CASE INSULATED) (ADJECTIVE INSULATED)
 (FLAGS NDESCBIT) (ACTION VX-ASH-PROP-F)>

<ROOM VX-SHUTTER (IN ROOMS) (DESC "Record Cut") (FLAGS RLANDBIT ONBIT)
 (LDESC "A long stock of wood sits close to the shielding glass. Its write pin rattles when you walk under it. Ways lead north to Isolated Storage, east to Opposite Observation and west to Passive Evidence Press.")
 (NORTH TO VX-ASH)
 (EAST TO VX-GUARD)
 (WEST TO VX-TRANSFER)>

<OBJECT VX-SHUTTER-PROP (IN VX-SHUTTER) (DESC "write pin")
 (SYNONYM PIN WRITING STYLUS) (ADJECTIVE WRITE)
 (FLAGS NDESCBIT) (ACTION VX-SHUTTER-PROP-F)>

<ROOM VX-GUARD (IN ROOMS) (DESC "Opposite Observation") (FLAGS RLANDBIT ONBIT)
 (LDESC "The conduit curves just far enough to hide the archive door. An evidence shelf takes light from one side of the curve. Ways lead west to Record Cut and north to Passive Evidence Press.")
 (WEST TO VX-SHUTTER)
 (NORTH TO VX-TRANSFER)>

<OBJECT VX-GUARD-PROP (IN VX-GUARD) (DESC "evidence shelf")
 (SYNONYM SILL SHELF) (ADJECTIVE EVIDENCE)
 (FLAGS NDESCBIT) (ACTION VX-GUARD-PROP-F)>

<ROOM VX-TRANSFER (IN ROOMS) (DESC "Passive Evidence Press") (FLAGS RLANDBIT ONBIT)
 (LDESC "Dry paper against steel gives this room the smell of over-sharpened pencils. A packet press sits exactly under the sentence on its backing plate. Ways lead south to Opposite Observation, north to Envelope Test, west to Transfer Vestibule and east to Record Cut.")
 (SOUTH TO VX-GUARD)
 (NORTH TO VX-MEMENTO)
 (WEST TO VX-VEST)
 (EAST TO VX-SHUTTER)>

<OBJECT VX-TRANSFER-PROP (IN VX-TRANSFER) (DESC "packet press")
 (SYNONYM PRESS SEAL TRAY) (ADJECTIVE PACKET)
 (FLAGS NDESCBIT) (ACTION VX-TRANSFER-PROP-F)>

;"The ward pressure cut. Both ends have independent ways home."

<ROOM SV-MANOMETER (IN ROOMS) (DESC "Manometer Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The passage narrows until you have to turn a shoulder. A glass gauge has two needles and only one scale. Above is the Air Plenum Lobby; the return shutter is west in the Relief Recess, an old inspection blister east.")
 (UP TO VX-ANTER) (WEST TO SV-RELIEF) (EAST TO SV-BLISTER)>

<ROOM SV-BLISTER (IN ROOMS) (DESC "Inspection Blister") (FLAGS RLANDBIT ONBIT)
 (LDESC "A handrail bows around the blister, leaving a good place to brace yourself. The paint under it is worn in a short straight line. The gauge passage is back west; a double-glazed alcove lies north.")
 (WEST TO SV-MANOMETER) (NORTH TO SV-GLASS)>

<ROOM SV-GLASS (IN ROOMS) (DESC "Double Glazing") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two panes divide the walkway from the evacuated test space. Your reflection hangs on the farther pane until you lay your sleeve against the near glass. Back south is the inspection blister.")
 (SOUTH TO SV-BLISTER)>

<ROOM SV-RELIEF (IN ROOMS) (DESC "Relief Recess") (FLAGS RLANDBIT ONBIT)
 (LDESC "The flat exhaust duct ends at a return shutter. A ribbed bypass handle stands an arm's length away on a different pipe. North is the treadway landing; east is the gauge passage; a catch pit is down a short ladder.")
 (NORTH TO SV-LANDING) (EAST TO SV-MANOMETER) (DOWN TO SV-CATCH)>

<ROOM SV-CATCH (IN ROOMS) (DESC "Catch Pit") (FLAGS RLANDBIT ONBIT)
 (LDESC "You can see the other side of the shutter from the pit. A sprung brass tongue rests flush with the exhaust mouth. The ladder up is your only way out.")
 (UP TO SV-RELIEF)>

<ROOM SV-LANDING (IN ROOMS) (DESC "Treadway Landing") (FLAGS RLANDBIT ONBIT)
 (ACTION SV-LANDING-F)
 (SOUTH TO SV-RELIEF)
 (NORTH TO SV-TREADWAY IF SV-TREADWAY-OPEN ELSE "The treadway is still upright across the passage. Try the pawl.")>

<ROOM SV-TREADWAY (IN ROOMS) (DESC "Diaphragm Treadway") (FLAGS RLANDBIT ONBIT)
 (LDESC "Your steps cross a joined strip of dimpled plate. The skin of the diaphragm is just above the level of your heel, entirely behind a safety rail. South is the landing; north is the ward vestibule.")
 (SOUTH TO SV-LANDING) (NORTH TO SV-WARD-LOCK)>

<ROOM SV-WARD-LOCK (IN ROOMS) (DESC "Ward Vestibule") (FLAGS RLANDBIT ONBIT)
 (ACTION SV-WARD-LOCK-F)
 (EAST TO CLINIC)
 (SOUTH TO SV-TREADWAY IF SV-TREADWAY-OPEN ELSE "The treadway is standing across the frame. The ward release cannot lower it with a pressure difference.")>

<OBJECT SV-LOBBY-GRILLE (IN VX-ANTER) (DESC "ventilator grille")
 (SYNONYM GRILLE GRILL VENT INTAKE) (ADJECTIVE VENTILATOR LOWER)
 (FLAGS NDESCBIT) (ACTION SV-LOBBY-GRILLE-F)>

<OBJECT SV-GAUGE (IN SV-MANOMETER) (DESC "glass gauge")
 (SYNONYM GAUGE MANOMETER NEEDLE NEEDLES SCALE) (ADJECTIVE GLASS DOUBLE)
 (FLAGS NDESCBIT READBIT) (ACTION SV-GAUGE-F)>

<OBJECT SV-HANDRAIL (IN SV-BLISTER) (DESC "bowed handrail")
 (SYNONYM HANDRAIL RAIL) (ADJECTIVE BOWED PAINTED)
 (FLAGS NDESCBIT) (ACTION SV-HANDRAIL-F)>

<OBJECT SV-GLAZING (IN SV-GLASS) (DESC "double glazing")
 (SYNONYM GLAZING WINDOW GLASS PANE PANES) (ADJECTIVE FAR DOUBLE OUTER)
 (FLAGS NDESCBIT) (ACTION SV-GLAZING-F)>

<OBJECT SV-SHUTTER (IN SV-RELIEF) (DESC "return shutter")
 (SYNONYM SHUTTER RETURN EXHAUST) (ADJECTIVE DUCT RETURN EXHAUST)
 (FLAGS NDESCBIT) (ACTION SV-SHUTTER-F)>

<OBJECT SV-BYPASS (IN SV-RELIEF) (DESC "bypass handle")
 (SYNONYM BYPASS HANDLE) (ADJECTIVE RIBBED BYPASS)
 (FLAGS NDESCBIT) (ACTION SV-BYPASS-F)>

<OBJECT SV-TONGUE (IN SV-CATCH) (DESC "brass tongue")
 (SYNONYM TONGUE FLAP) (ADJECTIVE BRASS SPRUNG)
 (FLAGS NDESCBIT) (ACTION SV-TONGUE-F)>

<OBJECT SV-PAWL (IN SV-LANDING) (DESC "safety pawl")
 (SYNONYM PAWL CATCH LATCH) (ADJECTIVE SAFETY RED LANDING)
 (FLAGS NDESCBIT) (ACTION SV-PAWL-F)>

<OBJECT SV-DIAPHRAGM (IN SV-TREADWAY) (DESC "rubber diaphragm")
 (SYNONYM DIAPHRAGM SKIN MEMBRANE) (ADJECTIVE RUBBER)
 (FLAGS NDESCBIT) (ACTION SV-DIAPHRAGM-F)>

<OBJECT SV-RELEASE (IN SV-WARD-LOCK) (DESC "ward release")
 (SYNONYM RELEASE LEVER LATCH) (ADJECTIVE WARD MANUAL)
 (FLAGS NDESCBIT) (ACTION SV-PAWL-F)>

<OBJECT SV-CONTACT (IN SV-WARD-LOCK) (DESC "contact strip")
 (SYNONYM CONTACT STRIP MARK PRINT TRACE) (ADJECTIVE CONTACT SMALL YELLOW)
 (FLAGS NDESCBIT READBIT) (ACTION SV-CONTACT-F)>
