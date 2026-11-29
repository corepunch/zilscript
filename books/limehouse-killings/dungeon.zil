<GLOBAL LH-DEBT-TRACED <>>
<GLOBAL LH-DRUG-PROVED <>>
<GLOBAL LH-DUPLICATE-READ <>>
<GLOBAL LH-FERRY-PROVED <>>
<GLOBAL LH-HOUR <>>
<GLOBAL LH-STAIR-PROVED <>>
<GLOBAL LH-WITNESS-LOGGED <>>

<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT>
<VERSION ZIP>
<CONSTANT RELEASEID 1>

; === GLOBAL FLAGS ===

<GLOBAL GAME-WON <>>
<GLOBAL GAME-LOST <>>
<GLOBAL GAME-ENDED <>>
<GLOBAL STUDY-UNLOCKED <>>
<GLOBAL SECRET-PASSAGE-FOUND <>>
<GLOBAL SECRET-PASSAGE-OPEN <>>
<GLOBAL CIPHER-SOLVED <>>
<GLOBAL CIPHER-STAGE 0>
<GLOBAL POISON-IDENTIFIED <>>
<GLOBAL KILLER-ACCUSED <>>
<GLOBAL CORRECT-ACCUSATION <>>
<GLOBAL INSPECTOR-PRESENT <>>
<GLOBAL EVIDENCE-FOUND 0>
<GLOBAL SUSPECTS-INTERVIEWED 0>
<GLOBAL HUDSON-INTERVIEWED <>>
<GLOBAL LADY-INTERVIEWED <>>
<GLOBAL MORIARTY-INTERVIEWED <>>
<GLOBAL HUDSON-KEY-GIVEN <>>
<GLOBAL HUDSON-MOTIVE-REVEALED <>>
<GLOBAL LADY-ALIBI-CLAIMED <>>
<GLOBAL MORIARTY-POISON-KNOWN <>>
<GLOBAL DEAD-LETTER-FOUND <>>
<GLOBAL KNIFE-FOUND <>>
<GLOBAL LOCKED-BOX-OPENED <>>
<GLOBAL POISON-BOTTLE-FOUND <>>
<GLOBAL SECRET-LEDGER-FOUND <>>
<GLOBAL BANK-STATEMENT-FOUND <>>
<GLOBAL PLAYER-HEALTH 3>
<GLOBAL CASE-ACT 1>
<GLOBAL HUDSON-CONFRONTED <>>
<GLOBAL LADY-CONFRONTED <>>
<GLOBAL MORIARTY-CONFRONTED <>>
<GLOBAL BOX-CLUE-SEEN <>>
<GLOBAL LETTER-PRESENTED <>>
<GLOBAL POISON-PRESENTED <>>
<GLOBAL MOTIVE-PRESENTED <>>
<GLOBAL FOOTPRINT-DETAIL-FOUND <>>
<GLOBAL CABINET-CLUE-SEEN <>>
<GLOBAL WRONG-ATTEMPTS 0>
<GLOBAL BELL-WIRE-PULLED <>>
<GLOBAL SCORE-MAX 65>
<GLOBAL RANKINGS
    <LTABLE "Bystander"
         "Witness"
         "Investigator"
         "Detective"
         "Master Detective">>

; === ROOMS ===

<ROOM ASHWORTH-MANOR-GATE
 (SOUTH TO LH-FOG-LANDING)
      (IN ROOMS)
      (DESC "Ashworth Manor Gate")
      (ACTION GATE-FCN)
      (NORTH TO ASHWORTH-ENTRANCE-HALL)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL FOG GATES PATH)>

<ROOM ASHWORTH-ENTRANCE-HALL
      (IN ROOMS)
      (DESC "Ashworth Manor Entrance Hall")
      (ACTION ENTRANCE-HALL-FCN)
      (NORTH TO STUDY IF STUDY-DOOR IS OPEN ELSE "The study door is closed.")
      (SOUTH TO ASHWORTH-MANOR-GATE)
      (EAST TO LIBRARY)
      (WEST TO DINING-ROOM)
      (DOWN TO KITCHEN)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL CHANDELIER PORTRAITS RUG STUDY-DOOR BELL-WIRE FOG
              CASE-TOPIC EXPERIMENTS-TOPIC POISON-TOPIC)>

<ROOM STUDY
      (IN ROOMS)
      (DESC "Study")
      (ACTION STUDY-FCN)
      (SOUTH TO ASHWORTH-ENTRANCE-HALL IF STUDY-DOOR IS OPEN ELSE "The study door is closed.")
      (SW TO GARDEN IF WINDOW IS OPEN ELSE "The window is closed.")
	  (DOWN TO SECRET-PASSAGE IF CIPHER-SOLVED)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL DESK FIREPLACE WINDOW CHALK-OUTLINE STUDY-DOOR FOG
              MORIARTY-TOPIC HUDSON-NAME ASHWORTH-NAME)>

<ROOM LIBRARY
      (IN ROOMS)
      (DESC "Library")
      (ACTION LIBRARY-FCN)
      (WEST TO ASHWORTH-ENTRANCE-HALL)
      (EAST TO SECRET-PASSAGE IF CIPHER-SOLVED)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL BOOKSHELF READING-DESK FIREPLACE COLORED-MARKERS FOG
              EXPERIMENTS-TOPIC POISON-TOPIC)>

<ROOM DINING-ROOM
      (IN ROOMS)
      (DESC "Dining Room")
      (ACTION DINING-ROOM-FCN)
      (EAST TO ASHWORTH-ENTRANCE-HALL)
      (NORTH TO PANTRY)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL TABLE PORTRAITS WINE-CABINET FOG
              MARRIAGE-TOPIC ALIBI-TOPIC CASE-TOPIC)>

<ROOM KITCHEN
      (IN ROOMS)
      (DESC "Kitchen")
      (ACTION KITCHEN-FCN)
      (UP TO ASHWORTH-ENTRANCE-HALL)
      (WEST TO GARDEN)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL POTS HEARTH SERVANT-BELL DRAWER KETTLE FOG)>

<ROOM GARDEN
 (DOWN TO LH-LOWER-WALL)
      (IN ROOMS)
      (DESC "Garden")
      (ACTION GARDEN-FCN)
      (EAST TO KITCHEN)
      (NORTH TO GREENHOUSE)
      (SOUTH TO SERVANTS-QUARTERS)
	  (NE TO STUDY IF WINDOW IS OPEN ELSE "The study window is closed.")
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL FOUNTAIN HEDGES FOG)>

<ROOM GREENHOUSE
      (IN ROOMS)
      (DESC "Greenhouse")
      (ACTION GREENHOUSE-FCN)
      (SOUTH TO GARDEN)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL PLANTS LABELS BENCH FOG)>

<ROOM SERVANTS-QUARTERS
      (IN ROOMS)
      (DESC "Servants' Quarters")
      (ACTION SERVANTS-QUARTERS-FCN)
      (NORTH TO GARDEN)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL BEDS TRUNK UNIFORMS FOG
              MASTER-TOPIC ALIBI-TOPIC KEY-TOPIC MORIARTY-TOPIC)>

<ROOM SECRET-PASSAGE
      (IN ROOMS)
      (DESC "Secret Passage")
      (ACTION SECRET-PASSAGE-FCN)
      (WEST TO LIBRARY)
      (UP TO STUDY)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL STONE-WALLS COBWEBS DUST FOG)>

<ROOM PANTRY
 (UP TO LH-WOMEN-S-LANDING)
      (IN ROOMS)
      (DESC "Pantry")
      (ACTION PANTRY-FCN)
      (SOUTH TO DINING-ROOM)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL SHELVES FOG)>

;"Keep the late witness room destinations packed before the long fixture list."

<ROOM LH-WATCH-NICHE
 (IN ROOMS) (DESC "Watch Niche") (FLAGS RLANDBIT ONBIT)
 (LDESC "Now and then a stationary tick comes from deep under a brass dial. The Watch Kitchen is to the east, with the Witness Court to the south.")
 (EAST TO LH-WATCH-KITCHEN)
 (SOUTH TO LH-WITNESS-COURT)>
<ROOM LH-WATCH-KITCHEN
 (IN ROOMS) (DESC "Watch Kitchen") (FLAGS RLANDBIT ONBIT)
 (LDESC "A small low kettle sits where a person could warm both hands and still hear the door. The Watch Niche is to the west, with Women's Landing to the east.")
 (WEST TO LH-WATCH-NICHE)
 (EAST TO LH-WOMEN-S-LANDING)>
<ROOM LH-WOMEN-S-LANDING
 (IN ROOMS) (DESC "Women's Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A log cover stands between an upright water barrel and the line where dripping clothes were hung. The Watch Kitchen is to the west, with the Portico Flat to the south. The Brick Arcade runs east. The Pantry is below.")
 (WEST TO LH-WATCH-KITCHEN) (EAST TO LH-BRICK-ARCADE)
 (SOUTH TO LH-PORTICO-FLAT)
 (DOWN TO PANTRY)>
<ROOM LH-WITNESS-COURT
 (IN ROOMS) (DESC "Witness Court") (FLAGS RLANDBIT ONBIT)
 (LDESC "A low glass pane overlooks the pavement. Tape Room is east, Watch Niche north and Work Bench south. The keeper's steps rise northwest.")
 (EAST TO LH-TAPE-ROOM)
 (NORTH TO LH-WATCH-NICHE)
 (SOUTH TO LH-WORK-BENCH)
 (NW TO LH-KEEPER-STEPS)>
<ROOM LH-TAPE-ROOM
 (IN ROOMS) (DESC "Tape Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "In the small rented room a brass guide spoon sits next to a packet of fraying red cotton tape. The Witness Court is to the west, with the Portico Flat to the east.")
 (WEST TO LH-WITNESS-COURT)
 (EAST TO LH-PORTICO-FLAT)>
<ROOM LH-PORTICO-FLAT
 (IN ROOMS) (DESC "Portico Flat") (FLAGS RLANDBIT ONBIT)
 (LDESC "Half of the upper window rises above a cheap curtain that has been let down hard against its ring. The Tape Room is to the west, with Women's Landing to the north. The Delivery Stair stands to the south.")
 (WEST TO LH-TAPE-ROOM)
 (NORTH TO LH-WOMEN-S-LANDING)
 (SOUTH TO LH-DELIVERY-STAIR)>
<ROOM LH-WORK-BENCH
 (IN ROOMS) (DESC "Work Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "Fine thread catches the light from a short window beside a horseshoe-shaped ruled template. The Common Table is to the east, with the Witness Court to the north.")
 (EAST TO LH-COMMON-TABLE)
 (NORTH TO LH-WITNESS-COURT)>
<ROOM LH-COMMON-TABLE
 (IN ROOMS) (DESC "Common Table") (FLAGS RLANDBIT ONBIT)
 (LDESC "A cold patch of the trestle stands in the cone of the lamp. The Work Bench is to the west, with the Delivery Stair to the east.")
 (WEST TO LH-WORK-BENCH)
 (EAST TO LH-DELIVERY-STAIR)>
<ROOM LH-DELIVERY-STAIR
 (IN ROOMS) (DESC "Delivery Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "On the stair landing a brass mailbox has been fixed between two deep holes in the wall. The Common Table is to the west, with the Portico Flat to the north. The Bough Ferry is below.")
 (WEST TO LH-COMMON-TABLE)
 (NORTH TO LH-PORTICO-FLAT)
 (DOWN TO LH-BOUGH-FERRY)>

;"The witness's covered crescent. Connects old routes without imposing a gate."

<OBJECT LH-CRESCENT-WITNESS-TOPIC (IN LOCAL-GLOBALS)
 (DESC "statement") (SYNONYM STATEMENT TESTIMONY)
 (FLAGS NDESCBIT)>

<OBJECT LH-COURT-BLIND
 (IN LOCAL-GLOBALS) (DESC "canvas blind") (SYNONYM BLIND SCREEN)
 (ADJECTIVE CANVAS) (FLAGS NDESCBIT OPENBIT)
 (ACTION LH-COURT-BLIND-F)>

<ROOM LH-LAMP-SLOPE (IN ROOMS) (DESC "Lamp Slope") (FLAGS RLANDBIT ONBIT)
 (LDESC "Lamplight stops about halfway down the bricks, where a cast drain crosses the way. The Lower Wall is east. An awning over the Lithographer's Porch shows to the west; the Lamp Steps drop south.")
 (EAST TO LH-LOWER-WALL) (WEST TO LH-LITHO-PORCH) (SOUTH TO LH-LAMP-STEPS)>

<ROOM LH-LITHO-PORCH (IN ROOMS) (DESC "Lithographer's Porch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Behind the awning, Kit Bell prods a clean corner of his drawing board with a square of bread. The Lamp Slope is east and the place where he has been working is west, at the Print Window.")
 (EAST TO LH-LAMP-SLOPE) (WEST TO LH-PRINT-WINDOW) (GLOBAL LH-CRESCENT-WITNESS-TOPIC)>

<ROOM LH-PRINT-WINDOW (IN ROOMS) (DESC "Print Window") (FLAGS RLANDBIT ONBIT)
 (ACTION LH-PRINT-WINDOW-F) (GLOBAL LH-COURT-BLIND)
 (EAST TO LH-LITHO-PORCH) (SOUTH TO LH-BRICK-ARCADE)>

<ROOM LH-BRICK-ARCADE (IN ROOMS) (DESC "Brick Arcade") (FLAGS RLANDBIT ONBIT)
 (LDESC "The brick arches leave enough room for two people to pass without brushing sleeves. Rain runs down a gutter set into the bottom arch. Women's Landing is west, the Print Window north and the covered waiting room east.")
 (WEST TO LH-WOMEN-S-LANDING) (NORTH TO LH-PRINT-WINDOW) (EAST TO LH-WAITING-ROOM)>

<ROOM LH-WAITING-ROOM (IN ROOMS) (DESC "Covered Waiting Room") (FLAGS RLANDBIT ONBIT)
 (ACTION LH-WAITING-ROOM-F) (GLOBAL LH-COURT-BLIND LH-CRESCENT-WITNESS-TOPIC)
 (WEST TO LH-BRICK-ARCADE) (SOUTH TO LH-CLOTH-RECESS)>

<ROOM LH-CLOTH-RECESS (IN ROOMS) (DESC "Cloth Recess") (FLAGS RLANDBIT ONBIT)
 (LDESC "The inside edge of the canvas blind runs against a recessed guide. The pole is fixed to a catch at the level of your shoulder. The waiting room is north and the Inner Turn east.")
 (NORTH TO LH-WAITING-ROOM) (EAST TO LH-INNER-TURN) (GLOBAL LH-COURT-BLIND)>

<ROOM LH-INNER-TURN (IN ROOMS) (DESC "Inner Turn") (FLAGS RLANDBIT ONBIT)
 (LDESC "The gas mantle gives a little hiss in the corner. From here the wall hides the window across the court, no matter where the blind stands. Cloth Recess is west; Lamp Steps are north.")
 (WEST TO LH-CLOTH-RECESS) (NORTH TO LH-LAMP-STEPS)>

<ROOM LH-LAMP-STEPS (IN ROOMS) (DESC "Lamp Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "A groove twists down the old steps, made by carts long before anyone built the porch. The Lamp Slope is north and the Inner Turn is south. This way skirts the print window entirely.")
 (NORTH TO LH-LAMP-SLOPE) (SOUTH TO LH-INNER-TURN)>

; === OBJECTS ===

<OBJECT TELEGRAM
      (INTERACTIONS "READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN ASHWORTH-MANOR-GATE)
      (DESC "creased telegram")
      (FDESC "A stone holds down a creased telegram.")
      (LDESC "A rain-spotted telegram lies here.")
      (SYNONYM TELEGRAM MESSAGE)
      (ADJECTIVE CREASED RAIN-SPOTTED PINNED)
      (FLAGS TAKEBIT READBIT)
      (ACTION TELEGRAM-F)>

<OBJECT STUDY-DOOR
      (IN LOCAL-GLOBALS)
      (DESC "study door")
      (LDESC "A solid oak door separates the entrance hall from the study. Its brass lock is old but substantial.")
      (SYNONYM DOOR ENTRANCE BOLT)
      (ADJECTIVE STUDY OAK SOUTH SOLID WOODEN LOCKED)
      (FLAGS DOORBIT NDESCBIT)
      ;"Only a key or a pick is a sensible thing to try in this lock."
      (INTERACTIONS "OPEN:KEYRING,LOCKPICK-SET;UNLOCK:KEYRING,LOCKPICK-SET")
      (ACTION STUDY-DOOR-F)>

; --- Evidence Objects ---

<OBJECT DEAD-LETTER
      (INTERACTIONS "READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN STUDY)
      (DESC "unsent letter")
      (LDESC "An unsent letter, its paper yellowed with age, lies here.")
      (SYNONYM LETTER PAPER DEAD-LETTER ENVELOPE)
      (ADJECTIVE UNSENT DEAD YELLOWED)
      (FLAGS NDESCBIT TAKEBIT READBIT INVISIBLE)
      (ACTION DEAD-LETTER-F)>

<OBJECT BLOOD-STAINED-KNIFE
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN GARDEN)
      (DESC "blood-stained knife")
      (LDESC "A blood-stained knife lies here.")
      (SYNONYM KNIFE BLADE WEAPON BLOOD-STAINED-KNIFE DAGGER)
      (ADJECTIVE BLOOD-STAINED BLOOD STAINED SURGICAL SURGEONS NARROW FINE)
      (FLAGS NDESCBIT TAKEBIT WEAPONBIT INVISIBLE)
      (ACTION BLOOD-STAINED-KNIFE-F)>

<OBJECT LOCKED-BOX
      (IN STUDY)
      (DESC "locked box")
      (SYNONYM BOX CONTAINER DIAL ENGRAVINGS ENGRAVING)
      (ADJECTIVE LOCKED LETTERED NAME ORNATE SMALL NAME-DIAL)
      (FLAGS NDESCBIT CONTBIT SEARCHBIT TURNBIT)
      ;"The dial takes a name and nothing else; the box has no keyhole."
      (INTERACTIONS "ALIGN:MORIARTY-TOPIC,HUDSON-NAME,ASHWORTH-NAME")
      (ACTION LOCKED-BOX-F)>

<OBJECT POISON-BOTTLE
      (INTERACTIONS "USE-ON:PLANTS;READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN STUDY)
      (DESC "poison bottle")
      (LDESC "A small glass bottle with a faded label lies here.")
      (SYNONYM BOTTLE VIAL POISON-BOTTLE LABEL)
      (ADJECTIVE POISON SMALL GLASS FADED POISONOUS)
      (FLAGS NDESCBIT TAKEBIT READBIT)
      (ACTION POISON-BOTTLE-F)>

<OBJECT SECRET-LEDGER
      (INTERACTIONS "READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN LIBRARY)
      (DESC "secret ledger")
      (LDESC "A leather-bound ledger lies here.")
      (SYNONYM LEDGER BOOK ACCOUNT ACCOUNTS)
      (ADJECTIVE SECRET LEATHER LEATHER-BOUND)
      (FLAGS NDESCBIT TAKEBIT READBIT)
      (ACTION SECRET-LEDGER-F)>

; --- Tool Objects ---

<OBJECT MAGNIFYING-GLASS
      (INTERACTIONS "USE-ON:FOOTPRINT-CAST,SECRET-LEDGER,DEAD-LETTER,POISON-BOTTLE,BLOOD-STAINED-KNIFE,WAX-SEAL;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN ASHWORTH-ENTRANCE-HALL)
      (DESC "magnifying glass")
      (LDESC "A brass magnifying glass lies here.")
      (SYNONYM GLASS LENS MAGNIFIER HANDLE)
      (ADJECTIVE MAGNIFYING BRASS CLEAR)
      (FLAGS NDESCBIT TAKEBIT TRANSBIT)
      (ACTION MAGNIFYING-GLASS-F)>

<OBJECT LEATHER-ROLL
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN DRAWER)
      (DESC "leather roll")
      (FDESC "A leather roll lies in the open drawer.")
      (LDESC "A leather roll lies here.")
      (SYNONYM ROLL WRAP)
      (ADJECTIVE LEATHER)
      (FLAGS CONTBIT TAKEBIT)
      (CAPACITY 5)
      (SIZE 3)
      (ACTION LEATHER-ROLL-F)>

<OBJECT LOCKPICK-SET
      (INTERACTIONS "USE-ON:WINDOW,STUDY-DOOR;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN LEATHER-ROLL)
      (DESC "lockpick set")
      (LDESC "A set of metal picks, their tips worn from use, lies here.")
      (SYNONYM SET PICKS TOOLS LOCKPICK LOCKPICK-SET PICK)
      (ADJECTIVE LOCKPICK BURGLAR BURGLARS METAL FINE STEEL THIN)
      (FLAGS TAKEBIT TOOLBIT)
      (ACTION LOCKPICK-SET-F)>

<OBJECT LANTERN
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN SERVANTS-QUARTERS)
      (DESC "lantern")
      (LDESC "A brass lantern lies here.")
      (SYNONYM LANTERN LAMP LIGHT)
      (ADJECTIVE OIL BRASS CLEAN FULL)
      (FLAGS NDESCBIT TAKEBIT LIGHTBIT)
      (ACTION LANTERN-F)>

<OBJECT KEYRING
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN MR-HUDSON)
      (DESC "keyring")
      (LDESC "A ring of keys lies here.")
      (SYNONYM KEYRING KEYS KEY)
      (ADJECTIVE STUDY WARDED LONG)
      (FLAGS TAKEBIT TOOLBIT)
      (ACTION KEYRING-F)>

; --- Clue Objects ---

<OBJECT TORN-PAGE
      (INTERACTIONS "READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN LIBRARY)
      (DESC "torn page")
      (LDESC "A torn page, covered in handwritten notes, lies here.")
      (SYNONYM PAGE FRAGMENT TORN-PAGE PAPER NOTES)
      (ADJECTIVE TORN HANDWRITTEN)
      (FLAGS NDESCBIT TAKEBIT READBIT)
      (ACTION TORN-PAGE-F)>

<OBJECT COLORED-MARKERS
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "colored markers")
      (LDESC "Small ribbons of color, tied to the bookshelves. Red, blue, green, and yellow markers suggest an organizational system.")
      (SYNONYM RIBBONS MARKERS TAGS MARKER RIBBON TAG)
      (ADJECTIVE COLORED COLOURED SMALL RED BLUE GREEN YELLOW)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION COLORED-MARKERS-F)>

<OBJECT FOOTPRINT-CAST
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN GARDEN)
      (DESC "footprint cast")
      (LDESC "A plaster cast of a boot print lies here.")
      (SYNONYM CAST FOOTPRINT-CAST MOLD FOOTPRINT IMPRESSION MOULD PRINT)
      (ADJECTIVE PLASTER FOOTPRINT BOOT)
      (FLAGS NDESCBIT TAKEBIT)
      (ACTION FOOTPRINT-CAST-F)>

<OBJECT WAX-SEAL
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN DINING-ROOM)
      (DESC "wax seal")
      (LDESC "A broken wax seal lies here.")
      (SYNONYM SEAL STAMP WAX-SEAL SIGIL)
      (ADJECTIVE WAX BROKEN CRIMSON)
      (FLAGS NDESCBIT TAKEBIT)
      (ACTION WAX-SEAL-F)>

<OBJECT BANK-STATEMENT
      (INTERACTIONS "READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN LOCKED-BOX)
      (DESC "bank statement")
      (FDESC "A bank statement rests inside the opened box.")
      (LDESC "A bank statement lies here.")
      (SYNONYM STATEMENT RECEIPT BANK-STATEMENT RECORD)
      (ADJECTIVE BANK OVERDRAWN)
      (FLAGS TAKEBIT READBIT)
      (ACTION BANK-STATEMENT-F)>

; --- Furniture/Scenery Objects ---

<OBJECT DESK
      (INTERACTIONS "")
      (IN STUDY)
      (DESC "mahogany desk")
      (LDESC "A mahogany desk, its surface scarred with use. Three drawers, one locked, contain the remnants of Lord Ashworth's work.")
      (SYNONYM DESK PAPERS DRAWERS DRAWER)
      (ADJECTIVE MAHOGANY SCARRED WOODEN)
      (FLAGS NDESCBIT)
      (ACTION DESK-F)>

<OBJECT FIREPLACE
      (INTERACTIONS "")
      (IN STUDY)
      (DESC "fireplace")
      (LDESC "A stone fireplace, its hearth cold. Ashes and a locked box remain from the last fire.")
      (SYNONYM FIREPLACE HEARTH ASHES ASH FIRE GRATE MANTELPIECE MANTEL PANEL CHIMNEY BREAST STAIR)
      (ADJECTIVE STONE COLD CHIMNEY)
      (FLAGS NDESCBIT)
      (ACTION FIREPLACE-F)>

<OBJECT WINDOW
      (IN STUDY)
      (DESC "window")
      (LDESC "A tall window, its glass clouded with age. The latch is rusted but intact, looking out to the garden.")
      (SYNONYM WINDOW GLASS LATCH CATCH)
      (ADJECTIVE TALL CLOUDED RUSTED)
      (FLAGS NDESCBIT)
      (INTERACTIONS "OPEN:LOCKPICK-SET;UNLOCK:LOCKPICK-SET")
      (ACTION WINDOW-F)>

<OBJECT BOOKSHELF
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "bookshelf")
      (LDESC "Floor-to-ceiling shelves, filled with books of every description. Colored markers dot the spines, suggesting a hidden pattern.")
      (SYNONYM BOOKSHELVES BOOKSHELF SHELVES BOOKCASE SHELF BOOKS FOLIOS TITLES SPINE SPINES)
      (ADJECTIVE FLOOR-TO-CEILING)
      (FLAGS NDESCBIT)
      (ACTION BOOKSHELF-F)>

<OBJECT READING-DESK
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "reading desk")
      (LDESC "A wooden desk, its surface scattered with papers. A torn page lies among them, its message waiting to be read.")
      (SYNONYM DESK PAPERS)
      (ADJECTIVE READING WOODEN SCATTERED)
      (FLAGS NDESCBIT)
      (ACTION READING-DESK-F)>

; Distinct marked books let the parser track the documented color sequence.
<OBJECT RED-BOOK
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "red-marked book")
      (SYNONYM BOOK)
      (ADJECTIVE RED RED-MARKED COLORED COLOURED MARKED)
      (FLAGS NDESCBIT)
      (ACTION CIPHER-BOOK-F)>

<OBJECT BLUE-BOOK
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "blue-marked book")
      (SYNONYM BOOK)
      (ADJECTIVE BLUE BLUE-MARKED COLORED COLOURED MARKED)
      (FLAGS NDESCBIT)
      (ACTION CIPHER-BOOK-F)>

<OBJECT GREEN-BOOK
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "green-marked book")
      (SYNONYM BOOK)
      (ADJECTIVE GREEN GREEN-MARKED COLORED COLOURED MARKED)
      (FLAGS NDESCBIT)
      (ACTION CIPHER-BOOK-F)>

<OBJECT YELLOW-BOOK
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "yellow-marked book")
      (SYNONYM BOOK)
      (ADJECTIVE YELLOW YELLOW-MARKED COLORED COLOURED MARKED)
      (FLAGS NDESCBIT)
      (ACTION CIPHER-BOOK-F)>

<OBJECT TABLE
      (INTERACTIONS "")
      (IN DINING-ROOM)
      (DESC "dining table")
      (LDESC "A long dining table, set for two but used by only one. Wax seals and place settings tell a story of interrupted meals.")
      (SYNONYM TABLE)
      (ADJECTIVE DINING LONG)
      (FLAGS NDESCBIT)
      (ACTION TABLE-F)>

<OBJECT WINE-CABINET
      (IN DINING-ROOM)
      (DESC "wine cabinet")
      (LDESC "A glass-fronted cabinet stands unlatched. One bottle-shaped gap interrupts the dust on its medicinal-wine shelf.")
      (SYNONYM CABINET WINE-CABINET SHELF)
      (ADJECTIVE WINE GLASS GLASS-FRONTED UNLATCHED MEDICINAL)
      (FLAGS NDESCBIT CONTBIT SEARCHBIT)
      (INTERACTIONS "")
      (ACTION WINE-CABINET-F)>

<OBJECT POTS
      (INTERACTIONS "")
      (IN KITCHEN)
      (DESC "copper pots")
      (LDESC "Copper pots, tarnished with age, hang from the kitchen ceiling. They have cooked many meals, but none recently.")
      (SYNONYM POTS POT PAN PANS RACK)
      (ADJECTIVE COPPER TARNISHED)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION POTS-F)>

<OBJECT HEARTH
      (INTERACTIONS "")
      (IN KITCHEN)
      (DESC "cold hearth")
      (LDESC "A stone hearth, cold and empty. The last fire burned long ago.")
      (SYNONYM HEARTH ASHES ASH LINTEL)
      (ADJECTIVE COLD STONE EMPTY)
      (FLAGS NDESCBIT)
      (ACTION HEARTH-F)>

<OBJECT SERVANT-BELL
      (INTERACTIONS "")
      (IN KITCHEN)
      (DESC "servant bell")
      (LDESC "A servant bell, its rope leading up to the servant's quarters. A pull summons the staff.")
      (SYNONYM BELL ROPE)
      (ADJECTIVE SERVANT SERVANTS HANGING)
      (FLAGS NDESCBIT)
      (ACTION SERVANT-BELL-F)>

<OBJECT KETTLE
      (INTERACTIONS "READ:MAGNIFYING-GLASS")
      (IN LOCAL-GLOBALS)
      (DESC "blue kettle")
      (LDESC "A blue enamel kettle waits on the range, warm enough to mist its spout.")
      (SYNONYM KETTLE POT TEA CARD STEAM)
      (ADJECTIVE BLUE ENAMEL WARM HOT)
      (FLAGS NDESCBIT READBIT)
      (ACTION KETTLE-F)>

<OBJECT BELL-WIRE
      (INTERACTIONS "")
      (IN ASHWORTH-ENTRANCE-HALL)
      (DESC "bell wire")
      (LDESC "A thin servant-bell wire runs beside the study door.")
      (SYNONYM WIRE CORD)
      (ADJECTIVE BELL SERVANT THIN SERVANT-BELL CROOKED)
      (FLAGS NDESCBIT)
      (ACTION BELL-WIRE-F)>

<OBJECT DRAWER
      (INTERACTIONS "")
      (IN KITCHEN)
      (DESC "drawer")
      (LDESC "A drawer in the counter.")
      (SYNONYM DRAWER)
      (ADJECTIVE COUNTER WOODEN)
      (FLAGS NDESCBIT CONTBIT SEARCHBIT)
      (CAPACITY 10)
      (ACTION DRAWER-F)>

<OBJECT FOUNTAIN
      (INTERACTIONS "")
      (IN GARDEN)
      (DESC "fountain")
      (LDESC "A stone fountain, dry and silent. Coins lie at the bottom, wishes unfulfilled.")
      (SYNONYM FOUNTAIN BASIN)
      (ADJECTIVE STONE DRY EMPTY TARNISHED)
      (FLAGS NDESCBIT)
      (ACTION FOUNTAIN-F)>

<OBJECT HEDGES
      (INTERACTIONS "")
      (IN GARDEN)
      (DESC "overgrown hedges")
      (LDESC "Tall hedges, their branches thick and tangled. They hide secrets in their shadows.")
      (SYNONYM HEDGES HEDGE BUSHES BUSH BRANCHES BRANCH GLINT GLINTS)
      (ADJECTIVE OVERGROWN TALL THICK TANGLED BLACK)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION HEDGES-F)>

<OBJECT PLANTS
      (IN GREENHOUSE)
      (DESC "exotic plants")
      (LDESC "Exotic plants from around the world, their leaves and flowers a splash of color in the gray manor.")
      (SYNONYM FLOWERS PLANTS PLANT FLOWER WOLFSBANE ACONITUM)
      (ADJECTIVE PURPLE EXOTIC GREENHOUSE LABELED)
      (FLAGS NDESCBIT PLURALBIT)
      (INTERACTIONS "")
      (ACTION PLANTS-F)>

<OBJECT LABELS
      (INTERACTIONS "")
      (IN GREENHOUSE)
      (DESC "plant labels")
      (LDESC "Small labels marking the plants. They identify species and their properties.")
      (SYNONYM LABELS LABEL)
      (ADJECTIVE PLANT SMALL CURLED PAPER)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION LABELS-F)>

<OBJECT BENCH
      (INTERACTIONS "")
      (IN GREENHOUSE)
      (DESC "potting bench")
      (LDESC "A wooden potting bench, its surface covered in soil and tools. Labels identify the plants it tends.")
      (SYNONYM BENCH STEMS GROOVE STAGING POTS POT)
      (ADJECTIVE POTTING WOODEN CUT)
      (FLAGS NDESCBIT)
      (ACTION BENCH-F)>

<OBJECT BEDS
      (INTERACTIONS "")
      (IN SERVANTS-QUARTERS)
      (DESC "servant beds")
      (LDESC "Simple beds for the household staff, their sheets worn but clean.")
      (SYNONYM BEDS BED LINEN BLANKETS BLANKET)
      (ADJECTIVE NARROW SERVANT SIMPLE EMPTY)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION BEDS-F)>

<OBJECT TRUNK
      (INTERACTIONS "OPEN:KEYRING,LOCKPICK-SET")
      (IN SERVANTS-QUARTERS)
      (DESC "trunk")
      (LDESC "A large wooden trunk, its lid heavy.")
      (SYNONYM TRUNK CHEST LID)
      (ADJECTIVE WOODEN LARGE HEAVY)
      (FLAGS NDESCBIT CONTBIT SEARCHBIT)
      (ACTION TRUNK-F)
      (CAPACITY 20)>

<OBJECT TRUNK-LETTER
      (INTERACTIONS "READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN TRUNK)
      (DESC "folded note")
      (LDESC "A folded note, its edges worn, lies here.")
      (SYNONYM NOTE MESSAGE WARNING)
      (ADJECTIVE FOLDED WORN)
      (FLAGS TAKEBIT READBIT)
      (TEXT "The letter is addressed to Mr. Hudson from an unknown sender. It reads: “The master's experiments have gone too far. If anything happens to me, the evidence is in the study. Burn this after reading.” The signature is illegible.")
      (ACTION TRUNK-LETTER-F)>

<OBJECT UNIFORMS
      (INTERACTIONS "")
      (IN TRUNK)
      (DESC "servant uniforms")
      (LDESC "Servant uniforms, their fabric worn from use. They hang on hooks, waiting for their next wearer.")
      (SYNONYM UNIFORMS CLOTHES UNIFORM CLOTHING)
      (ADJECTIVE SERVANT WORN)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION UNIFORMS-F)>

<OBJECT STONE-WALLS
      (INTERACTIONS "")
      (IN SECRET-PASSAGE)
      (DESC "stone walls")
      (LDESC "Wet stone walls, slick with moisture. They have stood for centuries.")
      (SYNONYM WALLS WALL MORTAR STEPS STAIRS STAIR CHIMNEY BREAST)
      (ADJECTIVE STONE WET SLICK STUDY CHIMNEY)
      (FLAGS NDESCBIT PLURALBIT)
	  (ACTION STONE-WALLS-F)>

<OBJECT COBWEBS
      (INTERACTIONS "")
      (IN SECRET-PASSAGE)
      (DESC "cobwebs")
      (LDESC "Dusty cobwebs fill the air, undisturbed for years.")
      (SYNONYM COBWEBS WEB WEBS COBWEB STRANDS)
      (ADJECTIVE DUSTY TORN)
      (FLAGS NDESCBIT PLURALBIT)
	  (ACTION COBWEBS-F)>

<OBJECT DUST
      (IN SECRET-PASSAGE)
      (DESC "dust")
      (LDESC "Overlapping scuffs cross the passage dust.")
      (SYNONYM DUST SCUFF SCUFFS TRAIL MARKS HEEL)
      (ADJECTIVE PASSAGE OVERLAPPING BROAD HEEL RECENT)
      (FLAGS NDESCBIT)
      (INTERACTIONS "")
	  (ACTION DUST-F)>

<OBJECT SHELVES
      (INTERACTIONS "")
      (IN PANTRY)
      (DESC "pantry shelves")
      (LDESC "Shelves filled with food and wine. Some items are old, others relatively fresh.")
      (SYNONYM SHELVES SHELF PRESERVES SPICES SPICE JARS JAR PACKETS PACKET)
      (ADJECTIVE PANTRY OLD FRESH)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION SHELVES-F)>

<OBJECT FOXGLOVE
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN PANTRY)
      (DESC "foxglove")
      (LDESC "A bottle of dried foxglove leaves lies here, a skull inked on its label.")
      (SYNONYM FOXGLOVE DIGITALIS LEAVES SKULL)
      (ADJECTIVE DRIED MEDICINAL)
      (FLAGS NDESCBIT TAKEBIT)
      (ACTION FOXGLOVE-F)>

<OBJECT CHARCOAL
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN PANTRY)
      (DESC "charcoal")
      (LDESC "A tin of powdered charcoal lies here.")
      (SYNONYM CHARCOAL COAL POWDER TIN)
      (ADJECTIVE POWDERED MEDICINAL)
      (FLAGS NDESCBIT TAKEBIT)
      (ACTION CHARCOAL-F)>

; === GLOBAL OBJECTS ===

<OBJECT FOG
      (INTERACTIONS "")
      (IN LOCAL-GLOBALS)
      (DESC "fog")
      (LDESC "Cold river fog curls through the manor gates.")
      (SYNONYM FOG MIST HAZE)
      (ADJECTIVE COLD RIVER DAMP)
      (FLAGS NDESCBIT)
      (ACTION FOG-F)>

<OBJECT GATES
      (INTERACTIONS "")
      (DESC "iron gates")
      (LDESC "The iron gates stand open, their bars red with rust.")
      (SYNONYM GATES GATE BARS LATCH)
      (ADJECTIVE IRON RUSTED RUSTY STURDY WET)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION GATES-F)>

<OBJECT PATH
      (INTERACTIONS "")
      (DESC "gravel path")
      (LDESC "A gravel path leads north through the fog to Ashworth Manor.")
      (SYNONYM PATH WALKWAY DRIVE)
      (ADJECTIVE GRAVEL)
      (FLAGS NDESCBIT)
      (ACTION PATH-F)>

<OBJECT HALL-TABLE
      (INTERACTIONS "")
      (IN ASHWORTH-ENTRANCE-HALL)
      (DESC "hall table")
      (SYNONYM TABLE)
      (ADJECTIVE HALL POLISHED)
      (FLAGS NDESCBIT)
      (ACTION HALL-TABLE-F)>

<OBJECT CHANDELIER
      (INTERACTIONS "")
      (DESC "chandelier")
      (LDESC "A dusty crystal chandelier hangs above the entrance hall.")
      (SYNONYM CHANDELIER LIGHT CRYSTAL CRYSTALS EDGES)
      (ADJECTIVE DUSTY CRYSTAL DULL)
      (FLAGS NDESCBIT)
      (ACTION CHANDELIER-F)>

<OBJECT PORTRAITS
      (INTERACTIONS "")
      (DESC "family portraits")
      (LDESC "Portraits of the Ashworth family line the walls.")
      (SYNONYM PORTRAITS PAINTINGS PICTURES PORTRAIT PAINTING PICTURE)
      (ADJECTIVE FAMILY ASHWORTH)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION PORTRAITS-F)>

<OBJECT RUG
      (INTERACTIONS "")
      (DESC "Persian rug")
      (LDESC "A faded Persian rug covers the entrance-hall floor.")
      (SYNONYM RUG CARPET MAT)
      (ADJECTIVE PERSIAN FADED ELEGANT)
      (FLAGS NDESCBIT)
      (ACTION RUG-F)>

<OBJECT CHALK-OUTLINE
      (INTERACTIONS "")
      (DESC "chalk outline")
      (LDESC "A chalk outline marks the place where Lord Ashworth's body was found.")
      (SYNONYM OUTLINE CHALK-OUTLINE BODY DROPS CARPET FURROW)
      (ADJECTIVE CHALK BODY TURKEY DARK BLOOD)
      (FLAGS NDESCBIT)
      (ACTION CHALK-OUTLINE-F)>

; === NPCs ===

<OBJECT MR-HUDSON
      (IN SERVANTS-QUARTERS)
      (DESC "Mr. Hudson")
      (LDESC "Mr. Hudson, the butler, stands nervously in the servants' quarters. His expression is troubled, his hands fidgeting with a keyring.")
      (SYNONYM HUDSON BUTLER MR-HUDSON MAN)
      (ADJECTIVE MR MISTER NERVOUS TROUBLED)
      ;"He never leaves his quarters, whose description follows his mood."
      (FLAGS ACTORBIT NDESCBIT)
      (ACTION MR-HUDSON-F)>

<OBJECT LADY-ASHWORTH
      (IN DINING-ROOM)
      (DESC "Lady Ashworth")
      (SYNONYM ASHWORTH WIFE LADY-ASHWORTH WIDOW WOMAN)
      (ADJECTIVE LADY COLD)
      (FLAGS NDESCBIT ACTORBIT)
      (ACTION LADY-ASHWORTH-F)>

<OBJECT DR-MORIARTY
      (IN LIBRARY)
      (DESC "Dr. Moriarty")
      (LDESC "Dr. Moriarty stands by the bookshelf, his expression arrogant and dismissive. He regards you with cool intelligence.")
      (SYNONYM MORIARTY DR-MORIARTY DOCTOR SCIENTIST MAN)
      (ADJECTIVE DR DOCTOR ARROGANT DR.)
      (FLAGS ACTORBIT NDESCBIT)
      (ACTION DR-MORIARTY-F)>

<OBJECT INSPECTOR
      (DESC "Inspector Lestrade")
      (LDESC "Inspector Lestrade of Scotland Yard stands in the entrance hall, his expression professional and skeptical. He waits for your evidence.")
      (SYNONYM LESTRADE OFFICER DETECTIVE POLICE SCOTLAND-YARD YARDMAN INSPECTOR POLICEMAN)
      (ADJECTIVE INSPECTOR SCOTLAND SKEPTICAL OFFICER)
      (FLAGS ACTORBIT NDESCBIT ARTICLEBIT)
      (ACTION INSPECTOR-F)>

; Conversation topics are global so ASK ... ABOUT ... can resolve them from
; the listener's room without requiring the referenced person or clue nearby.
; Each witness's room also lists the topics that witness offers in its GLOBAL,
; so the question identifies the intended person.
<OBJECT MASTER-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "master")
      (SYNONYM MASTER LORD EMPLOYER HUSBAND)

	  (ACTION CONVERSATION-TOPIC-F)>
<OBJECT ALIBI-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "alibi")
      (SYNONYM ALIBI WHEREABOUTS)
	  (ACTION CONVERSATION-TOPIC-F)>
<OBJECT KEY-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "key")
      (SYNONYM KEY)
      (ADJECTIVE STUDY)
	  (ACTION CONVERSATION-TOPIC-F)>
<OBJECT MORIARTY-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "Moriarty")
      (SYNONYM MORIARTY DOCTOR)
      (ADJECTIVE DR DOCTOR DR.)
	  (ACTION CONVERSATION-TOPIC-F)>
; The other two names on the locked box's dial. Moriarty's is MORIARTY-TOPIC.
; All three names are global, like the other topics, so a witness can be asked
; about someone who is in another room.
<OBJECT HUDSON-NAME
      (IN GLOBAL-OBJECTS)
      (DESC "Mr. Hudson")
      (SYNONYM HUDSON BUTLER)
      (ADJECTIVE MR MISTER)
      (FLAGS NDESCBIT)
	  (ACTION CONVERSATION-TOPIC-F)>
<OBJECT ASHWORTH-NAME
      (IN GLOBAL-OBJECTS)
      (DESC "Lady Ashworth")
      (SYNONYM ASHWORTH WIDOW)
      (ADJECTIVE LADY)
      (FLAGS NDESCBIT)
	  (ACTION CONVERSATION-TOPIC-F)>
<OBJECT MARRIAGE-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "marriage")
      (SYNONYM MARRIAGE RELATIONSHIP)
	  (ACTION CONVERSATION-TOPIC-F)>
<OBJECT EXPERIMENTS-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "experiments") (FLAGS PLURALBIT)
      (SYNONYM EXPERIMENTS RESEARCH EXPERIMENT)
      (ADJECTIVE MEDICINAL)
	  (ACTION CONVERSATION-TOPIC-F)>
<OBJECT POISON-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "poison")
      (SYNONYM POISON WOLFSBANE)
	  (ACTION CONVERSATION-TOPIC-F)>
<OBJECT CASE-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "investigation")
      (SYNONYM CASE MURDER INVESTIGATION CRIME EVIDENCE)
	  (ACTION CONVERSATION-TOPIC-F)>

<GLOBAL HERE ASHWORTH-MANOR-GATE>

<OBJECT PLACE-SETTINGS
      (INTERACTIONS "")
	(IN DINING-ROOM)
	(DESC "dinner cutlery")
	(SYNONYM CUTLERY SETTINGS PLATE SOUP SPOON FORK KNIFE KNIVES BOWL PLACES)
	(ADJECTIVE DINNER BLUNT HEAVY TABLE UNTOUCHED)
	(FLAGS NDESCBIT)
	(ACTION PLACE-SETTINGS-F)>

<OBJECT WHITE-ROSE
      (INTERACTIONS "")
	(IN GARDEN)
	(DESC "white rose")
	(SYNONYM ROSE BLOOM PETALS FLOWER STEM)
	(ADJECTIVE WHITE)
	(FLAGS NDESCBIT)
	(ACTION WHITE-ROSE-F)>

<OBJECT TELEGRAM-STONE (IN ASHWORTH-MANOR-GATE) (DESC "smooth stone")
    (SYNONYM STONE PEBBLE) (ADJECTIVE SMOOTH FLAT)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "It fits in a palm. Its underside is dry and white against the wet gravel.")
    (ACTION TELEGRAM-STONE-F)>

<OBJECT KITCHEN-STAIRS (IN ASHWORTH-ENTRANCE-HALL) (DESC "kitchen stairs")
    (SYNONYM STAIRS STEPS STAIRCASE) (ADJECTIVE KITCHEN SERVICE)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "The narrow treads dip in the middle. Servants carrying trays have taken this way down for years.")
    (ACTION KITCHEN-STAIRS-F)>

<OBJECT HUDSON-SPOON (IN SERVANTS-QUARTERS) (DESC "silver spoon")
    (SYNONYM SPOON SILVERWARE) (ADJECTIVE SILVER POLISHED)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Hudson has rubbed the maker’s stamp almost flat. His cloth goes over the same spot each time footsteps pass outside.")
    (ACTION HUDSON-SPOON-F)>

<OBJECT PANTRY-APPLES (IN PANTRY) (DESC "stored apples")
    (SYNONYM APPLES APPLE FRUIT STRAW) (ADJECTIVE STORED WRINKLED)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "The winter apples sit apart on straw so a bad one cannot spoil its neighbours. One has shrivelled around its stalk.")
    (ACTION PANTRY-APPLES-F)>

<OBJECT PANTRY-DUST (IN PANTRY) (DESC "charcoal dust")
    (SYNONYM DUST POWDER) (ADJECTIVE CHARCOAL BLACK)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "A black crescent on the shelf matches the base of the charcoal jar. Even the cook’s fingerprints have left pale gaps in it.")
    (ACTION PANTRY-DUST-F)>

<OBJECT OUTSIDE-WINDOW (IN GARDEN) (DESC "study window")
    (SYNONYM WINDOW SILL) (ADJECTIVE STUDY GARDEN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The sill is low enough to step over from the flower bed. A rusty crescent shows where the catch scraped across the frame.")
    (ACTION OUTSIDE-WINDOW-F)>

<OBJECT WEDDING-RING (IN DINING-ROOM) (DESC "wedding ring")
    (SYNONYM RING BAND) (ADJECTIVE WEDDING GOLD)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION RING-DETAIL)>

<OBJECT MOURNING-RIBBON (IN DINING-ROOM) (DESC "mourning ribbon")
    (SYNONYM RIBBON BOW) (ADJECTIVE BLACK MOURNING)
    (FLAGS NDESCBIT INVISIBLE) (INTERACTIONS "")
    (TEXT "A crease marks the place where someone unpicked the bow. Lady Ashworth has smoothed it flat with her palm.")
    (ACTION MOURNING-RIBBON-F)>

<OBJECT HUDSON-BAG (IN SERVANTS-QUARTERS) (DESC "packed carpetbag")
    (SYNONYM CARPETBAG BAG FASTENINGS CLASPS) (ADJECTIVE PACKED CARPET)
    (FLAGS NDESCBIT INVISIBLE) (INTERACTIONS "")
    (ACTION HUDSON-BAG-F)>

<OBJECT MANOR-FACADE (IN ASHWORTH-MANOR-GATE) (DESC "manor house")
    (SYNONYM MANOR HOUSE FACADE) (ADJECTIVE ASHWORTH BRICK)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The fog parts first around the chimneys. Downstairs, a single lit window turns the gravel yellow beneath it.")
    (ACTION MANOR-FACADE-F)>

<OBJECT DETAIL-ASHWORTH-CREST (IN ASHWORTH-MANOR-GATE) (DESC "Ashworth crest")
    (SYNONYM CREST ARMS SHIELD) (ADJECTIVE ASHWORTH IRON)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Two iron hounds face each other across a shield. Rain has polished their muzzles bright.")
    (ACTION DETAIL-ASHWORTH-CREST-F)>

<OBJECT DETAIL-LIT-WINDOW (IN ASHWORTH-MANOR-GATE) (DESC "lit window")
    (SYNONYM WINDOW PANE) (ADJECTIVE LIT DOWNSTAIRS)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "A bar of shadow divides the light. From the gate you can make out the window frame, but the curtains hide the room.")
    (ACTION DETAIL-LIT-WINDOW-F)>

<OBJECT DETAIL-CLEAN-CRYSTAL (IN ASHWORTH-ENTRANCE-HALL) (DESC "clean crystal")
    (SYNONYM CRYSTAL PRISM) (ADJECTIVE CLEAN SINGLE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "It hangs lower than its neighbours. The dust stops at the height where a raised dusting cloth could reach.")
    (ACTION DETAIL-CLEAN-CRYSTAL-F)>

<OBJECT DETAIL-FURROW (IN STUDY) (DESC "furrow")
    (SYNONYM FURROW GROOVE) (ADJECTIVE SHORT CARPET)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The nap lies flat in one direction. At the hearth it bunches up in a ridge, where the chair leg stopped.")
    (ACTION DETAIL-FURROW-F)>

<OBJECT STUDY-CHAIR (IN STUDY) (DESC "desk chair")
    (SYNONYM CHAIR LEG LEGS) (ADJECTIVE DESK LEATHER CHAIR)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Lord Ashworth's leather desk chair stands by the hearth, not at the desk. One leg has dragged a furrow through the carpet: someone pulled the chair to the fireplace and did not put it back.")
    (ACTION STUDY-CHAIR-F)>

<OBJECT DETAIL-INVENTORY-ENTRY (IN DINING-ROOM) (DESC "handwritten entry")
    (SYNONYM ENTRY HANDWRITING) (ADJECTIVE HANDWRITTEN WINE)
    (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (TEXT "The usual wines are entered in ink. Someone squeezed the tincture into the margin in pencil, leaving no room for a quantity.")
    (ACTION DETAIL-INVENTORY-ENTRY-F)>

<OBJECT DETAIL-COINS (IN GARDEN) (DESC "coins")
    (SYNONYM COINS COIN COPPER) (ADJECTIVE TARNISHED)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "The coins have left green circles on the stone. One landed on its edge and stayed wedged in a crack.")
    (ACTION DETAIL-COINS-F)>

<OBJECT DETAIL-TEA-CARD (IN KITCHEN) (DESC "tea card")
    (SYNONYM CARD STRING) (ADJECTIVE TEA TIED)
    (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (TEXT "Hudson used the clean side of an old order slip. A brown thumbprint has smudged the full stop after TEA FIRST.")
    (ACTION DETAIL-TEA-CARD-F)>

<OBJECT RAKE-MARKS (IN ASHWORTH-MANOR-GATE) (DESC "rake marks")
    (SYNONYM MARKS FAN FANS RAKING) (ADJECTIVE RAKE GRAVEL)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "The other fans have five neat ridges apiece. Here loose gravel has been pushed up against the doorstep.")
    (ACTION RAKE-MARKS-F)>

<OBJECT KITCHEN-RANGE (IN KITCHEN) (DESC "kitchen range")
    (SYNONYM RANGE STOVE OVEN) (ADJECTIVE KITCHEN IRON BLACK)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "A black iron range fills the old chimney place. Its fire is banked low, and the kettle sits on the hot plate where Hudson left it.")
    (ACTION KITCHEN-RANGE-F)>

<OBJECT GARDEN-GREENHOUSE (IN GARDEN) (DESC "greenhouse")
    (SYNONYM GREENHOUSE GLASSHOUSE PANES PANE) (ADJECTIVE GLASS MISTED)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "A small greenhouse stands at the north end of the garden. Its panes are misted from the warmth inside.")
    (ACTION GARDEN-GREENHOUSE-F)>

; === Playable expansion districts ===

; === RIVER LANDING ===

<ROOM LH-FOG-LANDING
 (IN ROOMS) (DESC "Fog Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A lantern broken by frosted ribs throws black stripes across the landing rail. The way forks east to the Bonded Steps and south to the Mooring Quay. The Ashworth Manor Gate stands to the north.")
 (EAST TO LH-BONDED-STEPS)
 (SOUTH TO LH-MOORING-QUAY)
 (NORTH TO ASHWORTH-MANOR-GATE)>

<OBJECT LH-FOG-LANDING-PROP
 (IN LH-FOG-LANDING) (DESC "striped lantern") (SYNONYM LANTERN) (ADJECTIVE STRIPED)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-FOG-LANDING-PROP-F)>

<ROOM LH-BONDED-STEPS
 (IN ROOMS) (DESC "Bonded Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "The landing steps widen under a dry little box marked in six places along its edge. The Fog Landing is to the west, with the Bough Ferry to the east. The Coal Ramp is to the south.")
 (WEST TO LH-FOG-LANDING)
 (EAST TO LH-BOUGH-FERRY)
 (SOUTH TO LH-COAL-RAMP)>

<OBJECT LH-BONDED-STEPS-PROP
 (IN LH-BONDED-STEPS) (DESC "toll box") (SYNONYM BOX) (ADJECTIVE TOLL)
 (FLAGS NDESCBIT) (ACTION LH-BONDED-STEPS-PROP-F)>

<ROOM LH-BOUGH-FERRY
 (IN ROOMS) (DESC "Bough Ferry") (FLAGS RLANDBIT ONBIT)
 (LDESC "Lamps shine through tarred oar blades pulled up in a loose rack. The Bonded Steps are to the west, with the Candle Dock to the south. The Delivery Stair continues up.")
 (WEST TO LH-BONDED-STEPS)
 (SOUTH TO LH-CANDLE-DOCK)
 (UP TO LH-DELIVERY-STAIR)>

<OBJECT LH-BOUGH-FERRY-PROP
 (IN LH-BOUGH-FERRY) (DESC "oar rack") (SYNONYM RACK) (ADJECTIVE OAR)
 (FLAGS NDESCBIT) (ACTION LH-BOUGH-FERRY-PROP-F)>

<ROOM LH-MOORING-QUAY
 (IN ROOMS) (DESC "Mooring Quay") (FLAGS RLANDBIT ONBIT)
 (LDESC "A leather binding holds the first page of a narrow quartz-faced timetable. The Coal Ramp is to the east, with the Fog Landing to the north. The Winch Bank is to the south.")
 (EAST TO LH-COAL-RAMP)
 (NORTH TO LH-FOG-LANDING)
 (SOUTH TO LH-WINCH-BANK)>

<OBJECT LH-MOORING-QUAY-PROP
 (IN LH-MOORING-QUAY) (DESC "ferry sheet") (SYNONYM SHEET) (ADJECTIVE FERRY)
 (FLAGS NDESCBIT READBIT) (ACTION LH-MOORING-QUAY-PROP-F)>

<ROOM LH-COAL-RAMP
 (IN ROOMS) (DESC "Coal Ramp") (FLAGS RLANDBIT ONBIT)
 (LDESC "At the head of a dark ramp a low lug projects just far enough to catch cloth. The Mooring Quay is to the west, with the Candle Dock to the east. The Bonded Steps are to the north.")
 (WEST TO LH-MOORING-QUAY)
 (EAST TO LH-CANDLE-DOCK)
 (NORTH TO LH-BONDED-STEPS)>

<OBJECT LH-COAL-RAMP-PROP
 (IN LH-COAL-RAMP) (DESC "iron lug") (SYNONYM LUG) (ADJECTIVE IRON)
 (FLAGS NDESCBIT) (ACTION LH-COAL-RAMP-PROP-F)>

<ROOM LH-CANDLE-DOCK
 (IN ROOMS) (DESC "Candle Dock") (FLAGS RLANDBIT ONBIT)
 (LDESC "A little candle is fixed behind a perforated notice case. The brightest hole falls just off its hour mark. The Coal Ramp is to the west, with the Bough Ferry to the north. The Strand Office is to the south.")
 (WEST TO LH-COAL-RAMP)
 (NORTH TO LH-BOUGH-FERRY)
 (SOUTH TO LH-STRAND-OFFICE)>

<OBJECT LH-CANDLE-DOCK-PROP
 (IN LH-CANDLE-DOCK) (DESC "time case") (SYNONYM CASE) (ADJECTIVE TIME)
 (FLAGS NDESCBIT) (ACTION LH-CANDLE-DOCK-PROP-F)>

<ROOM LH-WINCH-BANK
 (IN ROOMS) (DESC "Winch Bank") (FLAGS RLANDBIT ONBIT)
 (LDESC "A ring of hemp lint has collected underneath the wooden drum. The Ticket Bench is to the east, with the Mooring Quay to the north.")
 (EAST TO LH-TICKET-BENCH)
 (NORTH TO LH-MOORING-QUAY)>

<OBJECT LH-WINCH-BANK-PROP
 (IN LH-WINCH-BANK) (DESC "tow drum") (SYNONYM DRUM) (ADJECTIVE TOW)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-WINCH-BANK-PROP-F)>

<ROOM LH-TICKET-BENCH
 (IN ROOMS) (DESC "Ticket Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "A paving plate tilts against an upright wedge; the sheltered side is dry. The Winch Bank is to the west, with the Strand Office to the east.")
 (WEST TO LH-WINCH-BANK)
 (EAST TO LH-STRAND-OFFICE)>

<OBJECT LH-TICKET-BENCH-PROP
 (IN LH-TICKET-BENCH) (DESC "ferry ticket") (SYNONYM TICKET) (ADJECTIVE FERRY)
 (FDESC "You can reach a ferry ticket here.") (FLAGS TAKEBIT) (ACTION LH-TICKET-BENCH-PROP-F)>

<ROOM LH-STRAND-OFFICE
 (IN ROOMS) (DESC "Strand Office") (FLAGS RLANDBIT ONBIT)
 (LDESC "A receipt binder lies weighted under a bent quill that was tied to its ring. The Ticket Bench is to the west, with the Candle Dock to the north. The Coach Mouth is below.")
 (WEST TO LH-TICKET-BENCH)
 (NORTH TO LH-CANDLE-DOCK)
 (DOWN TO LH-COACH-MOUTH)>

<OBJECT LH-STRAND-OFFICE-PROP
 (IN LH-STRAND-OFFICE) (DESC "receipt binder") (SYNONYM BINDER) (ADJECTIVE RECEIPT)
 (FLAGS NDESCBIT READBIT) (ACTION LH-STRAND-OFFICE-PROP-F)>

; === THE FAR COACH ROAD ===

<ROOM LH-COACH-MOUTH
 (IN ROOMS) (DESC "Coach Mouth") (FLAGS RLANDBIT ONBIT)
 (LDESC "The cobbles at the bend are rubbed bright around two square turning marks. The Night Coach Yard is to the east, with the Mews Blind to the south. The Strand Office is above.")
 (EAST TO LH-NIGHT-COACH-YARD)
 (SOUTH TO LH-MEWS-BLIND)
 (UP TO LH-STRAND-OFFICE)>

<OBJECT LH-COACH-MOUTH-PROP
 (IN LH-COACH-MOUTH) (DESC "turning stone") (SYNONYM STONE) (ADJECTIVE TURNING)
 (FLAGS NDESCBIT) (ACTION LH-COACH-MOUTH-PROP-F)>

<ROOM LH-NIGHT-COACH-YARD
 (IN ROOMS) (DESC "Night Coach Yard") (FLAGS RLANDBIT ONBIT)
 (LDESC "The only coach still under cover has an open frame where its plate should be. The Coach Mouth is to the west, with the Wheel Loft to the east. The Marrow Stall is above.")
 (WEST TO LH-COACH-MOUTH)
 (EAST TO LH-WHEEL-LOFT)
 (UP TO LH-MARROW-STALL)>

<OBJECT LH-NIGHT-COACH-YARD-PROP
 (IN LH-NIGHT-COACH-YARD) (DESC "tarred footboard") (SYNONYM FOOTBOARD) (ADJECTIVE TARRED)
 (FLAGS NDESCBIT) (ACTION LH-NIGHT-COACH-YARD-PROP-F)>

<ROOM LH-WHEEL-LOFT
 (IN ROOMS) (DESC "Wheel Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "A wooden shoe has been pinned in the wall beside a marksman's stick. The Night Coach Yard is to the west, with the Livery Counter to the south.")
 (WEST TO LH-NIGHT-COACH-YARD)
 (SOUTH TO LH-LIVERY-COUNTER)>

<OBJECT LH-WHEEL-LOFT-PROP
 (IN LH-WHEEL-LOFT) (DESC "wheel shoe") (SYNONYM SHOE) (ADJECTIVE WHEEL)
 (FLAGS NDESCBIT) (ACTION LH-WHEEL-LOFT-PROP-F)>

<ROOM LH-MEWS-BLIND
 (IN ROOMS) (DESC "Mews Blind") (FLAGS RLANDBIT ONBIT)
 (LDESC "A shutter has been shaped to expose one corner of the courtyard without showing who looks out. The Tack Slip is to the east, with the Coach Mouth to the north. The Adjoining Forge is to the south.")
 (EAST TO LH-TACK-SLIP)
 (NORTH TO LH-COACH-MOUTH)
 (SOUTH TO LH-ADJOINING-FORGE)>

<OBJECT LH-MEWS-BLIND-PROP
 (IN LH-MEWS-BLIND) (DESC "slatted blind") (SYNONYM BLIND) (ADJECTIVE SLATTED)
 (FLAGS NDESCBIT) (ACTION LH-MEWS-BLIND-PROP-F)>

<ROOM LH-TACK-SLIP
 (IN ROOMS) (DESC "Tack Slip") (FLAGS RLANDBIT ONBIT)
 (LDESC "Fresh straw in the narrow side passage smells of leather dressing. A cropped lead strap rests on its hook. The Mews Blind is to the west, with the Livery Counter to the east. The Horse Trough is to the south.")
 (WEST TO LH-MEWS-BLIND)
 (EAST TO LH-LIVERY-COUNTER)
 (SOUTH TO LH-HORSE-TROUGH)>

<OBJECT LH-TACK-SLIP-PROP
 (IN LH-TACK-SLIP) (DESC "cropped bridle") (SYNONYM BRIDLE) (ADJECTIVE CROPPED)
 (FLAGS NDESCBIT) (ACTION LH-TACK-SLIP-PROP-F)>

<ROOM LH-LIVERY-COUNTER
 (IN ROOMS) (DESC "Livery Counter") (FLAGS RLANDBIT ONBIT)
 (LDESC "A broad half-height counter has only a pencil line where the delivery ledger used to lie. The Tack Slip is to the west, with the Wheel Loft to the north. The Stable Passage runs south.")
 (WEST TO LH-TACK-SLIP)
 (NORTH TO LH-WHEEL-LOFT)
 (SOUTH TO LH-STABLE-PASSAGE)>

<OBJECT LH-LIVERY-COUNTER-PROP
 (IN LH-LIVERY-COUNTER) (DESC "night docket") (SYNONYM DOCKET) (ADJECTIVE NIGHT)
 (FLAGS NDESCBIT READBIT) (ACTION LH-LIVERY-COUNTER-PROP-F)>

<ROOM LH-ADJOINING-FORGE
 (IN ROOMS) (DESC "Adjoining Forge") (FLAGS RLANDBIT ONBIT)
 (LDESC "A hearth under the old forge vent holds a curled thin piece of iron where the fire would have been. The Horse Trough is to the east, with the Mews Blind to the north.")
 (EAST TO LH-HORSE-TROUGH)
 (NORTH TO LH-MEWS-BLIND)>

<OBJECT LH-ADJOINING-FORGE-PROP
 (IN LH-ADJOINING-FORGE) (DESC "hinge jig") (SYNONYM JIG) (ADJECTIVE HINGE)
 (FLAGS NDESCBIT) (ACTION LH-ADJOINING-FORGE-PROP-F)>

<ROOM LH-HORSE-TROUGH
 (IN ROOMS) (DESC "Horse Trough") (FLAGS RLANDBIT ONBIT)
 (LDESC "The trough is treacherous with frost except for two pale strips of stone. The Adjoining Forge is to the west, with the Stable Passage to the east. The Tack Slip is to the north.")
 (WEST TO LH-ADJOINING-FORGE)
 (EAST TO LH-STABLE-PASSAGE)
 (NORTH TO LH-TACK-SLIP)>

<OBJECT LH-HORSE-TROUGH-PROP
 (IN LH-HORSE-TROUGH) (DESC "trough handle") (SYNONYM HANDLE) (ADJECTIVE TROUGH)
 (FLAGS NDESCBIT) (ACTION LH-HORSE-TROUGH-PROP-F)>

<ROOM LH-STABLE-PASSAGE
 (IN ROOMS) (DESC "Stable Passage") (FLAGS RLANDBIT ONBIT)
 (LDESC "A little luggage chest is wedged above the floor, in the bow of an old cough of wind. The Horse Trough is to the west, with the Livery Counter to the north. The Apothecary Front is to the south.")
 (WEST TO LH-HORSE-TROUGH)
 (NORTH TO LH-LIVERY-COUNTER)
 (SOUTH TO LH-APOTHECARY-FRONT)>

<OBJECT LH-STABLE-PASSAGE-PROP
 (IN LH-STABLE-PASSAGE) (DESC "strap chest") (SYNONYM CHEST) (ADJECTIVE STRAP)
 (FLAGS NDESCBIT) (ACTION LH-STABLE-PASSAGE-PROP-F)>

; === THE MEDICINE BACKSHOPS ===

<ROOM LH-APOTHECARY-FRONT
 (IN ROOMS) (DESC "Apothecary Front") (FLAGS RLANDBIT ONBIT)
 (LDESC "A plain glass front gives just enough light to see a weighing frame on its shelf. Glazer's Bench is to the east, with the Bottle Rinse to the south. The Stable Passage runs north.")
 (EAST TO LH-GLAZER-S-BENCH)
 (SOUTH TO LH-BOTTLE-RINSE)
 (NORTH TO LH-STABLE-PASSAGE)>

<OBJECT LH-APOTHECARY-FRONT-PROP
 (IN LH-APOTHECARY-FRONT) (DESC "ounce weights") (SYNONYM WEIGHTS) (ADJECTIVE OUNCE)
 (FLAGS NDESCBIT) (ACTION LH-APOTHECARY-FRONT-PROP-F)>

<ROOM LH-GLAZER-S-BENCH
 (IN ROOMS) (DESC "Glazer's Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bowl of sugar sand stands under strips of cork ready to be cut. The Apothecary Front is to the west, with the Glass Counter to the east.")
 (WEST TO LH-APOTHECARY-FRONT)
 (EAST TO LH-GLASS-COUNTER)>

<OBJECT LH-GLAZER-S-BENCH-PROP
 (IN LH-GLAZER-S-BENCH) (DESC "cork gauge") (SYNONYM GAUGE GAGE) (ADJECTIVE CORK)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-GLAZER-S-BENCH-PROP-F)>

<ROOM LH-GLASS-COUNTER
 (IN ROOMS) (DESC "Glass Counter") (FLAGS RLANDBIT ONBIT)
 (LDESC "A high counter holds a strip of the label stock face down beside a low bell. Glazer's Bench is to the west, with Cole's Office to the south.")
 (WEST TO LH-GLAZER-S-BENCH)
 (SOUTH TO LH-COLE-S-OFFICE)>

<OBJECT LH-GLASS-COUNTER-PROP
 (IN LH-GLASS-COUNTER) (DESC "label stock") (SYNONYM STOCK) (ADJECTIVE LABEL)
 (FLAGS NDESCBIT READBIT) (ACTION LH-GLASS-COUNTER-PROP-F)>

<ROOM LH-BOTTLE-RINSE
 (IN ROOMS) (DESC "Bottle Rinse") (FLAGS RLANDBIT ONBIT)
 (LDESC "A copper trough under the drain is cut by three deep channels with nothing behind it. The Dosage Room is to the east, with the Apothecary Front to the north. The Cork Cellar is to the south.")
 (EAST TO LH-DOSAGE-ROOM)
 (NORTH TO LH-APOTHECARY-FRONT)
 (SOUTH TO LH-CORK-CELLAR)>

<OBJECT LH-BOTTLE-RINSE-PROP
 (IN LH-BOTTLE-RINSE) (DESC "copper trough") (SYNONYM TROUGH) (ADJECTIVE COPPER)
 (FLAGS NDESCBIT) (ACTION LH-BOTTLE-RINSE-PROP-F)>

<ROOM LH-DOSAGE-ROOM
 (IN ROOMS) (DESC "Dosage Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "A frame laid between two linseed boards keeps instructions in front of the balance. The Bottle Rinse is to the west, with Cole's Office to the east.")
 (WEST TO LH-BOTTLE-RINSE)
 (EAST TO LH-COLE-S-OFFICE)>

<OBJECT LH-DOSAGE-ROOM-PROP
 (IN LH-DOSAGE-ROOM) (DESC "fact sheet") (SYNONYM SHEET) (ADJECTIVE FACT)
 (FLAGS NDESCBIT READBIT) (ACTION LH-DOSAGE-ROOM-PROP-F)>

<ROOM LH-COLE-S-OFFICE
 (IN ROOMS) (DESC "Cole's Office") (FLAGS RLANDBIT ONBIT)
 (LDESC "The little room smells of sawdust. A correspondence slot has a shallow keyed shape at its base. The Dosage Room is to the west, with the Glass Counter to the north. The Bond Cell is to the south.")
 (WEST TO LH-DOSAGE-ROOM)
 (NORTH TO LH-GLASS-COUNTER)
 (SOUTH TO LH-BOND-CELL)>

<OBJECT LH-COLE-S-OFFICE-PROP
 (IN LH-COLE-S-OFFICE) (DESC "order stub") (SYNONYM STUB) (ADJECTIVE ORDER)
 (FDESC "You can reach an order stub here.") (FLAGS TAKEBIT) (ACTION LH-COLE-S-OFFICE-PROP-F)>

<ROOM LH-CORK-CELLAR
 (IN ROOMS) (DESC "Cork Cellar") (FLAGS RLANDBIT ONBIT)
 (LDESC "Flakes of red sealing wax have washed below a cork sorter that is still square to the wall. The Sealer Annex is to the east, with the Bottle Rinse to the north.")
 (EAST TO LH-SEALER-ANNEX)
 (NORTH TO LH-BOTTLE-RINSE)>

<OBJECT LH-CORK-CELLAR-PROP
 (IN LH-CORK-CELLAR) (DESC "sorter drum") (SYNONYM DRUM) (ADJECTIVE SORTER)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-CORK-CELLAR-PROP-F)>

<ROOM LH-SEALER-ANNEX
 (IN ROOMS) (DESC "Sealer Annex") (FLAGS RLANDBIT ONBIT)
 (LDESC "A working taper sits cold in a little cup, set under a flat striking seal. The Cork Cellar is to the west, with the Bond Cell to the east.")
 (WEST TO LH-CORK-CELLAR)
 (EAST TO LH-BOND-CELL)>

<OBJECT LH-SEALER-ANNEX-PROP
 (IN LH-SEALER-ANNEX) (DESC "seal mould") (SYNONYM MOULD) (ADJECTIVE SEAL)
 (FLAGS NDESCBIT) (ACTION LH-SEALER-ANNEX-PROP-F)>

<ROOM LH-BOND-CELL
 (IN ROOMS) (DESC "Bond Cell") (FLAGS RLANDBIT ONBIT)
 (LDESC "Iron bars stop well above the floor where a narrow tray could be passed into the keeping cage. The Sealer Annex is to the west, with Cole's Office to the north. The Rates Vestibule is above.")
 (WEST TO LH-SEALER-ANNEX)
 (NORTH TO LH-COLE-S-OFFICE)
 (UP TO LH-RATES-VESTIBULE)>

<OBJECT LH-BOND-CELL-PROP
 (IN LH-BOND-CELL) (DESC "chemist ledger") (SYNONYM LEDGER) (ADJECTIVE CHEMIST)
 (FLAGS NDESCBIT READBIT) (ACTION LH-BOND-CELL-PROP-F)>

; === THE CIVIL FILES ===

<ROOM LH-RATES-VESTIBULE
 (IN ROOMS) (DESC "Rates Vestibule") (FLAGS RLANDBIT ONBIT)
 (LDESC "The office entrance smells of wet blotting paper. A wide plate is let into the plaster beside an old hatch. The Counter Office is to the east, with the Seal Press to the south. The Bond Cell is below.")
 (EAST TO LH-COUNTER-OFFICE)
 (SOUTH TO LH-SEAL-PRESS)
 (DOWN TO LH-BOND-CELL)>

<OBJECT LH-RATES-VESTIBULE-PROP
 (IN LH-RATES-VESTIBULE) (DESC "district plate") (SYNONYM PLATE) (ADJECTIVE DISTRICT)
 (FLAGS NDESCBIT READBIT) (ACTION LH-RATES-VESTIBULE-PROP-F)>

<ROOM LH-COUNTER-OFFICE
 (IN ROOMS) (DESC "Counter Office") (FLAGS RLANDBIT ONBIT)
 (LDESC "A service counter divides the short end of the office. Dark wax has splashed across a wooden alphabet. The Rates Vestibule is to the west, with the Copy Room to the east.")
 (WEST TO LH-RATES-VESTIBULE)
 (EAST TO LH-COPY-ROOM)>

<OBJECT LH-COUNTER-OFFICE-PROP
 (IN LH-COUNTER-OFFICE) (DESC "file index") (SYNONYM INDEX) (ADJECTIVE FILE)
 (FLAGS NDESCBIT) (ACTION LH-COUNTER-OFFICE-PROP-F)>

<ROOM LH-COPY-ROOM
 (IN ROOMS) (DESC "Copy Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Blotting sand has fallen in a gold bar across the open copy frame. The Counter Office is to the west, with the Inquest Desk to the south.")
 (WEST TO LH-COUNTER-OFFICE)
 (SOUTH TO LH-INQUEST-DESK)>

<OBJECT LH-COPY-ROOM-PROP
 (IN LH-COPY-ROOM) (DESC "copy frame") (SYNONYM FRAME) (ADJECTIVE COPY)
 (FLAGS NDESCBIT) (ACTION LH-COPY-ROOM-PROP-F)>

<ROOM LH-SEAL-PRESS
 (IN ROOMS) (DESC "Seal Press") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two brass leaves grip a counter-matrix by a tiny post. The Sublease Cages is to the east, with the Rates Vestibule to the north. The Copy Ledger Room is to the south.")
 (EAST TO LH-SUBLEASE-CAGES)
 (NORTH TO LH-RATES-VESTIBULE)
 (SOUTH TO LH-COPY-LEDGER-ROOM)>

<OBJECT LH-SEAL-PRESS-PROP
 (IN LH-SEAL-PRESS) (DESC "tile matrix") (SYNONYM MATRIX) (ADJECTIVE TILE)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-SEAL-PRESS-PROP-F)>

<ROOM LH-SUBLEASE-CAGES
 (IN ROOMS) (DESC "Sublease Cages") (FLAGS RLANDBIT ONBIT)
 (LDESC "Each old steel cage has a window with a space just wide enough for an official's key. The Seal Press is to the west, with the Inquest Desk to the east.")
 (WEST TO LH-SEAL-PRESS)
 (EAST TO LH-INQUEST-DESK)>

<OBJECT LH-SUBLEASE-CAGES-PROP
 (IN LH-SUBLEASE-CAGES) (DESC "register window") (SYNONYM WINDOW) (ADJECTIVE REGISTER)
 (FLAGS NDESCBIT) (ACTION LH-SUBLEASE-CAGES-PROP-F)>

<ROOM LH-INQUEST-DESK
 (IN ROOMS) (DESC "Inquest Desk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two pens are chained separately to a wood strip with a ragged blotted end. The Sublease Cages is to the west, with the Copy Room to the north. The Debt Clerk is to the south.")
 (WEST TO LH-SUBLEASE-CAGES)
 (NORTH TO LH-COPY-ROOM)
 (SOUTH TO LH-DEBT-CLERK)>

<OBJECT LH-INQUEST-DESK-PROP
 (IN LH-INQUEST-DESK) (DESC "witness blotter") (SYNONYM BLOTTER) (ADJECTIVE WITNESS)
 (FLAGS NDESCBIT) (ACTION LH-INQUEST-DESK-PROP-F)>

<ROOM LH-COPY-LEDGER-ROOM
 (IN ROOMS) (DESC "Copy Ledger Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "A loose cord lies on a shallow sorting table. The Plans Well is to the east, with the Seal Press to the north.")
 (EAST TO LH-PLANS-WELL)
 (NORTH TO LH-SEAL-PRESS)>

<OBJECT LH-COPY-LEDGER-ROOM-PROP
 (IN LH-COPY-LEDGER-ROOM) (DESC "survey copy") (SYNONYM COPY) (ADJECTIVE SURVEY)
 (FDESC "You can reach a survey copy here.") (FLAGS TAKEBIT) (ACTION LH-COPY-LEDGER-ROOM-PROP-F)>

<ROOM LH-PLANS-WELL
 (IN ROOMS) (DESC "Plans Well") (FLAGS RLANDBIT ONBIT)
 (LDESC "A wide brass cylinder on the sorting table was often rolled ink side up. The Copy Ledger Room is to the west, with the Debt Clerk to the east.")
 (WEST TO LH-COPY-LEDGER-ROOM)
 (EAST TO LH-DEBT-CLERK)>

<OBJECT LH-PLANS-WELL-PROP
 (IN LH-PLANS-WELL) (DESC "plan cylinder") (SYNONYM CYLINDER) (ADJECTIVE PLAN)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-PLANS-WELL-PROP-F)>

<ROOM LH-DEBT-CLERK
 (IN ROOMS) (DESC "Debt Clerk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The small end of the office has a thin tin edge on the counter, to protect the date stamp. The Plans Well is to the west, with the Inquest Desk to the north. The Market Mouth is to the south.")
 (WEST TO LH-PLANS-WELL)
 (NORTH TO LH-INQUEST-DESK)
 (SOUTH TO LH-MARKET-MOUTH)>

<OBJECT LH-DEBT-CLERK-PROP
 (IN LH-DEBT-CLERK) (DESC "debt schedule") (SYNONYM SCHEDULE) (ADJECTIVE DEBT)
 (FLAGS NDESCBIT READBIT) (ACTION LH-DEBT-CLERK-PROP-F)>

; === WICK MARKET ===

<ROOM LH-MARKET-MOUTH
 (IN ROOMS) (DESC "Market Mouth") (FLAGS RLANDBIT ONBIT)
 (LDESC "Thin lamps have been spiked through fish boxes to keep them steady in the wind. The Marrow Stall is to the east, with the Chandlery to the south. The Debt Clerk is to the north.")
 (EAST TO LH-MARROW-STALL)
 (SOUTH TO LH-CHANDLERY)
 (NORTH TO LH-DEBT-CLERK)>

<OBJECT LH-MARKET-MOUTH-PROP
 (IN LH-MARKET-MOUTH) (DESC "fish token") (SYNONYM TOKEN) (ADJECTIVE FISH)
 (FLAGS NDESCBIT) (ACTION LH-MARKET-MOUTH-PROP-F)>

<ROOM LH-MARROW-STALL
 (IN ROOMS) (DESC "Marrow Stall") (FLAGS RLANDBIT ONBIT)
 (LDESC "The canvas has rubbed itself pale against a suspended wood rib. The Market Mouth is to the west, with the Bakers' Corner to the east. The Flower Shed is to the south. The Night Coach Yard is below.")
 (WEST TO LH-MARKET-MOUTH)
 (EAST TO LH-BAKERS-CORNER)
 (SOUTH TO LH-FLOWER-SHED)
 (DOWN TO LH-NIGHT-COACH-YARD)>

<OBJECT LH-MARROW-STALL-PROP
 (IN LH-MARROW-STALL) (DESC "awning rib") (SYNONYM RIB) (ADJECTIVE AWNING)
 (FLAGS NDESCBIT) (ACTION LH-MARROW-STALL-PROP-F)>

<ROOM LH-BAKERS-CORNER
 (IN ROOMS) (DESC "Bakers' Corner") (FLAGS RLANDBIT ONBIT)
 (LDESC "Heat from a shut bakery takes the chill off one slab near the narrow frontage. The Marrow Stall is to the west, with the Scale Shed to the south.")
 (WEST TO LH-MARROW-STALL)
 (SOUTH TO LH-SCALE-SHED)>

<OBJECT LH-BAKERS-CORNER-PROP
 (IN LH-BAKERS-CORNER) (DESC "slate order") (SYNONYM ORDER) (ADJECTIVE SLATE)
 (FLAGS NDESCBIT READBIT) (ACTION LH-BAKERS-CORNER-PROP-F)>

<ROOM LH-CHANDLERY
 (IN ROOMS) (DESC "Chandlery") (FLAGS RLANDBIT ONBIT)
 (LDESC "One tray under the shop eaves holds bundles of wickets for short candles. The Flower Shed is to the east, with the Market Mouth to the north. The Lane Cross runs south.")
 (EAST TO LH-FLOWER-SHED)
 (NORTH TO LH-MARKET-MOUTH)
 (SOUTH TO LH-LANE-CROSS)>

<OBJECT LH-CHANDLERY-PROP
 (IN LH-CHANDLERY) (DESC "wick frame") (SYNONYM FRAME) (ADJECTIVE WICK)
 (FLAGS NDESCBIT) (ACTION LH-CHANDLERY-PROP-F)>

<ROOM LH-FLOWER-SHED
 (IN ROOMS) (DESC "Flower Shed") (FLAGS RLANDBIT ONBIT)
 (LDESC "Cold field-cut flowers lean away from the draught above a dry saucer of old stems. The Chandlery is to the west, with the Scale Shed to the east. The Marrow Stall is to the north.")
 (WEST TO LH-CHANDLERY)
 (EAST TO LH-SCALE-SHED)
 (NORTH TO LH-MARROW-STALL)>

<OBJECT LH-FLOWER-SHED-PROP
 (IN LH-FLOWER-SHED) (DESC "dry posy") (SYNONYM POSY) (ADJECTIVE DRY)
 (FLAGS NDESCBIT) (ACTION LH-FLOWER-SHED-PROP-F)>

<ROOM LH-SCALE-SHED
 (IN ROOMS) (DESC "Scale Shed") (FLAGS RLANDBIT ONBIT)
 (LDESC "The right pan of the old market scales has a thin wedge of foreign wood below it. The Flower Shed is to the west, with the Bakers' Corner to the north. The Fire Basket is to the south.")
 (WEST TO LH-FLOWER-SHED)
 (NORTH TO LH-BAKERS-CORNER)
 (SOUTH TO LH-FIRE-BASKET)>

<OBJECT LH-SCALE-SHED-PROP
 (IN LH-SCALE-SHED) (DESC "birch shim") (SYNONYM SHIM) (ADJECTIVE BIRCH)
 (FLAGS NDESCBIT) (ACTION LH-SCALE-SHED-PROP-F)>

<ROOM LH-LANE-CROSS
 (IN ROOMS) (DESC "Lane Cross") (FLAGS RLANDBIT ONBIT)
 (LDESC "A messenger's wooden marker sits where two shop lamps no longer overlap. The Crate Walk runs east, with the Chandlery to the north.")
 (EAST TO LH-CRATE-WALK)
 (NORTH TO LH-CHANDLERY)>

<OBJECT LH-LANE-CROSS-PROP
 (IN LH-LANE-CROSS) (DESC "messenger board") (SYNONYM BOARD) (ADJECTIVE MESSENGER)
 (FLAGS NDESCBIT READBIT) (ACTION LH-LANE-CROSS-PROP-F)>

<ROOM LH-CRATE-WALK
 (IN ROOMS) (DESC "Crate Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is a little red sealing ring stuck to a crate side at finger height. The Lane Cross runs west, with the Fire Basket to the east.")
 (WEST TO LH-LANE-CROSS)
 (EAST TO LH-FIRE-BASKET)>

<OBJECT LH-CRATE-WALK-PROP
 (IN LH-CRATE-WALK) (DESC "crate ring") (SYNONYM RING) (ADJECTIVE CRATE)
 (FLAGS NDESCBIT) (ACTION LH-CRATE-WALK-PROP-F)>

<ROOM LH-FIRE-BASKET
 (IN ROOMS) (DESC "Fire Basket") (FLAGS RLANDBIT ONBIT)
 (LDESC "The rim of the coal basket is cooler than the glowing middle. The Crate Walk runs west, with the Scale Shed to the north. The Boundary Alcove is below.")
 (WEST TO LH-CRATE-WALK)
 (NORTH TO LH-SCALE-SHED)
 (DOWN TO LH-BOUNDARY-ALCOVE)>

<OBJECT LH-FIRE-BASKET-PROP
 (IN LH-FIRE-BASKET) (DESC "delivery label") (SYNONYM LABEL) (ADJECTIVE DELIVERY)
 (FDESC "You can reach a delivery label here.") (FLAGS TAKEBIT) (ACTION LH-FIRE-BASKET-PROP-F)>

; === THE GARDEN OCCUPATIONS ===

<ROOM LH-LOWER-WALL
 (IN ROOMS) (DESC "Lower Wall") (FLAGS RLANDBIT ONBIT)
 (LDESC "The underside of a high garden wall gives a little shelter from the fine rain. The way forks east to the Walled Beds and south to the Fruit Wall. The Lamp Slope is to the west. The Garden is above.")
 (EAST TO LH-WALLED-BEDS)
 (SOUTH TO LH-FRUIT-WALL) (WEST TO LH-LAMP-SLOPE)
 (UP TO GARDEN)>

<OBJECT LH-LOWER-WALL-PROP
 (IN LH-LOWER-WALL) (DESC "wall socket") (SYNONYM SOCKET) (ADJECTIVE WALL)
 (FLAGS NDESCBIT) (ACTION LH-LOWER-WALL-PROP-F)>

<ROOM LH-WALLED-BEDS
 (IN ROOMS) (DESC "Walled Beds") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wire circles gather brown holly leaves in three spots on the dark soil. The Lower Wall is to the west, with the Seed Loft to the east.")
 (WEST TO LH-LOWER-WALL)
 (EAST TO LH-SEED-LOFT)>

<OBJECT LH-WALLED-BEDS-PROP
 (IN LH-WALLED-BEDS) (DESC "holly screen") (SYNONYM SCREEN) (ADJECTIVE HOLLY)
 (FLAGS NDESCBIT) (ACTION LH-WALLED-BEDS-PROP-F)>

<ROOM LH-SEED-LOFT
 (IN ROOMS) (DESC "Seed Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "A little shelves room retains dry straw under an old seed sorter. The Walled Beds is to the west, with the Drain Walk to the south.")
 (WEST TO LH-WALLED-BEDS)
 (SOUTH TO LH-DRAIN-WALK)>

<OBJECT LH-SEED-LOFT-PROP
 (IN LH-SEED-LOFT) (DESC "seed tin") (SYNONYM TIN) (ADJECTIVE SEED)
 (FLAGS NDESCBIT) (ACTION LH-SEED-LOFT-PROP-F)>

<ROOM LH-FRUIT-WALL
 (IN ROOMS) (DESC "Fruit Wall") (FLAGS RLANDBIT ONBIT)
 (LDESC "Sun would reach this flat slope before the rest of the garden. Dark strips of iron still support its frame. The way forks east to the West Tool Cell and north to the Lower Wall. The Cold Peach House is to the south.")
 (EAST TO LH-WEST-TOOL-CELL)
 (NORTH TO LH-LOWER-WALL)
 (SOUTH TO LH-COLD-PEACH-HOUSE)>

<OBJECT LH-FRUIT-WALL-PROP
 (IN LH-FRUIT-WALL) (DESC "fruit bracket") (SYNONYM BRACKET) (ADJECTIVE FRUIT)
 (FLAGS NDESCBIT) (ACTION LH-FRUIT-WALL-PROP-F)>

<ROOM LH-WEST-TOOL-CELL
 (IN ROOMS) (DESC "West Tool Cell") (FLAGS RLANDBIT ONBIT)
 (LDESC "A wooden tool stand remains under the narrow brick arch, its old feet sunk level with the floor. The Fruit Wall is to the west, with the Drain Walk to the east. The Keeper Steps are to the south.")
 (WEST TO LH-FRUIT-WALL)
 (EAST TO LH-DRAIN-WALK)
 (SOUTH TO LH-KEEPER-STEPS)>

<OBJECT LH-WEST-TOOL-CELL-PROP
 (IN LH-WEST-TOOL-CELL) (DESC "tool stand") (SYNONYM STAND) (ADJECTIVE TOOL)
 (FLAGS NDESCBIT) (ACTION LH-WEST-TOOL-CELL-PROP-F)>

<ROOM LH-DRAIN-WALK
 (IN ROOMS) (DESC "Drain Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "A band of clay about a hand wide shows where the ground slopes into an old lined drain. The West Tool Cell is to the west, with the Seed Loft to the north. The Boundary Alcove is to the south.")
 (WEST TO LH-WEST-TOOL-CELL)
 (NORTH TO LH-SEED-LOFT)
 (SOUTH TO LH-BOUNDARY-ALCOVE)>

<OBJECT LH-DRAIN-WALK-PROP
 (IN LH-DRAIN-WALK) (DESC "grille bolt") (SYNONYM BOLT) (ADJECTIVE GRILLE)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-DRAIN-WALK-PROP-F)>

<ROOM LH-COLD-PEACH-HOUSE
 (IN ROOMS) (DESC "Cold Peach House") (FLAGS RLANDBIT ONBIT)
 (LDESC "A damp cord runs from a dying branch to the outside window guide. The Keeper Steps are to the east, with the Fruit Wall to the north.")
 (EAST TO LH-KEEPER-STEPS)
 (NORTH TO LH-FRUIT-WALL)>

<OBJECT LH-COLD-PEACH-HOUSE-PROP
 (IN LH-COLD-PEACH-HOUSE) (DESC "peach net") (SYNONYM NET) (ADJECTIVE PEACH)
 (FLAGS NDESCBIT) (ACTION LH-COLD-PEACH-HOUSE-PROP-F)>

<ROOM LH-KEEPER-STEPS
 (IN ROOMS) (DESC "Keeper Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two garments could hang below the rail without either touching the wet wall. The way forks west to the Cold Peach House and east to the Boundary Alcove. The way forks north to the West Tool Cell and southeast to the Witness Court.")
 (WEST TO LH-COLD-PEACH-HOUSE)
 (EAST TO LH-BOUNDARY-ALCOVE)
 (NORTH TO LH-WEST-TOOL-CELL)
 (SE TO LH-WITNESS-COURT)>

<OBJECT LH-KEEPER-STEPS-PROP
 (IN LH-KEEPER-STEPS) (DESC "dry smock") (SYNONYM SMOCK) (ADJECTIVE DRY)
 (FLAGS NDESCBIT) (ACTION LH-KEEPER-STEPS-PROP-F)>

<ROOM LH-BOUNDARY-ALCOVE
 (IN ROOMS) (DESC "Boundary Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "A bent iron fence part forms a braid over a shallow black sill. The way forks west to the Keeper Steps and north to the Drain Walk. The Fire Basket is above.")
 (WEST TO LH-KEEPER-STEPS)
 (NORTH TO LH-DRAIN-WALK)
 (UP TO LH-FIRE-BASKET)>

<OBJECT LH-BOUNDARY-ALCOVE-PROP
 (IN LH-BOUNDARY-ALCOVE) (DESC "iron braid") (SYNONYM BRAID) (ADJECTIVE IRON)
 (FLAGS NDESCBIT) (ACTION LH-BOUNDARY-ALCOVE-PROP-F)>

; === STATEMENTS OUTSIDE THE HOUSE ===

<OBJECT LH-WATCH-NICHE-PROP
 (IN LH-WATCH-NICHE) (DESC "watch clock") (SYNONYM CLOCK) (ADJECTIVE WATCH)
 (FLAGS NDESCBIT) (ACTION LH-WATCH-NICHE-PROP-F)>

<OBJECT LH-WATCH-KITCHEN-PROP
 (IN LH-WATCH-KITCHEN) (DESC "warm stove") (SYNONYM STOVE) (ADJECTIVE WARM)
 (FLAGS NDESCBIT) (ACTION LH-WATCH-KITCHEN-PROP-F)>

<OBJECT LH-WOMEN-S-LANDING-PROP
 (IN LH-WOMEN-S-LANDING) (DESC "landing log") (SYNONYM LOG) (ADJECTIVE LANDING)
 (FLAGS NDESCBIT READBIT) (ACTION LH-WOMEN-S-LANDING-PROP-F)>

<OBJECT LH-WITNESS-COURT-PROP
 (IN LH-WITNESS-COURT) (DESC "street reflector") (SYNONYM REFLECTOR) (ADJECTIVE STREET)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-WITNESS-COURT-PROP-F)>

<OBJECT LH-TAPE-ROOM-PROP
 (IN LH-TAPE-ROOM) (DESC "pin tray") (SYNONYM TRAY) (ADJECTIVE PIN)
 (FLAGS NDESCBIT) (ACTION LH-TAPE-ROOM-PROP-F)>

<OBJECT LH-PORTICO-FLAT-PROP
 (IN LH-PORTICO-FLAT) (DESC "curtain ring") (SYNONYM RING) (ADJECTIVE CURTAIN)
 (FLAGS NDESCBIT) (ACTION LH-PORTICO-FLAT-PROP-F)>

<OBJECT LH-WORK-BENCH-PROP
 (IN LH-WORK-BENCH) (DESC "rubbing template") (SYNONYM TEMPLATE) (ADJECTIVE RUBBING)
 (FLAGS NDESCBIT) (ACTION LH-WORK-BENCH-PROP-F)>

<OBJECT LH-COMMON-TABLE-PROP
 (IN LH-COMMON-TABLE) (DESC "sealed statement") (SYNONYM STATEMENT) (ADJECTIVE SEALED)
 (FDESC "You can reach a sealed statement here.") (FLAGS TAKEBIT) (ACTION LH-COMMON-TABLE-PROP-F)>

<OBJECT LH-DELIVERY-STAIR-PROP
 (IN LH-DELIVERY-STAIR) (DESC "witness box") (SYNONYM BOX) (ADJECTIVE WITNESS)
 (FLAGS NDESCBIT) (ACTION LH-DELIVERY-STAIR-PROP-F)>

;"People and fixtures of the covered crescent."
<OBJECT LH-KIT-BELL (IN LH-LITHO-PORCH) (DESC "Kit Bell")
 (SYNONYM KIT BELL ARTIST PRINTER) (ADJECTIVE KIT)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (ACTION LH-KIT-BELL-F)>

<OBJECT LH-NELL-BAINES (IN LH-WAITING-ROOM) (DESC "Nell Baines")
 (SYNONYM NELL BAINES WITNESS WOMAN) (ADJECTIVE NELL)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (ACTION LH-NELL-BAINES-F)>

<OBJECT LH-PRINT-BOARD (IN LH-LITHO-PORCH) (DESC "drawing board")
 (SYNONYM BOARD DRAWING SKETCH) (ADJECTIVE DRAWING)
 (FLAGS NDESCBIT) (ACTION LH-PRINT-BOARD-F)>

<OBJECT LH-GAS-MANTLE (IN LH-INNER-TURN) (DESC "gas mantle")
 (SYNONYM MANTLE LAMP LIGHT) (ADJECTIVE GAS)
 (FLAGS NDESCBIT) (ACTION LH-GAS-MANTLE-F)>

<OBJECT LH-FLOOR-GUIDE (IN LH-LAMP-STEPS) (DESC "groove")
 (SYNONYM GROOVE TRACK MARK) (FLAGS NDESCBIT) (ACTION LH-FLOOR-GUIDE-F)>

<OBJECT LH-PEWTER-GUTTER (IN LH-BRICK-ARCADE) (DESC "gutter")
 (SYNONYM GUTTER CHANNEL) (FLAGS NDESCBIT) (ACTION LH-PEWTER-GUTTER-F)>

<OBJECT LH-SLOPE-DRAIN (IN LH-LAMP-SLOPE) (DESC "drain")
 (SYNONYM DRAIN GRATE) (FLAGS NDESCBIT) (ACTION LH-SLOPE-DRAIN-F)>

<OBJECT LH-PRINT-OPENING (IN LH-PRINT-WINDOW) (DESC "print window")
 (SYNONYM WINDOW OPENING PANE) (ADJECTIVE PRINT)
 (FLAGS NDESCBIT) (ACTION LH-PRINT-OPENING-F)>
