<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT LAND>

<GLOBAL SCALE-SEEN <>>

<GLOBAL CLOCK-SEEN <>>

<GLOBAL LEDGER-READ <>>

<GLOBAL CAB-SEEN <>>

<GLOBAL SEAL-SEEN <>>

<GLOBAL REG-READ <>>

<GLOBAL CASE-READY <>>

<GLOBAL CASE-DONE <>>

<GLOBAL CRATE-INSPECTED <>>

<GLOBAL CRATE-CLOSED <>>

<GLOBAL SCORE-MAX 65>
<GLOBAL RANKINGS
    <LTABLE "Curious Bystander"
         "Night Clerk"
         "Scale Examiner"
         "Auction Investigator"
         "Weighmaster">>

<ROOM VESTIBULE (DESC "Auction Vestibule") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (NORTH TO CHAMBER) (EAST TO CLOAKROOM) (WEST TO LDG-QUAY-1) (ACTION VESTIBULE-F)>

<ROOM CHAMBER (DESC "Hearing Chamber") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO VESTIBULE) (WEST TO SCALEHOUSE) (EAST TO RECORDS) (NORTH TO REGISTRY) (ACTION CHAMBER-F)>

<ROOM CLOAKROOM (DESC "Cloakroom") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO VESTIBULE) (EAST TO LDG-CREW-1) (ACTION CLOAKROOM-F)>

<ROOM SCALEHOUSE (DESC "Weigh Room") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (EAST TO CHAMBER) (WEST TO LDG-PULSE-1) (ACTION SCALEHOUSE-F)>

<ROOM RECORDS (DESC "Records Room") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO CHAMBER) (NORTH TO CAGE) (EAST TO LDG-FILE-1) (ACTION RECORDS-F)>

<ROOM CAGE (DESC "Transit Cage") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO RECORDS) (NORTH TO LDG-PACK-1) (ACTION CAGE-F)>

<ROOM REGISTRY (DESC "Public Registry") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO CHAMBER) (NORTH TO LDG-BID-1) (EAST TO LDG-DAWN-1) (ACTION REGISTRY-F)>

<OBJECT MNOTICE (IN VESTIBULE) (DESC "auction notice")
 (SYNONYM NOTICE POSTER ANNOUNCEMENT) (ADJECTIVE AUCTION DAMP) (FLAGS NDESCBIT READBIT) (ACTION MNOTICE-F)>

<OBJECT MIVES (IN CLOAKROOM) (DESC "Porter Ives")
 (SYNONYM IVES PORTER MAN) (ADJECTIVE PORTER) (FLAGS NDESCBIT ACTORBIT) (ACTION MIVES-F)>

<OBJECT MVENN (IN CHAMBER) (DESC "Clerk Venn")
 (SYNONYM VENN CLERK) (ADJECTIVE CLERK) (FLAGS NDESCBIT ACTORBIT) (ACTION MVENN-F)>

<OBJECT MORR (IN REGISTRY) (DESC "Assessor Orr")
 (SYNONYM ORR ASSESSOR CUFF CUFFS SUIT) (ADJECTIVE ASSESSOR) (FLAGS NDESCBIT ACTORBIT) (ACTION MORR-F)>

<OBJECT MSCALE (IN SCALEHOUSE) (DESC "weigh scale")
 (SYNONYM SCALE SCALES WEIGHTS STRIP PRINTER) (ADJECTIVE WEIGH PLATFORM) (FLAGS NDESCBIT) (ACTION MSCALE-F)>

<OBJECT MCLOCK (IN SCALEHOUSE) (DESC "clock")
 (SYNONYM CLOCK TIMEPIECE) (ADJECTIVE WALL STALLED) (FLAGS NDESCBIT) (ACTION MCLOCK-F)>

<OBJECT MLEDGER (IN RECORDS) (DESC "midnight ledger")
 (SYNONYM LEDGER BOOK RECORD) (ADJECTIVE MIDNIGHT) (FLAGS NDESCBIT READBIT) (ACTION MLEDGER-F)>

<OBJECT MCAB (IN RECORDS) (DESC "key cabinet")
 (SYNONYM CABINET LOCKER) (ADJECTIVE KEY) (FLAGS NDESCBIT) (ACTION MCAB-F)>

<OBJECT MSEAL (IN CAGE) (DESC "syndicate seal")
 (SYNONYM SEAL WAX IMPRESSION HOOK) (ADJECTIVE SYNDICATE CRACKED) (FLAGS NDESCBIT) (ACTION MSEAL-F)>

<OBJECT MCRATE (IN CAGE) (DESC "transit crate")
 (SYNONYM CRATE BOX LID) (ADJECTIVE TRANSIT EMPTY) (FLAGS NDESCBIT) (ACTION MCRATE-F)>

<OBJECT MREG (IN REGISTRY) (DESC "shift register")
 (SYNONYM REGISTER SIGNATURES SIGNATURE BOOK PAGES) (ADJECTIVE SHIFT PUBLIC) (FLAGS NDESCBIT READBIT) (ACTION MREG-F)>

<OBJECT MPANEL (IN CHAMBER) (DESC "evidence panel")
 (SYNONYM PANEL CASE) (ADJECTIVE EVIDENCE) (FLAGS NDESCBIT TURNBIT) (ACTION MPANEL-F)>

<OBJECT MIVES-TAB (IN CHAMBER) (DESC "Ives tab")
 (SYNONYM TAB SLIP) (ADJECTIVE IVES PORTER) (FLAGS NDESCBIT TURNBIT INVISIBLE) (ACTION MIVES-TAB-F)>

<OBJECT MORR-TAB (IN CHAMBER) (DESC "Orr tab")
 (SYNONYM TAB SLIP) (ADJECTIVE ORR ASSESSOR) (FLAGS NDESCBIT TURNBIT INVISIBLE) (ACTION MORR-TAB-F)>

<OBJECT MURN (IN VESTIBULE) (DESC "coffee urn")
 (SYNONYM URN COFFEE MUD) (ADJECTIVE COFFEE STEEL) (FLAGS NDESCBIT) (ACTION MURN-F)>

<OBJECT MCOAT (IN CLOAKROOM) (DESC "wet coat")
 (SYNONYM COAT POCKETS POCKET) (ADJECTIVE WET HEAVY) (FLAGS NDESCBIT) (ACTION MCOAT-F)>

<OBJECT MFOOT (IN VESTIBULE) (DESC "footprints")
 (SYNONYM FOOTPRINTS PRINTS TILES) (ADJECTIVE WET) (FLAGS NDESCBIT PLURALBIT) (ACTION MFOOT-F)>

<OBJECT MTABLE (IN CHAMBER) (DESC "table")
 (SYNONYM TABLE CHAIRS CHAIR) (ADJECTIVE LONG OAK) (FLAGS NDESCBIT) (ACTION MTABLE-F)>

<OBJECT MPEGS (IN CLOAKROOM) (DESC "pegs")
 (SYNONYM PEGS PEG) (ADJECTIVE BRASS EMPTY COAT) (FLAGS NDESCBIT PLURALBIT) (ACTION MPEGS-F)>

<OBJECT MDUST (IN SCALEHOUSE) (DESC "dust")
 (SYNONYM DUST SQUARES) (ADJECTIVE GREY CLEAN) (FLAGS NDESCBIT) (ACTION MDUST-F)>

<OBJECT MSHELVES (IN RECORDS) (DESC "shelves")
 (SYNONYM SHELVES SHELF BOOKS) (ADJECTIVE OLD CLOTH) (FLAGS NDESCBIT PLURALBIT) (ACTION MSHELVES-F)>

<OBJECT MCEILING (IN RECORDS) (DESC "ceiling")
 (SYNONYM CEILING LEAK PLASTER) (ADJECTIVE LEAKING) (FLAGS NDESCBIT) (ACTION MCEILING-F)>

<OBJECT MGRILLE (IN RECORDS) (DESC "grille")
 (SYNONYM GRILLE GRILL GATE) (ADJECTIVE IRON FOLDING) (FLAGS NDESCBIT) (ACTION MGRILLE-F)>


<OBJECT MKEYS (IN RECORDS) (DESC "cage keys")
 (SYNONYM KEYS KEY TAG TAGS HOOKS) (ADJECTIVE CAGE BRASS ORR ASSESSOR) (FLAGS NDESCBIT PLURALBIT) (ACTION MKEYS-F)>

<OBJECT MPOCKETS (IN CLOAKROOM) (DESC "chalk stub")
 (SYNONYM CHALK STUB TICKET SWEET) (ADJECTIVE DISPATCH TRAM BOILED) (FLAGS NDESCBIT INVISIBLE) (ACTION MPOCKETS-F)>

<OBJECT MRADIATOR (IN CLOAKROOM) (DESC "radiator")
 (SYNONYM RADIATOR STEAM) (ADJECTIVE HISSING HOT) (FLAGS NDESCBIT) (ACTION MRADIATOR-F)>

<OBJECT MPAPERS (IN CHAMBER) (DESC "Venn's papers")
 (SYNONYM PAPERS PEN NOTES) (ADJECTIVE VENN) (FLAGS NDESCBIT READBIT PLURALBIT) (ACTION MPAPERS-F)>

<OBJECT MTUBE (IN SCALEHOUSE) (DESC "speaking tube")
 (SYNONYM TUBE PULSE) (ADJECTIVE SPEAKING) (FLAGS NDESCBIT) (ACTION MTUBE-F)>

<OBJECT MFELT (IN CAGE) (DESC "felt corners")
 (SYNONYM FELT CORNERS CORNER TRAY) (ADJECTIVE FELT TWO) (FLAGS NDESCBIT PLURALBIT INVISIBLE) (ACTION MFELT-F)>

<OBJECT MOIL (IN CAGE) (DESC "half-circle of oil")
 (SYNONYM OIL HALF-CIRCLE CIRCLE) (ADJECTIVE ORANGE HINGE) (FLAGS NDESCBIT INVISIBLE) (ACTION MOIL-F)>

<OBJECT MWIRE (IN CAGE) (DESC "wire walls")
 (SYNONYM WIRE WALLS WALL MESH) (ADJECTIVE WIRE) (FLAGS NDESCBIT PLURALBIT) (ACTION MWIRE-F)>

<OBJECT MSLEEVE (IN REGISTRY) (DESC "document sleeve")
 (SYNONYM SLEEVE) (ADJECTIVE DOCUMENT LONG LEATHER) (FLAGS NDESCBIT) (ACTION MSLEEVE-F)>

; Public quay and delivery

<ROOM LDG-QUAY-1 (IN ROOMS) (DESC "Ferry Arcade") (FLAGS RLANDBIT ONBIT)
 (LDESC "The air in the ferry arcade tastes of coins. Under the glass, a folded tariff is pinned low enough for passengers to read sitting down. The Cobbled Ramp is to the west, with the Auction Vestibule to the east.")
 (WEST TO LDG-QUAY-2) (EAST TO VESTIBULE)>
<OBJECT LDG-QUAY-1-FIX (IN LDG-QUAY-1) (DESC "folded tariff")
 (SYNONYM TARIFF NOTICE) (ADJECTIVE FOLDED FERRY) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-QUAY-1-FIX-F)>

<ROOM LDG-QUAY-2 (IN ROOMS) (DESC "Cobbled Ramp") (FLAGS RLANDBIT ONBIT)
 (LDESC "The cobbled ramp has one clean dispatch groove where the ferry wheels still guide a crate downhill. The Ferry Arcade runs east, with the Public Crane to the north. The Steps to Berth Nine continue down.")
 (EAST TO LDG-QUAY-1) (DOWN TO LDG-QUAY-3) (NORTH TO LDG-QUAY-5)>
<OBJECT LDG-QUAY-2-FIX (IN LDG-QUAY-2) (DESC "dispatch groove")
 (SYNONYM GROOVE TRACK) (ADJECTIVE DISPATCH WHEEL) (FLAGS NDESCBIT)
 (ACTION LDG-QUAY-2-FIX-F)>

<ROOM LDG-QUAY-3 (IN ROOMS) (DESC "Steps to Berth Nine") (FLAGS RLANDBIT ONBIT)
 (LDESC "A numbered mooring stands before the last dry step, the black water reflected in the wet top. The Quay Duty Box is to the south. The Cobbled Ramp is above.")
 (UP TO LDG-QUAY-2) (SOUTH TO LDG-QUAY-4)>
<OBJECT LDG-QUAY-3-FIX (IN LDG-QUAY-3) (DESC "numbered mooring")
 (SYNONYM MOORING BOLLARD) (ADJECTIVE NUMBERED IRON) (FLAGS NDESCBIT)
 (ACTION LDG-QUAY-3-FIX-F)>

<ROOM LDG-QUAY-4 (IN ROOMS) (DESC "Quay Duty Box") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-QUAY-4-LOOK)
 (NORTH TO LDG-QUAY-3) (WEST TO LDG-QUAY-9 IF LDG-QUAY-8-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT LDG-QUAY-4-FIX (IN LDG-QUAY-4) (DESC "inspection flag")
 (SYNONYM FLAG PENNANT) (ADJECTIVE INSPECTION WHITE) (FLAGS NDESCBIT)
 (ACTION LDG-QUAY-4-FIX-F)>

<ROOM LDG-QUAY-5 (IN ROOMS) (DESC "Public Crane") (FLAGS RLANDBIT ONBIT)
 (LDESC "The crane clutch holds under a dusty lip where a person could reach it without leaving the public ramp. The Cobbled Ramp is to the south, with the Seaward Clock Peg to the west.")
 (SOUTH TO LDG-QUAY-2) (WEST TO LDG-QUAY-6)>
<OBJECT LDG-QUAY-5-FIX (IN LDG-QUAY-5) (DESC "crane clutch")
 (SYNONYM CLUTCH LEVER) (ADJECTIVE CRANE BRASS) (FLAGS NDESCBIT)
 (ACTION LDG-QUAY-5-FIX-F)>

<ROOM LDG-QUAY-6 (IN ROOMS) (DESC "Seaward Clock Peg") (FLAGS RLANDBIT ONBIT)
 (LDESC "On a dry peg under the stair, a stamped tide pin has been laid out as if it were smaller than a rule. The Public Crane is to the east, with the Rain Shelter to the south.")
 (EAST TO LDG-QUAY-5) (SOUTH TO LDG-QUAY-7)>
<OBJECT LDG-QUAY-6-FIX (IN LDG-QUAY-6) (DESC "tide pin")
 (SYNONYM PIN MARKER) (ADJECTIVE TIDE STAMPED) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-QUAY-6-FIX-F)>

<ROOM LDG-QUAY-7 (IN ROOMS) (DESC "Rain Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "Three people could fit behind the frayed oilskin curtain if none of them wanted to say who'd arrived first. The Seaward Clock Peg is to the north, with the Quay Lap to the west.")
 (NORTH TO LDG-QUAY-6) (WEST TO LDG-QUAY-8)>
<OBJECT LDG-QUAY-7-FIX (IN LDG-QUAY-7) (DESC "oilskin curtain")
 (SYNONYM CURTAIN FLAP) (ADJECTIVE OILSKIN FRAYED) (FLAGS NDESCBIT)
 (ACTION LDG-QUAY-7-FIX-F)>

<ROOM LDG-QUAY-8 (IN ROOMS) (DESC "Quay Lap") (FLAGS RLANDBIT ONBIT)
 (LDESC "A sprung receipt clip still clicks in the wind. Long ago it was somebody’s last job of an evening. The Rain Shelter is to the east. The Harbour Exit is below.")
 (EAST TO LDG-QUAY-7) (DOWN TO LDG-QUAY-9)>
<OBJECT LDG-QUAY-8-FIX (IN LDG-QUAY-8) (DESC "receipt clip")
 (SYNONYM CLIP HOLDER) (ADJECTIVE RECEIPT SPRUNG) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-QUAY-8-FIX-F)>

<ROOM LDG-QUAY-9 (IN ROOMS) (DESC "Harbour Exit") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-QUAY-9-LOOK)
 (UP TO LDG-QUAY-8) (EAST TO LDG-QUAY-4 IF LDG-QUAY-8-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT LDG-QUAY-9-FIX (IN LDG-QUAY-9) (DESC "worn turnplate")
 (SYNONYM TURNPLATE PORTAL) (ADJECTIVE WORN EXIT) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-QUAY-9-FIX-F)>

; The workers' rooms

<ROOM LDG-CREW-1 (IN ROOMS) (DESC "Drying Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The drying room smells of soap except for a darning hoop crossed with white thread. The Relief Desk is to the east, with the Cloakroom to the west.")
 (EAST TO LDG-CREW-2) (WEST TO CLOAKROOM)>
<OBJECT LDG-CREW-1-FIX (IN LDG-CREW-1) (DESC "darning hoop")
 (SYNONYM HOOP RING) (ADJECTIVE DARNING WOODEN) (FLAGS NDESCBIT)
 (ACTION LDG-CREW-1-FIX-F)>

<ROOM LDG-CREW-2 (IN ROOMS) (DESC "Relief Desk") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-CREW-2-LOOK)
 (WEST TO LDG-CREW-1) (DOWN TO LDG-CREW-3) (NE TO LDG-CREW-9 IF LDG-CREW-8-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT LDG-CREW-2-FIX (IN LDG-CREW-2) (DESC "wage card")
 (SYNONYM CARD DOCKET) (ADJECTIVE WAGE BATTERED) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-CREW-2-FIX-F)>

<ROOM LDG-CREW-3 (IN ROOMS) (DESC "Laundry Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is a thin white chalk bar on the outermost laundry step and shoe polish on all the others. The Break Room is to the east. The Relief Desk is above.")
 (UP TO LDG-CREW-2) (EAST TO LDG-CREW-4)>
<OBJECT LDG-CREW-3-FIX (IN LDG-CREW-3) (DESC "white chalk bar")
 (SYNONYM BAR CHALK) (ADJECTIVE WHITE DISPATCH CHALK) (FLAGS NDESCBIT)
 (ACTION LDG-CREW-3-FIX-F)>

<ROOM LDG-CREW-4 (IN ROOMS) (DESC "Break Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "One accordion shelf spreads the width of the break room so nobody can lean over an opened page unseen. The Laundry Steps are to the west, with the Window by the Bell to the north. A narrow door leads east to the witness passage.")
 (WEST TO LDG-CREW-3) (NORTH TO LDG-CREW-5) (EAST TO LDG-WITNESS-DOOR)>
<OBJECT LDG-CREW-4-FIX (IN LDG-CREW-4) (DESC "accordion shelf")
 (SYNONYM SHELF ACCORDION) (ADJECTIVE ACCORDION PAPER) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-CREW-4-FIX-F)>

<ROOM LDG-CREW-5 (IN ROOMS) (DESC "Window by the Bell") (FLAGS RLANDBIT ONBIT)
 (LDESC "The enamel lid trembles whenever someone comes up the stairs. The tea has not been touched. The Break Room is to the south. The Porters' Stair continues up.")
 (SOUTH TO LDG-CREW-4) (UP TO LDG-CREW-6)>
<OBJECT LDG-CREW-5-FIX (IN LDG-CREW-5) (DESC "enamel lid")
 (SYNONYM LID URN) (ADJECTIVE TEA ENAMEL URN) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-CREW-5-FIX-F)>

<ROOM LDG-CREW-6 (IN ROOMS) (DESC "Porters' Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "A loose bootplate keeps up a knock of its own as the building settles. The Piecework Alcove is to the east. The Window by the Bell is below.")
 (DOWN TO LDG-CREW-5) (EAST TO LDG-CREW-7)>
<OBJECT LDG-CREW-6-FIX (IN LDG-CREW-6) (DESC "loose bootplate")
 (SYNONYM BOOTPLATE PLATE) (ADJECTIVE LOOSE IRON) (FLAGS NDESCBIT)
 (ACTION LDG-CREW-6-FIX-F)>

<ROOM LDG-CREW-7 (IN ROOMS) (DESC "Piecework Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "The overtime wheel advances a click when the wall shakes but always falls back to the same division. The Porters' Stair stands to the west, with the Staff Postroom to the south.")
 (WEST TO LDG-CREW-6) (SOUTH TO LDG-CREW-8)>
<OBJECT LDG-CREW-7-FIX (IN LDG-CREW-7) (DESC "overtime wheel")
 (SYNONYM WHEEL DIAL) (ADJECTIVE OVERTIME BRASS) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-CREW-7-FIX-F)>

<ROOM LDG-CREW-8 (IN ROOMS) (DESC "Staff Postroom") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-CREW-8-LOOK)
 (NORTH TO LDG-CREW-7) (UP TO LDG-CREW-9)
 (SW TO LDG-FILE-9 IF LDG-FILE-6-USED ELSE "Only an authenticated addendum lets you use this corridor to the staff postroom.")>
<OBJECT LDG-CREW-8-FIX (IN LDG-CREW-8) (DESC "union tube")
 (SYNONYM TUBE CAPSULE) (ADJECTIVE UNION TIN) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-CREW-8-FIX-F)>

<ROOM LDG-CREW-9 (IN ROOMS) (DESC "Return Landing") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-CREW-9-LOOK)
 (DOWN TO LDG-CREW-8) (SW TO LDG-CREW-2 IF LDG-CREW-8-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT LDG-CREW-9-FIX (IN LDG-CREW-9) (DESC "wooden whistle")
 (SYNONYM WHISTLE PIPE) (ADJECTIVE WOODEN NICKED) (FLAGS NDESCBIT)
 (ACTION LDG-CREW-9-FIX-F)>

; The independent clocks

<ROOM LDG-PULSE-1 (IN ROOMS) (DESC "Regulator Shop") (FLAGS RLANDBIT ONBIT)
 (LDESC "A spring catch shines on a pendulum that has stopped just short of the case. The Clock Vise is to the west, with the Weigh Room to the east.")
 (WEST TO LDG-PULSE-2) (EAST TO SCALEHOUSE)>
<OBJECT LDG-PULSE-1-FIX (IN LDG-PULSE-1) (DESC "pendulum catch")
 (SYNONYM CATCH CLIP) (ADJECTIVE PENDULUM SPRING) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-1-FIX-F)>

<ROOM LDG-PULSE-2 (IN ROOMS) (DESC "Clock Vise") (FLAGS RLANDBIT ONBIT)
 (LDESC "A square minute socket is clamped loose in the vise, perfectly clean of the rest of the shop's grease. The Regulator Shop is to the east, with the Governor Steps to the north. The Tone Pipe is above.")
 (EAST TO LDG-PULSE-1) (NORTH TO LDG-PULSE-3) (UP TO LDG-PULSE-4)>
<OBJECT LDG-PULSE-2-FIX (IN LDG-PULSE-2) (DESC "minute socket")
 (SYNONYM SOCKET SPINDLE) (ADJECTIVE MINUTE SQUARE) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-2-FIX-F)>

<ROOM LDG-PULSE-3 (IN ROOMS) (DESC "Governor Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "The amber rotor creeps in well-governed quarter turns. The big steps around it seem slow by comparison. The Clock Vise is to the south, with the Pulse Bench to the west.")
 (SOUTH TO LDG-PULSE-2) (WEST TO LDG-PULSE-5)>
<OBJECT LDG-PULSE-3-FIX (IN LDG-PULSE-3) (DESC "amber rotor")
 (SYNONYM ROTOR VANE) (ADJECTIVE AMBER CENTRIFUGAL) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-3-FIX-F)>

<ROOM LDG-PULSE-4 (IN ROOMS) (DESC "Tone Pipe") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-PULSE-4-LOOK)
 (DOWN TO LDG-PULSE-2) (NORTH TO LDG-PULSE-9 IF LDG-PULSE-7-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT LDG-PULSE-4-FIX (IN LDG-PULSE-4) (DESC "tone striker")
 (SYNONYM STRIKER HAMMER) (ADJECTIVE TONE WIRE) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-4-FIX-F)>

<ROOM LDG-PULSE-5 (IN ROOMS) (DESC "Pulse Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "The printer comb is balanced on one brass tooth at the far end of the bench. The Governor Steps are to the east. The Cable Return is below.")
 (EAST TO LDG-PULSE-3) (DOWN TO LDG-PULSE-6)>
<OBJECT LDG-PULSE-5-FIX (IN LDG-PULSE-5) (DESC "printer comb")
 (SYNONYM COMB TEETH) (ADJECTIVE PRINTER BRASS) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-5-FIX-F)>

<ROOM LDG-PULSE-6 (IN ROOMS) (DESC "Cable Return") (FLAGS RLANDBIT ONBIT)
 (LDESC "A green flange has been sealed with living moss, apparently the one material that will swell in just the right weather. Recorder's Landing is to the north. The Pulse Bench is above.")
 (UP TO LDG-PULSE-5) (NORTH TO LDG-PULSE-7)>
<OBJECT LDG-PULSE-6-FIX (IN LDG-PULSE-6) (DESC "moss gasket")
 (SYNONYM GASKET FLANGE) (ADJECTIVE MOSS GREEN) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-6-FIX-F)>

<ROOM LDG-PULSE-7 (IN ROOMS) (DESC "Recorder's Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "Punched tape runs down the landing and curls softly against the wall like the strip at the scale. The Cable Return is to the south, with the Quiet Dial to the west.")
 (SOUTH TO LDG-PULSE-6) (WEST TO LDG-PULSE-8)>
<OBJECT LDG-PULSE-7-FIX (IN LDG-PULSE-7) (DESC "punched tape")
 (SYNONYM TAPE RIBBON) (ADJECTIVE PUNCHED TIME) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-7-FIX-F)>
<OBJECT LDG-PULSE-IMPRESSION (IN LDG-PULSE-7) (DESC "pulse impression")
 (SYNONYM IMPRESSION COPY) (ADJECTIVE PULSE INKED) (FLAGS TAKEBIT READBIT INVISIBLE)
 (SIZE 2) (ACTION LDG-PULSE-IMPRESSION-F)
 (FDESC "An inked pulse impression is tucked into the end of the punching tape.")>


<ROOM LDG-PULSE-8 (IN ROOMS) (DESC "Quiet Dial") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stop dial sits behind soundproof felt that doesn't quite reach the floor. Recorder's Landing is to the east. The Proof Window is above.")
 (EAST TO LDG-PULSE-7) (UP TO LDG-PULSE-9)>
<OBJECT LDG-PULSE-8-FIX (IN LDG-PULSE-8) (DESC "stop dial")
 (SYNONYM DIAL BEZEL) (ADJECTIVE STOP TESTING) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-PULSE-8-FIX-F)>

<ROOM LDG-PULSE-9 (IN ROOMS) (DESC "Proof Window") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-PULSE-9-LOOK)
 (DOWN TO LDG-PULSE-8) (SOUTH TO LDG-PULSE-4 IF LDG-PULSE-7-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT LDG-PULSE-9-FIX (IN LDG-PULSE-9) (DESC "calibrated slide")
 (SYNONYM SLIDE GLASS) (ADJECTIVE CALIBRATED EVIDENCE) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-9-FIX-F)>

; Arbitration offices

<ROOM LDG-FILE-1 (IN ROOMS) (DESC "Filing Lobby") (FLAGS RLANDBIT ONBIT)
 (LDESC "A lockbox docket presses a dry rectangle into the filing-lobby carpet. The Copying Seat is to the east, with the Records Room to the west.")
 (EAST TO LDG-FILE-2) (WEST TO RECORDS)>
<OBJECT LDG-FILE-1-FIX (IN LDG-FILE-1) (DESC "lockbox docket")
 (SYNONYM DOCKET SLEEVE) (ADJECTIVE LOCKBOX ARCHIVE) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-FILE-1-FIX-F)>

<ROOM LDG-FILE-2 (IN ROOMS) (DESC "Copying Seat") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-FILE-2-LOOK)
 (WEST TO LDG-FILE-1) (SOUTH TO LDG-FILE-3) (NORTH TO LDG-FILE-9 IF LDG-FILE-6-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT LDG-FILE-2-FIX (IN LDG-FILE-2) (DESC "double carbon")
 (SYNONYM CARBON SHEET) (ADJECTIVE DOUBLE COPYING) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-FILE-2-FIX-F)>

<ROOM LDG-FILE-3 (IN ROOMS) (DESC "Mandate Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A clause is rolled into a narrow scroll of the same red as the panel screen. The Copying Seat is to the north, with the Copper Vent to the east.")
 (NORTH TO LDG-FILE-2) (EAST TO LDG-FILE-4)>
<OBJECT LDG-FILE-3-FIX (IN LDG-FILE-3) (DESC "shutters clause")
 (SYNONYM CLAUSE SCROLL) (ADJECTIVE SHUTTERS NARROW) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-FILE-3-FIX-F)>

<ROOM LDG-FILE-4 (IN ROOMS) (DESC "Copper Vent") (FLAGS RLANDBIT ONBIT)
 (LDESC "A copper grille angles air toward papers drying on hooks in the arbitration rooms. The Mandate Landing is to the west. The Red Thread Room is above.")
 (WEST TO LDG-FILE-3) (UP TO LDG-FILE-5)>
<OBJECT LDG-FILE-4-FIX (IN LDG-FILE-4) (DESC "vent grille")
 (SYNONYM GRILLE GRATE) (ADJECTIVE VENT COPPER) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-FILE-4-FIX-F)>

<ROOM LDG-FILE-5 (IN ROOMS) (DESC "Red Thread Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "A red tie lies untied exactly wide enough to admit a one-page correction. Binder's Shelf is to the northeast. The Copper Vent is below.")
 (DOWN TO LDG-FILE-4) (NE TO LDG-FILE-6)>
<OBJECT LDG-FILE-5-FIX (IN LDG-FILE-5) (DESC "fine red tie")
 (SYNONYM TIE THREAD) (ADJECTIVE FINE RED) (FLAGS NDESCBIT)
 (ACTION LDG-FILE-5-FIX-F)>

<ROOM LDG-FILE-6 (IN ROOMS) (DESC "Binder's Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bronze clasp die has a polished handle and a face rough with old red wax. The Red Thread Room is to the southwest. The Window Seat Archive is below.")
 (SW TO LDG-FILE-5) (DOWN TO LDG-FILE-7)>
<OBJECT LDG-FILE-6-FIX (IN LDG-FILE-6) (DESC "clasp die")
 (SYNONYM DIE STAMP) (ADJECTIVE CLASP BRONZE) (FLAGS NDESCBIT)
 (ACTION LDG-FILE-6-FIX-F)>

<ROOM LDG-FILE-7 (IN ROOMS) (DESC "Window Seat Archive") (FLAGS RLANDBIT ONBIT)
 (LDESC "Four private ticks on the cabinet tally end against a grin of missing veneer. The Faded Bench is to the north. Binder's Shelf is above. A low passage leads east to the copy hatch.")
 (UP TO LDG-FILE-6) (NORTH TO LDG-FILE-8) (EAST TO LDG-COPY-HATCH)>
<OBJECT LDG-FILE-7-FIX (IN LDG-FILE-7) (DESC "cabinet tally")
 (SYNONYM TALLY TICKS) (ADJECTIVE CABINET PRIVATE) (FLAGS NDESCBIT)
 (ACTION LDG-FILE-7-FIX-F)>

<ROOM LDG-FILE-8 (IN ROOMS) (DESC "Faded Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "A blank line runs through the faded bench's unused exhibit strip. The Window Seat Archive is to the south, with Arbitrator's Return to the west.")
 (SOUTH TO LDG-FILE-7) (WEST TO LDG-FILE-9)>
<OBJECT LDG-FILE-8-FIX (IN LDG-FILE-8) (DESC "empty name line")
 (SYNONYM LINE BLANK) (ADJECTIVE EMPTY SEALED NAME) (FLAGS NDESCBIT)
 (ACTION LDG-FILE-8-FIX-F)>

<ROOM LDG-FILE-9 (IN ROOMS) (DESC "Arbitrator's Return") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-FILE-9-LOOK)
 (EAST TO LDG-FILE-8) (SOUTH TO LDG-FILE-2 IF LDG-FILE-6-USED ELSE "The connecting way is still closed. Take the open way around.")
 (NE TO LDG-CREW-8 IF LDG-FILE-6-USED ELSE "Only an authenticated addendum lets you use this corridor to the staff postroom.")>
<OBJECT LDG-FILE-9-FIX (IN LDG-FILE-9) (DESC "posted addendum")
 (SYNONYM ADDENDUM CARD) (ADJECTIVE POSTED SIGNED) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-FILE-9-FIX-F)>

; Packing and the false seal

<ROOM LDG-PACK-1 (IN ROOMS) (DESC "Sample Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "A fluted hinge template quivers on a narrow bench with every draught through the transit cage. The Pin Bath is to the north, with the Transit Cage to the south.")
 (NORTH TO LDG-PACK-2) (SOUTH TO CAGE)>
<OBJECT LDG-PACK-1-FIX (IN LDG-PACK-1) (DESC "fluted template")
 (SYNONYM TEMPLATE PATTERN) (ADJECTIVE FLUTED HINGE) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-PACK-1-FIX-F)>

<ROOM LDG-PACK-2 (IN ROOMS) (DESC "Pin Bath") (FLAGS RLANDBIT ONBIT)
 (LDESC "The orange oilpot carries a sharp smell even with its lid down. The Sample Bench is to the south, with the Double Form to the north.")
 (SOUTH TO LDG-PACK-1) (NORTH TO LDG-PACK-3)>
<OBJECT LDG-PACK-2-FIX (IN LDG-PACK-2) (DESC "orange oilpot")
 (SYNONYM OILPOT POT) (ADJECTIVE ORANGE GLASS) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-PACK-2-FIX-F)>

<ROOM LDG-PACK-3 (IN ROOMS) (DESC "Double Form") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-PACK-3-LOOK)
 (SOUTH TO LDG-PACK-2) (WEST TO LDG-PACK-4) (NE TO LDG-PACK-9 IF LDG-PACK-6-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT LDG-PACK-3-FIX (IN LDG-PACK-3) (DESC "wooden backing")
 (SYNONYM BACKING BLOCK) (ADJECTIVE WOODEN PARCEL) (FLAGS NDESCBIT)
 (ACTION LDG-PACK-3-FIX-F)>

<ROOM LDG-PACK-4 (IN ROOMS) (DESC "Wax Sample Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The yellow rosette is crisp at one edge, shallow at the other. The Double Form is to the east. The Packing Loom is above.")
 (EAST TO LDG-PACK-3) (UP TO LDG-PACK-5)>
<OBJECT LDG-PACK-4-FIX (IN LDG-PACK-4) (DESC "pressed rosette")
 (SYNONYM ROSETTE WAX) (ADJECTIVE PRESSED YELLOW) (FLAGS NDESCBIT)
 (ACTION LDG-PACK-4-FIX-F)>

<ROOM LDG-PACK-5 (IN ROOMS) (DESC "Packing Loom") (FLAGS RLANDBIT ONBIT)
 (LDESC "A felt stretcher keeps a square of material at the size of an open sleeve. The Testing Table is to the northeast. The Wax Sample Room is below.")
 (DOWN TO LDG-PACK-4) (NE TO LDG-PACK-6)>
<OBJECT LDG-PACK-5-FIX (IN LDG-PACK-5) (DESC "felt stretcher")
 (SYNONYM STRETCHER FRAME) (ADJECTIVE FELT WOODEN) (FLAGS NDESCBIT)
 (ACTION LDG-PACK-5-FIX-F)>

<ROOM LDG-PACK-6 (IN ROOMS) (DESC "Testing Table") (FLAGS RLANDBIT ONBIT)
 (LDESC "At the testing table, a chalk trial board stands so low that a scratch needn't be visible from the door. The Packing Loom is to the southwest, with the Sacking Stair to the east.")
 (SW TO LDG-PACK-5) (EAST TO LDG-PACK-7)>
<OBJECT LDG-PACK-6-FIX (IN LDG-PACK-6) (DESC "trial board")
 (SYNONYM BOARD CHALKBOARD CHALK) (ADJECTIVE CHALK TRIAL) (FLAGS NDESCBIT)
 (ACTION LDG-PACK-6-FIX-F)>

<ROOM LDG-PACK-7 (IN ROOMS) (DESC "Sacking Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "A packing strap holds a door open on a stair that no carriage could climb. The Testing Table is to the west. The Assay Window is above.")
 (WEST TO LDG-PACK-6) (UP TO LDG-PACK-8)>
<OBJECT LDG-PACK-7-FIX (IN LDG-PACK-7) (DESC "packing strap")
 (SYNONYM STRAP BAND) (ADJECTIVE PACKING CANVAS) (FLAGS NDESCBIT)
 (ACTION LDG-PACK-7-FIX-F)>

<ROOM LDG-PACK-8 (IN ROOMS) (DESC "Assay Window") (FLAGS RLANDBIT ONBIT)
 (LDESC "A narrow brass profile places a shadow just the length of Orr’s sleeve on the assay window. The Release Counter is to the east. The Sacking Stair continues down.")
 (DOWN TO LDG-PACK-7) (EAST TO LDG-PACK-9)>
<OBJECT LDG-PACK-8-FIX (IN LDG-PACK-8) (DESC "brass profile")
 (SYNONYM PROFILE SILHOUETTE) (ADJECTIVE BRASS NARROW) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-PACK-8-FIX-F)>

<ROOM LDG-PACK-9 (IN ROOMS) (DESC "Release Counter") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-PACK-9-LOOK)
 (WEST TO LDG-PACK-8) (SW TO LDG-PACK-3 IF LDG-PACK-6-USED ELSE "The connecting way is still closed. Take the open way around.")
 (NW TO LDG-DAWN-9 IF LDG-DAWN-8-USED ELSE "The return lane is shut until disputed consignments are separated from accepted loads.")>
<OBJECT LDG-PACK-9-FIX (IN LDG-PACK-9) (DESC "dented practice latch")
 (SYNONYM LATCH CATCH) (ADJECTIVE DENTED PRACTICE) (FLAGS NDESCBIT)
 (ACTION LDG-PACK-9-FIX-F)>

; The bidders' parlours

<ROOM LDG-BID-1 (IN ROOMS) (DESC "Tally Lobby") (FLAGS RLANDBIT ONBIT)
 (LDESC "A copper reservation tag is clipped beneath the public copy of the viewing allocation. The Side Parlour is to the north, with the Public Registry to the south.")
 (NORTH TO LDG-BID-2) (SOUTH TO REGISTRY)>
<OBJECT LDG-BID-1-FIX (IN LDG-BID-1) (DESC "copper reservation")
 (SYNONYM RESERVATION TAG) (ADJECTIVE COPPER STAMPED) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-BID-1-FIX-F)>

<ROOM LDG-BID-2 (IN ROOMS) (DESC "Side Parlour") (FLAGS RLANDBIT ONBIT)
 (LDESC "The blue enamel opera glasses are resting on a saucer where their owner forgot to keep watching. The Tally Lobby is to the south, with the Registry Overlook to the west.")
 (SOUTH TO LDG-BID-1) (WEST TO LDG-BID-3)>
<OBJECT LDG-BID-2-FIX (IN LDG-BID-2) (DESC "blue opera glasses")
 (SYNONYM GLASSES LORGNETTE) (ADJECTIVE BLUE ENAMEL OPERA) (FLAGS NDESCBIT CONTBIT PLURALBIT)
 (ACTION LDG-BID-2-FIX-F)>

<ROOM LDG-BID-3 (IN ROOMS) (DESC "Registry Overlook") (FLAGS RLANDBIT ONBIT)
 (LDESC "A pleated viewing screen lets rain shadows move across its back without worrying the paper records. The Side Parlour is to the east. Auctioneer's Spare Room is above.")
 (EAST TO LDG-BID-2) (UP TO LDG-BID-4)>
<OBJECT LDG-BID-3-FIX (IN LDG-BID-3) (DESC "viewing screen")
 (SYNONYM SCREEN PARTITION) (ADJECTIVE VIEWING PLEATED) (FLAGS NDESCBIT)
 (ACTION LDG-BID-3-FIX-F)>

<ROOM LDG-BID-4 (IN ROOMS) (DESC "Auctioneer's Spare Room") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-BID-4-LOOK)
 (DOWN TO LDG-BID-3) (NORTH TO LDG-BID-5) (SW TO LDG-BID-9 IF LDG-BID-7-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT LDG-BID-4-FIX (IN LDG-BID-4) (DESC "paper rostrum")
 (SYNONYM ROSTRUM STAND) (ADJECTIVE PAPER PODIUM) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-BID-4-FIX-F)>

<ROOM LDG-BID-5 (IN ROOMS) (DESC "Inspection Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A folded blue guarantee is inside the iron lip of a break in the stairs. Auctioneer's Spare Room is to the south, with Clerk's Side Room to the west.")
 (SOUTH TO LDG-BID-4) (WEST TO LDG-BID-6)>
<OBJECT LDG-BID-5-FIX (IN LDG-BID-5) (DESC "blue guarantee")
 (SYNONYM GUARANTEE SLIP) (ADJECTIVE BLUE FOLDED) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-BID-5-FIX-F)>

<ROOM LDG-BID-6 (IN ROOMS) (DESC "Clerk's Side Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The calling slate holds two columns. In the near-dark the later one looks surprisingly like the first. The Inspection Landing is to the east, with the Parlour Sink to the north. The Small Contract Room is below.")
 (EAST TO LDG-BID-5) (DOWN TO LDG-BID-7) (NORTH TO LDG-BID-8)>
<OBJECT LDG-BID-6-FIX (IN LDG-BID-6) (DESC "calling slate")
 (SYNONYM SLATE BOARD) (ADJECTIVE CALLING SLATE) (FLAGS NDESCBIT)
 (ACTION LDG-BID-6-FIX-F)>

<ROOM LDG-BID-7 (IN ROOMS) (DESC "Small Contract Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "A little silver dealer's clasp joins two copies of a contract. The earlier copy is not the one on top. The way leads up to Clerk's Side Room.")
 (UP TO LDG-BID-6)>
<OBJECT LDG-BID-7-FIX (IN LDG-BID-7) (DESC "silver clasp")
 (SYNONYM CLASP CATCH) (ADJECTIVE DEALER SILVER) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-BID-7-FIX-F)>

<ROOM LDG-BID-8 (IN ROOMS) (DESC "Parlour Sink") (FLAGS RLANDBIT ONBIT)
 (LDESC "The dried brush has been rinsed just enough that its bristles don't quite lie down. Clerk's Side Room is to the south, with the Overlook Return to the west.")
 (SOUTH TO LDG-BID-6) (WEST TO LDG-BID-9)>
<OBJECT LDG-BID-8-FIX (IN LDG-BID-8) (DESC "dried brush")
 (SYNONYM BRUSH BRISTLES) (ADJECTIVE DRIED SOFT) (FLAGS NDESCBIT)
 (ACTION LDG-BID-8-FIX-F)>

<ROOM LDG-BID-9 (IN ROOMS) (DESC "Overlook Return") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-BID-9-LOOK)
 (EAST TO LDG-BID-8) (NE TO LDG-BID-4 IF LDG-BID-7-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT LDG-BID-9-FIX (IN LDG-BID-9) (DESC "muted schedule")
 (SYNONYM SCHEDULE CHART) (ADJECTIVE MUTED WITNESS) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-BID-9-FIX-F)>

; The morning launch annex

<ROOM LDG-DAWN-1 (IN ROOMS) (DESC "Dispatch Concourse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Coarse rope snakes down into the morning dispatch concourse where the dispatch bell is too small for a ship to hear. The Sorting Table is to the east, with the Public Registry to the west.")
 (EAST TO LDG-DAWN-2) (WEST TO REGISTRY)>
<OBJECT LDG-DAWN-1-FIX (IN LDG-DAWN-1) (DESC "morning bell rope")
 (SYNONYM ROPE LANYARD) (ADJECTIVE MORNING LONG BELL) (FLAGS NDESCBIT)
 (ACTION LDG-DAWN-1-FIX-F)>

<ROOM LDG-DAWN-2 (IN ROOMS) (DESC "Sorting Table") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-DAWN-2-LOOK)
 (WEST TO LDG-DAWN-1) (SOUTH TO LDG-DAWN-3) (NE TO LDG-DAWN-9 IF LDG-DAWN-8-USED ELSE "The connecting way is still closed. Take the open way around.")>
<OBJECT LDG-DAWN-2-FIX (IN LDG-DAWN-2) (DESC "divided tray")
 (SYNONYM TRAY COMPARTMENTS) (ADJECTIVE DIVIDED FELT) (FLAGS NDESCBIT)
 (ACTION LDG-DAWN-2-FIX-F)>

<ROOM LDG-DAWN-3 (IN ROOMS) (DESC "Sack Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Every carrier band is hung flat in the sack room except one with no knot. The Sorting Table is to the north. The Floodlit Stair continues up.")
 (NORTH TO LDG-DAWN-2) (UP TO LDG-DAWN-4)>
<OBJECT LDG-DAWN-3-FIX (IN LDG-DAWN-3) (DESC "carrier band")
 (SYNONYM BAND RIBBON) (ADJECTIVE CARRIER LINEN) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-DAWN-3-FIX-F)>

<ROOM LDG-DAWN-4 (IN ROOMS) (DESC "Floodlit Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "A hooded outside lantern can reach the steps without lighting anyone inside the annex. The Landing of Empty Hooks is to the east. The Sack Room is below.")
 (DOWN TO LDG-DAWN-3) (EAST TO LDG-DAWN-5)>
<OBJECT LDG-DAWN-4-FIX (IN LDG-DAWN-4) (DESC "hooded lantern")
 (SYNONYM LANTERN LAMP) (ADJECTIVE HOODED OUTSIDE) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-DAWN-4-FIX-F)>

<ROOM LDG-DAWN-5 (IN ROOMS) (DESC "Landing of Empty Hooks") (FLAGS RLANDBIT ONBIT)
 (LDESC "An empty place in the dispatch tag rail has the brightness of work left undone. The way forks west to the Floodlit Stair and south to the Forward Registers.")
 (WEST TO LDG-DAWN-4) (SOUTH TO LDG-DAWN-6)>
<OBJECT LDG-DAWN-5-FIX (IN LDG-DAWN-5) (DESC "absent dispatch tag")
 (SYNONYM TAG PLATE) (ADJECTIVE ABSENT DISPATCH) (FLAGS NDESCBIT)
 (ACTION LDG-DAWN-5-FIX-F)>

<ROOM LDG-DAWN-6 (IN ROOMS) (DESC "Forward Registers") (FLAGS RLANDBIT ONBIT)
 (LDESC "A plain receipt book on a cord is the only paper out here that can't be put inside a coat. The Landing of Empty Hooks is to the north. The Witness Rail is above.")
 (NORTH TO LDG-DAWN-5) (UP TO LDG-DAWN-7)>
<OBJECT LDG-DAWN-6-FIX (IN LDG-DAWN-6) (DESC "plain receipt book")
 (SYNONYM RECEIPT BOOK) (ADJECTIVE PLAIN FORWARDING RECEIPT) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-DAWN-6-FIX-F)>

<ROOM LDG-DAWN-7 (IN ROOMS) (DESC "Witness Rail") (FLAGS RLANDBIT ONBIT)
 (LDESC "A tallow marker prevents a coat lining from moving in a little draft over the rail. The Holding Turn is to the west. The Forward Registers is below.")
 (DOWN TO LDG-DAWN-6) (WEST TO LDG-DAWN-8)>
<OBJECT LDG-DAWN-7-FIX (IN LDG-DAWN-7) (DESC "tallow marker")
 (SYNONYM MARKER STUMP) (ADJECTIVE TALLOW WAX) (FLAGS NDESCBIT)
 (ACTION LDG-DAWN-7-FIX-F)>

<ROOM LDG-DAWN-8 (IN ROOMS) (DESC "Holding Turn") (FLAGS RLANDBIT ONBIT)
 (LDESC "The double catch at the holding turn is bright only where paper will pass through. The Witness Rail is to the east, with the Departure Arch to the north.")
 (EAST TO LDG-DAWN-7) (NORTH TO LDG-DAWN-9)>
<OBJECT LDG-DAWN-8-FIX (IN LDG-DAWN-8) (DESC "double catch")
 (SYNONYM CATCH LATCH) (ADJECTIVE DOUBLE BRASS) (FLAGS NDESCBIT)
 (ACTION LDG-DAWN-8-FIX-F)>

<ROOM LDG-DAWN-9 (IN ROOMS) (DESC "Departure Arch") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-DAWN-9-LOOK)
 (SOUTH TO LDG-DAWN-8) (SW TO LDG-DAWN-2 IF LDG-DAWN-8-USED ELSE "The connecting way is still closed. Take the open way around.")
 (SE TO LDG-PACK-9 IF LDG-DAWN-8-USED ELSE "The return lane is shut until disputed consignments are separated from accepted loads.")>
<OBJECT LDG-DAWN-9-FIX (IN LDG-DAWN-9) (DESC "dawn shutter")
 (SYNONYM SHUTTER GATE) (ADJECTIVE DAWN THIN) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-DAWN-9-FIX-F)>

;"Witness passage. The same wall can be walked around from either old district."
<ROOM LDG-WITNESS-DOOR (IN ROOMS) (DESC "Witness Door") (FLAGS RLANDBIT ONBIT)
 (LDESC "Handprints darken the wall at a child's shoulder height. An old notice hangs beside the door. The marks lead north to the lookout. The break room is west.")
 (WEST TO LDG-CREW-4) (NORTH TO LDG-WITNESS-LOOKOUT)>
<OBJECT LDG-WITNESS-NOTICE (IN LDG-WITNESS-DOOR) (DESC "door notice")
 (SYNONYM NOTICE PIN) (ADJECTIVE DOOR PINNED) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-WITNESS-NOTICE-F)>

<ROOM LDG-WITNESS-LOOKOUT (IN ROOMS) (DESC "Witness Lookout") (FLAGS RLANDBIT ONBIT) (GLOBAL LDG-WITNESS-SLOT)
 (ACTION LDG-WITNESS-LOOKOUT-F)
 (SOUTH TO LDG-WITNESS-DOOR) (EAST TO LDG-DAMP-TURN)>
<OBJECT LDG-WITNESS-SLOT (IN LOCAL-GLOBALS) (DESC "sight slot")
 (SYNONYM SLOT APERTURE SLIT) (ADJECTIVE SIGHT NARROW) (FLAGS NDESCBIT)
 (ACTION LDG-WITNESS-SLOT-F)>
<OBJECT LDG-NELL (IN LDG-WITNESS-LOOKOUT) (DESC "Nell")
 (SYNONYM NELL RUNNER GIRL) (ADJECTIVE JUNIOR) (FLAGS NDESCBIT ACTORBIT)
 (ACTION LDG-NELL-F)>
<OBJECT LDG-INITIAL-SLIP (IN LDG-WITNESS-LOOKOUT) (DESC "draft statement")
 (SYNONYM DRAFT STATEMENT) (ADJECTIVE UNSIGNED DRAFT) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-INITIAL-SLIP-F)>

<ROOM LDG-DAMP-TURN (IN ROOMS) (DESC "Damp Turn") (FLAGS RLANDBIT ONBIT)
 (LDESC "The wall turns here; the varnish stops where two wet doorframes meet. The lookout is west, and a set of shoe-scraped treads leads down behind the wall.")
 (WEST TO LDG-WITNESS-LOOKOUT) (DOWN TO LDG-SHIFT-STAIR)>
<OBJECT LDG-VARNISH (IN LDG-DAMP-TURN) (DESC "rust streak")
 (SYNONYM STREAK STAIN VARNISH) (ADJECTIVE RUST ORANGE) (FLAGS NDESCBIT)
 (ACTION LDG-VARNISH-F)>

<ROOM LDG-SHIFT-STAIR (IN ROOMS) (DESC "Shift Stair") (FLAGS RLANDBIT ONBIT) (GLOBAL LDG-WITNESS-SLOT)
 (LDESC "Two steps have a polished stripe along the outside edge. Over the stripe someone has fitted a short handrail, much lower than an adult needs. The turn is up; the airing bay is east.")
 (UP TO LDG-DAMP-TURN) (EAST TO LDG-AIRING-BAY)>
<OBJECT LDG-WITNESS-RAIL (IN LDG-SHIFT-STAIR) (DESC "low handrail")
 (SYNONYM HANDRAIL RAIL STRIPE) (ADJECTIVE LOW SHORT) (FLAGS NDESCBIT)
 (ACTION LDG-WITNESS-RAIL-F)>

<ROOM LDG-AIRING-BAY (IN ROOMS) (DESC "Airing Bay") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-AIRING-BAY-F)
 (WEST TO LDG-SHIFT-STAIR) (NORTH TO LDG-COPY-HATCH)>
<OBJECT LDG-AIRING-ARM (IN LDG-AIRING-BAY) (DESC "swinging rack")
 (SYNONYM RACK ARM PEG SLEEVE COVER) (ADJECTIVE SWINGING DRYING GREY) (FLAGS NDESCBIT)
 (ACTION LDG-AIRING-ARM-F)>

<ROOM LDG-COPY-HATCH (IN ROOMS) (DESC "Copy Hatch") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-COPY-HATCH-F)
 (SOUTH TO LDG-AIRING-BAY) (WEST TO LDG-FILE-7)>
<OBJECT LDG-COPY-LEDGE (IN LDG-COPY-HATCH) (DESC "copy ledge")
 (SYNONYM LEDGE HATCH SILL) (ADJECTIVE COPY STONE) (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT)
 (ACTION LDG-COPY-LEDGE-F)>
<OBJECT LDG-NELL-COPY (IN LDG-COPY-HATCH) (DESC "corrected witness copy")
 (SYNONYM COPY ACCOUNT) (ADJECTIVE CORRECTED WITNESS FOLDED) (FLAGS TAKEBIT READBIT INVISIBLE)
 (ACTION LDG-NELL-COPY-F)>
