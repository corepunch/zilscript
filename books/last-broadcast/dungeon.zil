<GLOBAL LX-TIDE-NOTED <>>
<GLOBAL LX-MONITOR-OFF <>>
<GLOBAL LX-MONITOR-HEARD <>>
<GLOBAL LX-SERVICE-CUT <>>
<GLOBAL LX-RISER-OPEN <>>
<GLOBAL LX-MARKED-ACCOUNTS <>>
<GLOBAL LX-AUDITED <>>
<GLOBAL LX-SECOND-WITNESS <>>
<GLOBAL LX-SEALED <>>

<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT>
<GLOBAL LB-WON <>>
<GLOBAL LB-CLOCK <>>
<GLOBAL LB-SOUND <>>
<GLOBAL LB-PROVENANCE <>>
<GLOBAL LB-TRACE <>>
<GLOBAL LB-WEAPON <>>
<GLOBAL LB-ROUTE <>>
<GLOBAL LB-RUTH-CLEARED <>>
<GLOBAL LB-EDITH-CLEARED <>>
<GLOBAL LB-TOMAS-CLEARED <>>
<GLOBAL LB-MOTIVE <>>
<GLOBAL LB-RECONSTRUCTED <>>
<GLOBAL LB-STAIN-SEEN <>>
<GLOBAL LB-LEDGER-SEEN <>>
<GLOBAL LB-DRESSING-SEEN <>>
<GLOBAL LB-RECEIPT-SEEN <>>

<OBJECT LB-RELIEF-TOPIC (IN LOCAL-GLOBALS) (DESC "relief parcels")
 (SYNONYM RELIEF PARCELS AID) (FLAGS NDESCBIT)>
<OBJECT LB-HATCH (IN LOCAL-GLOBALS) (DESC "service hatch") (SYNONYM HATCH TRAPDOOR SPINDLE BOLT SMEAR) (ADJECTIVE SERVICE SQUARE FLUSH OPEN OFFICE IRON) (FLAGS NDESCBIT DOORBIT) (INTERACTIONS "USE-WITH:LB-SPANNER,LB-STYLUS;OPEN:LB-SPANNER;UNLOCK:LB-SPANNER") (ACTION LB-HATCH-F)>
<OBJECT LB-TEA-TOPIC (IN LOCAL-GLOBALS) (DESC "tea")
 (SYNONYM TEA DRINK) (ADJECTIVE COLD) (FLAGS NDESCBIT)>
<OBJECT LB-VANE (IN LOCAL-GLOBALS) (DESC "Julian Vane") (SYNONYM VANE OWNER JULIAN) (ADJECTIVE JULIAN VANE) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-VANE-F)>
<OBJECT LB-BROADCAST (IN LOCAL-GLOBALS) (DESC "broadcast") (SYNONYM BROADCAST APPEAL ALIBI VOICE SOUND MURDER RECORDING) (ADJECTIVE APPEAL RECORDED SIX-MINUTE) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-BROADCAST-F)>
<OBJECT LB-COVERED-WALK (IN LOCAL-GLOBALS) (DESC "covered walk")
    (SYNONYM WALK WALKWAY BOARDS) (ADJECTIVE COVERED WOODEN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "A strip of corrugated tin keeps the middle boards dry. Rain blows in on the aerial side.")
    (ACTION LB-COVERED-WALK-F)>
<OBJECT LB-DOORS (IN LOCAL-GLOBALS) (DESC "door")
    (SYNONYM DOOR DOORS DOORWAY PANEL) (ADJECTIVE PAINTED GLASS)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "An ordinary painted door, swollen with the damp. Like every door in the station it stands open, and none of them has a lock worth the name.")
    (ACTION LB-DOORS-F)>
<OBJECT LB-LADDER (IN LOCAL-GLOBALS) (DESC "iron ladder")
    (SYNONYM LADDER RUNGS) (ADJECTIVE IRON)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "An iron ladder, its rungs worn bright, bolted to the wall of the shaft between the workshop and the generator room.")
    (ACTION LB-LADDER-F)>
<OBJECT LB-MARKER-TOPIC (IN LOCAL-GLOBALS) (DESC "roof lamp")
 (SYNONYM LAMP LAMPS LIGHT LIGHTS MARKER) (ADJECTIVE ROOF MARKER)
 (FLAGS NDESCBIT)>

<OBJECT LB-RELIEF-GRILLE (IN LOCAL-GLOBALS) (DESC "iron grille")
 (SYNONYM GRILLE GRILL BARS APERTURE) (ADJECTIVE IRON NARROW)
 (FLAGS NDESCBIT) (ACTION LB-RELIEF-GRILLE-F)>

<ROOM LB-LANDING (IN ROOMS) (DESC "Saint Bride Landing")
 (EAST TO LX-EBB)
	(LDESC "You are on the landing stage below the station, where the mail boat ties up in better weather. Rain drives across the planks, and every few seconds a wave bursts over the breakwater and runs back hissing between them. A salt-crusted station clock is bolted to an iron post at the head of the landing. Ahead, through the station's open door, a hall light swings on its bracket. The station hall lies to the north. There is no boat tonight. East lies Ebb Steps.")
	(NORTH TO LB-HALL) (GLOBAL LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-HALL (IN ROOMS) (DESC "Station Hall")
	(LDESC "This is the hall of the station, a narrow room of varnished pine that smells of paraffin and wet oilskins. Water from the coats on their pegs has made a dark pool on the floor, and a freshly lettered appeal board hangs beside the door. Whoever killed Vane is still shut in here with the people who wanted to save his station. Vane's office is to the north, the studio to the east and the kitchen to the west. Wooden stairs climb up to the bunkroom, and the landing stage is back to the south.")
	(NORTH TO LB-OFFICE) (EAST TO LB-STUDIO) (WEST TO LB-KITCHEN) (UP TO LB-BUNKROOM) (SOUTH TO LB-LANDING) (GLOBAL LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-OFFICE (IN ROOMS) (DESC "Vane's Office")
	(ACTION LB-OFFICE-F)
	(SOUTH TO LB-HALL) (DOWN TO LB-PASSAGE IF LB-HATCH IS OPEN ELSE "The hatch is bolted shut; its square spindle takes a spanner.") (GLOBAL LB-HATCH LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-STUDIO (IN ROOMS) (DESC "Broadcast Studio")
 (NORTH TO LX-DUBBING)
	(LDESC "This is the broadcast studio, a small square room hung all round with brown felt to deaden the sound. In here the storm is only a pressure against the walls, and your own breathing seems loud. A microphone stands in the middle of the floor, a small red lamp glowing at its collar. A felt-lined ledge runs under the inner wall. Ruth Bell waits beside it, murmuring to herself in the trained voice of an announcer. The hall is back to the west, and a door with a glass panel leads east into the control room. North lies Dubbing Walk.")
	(WEST TO LB-HALL) (EAST TO LB-CONTROL) (GLOBAL LB-VANE LB-BROADCAST LB-DOORS LB-TEA-TOPIC) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-CONTROL (IN ROOMS) (ACTION LB-CONTROL-LOOK) (DESC "Control Room")
	(WEST TO LB-STUDIO) (NORTH TO LB-CUTTING) (SOUTH TO LB-WORKSHOP) (GLOBAL LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-CUTTING (IN ROOMS) (ACTION LB-CUTTING-LOOK) (DESC "Disc Cutting Room")
	(SOUTH TO LB-CONTROL) (EAST TO LB-ARCHIVE) (GLOBAL LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-ARCHIVE (IN ROOMS) (ACTION LB-ARCHIVE-LOOK) (DESC "Record Archive")
	(WEST TO LB-CUTTING) (GLOBAL LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-WORKSHOP (IN ROOMS) (DESC "Service Workshop")
 (EAST TO LX-CHARTROOM)
	(LDESC "This is the service workshop, a low room that smells of solder and machine oil. Coils of wire and the gutted cases of old receivers crowd the shelves, and burn marks freckle the long workbench. The control room is up a step to the north. An iron ladder goes down to the generator room, and the floor trembles faintly with its engine. East lies Pay Desk.")
	(NORTH TO LB-CONTROL) (DOWN TO LB-GENERATOR) (GLOBAL LB-LADDER) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-GENERATOR (IN ROOMS) (DESC "Generator Room")
 (EAST TO LX-SUMP)
	(LDESC "You are in the generator room, under the workshop. A diesel generator fills most of the space, thumping steadily, and the smell of hot oil is thick enough to taste. Beside it a small recording instrument ticks over a drum of paper. An iron ladder leads up to the workshop, and the cable passage begins to the north. East lies Intake Sump.")
	(UP TO LB-WORKSHOP) (NORTH TO LB-PASSAGE) (GLOBAL LB-LADDER) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-PASSAGE (IN ROOMS) (DESC "Cable Passage")
	(ACTION LB-PASSAGE-F)
	(SOUTH TO LB-GENERATOR) (UP TO LB-OFFICE IF LB-HATCH IS OPEN ELSE "The hatch is bolted shut; a square spindle faces you.") (GLOBAL LB-HATCH) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-KITCHEN (IN ROOMS) (ACTION LB-KITCHEN-LOOK) (DESC "Station Kitchen")
	(EAST TO LB-HALL) (WEST TO LB-TELEGRAPH) (GLOBAL LB-VANE LB-BROADCAST LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-TELEGRAPH (IN ROOMS) (DESC "Telegraph Room")
 (NORTH TO LX-CANVAS)
	(LDESC "This is the telegraph room, hardly bigger than a cupboard and crowded with glass batteries and coils of wire. The brass sounder of the telegraph clicks to itself, and Tomas Vale, the operator, sits hunched at the key without a word. The kitchen is back to the east. Iron stairs climb up through a trapdoor to the aerial platform, and cold air comes down them. North lies Reliance Shelter.")
	(EAST TO LB-KITCHEN) (UP TO LB-PLATFORM) (GLOBAL LB-VANE LB-BROADCAST LB-RELIEF-TOPIC) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-PLATFORM (IN ROOMS) (DESC "Aerial Platform")
 (NORTH TO LX-WALKFAST)
	(LDESC "You are on the aerial platform, on the roof of the station and open to the full force of the gale. The aerial wires climb from here into the dark, humming in the wind, and a green signal lamp shines on the wet iron. Cold rain drives across the platform in sheets. Iron stairs lead down to the telegraph room. A covered walk runs across the roof to the bunkroom. North lies Covered Eave.")
	(DOWN TO LB-TELEGRAPH) (EAST TO LB-BUNKROOM) (GLOBAL LB-COVERED-WALK) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-BUNKROOM (IN ROOMS) (DESC "Staff Bunkroom")
 (NORTH TO LX-SPINE)
	(LDESC "This is the staff bunkroom, under the eaves at the top of the house. Four iron bunks stand against the walls, and the rain is loud just overhead. Ada Mercer, the station engineer, sits very straight on a hard chair beneath a maintenance roster pinned to the wall. The stairs lead down to the hall. A door opens onto the covered walk, which crosses the roof to the aerial platform. North lies Evidence Recess.")
	(DOWN TO LB-HALL) (WEST TO LB-PLATFORM) (GLOBAL LB-VANE LB-BROADCAST LB-COVERED-WALK LB-DOORS) (FLAGS RLANDBIT ONBIT)>

<ROOM LX-SPINE (IN ROOMS) (DESC "Evidence Recess") (FLAGS RLANDBIT ONBIT)
 (LDESC "A white diagonal drips along the wall where the roof is cracked. A file spine stays dry between two surviving ledges. Ways lead south to Staff Bunkroom, east to Insurance Landing, west to Jointing Desk, southwest to Tool Return Bay and northeast to Quiet Cut.")
 (SOUTH TO LB-BUNKROOM)
 (EAST TO LX-TAGSTAMP)
 (WEST TO LX-JOIN)
 (SW TO LX-ROLLUP)
 (NE TO LX-COLDWALK)>
<ROOM LX-TAGSTAMP (IN ROOMS) (DESC "Insurance Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A wooden scale projects out over the passage. Its steel report die hangs above a narrow platform where a packet could be raised. Ways lead west to Evidence Recess, north to Witness Chair and northeast to Investigator's Shelf.")
 (WEST TO LX-SPINE)
 (NORTH TO LX-LIFTBENCH)
 (NE TO LX-BOXSLOT)>
<ROOM LX-LIFTBENCH (IN ROOMS) (DESC "Witness Chair") (FLAGS RLANDBIT ONBIT)
 (LDESC "One chair faces the wall rather than the table. A folded green handrail under its seat is padded with old rope. Ways lead south to Insurance Landing, east to Transfer Recess and north to Top of the Rack.")
 (SOUTH TO LX-TAGSTAMP)
 (EAST TO LX-ROPECROSS)
 (NORTH TO LX-SOAK)>
<ROOM LX-ROPECROSS (IN ROOMS) (DESC "Transfer Recess") (FLAGS RLANDBIT ONBIT)
 (LDESC "The passage narrows around a pillar of lime. A proof cord sits between two hooks on the inner side. Ways lead west to Witness Chair, south to Investigator's Shelf and east to Test Rack.")
 (WEST TO LX-LIFTBENCH)
 (SOUTH TO LX-BOXSLOT)
 (EAST TO LX-RETURNKEY IF LX-SERVICE-CUT ELSE "The witness cutout in the Test Rack holds the dry recess shut.")>
<ROOM LX-BOXSLOT (IN ROOMS) (DESC "Investigator's Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "You can turn in a little more space here, with boards either side to keep papers dry. A numbered seal box has two unoccupied slots. Ways lead north to Transfer Recess, east to Storm Statement Room, west to Sale Forms Office and southwest to Insurance Landing.")
 (NORTH TO LX-ROPECROSS)
 (EAST TO LX-SLAT)
 (WEST TO LX-FORM)
 (SW TO LX-TAGSTAMP)>
<ROOM LX-SLAT (IN ROOMS) (DESC "Storm Statement Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The rain sounds different above three thin slats in place of a plank. A row of statement cards is flat beneath an old brass stay. Ways lead west to Investigator's Shelf, north to Quiet Cut and south to Parcel Room.")
 (WEST TO LX-BOXSLOT)
 (NORTH TO LX-COLDWALK)
 (SOUTH TO LX-UNIONSEAL)>
<ROOM LX-COLDWALK (IN ROOMS) (DESC "Quiet Cut") (FLAGS RLANDBIT ONBIT)
 (LDESC "Here you can hear the waves without hearing their first strike. A black acoustic shield projects from the doorframe. Ways lead south to Storm Statement Room, east to Mail Capstan and southwest to Evidence Recess.")
 (SOUTH TO LX-SLAT)
 (EAST TO LX-RAINCHECK)
 (SW TO LX-SPINE)>
<ROOM LX-RAINCHECK (IN ROOMS) (DESC "Mail Capstan") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is a narrow time when the wind falls enough to hear water dropping in the centre of the shaft. A hand capstan takes a heavy rope over a small dry pulley. Ways lead west to Quiet Cut and east to Auxiliary Lamp Cabinet.")
 (WEST TO LX-COLDWALK)
 (EAST TO LX-LEVER)>
<ROOM LB-DRIP-STAIR (IN ROOMS) (DESC "Drip Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "A copper wire comes down the wall, then makes a little bow before it goes indoors. Rain falls from the bottom of the bow instead of following it into the station. A job board hangs where the stairs flatten. The Covered Eave is south; the proving bench is north.")
 (SOUTH TO LX-WALKFAST) (NORTH TO LB-RETURN-BENCH)>
<ROOM LB-RETURN-BENCH (IN ROOMS) (DESC "Return-Line Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pike works at a bench narrow enough to school a child at. She draws a strip of paper between two contacts and shakes the filings out into her palm. A spring crank stands beside her. The Drip Stair lies south, the Receiver Hood east, and a low doorway leads north to the Cutout Cupboard.")
 (SOUTH TO LB-DRIP-STAIR) (EAST TO LB-RECEIVER-HOOD) (NORTH TO LB-CUTOUT-CUPBOARD) (GLOBAL LB-BROADCAST)>
<ROOM LB-CUTOUT-CUPBOARD (IN ROOMS) (DESC "Cutout Cupboard") (FLAGS RLANDBIT ONBIT)
 (LDESC "The station's return pair ends here at a wooden cutout lever. Nothing else is connected to it. One cable runs down through the bench wall; the other disappears east under the receiver floor. The bench is south and the hood is southeast.")
 (SOUTH TO LB-RETURN-BENCH) (SE TO LB-RECEIVER-HOOD)>
<ROOM LB-RECEIVER-HOOD (IN ROOMS) (DESC "Receiver Hood") (FLAGS RLANDBIT ONBIT)
 (LDESC "Felt covers the partition so well that you cannot make out Pike's filing from here. Two brass bells stand above a single paper strip. The terminals beside them are stamped CRANK and RETURN. The bench is west and the cutout cupboard is northwest.")
 (WEST TO LB-RETURN-BENCH) (NW TO LB-CUTOUT-CUPBOARD)>
<ROOM LB-LOW-SIGHT (IN ROOMS) (DESC "Low Sight") (FLAGS RLANDBIT ONBIT)
 (LDESC "The parapet cut is low enough to make you put a knee against the tar. Its narrow sight slot looks across a roof valley, exactly where wind drives the rain. Wind Screen is south; Watch Recess is east; the Scupper Stage is north.")
 (SOUTH TO LX-LATTICE) (EAST TO LB-WATCH-RECESS) (NORTH TO LB-SCUPPER-STAGE)>
<ROOM LB-WATCH-RECESS (IN ROOMS) (DESC "Watch Recess") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-WATCH-RECESS-F)
 (WEST TO LB-LOW-SIGHT) (EAST TO LB-GAUGE-WALK) (NORTH TO LB-HIGH-SIGHT)
 (GLOBAL LB-MARKER-TOPIC)>
<ROOM LB-SCUPPER-STAGE (IN ROOMS) (DESC "Scupper Stage") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two crossed planks reach the roof valley without taking your boots into it. A scupper wheel sits in a clamp at the far end. You can lean over it to see the valley floor. Low Sight is south; High Sight is east.")
 (SOUTH TO LB-LOW-SIGHT) (EAST TO LB-HIGH-SIGHT)>
<ROOM LB-HIGH-SIGHT (IN ROOMS) (DESC "High Sight") (FLAGS RLANDBIT ONBIT)
 (LDESC "The valley is below your feet instead of in front of your eyes. A sight frame has been screwed to the stone at shoulder height. The scupper is west, the Watch Recess south, and the Marker Loft east.")
 (WEST TO LB-SCUPPER-STAGE) (SOUTH TO LB-WATCH-RECESS) (EAST TO LB-MARKER-LOFT)>
<ROOM LB-MARKER-LOFT (IN ROOMS) (DESC "Marker Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "A roof lamp stands in a frame of slate. Its hinged hood blacks out the valley without putting the lamp out. High Sight is west; the gauge walk is south.")
 (WEST TO LB-HIGH-SIGHT) (SOUTH TO LB-GAUGE-WALK)>
<ROOM LB-GAUGE-WALK (IN ROOMS) (DESC "Beam Gauge Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The wall here is chalked off in squares. A thin beam gauge has a square missing, with enough grey sky showing to see that it was cut deliberately. Watch Recess is west, Marker Loft north, and Aerial Anchor southwest.")
 (WEST TO LB-WATCH-RECESS) (NORTH TO LB-MARKER-LOFT) (SW TO LX-CONDOR)>
<ROOM LB-OIL-STEPS (IN ROOMS) (DESC "Oil Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "A boot has printed a white half-moon of salt on every second tread. A gear roster is clipped under a fold of tin. Boat-hook Rack is west, the Peg Porch south, and the Seam Room east.")
 (WEST TO LX-BOATHOOK) (SOUTH TO LB-PEG-PORCH) (EAST TO LB-SEAM-ROOM)>
<ROOM LB-PEG-PORCH (IN ROOMS) (DESC "Peg Porch") (FLAGS RLANDBIT ONBIT)
 (LDESC "The pegs have all been driven in at shoulder height, except the last, which sits where somebody shorter could take their own coat. The Oil Steps are north and the Salt Store east.")
 (NORTH TO LB-OIL-STEPS) (EAST TO LB-SALT-STORE)>
<ROOM LB-SALT-STORE (IN ROOMS) (DESC "Salt Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "A shallow tray catches the salt knocked out of work clothes. The ridge in it is as sharp as sand at the foot of a door. Peg Porch is west, the Seam Room north, and the Storm Bench east.")
 (WEST TO LB-PEG-PORCH) (NORTH TO LB-SEAM-ROOM) (EAST TO LB-STORM-BENCH)>
<ROOM LB-SEAM-ROOM (IN ROOMS) (DESC "Seam Room") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-SEAM-ROOM-F)
 (WEST TO LB-OIL-STEPS) (SOUTH TO LB-SALT-STORE) (EAST TO LB-ISSUE-LANDING)
 (GLOBAL LB-COAT-TOPIC)>
<ROOM LB-ISSUE-LANDING (IN ROOMS) (DESC "Issue Landing") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-ISSUE-LANDING-F)
 (WEST TO LB-SEAM-ROOM) (SOUTH TO LB-STORM-BENCH)
 (GLOBAL LB-COAT-TOPIC)>
<ROOM LB-STORM-BENCH (IN ROOMS) (DESC "Storm Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "From the bench you can see the path the messenger will take without having to stand in it. Water slants into a chalked recess where an oiled strap has been stretched as a test. The Salt Store is west, the Issue Landing north, and the Sea Recorder House southwest.")
 (WEST TO LB-SALT-STORE) (NORTH TO LB-ISSUE-LANDING) (SW TO LX-TIDEHOUSE)>

<ROOM LB-SORTING-BAY (IN ROOMS) (DESC "Sorting Bay") (FLAGS RLANDBIT ONBIT)
 (LDESC "Net floats have been sorted by how far they still sit out of water. A chalk tally is scratched on the highest crate. Coil Steps are west, the Runnel Lip north, and the Tool Peg east.")
 (WEST TO LX-STEPS) (NORTH TO LB-RUNNEL-LIP) (EAST TO LB-TOOL-PEG)>
<ROOM LB-RUNNEL-LIP (IN ROOMS) (DESC "Runnel Lip") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-RUNNEL-LIP-F)
 (SOUTH TO LB-SORTING-BAY) (EAST TO LB-NEAR-SOCKET)>
<ROOM LB-TOOL-PEG (IN ROOMS) (DESC "Tool Peg") (FLAGS RLANDBIT ONBIT)
 (LDESC "The nail in the wall has a clean face where the door used to knock against it. A long-handled reach hook was left there. Sorting Bay is west, the Near Socket north, and Store Stairs east.")
 (WEST TO LB-SORTING-BAY) (NORTH TO LB-NEAR-SOCKET) (EAST TO LB-STORE-STAIRS)>
<ROOM LB-NEAR-SOCKET (IN ROOMS) (DESC "Near Socket") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-SOCKET-LOOK)
 (WEST TO LB-RUNNEL-LIP) (SOUTH TO LB-TOOL-PEG) (EAST PER LB-BOARD-EAST)>
<ROOM LB-STORE-STAIRS (IN ROOMS) (DESC "Store Stairs") (FLAGS RLANDBIT ONBIT)
 (LDESC "Halfway up, the stairs widen enough for a long object to turn. The rail is carved with a handspan where planks used to hit it. The Tool Peg is west, the Far Socket north, and the Net Arch east.")
 (WEST TO LB-TOOL-PEG) (NORTH TO LB-FAR-SOCKET) (EAST TO LB-NET-ARCH)>
<ROOM LB-FAR-SOCKET (IN ROOMS) (DESC "Far Socket") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-SOCKET-LOOK)
 (WEST PER LB-BOARD-WEST) (SOUTH TO LB-STORE-STAIRS) (NORTH TO LB-STRAINER-LANDING)>
<ROOM LB-STRAINER-LANDING (IN ROOMS) (DESC "Strainer Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "Water goes under the paving through a hinged iron strainer. The spaces between the bars are narrow enough to stop a board without stopping the current. A counterweight hangs slack. Far Socket is south; Net Arch is southeast.")
 (SOUTH TO LB-FAR-SOCKET) (SE TO LB-NET-ARCH)>
<ROOM LB-NET-ARCH (IN ROOMS) (DESC "Net Arch") (FLAGS RLANDBIT ONBIT)
 (LDESC "A rolled seine has been tied to the underside of the arch in a sailor's knot. From here you can get above the water without using the crossing. Store Stairs are west, Strainer Landing northwest and Fisherman's Turn north.")
 (WEST TO LB-STORE-STAIRS) (NW TO LB-STRAINER-LANDING) (NORTH TO LX-DRYSTEP)>

;"New rooms come before fixtures so the native ZIP exits retain byte destinations.
  The shelter relief rooms:"
<ROOM LB-FELT-LANE (IN ROOMS) (DESC "Felt Lane") (FLAGS RLANDBIT ONBIT)
 (LDESC "Narrow offcuts have been tacked over the boards to make them less slippery. A faint set of small footprints stops at a place where somebody was lifted. Reliance Shelter is east, Exchange Counter west and Washer Steps south.")
 (EAST TO LX-CANVAS) (WEST TO LB-EXCHANGE) (SOUTH TO LB-WASHER-STEPS)>
<ROOM LB-EXCHANGE (IN ROOMS) (DESC "Exchange Counter") (FLAGS RLANDBIT ONBIT) (ACTION LB-EXCHANGE-LOOK)
 (EAST TO LB-FELT-LANE) (WEST TO LB-PEEP-GRILLE) (NORTH TO LB-DRYING-GALLERY) (GLOBAL LB-RELIEF-TOPIC)>
<ROOM LB-PEEP-GRILLE (IN ROOMS) (DESC "Peep Grille") (FLAGS RLANDBIT ONBIT)
 (LDESC "The relief store is visible through a breast-high iron grille. There is just room to pass a card, not a wrist. Through it you can see the far store door. Exchange Counter is east and the Side Entry north.")
 (EAST TO LB-EXCHANGE) (NORTH TO LB-SIDE-ENTRY) (GLOBAL LB-RELIEF-GRILLE)>
<ROOM LB-DRYING-GALLERY (IN ROOMS) (DESC "Drying Gallery") (FLAGS RLANDBIT ONBIT)
 (LDESC "Shirts have been hung wrong side out. They drip into saucers set beneath the hems, each saucer quietly displaying a different family crest. Exchange Counter is south and the Side Entry west.")
 (SOUTH TO LB-EXCHANGE) (WEST TO LB-SIDE-ENTRY)>
<ROOM LB-SIDE-ENTRY (IN ROOMS) (DESC "Side Entry") (FLAGS RLANDBIT ONBIT)
 (LDESC "A little door opens into Parcel Store to the west. Its latch has been put low so the children can run dry blankets out. The Drying Gallery lies east and the Peep Grille south.")
 (WEST TO LB-PARCEL-STORE) (EAST TO LB-DRYING-GALLERY) (SOUTH TO LB-PEEP-GRILLE)>
<ROOM LB-PARCEL-STORE (IN ROOMS) (DESC "Parcel Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "Through the grille in the south wall you can see the empty end of the Exchange Counter, and cannot reach it. Side Entry is east; the Attic Turn is west.")
 (EAST TO LB-SIDE-ENTRY) (WEST TO LB-ATTIC-TURN) (GLOBAL LB-RELIEF-GRILLE)>
<ROOM LB-ATTIC-TURN (IN ROOMS) (DESC "Attic Turn") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stair runs round a chimney, not straight up. At the turn someone has taped a torn strip of measurement marks to the bricks. The Parcel Store is east and the Loft Hatch is south.")
 (EAST TO LB-PARCEL-STORE) (SOUTH TO LB-LOFT-HATCH)>
<ROOM LB-LOFT-HATCH (IN ROOMS) (DESC "Loft Hatch") (FLAGS RLANDBIT ONBIT)
 (LDESC "A floor hatch nearly touches the chimney when it stands open. A short flight leads down to the Sling Floor. Move north for the Attic Turn.")
 (NORTH TO LB-ATTIC-TURN) (DOWN TO LB-SLING-FLOOR)>
<ROOM LB-WASHER-STEPS (IN ROOMS) (DESC "Washer Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "The steps were made for women carrying pails, not barrels. There is a small rubbed patch on one wall where a shoulder always goes. Felt Lane is north; the Boiler Walk is west.")
 (NORTH TO LB-FELT-LANE) (WEST TO LB-BOILER-WALK)>
<ROOM LB-BOILER-WALK (IN ROOMS) (DESC "Boiler Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Rain from a broken gutter drops into a copper basin on the sill. Its round dent makes every fifth drop particularly loud. Washer Steps are east; the Sling Floor is west.")
 (EAST TO LB-WASHER-STEPS) (WEST TO LB-SLING-FLOOR)>
<ROOM LB-SLING-FLOOR (IN ROOMS) (DESC "Sling Floor") (FLAGS RLANDBIT ONBIT)
 (LDESC "A broad floor lets two carriers turn a stretcher without setting it down. The loft stairs rise from here. Boiler Walk is east, and the Boat Room opens west.")
 (EAST TO LB-BOILER-WALK) (UP TO LB-LOFT-HATCH) (WEST TO LB-BOAT-ROOM)>
<ROOM LB-BOAT-ROOM (IN ROOMS) (DESC "Boat Room") (FLAGS RLANDBIT ONBIT) (ACTION LB-BOAT-ROOM-LOOK)
 (EAST TO LB-SLING-FLOOR) (GLOBAL LB-RELIEF-TOPIC)>

<OBJECT LB-CASEBOOK (IN ADVENTURER) (DESC "casebook") (SYNONYM CASEBOOK NOTEBOOK CASE BOOK NOTE NOTES COLUMNS)  (FLAGS TAKEBIT) (SIZE 0) (INTERACTIONS "") (ACTION LB-CASEBOOK-F)>
<OBJECT LB-STATION-CLOCK (IN LB-LANDING) (DESC "station clock") (SYNONYM CLOCK TIME SALT POST) (ADJECTIVE STATION SPRING RUNNING SALT-CRUSTED) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-STATION-CLOCK-F)>

<OBJECT LB-BOARD (IN LB-HALL) (DESC "appeal board") (SYNONYM BOARD SCHEDULE ENTRY ORDER) (ADJECTIVE APPEAL) (FLAGS NDESCBIT READBIT) (INTERACTIONS "") (ACTION LB-BOARD-F)>
<OBJECT LB-OFFICE-CLOCK (IN LB-OFFICE) (DESC "office clock") (SYNONYM CLOCK HANDS) (ADJECTIVE OFFICE ELECTRIC SYNCHRONOUS STOPPED WINDING) (FLAGS NDESCBIT) (INTERACTIONS "COMPARE:LB-CHART") (ACTION LB-OFFICE-CLOCK-F)>
<OBJECT LB-BODY (IN LB-OFFICE) (DESC "Julian Vane's body") (SYNONYM BODY CORPSE JULIAN WOUND EAR VANE BRUISE CHAIR) (ADJECTIVE JULIAN VANE DEAD VANES JULIANS STIFF BLUNT HEAD BRASS) (FLAGS NDESCBIT) (INTERACTIONS "COMPARE:LB-WEIGHT") (ACTION LB-BODY-F)>
<OBJECT LB-PEN (IN LB-OFFICE) (DESC "fountain pen")
	(SYNONYM PEN BARREL) (ADJECTIVE FOUNTAIN BLACK CHAINED)
	(FLAGS NDESCBIT) (ACTION LB-PEN-F)>
<OBJECT LB-RUTH (IN LB-STUDIO) (DESC "Ruth Bell") (SYNONYM BELL RUTH ANNOUNCER WOMAN) (ADJECTIVE RUTH BELL) (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (INTERACTIONS "TELL:LB-MICROPHONE,LB-BROADCAST,LB-VANE,LB-DISC,LB-TEA-TOPIC;SHOW:LB-DISC,LB-BLUE-CUP;GIVE:LB-BLUE-CUP") (ACTION LB-RUTH-F)>
<OBJECT LB-MICROPHONE (IN LB-STUDIO) (DESC "microphone") (SYNONYM MICROPHONE MIKE LAMP MIC HEATER) (ADJECTIVE RED STUDIO HEATER WARM SUPPLY TINY) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-MICROPHONE-F)>
<OBJECT LB-PLAYER (IN LB-CONTROL) (DESC "gramophone") (SYNONYM GRAMOPHONE PLAYER TURNTABLE PHONOGRAPH PICKUP PLATTER) (ADJECTIVE SPRING-DRIVEN BROADCAST) (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (CAPACITY 50) (INTERACTIONS "USE-WITH:LB-STYLUS,LB-SPANNER") (ACTION LB-PLAYER-F)>
<OBJECT LB-SWITCH (IN LB-CONTROL) (DESC "routing switch") (SYNONYM SWITCH ROUTING LEVER GUARD MARK) (ADJECTIVE ROUTING MIC DISC WAX WITNESS) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-SWITCH-F)>
<OBJECT LB-CUTTER (IN LB-CUTTING) (DESC "disc cutter") (SYNONYM CUTTER MACHINE LACQUER COVER CRADLE ARM TURNTABLE) (ADJECTIVE DISC LACQUER CUTTING) (FLAGS NDESCBIT CONTBIT SEARCHBIT) (CAPACITY 20) (INTERACTIONS "") (ACTION LB-CUTTER-F)>
<OBJECT LB-REGISTER (IN LB-CUTTING) (DESC "cutter register") (SYNONYM REGISTER LOG LOGBOOK ENTRY ENTRIES) (ADJECTIVE CUTTER CUTTING) (FLAGS NDESCBIT READBIT) (INTERACTIONS "COMPARE:LB-DISC") (ACTION LB-REGISTER-F)>
<OBJECT LB-SLEEVE (IN LB-ARCHIVE) (DESC "cardboard sleeve") (SYNONYM SLEEVE ENVELOPE CARDBOARD FLAP) (ADJECTIVE CARDBOARD RECORD STIFF REHEARSAL ARCHIVE) (FLAGS NDESCBIT CONTBIT SEARCHBIT) (CAPACITY 30)  (INTERACTIONS "") (ACTION LB-SLEEVE-F)>
<OBJECT LB-DISC (IN LB-SLEEVE) (DESC "lacquer disc") (SYNONYM DISC RECORD GROOVE EDGE BAND LABEL) (ADJECTIVE LACQUER RECORDED APPEAL ALUMINIUM-BASED ALUMINIUM CHIPPED SIX-MINUTE ARCHIVE) (FLAGS TAKEBIT READBIT) (SIZE 2) (LDESC "A lacquer disc lies here.") (INTERACTIONS "PUT:LB-PLAYER,LB-SLEEVE;COMPARE:LB-REGISTER;SHOW:LB-RUTH,LB-ADA") (ACTION LB-DISC-F)>
<OBJECT LB-LEDGER (IN LB-ARCHIVE) (DESC "wage ledger") (SYNONYM LEDGER WAGES WAGE ACCOUNTS BOOK FIGURES) (ADJECTIVE WAGE) (FLAGS NDESCBIT TAKEBIT READBIT) (SIZE 1) (LDESC "A wage ledger lies here.") (INTERACTIONS "SHOW:LB-ADA") (ACTION LB-LEDGER-F)>
<OBJECT LB-WORKBENCH (IN LB-WORKSHOP) (DESC "workbench")
	(SYNONYM WORKBENCH BENCH) (ADJECTIVE SERVICE SOLDER)
	(FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-WORKBENCH-F)>
<OBJECT LB-STYLUS (IN LB-WORKSHOP) (DESC "playback stylus") (SYNONYM STYLUS NEEDLE) (ADJECTIVE PLAYBACK STEEL SAPPHIRE SMALL WORKSHOP) (FLAGS NDESCBIT TAKEBIT) (SIZE 0) (LDESC "A playback stylus lies here.") (INTERACTIONS "USE-ON:LB-PLAYER,LB-HATCH") (ACTION LB-STYLUS-F)>
<OBJECT LB-SPANNER (IN LB-WORKSHOP) (DESC "service spanner") (SYNONYM SPANNER WRENCH TOOL SOCKET) (ADJECTIVE SERVICE SQUARE SQUARE-SOCKET LARGE WORKSHOP) (FLAGS TAKEBIT TOOLBIT) (SIZE 1) (LDESC "A service spanner lies here.") (INTERACTIONS "USE-ON:LB-HATCH,LB-PLAYER") (ACTION LB-SPANNER-F)>
<OBJECT LB-GENERATOR-MACHINE (IN LB-GENERATOR) (DESC "lighting generator") (SYNONYM GENERATOR DIESEL MOTOR ENGINE ACCUMULATORS INSTRUMENT RECORDER DRUM) (ADJECTIVE LIGHTING DIESEL MECHANICAL) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-GENERATOR-F)>
<OBJECT LB-CHART (IN LB-GENERATOR) (DESC "voltage chart") (SYNONYM CHART TRACE VOLTAGE) (ADJECTIVE VOLTAGE GENERATOR MECHANICAL) (FLAGS TAKEBIT READBIT) (SIZE 0) (LDESC "A voltage chart lies here.") (INTERACTIONS "COMPARE:LB-OFFICE-CLOCK") (ACTION LB-CHART-F)>
<OBJECT LB-STAIN (IN LB-PASSAGE) (DESC "passage stain") (SYNONYM STAIN BLOOD PRINT FOOTPRINT HEEL DIAMOND) (ADJECTIVE PASSAGE HEEL BLOODY BLOOD DILUTED) (FLAGS NDESCBIT) (INTERACTIONS "COMPARE:LB-BOOTS") (ACTION LB-STAIN-F)>
<OBJECT LB-EDITH (IN LB-KITCHEN) (DESC "Dr Edith Shaw") (SYNONYM SHAW EDITH DOCTOR PHYSICIAN) (ADJECTIVE EDITH DR SHAW DOCTOR) (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (INTERACTIONS "TELL:LB-BAG,LB-DRESSING,LB-BROADCAST,LB-VANE,DETAIL-CUPS;SHOW:LB-DRESSING,LB-BLUE-CUP;GIVE:LB-BLUE-CUP") (ACTION LB-EDITH-F)>
<OBJECT LB-TABLE (IN LB-KITCHEN) (DESC "kitchen table") (SYNONYM TABLE GLASS TUMBLER) (ADJECTIVE KITCHEN BROKEN COLD) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-TABLE-F)>
<OBJECT LB-BAG (IN LB-KITCHEN) (DESC "medical bag") (SYNONYM BAG SATCHEL CLASP) (ADJECTIVE MEDICAL LEATHER PRIVATE EDITH) (FLAGS NDESCBIT CONTBIT SEARCHBIT) (CAPACITY 20)  (INTERACTIONS "") (ACTION LB-BAG-F)>
<OBJECT LB-DRESSING (IN LB-BAG) (DESC "bloodied dressing") (SYNONYM DRESSING BANDAGE GAUZE FRAGMENTS INITIALS) (ADJECTIVE BLOODIED MEDICAL BLOODY RUTH) (FLAGS TAKEBIT READBIT) (SIZE 0) (LDESC "A bloodied dressing lies here.") (INTERACTIONS "SHOW:LB-EDITH") (ACTION LB-DRESSING-F)>
<OBJECT LB-TOMAS (IN LB-TELEGRAPH) (DESC "Tomas Vale") (SYNONYM VALE TOMAS OPERATOR MAN) (ADJECTIVE TOMAS VALE TELEGRAPH) (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (INTERACTIONS "TELL:LB-RECEIPT,LB-BROADCAST,LB-VANE;SHOW:LB-RECEIPT") (ACTION LB-TOMAS-F)>
<OBJECT LB-TELEGRAPH-MACHINE (IN LB-TELEGRAPH) (DESC "telegraph") (SYNONYM TELEGRAPH KEY SOUNDER TAPE LANDLINE) (ADJECTIVE TWO-WAY) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-TELEGRAPH-F)>
<OBJECT LB-RECEIPT (IN LB-TELEGRAPH) (DESC "telegraph receipt") (SYNONYM RECEIPT TRANSMISSION STRIP STAMPS MESSAGE) (ADJECTIVE TELEGRAPH STAMPED MAINLAND OUTGOING) (FLAGS TAKEBIT READBIT) (SIZE 0) (LDESC "A telegraph receipt lies here.") (INTERACTIONS "SHOW:LB-TOMAS") (ACTION LB-RECEIPT-F)>
<OBJECT LB-AERIAL (IN LB-PLATFORM) (DESC "aerial") (SYNONYM AERIAL ANTENNA WIRE RAIN) (ADJECTIVE WET IRON) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-AERIAL-F)>
<OBJECT LB-LAMP (IN LB-PLATFORM) (DESC "signal lamp") (SYNONYM LAMP SIGNAL LIGHT) (ADJECTIVE SIGNAL GREEN TRANSMITTER RED) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-LAMP-F)>
<OBJECT LB-ADA (IN LB-BUNKROOM) (DESC "Ada Mercer") (SYNONYM MERCER ADA ENGINEER WOMAN) (ADJECTIVE ADA MERCER) (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (INTERACTIONS "TELL:LB-BOOTS,LB-ROSTER,LB-DISC,LB-WEIGHT,LB-BROADCAST,LB-VANE,LB-LEDGER,LB-STAIN;SHOW:LB-LEDGER,LB-DISC,LB-BOOTS,LB-WEIGHT") (ACTION LB-ADA-F)>
<OBJECT LB-BOOTS (IN LB-BUNKROOM) (DESC "pair of leather boots") (SYNONYM BOOTS BOOT SOLES PATCH REPAIR PAIR SOLE HEEL STITCHING) (ADJECTIVE LEATHER ADA WORN REPAIRED LEFT SQUARE HEEL) (FLAGS TAKEBIT) (SIZE 1) (LDESC "A pair of leather boots stands here.") (INTERACTIONS "COMPARE:LB-STAIN;SHOW:LB-ADA") (ACTION LB-BOOTS-F)>
<OBJECT LB-ROSTER (IN LB-BUNKROOM) (DESC "maintenance roster") (SYNONYM ROSTER MAINTENANCE DUTY SCHEDULE) (ADJECTIVE MAINTENANCE SIGNED) (FLAGS NDESCBIT READBIT) (INTERACTIONS "") (ACTION LB-ROSTER-F)>

<OBJECT LB-WEIGHT (IN LB-CUTTER) (DESC "brass counterweight") (SYNONYM COUNTERWEIGHT WEIGHT BRASS RIM DUST NOTCH LUG CRESCENT) (ADJECTIVE BRASS CUTTER LOOSE HEAVY BROKEN NOTCHED RETAINING) (FLAGS TAKEBIT) (SIZE 1) (LDESC "A brass counterweight rests here.") (INTERACTIONS "COMPARE:LB-BODY;SHOW:LB-ADA") (ACTION LB-WEIGHT-F)>

<OBJECT LB-HALL-LIGHT (IN LB-LANDING) (DESC "hall light")
    (SYNONYM LIGHT LAMP BULB) (ADJECTIVE HALL YELLOW)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Swinging on its bracket, the bulb sends a slow stripe of light across the landing. It stays lit between swings.")
    (ACTION LB-HALL-LIGHT-F)>

<OBJECT LB-HALL-STAIRS (IN LB-HALL) (DESC "station stairs")
    (SYNONYM STAIRS STEPS STAIRCASE) (ADJECTIVE STATION WOODEN)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "The middle of each tread is worn hollow. The stair creaks loudest at the turn below the bunkroom.")
    (ACTION LB-HALL-STAIRS-F)>

<OBJECT LB-CONTROL-LIGHT (IN LB-CONTROL) (DESC "green light")
    (SYNONYM LIGHT LAMP BULB) (ADJECTIVE GREEN CONTROL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The little lamp is wired to the transmitter. It shines just as green when the microphone is silent.")
    (ACTION LB-CONTROL-LIGHT-F)>

<OBJECT LB-LACQUER-CURL (IN LB-CUTTING) (DESC "curl of lacquer")
    (SYNONYM CURL SHAVING THREAD) (ADJECTIVE LACQUER THIN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "It is one long, fine shaving. The cutting needle lifts a thread like this as it carves a groove.")
    (ACTION LB-LACQUER-CURL-F)>

<OBJECT LB-ARCHIVE-PAPERS (IN LB-ARCHIVE) (DESC "archive papers")
    (SYNONYM PAPERS PAPER DRAUGHT DRAFT) (ADJECTIVE ARCHIVE COLD LOOSE)
    (FLAGS NDESCBIT READBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "The loose sheets lift at one corner whenever air comes under the cutting-room door. Most are blank requisition forms.")
    (ACTION LB-ARCHIVE-PAPERS-F)>

<OBJECT LB-TELEGRAPH-STAIRS (IN LB-TELEGRAPH) (DESC "platform stairs")
    (SYNONYM STAIRS STEPS STAIRCASE TRAPDOOR) (ADJECTIVE PLATFORM IRON)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Clean drops hang from the lowest iron tread. Someone coming in from the platform brings the weather down with them.")
    (ACTION LB-TELEGRAPH-STAIRS-F)>

<OBJECT DETAIL-BRASS-DUST (IN LB-OFFICE) (DESC "brass dust")
    (SYNONYM GRAINS DUST CRESCENT GAP) (ADJECTIVE BRASS NARROW)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The grains lie thick at both ends of the crescent. Across the little gap the skin is entirely clean.")
    (ACTION DETAIL-BRASS-DUST-F)>

<OBJECT DETAIL-WINDING-KNOB (IN LB-OFFICE) (DESC "winding knob")
    (SYNONYM KNOB SPINDLE) (ADJECTIVE WINDING CLOCK)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The maker stamped SET beside it. The knob moves the hands, and has no ratchet to wind.")
    (ACTION DETAIL-WINDING-KNOB-F)>

<OBJECT DETAIL-HEATER-PLATE (IN LB-STUDIO) (DESC "heater plate")
    (SYNONYM PLATE LETTERING) (ADJECTIVE HEATER TINY)
    (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (TEXT "The letters are punched straight into the metal. Alongside HEATER someone pencilled a little arrow pointing to the lamp.")
    (ACTION DETAIL-HEATER-PLATE-F)>

<OBJECT DETAIL-WAX-DAB (IN LB-CONTROL) (DESC "wax dab")
    (SYNONYM DAB WAX SEAL) (ADJECTIVE WAX SWITCH)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Half the wax clings to the guard and half to the switch. Their edges meet at DISC like the halves of a torn ticket.")
    (ACTION DETAIL-WAX-DAB-F)>

<OBJECT DETAIL-CUTTING-NEEDLE (IN LB-CUTTING) (DESC "cutting needle")
    (SYNONYM NEEDLE POINT) (ADJECTIVE CUTTING)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "A fine amber thread still clings to the point. It curls the same way as the shaving on the bench.")
    (ACTION DETAIL-CUTTING-NEEDLE-F)>

<OBJECT DETAIL-SQUARE-REPAIR (IN LB-PASSAGE) (DESC "square repair")
    (SYNONYM REPAIR PATCH DIAMOND) (ADJECTIVE SQUARE DIAGONAL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION LB-HEEL-REPAIR-F)>

<OBJECT DETAIL-CUPS (IN LB-KITCHEN) (DESC "cups")
    (SYNONYM CUPS SAUCER SAUCERS TEA) (ADJECTIVE COLD)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "One cup still has a spoon in it. The other has left three wet rings where its owner kept lifting it and putting it down.")
    (ACTION DETAIL-CUPS-F)>

<OBJECT DETAIL-BLACK-FELT (IN LB-WORKSHOP) (DESC "black felt")
    (SYNONYM FELT CLOTH) (ADJECTIVE BLACK)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The nap is worn thin in one short groove. A delicate point laid there would stay put even when the bench shook.")
    (ACTION DETAIL-BLACK-FELT-F)>

<OBJECT LB-SEA (IN LB-LANDING) (DESC "breakwater")
    (SYNONYM BREAKWATER WAVE WAVES SEA SPRAY PLANKS) (ADJECTIVE GREY STONE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "A long arm of piled grey stone shelters the landing. Every few waves one comes clean over the top and runs back across the planks.")
    (ACTION LB-SEA-F)>

<OBJECT LB-COATS (IN LB-HALL) (DESC "coats")
    (SYNONYM COATS COAT PEGS PEG OILSKINS POOL) (ADJECTIVE WET WOOL)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "A row of oilskins and one good wool overcoat hang from iron pegs, dripping onto the floor.")
    (ACTION LB-COATS-F)>

<OBJECT LB-CABINETS (IN LB-OFFICE) (DESC "filing cabinets")
    (SYNONYM CABINETS CABINET BOXES BOX FILES DRAWERS) (ADJECTIVE FILING DEED GREEN)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Green steel cabinets and black japanned deed boxes, every one of them locked. Vane kept his papers where his staff could not reach them.")
    (ACTION LB-CABINETS-F)>

<OBJECT LB-FELT (IN LB-STUDIO) (DESC "studio felt")
    (SYNONYM FELT WALLS WALL) (ADJECTIVE BROWN STUDIO)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Brown felt, tacked over every inch of wall to swallow echoes. It is grey with dust along the top.")
    (ACTION LB-FELT-F)>

<OBJECT LB-VALVES (IN LB-CONTROL) (DESC "valves")
    (SYNONYM VALVES VALVE RACKS RACK TRANSMITTER) (ADJECTIVE ORANGE STEEL)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Tall steel racks of valves glow orange behind wire mesh. They warm the room like a small fire.")
    (ACTION LB-VALVES-F)>

<OBJECT LB-SHELVES (IN LB-ARCHIVE) (DESC "archive shelves")
    (SYNONYM SHELVES SHELF DISCS RECORDS) (ADJECTIVE ARCHIVE NUMBERED)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Hundreds of discs in brown card sleeves, each numbered on the spine in the same neat hand. Dust lies evenly along every shelf.")
    (ACTION LB-SHELVES-F)>

<OBJECT LB-READING-TABLE (IN LB-ARCHIVE) (DESC "reading table")
    (SYNONYM TABLE) (ADJECTIVE READING DEAL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "A plain deal table, scarred by years of sleeves slid across it.")
    (ACTION LB-READING-TABLE-F)>

<OBJECT LB-WORKSHOP-SHELVES (IN LB-WORKSHOP) (DESC "workshop shelves")
    (SYNONYM SHELVES SHELF RECEIVERS RECEIVER COILS WIRE) (ADJECTIVE WORKSHOP GUTTED)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Coils of wire, boxes of spare valves and the gutted cases of old receivers, kept for parts. It is all in better order than it looks.")
    (ACTION LB-WORKSHOP-SHELVES-F)>

<OBJECT LB-PIPES (IN LB-PASSAGE) (DESC "pipes")
    (SYNONYM PIPES PIPE CABLES CABLE WIRING TUNNEL) (ADJECTIVE LEAD COLD BRICK)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Lead pipes and cloth-wrapped cables run along the brickwork in iron brackets, sweating with condensation.")
    (ACTION LB-PIPES-F)>

<OBJECT LB-RANGE (IN LB-KITCHEN) (DESC "kitchen range")
    (SYNONYM RANGE STOVE KETTLE OVEN) (ADJECTIVE KITCHEN IRON)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "A black iron range, banked low for the night. The kettle on it ticks as it cools.")
    (ACTION LB-RANGE-F)>

<OBJECT LB-KITCHEN-WINDOW (IN LB-KITCHEN) (DESC "kitchen window")
    (SYNONYM WINDOW SINK) (ADJECTIVE KITCHEN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Black glass with rain sheeting down it. You can see nothing outside, only lamplight and your own tired face.")
    (ACTION LB-KITCHEN-WINDOW-F)>

<OBJECT LB-BATTERIES (IN LB-TELEGRAPH) (DESC "glass batteries")
    (SYNONYM BATTERIES BATTERY JARS COILS WIRE) (ADJECTIVE GLASS)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Rows of glass jars of acid, each holding a pair of plates, wired together to drive the landline.")
    (ACTION LB-BATTERIES-F)>

<OBJECT LB-BUNKS (IN LB-BUNKROOM) (DESC "iron bunks")
    (SYNONYM BUNKS BUNK BEDS BED CHAIR) (ADJECTIVE IRON HARD)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Four iron bunks, the blankets folded square in the naval way. A hard chair stands between two of them.")
    (ACTION LB-BUNKS-F)>

<OBJECT LB-STATION (IN LB-LANDING) (DESC "station building")
    (SYNONYM STATION BUILDING) (ADJECTIVE WIRELESS)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Saint Bride station is a squat stone house with an aerial mast on its roof, every window lit. Its door stands open to the north, and the hall light swings just inside.")
    (ACTION LB-STATION-F)>

;"===== Additional authored districts ====="

;"Shore works"

<ROOM LX-EBB (IN ROOMS) (DESC "Ebb Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "The steps run down to the flat black sheet of the tide. A calf-high tide marker stands right against the bottom rail. Ways lead west to Saint Bride Landing, east to Boat-hook Rack and south to East Breakwater.")
 (WEST TO LB-LANDING)
 (EAST TO LX-BOATHOOK)
 (SOUTH TO LX-CREEK)>

<OBJECT LX-EBB-PROP (IN LX-EBB) (DESC "tide marker")
 (SYNONYM MARKER TIDE STAFF) (ADJECTIVE TIDE)
 (FLAGS NDESCBIT READBIT) (ACTION LX-EBB-PROP-F)>

<ROOM LX-BOATHOOK (IN ROOMS) (DESC "Boat-hook Rack") (FLAGS RLANDBIT ONBIT)
 (LDESC "The boat-hook rack is set on a little shelf that stays dry between waves. A tarred hook has been lashed to its upright with new rope. Ways lead west to Ebb Steps, north to Dry Slip, south to Lamp Cut and east to the Oil Steps.")
 (WEST TO LX-EBB)
 (NORTH TO LX-DRYSLIP)
 (SOUTH TO LX-MORTAR)
 (EAST TO LB-OIL-STEPS)>

<OBJECT LX-BOATHOOK-PROP (IN LX-BOATHOOK) (DESC "tarred hook")
 (SYNONYM HOOK BOAT BOAT-HOOK GAFF) (ADJECTIVE TARRED BOAT)
 (FLAGS NDESCBIT) (ACTION LX-BOATHOOK-PROP-F)>

<ROOM LX-DRYSLIP (IN ROOMS) (DESC "Dry Slip") (FLAGS RLANDBIT ONBIT)
 (LDESC "Under the slipway you can smell water draining out of sandstone. A cradle block holds the empty ways apart. Ways lead south to Boat-hook Rack, east to East Breakwater and west to Reliance Shelter.")
 (SOUTH TO LX-BOATHOOK)
 (EAST TO LX-CREEK)
 (WEST TO LX-CANVAS)>

<OBJECT LX-DRYSLIP-PROP (IN LX-DRYSLIP) (DESC "cradle block")
 (SYNONYM BLOCK CRADLE WEDGE) (ADJECTIVE CRADLE)
 (FLAGS NDESCBIT) (ACTION LX-DRYSLIP-PROP-F)>

<ROOM LX-CREEK (IN ROOMS) (DESC "East Breakwater") (FLAGS RLANDBIT ONBIT)
 (LDESC "A thin spray lifts off the lee side of the wall like boiling milk. An old speaking port is set into the wall. Ways lead west to Dry Slip, south to Sea Recorder House, north to Ebb Steps and east to Dubbing Walk.")
 (WEST TO LX-DRYSLIP)
 (SOUTH TO LX-TIDEHOUSE)
 (NORTH TO LX-EBB)
 (EAST TO LX-DUBBING)>

<OBJECT LX-CREEK-PROP (IN LX-CREEK) (DESC "weighted flap")
 (SYNONYM FLAP PORT COVER) (ADJECTIVE WEIGHTED SPEAKING)
 (DESCFCN LX-CREEK-PROP-F) (ACTION LX-CREEK-PROP-F)>

<ROOM LX-TIDEHOUSE (IN ROOMS) (DESC "Sea Recorder House") (FLAGS RLANDBIT ONBIT)
 (LDESC "The chart is rolled into a mechanism that clicks even when the wind drops. A punched tide chart trails off the side of the roller. Ways lead north to East Breakwater, south to Coil Steps and northeast to the Storm Bench.")
 (NORTH TO LX-CREEK)
 (SOUTH TO LX-STEPS)
 (NE TO LB-STORM-BENCH)>

<OBJECT LX-TIDEHOUSE-PROP (IN LX-TIDEHOUSE) (DESC "punched chart")
 (SYNONYM CHART ROLL PRINT) (ADJECTIVE PUNCHED)
 (FLAGS NDESCBIT READBIT) (ACTION LX-TIDEHOUSE-PROP-F)>

<ROOM LX-STEPS (IN ROOMS) (DESC "Coil Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "The rain looks almost horizontal from this stair. A wire drum is tied outside the rail where it can drain. Ways lead north to Sea Recorder House, west to Lamp Cut and east to the Sorting Bay.")
 (NORTH TO LX-TIDEHOUSE)
 (WEST TO LX-MORTAR)
 (EAST TO LB-SORTING-BAY)>

<OBJECT LX-STEPS-PROP (IN LX-STEPS) (DESC "wire drum")
 (SYNONYM DRUM REEL SPINDLE) (ADJECTIVE WIRE)
 (FLAGS NDESCBIT) (ACTION LX-STEPS-PROP-F)>

<ROOM LX-MORTAR (IN ROOMS) (DESC "Lamp Cut") (FLAGS RLANDBIT ONBIT)
 (LDESC "Cold air moves sideways through a gap shaped like a rifle sight. A lamp niche halfway down is stained dark above its opening. Ways lead east to Coil Steps, west to Fisherman's Turn and north to Boat-hook Rack.")
 (EAST TO LX-STEPS)
 (WEST TO LX-DRYSTEP)
 (NORTH TO LX-BOATHOOK)>

<OBJECT LX-MORTAR-PROP (IN LX-MORTAR) (DESC "lamp niche")
 (SYNONYM NICHE SHELF LAMP) (ADJECTIVE LAMP)
 (FLAGS NDESCBIT) (ACTION LX-MORTAR-PROP-F)>

<ROOM LX-DRYSTEP (IN ROOMS) (DESC "Fisherman's Turn") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ropes make deep grey loops in the stone where the fishermen have leaned over. A brass mooring eye still carries a fleck of green paint. Ways lead east to Lamp Cut, west to Plaster Run and south under the Net Arch.")
 (EAST TO LX-MORTAR)
 (WEST TO LX-PLASTER)
 (SOUTH TO LB-NET-ARCH)>

<OBJECT LX-DRYSTEP-PROP (IN LX-DRYSTEP) (DESC "mooring eye")
 (SYNONYM EYE RING MOORING) (ADJECTIVE MOORING)
 (FLAGS NDESCBIT) (ACTION LX-DRYSTEP-PROP-F)>

;"Parts of a borrowed voice"

<ROOM LX-DUBBING (IN ROOMS) (DESC "Dubbing Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stone under the house muffles the engine but passes its sharper knocks. An ebonite jack is fixed to the first recess. Ways lead south to Broadcast Studio, north to Rush Basket Room, west to East Breakwater and east to Line Selector Room.")
 (SOUTH TO LB-STUDIO)
 (NORTH TO LX-RUSH)
 (WEST TO LX-CREEK)
 (EAST TO LX-SELECTOR)>

<OBJECT LX-DUBBING-PROP (IN LX-DUBBING) (DESC "ebonite jack")
 (SYNONYM JACK SOCKET CONTACT) (ADJECTIVE EBONITE)
 (FLAGS NDESCBIT) (ACTION LX-DUBBING-PROP-F)>

<ROOM LX-RUSH (IN ROOMS) (DESC "Rush Basket Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "One lamp makes upright shadows out of a dozen flat pieces of rush. A wicker muffler has lost all its stuffing at one edge. Ways lead south to Dubbing Walk and east to Blank-Groove Bench.")
 (SOUTH TO LX-DUBBING)
 (EAST TO LX-SILENCE)>

<OBJECT LX-RUSH-PROP (IN LX-RUSH) (DESC "wicker muffler")
 (SYNONYM MUFFLER BASKET MAT) (ADJECTIVE WICKER)
 (FLAGS NDESCBIT) (ACTION LX-RUSH-PROP-F)>

<ROOM LX-SILENCE (IN ROOMS) (DESC "Blank-Groove Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "You hear the bench ticking down from some remembered heat. A plain lacquer coupon sits captive under a small sprung finger. Ways lead west to Rush Basket Room and south to Line Selector Room.")
 (WEST TO LX-RUSH)
 (SOUTH TO LX-SELECTOR)>

<OBJECT LX-SILENCE-PROP (IN LX-SILENCE) (DESC "lacquer coupon")
 (SYNONYM COUPON SAMPLE LACQUER) (ADJECTIVE LACQUER)
 (FLAGS NDESCBIT) (ACTION LX-SILENCE-PROP-F)>

<ROOM LX-SELECTOR (IN ROOMS) (DESC "Line Selector Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "A tin panel high on the wall is the only surface that doesn't smell of damp. Its monitor selector has a blank between the microphone and disc contacts. Ways lead north to Blank-Groove Bench, south to Dead Microphone Nook and west to Dubbing Walk.")
 (NORTH TO LX-SILENCE)
 (SOUTH TO LX-ECHO)
 (WEST TO LX-DUBBING)>

<OBJECT LX-SELECTOR-PROP (IN LX-SELECTOR) (DESC "monitor selector")
 (SYNONYM SELECTOR DIAL MONITOR) (ADJECTIVE MONITOR)
 (FLAGS NDESCBIT) (ACTION LX-SELECTOR-PROP-F)>

<ROOM LX-ECHO (IN ROOMS) (DESC "Dead Microphone Nook") (FLAGS RLANDBIT ONBIT)
 (LDESC "You can stand here without hearing your own footsteps. A felt hood sits loose around a recording control. Ways lead north to Line Selector Room, east to Test Whistle Room and south to Intake Sump.")
 (NORTH TO LX-SELECTOR)
 (EAST TO LX-REED)
 (SOUTH TO LX-SUMP)>

<OBJECT LX-ECHO-PROP (IN LX-ECHO) (DESC "felt hood")
 (SYNONYM HOOD FELT COVER) (ADJECTIVE FELT)
 (FLAGS NDESCBIT) (ACTION LX-ECHO-PROP-F)>

<ROOM LX-REED (IN ROOMS) (DESC "Test Whistle Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Where the floor bends a whistle hangs exactly over the wall bracket. Its ivory slide has turned yellow. Ways lead west to Dead Microphone Nook and north to Jointing Desk.")
 (WEST TO LX-ECHO)
 (NORTH TO LX-JOIN)>

<OBJECT LX-REED-PROP (IN LX-REED) (DESC "test whistle")
 (SYNONYM WHISTLE SLIDE PITCH) (ADJECTIVE TEST)
 (FLAGS NDESCBIT) (ACTION LX-REED-PROP-F)>

<ROOM LX-JOIN (IN ROOMS) (DESC "Jointing Desk") (FLAGS RLANDBIT ONBIT)
 (LDESC "A great ribbon of grease paper lies across a desk narrow enough to cross at a stride. A solder stump shines in one little cutout. Ways lead south to Test Whistle Room, north to Witness Playback and east to Evidence Recess.")
 (SOUTH TO LX-REED)
 (NORTH TO LX-ECHOPORT)
 (EAST TO LX-SPINE)>

<OBJECT LX-JOIN-PROP (IN LX-JOIN) (DESC "solder stump")
 (SYNONYM STUMP SOLDER BLOB) (ADJECTIVE SOLDER)
 (FLAGS NDESCBIT) (ACTION LX-JOIN-PROP-F)>

<ROOM LX-ECHOPORT (IN ROOMS) (DESC "Witness Playback") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two listening cups swing freely on hooks where an editing chair has been pushed away. The left witness cup faces out. Ways lead south to Jointing Desk and east to Covered Eave.")
 (SOUTH TO LX-JOIN)
 (EAST TO LX-WALKFAST)>

<OBJECT LX-ECHOPORT-PROP (IN LX-ECHOPORT) (DESC "witness cup")
 (SYNONYM CUP EARPIECE HEADPHONE) (ADJECTIVE WITNESS)
 (FLAGS NDESCBIT) (ACTION LX-ECHOPORT-PROP-F)>

;"Cable works"

<ROOM LX-SUMP (IN ROOMS) (DESC "Intake Sump") (FLAGS RLANDBIT ONBIT)
 (LDESC "A yellow glimmer follows a patch of oil downstream. A shear pin is taped beside the rather dented sump lid. Ways lead west to Generator Room, east to Plaster Run, north to Dead Microphone Nook and northeast to Splice Well.")
 (WEST TO LB-GENERATOR)
 (EAST TO LX-PLASTER)
 (NORTH TO LX-ECHO)
 (NE TO LX-SPLICE)>

<OBJECT LX-SUMP-PROP (IN LX-SUMP) (DESC "shear pin")
 (SYNONYM PIN SHEAR BOLT) (ADJECTIVE SHEAR)
 (FLAGS NDESCBIT READBIT) (ACTION LX-SUMP-PROP-F)>

<ROOM LX-PLASTER (IN ROOMS) (DESC "Plaster Run") (FLAGS RLANDBIT ONBIT)
 (LDESC "You can set a palm in a long groove left by someone carrying a bucket in the dark. A lime flake is caught on the bottom edge. Ways lead west to Intake Sump, north to Cable Bend and east to Fisherman's Turn.")
 (WEST TO LX-SUMP)
 (NORTH TO LX-LOOP)
 (EAST TO LX-DRYSTEP)>

<OBJECT LX-PLASTER-PROP (IN LX-PLASTER) (DESC "lime flake")
 (SYNONYM FLAKE PLASTER LIME) (ADJECTIVE LIME)
 (FLAGS NDESCBIT) (ACTION LX-PLASTER-PROP-F)>

<ROOM LX-LOOP (IN ROOMS) (DESC "Cable Bend") (FLAGS RLANDBIT ONBIT)
 (LDESC "Sweating sheaths turn overhead under a mechanical joint. A cable shoe has two bright polished edges and a single rusty one. Ways lead south to Plaster Run and west to Splice Well.")
 (SOUTH TO LX-PLASTER)
 (WEST TO LX-SPLICE)>

<OBJECT LX-LOOP-PROP (IN LX-LOOP) (DESC "cable shoe")
 (SYNONYM SHOE CABLE JOIN) (ADJECTIVE CABLE)
 (FLAGS NDESCBIT) (ACTION LX-LOOP-PROP-F)>

<ROOM LX-SPLICE (IN ROOMS) (DESC "Splice Well") (FLAGS RLANDBIT ONBIT)
 (LDESC "The air has a bitter smell and the steps sound solid even where the wall looks hollow. A fire tongue hangs from its holder beside the old service door. Ways lead east to Cable Bend, north to Dry Relay Cut and southwest to Intake Sump.")
 (EAST TO LX-LOOP)
 (NORTH TO LX-RACK)
 (SW TO LX-SUMP)>

<OBJECT LX-SPLICE-PROP (IN LX-SPLICE) (DESC "fire tongue")
 (SYNONYM TONGUE LEVER TAB) (ADJECTIVE FIRE)
 (FLAGS NDESCBIT) (ACTION LX-SPLICE-PROP-F)>

<ROOM LX-RACK (IN ROOMS) (DESC "Dry Relay Cut") (FLAGS RLANDBIT ONBIT)
 (LDESC "You can hear a floorboard creak twice through the dry masonry. A cable tag at your eye level is curled at the corners. Ways lead south to Splice Well and east to Cavity Stair.")
 (SOUTH TO LX-SPLICE)
 (EAST TO LX-WALLCODE)>

<OBJECT LX-RACK-PROP (IN LX-RACK) (DESC "cable tag")
 (SYNONYM TAG CABLE LABEL) (ADJECTIVE CABLE)
 (FLAGS NDESCBIT READBIT) (ACTION LX-RACK-PROP-F)>

<ROOM LX-WALLCODE (IN ROOMS) (DESC "Cavity Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "A flight curves just enough to hide the lower step. A nail witness is driven into the handrail to show how far the cable shaft may twist. Ways lead west to Dry Relay Cut, north to Tool Return Bay and northeast to Pay Desk.")
 (WEST TO LX-RACK)
 (NORTH TO LX-ROLLUP)
 (NE TO LX-CHARTROOM)>

<OBJECT LX-WALLCODE-PROP (IN LX-WALLCODE) (DESC "nail witness")
 (SYNONYM NAIL PIN WITNESS) (ADJECTIVE NAIL)
 (FLAGS NDESCBIT) (ACTION LX-WALLCODE-PROP-F)>

<ROOM LX-ROLLUP (IN ROOMS) (DESC "Tool Return Bay") (FLAGS RLANDBIT ONBIT)
 (LDESC "Dry paper piles up against the former rack. A peg slip has been tucked underneath the row beside an empty rectangular socket. Ways lead south to Cavity Stair, west to Test Rack and northeast to Evidence Recess.")
 (SOUTH TO LX-WALLCODE)
 (WEST TO LX-RETURNKEY)
 (NE TO LX-SPINE)>

<OBJECT LX-ROLLUP-PROP (IN LX-ROLLUP) (DESC "peg slip")
 (SYNONYM SLIP NOTE PEG) (ADJECTIVE PEG)
 (FLAGS NDESCBIT) (ACTION LX-ROLLUP-PROP-F)>

<ROOM LX-RETURNKEY (IN ROOMS) (DESC "Test Rack") (FLAGS RLANDBIT ONBIT)
 (LDESC "A brown lug sits loose in a rack for lost valves. The rack has a separate witness cutout that takes pressure off the office hatch line. Ways lead east to Tool Return Bay and west to Transfer Recess.")
 (EAST TO LX-ROLLUP)
 (WEST TO LX-ROPECROSS IF LX-SERVICE-CUT ELSE "The witness cutout in the Test Rack holds the dry recess shut.")>

<OBJECT LX-RETURNKEY-PROP (IN LX-RETURNKEY) (DESC "witness cutout")
 (SYNONYM CUTOUT KNIFE SWITCH) (ADJECTIVE WITNESS)
 (FLAGS NDESCBIT) (ACTION LX-RETURNKEY-PROP-F)>

;"The workers' second set of books"

<ROOM LX-CHARTROOM (IN ROOMS) (DESC "Pay Desk") (FLAGS RLANDBIT ONBIT)
 (LDESC "There are three shadows of a lamp on the ceiling but only one bulb in its holder. A wages index stands on edge beside the ledger slot. Ways lead west to Service Workshop, north to Numbered Drawers, southwest to Cavity Stair and south to Duplicating Room.")
 (WEST TO LB-WORKSHOP)
 (NORTH TO LX-FLAPDOOR)
 (SW TO LX-WALLCODE)
 (SOUTH TO LX-PLAIN)>

<OBJECT LX-CHARTROOM-PROP (IN LX-CHARTROOM) (DESC "wages index")
 (SYNONYM INDEX WAGES LIST) (ADJECTIVE WAGES)
 (FLAGS NDESCBIT READBIT) (ACTION LX-CHARTROOM-PROP-F)>

<ROOM LX-FLAPDOOR (IN ROOMS) (DESC "Numbered Drawers") (FLAGS RLANDBIT ONBIT)
 (LDESC "The drawer faces have been painted so often only their lower edges will slide. A false drawer lip moves when the cabinet shivers. Ways lead south to Pay Desk and east to Docket Alcove.")
 (SOUTH TO LX-CHARTROOM)
 (EAST TO LX-DESKAPRON)>

<OBJECT LX-FLAPDOOR-PROP (IN LX-FLAPDOOR) (DESC "drawer lip")
 (SYNONYM LIP DRAWER EDGE) (ADJECTIVE DRAWER)
 (FLAGS NDESCBIT) (ACTION LX-FLAPDOOR-PROP-F)>

<ROOM LX-DESKAPRON (IN ROOMS) (DESC "Docket Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "A long cloth apron hangs under a row of square recesses. The docket press above it has been worn to bare brass on two corners. Ways lead west to Numbered Drawers, south to Stores Office and northeast to Errand Stair.")
 (WEST TO LX-FLAPDOOR)
 (SOUTH TO LX-SACK)
 (NE TO LX-WICKETS)>

<OBJECT LX-DESKAPRON-PROP (IN LX-DESKAPRON) (DESC "docket press")
 (SYNONYM PRESS VICE DOCKET) (ADJECTIVE DOCKET)
 (FLAGS NDESCBIT) (ACTION LX-DESKAPRON-PROP-F)>

<ROOM LX-SACK (IN ROOMS) (DESC "Stores Office") (FLAGS RLANDBIT ONBIT)
 (LDESC "A canvas partition doesn't quite keep the weather out. A cooper's account sits under its bottom roll to keep it still. Ways lead north to Docket Alcove and east to Parcel Room.")
 (NORTH TO LX-DESKAPRON)
 (EAST TO LX-UNIONSEAL)>

<OBJECT LX-SACK-PROP (IN LX-SACK) (DESC "repair account")
 (SYNONYM ACCOUNT INVOICE SHEET) (ADJECTIVE REPAIR)
 (FLAGS NDESCBIT READBIT) (ACTION LX-SACK-PROP-F)>

;"Keep REPAIR here after the earlier repair-account adjective, but below the room GLOBAL byte limit."
<OBJECT LB-COAT-TOPIC (IN LOCAL-GLOBALS) (DESC "shore gear")
 (SYNONYM GEAR MENDING REPAIR) (ADJECTIVE SHORE SPARE)
 (FLAGS NDESCBIT)>

<ROOM LX-UNIONSEAL (IN ROOMS) (DESC "Parcel Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wax granules have rolled against the wall and stuck along a thin seam. An old parcel stamp leans over the counter. Ways lead west to Stores Office, south to Sale Forms Office and north to Storm Statement Room.")
 (WEST TO LX-SACK)
 (SOUTH TO LX-FORM)
 (NORTH TO LX-SLAT)>

<OBJECT LX-UNIONSEAL-PROP (IN LX-UNIONSEAL) (DESC "parcel stamp")
 (SYNONYM STAMP SEAL DIE) (ADJECTIVE PARCEL)
 (FLAGS NDESCBIT) (ACTION LX-UNIONSEAL-PROP-F)>

<ROOM LX-FORM (IN ROOMS) (DESC "Sale Forms Office") (FLAGS RLANDBIT ONBIT)
 (LDESC "A fine draught opens and closes an inkwell lid. An unsigned deed is held flat by the bottle. Ways lead north to Parcel Room, west to Counting House Porch and east to Investigator's Shelf.")
 (NORTH TO LX-UNIONSEAL)
 (WEST TO LX-ENAMEL)
 (EAST TO LX-BOXSLOT)>

<OBJECT LX-FORM-PROP (IN LX-FORM) (DESC "unsigned deed")
 (SYNONYM DEED FORM SALE) (ADJECTIVE UNSIGNED)
 (FLAGS NDESCBIT READBIT) (ACTION LX-FORM-PROP-F)>

<ROOM LX-ENAMEL (IN ROOMS) (DESC "Counting House Porch") (FLAGS RLANDBIT ONBIT)
 (LDESC "A baffle keeps rain off the nail hooks. A white enamel pay tray is set on the outside sill. Ways lead east to Sale Forms Office and west to Duplicating Room.")
 (EAST TO LX-FORM)
 (WEST TO LX-PLAIN)>

<OBJECT LX-ENAMEL-PROP (IN LX-ENAMEL) (DESC "pay tray")
 (SYNONYM TRAY ENAMEL WHITE) (ADJECTIVE PAY)
 (FLAGS NDESCBIT) (ACTION LX-ENAMEL-PROP-F)>

<ROOM LX-PLAIN (IN ROOMS) (DESC "Duplicating Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Carbon paper smells of metal and old smoke. A brass carbon clamp holds the duplicate flat against the nearest wall. Ways lead east to Counting House Porch, north to Pay Desk and northeast to Reliance Shelter.")
 (EAST TO LX-ENAMEL)
 (NORTH TO LX-CHARTROOM)
 (NE TO LX-CANVAS)>

<OBJECT LX-PLAIN-PROP (IN LX-PLAIN) (DESC "carbon clamp")
 (SYNONYM CLAMP CARBON CLIP) (ADJECTIVE CARBON)
 (FLAGS NDESCBIT) (ACTION LX-PLAIN-PROP-F)>

;"Island voices"

<ROOM LX-CANVAS (IN ROOMS) (DESC "Reliance Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "The canvas roof sags in three shallow basins. A storm shutter has been wedged half open by an ordinary dinner knife. Ways lead south to Telegraph Room, north to Callers' Booth, east to Dry Slip and southwest to Duplicating Room. A row of felt footprints leads west into the relief rooms.")
 (SOUTH TO LB-TELEGRAPH)
 (NORTH TO LX-QUERY) (WEST TO LB-FELT-LANE)
 (EAST TO LX-DRYSLIP)
 (SW TO LX-PLAIN)>

<OBJECT LX-CANVAS-PROP (IN LX-CANVAS) (DESC "storm shutter")
 (SYNONYM SHUTTER CANVAS WINDOW) (ADJECTIVE STORM)
 (FLAGS NDESCBIT) (ACTION LX-CANVAS-PROP-F)>

<ROOM LX-QUERY (IN ROOMS) (DESC "Callers' Booth") (FLAGS RLANDBIT ONBIT)
 (LDESC "An ordinary black telephone hangs under an oversized board. A cream inquiry ticket sits tied to the board with braid. Ways lead south to Reliance Shelter, east to Second Kettle Room and northeast to Covered Eave.")
 (SOUTH TO LX-CANVAS)
 (EAST TO LX-KETTLE)
 (NE TO LX-WALKFAST)>

<OBJECT LX-QUERY-PROP (IN LX-QUERY) (DESC "inquiry ticket")
 (SYNONYM TICKET INQUIRY CALLER) (ADJECTIVE INQUIRY)
 (FLAGS NDESCBIT READBIT) (ACTION LX-QUERY-PROP-F)>

<ROOM LX-KETTLE (IN ROOMS) (DESC "Second Kettle Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Here the roof sounds like loose paper. A tin tea counter has seven dents and no cash drawer. Ways lead west to Callers' Booth and north to Seating Gallery.")
 (WEST TO LX-QUERY)
 (NORTH TO LX-PAD)>

<OBJECT LX-KETTLE-PROP (IN LX-KETTLE) (DESC "tea counter")
 (SYNONYM COUNTER TIN TEA) (ADJECTIVE TEA)
 (FLAGS NDESCBIT) (ACTION LX-KETTLE-PROP-F)>

<ROOM LX-PAD (IN ROOMS) (DESC "Seating Gallery") (FLAGS RLANDBIT ONBIT)
 (LDESC "Paint has pulled away from each of the deep-set screw heads. A stained seat pad is stitched into the widest chair. Ways lead south to Second Kettle Room and east to Errand Stair.")
 (SOUTH TO LX-KETTLE)
 (EAST TO LX-WICKETS)>

<OBJECT LX-PAD-PROP (IN LX-PAD) (DESC "seat pad")
 (SYNONYM PAD SEAT CUSHION) (ADJECTIVE SEAT)
 (FLAGS NDESCBIT) (ACTION LX-PAD-PROP-F)>

<ROOM LX-WICKETS (IN ROOMS) (DESC "Errand Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "A long stair comes down to a one-person landing. An errand hook sticks out on the side a person going down can reach. Ways lead west to Seating Gallery, south to Clean Rag Room and southwest to Docket Alcove.")
 (WEST TO LX-PAD)
 (SOUTH TO LX-WASH)
 (SW TO LX-DESKAPRON)>

<OBJECT LX-WICKETS-PROP (IN LX-WICKETS) (DESC "errand hook")
 (SYNONYM HOOK PEG ERRAND) (ADJECTIVE ERRAND)
 (FLAGS NDESCBIT) (ACTION LX-WICKETS-PROP-F)>

<ROOM LX-WASH (IN ROOMS) (DESC "Clean Rag Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wet cloth lies flat over a narrow heater. A clean rag rack has the shape of a hospital towel rail. Ways lead north to Errand Stair, east to Unused Envelope Shelf and south to Top of the Rack.")
 (NORTH TO LX-WICKETS)
 (EAST TO LX-ENVELOPE)
 (SOUTH TO LX-SOAK)>

<OBJECT LX-WASH-PROP (IN LX-WASH) (DESC "rag rack")
 (SYNONYM RACK RAG TOWEL) (ADJECTIVE RAG)
 (FLAGS NDESCBIT) (ACTION LX-WASH-PROP-F)>

<ROOM LX-ENVELOPE (IN ROOMS) (DESC "Unused Envelope Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "The shelf has nail heads where folders used to drop. A sealed envelope has been pushed past the last nail. Ways lead west to Clean Rag Room and south to Public Listener's Log.")
 (WEST TO LX-WASH)
 (SOUTH TO LX-WITNESSLIST)>

<OBJECT LX-ENVELOPE-PROP (IN LX-ENVELOPE) (DESC "sealed envelope")
 (SYNONYM ENVELOPE LETTER SEAL) (ADJECTIVE SEALED)
 (FLAGS NDESCBIT) (ACTION LX-ENVELOPE-PROP-F)>

<ROOM LX-WITNESSLIST (IN ROOMS) (DESC "Public Listener's Log") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is a stool instead of a chair. A paper listener log lies open at a date people used often enough to wear fingerprints into it. Ways lead north to Unused Envelope Shelf and west to Roof Service Riser.")
 (NORTH TO LX-ENVELOPE)
 (WEST TO LX-RISER IF LX-RISER-OPEN ELSE "The roof service catch still holds this narrow stair.")>

<OBJECT LX-WITNESSLIST-PROP (IN LX-WITNESSLIST) (DESC "listener log")
 (SYNONYM LOG PUBLIC LIST) (ADJECTIVE LISTENER)
 (FLAGS NDESCBIT READBIT) (ACTION LX-WITNESSLIST-PROP-F)>

;"Weather and service ledges"

<ROOM LX-WALKFAST (IN ROOMS) (DESC "Covered Eave") (FLAGS RLANDBIT ONBIT)
 (LDESC "The support rod beside the eave moves against the end of its wooden plate. A rain cleat has a twist of lead wrapped around it. Ways lead south to Aerial Platform, east to Spill Roof, west to Witness Playback, southwest to Callers' Booth and north up the Drip Stair.")
 (SOUTH TO LB-PLATFORM)
 (EAST TO LX-ICECHUTE)
 (WEST TO LX-ECHOPORT)
 (SW TO LX-QUERY)
 (NORTH TO LB-DRIP-STAIR)>

<OBJECT LX-WALKFAST-PROP (IN LX-WALKFAST) (DESC "rain cleat")
 (SYNONYM CLEAT LEAD HOOK) (ADJECTIVE RAIN)
 (FLAGS NDESCBIT) (ACTION LX-WALKFAST-PROP-F)>

<ROOM LX-ICECHUTE (IN ROOMS) (DESC "Spill Roof") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wind drives the rain water across the gutter rather than into it. A rain cup has been tied under the end pipe. Ways lead west to Covered Eave, north to Wind Screen and northeast to Auxiliary Lamp Cabinet.")
 (WEST TO LX-WALKFAST)
 (NORTH TO LX-LATTICE)
 (NE TO LX-LEVER)>

<OBJECT LX-ICECHUTE-PROP (IN LX-ICECHUTE) (DESC "rain cup")
 (SYNONYM CUP WATER GAUGE) (ADJECTIVE RAIN)
 (FLAGS NDESCBIT READBIT) (ACTION LX-ICECHUTE-PROP-F)>

<ROOM LX-LATTICE (IN ROOMS) (DESC "Wind Screen") (FLAGS RLANDBIT ONBIT)
 (LDESC "The screen moves in a rigid plane under gusts. You can touch the old cotton wind strip on the inside without getting wet. Ways lead south to Spill Roof, east to Aerial Anchor and north to Low Sight.")
 (SOUTH TO LX-ICECHUTE)
 (EAST TO LX-CONDOR)
 (NORTH TO LB-LOW-SIGHT)>

<OBJECT LX-LATTICE-PROP (IN LX-LATTICE) (DESC "wind strip")
 (SYNONYM STRIP COTTON RIBBON) (ADJECTIVE WIND)
 (FLAGS NDESCBIT) (ACTION LX-LATTICE-PROP-F)>

<ROOM LX-CONDOR (IN ROOMS) (DESC "Aerial Anchor") (FLAGS RLANDBIT ONBIT)
 (LDESC "The sky is a fraction lighter beyond the top cable. A split anchor sleeve vibrates at the end of the line. Ways lead west to Wind Screen, south to Auxiliary Lamp Cabinet and northeast to Beam Gauge Walk.")
 (WEST TO LX-LATTICE)
 (SOUTH TO LX-LEVER)
 (NE TO LB-GAUGE-WALK)>

<OBJECT LX-CONDOR-PROP (IN LX-CONDOR) (DESC "anchor sleeve")
 (SYNONYM SLEEVE ANCHOR FERRULE) (ADJECTIVE ANCHOR)
 (FLAGS NDESCBIT) (ACTION LX-CONDOR-PROP-F)>

<ROOM LX-LEVER (IN ROOMS) (DESC "Auxiliary Lamp Cabinet") (FLAGS RLANDBIT ONBIT)
 (LDESC "A yellow cabinet holds a row of glass reflectors. A flash gate makes a smaller mark than the main signal arm. Ways lead north to Aerial Anchor, east to Slate Walk, west to Mail Capstan and southwest to Spill Roof.")
 (NORTH TO LX-CONDOR)
 (EAST TO LX-RAINRAIL)
 (WEST TO LX-RAINCHECK)
 (SW TO LX-ICECHUTE)>

<OBJECT LX-LEVER-PROP (IN LX-LEVER) (DESC "flash gate")
 (SYNONYM GATE SIGNAL ARM) (ADJECTIVE FLASH)
 (FLAGS NDESCBIT) (ACTION LX-LEVER-PROP-F)>

<ROOM LX-RAINRAIL (IN ROOMS) (DESC "Slate Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Water runs toward the lip. A slate tie above the handrail carries an old fracture sewn up with copper wire. Ways lead west to Auxiliary Lamp Cabinet and south to Roof Service Riser.")
 (WEST TO LX-LEVER)
 (SOUTH TO LX-RISER)>

<OBJECT LX-RAINRAIL-PROP (IN LX-RAINRAIL) (DESC "slate tie")
 (SYNONYM TIE SLATE WIRE) (ADJECTIVE SLATE)
 (FLAGS NDESCBIT) (ACTION LX-RAINRAIL-PROP-F)>

<ROOM LX-RISER (IN ROOMS) (DESC "Roof Service Riser") (FLAGS RLANDBIT ONBIT)
 (LDESC "The paint smells sharp where it has chipped. A service catch swings at the bottom of the riser where only an adjoining walkway reaches it. Ways lead north to Slate Walk, west to Top of the Rack and east to Public Listener's Log.")
 (NORTH TO LX-RAINRAIL)
 (WEST TO LX-SOAK)
 (EAST TO LX-WITNESSLIST IF LX-RISER-OPEN ELSE "The roof service catch still holds this narrow stair.")>

<OBJECT LX-RISER-PROP (IN LX-RISER) (DESC "service catch")
 (SYNONYM CATCH SERVICE LATCH) (ADJECTIVE SERVICE)
 (FLAGS NDESCBIT) (ACTION LX-RISER-PROP-F)>

<ROOM LX-SOAK (IN ROOMS) (DESC "Top of the Rack") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wet boards between tar sections have grown fuzzy at the ends. An insulation block hangs from a pair of hooks. Ways lead east to Roof Service Riser, north to Clean Rag Room and south to Witness Chair.")
 (EAST TO LX-RISER)
 (NORTH TO LX-WASH)
 (SOUTH TO LX-LIFTBENCH)>

<OBJECT LX-SOAK-PROP (IN LX-SOAK) (DESC "insulation block")
 (SYNONYM BLOCK INSULATOR WOOD) (ADJECTIVE INSULATION)
 (FLAGS NDESCBIT) (ACTION LX-SOAK-PROP-F)>

;"Holding the record"

<OBJECT LX-SPINE-PROP (IN LX-SPINE) (DESC "file spine")
 (SYNONYM SPINE FILE BINDER) (ADJECTIVE FILE)
 (FLAGS NDESCBIT READBIT) (ACTION LX-SPINE-PROP-F)>

<OBJECT LX-TAGSTAMP-PROP (IN LX-TAGSTAMP) (DESC "report die")
 (SYNONYM DIE STAMP SCALE) (ADJECTIVE REPORT)
 (FLAGS NDESCBIT) (ACTION LX-TAGSTAMP-PROP-F)>

<OBJECT LX-LIFTBENCH-PROP (IN LX-LIFTBENCH) (DESC "folded handrail")
 (SYNONYM HANDRAIL RAIL ARM) (ADJECTIVE FOLDED)
 (FLAGS NDESCBIT) (ACTION LX-LIFTBENCH-PROP-F)>

<OBJECT LX-ROPECROSS-PROP (IN LX-ROPECROSS) (DESC "proof cord")
 (SYNONYM CORD PROOF THREAD) (ADJECTIVE PROOF)
 (FLAGS NDESCBIT) (ACTION LX-ROPECROSS-PROP-F)>

<OBJECT LX-BOXSLOT-PROP (IN LX-BOXSLOT) (DESC "seal box")
 (SYNONYM BOX SEAL CONTAINER) (ADJECTIVE SEAL)
 (FLAGS NDESCBIT) (ACTION LX-BOXSLOT-PROP-F)>

<OBJECT LX-SLAT-PROP (IN LX-SLAT) (DESC "statement card")
 (SYNONYM CARD STATEMENT OATH) (ADJECTIVE STATEMENT)
 (FLAGS NDESCBIT READBIT) (ACTION LX-SLAT-PROP-F)>

<OBJECT LX-COLDWALK-PROP (IN LX-COLDWALK) (DESC "acoustic shield")
 (SYNONYM SHIELD ACOUSTIC LINING) (ADJECTIVE ACOUSTIC)
 (FLAGS NDESCBIT) (ACTION LX-COLDWALK-PROP-F)>

<OBJECT LX-RAINCHECK-PROP (IN LX-RAINCHECK) (DESC "hand capstan")
 (SYNONYM CAPSTAN WINCH CRANK) (ADJECTIVE HAND)
 (FLAGS NDESCBIT) (ACTION LX-RAINCHECK-PROP-F)>

;"Return-line proving bench"
<OBJECT LB-JOB-BOARD (IN LB-DRIP-STAIR) (DESC "job board")
 (SYNONYM BOARD JOBS INSTRUCTIONS NOTICE) (ADJECTIVE JOB WOODEN)
 (FLAGS NDESCBIT READBIT) (ACTION LB-JOB-BOARD-F)>

<OBJECT LB-PIKE (IN LB-RETURN-BENCH) (DESC "Agnes Pike")
 (SYNONYM PIKE AGNES FITTER WOMAN) (ADJECTIVE AGNES STATION)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT)
 (INTERACTIONS "TELL:LB-PROVING-CRANK,LB-BROADCAST") (ACTION LB-PIKE-F)>
<OBJECT LB-PROVING-CRANK (IN LB-RETURN-BENCH) (DESC "spring crank")
 (SYNONYM CRANK TIMER HANDLE) (ADJECTIVE SPRING PROVING)
 (FLAGS NDESCBIT) (INTERACTIONS "TURN") (ACTION LB-PROVING-CRANK-F)>

<OBJECT LB-RETURN-CUTOUT (IN LB-CUTOUT-CUPBOARD) (DESC "wooden cutout lever")
 (SYNONYM LEVER CUTOUT SWITCH CONTACT) (ADJECTIVE WOODEN RETURN TEST)
 (FLAGS NDESCBIT) (INTERACTIONS "OPEN;CLOSE") (ACTION LB-RETURN-CUTOUT-F)>

<OBJECT LB-PROOF-BELLS (IN LB-RECEIVER-HOOD) (DESC "brass test bells")
 (SYNONYM BELLS BELL TERMINALS GONG) (ADJECTIVE BRASS TEST RETURN)
 (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "LISTEN") (ACTION LB-PROOF-BELLS-F)>
<OBJECT LB-PROOF-STRIP (IN LB-RECEIVER-HOOD) (DESC "paper strip")
 (SYNONYM STRIP PAPER TRACE MARKS RECORD) (ADJECTIVE PAPER PROOF TEST)
 (FLAGS NDESCBIT READBIT) (ACTION LB-PROOF-STRIP-F)>

;"Roof sightlines: one signal lamp and what rain does to it."

<OBJECT LB-LOW-SLOT (IN LB-LOW-SIGHT) (DESC "brass sight slot")
 (SYNONYM SLOT WINDOW SLIT APERTURE) (ADJECTIVE BRASS LOW SIGHT)
 (FLAGS NDESCBIT) (ACTION LB-LOW-SLOT-F)>

<OBJECT LB-FEN (IN LB-WATCH-RECESS) (DESC "Mabel Fen")
 (SYNONYM FEN MABEL WATCHER WOMAN) (ADJECTIVE MABEL ROOF)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT)
 (INTERACTIONS "TELL:LB-MARKER-TOPIC,LB-WATCH-SHEET") (ACTION LB-FEN-F)>
<OBJECT LB-WATCH-SHEET (IN LB-WATCH-RECESS) (DESC "watch sheet")
 (SYNONYM SHEET PAPER REPORT FORM BOX) (ADJECTIVE WATCH PENCIL)
 (FLAGS NDESCBIT READBIT) (ACTION LB-WATCH-SHEET-F)>

<OBJECT LB-SCUPPER (IN LB-SCUPPER-STAGE) (DESC "scupper wheel")
 (SYNONYM WHEEL SCUPPER DRAIN SLUICE GRATE) (ADJECTIVE SCUPPER DRAIN IRON)
 (FLAGS NDESCBIT) (INTERACTIONS "OPEN;CLOSE") (ACTION LB-SCUPPER-F)>

<OBJECT LB-HIGH-FRAME (IN LB-HIGH-SIGHT) (DESC "iron sight frame")
 (SYNONYM FRAME WINDOW SLOT SIGHT) (ADJECTIVE HIGH IRON SIGHT)
 (FLAGS NDESCBIT) (ACTION LB-HIGH-FRAME-F)>

<OBJECT LB-ROOF-HOOD (IN LB-MARKER-LOFT) (DESC "slate lamp hood")
 (SYNONYM HOOD LAMP MASK SHADE SHUTTER) (ADJECTIVE SLATE LAMP ROOF)
 (FLAGS NDESCBIT OPENBIT) (INTERACTIONS "OPEN;CLOSE") (ACTION LB-ROOF-HOOD-F)>

<OBJECT LB-BEAM-GAUGE (IN LB-GAUGE-WALK) (DESC "beam gauge")
 (SYNONYM GAUGE BOARD GRID CHALK SQUARE) (ADJECTIVE BEAM CHALKED)
 (FLAGS NDESCBIT READBIT) (ACTION LB-BEAM-GAUGE-F)>

;"Shore crew fixtures and people."

<OBJECT LB-GEAR-ROSTER (IN LB-OIL-STEPS) (DESC "gear roster")
 (SYNONYM ROSTER LIST ROLL GEAR) (ADJECTIVE WORK GEAR)
 (FLAGS NDESCBIT READBIT) (ACTION LB-GEAR-ROSTER-F)>

<OBJECT LB-COAT-PEG (IN LB-PEG-PORCH) (DESC "short brass peg")
 (SYNONYM PEG HOOK BRACKET) (ADJECTIVE BRASS SHORT LOW)
 (FLAGS NDESCBIT) (ACTION LB-COAT-PEG-F)>

<OBJECT LB-OILSKIN (IN LB-PEG-PORCH) (DESC "yellow oilskin")
 (SYNONYM OILSKIN COAT JACKET CUFF PATCH) (ADJECTIVE YELLOW SALTED SPLIT RAIN)
 (FLAGS TAKEBIT) (SIZE 1)
 (FDESC "A yellow oilskin hangs by its collar on the low peg.")
 (LDESC "A yellow oilskin is here.")
 (INTERACTIONS "SHOW:LB-ELLEN,LB-NOLL;GIVE:LB-ELLEN,LB-NOLL;USE-WITH:LB-SALT-BRUSH")
 (ACTION LB-OILSKIN-F)>

<OBJECT LB-SALT-BRUSH (IN LB-SALT-STORE) (DESC "horsehair brush")
 (SYNONYM BRUSH BRISTLES HORSEHAIR) (ADJECTIVE SALT HORSEHAIR SOFT)
 (FLAGS TAKEBIT TOOLBIT) (SIZE 0)
 (LDESC "A horsehair brush lies beside the salt tray.")
 (INTERACTIONS "USE-ON:LB-OILSKIN")
 (ACTION LB-SALT-BRUSH-F)>

<OBJECT LB-ELLEN (IN LB-SEAM-ROOM) (DESC "Ellen Gill")
 (SYNONYM ELLEN GILL MENDER WOMAN) (ADJECTIVE ELLEN SHORE)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT)
 (INTERACTIONS "TELL:LB-COAT-TOPIC;SHOW:LB-OILSKIN;GIVE:LB-OILSKIN")
 (ACTION LB-ELLEN-F)>

<OBJECT LB-SEAM-BLOCK (IN LB-SEAM-ROOM) (DESC "seam block")
 (SYNONYM BLOCK WOOD REST ANVIL) (ADJECTIVE SEAM OAK)
 (FLAGS NDESCBIT) (ACTION LB-SEAM-BLOCK-F)>

<OBJECT LB-NOLL (IN LB-ISSUE-LANDING) (DESC "Hugh Noll")
 (SYNONYM NOLL HUGH MESSENGER RUNNER MAN) (ADJECTIVE HUGH SHORE)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT)
 (INTERACTIONS "TELL:LB-COAT-TOPIC;SHOW:LB-OILSKIN;GIVE:LB-OILSKIN")
 (ACTION LB-NOLL-F)>

<OBJECT LB-ISSUE-RACK (IN LB-ISSUE-LANDING) (DESC "issue rack")
 (SYNONYM RACK STAND ISSUE) (ADJECTIVE ISSUE WOODEN)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (ACTION LB-ISSUE-RACK-F)>

<OBJECT LB-WEATHER-STRAP (IN LB-STORM-BENCH) (DESC "oiled test strap")
 (SYNONYM STRAP SAMPLE LEATHER) (ADJECTIVE OILED TEST WEATHER)
 (FLAGS NDESCBIT) (ACTION LB-WEATHER-STRAP-F)>

;"Storm warehouse fixtures and tools."

<OBJECT LB-SORTING-TALLY (IN LB-SORTING-BAY) (DESC "chalk tally")
 (SYNONYM TALLY CHALK MARK CRATE) (ADJECTIVE CHALK SORTING HIGH)
 (FLAGS NDESCBIT READBIT) (ACTION LB-SORTING-TALLY-F)>

<OBJECT LB-RUNNEL-PROP (IN LB-RUNNEL-LIP) (DESC "white runnel")
 (SYNONYM RUNNEL CHANNEL STREAM WATER MOUTH) (ADJECTIVE WHITE FAST RAIN)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (CONTFCN LB-RUNNEL-CONT) (ACTION LB-RUNNEL-PROP-F)>

<OBJECT LB-DRIFT-BOARD (IN LB-RUNNEL-LIP) (DESC "cork board")
 (SYNONYM BOARD PLANK FLOAT PANEL GANGBOARD) (ADJECTIVE CORK STRIPED RED LANDING)
 (FLAGS TAKEBIT) (SIZE 2)
 (FDESC "A red stripe on a fat cork board cuts across the pale waterline. This end is still in reach.")
 (LDESC "A cork board with a red stripe is here.")
 (INTERACTIONS "PUT:LB-NEAR-SILL,LB-FAR-SILL;USE-WITH:LB-REACH-HOOK")
 (ACTION LB-DRIFT-BOARD-F)>

<OBJECT LB-REACH-HOOK (IN LB-TOOL-PEG) (DESC "long reach hook")
 (SYNONYM HOOK POLE GAFF STAVE TOOL) (ADJECTIVE LONG REACH WOODEN)
 (FLAGS TAKEBIT TOOLBIT) (SIZE 1)
 (FDESC "A reach hook hangs on the nail.") (LDESC "A long reach hook lies here.")
 (INTERACTIONS "USE-ON:LB-DRIFT-BOARD") (ACTION LB-REACH-HOOK-F)>

<OBJECT LB-NEAR-SILL (IN LB-NEAR-SOCKET) (DESC "near socket")
 (SYNONYM SOCKET SILL GAP CUT GROOVE) (ADJECTIVE NEAR RED STONE CROSSING)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (INTERACTIONS "PUT:LB-DRIFT-BOARD") (ACTION LB-SILL-F)>

<OBJECT LB-STAIR-RAIL (IN LB-STORE-STAIRS) (DESC "store stair rail")
 (SYNONYM RAIL RAILING HANDSPAN) (ADJECTIVE STAIR STORE CARVED)
 (FLAGS NDESCBIT) (ACTION LB-STAIR-RAIL-F)>

<OBJECT LB-FAR-SILL (IN LB-FAR-SOCKET) (DESC "far socket")
 (SYNONYM SOCKET SILL GAP CUT GROOVE) (ADJECTIVE FAR RED STONE CROSSING)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (INTERACTIONS "PUT:LB-DRIFT-BOARD") (ACTION LB-SILL-F)>

<OBJECT LB-DRAIN-STRAINER (IN LB-STRAINER-LANDING) (DESC "hinged strainer")
 (SYNONYM STRAINER GRATING GRILLE BARS WEIGHT) (ADJECTIVE HINGED IRON DRAIN)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (INTERACTIONS "OPEN;CLOSE") (CONTFCN LB-STRAINER-CONT) (ACTION LB-DRAIN-STRAINER-F)>

<OBJECT LB-SEINE-ROLL (IN LB-NET-ARCH) (DESC "rolled seine")
 (SYNONYM SEINE NET ROLL KNOT) (ADJECTIVE ROLLED HEAVY SALTED)
 (FLAGS NDESCBIT) (ACTION LB-SEINE-ROLL-F)>

;"The cup that belongs to neither column in the casebook."
<OBJECT LB-BLUE-CUP (IN LB-KITCHEN) (DESC "blue cup")
 (SYNONYM CUP MUG CHINA HANDLE) (ADJECTIVE BLUE CHIPPED TEA)
 (FLAGS TAKEBIT) (SIZE 0)
 (INTERACTIONS "SHOW:LB-RUTH,LB-EDITH;GIVE:LB-RUTH,LB-EDITH;PUT:LB-STUDIO-LEDGE")
 (DESCFCN LB-BLUE-CUP-F) (ACTION LB-BLUE-CUP-F)>
<OBJECT LB-STUDIO-LEDGE (IN LB-STUDIO) (DESC "felt-lined ledge")
 (SYNONYM LEDGE SHELF REST) (ADJECTIVE FELT FELT-LINED STUDIO)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (INTERACTIONS "PUT:LB-BLUE-CUP") (ACTION LB-STUDIO-LEDGE-F)>

;"Relief rooms. The family's name strip is a separate piece of cloth."
<OBJECT LB-BESS (IN LB-EXCHANGE) (DESC "Bess Dunn")
 (SYNONYM BESS DUNN SEAMSTRESS WOMAN) (ADJECTIVE BESS)
 (FLAGS ACTORBIT ARTICLEBIT NDESCBIT) (ACTION LB-BESS-F)>
<OBJECT LB-LEN (IN LB-BOAT-ROOM) (DESC "Len Sayer")
 (SYNONYM LEN SAYER CARRIER BOATMAN MAN) (ADJECTIVE LEN)
 (FLAGS ACTORBIT ARTICLEBIT NDESCBIT) (ACTION LB-LEN-F)>
<OBJECT LB-PACKING-LESSON (IN LB-EXCHANGE) (DESC "packing lesson")
 (SYNONYM LESSON INSTRUCTIONS TICKET SIGN) (ADJECTIVE PACKING)
 (FLAGS READBIT NDESCBIT) (ACTION LB-PACKING-LESSON-F)>

<OBJECT LB-RELIEF-SHELF (IN LB-PARCEL-STORE) (DESC "low shelf")
 (SYNONYM SHELF RACK) (ADJECTIVE LOW WOODEN) (CAPACITY 15)
 (FLAGS CONTBIT OPENBIT SURFACEBIT) (DESCFCN LB-RELIEF-SHELF-F) (ACTION LB-RELIEF-SHELF-F)>
<OBJECT LB-WOOL-PARCEL (IN LB-RELIEF-SHELF) (DESC "wool parcel")
 (SYNONYM PARCEL BUNDLE BLANKET WOOL) (ADJECTIVE WOOL)
 (SIZE 2) (CAPACITY 4)
 (FLAGS TAKEBIT CONTBIT OPENBIT SEARCHBIT) (ACTION LB-WOOL-PARCEL-F)>
<OBJECT LB-NAME-STRIP (IN LB-WOOL-PARCEL) (DESC "embroidered strip")
 (SYNONYM STRIP LABEL EMBROIDERY CLOTH) (ADJECTIVE RED EMBROIDERED)
 (SIZE 0) (FLAGS TAKEBIT READBIT) (ACTION LB-NAME-STRIP-F)>
<OBJECT LB-LOAD-SLING (IN LB-BOAT-ROOM) (DESC "carrying sling")
 (SYNONYM SLING STRAP NET) (ADJECTIVE CARRYING)
 (CAPACITY 6) (FLAGS CONTBIT OPENBIT SURFACEBIT)
 (DESCFCN LB-LOAD-SLING-F) (ACTION LB-LOAD-SLING-F)>
<OBJECT LB-RELIEF-BASIN (IN LB-BOILER-WALK) (DESC "copper basin")
 (SYNONYM BASIN COPPER BOWL) (ADJECTIVE COPPER)
 (FLAGS NDESCBIT) (ACTION LB-RELIEF-BASIN-F)>
<OBJECT LB-RELIEF-HATCH (IN LB-LOFT-HATCH) (DESC "standing hatch")
 (SYNONYM HATCH DOOR TRAPDOOR) (ADJECTIVE STANDING)
 (FLAGS NDESCBIT) (ACTION LB-RELIEF-HATCH-F)>

<OBJECT LB-FELT-FOOTPRINTS (IN LB-FELT-LANE) (DESC "felt footprints")
 (SYNONYM FOOTPRINTS TRACKS FELT OFFCUTS) (FLAGS NDESCBIT PLURALBIT)
 (ACTION LB-FELT-FOOTPRINTS-F)>
<OBJECT LB-DRYING-SAUCERS (IN LB-DRYING-GALLERY) (DESC "saucers")
 (SYNONYM SAUCERS DISHES CRESTS CHINA) (FLAGS NDESCBIT PLURALBIT)
 (ACTION LB-DRYING-SAUCERS-F)>
<OBJECT LB-LOW-DOOR (IN LB-SIDE-ENTRY) (DESC "low door")
 (SYNONYM DOOR LATCH DOORWAY) (ADJECTIVE LOW)
 (FLAGS NDESCBIT) (ACTION LB-LOW-DOOR-F)>
<OBJECT LB-MEASUREMENTS (IN LB-ATTIC-TURN) (DESC "pencil marks")
 (SYNONYM MARKS MEASUREMENTS STRIP MEASURES) (ADJECTIVE PENCIL) (FLAGS NDESCBIT READBIT)
 (ACTION LB-MEASUREMENTS-F)>
<OBJECT LB-WASHER-WALL (IN LB-WASHER-STEPS) (DESC "shoulder patch")
 (SYNONYM SHOULDER WALL BRICK) (FLAGS NDESCBIT)
 (ACTION LB-WASHER-WALL-F)>
<OBJECT LB-STRETCHER (IN LB-SLING-FLOOR) (DESC "stretcher")
 (SYNONYM STRETCHER LITTER CANVAS) (FLAGS NDESCBIT)
 (ACTION LB-STRETCHER-F)>


<OBJECT LX-BOATHOOK-RACK (IN LX-BOATHOOK) (DESC "boat-hook rack")
 (SYNONYM RACK UPRIGHT SHELF LASHING ROPE) (ADJECTIVE BOAT-HOOK)
 (FLAGS NDESCBIT) (ACTION LX-BOATHOOK-RACK-F)>
