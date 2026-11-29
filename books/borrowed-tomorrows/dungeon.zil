<ROOM LENDING (DOWN TO BT-FLOUR-STAIR) (WEST TO BT-WITNESS-PORCH) (DESC "Lending Hall") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (EAST TO FOLDING) (NORTH TO BASIN) (ACTION LENDING-F)>
<ROOM FOLDING (SOUTH TO BT-SCRAP-STEPS) (EAST TO BT-SECOND-FLOOR) (DESC "Folding Room") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO LENDING) (NORTH TO TERRACE) (ACTION FOLDING-F)>
<ROOM BASIN (NORTH TO BT-WATER-STAIR) (DESC "Dry Basin") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO LENDING) (EAST TO TERRACE) (GLOBAL MARKET) (ACTION BASIN-F)>
<ROOM TERRACE (EAST TO BT-MOON-TURN) (DESC "Reading Terrace") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO FOLDING) (WEST TO BASIN) (GLOBAL MARKET) (ACTION TERRACE-F)>


<OBJECT CASE (IN LENDING) (DESC "lending cabinet") (SYNONYM CABINET CASE CUPBOARD LABEL DOOR)
 (ADJECTIVE LENDING GLASS)
 (FLAGS NDESCBIT CONTBIT SEARCHBIT) (CAPACITY 20)
 (ACTION CASE-F)>

<OBJECT LEAF (IN CASE) (DESC "tomorrow leaf") (SYNONYM LEAF PAGE PAPER SHEET CORNERS NAME BOX FOLDS)
 (ADJECTIVE TOMORROW TINY GOLD SHARED WIDE)
 (FLAGS TAKEBIT READBIT TRYTAKEBIT) (SIZE 5)
 (INTERACTIONS "PUT:CASE,BOARD,FRAME;PUT-ON:BOARD,FRAME") (ACTION LEAF-F)>

<OBJECT BOARD (IN FOLDING) (DESC "folding board") (SYNONYM BOARD TABLE GUIDE EDGES MIDDLE)
 (ADJECTIVE FOLDING WOODEN)
 (FLAGS NDESCBIT READBIT CONTBIT SEARCHBIT OPENBIT SURFACEBIT) (CAPACITY 20)
 (INTERACTIONS "read") (ACTION BOARD-F)>

<OBJECT RECEIPT (IN BASIN) (DESC "loan receipt") (SYNONYM RECEIPT SLIP)
 (ADJECTIVE LOAN OLD)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION RECEIPT-F)>

<OBJECT RILL (IN BASIN) (DESC "stone trough") (SYNONYM TROUGH BASIN RILL WATER STREAM TRICKLE)
 (ADJECTIVE STONE DRY)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION RILL-F)>

<OBJECT FRAME (IN TERRACE) (DESC "reading frame") (SYNONYM FRAME STAND)
 (ADJECTIVE READING EMPTY BRASS)
 (FLAGS NDESCBIT CONTBIT SEARCHBIT OPENBIT READBIT SURFACEBIT) (CAPACITY 20)
 (INTERACTIONS "read") (ACTION FRAME-F)>

<OBJECT STRIPES (IN LENDING) (DESC "sunlight") (SYNONYM SUNLIGHT STRIPES STRIPE WINDOW SUN)
 (ADJECTIVE GOLDEN NARROW BIG)
 (FLAGS NDESCBIT) (ACTION STRIPES-F)>

<OBJECT MARKET (IN LOCAL-GLOBALS) (DESC "market") (SYNONYM MARKET STALLS STALL SQUARE BAKERY SHADOWS PEOPLE BAKER CHAIR HILLS APPLES PIGEON)
 (ADJECTIVE BUSY CROWDED)
 (FLAGS NDESCBIT) (ACTION MARKET-F)>

<OBJECT HALL-ROOM (IN LENDING) (DESC "lending hall") (SYNONYM HALL ROOM LIBRARY FLOOR BOARDS ARCH PASSAGE SHELVES DUST CLOCK)
 (ADJECTIVE LENDING TALL WOODEN POLISHED)
 (FLAGS NDESCBIT) (ACTION HALL-ROOM-F)>

<OBJECT FOLDING-ROOM (IN FOLDING) (DESC "folding room") (SYNONYM ROOM ARCH STAIRCASE STAIRS)
 (ADJECTIVE FOLDING BRIGHT SMALL)
 (FLAGS NDESCBIT) (ACTION FOLDING-ROOM-F)>

<OBJECT BASIN-ROOM (IN BASIN) (DESC "stone room") (SYNONYM ROOM WALL GAP DOORWAY)
 (ADJECTIVE STONE COOL)
 (FLAGS NDESCBIT) (ACTION BASIN-ROOM-F)>

<OBJECT TERRACE-ROOM (IN TERRACE) (DESC "balcony") (SYNONYM BALCONY TERRACE RAILING TOWN ROOFS STAIRS DOORWAY)
 (ADJECTIVE WIDE BRASS)
 (FLAGS NDESCBIT) (ACTION TERRACE-ROOM-F)>

;"Witness desks."


<ROOM BT-WITNESS-PORCH (IN ROOMS) (DESC "Witness Porch") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BT-COPYING-ALCOVE)  (WEST TO BT-PETITION-NICHE)  (EAST TO LENDING)
 (ACTION BT-WITNESS-PORCH-F)>

<OBJECT BT-NAME-RACK (IN BT-WITNESS-PORCH) (DESC "name rack") (SYNONYM RACK) (ADJECTIVE NAME WAIST-HIGH)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 4) (ACTION BT-NAME-RACK-F)>

<ROOM BT-COPYING-ALCOVE (IN ROOMS) (DESC "Copying Alcove") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-WITNESS-PORCH)  (SOUTH TO BT-SCRIBES-STEP)  (WEST TO BT-WITNESS-RAIL)
 (LDESC "A carbon book lies face down and flattened from use. North leads to Witness Porch. South leads to Scribes' Step. West leads to Witness Rail.")>

<OBJECT BT-CARBON-BOOK (IN BT-COPYING-ALCOVE) (DESC "carbon book") (SYNONYM BOOK) (ADJECTIVE CARBON)
 (FLAGS NDESCBIT) (ACTION BT-CARBON-BOOK-F)>

<ROOM BT-SCRIBES-STEP (IN ROOMS) (DESC "Scribes' Step") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-COPYING-ALCOVE)  (SOUTH TO BT-INDEX-BRIDGE)  (WEST TO BT-PAGE-TURN)
 (ACTION BT-SCRIBES-STEP-F)>

<OBJECT BT-SHORT-STOOL (IN BT-SCRIBES-STEP) (DESC "short stool") (SYNONYM STOOL) (ADJECTIVE SHORT)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (ACTION BT-SHORT-STOOL-F)>

<OBJECT BT-OPEN-TAG (IN BT-SHORT-STOOL) (DESC "blank tag")
 (SYNONYM TAG SHIM) (ADJECTIVE BLANK MAPLE) (FLAGS TAKEBIT INVISIBLE READBIT) (SIZE 1)
 (ACTION BT-OPEN-TAG-F)>

<OBJECT BT-IVO (IN BT-SCRIBES-STEP) (DESC "Ivo")
 (SYNONYM IVO CHILD BOY SCRIBE) (ADJECTIVE YOUNG) (FLAGS NDESCBIT ACTORBIT) (ACTION BT-IVO-F)>

<ROOM BT-INDEX-BRIDGE (IN ROOMS) (DESC "Index Bridge") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-SCRIBES-STEP)  (WEST TO BT-APPEALS-SEAT)
 (LDESC "A split index straddles the narrow passage. Each side can turn independently. North leads to Scribes' Step. West leads to Appeals Seat.")>

<OBJECT BT-SPLIT-INDEX (IN BT-INDEX-BRIDGE) (DESC "split index") (SYNONYM INDEX) (ADJECTIVE SPLIT)
 (FLAGS NDESCBIT TURNBIT) (ACTION BT-SPLIT-INDEX-F)>

<ROOM BT-PETITION-NICHE (IN ROOMS) (DESC "Petition Niche") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-WITNESS-PORCH)  (SOUTH TO BT-WITNESS-RAIL)  (WEST TO BT-SEAL-PASSAGE)
 (LDESC "The folded petition sits in a niche kept clear of dust by passing hands. East leads to Witness Porch. South leads to Witness Rail. West leads to Seal Passage.")>

<OBJECT BT-FOLDED-PETITION (IN BT-PETITION-NICHE) (DESC "folded petition") (SYNONYM PETITION) (ADJECTIVE FOLDED)
 (FLAGS NDESCBIT READBIT) (ACTION BT-FOLDED-PETITION-F)>

<ROOM BT-WITNESS-RAIL (IN ROOMS) (DESC "Witness Rail") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-COPYING-ALCOVE)  (NORTH TO BT-PETITION-NICHE)  (SOUTH TO BT-PAGE-TURN)  (WEST TO BT-WITNESS-DESK)
 (LDESC "A row of counting beads runs along a rail that has no final mark. East leads to Copying Alcove. North leads to Petition Niche. South leads to Page Turn. West leads to Witness Desk.")>

<OBJECT BT-COUNTING-BEADS (IN BT-WITNESS-RAIL) (DESC "counting beads") (SYNONYM BEADS) (ADJECTIVE COUNTING)
 (FLAGS NDESCBIT) (ACTION BT-COUNTING-BEADS-F)>

<ROOM BT-PAGE-TURN (IN ROOMS) (DESC "Page Turn") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-SCRIBES-STEP)  (NORTH TO BT-WITNESS-RAIL)  (SOUTH TO BT-APPEALS-SEAT)  (WEST TO BT-SEAL-LANDING)
 (LDESC "A hinged leafrest has a narrow stop on one side and a wide stop on the other. East leads to Scribes' Step. North leads to Witness Rail. South leads to Appeals Seat. West leads to Seal Landing.")>

<OBJECT BT-HINGED-LEAFREST (IN BT-PAGE-TURN) (DESC "hinged leafrest") (SYNONYM LEAFREST) (ADJECTIVE HINGED)
 (FLAGS NDESCBIT) (ACTION BT-HINGED-LEAFREST-F)>

<ROOM BT-APPEALS-SEAT (IN ROOMS) (DESC "Appeals Seat") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-INDEX-BRIDGE)  (NORTH TO BT-PAGE-TURN)  (SOUTH TO BT-FITTING-DOOR)
 (ACTION BT-APPEALS-SEAT-F)>

<OBJECT BT-WAITING-CUSHION (IN BT-APPEALS-SEAT) (DESC "waiting cushion") (SYNONYM CUSHION) (ADJECTIVE WAITING)
 (SIZE 2) (FLAGS NDESCBIT TAKEBIT) (ACTION BT-WAITING-CUSHION-F)>

<ROOM BT-SEAL-PASSAGE (IN ROOMS) (DESC "Seal Passage") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-PETITION-NICHE)  (SOUTH TO BT-WITNESS-DESK)
 (LDESC "A wooden frame holds the uncut die at the end of the passage. A hinged bail sticks out like a handle on a lunch pail. East leads to Petition Niche. South leads to Witness Desk.")>

<OBJECT BT-UNCUT-DIE (IN BT-SEAL-PASSAGE) (DESC "uncut die") (SYNONYM DIE BAIL HANDLE) (ADJECTIVE UNCUT)
 (FLAGS NDESCBIT) (ACTION BT-UNCUT-DIE-F)>

<ROOM BT-WITNESS-DESK (IN ROOMS) (DESC "Witness Desk") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-WITNESS-RAIL)  (NORTH TO BT-SEAL-PASSAGE)  (SOUTH TO BT-SEAL-LANDING)
 (LDESC "The blank stamp hangs above a bare strip of paper just wide enough for a handprint. East leads to Witness Rail. North leads to Seal Passage. South leads to Seal Landing.")>

<OBJECT BT-BLANK-STAMP (IN BT-WITNESS-DESK) (DESC "blank stamp") (SYNONYM STAMP) (ADJECTIVE BLANK)
 (FLAGS NDESCBIT) (ACTION BT-BLANK-STAMP-F)>

<ROOM BT-SEAL-LANDING (IN ROOMS) (DESC "Seal Landing") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-PAGE-TURN)  (NORTH TO BT-WITNESS-DESK)  (UP TO BT-DAY-DRUM IF BT-WITNESS-DONE ELSE "The unsigned stamp has not been pressed; the service steps stay closed.")
 (LDESC "The return placard hangs at a height which makes adults bend to read it. East leads to Page Turn. North leads to Witness Desk. A service way up leads toward Day Drum, though it may not be open.")>

<OBJECT BT-RETURN-PLACARD (IN BT-SEAL-LANDING) (DESC "return placard") (SYNONYM PLACARD) (ADJECTIVE RETURN)
 (FLAGS NDESCBIT READBIT) (ACTION BT-RETURN-PLACARD-F)>


;"Bakery undercroft."


<ROOM BT-FLOUR-STAIR (IN ROOMS) (DESC "Flour Stair") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-DOUGH-ROOM)  (SOUTH TO BT-EMBER-SHELF)  (UP TO LENDING)
 (LDESC "A flour rail leaves a pale stripe on any sleeve that brushes its inside edge. East leads to Dough Room. South leads to Ember Shelf. Up leads to Lending Hall.")>

<OBJECT BT-FLOUR-RAIL (IN BT-FLOUR-STAIR) (DESC "flour rail") (SYNONYM RAIL) (ADJECTIVE FLOUR)
 (FLAGS NDESCBIT) (ACTION BT-FLOUR-RAIL-F)>

<ROOM BT-DOUGH-ROOM (IN ROOMS) (DESC "Dough Room") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-FLOUR-STAIR)  (EAST TO BT-TILE-LOCKER)  (SOUTH TO BT-LOAF-WALK)
 (LDESC "An empty rising bowl is turned halfway toward the place that used to be warm. West leads to Flour Stair. East leads to Tile Locker. South leads to Loaf Walk.")>

<OBJECT BT-RISING-BOWL (IN BT-DOUGH-ROOM) (DESC "rising bowl") (SYNONYM BOWL) (ADJECTIVE RISING)
 (FLAGS NDESCBIT) (ACTION BT-RISING-BOWL-F)>

<ROOM BT-EMBER-SHELF (IN ROOMS) (DESC "Ember Shelf") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-FLOUR-STAIR)  (EAST TO BT-LOAF-WALK)  (SOUTH TO BT-OVERBURNT-OVEN)  (WEST TO BT-AWL-TURN)
 (LDESC "The ember rake rests just beyond the warm edge of the shelf. North leads to Flour Stair. East leads to Loaf Walk. South leads to Overburnt Oven. The heel of an old boot marks the fitting passage west.")>

<OBJECT BT-EMBER-RAKE (IN BT-EMBER-SHELF) (DESC "ember rake") (SYNONYM RAKE) (ADJECTIVE EMBER)
 (FLAGS NDESCBIT) (ACTION BT-EMBER-RAKE-F)>

<ROOM BT-TILE-LOCKER (IN ROOMS) (DESC "Tile Locker") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-DOUGH-ROOM)  (SOUTH TO BT-PROOF-LANDING)
 (ACTION BT-TILE-LOCKER-F)>

<OBJECT BT-PROOF-TILE (IN BT-TILE-LOCKER) (DESC "proof tile") (SYNONYM TILE) (ADJECTIVE PROOF)
 (FLAGS NDESCBIT TAKEBIT) (INTERACTIONS "PUT-ON:BT-COMMUNAL-TRIVET") (ACTION BT-PROOF-TILE-F)>

<ROOM BT-LOAF-WALK (IN ROOMS) (DESC "Loaf Walk") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-DOUGH-ROOM)  (WEST TO BT-EMBER-SHELF)  (EAST TO BT-PROOF-LANDING)  (SOUTH TO BT-COMMON-OVEN)
 (LDESC "A loaf paddle lies across a gap just wider than a plate. North leads to Dough Room. West leads to Ember Shelf. East leads to Proof Landing. South leads to Common Oven.")>

<OBJECT BT-LOAF-PADDLE (IN BT-LOAF-WALK) (DESC "loaf paddle") (SYNONYM PADDLE) (ADJECTIVE LOAF BROAD)
 (FLAGS NDESCBIT) (ACTION BT-LOAF-PADDLE-F)>

<ROOM BT-OVERBURNT-OVEN (IN ROOMS) (DESC "Overburnt Oven") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-EMBER-SHELF)  (EAST TO BT-COMMON-OVEN)
 (LDESC "The charred grate is so clean on one edge that somebody must still polish it. North leads to Ember Shelf. East leads to Common Oven.")>

<OBJECT BT-CHARRED-GRATE (IN BT-OVERBURNT-OVEN) (DESC "charred grate") (SYNONYM GRATE) (ADJECTIVE CHARRED)
 (FLAGS NDESCBIT) (ACTION BT-CHARRED-GRATE-F)>

<ROOM BT-PROOF-LANDING (IN ROOMS) (DESC "Proof Landing") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-TILE-LOCKER)  (WEST TO BT-LOAF-WALK)  (SOUTH TO BT-OVEN-LEDGER)  (EAST TO BT-BREAD-COURT)
 (LDESC "A hanging cloth moves almost imperceptibly whenever the warm air shifts. North leads to Tile Locker. West leads to Loaf Walk. South leads to Oven Ledger. East leads to Bread Court.")>

<OBJECT BT-HANGING-CLOTH (IN BT-PROOF-LANDING) (DESC "hanging cloth") (SYNONYM CLOTH) (ADJECTIVE HANGING)
 (FLAGS NDESCBIT) (ACTION BT-HANGING-CLOTH-F)>

<ROOM BT-COMMON-OVEN (IN ROOMS) (DESC "Common Oven") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-LOAF-WALK)  (WEST TO BT-OVERBURNT-OVEN)  (EAST TO BT-OVEN-LEDGER)
 (LDESC "A communal trivet keeps this shelf the same height across its full width. North leads to Loaf Walk. West leads to Overburnt Oven. East leads to Oven Ledger.")>

<OBJECT BT-COMMUNAL-TRIVET (IN BT-COMMON-OVEN) (DESC "communal trivet") (SYNONYM TRIVET) (ADJECTIVE COMMUNAL)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 12) (ACTION BT-COMMUNAL-TRIVET-F)>

<ROOM BT-OVEN-LEDGER (IN ROOMS) (DESC "Oven Ledger") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-PROOF-LANDING)  (WEST TO BT-COMMON-OVEN)  (EAST TO BT-PANNING-WINDOW)
 (LDESC "A heat register hangs where a baker could turn its page without leaving an oven unattended. North leads to Proof Landing. West leads to Common Oven. East leads to Panning Window.")>

<OBJECT BT-HEAT-REGISTER (IN BT-OVEN-LEDGER) (DESC "heat register") (SYNONYM REGISTER) (ADJECTIVE HEAT)
 (FLAGS NDESCBIT READBIT) (ACTION BT-HEAT-REGISTER-F)>

<ROOM BT-PANNING-WINDOW (IN ROOMS) (DESC "Panning Window") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-OVEN-LEDGER)  (NORTH TO BT-BREAD-COURT)
 (LDESC "Light falls through a sift screen in a pattern that widens toward the wall. West leads to Oven Ledger. North leads to Bread Court.")>

<OBJECT BT-SIFT-SCREEN (IN BT-PANNING-WINDOW) (DESC "sift screen") (SYNONYM SCREEN) (ADJECTIVE SIFT)
 (FLAGS NDESCBIT) (ACTION BT-SIFT-SCREEN-F)>

<ROOM BT-BREAD-COURT (IN ROOMS) (DESC "Bread Court") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BT-PANNING-WINDOW)  (WEST TO BT-PROOF-LANDING)  (UP TO BT-ROOF-OUTLET IF BT-HEAT-DONE ELSE "This opening is only shared once both sides of the trivet warm up.")
 (LDESC "A bread tray sits between two benches, precisely at the point where either bench can reach. South leads to Panning Window. West leads to Proof Landing. A service way up leads toward Roof Outlet, though it may not be open.")>

<OBJECT BT-BREAD-TRAY (IN BT-BREAD-COURT) (DESC "bread tray") (SYNONYM TRAY) (ADJECTIVE BREAD)
 (FLAGS NDESCBIT) (ACTION BT-BREAD-TRAY-F)>


;"Seed terraces."


<ROOM BT-WATER-STAIR (IN ROOMS) (DESC "Water Stair") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-STRAINER-COURT)  (SOUTH TO BASIN)
 (LDESC "The wash gauge stands over a dark stripe in the mortar. East leads to Strainer Court. South leads to Dry Basin.")>

<OBJECT BT-WASH-GAUGE (IN BT-WATER-STAIR) (DESC "wash gauge") (SYNONYM GAUGE) (ADJECTIVE WASH)
 (FLAGS NDESCBIT READBIT) (ACTION BT-WASH-GAUGE-F)>

<ROOM BT-STRAINER-COURT (IN ROOMS) (DESC "Strainer Court") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-WATER-STAIR)  (EAST TO BT-GREENHOUSE-FOLD)  (SOUTH TO BT-SEED-KITCHEN)
 (LDESC "A seed sieve hangs half in the sun so you can see through every hole but one. West leads to Water Stair. East leads to Greenhouse Fold. South leads to Seed Kitchen.")>

<OBJECT BT-SEED-SIEVE (IN BT-STRAINER-COURT) (DESC "seed sieve") (SYNONYM SIEVE) (ADJECTIVE SEED)
 (FLAGS NDESCBIT) (ACTION BT-SEED-SIEVE-F)>

<ROOM BT-GREENHOUSE-FOLD (IN ROOMS) (DESC "Greenhouse Fold") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-STRAINER-COURT)  (EAST TO BT-FIRST-PLOT)
 (LDESC "The frost board has kept a narrow dry patch on its lower back. West leads to Strainer Court. East leads to First Plot.")>

<OBJECT BT-FROST-BOARD (IN BT-GREENHOUSE-FOLD) (DESC "frost board") (SYNONYM BOARD) (ADJECTIVE FROST)
 (FLAGS NDESCBIT) (ACTION BT-FROST-BOARD-F)>

<ROOM BT-FIRST-PLOT (IN ROOMS) (DESC "First Plot") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-GREENHOUSE-FOLD)  (SOUTH TO BT-VALVE-STEP)
 (LDESC "The seed drawer opens on its own when you touch the edge. West leads to Greenhouse Fold. South leads to Valve Step.")>

<OBJECT BT-SEED-DRAWER (IN BT-FIRST-PLOT) (DESC "seed drawer") (SYNONYM DRAWER) (ADJECTIVE SEED)
 (FLAGS NDESCBIT) (ACTION BT-SEED-DRAWER-F)>

<ROOM BT-VALVE-STEP (IN ROOMS) (DESC "Valve Step") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-FIRST-PLOT)  (WEST TO BT-TAILRACE)
 (LDESC "A grain screw threads its way down a chute cut into the stone. North leads to First Plot. West leads to Tailrace.")>

<OBJECT BT-GRAIN-SCREW (IN BT-VALVE-STEP) (DESC "grain screw") (SYNONYM SCREW) (ADJECTIVE GRAIN)
 (FLAGS NDESCBIT TURNBIT) (ACTION BT-GRAIN-SCREW-F)>

<ROOM BT-TAILRACE (IN ROOMS) (DESC "Tailrace") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-VALVE-STEP)  (WEST TO BT-SEED-KITCHEN)
 (LDESC "A wax cork has been pushed into the channel at the spot where the stone changes colour. East leads to Valve Step. West leads to Seed Kitchen.")>

<OBJECT BT-WAX-CORK (IN BT-TAILRACE) (DESC "wax cork") (SYNONYM CORK) (ADJECTIVE WAX)
 (FLAGS NDESCBIT) (ACTION BT-WAX-CORK-F)>

<ROOM BT-SEED-KITCHEN (IN ROOMS) (DESC "Seed Kitchen") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-TAILRACE)  (NORTH TO BT-STRAINER-COURT)  (SOUTH TO BT-PARALLEL-RILL)
 (LDESC "A steeping jar stands in the warm bend of the stone, neither covered nor empty. East leads to Tailrace. North leads to Strainer Court. South leads to Parallel Rill.")>

<OBJECT BT-STEEPING-JAR (IN BT-SEED-KITCHEN) (DESC "steeping jar") (SYNONYM JAR) (ADJECTIVE STEEPING)
 (FLAGS NDESCBIT) (ACTION BT-STEEPING-JAR-F)>

<ROOM BT-PARALLEL-RILL (IN ROOMS) (DESC "Parallel Rill") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-SEED-KITCHEN)  (WEST TO BT-NETTLE-WALK)  (SOUTH TO BT-ROOF-OUTLET)
 (LDESC "A stone splitter sits where one channel becomes two. North leads to Seed Kitchen. West leads to Nettle Walk. South leads to Roof Outlet.")>

<OBJECT BT-STONE-SPLITTER (IN BT-PARALLEL-RILL) (DESC "stone splitter") (SYNONYM SPLITTER) (ADJECTIVE STONE)
 (FLAGS NDESCBIT) (ACTION BT-STONE-SPLITTER-F)>

<ROOM BT-NETTLE-WALK (IN ROOMS) (DESC "Nettle Walk") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-PARALLEL-RILL)  (SOUTH TO BT-RAIN-SHELF)
 (LDESC "A root comb leans where the nettles are strong enough to stay upright by themselves. East leads to Parallel Rill. South leads to Rain Shelf.")>

<OBJECT BT-ROOT-COMB (IN BT-NETTLE-WALK) (DESC "root comb") (SYNONYM COMB) (ADJECTIVE ROOT)
 (FLAGS NDESCBIT) (ACTION BT-ROOT-COMB-F)>

<ROOM BT-RAIN-SHELF (IN ROOMS) (DESC "Rain Shelf") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-NETTLE-WALK)  (EAST TO BT-ROOF-OUTLET)
 (LDESC "A louver cord hangs just at the place where rain would hit the wall first. North leads to Nettle Walk. East leads to Roof Outlet.")>

<OBJECT BT-LOUVER-CORD (IN BT-RAIN-SHELF) (DESC "louver cord") (SYNONYM CORD) (ADJECTIVE LOUVER)
 (FLAGS NDESCBIT) (ACTION BT-LOUVER-CORD-F)>

<ROOM BT-ROOF-OUTLET (IN ROOMS) (DESC "Roof Outlet") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-RAIN-SHELF)  (NORTH TO BT-PARALLEL-RILL)  (DOWN TO BT-BREAD-COURT IF BT-HEAT-DONE ELSE "This opening is only shared once both sides of the trivet warm up.")
 (LDESC "The copper spout juts just far enough to let you get one ear beside it without leaning out. West leads to Rain Shelf. North leads to Parallel Rill. A service way down leads toward Bread Court, though it may not be open.")>

<OBJECT BT-COPPER-SPOUT (IN BT-ROOF-OUTLET) (DESC "copper spout") (SYNONYM SPOUT) (ADJECTIVE COPPER)
 (FLAGS NDESCBIT) (ACTION BT-COPPER-SPOUT-F)>


;"Clockworks."


<ROOM BT-SECOND-FLOOR (IN ROOMS) (DESC "Second Floor") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BT-HALF-LANDING)  (EAST TO BT-WEIGHT-STAIR)  (WEST TO FOLDING)
 (LDESC "A second pendulum crosses the mouth of the stair slowly enough to watch. South leads to Half Landing. East leads to Weight Stair. West leads to Folding Room.")>

<OBJECT BT-SECOND-PENDULUM (IN BT-SECOND-FLOOR) (DESC "second pendulum") (SYNONYM PENDULUM) (ADJECTIVE SECOND)
 (FLAGS NDESCBIT) (ACTION BT-SECOND-PENDULUM-F)>

<ROOM BT-HALF-LANDING (IN ROOMS) (DESC "Half Landing") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-SECOND-FLOOR)  (SOUTH TO BT-WEIGH-BEAM)  (EAST TO BT-SLOW-SEAT)
 (LDESC "A half-minute glass waits on the wide ledge of the landing. North leads to Second Floor. South leads to Weigh Beam. East leads to Slow Seat.")>

<OBJECT BT-HALF-MINUTE-GLASS (IN BT-HALF-LANDING) (DESC "half-minute glass") (SYNONYM GLASS) (ADJECTIVE HALF-MINUTE)
 (FLAGS NDESCBIT TURNBIT) (ACTION BT-HALF-MINUTE-GLASS-F)>

<ROOM BT-WEIGHT-STAIR (IN ROOMS) (DESC "Weight Stair") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-SECOND-FLOOR)  (SOUTH TO BT-SLOW-SEAT)
 (LDESC "A shadow crank sits above a groove whose shadow does not quite meet the hand that cast it. West leads to Second Floor. South leads to Slow Seat.")>

<OBJECT BT-SHADOW-CRANK (IN BT-WEIGHT-STAIR) (DESC "shadow crank") (SYNONYM CRANK) (ADJECTIVE SHADOW)
 (FLAGS NDESCBIT TURNBIT) (ACTION BT-SHADOW-CRANK-F)>

<ROOM BT-WEIGH-BEAM (IN ROOMS) (DESC "Weigh Beam") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-HALF-LANDING)  (EAST TO BT-KEY-SHELF)
 (LDESC "The counterweight chain emerges through a gap wide enough for its links but not for a hand. North leads to Half Landing. East leads to Key Shelf.")>

<OBJECT BT-COUNTERWEIGHT-CHAIN (IN BT-WEIGH-BEAM) (DESC "counterweight chain") (SYNONYM CHAIN) (ADJECTIVE COUNTERWEIGHT)
 (FLAGS NDESCBIT) (ACTION BT-COUNTERWEIGHT-CHAIN-F)>

<ROOM BT-SLOW-SEAT (IN ROOMS) (DESC "Slow Seat") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-HALF-LANDING)  (NORTH TO BT-WEIGHT-STAIR)  (SOUTH TO BT-KEY-SHELF)  (EAST TO BT-PRACTICE-FACE)
 (LDESC "A clock chair has been pushed back against the place where the ticking is softest. West leads to Half Landing. North leads to Weight Stair. South leads to Key Shelf. East leads to Practice Face.")>

<OBJECT BT-CLOCK-CHAIR (IN BT-SLOW-SEAT) (DESC "clock chair") (SYNONYM CHAIR) (ADJECTIVE CLOCK)
 (FLAGS NDESCBIT) (ACTION BT-CLOCK-CHAIR-F)>

<ROOM BT-KEY-SHELF (IN ROOMS) (DESC "Key Shelf") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-WEIGH-BEAM)  (NORTH TO BT-SLOW-SEAT)  (SOUTH TO BT-MINUTE-FRAME)  (EAST TO BT-DAY-DRUM)
 (LDESC "An instruction cog sits upright with its worn teeth uppermost. West leads to Weigh Beam. North leads to Slow Seat. South leads to Minute Frame. East leads to Day Drum.")>

<OBJECT BT-INSTRUCTION-COG (IN BT-KEY-SHELF) (DESC "instruction cog") (SYNONYM COG) (ADJECTIVE INSTRUCTION)
 (FLAGS NDESCBIT) (ACTION BT-INSTRUCTION-COG-F)>

<ROOM BT-PRACTICE-FACE (IN ROOMS) (DESC "Practice Face") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-SLOW-SEAT)  (SOUTH TO BT-DAY-DRUM)
 (LDESC "A practice hand on a blank face points somewhere that is not six. West leads to Slow Seat. South leads to Day Drum.")>

<OBJECT BT-PRACTICE-HAND (IN BT-PRACTICE-FACE) (DESC "practice hand") (SYNONYM HAND) (ADJECTIVE PRACTICE)
 (FLAGS NDESCBIT TURNBIT) (ACTION BT-PRACTICE-HAND-F)>

<ROOM BT-MINUTE-FRAME (IN ROOMS) (DESC "Minute Frame") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-KEY-SHELF)  (EAST TO BT-WIND-ROOM)
 (LDESC "The pause lever is greased through the middle of its travel and dry at both ends. North leads to Key Shelf. East leads to Wind Room.")>

<OBJECT BT-PAUSE-LEVER (IN BT-MINUTE-FRAME) (DESC "pause lever") (SYNONYM LEVER) (ADJECTIVE PAUSE)
 (FLAGS NDESCBIT) (ACTION BT-PAUSE-LEVER-F)>

<ROOM BT-DAY-DRUM (IN ROOMS) (DESC "Day Drum") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-KEY-SHELF)  (NORTH TO BT-PRACTICE-FACE)  (SOUTH TO BT-WIND-ROOM)  (DOWN TO BT-SEAL-LANDING IF BT-WITNESS-DONE ELSE "The unsigned stamp has not been pressed; the service steps stay closed.")
 (LDESC "A wooden drum refuses the echo from the passage beyond. West leads to Key Shelf. North leads to Practice Face. South leads to Wind Room. A service way down leads toward Seal Landing, though it may not be open.")>

<OBJECT BT-WOODEN-DRUM (IN BT-DAY-DRUM) (DESC "wooden drum") (SYNONYM DRUM) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (ACTION BT-WOODEN-DRUM-F)>

<ROOM BT-WIND-ROOM (IN ROOMS) (DESC "Wind Room") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-MINUTE-FRAME)  (NORTH TO BT-DAY-DRUM)  (EAST TO BT-OPEN-DIALS)
 (LDESC "The return spring follows a loose curve, as if carefully spared its last turn. West leads to Minute Frame. North leads to Day Drum. East leads to Open Dials.")>

<OBJECT BT-RETURN-SPRING (IN BT-WIND-ROOM) (DESC "return spring") (SYNONYM SPRING) (ADJECTIVE RETURN)
 (FLAGS NDESCBIT) (ACTION BT-RETURN-SPRING-F)>

<ROOM BT-OPEN-DIALS (IN ROOMS) (DESC "Open Dials") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-WIND-ROOM)
 (LDESC "The double dial has two hands of different lengths pointing at the same scuffed place. West leads to Wind Room.")>

<OBJECT BT-DOUBLE-DIAL (IN BT-OPEN-DIALS) (DESC "double dial") (SYNONYM DIAL) (ADJECTIVE DOUBLE)
 (FLAGS NDESCBIT READBIT) (ACTION BT-DOUBLE-DIAL-F)>


;"Menders' wing."


<ROOM BT-SCRAP-STEPS (IN ROOMS) (DESC "Scrap Steps") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-RAG-TABLE)  (NORTH TO FOLDING)
 (LDESC "A scrap bucket has been set with its broken handle toward the wall. East leads to Rag Table. North leads to Folding Room.")>

<OBJECT BT-SCRAP-BUCKET (IN BT-SCRAP-STEPS) (DESC "scrap bucket") (SYNONYM BUCKET) (ADJECTIVE SCRAP)
 (FLAGS NDESCBIT) (ACTION BT-SCRAP-BUCKET-F)>

<ROOM BT-RAG-TABLE (IN ROOMS) (DESC "Rag Table") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-SCRAP-STEPS)  (EAST TO BT-THREAD-ARCH)  (SOUTH TO BT-MENDERS-SEAT)
 (ACTION BT-RAG-TABLE-F)>

<OBJECT BT-LINEN-RIBBON (IN BT-RAG-TABLE) (DESC "linen ribbon") (SYNONYM RIBBON) (ADJECTIVE LINEN)
 (FLAGS NDESCBIT TAKEBIT) (INTERACTIONS "PUT-ON:BT-MENDING-COMB") (ACTION BT-LINEN-RIBBON-F)>

<ROOM BT-THREAD-ARCH (IN ROOMS) (DESC "Thread Arch") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-RAG-TABLE)  (SOUTH TO BT-PASTE-CORNER)
 (LDESC "A thread guide follows the curvature of the lowest arch into the repair rooms. West leads to Rag Table. South leads to Paste Corner.")>

<OBJECT BT-THREAD-GUIDE (IN BT-THREAD-ARCH) (DESC "thread guide") (SYNONYM GUIDE) (ADJECTIVE THREAD)
 (FLAGS NDESCBIT) (ACTION BT-THREAD-GUIDE-F)>

<ROOM BT-PASTE-CORNER (IN ROOMS) (DESC "Paste Corner") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-THREAD-ARCH)  (EAST TO BT-NARROW-PRESS)  (SOUTH TO BT-MAP-DARN)
 (LDESC "The paste stone holds a faint print of an open hand. North leads to Thread Arch. East leads to Narrow Press. South leads to Map Darn.")>

<OBJECT BT-PASTE-STONE (IN BT-PASTE-CORNER) (DESC "paste stone") (SYNONYM STONE) (ADJECTIVE PASTE)
 (FLAGS NDESCBIT) (ACTION BT-PASTE-STONE-F)>

<ROOM BT-NARROW-PRESS (IN ROOMS) (DESC "Narrow Press") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-PASTE-CORNER)  (SOUTH TO BT-DARNING-BAY)
 (LDESC "A repair press has a handle long enough to reach from either side of the bench. West leads to Paste Corner. South leads to Darning Bay.")>

<OBJECT BT-REPAIR-PRESS (IN BT-NARROW-PRESS) (DESC "repair press") (SYNONYM PRESS) (ADJECTIVE REPAIR)
 (FLAGS NDESCBIT) (ACTION BT-REPAIR-PRESS-F)>

<ROOM BT-DARNING-BAY (IN ROOMS) (DESC "Darning Bay") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-NARROW-PRESS)  (WEST TO BT-MAP-DARN)
 (LDESC "The mending comb is wedged near the edge where both hands can reach it. North leads to Narrow Press. West leads to Map Darn.")>

<OBJECT BT-MENDING-COMB (IN BT-DARNING-BAY) (DESC "mending comb") (SYNONYM COMB) (ADJECTIVE MENDING)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 12) (ACTION BT-MENDING-COMB-F)>

<ROOM BT-MAP-DARN (IN ROOMS) (DESC "Map Darn") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-DARNING-BAY)  (NORTH TO BT-PASTE-CORNER)  (WEST TO BT-YARN-TURN)
 (LDESC "The street sampler is mounted sideways, with the unfinished edge pointing down. East leads to Darning Bay. North leads to Paste Corner. West leads to Yarn Turn.")>

<OBJECT BT-STREET-SAMPLER (IN BT-MAP-DARN) (DESC "street sampler") (SYNONYM SAMPLER) (ADJECTIVE STREET)
 (FLAGS NDESCBIT READBIT) (ACTION BT-STREET-SAMPLER-F)>

<ROOM BT-YARN-TURN (IN ROOMS) (DESC "Yarn Turn") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-MAP-DARN)  (NORTH TO BT-MENDERS-SEAT)  (WEST TO BT-CABINET-LEDGE)
 (LDESC "A loose bobbin has a flat side made by resting too long in one spot. East leads to Map Darn. North leads to Menders' Seat. West leads to Cabinet Ledge.")>

<OBJECT BT-LOOSE-BOBBIN (IN BT-YARN-TURN) (DESC "loose bobbin") (SYNONYM BOBBIN) (ADJECTIVE LOOSE)
 (FLAGS NDESCBIT) (ACTION BT-LOOSE-BOBBIN-F)>

<ROOM BT-MENDERS-SEAT (IN ROOMS) (DESC "Menders' Seat") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BT-YARN-TURN)  (WEST TO BT-LAST-SEAM)  (NORTH TO BT-RAG-TABLE)
 (LDESC "A two-hand cushion is made to tip inward just enough to catch a dropped needle. South leads to Yarn Turn. West leads to Last Seam. North leads to Rag Table.")>

<OBJECT BT-TWO-HAND-CUSHION (IN BT-MENDERS-SEAT) (DESC "two-hand cushion") (SYNONYM CUSHION) (ADJECTIVE TWO-HAND)
 (FLAGS NDESCBIT) (ACTION BT-TWO-HAND-CUSHION-F)>

<ROOM BT-LAST-SEAM (IN ROOMS) (DESC "Last Seam") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-MENDERS-SEAT)  (SOUTH TO BT-CABINET-LEDGE)
 (LDESC "An empty binding has been laid flat at the last bench rather than put away. East leads to Menders' Seat. South leads to Cabinet Ledge.")>

<OBJECT BT-EMPTY-BINDING (IN BT-LAST-SEAM) (DESC "empty binding") (SYNONYM BINDING) (ADJECTIVE EMPTY)
 (FLAGS NDESCBIT DOORBIT) (ACTION BT-EMPTY-BINDING-F)>

<ROOM BT-CABINET-LEDGE (IN ROOMS) (DESC "Cabinet Ledge") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-LAST-SEAM)  (EAST TO BT-YARN-TURN)  (UP TO BT-LAST-LEDGE IF BT-MEND-DONE ELSE "The binding seam must be mended before visitors can use the hatch.")
 (LDESC "A repair tally has a pencil tied low enough to use without climbing. North leads to Last Seam. East leads to Yarn Turn. A service way up leads toward Last Ledge, though it may not be open.")>

<OBJECT BT-REPAIR-TALLY (IN BT-CABINET-LEDGE) (DESC "repair tally") (SYNONYM TALLY) (ADJECTIVE REPAIR)
 (FLAGS NDESCBIT READBIT) (ACTION BT-REPAIR-TALLY-F)>


;"Roof and night reading."


<ROOM BT-MOON-TURN (IN ROOMS) (DESC "Moon Turn") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BT-ROOF-SHELTER)  (WEST TO TERRACE)
 (LDESC "The moon hook protrudes from the bright side of the bend, well above the handrail. South leads to Roof Shelter. West leads to Reading Terrace.")>

<OBJECT BT-MOON-HOOK (IN BT-MOON-TURN) (DESC "moon hook") (SYNONYM HOOK) (ADJECTIVE MOON)
 (FLAGS NDESCBIT) (ACTION BT-MOON-HOOK-F)>

<ROOM BT-ROOF-SHELTER (IN ROOMS) (DESC "Roof Shelter") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-MOON-TURN)  (EAST TO BT-HIGH-VENT)  (SOUTH TO BT-PARAPET-CORNER)
 (LDESC "A lamp hood is angled down over a box which no longer has a lamp in it. North leads to Moon Turn. East leads to High Vent. South leads to Parapet Corner.")>

<OBJECT BT-LAMP-HOOD (IN BT-ROOF-SHELTER) (DESC "lamp hood") (SYNONYM HOOD) (ADJECTIVE LAMP)
 (FLAGS NDESCBIT DOORBIT) (ACTION BT-LAMP-HOOD-F)>

<ROOM BT-HIGH-VENT (IN ROOMS) (DESC "High Vent") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-ROOF-SHELTER)  (EAST TO BT-DUSK-WATCH)
 (LDESC "The sash weight vibrates against its tube whenever the roof breathes out. West leads to Roof Shelter. East leads to Dusk Watch.")>

<OBJECT BT-SASH-WEIGHT (IN BT-HIGH-VENT) (DESC "sash weight") (SYNONYM WEIGHT) (ADJECTIVE SASH)
 (FLAGS NDESCBIT) (ACTION BT-SASH-WEIGHT-F)>

<ROOM BT-DUSK-WATCH (IN ROOMS) (DESC "Dusk Watch") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-HIGH-VENT)  (SOUTH TO BT-BELL-WALK)
 (LDESC "A watchman's pad lies open on the left-hand foothold. West leads to High Vent. South leads to Bell Walk.")>

<OBJECT BT-WATCHMANS-PAD (IN BT-DUSK-WATCH) (DESC "watchman's pad") (SYNONYM PAD) (ADJECTIVE WATCHMANS WATCHMAN)
 (FLAGS NDESCBIT READBIT) (ACTION BT-WATCHMANS-PAD-F)>

<ROOM BT-BELL-WALK (IN ROOMS) (DESC "Bell Walk") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-DUSK-WATCH)  (WEST TO BT-GUARD-COT)  (SOUTH TO BT-STORY-WALL)
 (LDESC "The louver bell has a dull patch where a hand can stop the ringing before it becomes too loud. North leads to Dusk Watch. West leads to Guard Cot. South leads to Story Wall.")>

<OBJECT BT-LOUVER-BELL (IN BT-BELL-WALK) (DESC "louver bell") (SYNONYM BELL) (ADJECTIVE LOUVER)
 (FLAGS NDESCBIT) (ACTION BT-LOUVER-BELL-F)>

<ROOM BT-GUARD-COT (IN ROOMS) (DESC "Guard Cot") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-BELL-WALK)  (WEST TO BT-PARAPET-CORNER)
 (LDESC "The bell guard is a lid padded with thick felt, set against the ringing edge. East leads to Bell Walk. West leads to Parapet Corner.")>

<OBJECT BT-BELL-GUARD (IN BT-GUARD-COT) (DESC "bell guard") (SYNONYM GUARD) (ADJECTIVE BELL)
 (FLAGS NDESCBIT) (ACTION BT-BELL-GUARD-F)>

<ROOM BT-PARAPET-CORNER (IN ROOMS) (DESC "Parapet Corner") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-GUARD-COT)  (NORTH TO BT-ROOF-SHELTER)  (SOUTH TO BT-WHOLE-SKY-COURT)
 (LDESC "At the corner the night rail bends inward toward the smaller hands that would need it. East leads to Guard Cot. North leads to Roof Shelter. South leads to Whole-Sky Court.")>

<OBJECT BT-NIGHT-RAIL (IN BT-PARAPET-CORNER) (DESC "night rail") (SYNONYM RAIL) (ADJECTIVE NIGHT)
 (FLAGS NDESCBIT) (ACTION BT-NIGHT-RAIL-F)>

<ROOM BT-WHOLE-SKY-COURT (IN ROOMS) (DESC "Whole-Sky Court") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-PARAPET-CORNER)  (EAST TO BT-STAR-SHELF)
 (LDESC "The sky shutter is hinged above an opening in the coping. North leads to Parapet Corner. East leads to Star Shelf.")>

<OBJECT BT-SKY-SHUTTER (IN BT-WHOLE-SKY-COURT) (DESC "sky shutter") (SYNONYM SHUTTER) (ADJECTIVE SKY)
 (FLAGS NDESCBIT DOORBIT) (ACTION BT-SKY-SHUTTER-F)>

<ROOM BT-STAR-SHELF (IN ROOMS) (DESC "Star Shelf") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-WHOLE-SKY-COURT)  (EAST TO BT-STORY-WALL)
 (LDESC "A clear slate catches scratches only at an angle. West leads to Whole-Sky Court. East leads to Story Wall.")>

<OBJECT BT-CLEAR-SLATE (IN BT-STAR-SHELF) (DESC "clear slate") (SYNONYM SLATE) (ADJECTIVE CLEAR)
 (FLAGS NDESCBIT) (ACTION BT-CLEAR-SLATE-F)>

<ROOM BT-STORY-WALL (IN ROOMS) (DESC "Story Wall") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-STAR-SHELF)  (NORTH TO BT-BELL-WALK)  (SOUTH TO BT-LAST-LEDGE)
 (DOWN TO BT-PAPER-CUT)
 (LDESC "The wall mirror is hinged so somebody in a lower window can see what the roof reader sees. West leads to Star Shelf. North leads to Bell Walk. South leads to Last Ledge. Three little steps go down to Paper-Cut Landing.")>

<OBJECT BT-WALL-MIRROR (IN BT-STORY-WALL) (DESC "wall mirror") (SYNONYM MIRROR) (ADJECTIVE WALL)
 (FLAGS NDESCBIT TURNBIT) (ACTION BT-WALL-MIRROR-F)>

<ROOM BT-LAST-LEDGE (IN ROOMS) (DESC "Last Ledge") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-STORY-WALL)  (EAST TO BT-BOOK-BRIDGE)
 (DOWN TO BT-CABINET-LEDGE IF BT-MEND-DONE ELSE "The binding seam must be mended before visitors can use the hatch.")
 (LDESC "The night list ends at the fold of the last page, where a new line could still fit. North leads to Story Wall. A service way down leads toward Cabinet Ledge, though it may not be open. A little book bridge runs east.")>

<OBJECT BT-NIGHT-LIST (IN BT-LAST-LEDGE) (DESC "night list") (SYNONYM LIST) (ADJECTIVE NIGHT)
 (FLAGS NDESCBIT READBIT) (ACTION BT-NIGHT-LIST-F)>

;"A signal for keeping a page open across the alley."

<ROOM BT-PAPER-CUT (IN ROOMS) (DESC "Paper-Cut Landing") (FLAGS RLANDBIT ONBIT)
 (UP TO BT-STORY-WALL) (EAST TO BT-LOAN-WINDOW)
 (LDESC "Two wooden drying pegs hang as low as your nose. Paper cuts catch in their teeth, mistakes somebody thought too nice to throw away. The steps lead up to Story Wall; the low loan window is east.")>

<OBJECT BT-DRYING-PEGS (IN BT-PAPER-CUT) (DESC "drying pegs")
 (SYNONYM PEGS CLIPS) (ADJECTIVE WOODEN DRYING) (FLAGS NDESCBIT PLURALBIT) (ACTION BT-DRYING-PEGS-F)>

<OBJECT BT-WAIT-MASK (IN BT-PAPER-CUT) (DESC "two-moon stencil")
 (SYNONYM STENCIL MASK CARD) (ADJECTIVE TWO-MOON PAPER TWO MOON)
 (FLAGS TAKEBIT READBIT) (FDESC "A stiff card with two crescent holes sits on the step.")
 (ACTION BT-WAIT-MASK-F)>

<ROOM BT-LOAN-WINDOW (IN ROOMS) (DESC "Low Loan Window") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-PAPER-CUT) (SOUTH TO BT-BOOK-BRIDGE)
 (ACTION BT-LOAN-WINDOW-F)>

<OBJECT BT-LOW-PANE (IN BT-LOAN-WINDOW) (DESC "low pane")
 (SYNONYM PANE WINDOW) (ADJECTIVE LOW) (FLAGS NDESCBIT) (ACTION BT-LOW-PANE-F)>

<OBJECT BT-LOW-BLIND (IN BT-LOAN-WINDOW) (DESC "green blind")
 (SYNONYM BLIND SHADE) (ADJECTIVE GREEN) (FLAGS NDESCBIT DOORBIT) (ACTION BT-LOW-BLIND-F)>

<OBJECT BT-MASK-SLOT (IN BT-LOAN-WINDOW) (DESC "window slot")
 (SYNONYM SLOT FRAME GROOVE) (ADJECTIVE WINDOW LITTLE)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION BT-MASK-SLOT-F)>

<ROOM BT-BOOK-BRIDGE (IN ROOMS) (DESC "Little Book Bridge") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-LOAN-WINDOW) (WEST TO BT-LAST-LEDGE)
 (LDESC "The bridge is just wide enough for two people to pass, if neither insists on the middle. Across the alley a line runs from one window to another. A return basket hangs on its low end. The way is north to the Low Loan Window and west to Last Ledge.")>

<OBJECT BT-RETURN-BASKET (IN BT-BOOK-BRIDGE) (DESC "return basket")
 (SYNONYM BASKET WIRE) (ADJECTIVE RETURN WICKER)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION BT-RETURN-BASKET-F)>

<OBJECT BT-LOW-REPLY (IN BT-RETURN-BASKET) (DESC "little reply slip")
 (SYNONYM SLIP REPLY NOTE) (ADJECTIVE LITTLE REPLY PENCIL)
 (FLAGS TAKEBIT READBIT INVISIBLE) (ACTION BT-LOW-REPLY-F)>

;"The old fittings passage joins the appeals bench to the bakery stairs."

<ROOM BT-FITTING-DOOR (IN ROOMS) (DESC "Ticket Step") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-APPEALS-SEAT) (EAST TO BT-LAST-FITTING) (SOUTH TO BT-GLUE-SHELF)
 (LDESC "One half of the step is worn through the paint: people waited on the same side unless someone made room. To the east is the fitting bench. The glue shelf is south and the appeals seat is back to the north.")>

<OBJECT BT-FITTING-SLATE (IN BT-FITTING-DOOR) (DESC "appointment slate")
 (SYNONYM SLATE APPOINTMENT) (ADJECTIVE APPOINTMENT CHALK)
 (FLAGS NDESCBIT READBIT) (ACTION BT-FITTING-SLATE-F)>

<ROOM BT-LAST-FITTING (IN ROOMS) (DESC "Last Fitting") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-FITTING-DOOR) (EAST TO BT-AWL-TURN) (SOUTH TO BT-QUIET-END)
 (ACTION BT-LAST-FITTING-F)>

<OBJECT BT-FIT-BENCH (IN BT-LAST-FITTING) (DESC "fitting bench")
 (SYNONYM BENCH SEAT) (ADJECTIVE FITTING LONG SHORT WOODEN)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 5)
 (ACTION BT-FIT-BENCH-F)>

<OBJECT BT-FIT-FOOT (IN BT-LAST-FITTING) (DESC "short bench leg")
 (SYNONYM LEG FOOT) (ADJECTIVE SHORT BENCH)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 3) (ACTION BT-FIT-FOOT-F)>

<OBJECT BT-EDDA (IN BT-LAST-FITTING) (DESC "Edda")
 (SYNONYM EDDA COBBLER REPAIRER) (ADJECTIVE PATIENT)
 (FLAGS NDESCBIT ACTORBIT OPENBIT) (ACTION BT-EDDA-F)>

<OBJECT BT-RED-BOOT (IN BT-FIT-BENCH) (DESC "red boot")
 (SYNONYM BOOT SHOE) (ADJECTIVE RED CHILD'S SMALL)
 (FLAGS NDESCBIT) (ACTION BT-RED-BOOT-F)>

<ROOM BT-GLUE-SHELF (IN ROOMS) (DESC "Glue Shelf") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-FITTING-DOOR) (EAST TO BT-QUIET-END)
 (LDESC "A glue pot stands on a saucer cut from the bottom of a broken cup. There are no drops on the saucer. Someone knows exactly how much to use, and still left it there just in case. The step is north; the quiet end of the passage is east.")>

<OBJECT BT-FIT-GLUE (IN BT-GLUE-SHELF) (DESC "glue pot")
 (SYNONYM GLUE POT SAUCER) (ADJECTIVE GLUE)
 (FLAGS NDESCBIT) (ACTION BT-FIT-GLUE-F)>

<ROOM BT-QUIET-END (IN ROOMS) (DESC "Quiet End") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-LAST-FITTING) (WEST TO BT-GLUE-SHELF) (EAST TO BT-BRUSH-RAIL)
 (LDESC "A square of old felt hangs across the wall below an open transom. It takes the clack out of a working day without stopping the little ordinary sounds. The fitting bench is north, the glue shelf west, and the brush rail east.")>

<OBJECT BT-FIT-FELT (IN BT-QUIET-END) (DESC "felt curtain")
 (SYNONYM FELT CURTAIN) (ADJECTIVE OLD FELT)
 (FLAGS NDESCBIT) (ACTION BT-FIT-FELT-F)>

<ROOM BT-BRUSH-RAIL (IN ROOMS) (DESC "Brush Rail") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-QUIET-END) (NORTH TO BT-AWL-TURN)
 (LDESC "The boot brush is screwed to a plank so even somebody holding a bag can use it with one foot. Its bristles are worn to a stripe. The quiet end is west; the passage turns north around the awl stand.")>

<OBJECT BT-FIT-BRUSH (IN BT-BRUSH-RAIL) (DESC "boot brush")
 (SYNONYM BRUSH BRISTLES) (ADJECTIVE BOOT)
 (FLAGS NDESCBIT) (ACTION BT-FIT-BRUSH-F)>

<ROOM BT-AWL-TURN (IN ROOMS) (DESC "Awl Turn") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-LAST-FITTING) (EAST TO BT-EMBER-SHELF) (SOUTH TO BT-BRUSH-RAIL)
 (ACTION BT-AWL-TURN-F)>

<OBJECT BT-FIT-AWL-STAND (IN BT-AWL-TURN) (DESC "awl stand")
 (SYNONYM STAND AWL) (ADJECTIVE AWL WOODEN)
 (FLAGS NDESCBIT) (ACTION BT-FIT-AWL-STAND-F)>
