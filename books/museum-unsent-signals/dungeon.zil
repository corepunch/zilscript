<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT LAND>

<ROOM ADMISSIONS (SOUTH TO MS-NIGHT-ENTRANCE) (UP TO MS-REGISTER-LANDING) (IN ROOMS) (GLOBAL RELAY) (DESC "Admissions") (FLAGS RLANDBIT ONBIT)
 (EAST TO DEAD-LETTERS) (WEST TO QUIET-HALL) (NORTH TO SIGNAL-BOOTH)
 (LDESC "You're in the admissions lobby. Only one light is still on, above the ticket counter and a brass plaque. Beneath the hum of the relay, you can hear each of your own steps on the tiles. The Dead Letters gallery lies east, the Quiet Hall west, and the signal booth north. Up leads to Register Landing. South leads to Night Entrance.")>
<ROOM DEAD-LETTERS (NORTH TO MS-WORKERS-GATE) (EAST TO MS-ACCESSION-WALK) (IN ROOMS) (GLOBAL RELAY) (DESC "Dead Letters") (FLAGS RLANDBIT ONBIT)
 (WEST TO ADMISSIONS)
 (LDESC "You're in the Dead Letters gallery. The glass cases run down both walls. At first the dark glass shows you only your own reflection; the inspection lens on its stand was put there for a closer look. The door back to admissions is west. East leads to Accession Walk. North leads to Worker's Gate.")>
<ROOM QUIET-HALL (WEST TO MS-NIGHT-STAIR) (NORTH TO MS-DOME-FOOT) (IN ROOMS) (GLOBAL RELAY) (DESC "Quiet Hall") (FLAGS RLANDBIT ONBIT)
 (EAST TO ADMISSIONS) (DOWN TO MS-GRILLE-LANDING)
 (LDESC "This is the Quiet Hall, the one room in the museum built for listening to nothing. The thick carpet stops your footsteps so suddenly that you hear the sleeve of your coat brush your wrist. A straight wooden bench faces the far wall, where an old service diagram shows how the relay used to work. Admissions is back to the east. North leads to Dome Foot. West leads to Night Stair. A low stair goes down to the transfer grille.")>
<ROOM SIGNAL-BOOTH (IN ROOMS) (GLOBAL RELAY) (DESC "Signal Booth") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO ADMISSIONS)
 (LDESC "You are in the signal booth, a small glass room at the heart of the relay. The relay hums under your feet. The glass is warm enough to lean your forehead against. Set into the desk is a shallow reading basin for playing spools, with a round audition stud beside it. Below them are two sending keys: the return key on the left and the memorial key on the right, with a little address indicator above them. The corridor leads back south to admissions.")>

<OBJECT MUSEUM-PLAQUE (IN ADMISSIONS) (DESC "plaque") (SYNONYM PLAQUE NOTE STRIP PAPER LETTERS RULE) (ADJECTIVE MUSEUM BRASS RAISED CARETAKER)
 (FLAGS NDESCBIT) (ACTION MUSEUM-PLAQUE-F)>

<OBJECT RETURN-LENS (IN DEAD-LETTERS) (DESC "inspection lens") (SYNONYM LENS COLLAR RIM SCRATCHES) (ADJECTIVE INSPECTION BRASS ROUND FINE)
 (FLAGS NDESCBIT) (ACTION RETURN-LENS-F)>

<OBJECT MESSAGE-SPOOL (IN DEAD-LETTERS) (DESC "wooden spool") (SYNONYM SPOOL TAG REEL TAPE CUTS CUT MARKS MARK EDGE) (ADJECTIVE WOODEN PAPER RECORDING)
 (FLAGS TAKEBIT) (FDESC "One wooden spool has been taken out of its case and left beside the lens, with a paper tag tied to it.")
 (LDESC "The wooden spool is here.") (ACTION MESSAGE-SPOOL-F)>

<OBJECT HALL-BENCH (IN QUIET-HALL) (DESC "bench") (SYNONYM BENCH SEAT HOLLOWS) (ADJECTIVE HALL STRAIGHT PLAIN SHALLOW WOODEN)
 (FLAGS NDESCBIT) (ACTION HALL-BENCH-F)>

<OBJECT SERVICE-DIAGRAM (IN QUIET-HALL) (DESC "service diagram") (SYNONYM DIAGRAM LINES LINE WEB) (ADJECTIVE SERVICE THICK THIN)
 (FLAGS NDESCBIT) (ACTION SERVICE-DIAGRAM-F)>

<OBJECT READING-BASIN (IN SIGNAL-BOOTH) (DESC "reading basin") (SYNONYM BASIN SPOOLS) (ADJECTIVE READING)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (CAPACITY 15) (ACTION READING-BASIN-F)>

<OBJECT AUDITION-STUD (IN SIGNAL-BOOTH) (DESC "audition stud") (SYNONYM STUD BUTTON SPEAKER) (ADJECTIVE AUDITION ROUND BRASS)
 (FLAGS NDESCBIT) (ACTION AUDITION-STUD-F)>

<OBJECT RETURN-KEY (IN SIGNAL-BOOTH) (DESC "return key") (SYNONYM KEY) (ADJECTIVE RETURN LEFT)
 (FLAGS NDESCBIT) (ACTION RETURN-KEY-F)>

<OBJECT MEMORIAL-KEY (IN SIGNAL-BOOTH) (DESC "memorial key") (SYNONYM KEY) (ADJECTIVE MEMORIAL RIGHT)
 (FLAGS NDESCBIT) (ACTION MEMORIAL-KEY-F)>

<OBJECT TICKET-COUNTER (IN ADMISSIONS) (DESC "ticket counter") (SYNONYM COUNTER TICKETS TICKET STACK TILL STAMP INK VARNISH) (ADJECTIVE TICKET WOODEN TOP)
 (FLAGS NDESCBIT READBIT) (ACTION TICKET-COUNTER-F)>

<OBJECT GLASS-CASES (IN DEAD-LETTERS) (DESC "glass cases") (SYNONYM CASES CASE EXHIBITS MESSAGES MESSAGE GLASS CARD CARDS CYLINDER RECORDINGS) (ADJECTIVE GLASS WAX CATALOGUE EMPTY)
 (FLAGS NDESCBIT PLURALBIT) (ACTION GLASS-CASES-F)>

<OBJECT RELAY (IN LOCAL-GLOBALS) (DESC "relay") (SYNONYM RELAY HUM DOME CABLES CABLE WIRES) (ADJECTIVE OLD)
 (FLAGS NDESCBIT) (ACTION RELAY-F)>

<OBJECT LOBBY (IN ADMISSIONS) (DESC "lobby") (SYNONYM LOBBY ADMISSIONS LIGHTS DOORWAY CORRIDOR MUSEUM FLOOR DOOR) (ADJECTIVE ADMISSIONS SHORT)
 (FLAGS NDESCBIT) (ACTION LOBBY-F)>

<OBJECT GALLERY (IN DEAD-LETTERS) (DESC "gallery") (SYNONYM GALLERY ROOM DOORWAY LETTERS FLOOR) (ADJECTIVE DEAD DIM LONG)
 (FLAGS NDESCBIT) (ACTION GALLERY-F)>

<OBJECT QUIET-ROOM (IN QUIET-HALL) (DESC "quiet hall") (SYNONYM HALL ROOM CARPET WALL HUSH FOOTSTEPS) (ADJECTIVE QUIET THICK FAR)
 (FLAGS NDESCBIT) (ACTION QUIET-ROOM-F)>

<OBJECT BOOTH (IN SIGNAL-BOOTH) (DESC "signal booth") (SYNONYM BOOTH ROOM GLASS DESK CORRIDOR KEYS) (ADJECTIVE SIGNAL SMALL SENDING)
 (FLAGS NDESCBIT) (ACTION BOOTH-F)>

<OBJECT ADDRESS-INDICATOR (IN SIGNAL-BOOTH) (DESC "address indicator") (SYNONYM INDICATOR COUNTER DISPLAY) (ADJECTIVE ADDRESS SMALL)
 (FLAGS NDESCBIT) (ACTION ADDRESS-INDICATOR-F)>

;"Return registry."


<ROOM MS-REGISTER-LANDING (IN ROOMS) (DESC "Register Landing") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-INSPECTORS-BENCH)  (SOUTH TO MS-SEAL-BOOTH)  (DOWN TO ADMISSIONS)
 (LDESC "The register rack is almost empty, with one weight still bearing down on it. East leads to Inspector's Bench. South leads to Seal Booth. Down leads to Admissions.")>

<OBJECT MS-REGISTER-RACK (IN MS-REGISTER-LANDING) (DESC "register rack") (SYNONYM RACK) (ADJECTIVE REGISTER)
 (FLAGS NDESCBIT) (ACTION MS-REGISTER-RACK-F)>

<ROOM MS-INSPECTORS-BENCH (IN ROOMS) (DESC "Inspector's Bench") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-REGISTER-LANDING)  (EAST TO MS-REGISTRY-CAGE)  (SOUTH TO MS-LEAD-LOCKER)
 (LDESC "There is exactly one dummy seal on the bench, conspicuously larger than any real one. West leads to Register Landing. East leads to Registry Cage. South leads to Lead Locker.")>

<OBJECT MS-DUMMY-SEAL (IN MS-INSPECTORS-BENCH) (DESC "dummy seal") (SYNONYM SEAL) (ADJECTIVE DUMMY)
 (FLAGS NDESCBIT) (ACTION MS-DUMMY-SEAL-F)>

<ROOM MS-REGISTRY-CAGE (IN ROOMS) (DESC "Registry Cage") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-INSPECTORS-BENCH)  (EAST TO MS-WINDING-GALLERY)  (SOUTH TO MS-CIRCUIT-BAY)
 (LDESC "A hinged grille has been left between you and a drawing of the old address cabinets. West leads to Inspector's Bench. East leads to Winding Gallery. South leads to Circuit Bay.")>

<OBJECT MS-HINGED-GRILLE (IN MS-REGISTRY-CAGE) (DESC "hinged grille") (SYNONYM GRILLE) (ADJECTIVE HINGED)
 (FLAGS NDESCBIT DOORBIT) (ACTION MS-HINGED-GRILLE-F)>

<ROOM MS-WINDING-GALLERY (IN ROOMS) (DESC "Winding Gallery") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-REGISTRY-CAGE)  (SOUTH TO MS-COMPARISON-CELL)
 (LDESC "The drum brake stands beside a barrel with a pale circle worked into its side. West leads to Registry Cage. South leads to Comparison Cell.")>

<OBJECT MS-DRUM-BRAKE (IN MS-WINDING-GALLERY) (DESC "drum brake") (SYNONYM BRAKE) (ADJECTIVE DRUM)
 (FLAGS NDESCBIT) (ACTION MS-DRUM-BRAKE-F)>

<ROOM MS-SEAL-BOOTH (IN ROOMS) (DESC "Seal Booth") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-REGISTER-LANDING)  (EAST TO MS-LEAD-LOCKER)  (SOUTH TO MS-CORK-CORRIDOR)
 (LDESC "A wax slip catches above the old seal slot, as if somebody tried to decide whether to push it in. North leads to Register Landing. East leads to Lead Locker. South leads to Cork Corridor.")>

<OBJECT MS-WAX-SLIP (IN MS-SEAL-BOOTH) (DESC "wax slip") (SYNONYM SLIP) (ADJECTIVE WAX)
 (FLAGS NDESCBIT READBIT) (ACTION MS-WAX-SLIP-F)>

<ROOM MS-LEAD-LOCKER (IN ROOMS) (DESC "Lead Locker") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-INSPECTORS-BENCH)  (WEST TO MS-SEAL-BOOTH)  (EAST TO MS-CIRCUIT-BAY)  (SOUTH TO MS-TONE-FOLD)
 (ACTION MS-LEAD-LOCKER-F)>

<OBJECT MS-PRACTICE-LEAD (IN MS-LEAD-LOCKER) (DESC "practice lead") (SYNONYM LEAD) (ADJECTIVE PRACTICE)
 (FLAGS NDESCBIT TAKEBIT) (INTERACTIONS "PUT:MS-RETURN-SOCKET") (ACTION MS-PRACTICE-LEAD-F)>

<ROOM MS-CIRCUIT-BAY (IN ROOMS) (DESC "Circuit Bay") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-REGISTRY-CAGE)  (WEST TO MS-LEAD-LOCKER)  (EAST TO MS-COMPARISON-CELL)  (SOUTH TO MS-CLERKS-BALCONY)
 (LDESC "The return socket is mounted in an isolated demonstration cabinet. North leads to Registry Cage. West leads to Lead Locker. East leads to Comparison Cell. South leads to Clerk's Balcony.")>

<OBJECT MS-RETURN-SOCKET (IN MS-CIRCUIT-BAY) (DESC "return socket") (SYNONYM SOCKET) (ADJECTIVE RETURN)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 12) (ACTION MS-RETURN-SOCKET-F)>

<ROOM MS-COMPARISON-CELL (IN ROOMS) (DESC "Comparison Cell") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-WINDING-GALLERY)  (WEST TO MS-CIRCUIT-BAY)
 (LDESC "The parity glass pivots from a brass edge fastened high enough not to cast a shadow over the rail. North leads to Winding Gallery. West leads to Circuit Bay.")>

<OBJECT MS-PARITY-GLASS (IN MS-COMPARISON-CELL) (DESC "parity glass") (SYNONYM GLASS) (ADJECTIVE PARITY)
 (FLAGS NDESCBIT TURNBIT) (ACTION MS-PARITY-GLASS-F)>

<ROOM MS-CORK-CORRIDOR (IN ROOMS) (DESC "Cork Corridor") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-SEAL-BOOTH)  (EAST TO MS-TONE-FOLD) (UP TO MS-FELT-CATCH)
 (LDESC "A cork panel swallows your footsteps but not the little vibration near the threshold. North leads to Seal Booth. East leads to Tone Fold. A narrow stair climbs to the Felt Catch.")>

<OBJECT MS-CORK-PANEL (IN MS-CORK-CORRIDOR) (DESC "cork panel") (SYNONYM PANEL) (ADJECTIVE CORK)
 (FLAGS NDESCBIT) (ACTION MS-CORK-PANEL-F)>

<ROOM MS-TONE-FOLD (IN ROOMS) (DESC "Tone Fold") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-LEAD-LOCKER)  (WEST TO MS-CORK-CORRIDOR)  (EAST TO MS-CLERKS-BALCONY)
 (LDESC "The verification bell is flattened on one side, where a failed experiment once dropped it. North leads to Lead Locker. West leads to Cork Corridor. East leads to Clerk's Balcony.")>

<OBJECT MS-VERIFICATION-BELL (IN MS-TONE-FOLD) (DESC "verification bell") (SYNONYM BELL) (ADJECTIVE VERIFICATION)
 (FLAGS NDESCBIT) (ACTION MS-VERIFICATION-BELL-F)>

<ROOM MS-CLERKS-BALCONY (IN ROOMS) (DESC "Clerk's Balcony") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-CIRCUIT-BAY)  (WEST TO MS-TONE-FOLD)  (UP TO MS-GREY-STAIRS IF MS-RETURN-DONE ELSE "The registry shortcut opens when the verification bell confirms the test loop.")
 (LDESC "An empty inscriber looks down toward the registry over the edge of the balcony. North leads to Circuit Bay. West leads to Tone Fold. A service way up leads toward Grey Stairs, though it may not be open.")>

<OBJECT MS-EMPTY-INSCRIBER (IN MS-CLERKS-BALCONY) (DESC "empty inscriber") (SYNONYM INSCRIBER) (ADJECTIVE EMPTY)
 (FLAGS NDESCBIT) (ACTION MS-EMPTY-INSCRIBER-F)>


;"Conservation stores."


<ROOM MS-ACCESSION-WALK (IN ROOMS) (DESC "Accession Walk") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-PACKING-BENCH)  (SOUTH TO MS-LACQUER-ROOM)  (WEST TO DEAD-LETTERS) (NORTH TO MS-RECEIVING-TABLE)
 (LDESC "A transfer wrapper sits neatly folded, with the town's newest museum stamp on its oldest crease. East leads to Packing Bench. South leads to Lacquer Room. West leads to Dead Letters. North, a hand-painted RETURN sign points to the Receiving Table.")>

<OBJECT MS-TRANSFER-WRAPPER (IN MS-ACCESSION-WALK) (DESC "transfer wrapper") (SYNONYM WRAPPER) (ADJECTIVE TRANSFER)
 (FLAGS NDESCBIT READBIT) (ACTION MS-TRANSFER-WRAPPER-F)>

<ROOM MS-PACKING-BENCH (IN ROOMS) (DESC "Packing Bench") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-ACCESSION-WALK)  (EAST TO MS-CABINET-OF-LISTS)  (SOUTH TO MS-LABEL-DRYER)
 (LDESC "The foam cradle does not fit anything the size of a human head. West leads to Accession Walk. East leads to Cabinet of Lists. South leads to Label Dryer.")>

<OBJECT MS-FOAM-CRADLE (IN MS-PACKING-BENCH) (DESC "foam cradle") (SYNONYM CRADLE) (ADJECTIVE FOAM)
 (FLAGS NDESCBIT) (ACTION MS-FOAM-CRADLE-F)>

<ROOM MS-LACQUER-ROOM (IN ROOMS) (DESC "Lacquer Room") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-ACCESSION-WALK)  (EAST TO MS-LABEL-DRYER)  (SOUTH TO MS-NUMBER-BED)
 (LDESC "A lacquer brush has been left resting over a tin, not touching the bottom. North leads to Accession Walk. East leads to Label Dryer. South leads to Number Bed.")>

<OBJECT MS-LACQUER-BRUSH (IN MS-LACQUER-ROOM) (DESC "lacquer brush") (SYNONYM BRUSH) (ADJECTIVE LACQUER)
 (FLAGS NDESCBIT) (ACTION MS-LACQUER-BRUSH-F)>

<ROOM MS-CABINET-OF-LISTS (IN ROOMS) (DESC "Cabinet of Lists") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-PACKING-BENCH)  (SOUTH TO MS-GLASS-CUPBOARD)
 (LDESC "The disposal list is clipped high enough to keep its blank bottom from flapping. West leads to Packing Bench. South leads to Glass Cupboard.")>

<OBJECT MS-DISPOSAL-LIST (IN MS-CABINET-OF-LISTS) (DESC "disposal list") (SYNONYM LIST) (ADJECTIVE DISPOSAL)
 (FLAGS NDESCBIT READBIT) (ACTION MS-DISPOSAL-LIST-F)>

<ROOM MS-LABEL-DRYER (IN ROOMS) (DESC "Label Dryer") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-PACKING-BENCH)  (WEST TO MS-LACQUER-ROOM)  (EAST TO MS-GLASS-CUPBOARD)  (SOUTH TO MS-MASK-BENCH)
 (LDESC "A peeling strip catches the light where it curls back from the dryer. North leads to Packing Bench. West leads to Lacquer Room. East leads to Glass Cupboard. South leads to Mask Bench.")>

<OBJECT MS-PEELING-STRIP (IN MS-LABEL-DRYER) (DESC "peeling strip") (SYNONYM STRIP) (ADJECTIVE PEELING)
 (FLAGS NDESCBIT) (ACTION MS-PEELING-STRIP-F)>

<ROOM MS-NUMBER-BED (IN ROOMS) (DESC "Number Bed") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-LACQUER-ROOM)  (EAST TO MS-MASK-BENCH)
 (LDESC "The impression tray has tiny rectangles sunk into it, like the negative of a row of houses. North leads to Lacquer Room. East leads to Mask Bench.")>

<OBJECT MS-IMPRESSION-TRAY (IN MS-NUMBER-BED) (DESC "impression tray") (SYNONYM TRAY) (ADJECTIVE IMPRESSION)
 (FLAGS NDESCBIT) (ACTION MS-IMPRESSION-TRAY-F)>

<ROOM MS-GLASS-CUPBOARD (IN ROOMS) (DESC "Glass Cupboard") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-CABINET-OF-LISTS)  (WEST TO MS-LABEL-DRYER)  (SOUTH TO MS-RED-STAMP-ROOM)  (EAST TO MS-COLD-STORE)
 (LDESC "A blank block in the cupboard is pale all the way down on both sides. North leads to Cabinet of Lists. West leads to Label Dryer. South leads to Red Stamp Room. East leads to Cold Store.")>

<OBJECT MS-BLANK-BLOCK (IN MS-GLASS-CUPBOARD) (DESC "blank block") (SYNONYM BLOCK) (ADJECTIVE BLANK)
 (FLAGS NDESCBIT) (ACTION MS-BLANK-BLOCK-F)>

<ROOM MS-MASK-BENCH (IN ROOMS) (DESC "Mask Bench") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-LABEL-DRYER)  (WEST TO MS-NUMBER-BED)  (EAST TO MS-RED-STAMP-ROOM)
 (LDESC "A mask frame holds another piece of empty cloth just clear of the paper under it. North leads to Label Dryer. West leads to Number Bed. East leads to Red Stamp Room.")>

<OBJECT MS-MASK-FRAME (IN MS-MASK-BENCH) (DESC "mask frame") (SYNONYM FRAME) (ADJECTIVE MASK)
 (FLAGS NDESCBIT) (ACTION MS-MASK-FRAME-F)>

<ROOM MS-RED-STAMP-ROOM (IN ROOMS) (DESC "Red Stamp Room") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-GLASS-CUPBOARD)  (WEST TO MS-MASK-BENCH)  (EAST TO MS-SHELVING-TURN)
 (LDESC "The expiry lever is raised over a small, unnumbered practice slip. North leads to Glass Cupboard. West leads to Mask Bench. East leads to Shelving Turn.")>

<OBJECT MS-EXPIRY-LEVER (IN MS-RED-STAMP-ROOM) (DESC "expiry lever") (SYNONYM LEVER) (ADJECTIVE EXPIRY)
 (FLAGS NDESCBIT) (ACTION MS-EXPIRY-LEVER-F)>

<ROOM MS-SHELVING-TURN (IN ROOMS) (DESC "Shelving Turn") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-RED-STAMP-ROOM)  (NORTH TO MS-COLD-STORE)
 (LDESC "A two-way shelf can be reached from a short opening at either end. West leads to Red Stamp Room. North leads to Cold Store.")>

<OBJECT MS-TWO-WAY-SHELF (IN MS-SHELVING-TURN) (DESC "two-way shelf") (SYNONYM SHELF) (ADJECTIVE TWO-WAY)
 (FLAGS NDESCBIT) (ACTION MS-TWO-WAY-SHELF-F)>

<ROOM MS-COLD-STORE (IN ROOMS) (DESC "Cold Store") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MS-SHELVING-TURN)  (WEST TO MS-GLASS-CUPBOARD)  (UP TO MS-OFF-DUTY-ROOM IF MS-STORE-DONE ELSE "The conservation hatch is closed until the practice slip is set aside.")
 (LDESC "The thermometer bulb projects from the wall far enough to protect the paper jacket beside it. South leads to Shelving Turn. West leads to Glass Cupboard. A service way up leads toward Off-duty Room, though it may not be open.")>

<OBJECT MS-THERMOMETER-BULB (IN MS-COLD-STORE) (DESC "thermometer bulb") (SYNONYM BULB) (ADJECTIVE THERMOMETER)
 (FLAGS NDESCBIT) (ACTION MS-THERMOMETER-BULB-F)>


;"Public sound."


<ROOM MS-DOME-FOOT (IN ROOMS) (DESC "Dome Foot") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-PUBLIC-STEPS)  (SOUTH TO QUIET-HALL)
 (LDESC "The speaker skirt surrounds a stone stair without taking any weight from it. East leads to Public Steps. South leads to Quiet Hall.")>

<OBJECT MS-SPEAKER-SKIRT (IN MS-DOME-FOOT) (DESC "speaker skirt") (SYNONYM SKIRT) (ADJECTIVE SPEAKER)
 (FLAGS NDESCBIT) (ACTION MS-SPEAKER-SKIRT-F)>

<ROOM MS-PUBLIC-STEPS (IN ROOMS) (DESC "Public Steps") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-DOME-FOOT)  (EAST TO MS-PILLAR-TURN)  (SOUTH TO MS-BLIND-HORN)
 (LDESC "A broadcast diagram runs sideways up the first few steps. West leads to Dome Foot. East leads to Pillar Turn. South leads to Blind Horn.")>

<OBJECT MS-BROADCAST-DIAGRAM (IN MS-PUBLIC-STEPS) (DESC "broadcast diagram") (SYNONYM DIAGRAM) (ADJECTIVE BROADCAST)
 (FLAGS NDESCBIT READBIT) (ACTION MS-BROADCAST-DIAGRAM-F)>

<ROOM MS-PILLAR-TURN (IN ROOMS) (DESC "Pillar Turn") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-PUBLIC-STEPS)  (EAST TO MS-SOUND-CAGE)
 (LDESC "The echo collar rotates loosely around a pillar that has learned to vibrate in sympathy. West leads to Public Steps. East leads to Sound Cage.")>

<OBJECT MS-ECHO-COLLAR (IN MS-PILLAR-TURN) (DESC "echo collar") (SYNONYM COLLAR) (ADJECTIVE ECHO)
 (FLAGS NDESCBIT TURNBIT) (ACTION MS-ECHO-COLLAR-F)>

<ROOM MS-SOUND-CAGE (IN ROOMS) (DESC "Sound Cage") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-PILLAR-TURN)  (SOUTH TO MS-SPEAKER-STORE)
 (LDESC "A dry reed hangs over a quiet cone. You can see the sliver move although it doesn't sound. West leads to Pillar Turn. South leads to Speaker Store.")>

<OBJECT MS-DRY-REED (IN MS-SOUND-CAGE) (DESC "dry reed") (SYNONYM REED) (ADJECTIVE DRY)
 (FLAGS NDESCBIT) (ACTION MS-DRY-REED-F)>

<ROOM MS-SPEAKER-STORE (IN ROOMS) (DESC "Speaker Store") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-SOUND-CAGE)  (WEST TO MS-WIRE-STAIR)
 (LDESC "A cloth speaker has been wrapped in a jacket sleeve cut off at the shoulder. North leads to Sound Cage. West leads to Wire Stair.")>

<OBJECT MS-CLOTH-SPEAKER (IN MS-SPEAKER-STORE) (DESC "cloth speaker") (SYNONYM SPEAKER) (ADJECTIVE CLOTH)
 (FLAGS NDESCBIT) (ACTION MS-CLOTH-SPEAKER-F)>

<ROOM MS-WIRE-STAIR (IN ROOMS) (DESC "Wire Stair") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-SPEAKER-STORE)  (WEST TO MS-BLIND-HORN)
 (LDESC "The feed switch sits in a box with space on both sides to approach it. East leads to Speaker Store. West leads to Blind Horn.")>

<OBJECT MS-FEED-SWITCH (IN MS-WIRE-STAIR) (DESC "feed switch") (SYNONYM SWITCH) (ADJECTIVE FEED)
 (FLAGS NDESCBIT) (ACTION MS-FEED-SWITCH-F)>

<ROOM MS-BLIND-HORN (IN ROOMS) (DESC "Blind Horn") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-WIRE-STAIR)  (NORTH TO MS-PUBLIC-STEPS)  (SOUTH TO MS-VISITOR-RAIL)
 (LDESC "The muted horn has its mouth turned into a soft wall. East leads to Wire Stair. North leads to Public Steps. South leads to Visitor Rail.")>

<OBJECT MS-MUTED-HORN (IN MS-BLIND-HORN) (DESC "muted horn") (SYNONYM HORN) (ADJECTIVE MUTED)
 (FLAGS NDESCBIT) (ACTION MS-MUTED-HORN-F)>

<ROOM MS-VISITOR-RAIL (IN ROOMS) (DESC "Visitor Rail") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-BLIND-HORN)  (WEST TO MS-TEST-GALLERY)  (SOUTH TO MS-FAR-DAIS)
 (LDESC "A thick strap connects a speaker shelf to the visitor rail well below shoulder level. North leads to Blind Horn. West leads to Test Gallery. South leads to Far Dais.")>

<OBJECT MS-THICK-STRAP (IN MS-VISITOR-RAIL) (DESC "thick strap") (SYNONYM STRAP) (ADJECTIVE THICK)
 (FLAGS NDESCBIT) (ACTION MS-THICK-STRAP-F)>

<ROOM MS-TEST-GALLERY (IN ROOMS) (DESC "Test Gallery") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-VISITOR-RAIL)  (SOUTH TO MS-DOME-SILL)
 (LDESC "The isolation stud is the only control on a broad panel of painted circles. East leads to Visitor Rail. South leads to Dome Sill.")>

<OBJECT MS-ISOLATION-STUD (IN MS-TEST-GALLERY) (DESC "isolation stud") (SYNONYM STUD) (ADJECTIVE ISOLATION)
 (FLAGS NDESCBIT) (ACTION MS-ISOLATION-STUD-F)>

<ROOM MS-DOME-SILL (IN ROOMS) (DESC "Dome Sill") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-TEST-GALLERY)  (EAST TO MS-FAR-DAIS)
 (LDESC "A silence counter has been set where the last curve of the dome drops out of sight. North leads to Test Gallery. East leads to Far Dais.")>

<OBJECT MS-SILENCE-COUNTER (IN MS-DOME-SILL) (DESC "silence counter") (SYNONYM COUNTER) (ADJECTIVE SILENCE)
 (FLAGS NDESCBIT READBIT) (ACTION MS-SILENCE-COUNTER-F)>

<ROOM MS-FAR-DAIS (IN ROOMS) (DESC "Far Dais") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-DOME-SILL)  (NORTH TO MS-VISITOR-RAIL)  (UP TO MS-SKY-COURT IF MS-DOME-DONE ELSE "The roof shortcut waits for a silent test in the Test Gallery.")
 (LDESC "A test scorecard sits clean and almost unreadably white on the dais. West leads to Dome Sill. North leads to Visitor Rail. A service way up leads toward Sky Court, though it may not be open.")>

<OBJECT MS-TEST-SCORECARD (IN MS-FAR-DAIS) (DESC "test scorecard") (SYNONYM SCORECARD) (ADJECTIVE TEST)
 (FLAGS NDESCBIT) (ACTION MS-TEST-SCORECARD-F)>


;"Makers' rooms."


<ROOM MS-WORKERS-GATE (IN ROOMS) (DESC "Worker's Gate") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-CUTTING-SHELF)  (WEST TO MS-TUNING-CORNER)  (SOUTH TO DEAD-LETTERS)
 (LDESC "An enamel badge hangs from a low catch with a marked place to hang it back. North leads to Cutting Shelf. West leads to Tuning Corner. South leads to Dead Letters.")>

<OBJECT MS-ENAMEL-BADGE (IN MS-WORKERS-GATE) (DESC "enamel badge") (SYNONYM BADGE) (ADJECTIVE ENAMEL)
 (FLAGS NDESCBIT READBIT) (ACTION MS-ENAMEL-BADGE-F)>

<ROOM MS-CUTTING-SHELF (IN ROOMS) (DESC "Cutting Shelf") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MS-WORKERS-GATE)  (NORTH TO MS-PERFORATION-BRIDGE)  (WEST TO MS-FINISHERS-SHOP)
 (LDESC "A cutting jig has a blank strip where its measuring rule ought to be. South leads to Worker's Gate. North leads to Perforation Bridge. West leads to Finisher's Shop.")>

<OBJECT MS-CUTTING-JIG (IN MS-CUTTING-SHELF) (DESC "cutting jig") (SYNONYM JIG) (ADJECTIVE CUTTING)
 (FLAGS NDESCBIT) (ACTION MS-CUTTING-JIG-F)>

<ROOM MS-TUNING-CORNER (IN ROOMS) (DESC "Tuning Corner") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-WORKERS-GATE)  (NORTH TO MS-FINISHERS-SHOP)
 (LDESC "The tuning fork stands upright on a short cloth pad. East leads to Worker's Gate. North leads to Finisher's Shop.")>

<OBJECT MS-TUNING-FORK (IN MS-TUNING-CORNER) (DESC "tuning fork") (SYNONYM FORK) (ADJECTIVE TUNING)
 (FLAGS NDESCBIT) (ACTION MS-TUNING-FORK-F)>

<ROOM MS-PERFORATION-BRIDGE (IN ROOMS) (DESC "Perforation Bridge") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MS-CUTTING-SHELF)  (WEST TO MS-PATTERN-WELL)
 (LDESC "The perforation screen is halfway set into a slot that ends short of the outer wall. South leads to Cutting Shelf. West leads to Pattern Well.")>

<OBJECT MS-PERFORATION-SCREEN (IN MS-PERFORATION-BRIDGE) (DESC "perforation screen") (SYNONYM SCREEN) (ADJECTIVE PERFORATION)
 (FLAGS NDESCBIT READBIT) (ACTION MS-PERFORATION-SCREEN-F)>

<ROOM MS-FINISHERS-SHOP (IN ROOMS) (DESC "Finisher's Shop") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-CUTTING-SHELF)  (SOUTH TO MS-TUNING-CORNER)  (NORTH TO MS-PATTERN-WELL)  (WEST TO MS-PRACTICE-LOFT)
 (ACTION MS-FINISHERS-SHOP-F)>

<OBJECT MS-HAND-PRISM (IN MS-FINISHERS-SHOP) (DESC "hand prism") (SYNONYM PRISM) (ADJECTIVE HAND)
 (FLAGS NDESCBIT TAKEBIT TURNBIT) (INTERACTIONS "PUT:MS-PRISM-HOLDER") (ACTION MS-HAND-PRISM-F)>

<ROOM MS-PATTERN-WELL (IN ROOMS) (DESC "Pattern Well") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-PERFORATION-BRIDGE)  (SOUTH TO MS-FINISHERS-SHOP)  (NORTH TO MS-TOKEN-SHELF)  (WEST TO MS-WORKERS-LANDING)
 (LDESC "The prism holder is a square slot beside the tester's route. East leads to Perforation Bridge. South leads to Finisher's Shop. North leads to Token Shelf. West leads to Worker's Landing.")>

<OBJECT MS-PRISM-HOLDER (IN MS-PATTERN-WELL) (DESC "prism holder") (SYNONYM HOLDER) (ADJECTIVE PRISM)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 12) (ACTION MS-PRISM-HOLDER-F)>

<ROOM MS-PRACTICE-LOFT (IN ROOMS) (DESC "Practice Loft") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-FINISHERS-SHOP)  (NORTH TO MS-WORKERS-LANDING)
 (LDESC "The training card is black except for the two holes nearest its outer edge. East leads to Finisher's Shop. North leads to Worker's Landing.")>

<OBJECT MS-TRAINING-CARD (IN MS-PRACTICE-LOFT) (DESC "training card") (SYNONYM CARD) (ADJECTIVE TRAINING)
 (FLAGS NDESCBIT READBIT) (ACTION MS-TRAINING-CARD-F)>

<ROOM MS-TOKEN-SHELF (IN ROOMS) (DESC "Token Shelf") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MS-PATTERN-WELL)  (WEST TO MS-OUTPUT-TABLE)
 (LDESC "A carbon pad lies on its back to keep the useful face out of the light. South leads to Pattern Well. West leads to Output Table.")>

<OBJECT MS-CARBON-PAD (IN MS-TOKEN-SHELF) (DESC "carbon pad") (SYNONYM PAD) (ADJECTIVE CARBON)
 (FLAGS NDESCBIT) (ACTION MS-CARBON-PAD-F)>

<ROOM MS-WORKERS-LANDING (IN ROOMS) (DESC "Worker's Landing") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-PATTERN-WELL)  (SOUTH TO MS-PRACTICE-LOFT)  (NORTH TO MS-OUTPUT-TABLE)
 (LDESC "The nameplate tray has a clean patch almost as long as the tray itself. East leads to Pattern Well. South leads to Practice Loft. North leads to Output Table.")>

<OBJECT MS-NAMEPLATE-TRAY (IN MS-WORKERS-LANDING) (DESC "nameplate tray") (SYNONYM TRAY) (ADJECTIVE NAMEPLATE)
 (FLAGS NDESCBIT) (ACTION MS-NAMEPLATE-TRAY-F)>

<ROOM MS-OUTPUT-TABLE (IN ROOMS) (DESC "Output Table") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-TOKEN-SHELF)  (SOUTH TO MS-WORKERS-LANDING)  (WEST TO MS-GREY-STAIRS)
 (LDESC "A release catch holds the training screen's shutter a little lower than its stop. East leads to Token Shelf. South leads to Worker's Landing. West leads to Grey Stairs.")>

<OBJECT MS-RELEASE-CATCH (IN MS-OUTPUT-TABLE) (DESC "release catch") (SYNONYM CATCH) (ADJECTIVE RELEASE)
 (FLAGS NDESCBIT) (ACTION MS-RELEASE-CATCH-F)>

<ROOM MS-GREY-STAIRS (IN ROOMS) (DESC "Grey Stairs") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-OUTPUT-TABLE)  (DOWN TO MS-CLERKS-BALCONY IF MS-RETURN-DONE ELSE "The registry shortcut opens when the verification bell confirms the test loop.")
 (LDESC "A work apron hangs across two hooks so the pocket cannot crease closed. East leads to Output Table. A service way down leads toward Clerk's Balcony, though it may not be open.")>

<OBJECT MS-WORK-APRON (IN MS-GREY-STAIRS) (DESC "work apron") (SYNONYM APRON) (ADJECTIVE WORK)
 (FLAGS NDESCBIT) (ACTION MS-WORK-APRON-F)>


;"Transit galleries."


<ROOM MS-NIGHT-ENTRANCE (IN ROOMS) (DESC "Night Entrance") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-PARCEL-WALK)  (NORTH TO ADMISSIONS)
 (LDESC "A timetable sleeve hangs at the first bend with one empty cell in each row. East leads to Parcel Walk. North leads to Admissions.")>

<OBJECT MS-TIMETABLE-SLEEVE (IN MS-NIGHT-ENTRANCE) (DESC "timetable sleeve") (SYNONYM SLEEVE) (ADJECTIVE TIMETABLE)
 (FLAGS NDESCBIT READBIT) (ACTION MS-TIMETABLE-SLEEVE-F)>

<ROOM MS-PARCEL-WALK (IN ROOMS) (DESC "Parcel Walk") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-NIGHT-ENTRANCE)  (EAST TO MS-SORTING-STEPS)  (SOUTH TO MS-WAITING-ROOM)
 (LDESC "The parcel scale is large enough to weigh everything somebody could carry in both hands. West leads to Night Entrance. East leads to Sorting Steps. South leads to Waiting Room.")>

<OBJECT MS-PARCEL-SCALE (IN MS-PARCEL-WALK) (DESC "parcel scale") (SYNONYM SCALE) (ADJECTIVE PARCEL)
 (FLAGS NDESCBIT) (ACTION MS-PARCEL-SCALE-F)>

<ROOM MS-SORTING-STEPS (IN ROOMS) (DESC "Sorting Steps") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-PARCEL-WALK)  (SOUTH TO MS-COACH-ALCOVE)
 (LDESC "The sorting tray has a rim raised high at two corners and low at the other two. West leads to Parcel Walk. South leads to Coach Alcove.")>

<OBJECT MS-SORTING-TRAY (IN MS-SORTING-STEPS) (DESC "sorting tray") (SYNONYM TRAY) (ADJECTIVE SORTING)
 (FLAGS NDESCBIT) (ACTION MS-SORTING-TRAY-F)>

<ROOM MS-COACH-ALCOVE (IN ROOMS) (DESC "Coach Alcove") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-SORTING-STEPS)  (EAST TO MS-TRANSIT-CLOCK)  (SOUTH TO MS-QUIET-CROSSING)
 (LDESC "A window shade hangs over a frame with no glass left in it. North leads to Sorting Steps. East leads to Transit Clock. South leads to Quiet Crossing.")>

<OBJECT MS-WINDOW-SHADE (IN MS-COACH-ALCOVE) (DESC "window shade") (SYNONYM SHADE) (ADJECTIVE WINDOW)
 (FLAGS NDESCBIT) (ACTION MS-WINDOW-SHADE-F)>

<ROOM MS-TRANSIT-CLOCK (IN ROOMS) (DESC "Transit Clock") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-COACH-ALCOVE)  (SOUTH TO MS-LATE-DESK)
 (LDESC "The arrival dial is mounted with its face pointing at the place the track used to meet the wall. West leads to Coach Alcove. South leads to Late Desk.")>

<OBJECT MS-ARRIVAL-DIAL (IN MS-TRANSIT-CLOCK) (DESC "arrival dial") (SYNONYM DIAL CLOCK) (ADJECTIVE ARRIVAL TRANSIT)
 (FLAGS NDESCBIT TURNBIT) (ACTION MS-ARRIVAL-DIAL-F)>

<ROOM MS-LATE-DESK (IN ROOMS) (DESC "Late Desk") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-TRANSIT-CLOCK)  (WEST TO MS-QUIET-CROSSING)
 (LDESC "A delay ticket lies printed face down in the lamplight. North leads to Transit Clock. West leads to Quiet Crossing.")>

<OBJECT MS-DELAY-TICKET (IN MS-LATE-DESK) (DESC "delay ticket") (SYNONYM TICKET) (ADJECTIVE DELAY)
 (FLAGS NDESCBIT READBIT) (ACTION MS-DELAY-TICKET-F)>

<ROOM MS-QUIET-CROSSING (IN ROOMS) (DESC "Quiet Crossing") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-LATE-DESK)  (NORTH TO MS-COACH-ALCOVE)  (WEST TO MS-HALL-OF-PLACES)
 (LDESC "A crossing mat is woven with the outer edge bent under the walkway. East leads to Late Desk. North leads to Coach Alcove. West leads to Hall of Places.")>

<OBJECT MS-CROSSING-MAT (IN MS-QUIET-CROSSING) (DESC "crossing mat") (SYNONYM MAT) (ADJECTIVE CROSSING)
 (FLAGS NDESCBIT) (ACTION MS-CROSSING-MAT-F)>

<ROOM MS-HALL-OF-PLACES (IN ROOMS) (DESC "Hall of Places") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-QUIET-CROSSING)  (NORTH TO MS-WAITING-ROOM)  (WEST TO MS-OFF-DUTY-ROOM)
 (LDESC "The route map lines are smooth enough for a finger to follow them. East leads to Quiet Crossing. North leads to Waiting Room. West leads to Off-duty Room.")>

<OBJECT MS-ROUTE-MAP (IN MS-HALL-OF-PLACES) (DESC "route map") (SYNONYM MAP) (ADJECTIVE ROUTE)
 (FLAGS NDESCBIT READBIT) (ACTION MS-ROUTE-MAP-F)>

<ROOM MS-WAITING-ROOM (IN ROOMS) (DESC "Waiting Room") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MS-HALL-OF-PLACES)  (WEST TO MS-LAST-PLATFORM)  (NORTH TO MS-PARCEL-WALK)
 (LDESC "A seat catch holds a slatted seat barely off its rest. South leads to Hall of Places. West leads to Last Platform. North leads to Parcel Walk.")>

<OBJECT MS-SEAT-CATCH (IN MS-WAITING-ROOM) (DESC "seat catch") (SYNONYM CATCH) (ADJECTIVE SEAT)
 (FLAGS NDESCBIT) (ACTION MS-SEAT-CATCH-F)>

<ROOM MS-LAST-PLATFORM (IN ROOMS) (DESC "Last Platform") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-WAITING-ROOM)  (SOUTH TO MS-OFF-DUTY-ROOM)
 (ACTION MS-LAST-PLATFORM-F)>

<OBJECT MS-DISPATCH-SHUTTER (IN MS-LAST-PLATFORM) (DESC "dispatch shutter") (SYNONYM SHUTTER) (ADJECTIVE DISPATCH)
 (FLAGS NDESCBIT DOORBIT) (ACTION MS-DISPATCH-SHUTTER-F)>

<ROOM MS-OFF-DUTY-ROOM (IN ROOMS) (DESC "Off-duty Room") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-LAST-PLATFORM)  (EAST TO MS-HALL-OF-PLACES)  (DOWN TO MS-COLD-STORE IF MS-STORE-DONE ELSE "The conservation hatch is closed until the practice slip is set aside.")
 (LDESC "A staff mug has been left on the cleanest piece of wooden shelf in the room. North leads to Last Platform. East leads to Hall of Places. A service way down leads toward Cold Store, though it may not be open.")>

<OBJECT MS-STAFF-MUG (IN MS-OFF-DUTY-ROOM) (DESC "staff mug") (SYNONYM MUG) (ADJECTIVE STAFF)
 (FLAGS NDESCBIT) (ACTION MS-STAFF-MUG-F)>


;"Roof and final watch."


<ROOM MS-NIGHT-STAIR (IN ROOMS) (DESC "Night Stair") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MS-LAMP-NOOK)  (EAST TO QUIET-HALL)
 (LDESC "The night rail is cool through an exceptionally smooth layer of paint. South leads to Lamp Nook. East leads to Quiet Hall.")>

<OBJECT MS-NIGHT-RAIL (IN MS-NIGHT-STAIR) (DESC "night rail") (SYNONYM RAIL) (ADJECTIVE NIGHT)
 (FLAGS NDESCBIT) (ACTION MS-NIGHT-RAIL-F)>

<ROOM MS-LAMP-NOOK (IN ROOMS) (DESC "Lamp Nook") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-NIGHT-STAIR)  (EAST TO MS-ROOF-CELL)  (SOUTH TO MS-CABLE-REST)
 (LDESC "The lamp hood leaves one little sector bright beyond the stairs. North leads to Night Stair. East leads to Roof Cell. South leads to Cable Rest.")>

<OBJECT MS-LAMP-HOOD (IN MS-LAMP-NOOK) (DESC "lamp hood") (SYNONYM HOOD) (ADJECTIVE LAMP)
 (FLAGS OPENBIT NDESCBIT DOORBIT) (ACTION MS-LAMP-HOOD-F)>

<ROOM MS-ROOF-CELL (IN ROOMS) (DESC "Roof Cell") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-LAMP-NOOK)  (EAST TO MS-SIDELINE-WALK)
 (LDESC "A weather glass stands midway between the warm wall and the edge of the roof. West leads to Lamp Nook. East leads to Sideline Walk.")>

<OBJECT MS-WEATHER-GLASS (IN MS-ROOF-CELL) (DESC "weather glass") (SYNONYM GLASS) (ADJECTIVE WEATHER)
 (FLAGS NDESCBIT) (ACTION MS-WEATHER-GLASS-F)>

<ROOM MS-SIDELINE-WALK (IN ROOMS) (DESC "Sideline Walk") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-ROOF-CELL)  (SOUTH TO MS-ROOFTOP-BOWL)
 (LDESC "The sight shutter is set where the roof would otherwise look straight into an apartment. West leads to Roof Cell. South leads to Rooftop Bowl.")>

<OBJECT MS-SIGHT-SHUTTER (IN MS-SIDELINE-WALK) (DESC "sight shutter") (SYNONYM SHUTTER) (ADJECTIVE SIGHT)
 (FLAGS NDESCBIT DOORBIT) (ACTION MS-SIGHT-SHUTTER-F)>

<ROOM MS-ROOFTOP-BOWL (IN ROOMS) (DESC "Rooftop Bowl") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-SIDELINE-WALK)  (WEST TO MS-UNSENT-WINDOW)  (SOUTH TO MS-WATCHMANS-TURN)
 (LDESC "The copper catch balances on the outer lip of a broad roof opening. North leads to Sideline Walk. West leads to Unsent Window. South leads to Watchman's Turn.")>

<OBJECT MS-COPPER-CATCH (IN MS-ROOFTOP-BOWL) (DESC "copper catch") (SYNONYM CATCH) (ADJECTIVE COPPER)
 (FLAGS NDESCBIT) (ACTION MS-COPPER-CATCH-F)>

<ROOM MS-UNSENT-WINDOW (IN ROOMS) (DESC "Unsent Window") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-ROOFTOP-BOWL)  (WEST TO MS-CABLE-REST)
 (LDESC "A window blank sits on a slant in front of a rectangle of old glass. East leads to Rooftop Bowl. West leads to Cable Rest.")>

<OBJECT MS-WINDOW-BLANK (IN MS-UNSENT-WINDOW) (DESC "window blank") (SYNONYM BLANK) (ADJECTIVE WINDOW)
 (FLAGS NDESCBIT) (ACTION MS-WINDOW-BLANK-F)>

<ROOM MS-CABLE-REST (IN ROOMS) (DESC "Cable Rest") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-UNSENT-WINDOW)  (NORTH TO MS-LAMP-NOOK)  (SOUTH TO MS-COLD-ROOF)
 (LDESC "The dummy plug hangs from a short wire ending in a cap rather than a wall. East leads to Unsent Window. North leads to Lamp Nook. South leads to Cold Roof.")>

<OBJECT MS-DUMMY-PLUG (IN MS-CABLE-REST) (DESC "dummy plug") (SYNONYM PLUG) (ADJECTIVE DUMMY)
 (FLAGS NDESCBIT) (ACTION MS-DUMMY-PLUG-F)>

<ROOM MS-COLD-ROOF (IN ROOMS) (DESC "Cold Roof") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-CABLE-REST)  (EAST TO MS-WATCHKEEPERS-SEAT)
 (LDESC "The roof brace has been doubled along the seam where the wind can most easily reach it. North leads to Cable Rest. East leads to Watchkeeper's Seat.")>

<OBJECT MS-ROOF-BRACE (IN MS-COLD-ROOF) (DESC "roof brace") (SYNONYM BRACE) (ADJECTIVE ROOF)
 (FLAGS NDESCBIT) (ACTION MS-ROOF-BRACE-F)>

<ROOM MS-WATCHKEEPERS-SEAT (IN ROOMS) (DESC "Watchkeeper's Seat") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-COLD-ROOF)  (EAST TO MS-WATCHMANS-TURN)
 (LDESC "A slotted journal has been left where a second pair of knees could take some of its weight. West leads to Cold Roof. East leads to Watchman's Turn.")>

<OBJECT MS-SLOTTED-JOURNAL (IN MS-WATCHKEEPERS-SEAT) (DESC "slotted journal") (SYNONYM JOURNAL) (ADJECTIVE SLOTTED)
 (FLAGS NDESCBIT READBIT) (ACTION MS-SLOTTED-JOURNAL-F)>

<ROOM MS-WATCHMANS-TURN (IN ROOMS) (DESC "Watchman's Turn") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-WATCHKEEPERS-SEAT)  (NORTH TO MS-ROOFTOP-BOWL)  (SOUTH TO MS-SKY-COURT)
 (LDESC "The watch flag hangs high enough to be seen without having to pass the roof steps. West leads to Watchkeeper's Seat. North leads to Rooftop Bowl. South leads to Sky Court.")>

<OBJECT MS-WATCH-FLAG (IN MS-WATCHMANS-TURN) (DESC "watch flag") (SYNONYM FLAG) (ADJECTIVE WATCH)
 (FLAGS NDESCBIT) (ACTION MS-WATCH-FLAG-F)>

<ROOM MS-SKY-COURT (IN ROOMS) (DESC "Sky Court") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-WATCHMANS-TURN)  (DOWN TO MS-FAR-DAIS IF MS-DOME-DONE ELSE "The roof shortcut waits for a silent test in the Test Gallery.")
 (LDESC "A painted baseline follows the bottom of the roof frame without rising with it. North leads to Watchman's Turn. A service way down leads toward Far Dais, though it may not be open.")>

<OBJECT MS-PAINTED-BASELINE (IN MS-SKY-COURT) (DESC "painted baseline") (SYNONYM BASELINE) (ADJECTIVE PAINTED)
 (FLAGS NDESCBIT) (ACTION MS-PAINTED-BASELINE-F)>

;"Loan returns. The drawer and the public label describe custody, not content."

<ROOM MS-RECEIVING-TABLE (IN ROOMS) (DESC "Receiving Table") (FLAGS RLANDBIT ONBIT)
 (LDESC "The conservator, Mira Dace, is rubbing old tape off a wooden table. It comes away in rolls the size of pencil shavings. A return slip is clipped in front of her. The Accession Walk is south, the Fitting Bay east, and the Return Lock north.")
 (SOUTH TO MS-ACCESSION-WALK) (EAST TO MS-FITTING-BAY) (NORTH TO MS-RETURN-LOCK)
 (GLOBAL MS-LOAN-TOPIC)>

<OBJECT MS-WOODEN-TABLE (IN MS-RECEIVING-TABLE) (DESC "wooden table")
 (SYNONYM TABLE TAPE) (ADJECTIVE WOODEN RECEIVING OLD)
 (FLAGS NDESCBIT) (ACTION MS-WOODEN-TABLE-F)>

<OBJECT MS-MIRA (IN MS-RECEIVING-TABLE) (DESC "Mira Dace")
 (SYNONYM MIRA DACE CONSERVATOR WOMAN) (ADJECTIVE MIRA MUSEUM)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT)
 (INTERACTIONS "TELL:MS-LOAN-TOPIC,MS-RETURN-SLIP") (ACTION MS-MIRA-F)>

<OBJECT MS-RETURN-SLIP (IN MS-RECEIVING-TABLE) (DESC "return slip")
 (SYNONYM SLIP RECEIPT FORM INSTRUCTIONS) (ADJECTIVE RETURN CLIPPED)
 (FLAGS NDESCBIT READBIT) (ACTION MS-RETURN-SLIP-F)>

<OBJECT MS-LOAN-TOPIC (IN LOCAL-GLOBALS) (DESC "loan")
 (SYNONYM LOAN LOANER) (ADJECTIVE BORROWED LOAN)
 (FLAGS NDESCBIT)>

<ROOM MS-FITTING-BAY (IN ROOMS) (DESC "Fitting Bay") (FLAGS RLANDBIT ONBIT)
 (LDESC "A wool-lined bench catches anything with a tendency to roll. Small circles in the wool show where loan pieces were wrapped. At the far end, hooks for borrowed listening caps are down to one bare peg. The Receiving Table is west; the Public Niche is north.")
 (WEST TO MS-RECEIVING-TABLE) (NORTH TO MS-PUBLIC-NICHE)>

<OBJECT MS-LOAN-CASE (IN MS-FITTING-BAY) (DESC "hinged loan case")
 (SYNONYM CASE BOX LID COVER) (ADJECTIVE HINGED LOAN WOOL-LINED)
 (FLAGS TAKEBIT CONTBIT OPENBIT SEARCHBIT) (SIZE 2) (CAPACITY 8)
 (FDESC "A hinged loan case sits propped open on the wool.")
 (LDESC "A hinged loan case is here.")
 (INTERACTIONS "PUT:MS-CUSTODY-DRAWER") (ACTION MS-LOAN-CASE-F)>

<OBJECT MS-EARCAP (IN MS-LOAN-CASE) (DESC "porcelain earcap")
 (SYNONYM EARCAP CAP TIES STRAPS PORCELAIN) (ADJECTIVE PORCELAIN BLUE TIED)
 (FLAGS NDESCBIT) (ACTION MS-EARCAP-F)>

<ROOM MS-RETURN-LOCK (IN ROOMS) (DESC "Return Lock") (FLAGS RLANDBIT ONBIT)
 (LDESC "Behind this wall is the back of the last public display. A low custody drawer is the only thing that passes through it. You can go south to the Receiving Table or east around the wall to the Public Niche.")
 (SOUTH TO MS-RECEIVING-TABLE) (EAST TO MS-PUBLIC-NICHE)>

<OBJECT MS-CUSTODY-DRAWER (IN MS-RETURN-LOCK) (DESC "custody drawer")
 (SYNONYM DRAWER TRAY SLOT CRADLE HANDLE) (ADJECTIVE CUSTODY RETURN LOW)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (CAPACITY 16)
 (INTERACTIONS "PUT:MS-LOAN-CASE") (CONTFCN MS-CUSTODY-CONT) (ACTION MS-CUSTODY-DRAWER-F)>

<ROOM MS-PUBLIC-NICHE (IN ROOMS) (DESC "Public Niche") (FLAGS RLANDBIT ONBIT)
 (ACTION MS-PUBLIC-NICHE-F)
 (WEST TO MS-RETURN-LOCK) (SOUTH TO MS-FITTING-BAY)>

<OBJECT MS-CUSTODY-LABEL (IN MS-PUBLIC-NICHE) (DESC "enamel label")
 (SYNONYM LABEL PLATE TAG NOTICE SIGN) (ADJECTIVE ENAMEL PUBLIC REVERSIBLE)
 (FLAGS NDESCBIT READBIT) (ACTION MS-CUSTODY-LABEL-F)>

;"The former transfer run shares walls with the old reading galleries."

<ROOM MS-GRILLE-LANDING (IN ROOMS) (DESC "Grille Landing") (FLAGS RLANDBIT ONBIT)
 (UP TO QUIET-HALL) (EAST TO MS-YOKE-FLOOR)
 (ACTION MS-GRILLE-LANDING-F)>

<OBJECT MS-TRANSFER-GRILLE (IN MS-GRILLE-LANDING) (DESC "transfer grille")
 (SYNONYM GRILLE BARS) (ADJECTIVE TRANSFER IRON)
 (FLAGS NDESCBIT CONTBIT TRANSBIT) (CAPACITY 10) (ACTION MS-TRANSFER-GRILLE-F)>

<OBJECT MS-RUN-CYLINDER (IN MS-TRANSFER-GRILLE) (DESC "transfer cylinder")
 (SYNONYM CYLINDER ROLLER) (ADJECTIVE TRANSFER BEECH WOODEN)
 (FLAGS TAKEBIT) (SIZE 3) (INTERACTIONS "PUT-ON:MS-PATTERN-BED") (ACTION MS-RUN-CYLINDER-F)>

<ROOM MS-YOKE-FLOOR (IN ROOMS) (DESC "Yoke Floor") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-GRILLE-LANDING) (EAST TO MS-PATTERN-DESK) (SOUTH TO MS-FORK-LANDING)
 (LDESC "A hand winch sits on a block of wood almost as soft as cork. A shaft passes west through the wall to the transfer grille, beside a low return slot. West leads to Grille Landing, east to Pattern Desk and south down a shallow grade to Fork Landing.")>

<OBJECT MS-HAND-WINCH (IN MS-YOKE-FLOOR) (DESC "hand winch")
 (SYNONYM WINCH CRANK SHAFT) (ADJECTIVE HAND WOODEN)
 (FLAGS NDESCBIT TURNBIT) (ACTION MS-HAND-WINCH-F)>

<OBJECT MS-RELOAD-SLOT (IN MS-YOKE-FLOOR) (DESC "return slot")
 (SYNONYM SLOT MOUTH) (ADJECTIVE RETURN RELOAD LOW)
 (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT) (CAPACITY 6) (ACTION MS-RELOAD-SLOT-F)>

<ROOM MS-FORK-LANDING (IN ROOMS) (DESC "Fork Landing") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-YOKE-FLOOR) (WEST TO MS-FELT-CATCH) (EAST TO MS-DRY-BASKET)
 (ACTION MS-FORK-LANDING-F)>

<OBJECT MS-FORK-POINT (IN MS-FORK-LANDING) (DESC "bronze fork")
 (SYNONYM FORK POINT DIVERTER) (ADJECTIVE BRONZE SWIVEL)
 (FLAGS NDESCBIT TURNBIT) (ACTION MS-FORK-POINT-F)>

<ROOM MS-FELT-CATCH (IN ROOMS) (DESC "Felt Catch") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-FORK-LANDING) (DOWN TO MS-CORK-CORRIDOR)
 (LDESC "A felt pocket hangs slack at the end of the west branch. It can take a fall without telling the galleries above. Fork Landing is east. The steps down lead to Cork Corridor.")>

<OBJECT MS-FELT-POCKET (IN MS-FELT-CATCH) (DESC "felt pocket")
 (SYNONYM POCKET BAG FELT) (ADJECTIVE FELT PADDED)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 7) (ACTION MS-RUN-CATCH-F)>

<ROOM MS-DRY-BASKET (IN ROOMS) (DESC "Dry Basket") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-FORK-LANDING) (NORTH TO MS-PATTERN-DESK)
 (LDESC "The east branch ends so high that anything it delivers falls one good arm's length into a wire basket. The basket is scarred on the inside and clean below. Fork Landing lies west; the Pattern Desk is north.")>

<OBJECT MS-WIRE-BASKET (IN MS-DRY-BASKET) (DESC "wire basket")
 (SYNONYM BASKET WIRE) (ADJECTIVE WIRE DRY)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 7) (ACTION MS-RUN-CATCH-F)>

<ROOM MS-PATTERN-DESK (IN ROOMS) (DESC "Pattern Desk") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-YOKE-FLOOR) (SOUTH TO MS-DRY-BASKET)
 (LDESC "The old cataloguers' pattern bed stands here under a flat paper shade. Its straight runners were polished by one short stroke at a time. West leads to Yoke Floor and south to the wire basket.")>

<OBJECT MS-PATTERN-BED (IN MS-PATTERN-DESK) (DESC "pattern bed")
 (SYNONYM BED RUNNERS RUNNER DESK) (ADJECTIVE PATTERN POLISHED)
 (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT) (CAPACITY 7) (ACTION MS-PATTERN-BED-F)>
