<GLOBAL LH-DEBT-TRACED <>>
<GLOBAL LH-DRUG-PROVED <>>
<GLOBAL LH-DUPLICATE-READ <>>
<GLOBAL LH-FERRY-PROVED <>>
<GLOBAL LH-HOUR <>>
<GLOBAL LH-STAIR-PROVED <>>
<GLOBAL LH-WITNESS-LOGGED <>>

<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT>
<VERSION ZIP>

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
    <LTABLE "Umstehende"
         "Zeuge"
         "Ermittler"
         "Detektiv"
         "Meisterdetektiv">>

; === ROOMS ===

<ROOM ASHWORTH-MANOR-GATE
 (SOUTH TO LH-FOG-LANDING)
      (IN ROOMS)
      (DESC "Am Tor von Ashworth Manor")
      (ACTION GATE-FCN)
      (NORTH TO ASHWORTH-ENTRANCE-HALL)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL FOG GATES PATH)>

<ROOM ASHWORTH-ENTRANCE-HALL
      (IN ROOMS)
      (DESC "Eingangshalle von Ashworth Manor")
      (ACTION ENTRANCE-HALL-FCN)
      (NORTH TO STUDY IF STUDY-DOOR IS OPEN ELSE "Die Tür zum Arbeitszimmer ist geschlossen.")
      (SOUTH TO ASHWORTH-MANOR-GATE)
      (EAST TO LIBRARY)
      (WEST TO DINING-ROOM)
      (DOWN TO KITCHEN)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL CHANDELIER PORTRAITS RUG STUDY-DOOR BELL-WIRE FOG
              CASE-TOPIC EXPERIMENTS-TOPIC POISON-TOPIC)>

<ROOM STUDY
      (IN ROOMS)
      (DESC "Arbeitszimmer")
      (ACTION STUDY-FCN)
      (SOUTH TO ASHWORTH-ENTRANCE-HALL IF STUDY-DOOR IS OPEN ELSE "Die Tür zum Arbeitszimmer ist geschlossen.")
      (SW TO GARDEN IF WINDOW IS OPEN ELSE "Das Fenster ist geschlossen.")
	  (DOWN TO SECRET-PASSAGE IF CIPHER-SOLVED)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL DESK FIREPLACE WINDOW CHALK-OUTLINE STUDY-DOOR FOG
              MORIARTY-TOPIC HUDSON-NAME ASHWORTH-NAME)>

<ROOM LIBRARY
      (IN ROOMS)
      (DESC "Bibliothek")
      (ACTION LIBRARY-FCN)
      (WEST TO ASHWORTH-ENTRANCE-HALL)
      (EAST TO SECRET-PASSAGE IF CIPHER-SOLVED)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL BOOKSHELF READING-DESK FIREPLACE COLORED-MARKERS FOG
              EXPERIMENTS-TOPIC POISON-TOPIC)>

<ROOM DINING-ROOM
      (IN ROOMS)
      (DESC "Speisezimmer")
      (ACTION DINING-ROOM-FCN)
      (EAST TO ASHWORTH-ENTRANCE-HALL)
      (NORTH TO PANTRY)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL TABLE PORTRAITS WINE-CABINET FOG
              MARRIAGE-TOPIC ALIBI-TOPIC CASE-TOPIC)>

<ROOM KITCHEN
      (IN ROOMS)
      (DESC "Küche")
      (ACTION KITCHEN-FCN)
      (UP TO ASHWORTH-ENTRANCE-HALL)
      (WEST TO GARDEN)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL POTS HEARTH SERVANT-BELL DRAWER KETTLE FOG)>

<ROOM GARDEN
 (DOWN TO LH-LOWER-WALL)
      (IN ROOMS)
      (DESC "Garten")
      (ACTION GARDEN-FCN)
      (EAST TO KITCHEN)
      (NORTH TO GREENHOUSE)
      (SOUTH TO SERVANTS-QUARTERS)
	  (NE TO STUDY IF WINDOW IS OPEN ELSE "Das Studienfenster ist geschlossen.")
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL FOUNTAIN HEDGES FOG)>

<ROOM GREENHOUSE
      (IN ROOMS)
      (DESC "Gewächshaus")
      (ACTION GREENHOUSE-FCN)
      (SOUTH TO GARDEN)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL PLANTS LABELS BENCH FOG)>

<ROOM SERVANTS-QUARTERS
      (IN ROOMS)
      (DESC "Dienerquartier")
      (ACTION SERVANTS-QUARTERS-FCN)
      (NORTH TO GARDEN)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL BEDS TRUNK UNIFORMS FOG
              MASTER-TOPIC ALIBI-TOPIC KEY-TOPIC MORIARTY-TOPIC)>

<ROOM SECRET-PASSAGE
      (IN ROOMS)
      (DESC "Geheimgang")
      (ACTION SECRET-PASSAGE-FCN)
      (WEST TO LIBRARY)
      (UP TO STUDY)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL STONE-WALLS COBWEBS DUST FOG)>

<ROOM PANTRY
 (UP TO LH-WOMEN-S-LANDING)
      (IN ROOMS)
      (DESC "Speisekammer")
      (ACTION PANTRY-FCN)
      (SOUTH TO DINING-ROOM)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL SHELVES FOG)>

;"Keep the late witness room destinations packed before the long fixture list."

<ROOM LH-WATCH-NICHE
 (IN ROOMS) (DESC "Wachnische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Tief unter dem Messingzifferblatt tickt es hin und wieder. Östlich liegt die Wachküche, südlich der Zeugenhof.")
 (EAST TO LH-WATCH-KITCHEN)
 (SOUTH TO LH-WITNESS-COURT)>
<ROOM LH-WATCH-KITCHEN
 (IN ROOMS) (DESC "Wachküche") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Kessel steht tief genug, dass man sich daran beide Hände wärmen und immer noch die Tür hören kann. Im Westen ist die Wachnische. Nach Osten geht es zum Frauensteg.")
 (WEST TO LH-WATCH-NICHE)
 (EAST TO LH-WOMEN-S-LANDING)>
<ROOM LH-WOMEN-S-LANDING
 (IN ROOMS) (DESC "Frauensteg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Wachbuch lehnt zwischen dem Regenfass und der Leine mit den nassen Kleidern. Die Wachküche liegt westlich, die Wohnung am Säulengang südlich. Nach Osten geht es in die Backsteinarkade, nach unten in die Speisekammer.")
 (WEST TO LH-WATCH-KITCHEN) (EAST TO LH-BRICK-ARCADE)
 (SOUTH TO LH-PORTICO-FLAT)
 (DOWN TO PANTRY)>
<ROOM LH-WITNESS-COURT
 (IN ROOMS) (DESC "Zeugenhof") (FLAGS RLANDBIT ONBIT)
 (LDESC "Durch eine niedrige Glasscheibe blickst du auf den Bürgersteig. Die Bänderkammer liegt im Osten, die Wachnische im Norden und die Werkbank im Süden. Nach Nordwesten führt die Treppe des Gartenwarts hinauf.")
 (EAST TO LH-TAPE-ROOM)
 (NORTH TO LH-WATCH-NICHE)
 (SOUTH TO LH-WORK-BENCH)
 (NW TO LH-KEEPER-STEPS)>
<ROOM LH-TAPE-ROOM
 (IN ROOMS) (DESC "Bänderkammer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Im kleinen Mietzimmer liegt neben einem Messinglöffel ein Bündel ausgefranster roter Baumwollbänder. Im Westen liegt der Zeugenhof, im Osten die Wohnung am Säulengang.")
 (WEST TO LH-WITNESS-COURT)
 (EAST TO LH-PORTICO-FLAT)>
<ROOM LH-PORTICO-FLAT
 (IN ROOMS) (DESC "Wohnung am Säulengang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Über dem billigen, am Ring ganz heruntergezogenen Vorhang ist die obere Fensterhälfte frei. Westlich liegt die Bänderkammer, nördlich der Frauensteg und südlich die Liefertreppe.")
 (WEST TO LH-TAPE-ROOM)
 (NORTH TO LH-WOMEN-S-LANDING)
 (SOUTH TO LH-DELIVERY-STAIR)>
<ROOM LH-WORK-BENCH
 (IN ROOMS) (DESC "Werkbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Im Licht eines kleinen Fensters glänzt ein feiner Faden neben einer hufeisenförmigen Schablone mit gezogenen Linien. Der Gemeinschaftstisch steht im Osten, der Zeugenhof liegt im Norden.")
 (EAST TO LH-COMMON-TABLE)
 (NORTH TO LH-WITNESS-COURT)>
<ROOM LH-COMMON-TABLE
 (IN ROOMS) (DESC "Gemeinschaftstisch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Lampenkegel fällt auf eine kalte Stelle des Bocktischs. Im Westen liegt die Werkbank, im Osten die Liefertreppe.")
 (WEST TO LH-WORK-BENCH)
 (EAST TO LH-DELIVERY-STAIR)>
<ROOM LH-DELIVERY-STAIR
 (IN ROOMS) (DESC "Liefertreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Auf dem Absatz wurde zwischen zwei tiefen Löchern in der Mauer ein Briefkasten aus Messing befestigt. Im Westen steht der Gemeinschaftstisch, im Norden liegt die Wohnung am Säulengang. Nach unten geht es zur Bough-Fähre.")
 (WEST TO LH-COMMON-TABLE)
 (NORTH TO LH-PORTICO-FLAT)
 (DOWN TO LH-BOUGH-FERRY)>

;"The witness's covered crescent. Connects old routes without imposing a gate."

<OBJECT LH-CRESCENT-WITNESS-TOPIC (IN LOCAL-GLOBALS)
 (DESC "Zeugenaussage") (SYNONYM STATEMENT TESTIMONY ZEUGENAUSSAGE)
 (FLAGS NDESCBIT)>

<OBJECT LH-COURT-BLIND
 (IN LOCAL-GLOBALS) (DESC "Segeltuchrollo") (SYNONYM BLIND SCREEN ROLLO SEGELTUCHROLLO)
 (ADJECTIVE CANVAS) (FLAGS NDESCBIT OPENBIT)
 (ACTION LH-COURT-BLIND-F)>

<ROOM LH-LAMP-SLOPE (IN ROOMS) (DESC "Lampenrampe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Lampenlicht reicht ungefähr bis auf halbe Höhe der Ziegelrampe, wo eine gusseiserne Rinne den Weg kreuzt. Im Osten liegt die Untere Mauer. Westlich ist das Vordach der Steindruckerei zu sehen, im Süden geht die Lampentreppe hinab.")
 (EAST TO LH-LOWER-WALL) (WEST TO LH-LITHO-PORCH) (SOUTH TO LH-LAMP-STEPS)>

<ROOM LH-LITHO-PORCH (IN ROOMS) (DESC "Vorhalle der Steindruckerei") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hinter dem Vordach tupft Kit Bell mit einem Stück Brot an einer sauberen Ecke seines Zeichenbretts. Im Osten liegt die Lampenrampe. Im Westen ist das Fenster der Druckerei, an dem er gearbeitet hat.")
 (EAST TO LH-LAMP-SLOPE) (WEST TO LH-PRINT-WINDOW) (GLOBAL LH-CRESCENT-WITNESS-TOPIC)>

<ROOM LH-PRINT-WINDOW (IN ROOMS) (DESC "Fenster der Druckerei") (FLAGS RLANDBIT ONBIT)
 (ACTION LH-PRINT-WINDOW-F) (GLOBAL LH-COURT-BLIND)
 (EAST TO LH-LITHO-PORCH) (SOUTH TO LH-BRICK-ARCADE)>

<ROOM LH-BRICK-ARCADE (IN ROOMS) (DESC "Backsteinarkade") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter den Backsteinbögen können zwei Leute aneinander vorbeigehen, ohne sich zu streifen. Der Regen läuft unten am Bogen in einer Rinne ab. Im Westen liegt der Frauensteg, im Norden das Fenster der Druckerei und im Osten der überdachte Warteraum.")
 (WEST TO LH-WOMEN-S-LANDING) (NORTH TO LH-PRINT-WINDOW) (EAST TO LH-WAITING-ROOM)>

<ROOM LH-WAITING-ROOM (IN ROOMS) (DESC "Überdachter Warteraum") (FLAGS RLANDBIT ONBIT)
 (ACTION LH-WAITING-ROOM-F) (GLOBAL LH-COURT-BLIND LH-CRESCENT-WITNESS-TOPIC)
 (WEST TO LH-BRICK-ARCADE) (SOUTH TO LH-CLOTH-RECESS)>

<ROOM LH-CLOTH-RECESS (IN ROOMS) (DESC "Tuchnische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Innenseite des Leinwandrollos läuft an einer Führung in der Wand entlang. Die Stange hängt auf Schulterhöhe in einem Haken. Im Norden ist der Warteraum, im Osten der Innere Bogen.")
 (NORTH TO LH-WAITING-ROOM) (EAST TO LH-INNER-TURN) (GLOBAL LH-COURT-BLIND)>

<ROOM LH-INNER-TURN (IN ROOMS) (DESC "Innerer Bogen") (FLAGS RLANDBIT ONBIT)
 (LDESC "In der Ecke zischt leise der Glühstrumpf. Von hier aus versperrt die Mauer den Blick aufs Fenster jenseits des Hofs, wie das Rollo auch steht. Die Tuchnische liegt im Westen, die Lampentreppe im Norden.")
 (WEST TO LH-CLOTH-RECESS) (NORTH TO LH-LAMP-STEPS)>

<ROOM LH-LAMP-STEPS (IN ROOMS) (DESC "Lampentreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Über die alten Stufen zieht sich eine Rinne. Die Wagen haben sie hinterlassen, lange bevor hier das Vordach gebaut wurde. Im Norden liegt die Lampenrampe, im Süden der Innere Bogen. Das Fenster der Druckerei bleibt auf diesem Weg außer Sicht.")
 (NORTH TO LH-LAMP-SLOPE) (SOUTH TO LH-INNER-TURN)>

; === OBJECTS ===

<OBJECT TELEGRAM
      (INTERACTIONS "READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN ASHWORTH-MANOR-GATE)
      (DESC "zerknittertes Telegramm")
      (FDESC "Ein Stein hält ein zerknittertes Telegramm fest.")
      (LDESC "Hier liegt ein Telegramm mit Regenflecken.")
      (SYNONYM TELEGRAM MESSAGE TELEGRAMM DEPESCHE)
      (ADJECTIVE ZERKNITTERT)
      (FLAGS TAKEBIT READBIT)
      (ACTION TELEGRAM-F)>

<OBJECT STUDY-DOOR
      (IN LOCAL-GLOBALS)
      (DESC "Arbeitszimmertür")
      (LDESC "Eine massive Eichentür trennt das Arbeitszimmer von der Eingangshalle. Ihr Messingschloss ist alt und solide.")
      (SYNONYM DOOR ENTRANCE BOLT ARBEITSZIMMERTÜR ARBEITSZIMMERTUER TÜR TUER)
      (ADJECTIVE EICHEN VERSCHLOSSEN)
      (FLAGS DOORBIT NDESCBIT)
      ;"Only a key or a pick is a sensible thing to try in this lock."
      (INTERACTIONS "OPEN:KEYRING,LOCKPICK-SET;UNLOCK:KEYRING,LOCKPICK-SET")
      (ACTION STUDY-DOOR-F)>

; --- Evidence Objects ---

<OBJECT DEAD-LETTER
      (INTERACTIONS "READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN STUDY)
      (DESC "ungesandter Brief")
      (LDESC "Hier liegt ein nie abgeschickter Brief. Das Papier ist vergilbt.")
      (SYNONYM LETTER PAPER DEAD-LETTER ENVELOPE BRIEF SCHREIBEN UMSCHLAG)
      (ADJECTIVE UNGESANDT NICHTABGESCHICKT VERGILBT)
      (FLAGS NDESCBIT TAKEBIT READBIT INVISIBLE)
      (ACTION DEAD-LETTER-F)>

<OBJECT BLOOD-STAINED-KNIFE
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN GARDEN)
      (DESC "blutiges Messer")
      (LDESC "Hier liegt ein blutiges Messer.")
      (SYNONYM KNIFE BLADE WEAPON BLOOD-STAINED-KNIFE DAGGER MESSER KLINGE DOLCH)
      (ADJECTIVE BLUTIG CHIRURGISCH)
      (FLAGS NDESCBIT TAKEBIT WEAPONBIT INVISIBLE)
      (ACTION BLOOD-STAINED-KNIFE-F)>

<OBJECT LOCKED-BOX
      (IN STUDY)
      (DESC "verschlossenes Kästchen")
      (SYNONYM BOX CONTAINER DIAL ENGRAVINGS ENGRAVING KÄSTCHEN KAESTCHEN SCHATULLE DREHSCHEIBE)
      (ADJECTIVE VERSCHLOSSEN GRAVIERT)
      (FLAGS NDESCBIT CONTBIT SEARCHBIT TURNBIT)
      ;"The dial takes a name and nothing else; the box has no keyhole."
      (INTERACTIONS "ALIGN:MORIARTY-TOPIC,HUDSON-NAME,ASHWORTH-NAME")
      (ACTION LOCKED-BOX-F)>

<OBJECT POISON-BOTTLE
      (INTERACTIONS "USE-ON:PLANTS;READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN STUDY)
      (DESC "Giftflasche")
      (LDESC "Hier liegt ein kleines Glasfläschchen mit verblasstem Etikett.")
      (SYNONYM BOTTLE VIAL POISON-BOTTLE LABEL GIFTFLASCHE GIFTFLÄSCHCHEN FLASCHE FLÄSCHCHEN)
      (ADJECTIVE GIFTIG)
      (FLAGS NDESCBIT TAKEBIT READBIT)
      (ACTION POISON-BOTTLE-F)>

<OBJECT SECRET-LEDGER
      (INTERACTIONS "READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN LIBRARY)
      (DESC "geheimes Kontobuch")
      (LDESC "Hier liegt ein ledergebundenes Kassenbuch.")
      (SYNONYM LEDGER BOOK ACCOUNT ACCOUNTS KONTOBUCH HAUPTBUCH)
      (ADJECTIVE GEHEIM LEDERGEBUNDEN)
      (FLAGS NDESCBIT TAKEBIT READBIT)
      (ACTION SECRET-LEDGER-F)>

; --- Tool Objects ---

<OBJECT MAGNIFYING-GLASS
      (INTERACTIONS "USE-ON:FOOTPRINT-CAST,SECRET-LEDGER,DEAD-LETTER,POISON-BOTTLE,BLOOD-STAINED-KNIFE,WAX-SEAL;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN ASHWORTH-ENTRANCE-HALL)
      (DESC "Lupe")
      (LDESC "Hier liegt eine Lupe mit Messingfassung.")
      (SYNONYM GLASS LENS MAGNIFIER HANDLE LUPE VERGRÖSSERUNGSGLAS VERGROESSERUNGSGLAS)
      (ADJECTIVE MESSING)
      (FLAGS NDESCBIT TAKEBIT TRANSBIT)
      (ACTION MAGNIFYING-GLASS-F)>

<OBJECT LEATHER-ROLL
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN DRAWER)
      (DESC "Lederrolle")
      (FDESC "In der offenen Schublade liegt eine Lederrolle.")
      (LDESC "Hier liegt eine Lederrolle.")
      (SYNONYM ROLL WRAP LEDERROLLE ROLLE)
      
      (FLAGS CONTBIT TAKEBIT)
      (CAPACITY 5)
      (SIZE 3)
      (ACTION LEATHER-ROLL-F)>

<OBJECT LOCKPICK-SET
      (INTERACTIONS "USE-ON:WINDOW,STUDY-DOOR;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN LEATHER-ROLL)
      (DESC "Satz Dietriche")
      (LDESC "Hier liegt ein Satz Dietriche mit abgenutzten Spitzen.")
      (SYNONYM SET PICKS TOOLS LOCKPICK LOCKPICK-SET PICK DIETRICHE DIETRICH)
      (ADJECTIVE LOCKPICK BURGLAR BURGLARS METAL FINE STEEL THIN)
      (FLAGS TAKEBIT TOOLBIT)
      (ACTION LOCKPICK-SET-F)>

<OBJECT LANTERN
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN SERVANTS-QUARTERS)
      (DESC "Laterne")
      (LDESC "Hier steht eine Messinglaterne.")
      (SYNONYM LANTERN LAMP LIGHT LATERNE)
      (ADJECTIVE OIL BRASS CLEAN FULL)
      (FLAGS NDESCBIT TAKEBIT LIGHTBIT)
      (ACTION LANTERN-F)>

<OBJECT KEYRING
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN MR-HUDSON)
      (DESC "Schlüsselbund")
      (LDESC "Hier liegt ein Schlüsselbund.")
      (SYNONYM KEYRING KEYS KEY SCHLÜSSEL SCHLUESSEL)
      
      (FLAGS TAKEBIT TOOLBIT)
      (ACTION KEYRING-F)>

; --- Clue Objects ---

<OBJECT TORN-PAGE
      (INTERACTIONS "READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN LIBRARY)
      (DESC "herausgerissene Seite")
      (LDESC "Hier liegt eine ausgerissene Seite voller handschriftlicher Notizen.")
      (SYNONYM PAGE FRAGMENT TORN-PAGE PAPER NOTES SEITE BLATT)
      (ADJECTIVE HERAUSGERISSEN ZERRISSEN)
      (FLAGS NDESCBIT TAKEBIT READBIT)
      (ACTION TORN-PAGE-F)>

<OBJECT COLORED-MARKERS
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "farbige Bänder")
      (LDESC "Rote, blaue, grüne und gelbe Bänder sind an den Bücherregalen festgebunden. Offenbar gehören sie zu einem Ordnungssystem.")
      (SYNONYM RIBBONS MARKERS TAGS MARKER RIBBON TAG BÄNDER BAENDER BÄNDCHEN)
      (ADJECTIVE FARBIG BUNT)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION COLORED-MARKERS-F)>

<OBJECT FOOTPRINT-CAST
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN GARDEN)
      (DESC "Gipsabdruck")
      (LDESC "Hier liegt ein Gipsabdruck einer Stiefelspur.")
      (SYNONYM CAST FOOTPRINT-CAST MOLD FOOTPRINT IMPRESSION MOULD PRINT GIPSABDRUCK ABDRUCK)
      (ADJECTIVE PLASTER FOOTPRINT BOOT)
      (FLAGS NDESCBIT TAKEBIT)
      (ACTION FOOTPRINT-CAST-F)>

<OBJECT WAX-SEAL
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN DINING-ROOM)
      (DESC "Wachssiegel")
      (LDESC "Hier liegt ein gebrochenes Wachssiegel.")
      (SYNONYM SEAL STAMP WAX-SEAL SIGIL WACHSSIEGEL SIEGEL)
      (ADJECTIVE WAX BROKEN CRIMSON)
      (FLAGS NDESCBIT TAKEBIT)
      (ACTION WAX-SEAL-F)>

<OBJECT BANK-STATEMENT
      (INTERACTIONS "READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN LOCKED-BOX)
      (DESC "Kontoauszug")
      (FDESC "Im offenen Schließkasten liegt ein Kontoauszug.")
      (LDESC "Hier liegt ein Kontoauszug.")
      (SYNONYM STATEMENT RECEIPT BANK-STATEMENT RECORD KONTOAUSZUG AUSZUG)
      
      (FLAGS TAKEBIT READBIT)
      (ACTION BANK-STATEMENT-F)>

; --- Furniture/Scenery Objects ---

<OBJECT DESK
      (INTERACTIONS "")
      (IN STUDY)
      (DESC "Mahagonischreibtisch")
      (LDESC "Die Oberfläche des Mahagonischreibtischs ist voller Schrammen. In drei Schubladen liegen die Reste von Lord Ashworths Arbeit. Eine ist verschlossen.")
      (SYNONYM DESK PAPERS DRAWERS DRAWER MAHAGONISCHREIBTISCH SCHREIBTISCH)
      (ADJECTIVE MAHAGONI)
      (FLAGS NDESCBIT)
      (ACTION DESK-F)>

<OBJECT FIREPLACE
      (INTERACTIONS "")
      (IN STUDY)
      (DESC "Steinkamin")
      (LDESC "Der steinerne Kamin ist kalt. Von der letzten Glut sind ein Häufchen Asche und ein verschlossener Kasten übrig geblieben.")
      (SYNONYM FIREPLACE HEARTH ASHES ASH FIRE GRATE MANTELPIECE MANTEL PANEL CHIMNEY BREAST STAIR STEINKAMIN KAMIN KAMINSIMS SIMS)
      (ADJECTIVE KALT STEINERN)
      (FLAGS NDESCBIT)
      (ACTION FIREPLACE-F)>

<OBJECT WINDOW
      (IN STUDY)
      (DESC "Fenster")
      (LDESC "Das Glas im hohen Fenster ist über die Jahre blind geworden. Der rostige Riegel ist heil. Dahinter liegt der Garten.")
      (SYNONYM WINDOW GLASS LATCH CATCH FENSTER RIEGEL)
      
      (FLAGS NDESCBIT)
      (INTERACTIONS "OPEN:LOCKPICK-SET;UNLOCK:LOCKPICK-SET")
      (ACTION WINDOW-F)>

<OBJECT BOOKSHELF
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "Bücherregal")
      (LDESC "Die Bücherregale reichen vom Boden bis zur Decke und sind voller Bände aller Art. Zwischen den Buchrücken deuten farbige Bänder auf eine verborgene Ordnung hin.")
      (SYNONYM BOOKSHELVES BOOKSHELF SHELVES BOOKCASE SHELF BOOKS FOLIOS TITLES SPINE SPINES BÜCHERREGAL BUECHERREGAL REGAL)
      
      (FLAGS NDESCBIT)
      (ACTION BOOKSHELF-F)>

<OBJECT READING-DESK
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "Lesepult")
      (LDESC "Auf dem hölzernen Lesepult liegen Papiere verstreut. Darunter stecken beschriebene Seiten.")
      (SYNONYM DESK PAPERS LESEPULT PULT)
      
      (FLAGS NDESCBIT)
      (ACTION READING-DESK-F)>

; Distinct marked books let the parser track the documented color sequence.
<OBJECT RED-BOOK
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "rot markiertes Buch")
      (SYNONYM BOOK BUCH)
      (ADJECTIVE ROT ROTES ROTMARKIERT)
      (FLAGS NDESCBIT)
      (ACTION CIPHER-BOOK-F)>

<OBJECT BLUE-BOOK
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "blau markiertes Buch")
      (SYNONYM BOOK BUCH)
      (ADJECTIVE BLAU BLAUES BLAUMARKIERT)
      (FLAGS NDESCBIT)
      (ACTION CIPHER-BOOK-F)>

<OBJECT GREEN-BOOK
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "grün markiertes Buch")
      (SYNONYM BOOK BUCH)
      (ADJECTIVE GRÜN GRUEN GRÜNES GRÜNMARKIERT)
      (FLAGS NDESCBIT)
      (ACTION CIPHER-BOOK-F)>

<OBJECT YELLOW-BOOK
      (INTERACTIONS "")
      (IN LIBRARY)
      (DESC "gelb markiertes Buch")
      (SYNONYM BOOK BUCH)
      (ADJECTIVE GELB GELBES GELBMARKIERT)
      (FLAGS NDESCBIT)
      (ACTION CIPHER-BOOK-F)>

<OBJECT TABLE
      (INTERACTIONS "")
      (IN DINING-ROOM)
      (DESC "Esstisch")
      (LDESC "Der lange Esstisch ist für zwei gedeckt. Nur ein Platz wurde benutzt. Wachssiegel und Gedecke erzählen von einer unterbrochenen Mahlzeit.")
      (SYNONYM TABLE ESSTISCH)
      (ADJECTIVE DINING LONG)
      (FLAGS NDESCBIT)
      (ACTION TABLE-F)>

<OBJECT WINE-CABINET
      (IN DINING-ROOM)
      (DESC "Weinschrank")
      (LDESC "Die Glastür des Weinschranks ist unverschlossen. Im Staub auf dem Fach für Arzneiweine zeichnet sich der Umriss einer fehlenden Flasche ab.")
      (SYNONYM CABINET WINE-CABINET SHELF WEINSCHRANK)
      (ADJECTIVE WINE GLASS GLASS-FRONTED UNLATCHED MEDICINAL)
      (FLAGS NDESCBIT CONTBIT SEARCHBIT)
      (INTERACTIONS "")
      (ACTION WINE-CABINET-F)>

<OBJECT POTS
      (INTERACTIONS "")
      (IN KITCHEN)
      (DESC "Kupfertöpfe")
      (LDESC "Angelaufene Kupfertöpfe hängen von der Küchendecke. Man hat darin oft gekocht, aber in letzter Zeit stehen sie ungenutzt da.")
      (SYNONYM POTS POT PAN PANS RACK KUPFERTÖPFE TÖPFE)
      (ADJECTIVE COPPER TARNISHED)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION POTS-F)>

<OBJECT HEARTH
      (INTERACTIONS "")
      (IN KITCHEN)
      (DESC "kalte Feuerstelle")
      (LDESC "Die steinerne Feuerstelle ist leer und kalt. Das letzte Feuer ist lange her.")
      (SYNONYM HEARTH ASHES ASH LINTEL FEUERSTELLE)
      (ADJECTIVE COLD STONE EMPTY)
      (FLAGS NDESCBIT)
      (ACTION HEARTH-F)>

<OBJECT SERVANT-BELL
      (INTERACTIONS "")
      (IN KITCHEN)
      (DESC "Dienerglocke")
      (LDESC "Der Zug der Dienstbotenglocke führt hinauf zu den Bediensteten. Wer daran zieht, ruft sie herbei.")
      (SYNONYM BELL ROPE DIENERGLOCKE GLOCKE)
      (ADJECTIVE SERVANT SERVANTS HANGING)
      (FLAGS NDESCBIT)
      (ACTION SERVANT-BELL-F)>

<OBJECT KETTLE
      (INTERACTIONS "READ:MAGNIFYING-GLASS")
      (IN LOCAL-GLOBALS)
      (DESC "blauer Wasserkessel")
      (LDESC "Auf dem Herd steht ein blauer Emaillekessel. Er ist noch so warm, dass an der Tülle Dampf aufsteigt.")
      (SYNONYM KETTLE POT TEA CARD STEAM WASSERKESSEL KESSEL)
      (ADJECTIVE BLUE ENAMEL WARM HOT)
      (FLAGS NDESCBIT READBIT)
      (ACTION KETTLE-F)>

<OBJECT BELL-WIRE
      (INTERACTIONS "")
      (IN ASHWORTH-ENTRANCE-HALL)
      (DESC "Klingeldraht")
      (LDESC "Neben der Tür zum Arbeitszimmer verläuft ein dünner Glockendraht.")
      (SYNONYM WIRE CORD KLINGELDRAHT DRAHT)
      (ADJECTIVE BELL SERVANT THIN SERVANT-BELL CROOKED)
      (FLAGS NDESCBIT)
      (ACTION BELL-WIRE-F)>

<OBJECT DRAWER
      (INTERACTIONS "")
      (IN KITCHEN)
      (DESC "Schublade")
      (LDESC "Eine Schublade im Küchentisch.")
      (SYNONYM DRAWER SCHUBLADE)
      (ADJECTIVE COUNTER WOODEN)
      (FLAGS NDESCBIT CONTBIT SEARCHBIT)
      (CAPACITY 10)
      (ACTION DRAWER-F)>

<OBJECT FOUNTAIN
      (INTERACTIONS "")
      (IN GARDEN)
      (DESC "Brunnen")
      (LDESC "Der steinerne Brunnen ist trocken und still. Unten liegen Münzen, die unerfüllte Wünsche aufwiegen sollten.")
      (SYNONYM FOUNTAIN BASIN BRUNNEN)
      (ADJECTIVE STONE DRY EMPTY TARNISHED)
      (FLAGS NDESCBIT)
      (ACTION FOUNTAIN-F)>

<OBJECT HEDGES
      (INTERACTIONS "")
      (IN GARDEN)
      (DESC "verwilderte Hecken")
      (LDESC "Die Zweige der hohen Hecken sind dicht ineinander verflochten. In ihrem Schatten bleibt vieles verborgen.")
      (SYNONYM HEDGES HEDGE BUSHES BUSH BRANCHES BRANCH GLINT GLINTS HECKE HECKEN DICKICHT)
      (ADJECTIVE VERWILDERT DICHT)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION HEDGES-F)>

<OBJECT PLANTS
      (IN GREENHOUSE)
      (DESC "exotische Pflanzen")
      (LDESC "Pflanzen aus aller Welt. Im Grau des Anwesens leuchten ihre Blätter und Blüten.")
      (SYNONYM FLOWERS PLANTS PLANT FLOWER WOLFSBANE ACONITUM PFLANZEN BLUMEN EISENHUT)
      (ADJECTIVE EXOTISCH)
      (FLAGS NDESCBIT PLURALBIT)
      (INTERACTIONS "")
      (ACTION PLANTS-F)>

<OBJECT LABELS
      (INTERACTIONS "")
      (IN GREENHOUSE)
      (DESC "Pflanzenetiketten")
      (LDESC "Auf kleinen Etiketten stehen die Namen und Eigenschaften der Pflanzen.")
      (SYNONYM LABELS LABEL ETIKETTEN SCHILDER)
      (ADJECTIVE KLEIN)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION LABELS-F)>

<OBJECT BENCH
      (INTERACTIONS "")
      (IN GREENHOUSE)
      (DESC "Pflanztisch")
      (LDESC "Erde und Werkzeug bedecken den hölzernen Pflanztisch. Neben den Töpfen stehen Pflanzenetiketten.")
      (SYNONYM BENCH STEMS GROOVE STAGING POTS POT TOPFTISCH)
      (ADJECTIVE POTTING WOODEN CUT)
      (FLAGS NDESCBIT)
      (ACTION BENCH-F)>

<OBJECT BEDS
      (INTERACTIONS "")
      (IN SERVANTS-QUARTERS)
      (DESC "Betten der Diener")
      (LDESC "Einfache Betten für die Bediensteten. Die Laken sind abgenutzt, aber sauber.")
      (SYNONYM BEDS BED LINEN BLANKETS BLANKET BETTEN)
      (ADJECTIVE NARROW SERVANT SIMPLE EMPTY)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION BEDS-F)>

<OBJECT TRUNK
      (INTERACTIONS "OPEN:KEYRING,LOCKPICK-SET")
      (IN SERVANTS-QUARTERS)
      (DESC "Truhe")
      (LDESC "Eine große hölzerne Truhe mit schwerem Deckel.")
      (SYNONYM TRUNK CHEST LID TRUHE)
      (ADJECTIVE WOODEN LARGE HEAVY)
      (FLAGS NDESCBIT CONTBIT SEARCHBIT)
      (ACTION TRUNK-F)
      (CAPACITY 20)>

<OBJECT TRUNK-LETTER
      (INTERACTIONS "READ:MAGNIFYING-GLASS;PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN TRUNK)
      (DESC "gefalteter Zettel")
      (LDESC "Hier liegt ein gefalteter Zettel mit abgegriffenen Rändern.")
      (SYNONYM NOTE MESSAGE WARNING ZETTEL)
      (ADJECTIVE FOLDED WORN)
      (FLAGS TAKEBIT READBIT)
      (TEXT "Der Brief ist an Mr. Hudson gerichtet. „Die Experimente des Herrn sind zu weit gegangen. Falls mir etwas zustößt, liegen die Beweise im Arbeitszimmer. Verbrennen Sie den Brief, sobald Sie ihn gelesen haben.“ Die Unterschrift ist unleserlich.")
      (ACTION TRUNK-LETTER-F)>

<OBJECT UNIFORMS
      (INTERACTIONS "")
      (IN TRUNK)
      (DESC "Livreen")
      (LDESC "Abgetragene Livreen hängen an Haken. Sie warten auf den nächsten, der sie anzieht.")
      (SYNONYM UNIFORMS CLOTHES UNIFORM CLOTHING LIVREEN)
      (ADJECTIVE SERVANT WORN)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION UNIFORMS-F)>

<OBJECT STONE-WALLS
      (INTERACTIONS "")
      (IN SECRET-PASSAGE)
      (DESC "Steinwände")
      (LDESC "Die jahrhundertealten Steinwände sind glitschig vor Nässe.")
      (SYNONYM WALLS WALL MORTAR STEPS STAIRS STAIR CHIMNEY BREAST STEINWÄNDE WÄNDE)
      (ADJECTIVE STONE WET SLICK STUDY CHIMNEY)
      (FLAGS NDESCBIT PLURALBIT)
	  (ACTION STONE-WALLS-F)>

<OBJECT COBWEBS
      (INTERACTIONS "")
      (IN SECRET-PASSAGE)
      (DESC "Spinnweben")
      (LDESC "Staubige Spinnweben hängen in der Luft. Jahrelang hat sie niemand angerührt.")
      (SYNONYM COBWEBS WEB WEBS COBWEB STRANDS SPINNWEBEN)
      (ADJECTIVE DUSTY TORN)
      (FLAGS NDESCBIT PLURALBIT)
	  (ACTION COBWEBS-F)>

<OBJECT DUST
      (IN SECRET-PASSAGE)
      (DESC "Staub")
      (LDESC "Im Staub des Gangs kreuzen sich Schleifspuren.")
      (SYNONYM DUST SCUFF SCUFFS TRAIL MARKS HEEL STAUB)
      (ADJECTIVE PASSAGE OVERLAPPING BROAD HEEL RECENT)
      (FLAGS NDESCBIT)
      (INTERACTIONS "")
	  (ACTION DUST-F)>

<OBJECT SHELVES
      (INTERACTIONS "")
      (IN PANTRY)
      (DESC "Vorratsregal")
      (LDESC "In den Regalen stehen Wein und Vorräte. Manche sind alt, andere noch recht frisch.")
      (SYNONYM SHELVES SHELF PRESERVES SPICES SPICE JARS JAR PACKETS PACKET VORRATSREGAL REGAL)
      (ADJECTIVE PANTRY OLD FRESH)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION SHELVES-F)>

<OBJECT FOXGLOVE
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN PANTRY)
      (DESC "Fingerhut")
      (LDESC "Hier liegt ein Fläschchen mit getrockneten Fingerhutblättern. Auf dem Etikett ist ein Totenschädel gezeichnet.")
      (SYNONYM FOXGLOVE DIGITALIS LEAVES SKULL FINGERHUT)
      (ADJECTIVE DRIED MEDICINAL)
      (FLAGS NDESCBIT TAKEBIT)
      (ACTION FOXGLOVE-F)>

<OBJECT CHARCOAL
      (INTERACTIONS "PUT:LOCKED-BOX,LEATHER-ROLL,DRAWER,TRUNK;SHOW:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY,INSPECTOR;GIVE:MR-HUDSON,LADY-ASHWORTH,DR-MORIARTY")
      (IN PANTRY)
      (DESC "Holzkohle")
      (LDESC "Hier liegt eine Blechdose mit gemahlener Holzkohle.")
      (SYNONYM CHARCOAL COAL POWDER TIN HOLZKOHLE KOHLE)
      (ADJECTIVE POWDERED MEDICINAL)
      (FLAGS NDESCBIT TAKEBIT)
      (ACTION CHARCOAL-F)>

; === GLOBAL OBJECTS ===

<OBJECT FOG
      (INTERACTIONS "")
      (IN LOCAL-GLOBALS)
      (DESC "Nebel")
      (LDESC "Kalter Flussnebel zieht in Schwaden durchs Tor.")
      (SYNONYM FOG MIST HAZE NEBEL)
      (ADJECTIVE COLD RIVER DAMP)
      (FLAGS NDESCBIT)
      (ACTION FOG-F)>

<OBJECT GATES
      (INTERACTIONS "")
      (DESC "Eisentor")
      (LDESC "Das Eisentor steht offen. Seine Stäbe sind rot vor Rost.")
      (SYNONYM GATES GATE BARS LATCH EISENTOR TOR)
      (ADJECTIVE IRON RUSTED RUSTY STURDY WET)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION GATES-F)>

<OBJECT PATH
      (INTERACTIONS "")
      (DESC "Kiesweg")
      (LDESC "Ein Kiesweg führt nach Norden durch den Nebel zum Herrenhaus.")
      (SYNONYM PATH WALKWAY DRIVE KIESWEG)
      (ADJECTIVE GRAVEL)
      (FLAGS NDESCBIT)
      (ACTION PATH-F)>

<OBJECT HALL-TABLE
      (INTERACTIONS "")
      (IN ASHWORTH-ENTRANCE-HALL)
      (DESC "Tisch in der Eingangshalle")
      (SYNONYM TABLE HALLENTISCH TISCH)
      (ADJECTIVE POLIERT)
      (FLAGS NDESCBIT)
      (ACTION HALL-TABLE-F)>

<OBJECT CHANDELIER
      (INTERACTIONS "")
      (DESC "Kronleuchter")
      (LDESC "Über der Eingangshalle hängt ein staubiger Kristallleuchter.")
      (SYNONYM CHANDELIER LIGHT CRYSTAL CRYSTALS EDGES KRONLEUCHTER)
      (ADJECTIVE DUSTY CRYSTAL DULL)
      (FLAGS NDESCBIT)
      (ACTION CHANDELIER-F)>

<OBJECT PORTRAITS
      (INTERACTIONS "")
      (DESC "Familienporträts")
      (LDESC "An den Wänden hängen Porträts der Familie Ashworth.")
      (SYNONYM PORTRAITS PAINTINGS PICTURES PORTRAIT PAINTING PICTURE FAMILIENPORTRÄTS PORTRÄTS)
      (ADJECTIVE FAMILY ASHWORTH)
      (FLAGS NDESCBIT PLURALBIT)
      (ACTION PORTRAITS-F)>

<OBJECT RUG
      (INTERACTIONS "")
      (DESC "Perserteppich")
      (LDESC "Ein verblichener Perserteppich bedeckt den Boden der Eingangshalle.")
      (SYNONYM RUG CARPET MAT PERSERTEPPICH TEPPICH)
      (ADJECTIVE PERSIAN FADED ELEGANT)
      (FLAGS NDESCBIT)
      (ACTION RUG-F)>

<OBJECT CHALK-OUTLINE
      (INTERACTIONS "")
      (DESC "Kreideumriss")
      (LDESC "Eine Kreidelinie umreißt die Stelle, an der Lord Ashworths Leiche gefunden wurde.")
      (SYNONYM OUTLINE CHALK-OUTLINE BODY DROPS CARPET FURROW KREIDEUMRISS UMRISS)
      
      (FLAGS NDESCBIT)
      (ACTION CHALK-OUTLINE-F)>

; === NPCs ===

<OBJECT MR-HUDSON
      (IN SERVANTS-QUARTERS)
      (DESC "Mr. Hudson")
      (LDESC "Der Butler wartet nervös im Zimmer der Bediensteten. Sein Blick ist unruhig. Zwischen seinen Fingern klimpert der Schlüsselbund.")
      (SYNONYM HUDSON BUTLER MR-HUDSON MAN)
      
      ;"He never leaves his quarters, whose description follows his mood."
      (FLAGS ACTORBIT NDESCBIT)
      (ACTION MR-HUDSON-F)>

<OBJECT LADY-ASHWORTH
      (IN DINING-ROOM)
      (DESC "Lady Ashworth")
      (SYNONYM ASHWORTH WIFE LADY-ASHWORTH WIDOW WOMAN WITWE)
      (ADJECTIVE LADY)
      (FLAGS NDESCBIT ACTORBIT)
      (ACTION LADY-ASHWORTH-F)>

<OBJECT DR-MORIARTY
      (IN LIBRARY)
      (DESC "Dr. Moriarty")
      (LDESC "Dr. Moriarty steht am Bücherregal. Er mustert dich mit kühlem, wachem Blick. Sein Gesicht lässt erkennen, wie wenig er von deinem Besuch hält.")
      (SYNONYM MORIARTY DR-MORIARTY DOCTOR SCIENTIST MAN ARZT)
      
      (FLAGS ACTORBIT NDESCBIT)
      (ACTION DR-MORIARTY-F)>

<OBJECT INSPECTOR
      (DESC "Inspektor Lestrade")
      (LDESC "Inspektor Lestrade von Scotland Yard wartet in der Eingangshalle auf deine Beweise. Sein Blick ist höflich und skeptisch.")
      (SYNONYM LESTRADE OFFICER DETECTIVE POLICE SCOTLAND-YARD YARDMAN INSPECTOR POLICEMAN INSPEKTOR POLIZIST)
      
      (FLAGS ACTORBIT NDESCBIT ARTICLEBIT)
      (ACTION INSPECTOR-F)>

; Conversation topics are global so ASK ... ABOUT ... can resolve them from
; the listener's room without requiring the referenced person or clue nearby.
; Each witness's room also lists the topics that witness offers in its GLOBAL,
; so the question identifies the intended person.
<OBJECT MASTER-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "Hausherr")
      (SYNONYM MASTER LORD EMPLOYER HUSBAND HAUSHERR ARBEITGEBER)

	  (ACTION CONVERSATION-TOPIC-F)>
<OBJECT ALIBI-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "Alibi")
      (SYNONYM ALIBI WHEREABOUTS AUFENTHALTSORT)
	  (ACTION CONVERSATION-TOPIC-F)>
<OBJECT KEY-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "Schlüssel")
      (SYNONYM KEY SCHLÜSSEL SCHLUESSEL)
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
      (DESC "Ehe")
      (SYNONYM MARRIAGE RELATIONSHIP EHE)
	  (ACTION CONVERSATION-TOPIC-F)>
<OBJECT EXPERIMENTS-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "Versuche") (FLAGS PLURALBIT)
      (SYNONYM EXPERIMENTS RESEARCH EXPERIMENT VERSUCHE EXPERIMENTE)
      (ADJECTIVE MEDICINAL)
	  (ACTION CONVERSATION-TOPIC-F)>
<OBJECT POISON-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "Gift")
      (SYNONYM POISON WOLFSBANE GIFT EISENHUT)
	  (ACTION CONVERSATION-TOPIC-F)>
<OBJECT CASE-TOPIC
      (IN GLOBAL-OBJECTS)
      (DESC "Fall")
      (SYNONYM CASE MURDER INVESTIGATION CRIME EVIDENCE FALL MORD)
	  (ACTION CONVERSATION-TOPIC-F)>

<GLOBAL HERE ASHWORTH-MANOR-GATE>

<OBJECT PLACE-SETTINGS
      (INTERACTIONS "")
	(IN DINING-ROOM)
	(DESC "Tafelbesteck")
	(SYNONYM CUTLERY SETTINGS PLATE SOUP SPOON FORK KNIFE KNIVES BOWL PLACES TAFELBESTECK BESTECK)
	(ADJECTIVE DINNER BLUNT HEAVY TABLE UNTOUCHED)
	(FLAGS NDESCBIT)
	(ACTION PLACE-SETTINGS-F)>

<OBJECT WHITE-ROSE
      (INTERACTIONS "")
	(IN GARDEN)
	(DESC "weiße Rose")
	(SYNONYM ROSE BLOOM PETALS FLOWER STEM)
	(ADJECTIVE WHITE)
	(FLAGS NDESCBIT)
	(ACTION WHITE-ROSE-F)>

<OBJECT TELEGRAM-STONE (IN ASHWORTH-MANOR-GATE) (DESC "glatter Stein")
    (SYNONYM STONE PEBBLE STEIN) (ADJECTIVE SMOOTH FLAT)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Der Stein passt in deine Hand. Die trockene Unterseite hebt sich weiß vom nassen Kies ab.")
    (ACTION TELEGRAM-STONE-F)>

<OBJECT KITCHEN-STAIRS (IN ASHWORTH-ENTRANCE-HALL) (DESC "Küchentreppe")
    (SYNONYM STAIRS STEPS STAIRCASE KÜCHENTREPPE TREPPE) (ADJECTIVE KITCHEN SERVICE)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Die schmalen Stufen sind in der Mitte ausgetreten. Seit Jahren tragen die Bediensteten ihre Tabletts über diese Treppe.")
    (ACTION KITCHEN-STAIRS-F)>

<OBJECT HUDSON-SPOON (IN SERVANTS-QUARTERS) (DESC "Silberlöffel")
    (SYNONYM SPOON SILVERWARE SILBERLÖFFEL LÖFFEL) (ADJECTIVE SILVER POLISHED)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Hudson hat den Stempel des Herstellers fast weggescheuert. Jedes Mal, wenn draußen Schritte ertönen, reibt er mit dem Tuch über dieselbe Stelle.")
    (ACTION HUDSON-SPOON-F)>

<OBJECT PANTRY-APPLES (IN PANTRY) (DESC "eingelagerte Äpfel")
    (SYNONYM APPLES APPLE FRUIT STRAW ÄPFEL) (ADJECTIVE STORED WRINKLED)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Die Winteräpfel liegen einzeln auf Stroh, damit ein fauler die anderen nicht ansteckt. Einer ist am Stiel schon ganz verschrumpelt.")
    (ACTION PANTRY-APPLES-F)>

<OBJECT PANTRY-DUST (IN PANTRY) (DESC "Kohlestaub")
    (SYNONYM DUST POWDER KOHLESTAUB) (ADJECTIVE CHARCOAL BLACK)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Ein schwarzer Halbmond im Regal hat genau den Durchmesser des Holzkohleglases. Selbst die Finger des Kochs haben helle Flecken hinterlassen.")
    (ACTION PANTRY-DUST-F)>

<OBJECT OUTSIDE-WINDOW (IN GARDEN) (DESC "Fenster des Arbeitszimmers")
    (SYNONYM WINDOW SILL FENSTER) (ADJECTIVE STUDY GARDEN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Das Fensterbrett ist niedrig genug, um vom Blumenbeet hinüberzusteigen. Ein rostiger Halbmond zeigt, wo der Riegel am Rahmen geschabt hat.")
    (ACTION OUTSIDE-WINDOW-F)>

<OBJECT WEDDING-RING (IN DINING-ROOM) (DESC "Ehering")
    (SYNONYM RING BAND EHERING) (ADJECTIVE WEDDING GOLD)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION RING-DETAIL)>

<OBJECT MOURNING-RIBBON (IN DINING-ROOM) (DESC "Trauerband")
    (SYNONYM RIBBON BOW TRAUERBAND) (ADJECTIVE BLACK MOURNING)
    (FLAGS NDESCBIT INVISIBLE) (INTERACTIONS "")
    (TEXT "Eine Falte verrät, wo die Schleife aufgetrennt wurde. Lady Ashworth hat das Band mit der Hand glatt gestrichen.")
    (ACTION MOURNING-RIBBON-F)>

<OBJECT HUDSON-BAG (IN SERVANTS-QUARTERS) (DESC "gepackte Reisetasche")
    (SYNONYM CARPETBAG BAG FASTENINGS CLASPS REISETASCHE TASCHE) (ADJECTIVE PACKED CARPET)
    (FLAGS NDESCBIT INVISIBLE) (INTERACTIONS "")
    (ACTION HUDSON-BAG-F)>

<OBJECT MANOR-FACADE (IN ASHWORTH-MANOR-GATE) (DESC "Herrenhaus")
    (SYNONYM MANOR HOUSE FACADE HERRENHAUS) (ADJECTIVE ASHWORTH BRICK)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Zuerst teilt sich der Nebel um die Schornsteine. Unten färbt ein einziges erleuchtetes Fenster den Kies gelb.")
    (ACTION MANOR-FACADE-F)>

<OBJECT DETAIL-ASHWORTH-CREST (IN ASHWORTH-MANOR-GATE) (DESC "Wappen der Ashworths")
    (SYNONYM CREST ARMS SHIELD WAPPEN) (ADJECTIVE ASHWORTH IRON)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Zu beiden Seiten eines Schildes stehen sich zwei eiserne Jagdhunde gegenüber. Der Regen hat ihre Schnauzen blank poliert.")
    (ACTION DETAIL-ASHWORTH-CREST-F)>

<OBJECT DETAIL-LIT-WINDOW (IN ASHWORTH-MANOR-GATE) (DESC "erleuchtetes Fenster")
    (SYNONYM WINDOW PANE FENSTER) (ADJECTIVE LIT DOWNSTAIRS)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Ein Schattenbalken teilt das Licht. Vom Tor aus siehst du den Fensterrahmen. Die Vorhänge verdecken das Zimmer.")
    (ACTION DETAIL-LIT-WINDOW-F)>

<OBJECT DETAIL-CLEAN-CRYSTAL (IN ASHWORTH-ENTRANCE-HALL) (DESC "sauberer Kristall")
    (SYNONYM CRYSTAL PRISM KRISTALL) (ADJECTIVE CLEAN SINGLE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Dieses Stück hängt tiefer als die anderen. Der Staub endet genau dort, wo man mit einem hochgehaltenen Tuch hingekommen wäre.")
    (ACTION DETAIL-CLEAN-CRYSTAL-F)>

<OBJECT DETAIL-FURROW (IN STUDY) (DESC "Furche")
    (SYNONYM FURROW GROOVE FURCHE) (ADJECTIVE SHORT CARPET)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Der Flor ist in eine Richtung plattgedrückt. Am Kamin staut er sich zu einer Falte. Dort blieb das Stuhlbein stehen.")
    (ACTION DETAIL-FURROW-F)>

<OBJECT STUDY-CHAIR (IN STUDY) (DESC "Schreibtischstuhl")
    (SYNONYM CHAIR LEG LEGS SCHREIBTISCHSTUHL STUHL) (ADJECTIVE DESK LEATHER CHAIR)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Lord Ashworths lederner Schreibtischstuhl steht am Kamin. Ein Bein hat eine Furche durch den Teppich gezogen. Jemand hat den Stuhl zum Feuer gezerrt und dort stehen lassen.")
    (ACTION STUDY-CHAIR-F)>

<OBJECT DETAIL-INVENTORY-ENTRY (IN DINING-ROOM) (DESC "handschriftlicher Eintrag")
    (SYNONYM ENTRY HANDWRITING EINTRAG) (ADJECTIVE HANDWRITTEN WINE)
    (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (TEXT "Die gewöhnlichen Weine sind in Tinte eingetragen. Die Tinktur wurde mit Bleistift in den Rand gequetscht. Für eine Mengenangabe war kein Platz.")
    (ACTION DETAIL-INVENTORY-ENTRY-F)>

<OBJECT DETAIL-COINS (IN GARDEN) (DESC "Münzen")
    (SYNONYM COINS COIN COPPER MÜNZEN) (ADJECTIVE TARNISHED)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Wo Münzen lagen, sind grüne Kreise auf dem Stein zurückgeblieben. Eine fiel hochkant in einen Riss und steckt noch darin fest.")
    (ACTION DETAIL-COINS-F)>

<OBJECT DETAIL-TEA-CARD (IN KITCHEN) (DESC "Teekarte")
    (SYNONYM CARD STRING TEEKARTE) (ADJECTIVE TEA TIED)
    (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (TEXT "Hudson hat die Rückseite eines alten Bestellscheins genommen. Ein brauner Daumenabdruck verschmiert den Punkt hinter ERST TEE.")
    (ACTION DETAIL-TEA-CARD-F)>

<OBJECT RAKE-MARKS (IN ASHWORTH-MANOR-GATE) (DESC "Rechenspuren")
    (SYNONYM MARKS FAN FANS RAKING RECHENSPUREN SPUREN) (ADJECTIVE RAKE GRAVEL)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Die anderen Fächer im Kies haben je fünf saubere Rillen. Hier wurde loser Kies gegen die Türschwelle geschoben.")
    (ACTION RAKE-MARKS-F)>

<OBJECT KITCHEN-RANGE (IN KITCHEN) (DESC "Küchenherd")
    (SYNONYM RANGE STOVE OVEN KÜCHENHERD HERD) (ADJECTIVE KITCHEN IRON BLACK)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Ein schwarzer Eisenherd füllt die alte Kaminnische. Die Glut ist gedrosselt. Auf der Herdplatte steht noch der Kessel, den Hudson dort abgestellt hat.")
    (ACTION KITCHEN-RANGE-F)>

<OBJECT GARDEN-GREENHOUSE (IN GARDEN) (DESC "Gewächshaus")
    (SYNONYM GREENHOUSE GLASSHOUSE PANES PANE GEWÄCHSHAUS) (ADJECTIVE GLASS MISTED)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Am Nordende des Gartens steht ein kleines Gewächshaus. In der Wärme sind die Scheiben von innen beschlagen.")
    (ACTION GARDEN-GREENHOUSE-F)>

; === Playable expansion districts ===

; === RIVER LANDING ===

<ROOM LH-FOG-LANDING
 (IN ROOMS) (DESC "Nebelsteg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die matten Streben der Laterne werfen schwarze Schatten über das Geländer. Im Osten liegt die Zolltreppe, im Süden der Anlegekai. Im Norden steht das Tor von Ashworth Manor.")
 (EAST TO LH-BONDED-STEPS)
 (SOUTH TO LH-MOORING-QUAY)
 (NORTH TO ASHWORTH-MANOR-GATE)>

<OBJECT LH-FOG-LANDING-PROP
 (IN LH-FOG-LANDING) (DESC "gestreifte Schiffslaterne") (SYNONYM LANTERN SCHIFFSLATERNE) (ADJECTIVE STRIPED)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-FOG-LANDING-PROP-F)>

<ROOM LH-BONDED-STEPS
 (IN ROOMS) (DESC "Zolltreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Stufen werden unter einem trockenen Kasten breiter. Sechs Stellen an seiner Kante sind markiert. Im Westen liegt der Nebelsteg, im Osten die Bough-Fähre und im Süden die Kohlenrampe.")
 (WEST TO LH-FOG-LANDING)
 (EAST TO LH-BOUGH-FERRY)
 (SOUTH TO LH-COAL-RAMP)>

<OBJECT LH-BONDED-STEPS-PROP
 (IN LH-BONDED-STEPS) (DESC "Gebührenkasten") (SYNONYM BOX GEBÜHRENKASTEN) (ADJECTIVE TOLL)
 (FLAGS NDESCBIT) (ACTION LH-BONDED-STEPS-PROP-F)>

<ROOM LH-BOUGH-FERRY
 (IN ROOMS) (DESC "Bough-Fähre") (FLAGS RLANDBIT ONBIT)
 (LDESC "Lampenschein fällt zwischen geteerten Ruderblättern durch, die lose im Gestell stehen. Die Zolltreppe liegt im Westen und der Kerzenkai im Süden. Nach oben führt die Liefertreppe.")
 (WEST TO LH-BONDED-STEPS)
 (SOUTH TO LH-CANDLE-DOCK)
 (UP TO LH-DELIVERY-STAIR)>

<OBJECT LH-BOUGH-FERRY-PROP
 (IN LH-BOUGH-FERRY) (DESC "Rudergestell") (SYNONYM RACK RUDERGESTELL) (ADJECTIVE OAR)
 (FLAGS NDESCBIT) (ACTION LH-BOUGH-FERRY-PROP-F)>

<ROOM LH-MOORING-QUAY
 (IN ROOMS) (DESC "Anlegekai") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Lederschnalle hält das vorderste Blatt eines schmalen Fahrplans unter einem Quarzglas. Im Osten liegt die Kohlenrampe, im Norden der Nebelsteg und im Süden die Windenböschung.")
 (EAST TO LH-COAL-RAMP)
 (NORTH TO LH-FOG-LANDING)
 (SOUTH TO LH-WINCH-BANK)>

<OBJECT LH-MOORING-QUAY-PROP
 (IN LH-MOORING-QUAY) (DESC "Fährliste") (SYNONYM SHEET FÄHRLISTE LISTE) (ADJECTIVE FERRY)
 (FLAGS NDESCBIT READBIT) (ACTION LH-MOORING-QUAY-PROP-F)>

<ROOM LH-COAL-RAMP
 (IN ROOMS) (DESC "Kohlenrampe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Oben an der dunklen Rampe ragt eine Öse gerade so weit vor, dass sich Stoff daran fangen könnte. Im Westen liegt der Anlegekai, im Osten der Kerzenkai, im Norden die Zolltreppe.")
 (WEST TO LH-MOORING-QUAY)
 (EAST TO LH-CANDLE-DOCK)
 (NORTH TO LH-BONDED-STEPS)>

<OBJECT LH-COAL-RAMP-PROP
 (IN LH-COAL-RAMP) (DESC "Eisenöse") (SYNONYM LUG EISENÖSE ÖSE) (ADJECTIVE IRON)
 (FLAGS NDESCBIT) (ACTION LH-COAL-RAMP-PROP-F)>

<ROOM LH-CANDLE-DOCK
 (IN ROOMS) (DESC "Kerzenkai") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hinter einem gelochten Zählerkasten steckt eine kleine Kerze. Das hellste Loch liegt unmittelbar neben dem Strich für die volle Stunde. Im Westen liegt die Kohlenrampe, im Norden die Bough-Fähre und im Süden das Uferbüro.")
 (WEST TO LH-COAL-RAMP)
 (NORTH TO LH-BOUGH-FERRY)
 (SOUTH TO LH-STRAND-OFFICE)>

<OBJECT LH-CANDLE-DOCK-PROP
 (IN LH-CANDLE-DOCK) (DESC "Zählerkasten") (SYNONYM CASE ZÄHLERKASTEN) (ADJECTIVE TIME)
 (FLAGS NDESCBIT) (ACTION LH-CANDLE-DOCK-PROP-F)>

<ROOM LH-WINCH-BANK
 (IN ROOMS) (DESC "Windenböschung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter der hölzernen Trommel hat sich ein Kranz aus Hanffasern gesammelt. Im Osten liegt die Fahrkartenbank, im Norden der Anlegekai.")
 (EAST TO LH-TICKET-BENCH)
 (NORTH TO LH-MOORING-QUAY)>

<OBJECT LH-WINCH-BANK-PROP
 (IN LH-WINCH-BANK) (DESC "Seiltrommel") (SYNONYM DRUM SEILTROMMEL) (ADJECTIVE TOW)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-WINCH-BANK-PROP-F)>

<ROOM LH-TICKET-BENCH
 (IN ROOMS) (DESC "Fahrkartenbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Pflasterplatte lehnt schräg an einem Keil. Die geschützte Seite ist trocken. Die Windenböschung liegt im Westen, das Uferbüro im Osten.")
 (WEST TO LH-WINCH-BANK)
 (EAST TO LH-STRAND-OFFICE)>

<OBJECT LH-TICKET-BENCH-PROP
 (IN LH-TICKET-BENCH) (DESC "Fährkarte") (SYNONYM TICKET FÄHRKARTE FAHRKARTE) (ADJECTIVE FERRY)
 (FDESC "Hier liegt eine Fährkarte in Reichweite.") (FLAGS TAKEBIT) (ACTION LH-TICKET-BENCH-PROP-F)>

<ROOM LH-STRAND-OFFICE
 (IN ROOMS) (DESC "Uferbüro") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein krummer Federkiel, am Mappenring festgebunden, beschwert eine Quittungsmappe. Im Westen liegt die Fahrkartenbank, im Norden der Kerzenkai. Unten geht es zur Kutscheneinfahrt.")
 (WEST TO LH-TICKET-BENCH)
 (NORTH TO LH-CANDLE-DOCK)
 (DOWN TO LH-COACH-MOUTH)>

<OBJECT LH-STRAND-OFFICE-PROP
 (IN LH-STRAND-OFFICE) (DESC "Quittungsmappe") (SYNONYM BINDER QUITTUNGSMAPPE MAPPE) (ADJECTIVE RECEIPT)
 (FLAGS NDESCBIT READBIT) (ACTION LH-STRAND-OFFICE-PROP-F)>

; === THE FAR COACH ROAD ===

<ROOM LH-COACH-MOUTH
 (IN ROOMS) (DESC "Kutscheneinfahrt") (FLAGS RLANDBIT ONBIT)
 (LDESC "Rings um zwei rechteckige Wendespuren ist das Pflaster an der Biegung blank gerieben. Östlich liegt der Hof der Nachtkutschen, südlich die Blendwand am Kutschhof. Das Uferbüro ist oben.")
 (EAST TO LH-NIGHT-COACH-YARD)
 (SOUTH TO LH-MEWS-BLIND)
 (UP TO LH-STRAND-OFFICE)>

<OBJECT LH-COACH-MOUTH-PROP
 (IN LH-COACH-MOUTH) (DESC "Wendestein") (SYNONYM STONE WENDESTEIN) (ADJECTIVE TURNING)
 (FLAGS NDESCBIT) (ACTION LH-COACH-MOUTH-PROP-F)>

<ROOM LH-NIGHT-COACH-YARD
 (IN ROOMS) (DESC "Hof der Nachtkutschen") (FLAGS RLANDBIT ONBIT)
 (LDESC "An der letzten Kutsche unter dem Dach klafft eine Lücke, wo die Nummernplatte sitzen müsste. Die Kutscheneinfahrt liegt im Westen, der Räderboden im Osten. Oben geht es zum Gemüsestand.")
 (WEST TO LH-COACH-MOUTH)
 (EAST TO LH-WHEEL-LOFT)
 (UP TO LH-MARROW-STALL)>

<OBJECT LH-NIGHT-COACH-YARD-PROP
 (IN LH-NIGHT-COACH-YARD) (DESC "geteertes Trittbrett") (SYNONYM FOOTBOARD TRITTBRETT) (ADJECTIVE TARRED)
 (FLAGS NDESCBIT) (ACTION LH-NIGHT-COACH-YARD-PROP-F)>

<ROOM LH-WHEEL-LOFT
 (IN ROOMS) (DESC "Räderboden") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein hölzerner Radschuh ist neben einem Richtstab an die Wand gesteckt. Im Westen liegt der Hof der Nachtkutschen, im Süden der Schalter der Kutschenvermietung.")
 (WEST TO LH-NIGHT-COACH-YARD)
 (SOUTH TO LH-LIVERY-COUNTER)>

<OBJECT LH-WHEEL-LOFT-PROP
 (IN LH-WHEEL-LOFT) (DESC "Radschuh") (SYNONYM SHOE RADSCHUH) (ADJECTIVE WHEEL)
 (FLAGS NDESCBIT) (ACTION LH-WHEEL-LOFT-PROP-F)>

<ROOM LH-MEWS-BLIND
 (IN ROOMS) (DESC "Blendwand am Kutschhof") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Blende gibt eine Ecke des Hofes frei, ohne zu verraten, wer hinausschaut. Im Osten liegt die Geschirrausgabe, im Norden die Kutscheneinfahrt und im Süden die Schmiede am Hof.")
 (EAST TO LH-TACK-SLIP)
 (NORTH TO LH-COACH-MOUTH)
 (SOUTH TO LH-ADJOINING-FORGE)>

<OBJECT LH-MEWS-BLIND-PROP
 (IN LH-MEWS-BLIND) (DESC "Lamellenblende") (SYNONYM BLIND LAMELLENBLENDE) (ADJECTIVE SLATTED)
 (FLAGS NDESCBIT) (ACTION LH-MEWS-BLIND-PROP-F)>

<ROOM LH-TACK-SLIP
 (IN ROOMS) (DESC "Geschirrausgabe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das frische Stroh im engen Seitengang riecht nach Lederfett. Am Haken hängt ein gekürzter Führriemen. Die Blendwand liegt im Westen, der Schalter der Kutschenvermietung im Osten und die Pferdetränke im Süden.")
 (WEST TO LH-MEWS-BLIND)
 (EAST TO LH-LIVERY-COUNTER)
 (SOUTH TO LH-HORSE-TROUGH)>

<OBJECT LH-TACK-SLIP-PROP
 (IN LH-TACK-SLIP) (DESC "gekürztes Zaumzeug") (SYNONYM BRIDLE ZAUMZEUG) (ADJECTIVE CROPPED)
 (FLAGS NDESCBIT) (ACTION LH-TACK-SLIP-PROP-F)>

<ROOM LH-LIVERY-COUNTER
 (IN ROOMS) (DESC "Schalter der Kutschenvermietung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Auf dem breiten, hüfthohen Schalter markiert ein Bleistiftstrich den Platz des Fahrtenbuchs. Die Geschirrausgabe liegt im Westen und der Räderboden im Norden. Der Stallgang führt nach Süden.")
 (WEST TO LH-TACK-SLIP)
 (NORTH TO LH-WHEEL-LOFT)
 (SOUTH TO LH-STABLE-PASSAGE)>

<OBJECT LH-LIVERY-COUNTER-PROP
 (IN LH-LIVERY-COUNTER) (DESC "Nachtfahrschein") (SYNONYM DOCKET NACHTFAHRSCHEIN) (ADJECTIVE NIGHT)
 (FLAGS NDESCBIT READBIT) (ACTION LH-LIVERY-COUNTER-PROP-F)>

<ROOM LH-ADJOINING-FORGE
 (IN ROOMS) (DESC "Schmiede am Hof") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter dem Abzug liegt ein dünnes, eingerolltes Stück Eisen an der Stelle der alten Esse. Im Osten liegt die Pferdetränke, im Norden die Blendwand am Kutschhof.")
 (EAST TO LH-HORSE-TROUGH)
 (NORTH TO LH-MEWS-BLIND)>

<OBJECT LH-ADJOINING-FORGE-PROP
 (IN LH-ADJOINING-FORGE) (DESC "Scharnierlehre") (SYNONYM JIG SCHARNIERLEHRE) (ADJECTIVE HINGE)
 (FLAGS NDESCBIT) (ACTION LH-ADJOINING-FORGE-PROP-F)>

<ROOM LH-HORSE-TROUGH
 (IN ROOMS) (DESC "Pferdetränke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Bis auf zwei blasse Steinstreifen ist es an der Tränke spiegelglatt vor Reif. Die Schmiede liegt im Westen, der Stallgang im Osten und die Geschirrausgabe im Norden.")
 (WEST TO LH-ADJOINING-FORGE)
 (EAST TO LH-STABLE-PASSAGE)
 (NORTH TO LH-TACK-SLIP)>

<OBJECT LH-HORSE-TROUGH-PROP
 (IN LH-HORSE-TROUGH) (DESC "Griff der Tränke") (SYNONYM HANDLE GRIFF VENTIL) (ADJECTIVE TROUGH)
 (FLAGS NDESCBIT) (ACTION LH-HORSE-TROUGH-PROP-F)>

<ROOM LH-STABLE-PASSAGE
 (IN ROOMS) (DESC "Stallgang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine kleine Gepäckkiste ist über dem Boden im Bogen eingeklemmt. Darunter zieht der Wind durch. Im Westen liegt die Pferdetränke, im Norden der Schalter der Kutschenvermietung und im Süden der Apothekenladen.")
 (WEST TO LH-HORSE-TROUGH)
 (NORTH TO LH-LIVERY-COUNTER)
 (SOUTH TO LH-APOTHECARY-FRONT)>

<OBJECT LH-STABLE-PASSAGE-PROP
 (IN LH-STABLE-PASSAGE) (DESC "Riemenkiste") (SYNONYM CHEST RIEMENKISTE) (ADJECTIVE STRAP)
 (FLAGS NDESCBIT) (ACTION LH-STABLE-PASSAGE-PROP-F)>

; === THE MEDICINE BACKSHOPS ===

<ROOM LH-APOTHECARY-FRONT
 (IN ROOMS) (DESC "Apothekenladen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Durch die schlichte Glasfront fällt gerade genug Licht, um die Waage auf dem Regal zu erkennen. Im Osten liegt die Werkbank des Glasers, im Süden die Flaschenspüle. Nach Norden führt der Stallgang.")
 (EAST TO LH-GLAZER-S-BENCH)
 (SOUTH TO LH-BOTTLE-RINSE)
 (NORTH TO LH-STABLE-PASSAGE)>

<OBJECT LH-APOTHECARY-FRONT-PROP
 (IN LH-APOTHECARY-FRONT) (DESC "Unzengewichte") (SYNONYM WEIGHTS UNZENGEWICHTE GEWICHTE) (ADJECTIVE OUNCE)
 (FLAGS NDESCBIT) (ACTION LH-APOTHECARY-FRONT-PROP-F)>

<ROOM LH-GLAZER-S-BENCH
 (IN ROOMS) (DESC "Werkbank des Glasers") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter Streifen aus Kork, die zum Zuschneiden bereitliegen, steht eine Schale mit feinem Schleifsand. Im Westen ist der Apothekenladen, im Osten die Glastheke.")
 (WEST TO LH-APOTHECARY-FRONT)
 (EAST TO LH-GLASS-COUNTER)>

<OBJECT LH-GLAZER-S-BENCH-PROP
 (IN LH-GLAZER-S-BENCH) (DESC "Korkenlehre") (SYNONYM GAUGE GAGE KORKENLEHRE) (ADJECTIVE CORK)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-GLAZER-S-BENCH-PROP-F)>

<ROOM LH-GLASS-COUNTER
 (IN ROOMS) (DESC "Glastheke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Neben einer flachen Glocke liegt ein Streifen Etikettenpapier mit der bedruckten Seite nach unten auf der hohen Theke. Die Werkbank des Glasers liegt im Westen, Coles Büro im Süden.")
 (WEST TO LH-GLAZER-S-BENCH)
 (SOUTH TO LH-COLE-S-OFFICE)>

<OBJECT LH-GLASS-COUNTER-PROP
 (IN LH-GLASS-COUNTER) (DESC "Etikettenbogen") (SYNONYM STOCK ETIKETTENBOGEN) (ADJECTIVE LABEL)
 (FLAGS NDESCBIT READBIT) (ACTION LH-GLASS-COUNTER-PROP-F)>

<ROOM LH-BOTTLE-RINSE
 (IN ROOMS) (DESC "Flaschenspüle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Drei tiefe Rinnen durchziehen das flache Kupferbecken unter dem Ausguss. Im Osten liegt die Dosierkammer, im Norden der Apothekenladen und im Süden der Korkenkeller.")
 (EAST TO LH-DOSAGE-ROOM)
 (NORTH TO LH-APOTHECARY-FRONT)
 (SOUTH TO LH-CORK-CELLAR)>

<OBJECT LH-BOTTLE-RINSE-PROP
 (IN LH-BOTTLE-RINSE) (DESC "Kupferwanne") (SYNONYM TROUGH KUPFERWANNE) (ADJECTIVE COPPER)
 (FLAGS NDESCBIT) (ACTION LH-BOTTLE-RINSE-PROP-F)>

<ROOM LH-DOSAGE-ROOM
 (IN ROOMS) (DESC "Dosierkammer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwischen zwei geölten Brettern hält ein Rahmen das Merkblatt vor der Waage. Im Westen liegt die Flaschenspüle, im Osten Coles Büro.")
 (WEST TO LH-BOTTLE-RINSE)
 (EAST TO LH-COLE-S-OFFICE)>

<OBJECT LH-DOSAGE-ROOM-PROP
 (IN LH-DOSAGE-ROOM) (DESC "Merkblatt") (SYNONYM SHEET MERKBLATT) (ADJECTIVE FACT)
 (FLAGS NDESCBIT READBIT) (ACTION LH-DOSAGE-ROOM-PROP-F)>

<ROOM LH-COLE-S-OFFICE
 (IN ROOMS) (DESC "Coles Büro") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das kleine Büro riecht nach Sägemehl. Unten am Brieffach ist eine flache Aussparung in Schlüsselform. Im Westen liegt die Dosierkammer, im Norden die Glastheke und im Süden das Zolllager.")
 (WEST TO LH-DOSAGE-ROOM)
 (NORTH TO LH-GLASS-COUNTER)
 (SOUTH TO LH-BOND-CELL)>

<OBJECT LH-COLE-S-OFFICE-PROP
 (IN LH-COLE-S-OFFICE) (DESC "Bestellabschnitt") (SYNONYM STUB BESTELLABSCHNITT) (ADJECTIVE ORDER)
 (FDESC "Hier liegt ein Bestellabschnitt in Reichweite.") (FLAGS TAKEBIT) (ACTION LH-COLE-S-OFFICE-PROP-F)>

<ROOM LH-CORK-CELLAR
 (IN ROOMS) (DESC "Korkenkeller") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter der Trommel zum Korkensortieren haben sich Schuppen aus rotem Siegelwachs gesammelt. Die Trommel steht noch rechtwinklig zur Mauer. Im Osten liegt die Nebenkammer der Siegler, im Norden die Flaschenspüle.")
 (EAST TO LH-SEALER-ANNEX)
 (NORTH TO LH-BOTTLE-RINSE)>

<OBJECT LH-CORK-CELLAR-PROP
 (IN LH-CORK-CELLAR) (DESC "Sortiertrommel") (SYNONYM DRUM SORTIERTROMMEL) (ADJECTIVE SORTER)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-CORK-CELLAR-PROP-F)>

<ROOM LH-SEALER-ANNEX
 (IN ROOMS) (DESC "Nebenkammer der Siegler") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter einer flachen Siegelform steckt ein dünner, kalter Kerzenstummel in einem Näpfchen. Im Westen liegt der Korkenkeller, im Osten das Zolllager.")
 (WEST TO LH-CORK-CELLAR)
 (EAST TO LH-BOND-CELL)>

<OBJECT LH-SEALER-ANNEX-PROP
 (IN LH-SEALER-ANNEX) (DESC "Siegelform") (SYNONYM MOULD SIEGELFORM) (ADJECTIVE SEAL)
 (FLAGS NDESCBIT) (ACTION LH-SEALER-ANNEX-PROP-F)>

<ROOM LH-BOND-CELL
 (IN ROOMS) (DESC "Zolllager") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Eisenstäbe enden ein gutes Stück über dem Boden. Eine flache Lade könnte darunter ins verschlossene Lager geschoben werden. Die Nebenkammer der Siegler liegt im Westen, Coles Büro im Norden. Oben geht es in die Vorhalle des Abgabenamts.")
 (WEST TO LH-SEALER-ANNEX)
 (NORTH TO LH-COLE-S-OFFICE)
 (UP TO LH-RATES-VESTIBULE)>

<OBJECT LH-BOND-CELL-PROP
 (IN LH-BOND-CELL) (DESC "Apothekenbuch") (SYNONYM LEDGER APOTHEKENBUCH) (ADJECTIVE CHEMIST)
 (FLAGS NDESCBIT READBIT) (ACTION LH-BOND-CELL-PROP-F)>

; === THE CIVIL FILES ===

<ROOM LH-RATES-VESTIBULE
 (IN ROOMS) (DESC "Vorhalle des Abgabenamts") (FLAGS RLANDBIT ONBIT)
 (LDESC "Im Eingang zum Amt riecht es nach feuchtem Löschpapier. Neben einer alten Klappe ist eine breite Platte in den Putz eingelassen. Östlich liegt der Schalterraum, südlich die Siegelpresse. Das Zolllager liegt unten.")
 (EAST TO LH-COUNTER-OFFICE)
 (SOUTH TO LH-SEAL-PRESS)
 (DOWN TO LH-BOND-CELL)>

<OBJECT LH-RATES-VESTIBULE-PROP
 (IN LH-RATES-VESTIBULE) (DESC "Bezirkstafel") (SYNONYM PLATE BEZIRKSTAFEL) (ADJECTIVE DISTRICT)
 (FLAGS NDESCBIT READBIT) (ACTION LH-RATES-VESTIBULE-PROP-F)>

<ROOM LH-COUNTER-OFFICE
 (IN ROOMS) (DESC "Schalterraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Schalter teilt die schmale Seite des Raums ab. Dunkles Wachs ist auf die hölzernen Registerbuchstaben gespritzt. Im Westen liegt die Vorhalle des Abgabenamts, im Osten die Abschreibstube.")
 (WEST TO LH-RATES-VESTIBULE)
 (EAST TO LH-COPY-ROOM)>

<OBJECT LH-COUNTER-OFFICE-PROP
 (IN LH-COUNTER-OFFICE) (DESC "Aktenverzeichnis") (SYNONYM INDEX AKTENVERZEICHNIS) (ADJECTIVE FILE)
 (FLAGS NDESCBIT) (ACTION LH-COUNTER-OFFICE-PROP-F)>

<ROOM LH-COPY-ROOM
 (IN ROOMS) (DESC "Abschreibstube") (FLAGS RLANDBIT ONBIT)
 (LDESC "Löschsand liegt als goldener Streifen quer auf dem offenen Kopierrahmen. Der Schalterraum liegt im Westen, der Vernehmungstisch im Süden.")
 (WEST TO LH-COUNTER-OFFICE)
 (SOUTH TO LH-INQUEST-DESK)>

<OBJECT LH-COPY-ROOM-PROP
 (IN LH-COPY-ROOM) (DESC "Kopierrahmen") (SYNONYM FRAME KOPIERRAHMEN) (ADJECTIVE COPY)
 (FLAGS NDESCBIT) (ACTION LH-COPY-ROOM-PROP-F)>

<ROOM LH-SEAL-PRESS
 (IN ROOMS) (DESC "Siegelpresse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei Messingplatten halten eine Gegenform an einem dünnen Stift fest. Östlich liegt das Pachtregister, nördlich die Vorhalle des Abgabenamts und südlich die Buchabschriftenkammer.")
 (EAST TO LH-SUBLEASE-CAGES)
 (NORTH TO LH-RATES-VESTIBULE)
 (SOUTH TO LH-COPY-LEDGER-ROOM)>

<OBJECT LH-SEAL-PRESS-PROP
 (IN LH-SEAL-PRESS) (DESC "Plattenmatrize") (SYNONYM MATRIX PLATTENMATRIZE) (ADJECTIVE TILE)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-SEAL-PRESS-PROP-F)>

<ROOM LH-SUBLEASE-CAGES
 (IN ROOMS) (DESC "Pachtregister") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jedes der alten stählernen Fächer hat ein Fenster mit einem Schlitz, gerade breit genug für den Schlüssel eines Beamten. Im Westen liegt die Siegelpresse, im Osten der Vernehmungstisch.")
 (WEST TO LH-SEAL-PRESS)
 (EAST TO LH-INQUEST-DESK)>

<OBJECT LH-SUBLEASE-CAGES-PROP
 (IN LH-SUBLEASE-CAGES) (DESC "Registerfenster") (SYNONYM WINDOW REGISTERFENSTER) (ADJECTIVE REGISTER)
 (FLAGS NDESCBIT) (ACTION LH-SUBLEASE-CAGES-PROP-F)>

<ROOM LH-INQUEST-DESK
 (IN ROOMS) (DESC "Vernehmungstisch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei Federn hängen an getrennten Ketten an einer hölzernen Leiste. Deren ausgefranstes Ende ist voller Tintenflecken. Das Pachtregister liegt westlich, die Abschreibstube nördlich, die Amtsstube des Schuldenschreibers südlich.")
 (WEST TO LH-SUBLEASE-CAGES)
 (NORTH TO LH-COPY-ROOM)
 (SOUTH TO LH-DEBT-CLERK)>

<OBJECT LH-INQUEST-DESK-PROP
 (IN LH-INQUEST-DESK) (DESC "Löschblatt der Zeugenschreiber") (SYNONYM BLOTTER LÖSCHBLATT) (ADJECTIVE WITNESS)
 (FLAGS NDESCBIT) (ACTION LH-INQUEST-DESK-PROP-F)>

<ROOM LH-COPY-LEDGER-ROOM
 (IN ROOMS) (DESC "Buchabschriftenkammer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine lose Schnur liegt auf dem flachen Sortiertisch. Im Osten ist der Planspeicher, im Norden die Siegelpresse.")
 (EAST TO LH-PLANS-WELL)
 (NORTH TO LH-SEAL-PRESS)>

<OBJECT LH-COPY-LEDGER-ROOM-PROP
 (IN LH-COPY-LEDGER-ROOM) (DESC "Abschrift der Vermessung") (SYNONYM COPY ABSCHRIFT VERMESSUNG) (ADJECTIVE SURVEY)
 (FDESC "Hier liegt eine Abschrift der Vermessung in Reichweite.") (FLAGS TAKEBIT) (ACTION LH-COPY-LEDGER-ROOM-PROP-F)>

<ROOM LH-PLANS-WELL
 (IN ROOMS) (DESC "Planspeicher") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der breite Messingzylinder auf dem Sortiertisch wurde oft mit der gefärbten Seite nach oben abgerollt. Westlich liegt die Buchabschriftenkammer, östlich die Amtsstube des Schuldenschreibers.")
 (WEST TO LH-COPY-LEDGER-ROOM)
 (EAST TO LH-DEBT-CLERK)>

<OBJECT LH-PLANS-WELL-PROP
 (IN LH-PLANS-WELL) (DESC "Planrolle") (SYNONYM CYLINDER PLANROLLE) (ADJECTIVE PLAN)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-PLANS-WELL-PROP-F)>

<ROOM LH-DEBT-CLERK
 (IN ROOMS) (DESC "Amtsstube des Schuldenschreibers") (FLAGS RLANDBIT ONBIT)
 (LDESC "Am schmalen Ende der Stube hat der Schalter eine dünne Zinnkante, damit der Datumsstempel keinen Schaden nimmt. Im Westen liegt der Planspeicher, im Norden der Vernehmungstisch und im Süden der Markteingang.")
 (WEST TO LH-PLANS-WELL)
 (NORTH TO LH-INQUEST-DESK)
 (SOUTH TO LH-MARKET-MOUTH)>

<OBJECT LH-DEBT-CLERK-PROP
 (IN LH-DEBT-CLERK) (DESC "Schuldenliste") (SYNONYM SCHEDULE SCHULDENLISTE) (ADJECTIVE DEBT)
 (FLAGS NDESCBIT READBIT) (ACTION LH-DEBT-CLERK-PROP-F)>

; === WICK MARKET ===

<ROOM LH-MARKET-MOUTH
 (IN ROOMS) (DESC "Markteingang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die schmalen Lampen sind an Fischkisten festgenagelt, damit sie im Wind stehen bleiben. Östlich liegt der Gemüsestand, südlich der Kerzenladen und nördlich die Amtsstube des Schuldenschreibers.")
 (EAST TO LH-MARROW-STALL)
 (SOUTH TO LH-CHANDLERY)
 (NORTH TO LH-DEBT-CLERK)>

<OBJECT LH-MARKET-MOUTH-PROP
 (IN LH-MARKET-MOUTH) (DESC "Fischmarke") (SYNONYM TOKEN FISCHMARKE) (ADJECTIVE FISH)
 (FLAGS NDESCBIT) (ACTION LH-MARKET-MOUTH-PROP-F)>

<ROOM LH-MARROW-STALL
 (IN ROOMS) (DESC "Gemüsestand") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wo die Leinwand an der eingehängten Holzstrebe scheuert, ist sie schon ganz hell. Der Markteingang liegt im Westen, die Bäckerecke im Osten und der Blumenschuppen im Süden. Unten liegt der Hof der Nachtkutschen.")
 (WEST TO LH-MARKET-MOUTH)
 (EAST TO LH-BAKERS-CORNER)
 (SOUTH TO LH-FLOWER-SHED)
 (DOWN TO LH-NIGHT-COACH-YARD)>

<OBJECT LH-MARROW-STALL-PROP
 (IN LH-MARROW-STALL) (DESC "Markisenstrebe") (SYNONYM RIB MARKISENSTREBE) (ADJECTIVE AWNING)
 (FLAGS NDESCBIT) (ACTION LH-MARROW-STALL-PROP-F)>

<ROOM LH-BAKERS-CORNER
 (IN ROOMS) (DESC "Bäckerecke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Wärme aus der geschlossenen Bäckerei hat eine Platte unmittelbar vor dem schmalen Laden ein wenig angewärmt. Westlich liegt der Gemüsestand, südlich der Waagenschuppen.")
 (WEST TO LH-MARROW-STALL)
 (SOUTH TO LH-SCALE-SHED)>

<OBJECT LH-BAKERS-CORNER-PROP
 (IN LH-BAKERS-CORNER) (DESC "Schiefertafel mit Bestellung") (SYNONYM ORDER SCHIEFERTAFEL) (ADJECTIVE SLATE)
 (FLAGS NDESCBIT READBIT) (ACTION LH-BAKERS-CORNER-PROP-F)>

<ROOM LH-CHANDLERY
 (IN ROOMS) (DESC "Kerzenladen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter dem Dachvorsprung liegen Bündel kurzer Dochte auf einem Tablett. Im Osten ist der Blumenschuppen, im Norden der Markteingang. Nach Süden geht es zum Gassenkreuz.")
 (EAST TO LH-FLOWER-SHED)
 (NORTH TO LH-MARKET-MOUTH)
 (SOUTH TO LH-LANE-CROSS)>

<OBJECT LH-CHANDLERY-PROP
 (IN LH-CHANDLERY) (DESC "Dochtrahmen") (SYNONYM FRAME DOCHTRAHMEN) (ADJECTIVE WICK)
 (FLAGS NDESCBIT) (ACTION LH-CHANDLERY-PROP-F)>

<ROOM LH-FLOWER-SHED
 (IN ROOMS) (DESC "Blumenschuppen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Schnittblumen ducken sich vor dem Luftzug über einem trockenen Teller voller alter Stängel. Im Westen liegt der Kerzenladen, im Osten der Waagenschuppen und im Norden der Gemüsestand.")
 (WEST TO LH-CHANDLERY)
 (EAST TO LH-SCALE-SHED)
 (NORTH TO LH-MARROW-STALL)>

<OBJECT LH-FLOWER-SHED-PROP
 (IN LH-FLOWER-SHED) (DESC "trockener Strauß") (SYNONYM POSY STRAUẞ STRAUSS) (ADJECTIVE DRY)
 (FLAGS NDESCBIT) (ACTION LH-FLOWER-SHED-PROP-F)>

<ROOM LH-SCALE-SHED
 (IN ROOMS) (DESC "Waagenschuppen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter der rechten Schale der alten Marktwaage steckt ein dünner Keil aus einer anderen Holzsorte. Im Westen liegt der Blumenschuppen, im Norden die Bäckerecke und im Süden der Feuerkorb.")
 (WEST TO LH-FLOWER-SHED)
 (NORTH TO LH-BAKERS-CORNER)
 (SOUTH TO LH-FIRE-BASKET)>

<OBJECT LH-SCALE-SHED-PROP
 (IN LH-SCALE-SHED) (DESC "Birkenkeil") (SYNONYM SHIM BIRKENKEIL) (ADJECTIVE BIRCH)
 (FLAGS NDESCBIT) (ACTION LH-SCALE-SHED-PROP-F)>

<ROOM LH-LANE-CROSS
 (IN ROOMS) (DESC "Gassenkreuz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Dort, wo die beiden Lampen vor den Läden einander nicht mehr erreichen, steht die hölzerne Botentafel. Östlich verläuft der Kistensteg, nördlich liegt der Kerzenladen.")
 (EAST TO LH-CRATE-WALK)
 (NORTH TO LH-CHANDLERY)>

<OBJECT LH-LANE-CROSS-PROP
 (IN LH-LANE-CROSS) (DESC "Botentafel") (SYNONYM BOARD BOTENTAFEL) (ADJECTIVE MESSENGER)
 (FLAGS NDESCBIT READBIT) (ACTION LH-LANE-CROSS-PROP-F)>

<ROOM LH-CRATE-WALK
 (IN ROOMS) (DESC "Kistensteg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Seitlich an einer Kiste klebt auf Fingerhöhe ein kleiner roter Siegelring. Im Westen liegt das Gassenkreuz, im Osten der Feuerkorb.")
 (WEST TO LH-LANE-CROSS)
 (EAST TO LH-FIRE-BASKET)>

<OBJECT LH-CRATE-WALK-PROP
 (IN LH-CRATE-WALK) (DESC "Kistenring") (SYNONYM RING KISTENRING) (ADJECTIVE CRATE)
 (FLAGS NDESCBIT) (ACTION LH-CRATE-WALK-PROP-F)>

<ROOM LH-FIRE-BASKET
 (IN ROOMS) (DESC "Feuerkorb") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Rand des Kohlenkorbs ist kühler als die glühende Mitte. Im Westen liegt der Kistensteg, im Norden der Waagenschuppen. Unten ist die Grenznische.")
 (WEST TO LH-CRATE-WALK)
 (NORTH TO LH-SCALE-SHED)
 (DOWN TO LH-BOUNDARY-ALCOVE)>

<OBJECT LH-FIRE-BASKET-PROP
 (IN LH-FIRE-BASKET) (DESC "Lieferzettel") (SYNONYM LABEL LIEFERZETTEL) (ADJECTIVE DELIVERY)
 (FDESC "Hier liegt ein Lieferzettel in Reichweite.") (FLAGS TAKEBIT) (ACTION LH-FIRE-BASKET-PROP-F)>

; === THE GARDEN OCCUPATIONS ===

<ROOM LH-LOWER-WALL
 (IN ROOMS) (DESC "Untere Mauer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Am Fuß der hohen Gartenmauer findest du ein wenig Schutz vor dem feinen Regen. Östlich liegen die ummauerten Beete, südlich die Obstmauer und westlich die Lampenrampe. Oben liegt der Garten.")
 (EAST TO LH-WALLED-BEDS)
 (SOUTH TO LH-FRUIT-WALL) (WEST TO LH-LAMP-SLOPE)
 (UP TO GARDEN)>

<OBJECT LH-LOWER-WALL-PROP
 (IN LH-LOWER-WALL) (DESC "Mauerfassung") (SYNONYM SOCKET MAUERFASSUNG) (ADJECTIVE WALL)
 (FLAGS NDESCBIT) (ACTION LH-LOWER-WALL-PROP-F)>

<ROOM LH-WALLED-BEDS
 (IN ROOMS) (DESC "Ummauerte Beete") (FLAGS RLANDBIT ONBIT)
 (LDESC "An drei Stellen sammeln Drahtreifen braune Stechpalmenblätter auf der dunklen Erde. Im Westen ist die Untere Mauer, im Osten der Saatgutboden.")
 (WEST TO LH-LOWER-WALL)
 (EAST TO LH-SEED-LOFT)>

<OBJECT LH-WALLED-BEDS-PROP
 (IN LH-WALLED-BEDS) (DESC "Sichtschutz aus Stechpalmen") (SYNONYM SCREEN STECHPALMEN SICHTSCHUTZ) (ADJECTIVE HOLLY)
 (FLAGS NDESCBIT) (ACTION LH-WALLED-BEDS-PROP-F)>

<ROOM LH-SEED-LOFT
 (IN ROOMS) (DESC "Saatgutboden") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter einem alten Saatgutsieb im kleinen Regalraum liegt trockenes Stroh. Westlich liegen die ummauerten Beete, südlich der Abflusssteg.")
 (WEST TO LH-WALLED-BEDS)
 (SOUTH TO LH-DRAIN-WALK)>

<OBJECT LH-SEED-LOFT-PROP
 (IN LH-SEED-LOFT) (DESC "Saatgutdose") (SYNONYM TIN SAATGUTDOSE) (ADJECTIVE SEED)
 (FLAGS NDESCBIT) (ACTION LH-SEED-LOFT-PROP-F)>

<ROOM LH-FRUIT-WALL
 (IN ROOMS) (DESC "Obstmauer") (FLAGS RLANDBIT ONBIT)
 (LDESC "An diesem flachen Hang wäre die Sonne früher als im übrigen Garten. Dunkle Eisenstreifen stützen noch immer das Gestell. Im Osten liegt der westliche Geräteraum, im Norden die Untere Mauer und im Süden das kalte Pfirsichhaus.")
 (EAST TO LH-WEST-TOOL-CELL)
 (NORTH TO LH-LOWER-WALL)
 (SOUTH TO LH-COLD-PEACH-HOUSE)>

<OBJECT LH-FRUIT-WALL-PROP
 (IN LH-FRUIT-WALL) (DESC "Obsthalterung") (SYNONYM BRACKET OBSTHALTERUNG) (ADJECTIVE FRUIT)
 (FLAGS NDESCBIT) (ACTION LH-FRUIT-WALL-PROP-F)>

<ROOM LH-WEST-TOOL-CELL
 (IN ROOMS) (DESC "Westlicher Geräteraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter dem schmalen Ziegelbogen steht ein Holzbock für Werkzeuge. Seine alten Füße sind bis auf Bodenhöhe eingesunken. Die Obstmauer liegt im Westen, der Abflusssteg im Osten und die Treppe des Gartenwarts im Süden.")
 (WEST TO LH-FRUIT-WALL)
 (EAST TO LH-DRAIN-WALK)
 (SOUTH TO LH-KEEPER-STEPS)>

<OBJECT LH-WEST-TOOL-CELL-PROP
 (IN LH-WEST-TOOL-CELL) (DESC "Werkzeugständer") (SYNONYM STAND WERKZEUGSTÄNDER) (ADJECTIVE TOOL)
 (FLAGS NDESCBIT) (ACTION LH-WEST-TOOL-CELL-PROP-F)>

<ROOM LH-DRAIN-WALK
 (IN ROOMS) (DESC "Abflusssteg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein handbreiter Lehmstreifen zeigt, wo der Boden zu einer alten eingefassten Rinne abfällt. Der westliche Geräteraum liegt im Westen, der Saatgutboden im Norden und die Grenznische im Süden.")
 (WEST TO LH-WEST-TOOL-CELL)
 (NORTH TO LH-SEED-LOFT)
 (SOUTH TO LH-BOUNDARY-ALCOVE)>

<OBJECT LH-DRAIN-WALK-PROP
 (IN LH-DRAIN-WALK) (DESC "Bolzen am Gitter") (SYNONYM BOLT GITTERBOLZEN BOLZEN) (ADJECTIVE GRILLE)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-DRAIN-WALK-PROP-F)>

<ROOM LH-COLD-PEACH-HOUSE
 (IN ROOMS) (DESC "Kaltes Pfirsichhaus") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine feuchte Schnur reicht von einem absterbenden Ast bis zur äußeren Fensterführung. Im Osten liegt die Treppe des Gartenwarts, im Norden die Obstmauer.")
 (EAST TO LH-KEEPER-STEPS)
 (NORTH TO LH-FRUIT-WALL)>

<OBJECT LH-COLD-PEACH-HOUSE-PROP
 (IN LH-COLD-PEACH-HOUSE) (DESC "Pfirsichnetz") (SYNONYM NET PFIRSICHNETZ) (ADJECTIVE PEACH)
 (FLAGS NDESCBIT) (ACTION LH-COLD-PEACH-HOUSE-PROP-F)>

<ROOM LH-KEEPER-STEPS
 (IN ROOMS) (DESC "Treppe des Gartenwarts") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter dem Geländer hätten zwei Kleidungsstücke Platz, ohne an die feuchte Mauer zu kommen. Westlich liegt das kalte Pfirsichhaus, östlich die Grenznische. Nach Norden geht es zum westlichen Geräteraum, nach Südosten zum Zeugenhof.")
 (WEST TO LH-COLD-PEACH-HOUSE)
 (EAST TO LH-BOUNDARY-ALCOVE)
 (NORTH TO LH-WEST-TOOL-CELL)
 (SE TO LH-WITNESS-COURT)>

<OBJECT LH-KEEPER-STEPS-PROP
 (IN LH-KEEPER-STEPS) (DESC "trockener Kittel") (SYNONYM SMOCK KITTEL) (ADJECTIVE DRY)
 (FLAGS NDESCBIT) (ACTION LH-KEEPER-STEPS-PROP-F)>

<ROOM LH-BOUNDARY-ALCOVE
 (IN ROOMS) (DESC "Grenznische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Über einer flachen, schwarzen Schwelle windet sich ein verbogenes Eisenteil vom Zaun wie ein Zopf. Im Westen liegt die Treppe des Gartenwarts, im Norden der Abflusssteg. Oben ist der Feuerkorb.")
 (WEST TO LH-KEEPER-STEPS)
 (NORTH TO LH-DRAIN-WALK)
 (UP TO LH-FIRE-BASKET)>

<OBJECT LH-BOUNDARY-ALCOVE-PROP
 (IN LH-BOUNDARY-ALCOVE) (DESC "Eisenflechtband") (SYNONYM BRAID EISENFLECHTBAND) (ADJECTIVE IRON)
 (FLAGS NDESCBIT) (ACTION LH-BOUNDARY-ALCOVE-PROP-F)>

; === STATEMENTS OUTSIDE THE HOUSE ===

<OBJECT LH-WATCH-NICHE-PROP
 (IN LH-WATCH-NICHE) (DESC "Wachuhr") (SYNONYM CLOCK WACHUHR) (ADJECTIVE WATCH)
 (FLAGS NDESCBIT) (ACTION LH-WATCH-NICHE-PROP-F)>

<OBJECT LH-WATCH-KITCHEN-PROP
 (IN LH-WATCH-KITCHEN) (DESC "warmer Ofen") (SYNONYM STOVE OFEN) (ADJECTIVE WARM)
 (FLAGS NDESCBIT) (ACTION LH-WATCH-KITCHEN-PROP-F)>

<OBJECT LH-WOMEN-S-LANDING-PROP
 (IN LH-WOMEN-S-LANDING) (DESC "Stegbuch") (SYNONYM LOG STEGBUCH) (ADJECTIVE LANDING)
 (FLAGS NDESCBIT READBIT) (ACTION LH-WOMEN-S-LANDING-PROP-F)>

<OBJECT LH-WITNESS-COURT-PROP
 (IN LH-WITNESS-COURT) (DESC "Straßenreflektor") (SYNONYM REFLECTOR STRAẞENREFLEKTOR REFLEKTOR) (ADJECTIVE STREET)
 (FLAGS NDESCBIT TURNBIT) (ACTION LH-WITNESS-COURT-PROP-F)>

<OBJECT LH-TAPE-ROOM-PROP
 (IN LH-TAPE-ROOM) (DESC "Nadelschale") (SYNONYM TRAY NADELSCHALE) (ADJECTIVE PIN)
 (FLAGS NDESCBIT) (ACTION LH-TAPE-ROOM-PROP-F)>

<OBJECT LH-PORTICO-FLAT-PROP
 (IN LH-PORTICO-FLAT) (DESC "Vorhangring") (SYNONYM RING VORHANGRING) (ADJECTIVE CURTAIN)
 (FLAGS NDESCBIT) (ACTION LH-PORTICO-FLAT-PROP-F)>

<OBJECT LH-WORK-BENCH-PROP
 (IN LH-WORK-BENCH) (DESC "Abreibschablone") (SYNONYM TEMPLATE ABREIBSCHABLONE SCHABLONE) (ADJECTIVE RUBBING)
 (FLAGS NDESCBIT) (ACTION LH-WORK-BENCH-PROP-F)>

<OBJECT LH-COMMON-TABLE-PROP
 (IN LH-COMMON-TABLE) (DESC "versiegelte Aussage") (SYNONYM STATEMENT AUSSAGE ZEUGENAUSSAGE) (ADJECTIVE SEALED)
 (FDESC "Hier liegt eine versiegelte Aussage in Reichweite.") (FLAGS TAKEBIT) (ACTION LH-COMMON-TABLE-PROP-F)>

<OBJECT LH-DELIVERY-STAIR-PROP
 (IN LH-DELIVERY-STAIR) (DESC "Zeugenkasten") (SYNONYM BOX ZEUGENKASTEN EINWURF) (ADJECTIVE WITNESS)
 (FLAGS NDESCBIT) (ACTION LH-DELIVERY-STAIR-PROP-F)>

;"People and fixtures of the covered crescent."
<OBJECT LH-KIT-BELL (IN LH-LITHO-PORCH) (DESC "Kit Bell")
 (SYNONYM KIT BELL ARTIST PRINTER) (ADJECTIVE KIT)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (ACTION LH-KIT-BELL-F)>

<OBJECT LH-NELL-BAINES (IN LH-WAITING-ROOM) (DESC "Nell Baines")
 (SYNONYM NELL BAINES WITNESS WOMAN) (ADJECTIVE NELL)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (ACTION LH-NELL-BAINES-F)>

<OBJECT LH-PRINT-BOARD (IN LH-LITHO-PORCH) (DESC "Zeichenbrett")
 (SYNONYM BOARD DRAWING SKETCH ZEICHENBRETT) (ADJECTIVE DRAWING)
 (FLAGS NDESCBIT) (ACTION LH-PRINT-BOARD-F)>

<OBJECT LH-GAS-MANTLE (IN LH-INNER-TURN) (DESC "Glühstrumpf")
 (SYNONYM MANTLE LAMP LIGHT GLÜHSTRUMPF) (ADJECTIVE GAS)
 (FLAGS NDESCBIT) (ACTION LH-GAS-MANTLE-F)>

<OBJECT LH-FLOOR-GUIDE (IN LH-LAMP-STEPS) (DESC "Führungsnut")
 (SYNONYM GROOVE TRACK MARK FÜHRUNGSNUT NUT) (FLAGS NDESCBIT) (ACTION LH-FLOOR-GUIDE-F)>

<OBJECT LH-PEWTER-GUTTER (IN LH-BRICK-ARCADE) (DESC "Zinnrinne")
 (SYNONYM GUTTER CHANNEL ZINNRINNE) (FLAGS NDESCBIT) (ACTION LH-PEWTER-GUTTER-F)>

<OBJECT LH-SLOPE-DRAIN (IN LH-LAMP-SLOPE) (DESC "Abfluss")
 (SYNONYM DRAIN GRATE ABFLUSS) (FLAGS NDESCBIT) (ACTION LH-SLOPE-DRAIN-F)>

<OBJECT LH-PRINT-OPENING (IN LH-PRINT-WINDOW) (DESC "Druckereifenster")
 (SYNONYM WINDOW OPENING PANE DRUCKEREIFENSTER) (ADJECTIVE PRINT)
 (FLAGS NDESCBIT) (ACTION LH-PRINT-OPENING-F)>
