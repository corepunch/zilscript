;"Physical objects, scenery and their actions."

<OBJECT TRAM (IN BRIDGE) (DESCFCN TRAM-F) (ACTION TRAM-F)
 (DESC "Straßenbahn")
 (SYNONYM TRAM CARRIAGE PASSENGERS PEOPLE STRASSENBAHN BAHN PASSAGIERE FAHRGÄSTE FAHRGAESTE FAHRGÄSTEN FAHRGAESTEN PASSAGIEREN WAGEN ZUG STRAßENBAHN MENSCHEN LEUTE HALTESTANGE STANGE)
 (ADJECTIVE FRONT DISTANT FERNE ENTFERNTE)>

<OBJECT MD-TRAM-WINDOW (IN BRIDGE) (DESC "Wagenfenster")
 (SYNONYM WAGENFENSTER FENSTER SCHEIBE GLAS) (ADJECTIVE HOHE HOHEN)
 (FLAGS NDESCBIT) (ACTION MD-TRAM-WINDOW-F)>

<ROUTINE MD-TRAM-WINDOW-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-TRAM-WINDOW>> <RFALSE>)
       (<VERB? KNOCK> <PERFORM ,V?KNOCK ,TRAM> <RTRUE>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (,RESCUED <TELL "Leere Sitze. Am unteren Rand der Scheibe trocknen zwei kleine Fingerabdrücke." CR>)
              (,MD-BOY-TAPPED <TELL "Zwei helle Kreise im beschlagenen Glas, genau da, wo der Junge zurückgeklopft hat." CR>)
              (T <TELL "Die Scheibe ist von innen beschlagen. Hinter einem Streifen klarem Glas wartet ein Junge im gelben Mantel." CR>)>)
       (<VERB? RUB TOUCH>
        <COND (,RESCUED <TELL "Die Abdrücke sind auf der anderen Seite der Scheibe." CR>)
              (T <TELL "Eine kleine Hand legt sich von drinnen gegen deine. Zwischen euch wird das Glas warm." CR>)>)
       (<VERB? OPEN TAKE> <TELL "Die Scheibe sitzt fest im Rahmen." CR>)>>

<OBJECT RAILS (IN BRIDGE) (FLAGS NDESCBIT PLURALBIT OPENBIT) (ACTION RAILS-F)
 (DESC "Schienen")
 (SYNONYM RAILS RAIL RAILING TRACKS SCHIENEN SCHIENE SCHIENENSTRANG GELÄNDER GELAENDER BRÜCKENGELÄNDER BRUECKENGELAENDER BRÜSTUNG BRUESTUNG)
 (ADJECTIVE BENT BROKEN)>

<OBJECT CABLE (IN BRIDGE) (FLAGS NDESCBIT) (ACTION CABLE-F)
 (DESC "Kabel")
 (SYNONYM CABLE WIRE KABEL DRAHT)
 (ADJECTIVE OVERHEAD SAGGING)>

<OBJECT CONSOLE (IN RELAY) (FLAGS NDESCBIT) (ACTION CONSOLE-F)
 (DESC "Relaiskonsole")
 (SYNONYM CONSOLE RELAY LEVER SCREENS KONSOLE RELAISKONSOLE HEBEL SCHALTER RELAIS BEDIENFELD TAFEL BILDSCHIRM STROMHEBEL UMGEHUNGSHEBEL)
 (ADJECTIVE RELAY MANUAL)>

<OBJECT MD-RELAY-WALL (IN RELAY) (DESC "gegenüberliegende Wand")
 (SYNONYM WAND BETON BETONWAND)
 (ADJECTIVE GEGENÜBERLIEGENDE GEGENÜBERLIEGENDEN GEGENUEBERLIEGENDE GEGENUEBERLIEGENDEN NACKT NACKTEN)
 (FLAGS NDESCBIT) (ACTION MD-RELAY-WALL-F)>

<ROUTINE MD-RELAY-WALL-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-INSPECTION-LAMP> <VERB? TURN MD-AIM USE>>
        <MD-AIM-LAMP>)
       (<NOT <EQUAL? ,PRSO ,MD-RELAY-WALL>> <RFALSE>)
       (,MD-LAMP-AIMED <TELL "Der Lichtfleck steht auf dem nackten Beton." CR>)
       (T <TELL "Die gegenüberliegende Wand liegt weit genug vom Hebel entfernt. Die Lampe lässt sich bis dorthin schwenken." CR>)>>

<OBJECT MD-INSPECTION-LAMP (IN RELAY) (DESC "Prüflampe")
 (SYNONYM LAMP LIGHT SPOTLIGHT PRUEFLAMPE LAMPE PRÜFLAMPE LICHT LICHTFLECK STRAHL LICHTKEGEL SCHARNIER LICHTSTRAHL SCHEINWERFER) (ADJECTIVE INSPECTION HINGED WORK)
 (FLAGS NDESCBIT TURNBIT LIGHTBIT ONBIT) (ACTION MD-INSPECTION-LAMP-F)>

<OBJECT SUPPLIES (IN RELAY) (FLAGS NDESCBIT) (ACTION KIT-F)
 (DESC "Notfallkoffer")
 (SYNONYM KIT KOFFER NOTFALLKOFFER PFLASTER SCHMERZPFLASTER)
 (ADJECTIVE EMERGENCY RECOVERY)>

<OBJECT RAIN (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION RAIN-F)
 (DESC "Regen")
 (SYNONYM RAIN STORM REGEN STURM)>

<OBJECT CITY (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION CITY-F)
 (DESC "Stadt")
 (SYNONYM CITY MERIDIAN SKYLINE POWER STADT)
 (ADJECTIVE DARK)>

<OBJECT RIVER (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION RIVER-F)
 (DESC "Fluss")
 (SYNONYM RIVER CURRENT FLUSS STROM)>

<OBJECT BRIDGE-SPAN (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION BRIDGE-SPAN-F)
 (DESC "Brücke")
 (SYNONYM BRIDGE BRUECKE BRÜCKE)
 (ADJECTIVE MERIDIAN)>

<OBJECT STATION (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION STATION-F)
 (DESC "Relaisstation")
 (SYNONYM STATION BUILDING HALL RELAISSTATION BAHNHOF)
 (ADJECTIVE RELAY CONCRETE)>

<OBJECT STATION-DOOR (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION STATION-DOOR-F)
 (DESC "Stationstür")
 (SYNONYM DOOR DOORWAY TUR STATIONSTUR TÜR TUER STATIONSTÜR)
 (ADJECTIVE STATION STEEL)>

<OBJECT MD-FERRY-LINE (IN MD-FERRY-LANDING) (DESC "Fährleine")
 (SYNONYM LINE ROPE LEINE FAEHRLEINE FÄHRLEINE SEIL TAU ÖSE OESE SCHLAUFE) (ADJECTIVE FERRY)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-FERRY-LINE-F)>

<OBJECT MD-FERRY-HOOK (IN MD-X-PUMP-WALK) (DESC "Fährhaken")
 (SYNONYM HOOK CATCH HAKEN FAEHRHAKEN FÄHRHAKEN BOOTSHAKEN) (ADJECTIVE FERRY)
 (FLAGS TAKEBIT) (ACTION MD-FERRY-HOOK-F)>

<OBJECT MD-CLINIC-LEVER (IN MD-SIGNAL-CABIN) (DESC "Klinikhebel")
 (SYNONYM LEVER SIGNAL HEBEL KLINKHEBEL KLINIK KLINIKHEBEL) (ADJECTIVE CLINIC RED ROT ROTEN ROTE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-CLINIC-LEVER-F)>

<OBJECT MD-MARKET-LEVER (IN MD-SIGNAL-CABIN) (DESC "Markthebel")
 (SYNONYM LEVER SIGNAL HEBEL MARKTHEBEL MARKT) (ADJECTIVE MARKET WHITE WEISSEN WEIßEN WEIßE WEISSE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-MARKET-LEVER-F)>

<OBJECT MD-MANIFEST (IN MD-QUAY) (DESC "Kaiverzeichnis")
 (SYNONYM MANIFEST REGISTER VERZEICHNIS KAIVERZEICHNIS) (ADJECTIVE QUAY)
 (FLAGS NDESCBIT READBIT) (ACTION MD-MANIFEST-F)>

<OBJECT MD-INCIDENT-BOARD (IN MD-TRIAGE) (DESC "Einsatztafel")
 (SYNONYM BOARD STATUS TAFEL VORFALLSTAFEL EINSATZTAFEL) (ADJECTIVE INCIDENT)
 (FLAGS NDESCBIT READBIT) (ACTION MD-INCIDENT-BOARD-F)>

<OBJECT MD-INTERCOM (IN MD-AMBULANCE-BAY) (DESC "Gegensprechanlage")
 (SYNONYM INTERCOM SPEAKER GEGENSPRECHANLAGE RUFKNOPF KNOPF LAUTSPRECHER SPRECHANLAGE ENTWARNUNG FUNKGERÄT FUNK FUNKGERAET) (ADJECTIVE BAY)
 (FLAGS NDESCBIT) (ACTION MD-INTERCOM-F)>

<OBJECT MD-HAND-PUMP (IN MD-AMBULANCE-BAY) (DESC "Handpumpe")
 (SYNONYM PUMP HANDPUMPE RAMPE PUMPE) (ADJECTIVE HAND)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-HAND-PUMP-F)>

<OBJECT MD-WARD-TROLLEY (IN MD-CLINIC-WARD) (DESC "Stationswagen")
 (SYNONYM TROLLEY STRETCHER WAGEN STATIONSWAGEN BREMSE FESTSTELLBREMSE FUßBREMSE FUSSBREMSE SPERRE TRAGE TRANSPORTWAGEN) (ADJECTIVE WARD)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-WARD-TROLLEY-F)>

<OBJECT MD-INSULATED-LINK (IN MD-CLINIC-WARD) (DESC "isolierte Verbindung")
 (SYNONYM LINK CONNECTOR VERBINDUNG ANSCHLUSS LEITUNG VERBINDER KABEL BRÜCKE BRUECKE) (ADJECTIVE INSULATED CLINIC ISOLIERTE ISOLIERTEN)
 (FDESC "Im Regal liegt eine isolierte Verbindung. Auf dem Etikett steht »Verstärker«.")
 (FLAGS TAKEBIT) (ACTION MD-INSULATED-LINK-F)>

<OBJECT MD-RESCUE-BENCH (IN MD-MARKET-HALL) (DESC "Rettungsbank")
 (SYNONYM BENCH SEAT BANK RETTUNGSBANK STUFE) (ADJECTIVE RESCUE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-RESCUE-BENCH-F)>

<OBJECT MD-LOAD-BOARD (IN MD-MARKET-HALL) (DESC "Lastentafel")
 (SYNONYM BOARD SIGN TAFEL LASTENTAFEL) (ADJECTIVE LOAD)
 (FLAGS NDESCBIT READBIT) (ACTION MD-LOAD-BOARD-F)>

<OBJECT MD-ROOF-BEACON (IN MD-MARKET-ROOF) (DESC "Dachbake")
 (SYNONYM BEACON LIGHT BAKE DACHBAKE SCHALTER LAMPE SIGNAL LEUCHTFEUER ENTWARNUNG LICHT) (ADJECTIVE ROOF)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-ROOF-BEACON-F)>

<OBJECT MD-BUFFER-CELL (IN MD-MARKET-ROOF) (DESC "Pufferzelle")
 (SYNONYM CELL BATTERY ZELLE BATTERIE AKKU PUFFERZELLE) (ADJECTIVE BUFFER MARKET)
 (FDESC "Neben der Bake liegt eine geladene Pufferzelle für die Höhenstation.")
 (FLAGS TAKEBIT) (ACTION MD-BUFFER-CELL-F)>

<OBJECT MD-CIRCUIT-LEDGER (IN MD-HEIGHTS-STEPS) (DESC "Schaltungsbuch")
 (SYNONYM LEDGER RECORD BUCH SCHALTUNGSBUCH) (ADJECTIVE CIRCUIT)
 (FLAGS NDESCBIT READBIT) (ACTION MD-CIRCUIT-LEDGER-F)>

<OBJECT MD-BOOSTER-MOUNT (IN MD-BOOSTER-GALLERY) (DESC "Verstärkerhalter")
 (SYNONYM MOUNT SOCKET HALTER VERSTAERKERHALTER VERSTÄRKERHALTER HALTERUNG VERSTÄRKER VERSTAERKER) (ADJECTIVE BOOSTER)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-BOOSTER-MOUNT-F)>

<OBJECT MD-BUFFER-SOCKET (IN MD-ACCUMULATOR) (DESC "Ladebuchse")
 (SYNONYM SOCKET CONTACT BUCHSE LADEBUCHSE KONTAKT FASSUNG) (ADJECTIVE BUFFER)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-BUFFER-SOCKET-F)>

<OBJECT MD-CROSSOVER-HORN (IN MD-LOOKOUT) (DESC "Weichenhorn")
 (SYNONYM HORN SIGNAL WEICHENHORN FUNK) (ADJECTIVE CROSSOVER)
 (FLAGS NDESCBIT) (ACTION MD-CROSSOVER-HORN-F)>

<OBJECT MD-TRANSFER-DRUM (IN MD-TRANSFER-HOUSE) (DESC "Übertragungstrommel")
 (SYNONYM DRUM CONTROL TROMMEL UEBERTRAGUNGSTROMMEL ÜBERTRAGUNGSTROMMEL SCHALTTROMMEL) (ADJECTIVE TRANSFER)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-TRANSFER-DRUM-F)>

<OBJECT MD-INSPECTION-LATCH (IN MD-LINE-WALK) (DESC "Prüfriegel")
 (SYNONYM LATCH CATCH RIEGEL PRUEFRIEGEL PRÜFRIEGEL) (ADJECTIVE SURVEY NARROW)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-INSPECTION-LATCH-F)>

<OBJECT MD-FEEDER-HANDSET (IN MD-FEEDER-LANDING) (DESC "Hörer")
 (SYNONYM HANDSET PHONE HOERER HÖRER SPEISEHOERER SPEISEHÖRER ENTWARNUNG TELEFON FERNHÖRER FUNK) (ADJECTIVE FEEDER)
 (FLAGS NDESCBIT) (ACTION MD-FEEDER-HANDSET-F)>

<OBJECT MD-INSPECTION-BENCH (IN MD-FEEDER-LANDING) (DESC "Prüfbank")
 (SYNONYM BENCH TABLE BANK TISCH PRÜFBANK PRUEFBANK WERKBANK BEOBACHTUNGSBANK) (ADJECTIVE INSPECTION)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 5) (ACTION MD-INSPECTION-BENCH-F)>

<OBJECT MD-X-BOLLARD (IN MD-X-TIDE-ARCADE) (DESC "Festmachpoller")
 (SYNONYM BOLLARD POST POLLER FESTMACHPOLLER) (ADJECTIVE MOORING)
 (FLAGS NDESCBIT) (ACTION MD-X-BOLLARD-F)>

<OBJECT MD-X-CHAIN (IN MD-X-TIDE-ARCADE) (DESC "Festmachkette")
 (SYNONYM CHAIN LINKS KETTE FESTMACHKETTE) (ADJECTIVE MOORING)
 (FLAGS NDESCBIT) (ACTION MD-X-CHAIN-F)>

<OBJECT MD-X-SLATE (IN MD-X-DROWNED-READING-ROOM) (DESC "Gezeitentafel")
 (SYNONYM SLATE TABLET TAFEL GEZEITENTAFEL) (ADJECTIVE TIDE)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SLATE-F)>

<OBJECT MD-RIVER-PENNANT (IN MD-X-DROWNED-READING-ROOM) (DESC "weißer Wimpel")
 (SYNONYM PENNANT FLAG CLOTH BUNTING WIMPEL FAHNE TUCH) (ADJECTIVE WHITE BLUE RIVER WET)
 (FLAGS TAKEBIT) (ACTION MD-RIVER-PENNANT-F)>

<OBJECT MD-X-PUMP-GATE (IN MD-X-PUMP-WALK) (DESC "Pumpentor")
 (SYNONYM PUMPENTOR TOR SCHLEUSE)
 (FLAGS NDESCBIT) (ACTION MD-X-PUMP-GATE-F)>

<ROUTINE MD-X-PUMP-GATE-F ()
 <COND (<VERB? EXAMINE OPEN PUSH MOVE PULL USE>
        <COND (,MD-X-RIVER-OPEN <TELL "Das Tor steht offen. Über der Arkade liegt die Plattform wieder am Anleger." CR>)
              (,MD-X-RIVER-READY <TELL "Das Wasser drückt gegen das Tor. Der rote Fußriegel steht noch unten, anders als auf der Zeichnung im Lesesaal." CR>)
              (T <TELL "Ein roter Fußriegel sperrt das Tor. Seine Kerben tragen dieselben Zeichen wie die Gezeitentafel im Lesesaal im Westen." CR>)>)>>

<OBJECT MD-X-FOOTBOLT (IN MD-X-PUMP-WALK) (DESC "roter Fußriegel")
 (SYNONYM FOOTBOLT BOLT RIEGEL FUSSRIEGEL FUßRIEGEL BOLZEN) (ADJECTIVE RED)
 (FLAGS NDESCBIT) (ACTION MD-X-FOOTBOLT-F)>

<OBJECT MD-X-BASKET (IN MD-X-PUMP-WALK) (DESC "Weidenkorb")
 (SYNONYM BASKET HAMPER KORB WEIDENKORB) (ADJECTIVE WICKER)
 (FLAGS NDESCBIT) (ACTION MD-X-BASKET-F)>

<OBJECT MD-CAGE-CONTROL (IN MD-INSPECTION-CRADLE) (DESC "Fahrgriff")
 (SYNONYM HANDLE LEVER GRIFF HEBEL FAHRGRIFF FAHRHEBEL) (ADJECTIVE TRAVEL HOIST)
 (FLAGS NDESCBIT) (ACTION MD-CAGE-CONTROL-F)>

<OBJECT MD-CAGE-KEEPER (IN MD-INSPECTION-CRADLE) (DESC "Messingsicherung")
 (SYNONYM KEEPER CATCH FASTENER SICHERUNG MESSINGSICHERUNG MESSINGHALTER) (ADJECTIVE BRASS TOOL)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 2) (ACTION MD-CAGE-KEEPER-F)>

<OBJECT MD-TOOL-CUP (IN MD-INSPECTION-CRADLE) (DESC "Werkzeugschale")
 (SYNONYM CUP HOLDER SCHALE WERKZEUGSCHALE WERKZEUGBECHER) (ADJECTIVE TOOL)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 5) (ACTION MD-TOOL-CUP-F)>

<OBJECT MD-CHALK-TUBE (IN MD-TOOL-CUP) (DESC "Kreiderohr")
 (SYNONYM TUBE CHALK CARRIER ROHR KREIDE KREIDEROHR) (ADJECTIVE CHALK WHITE)
 (FLAGS TAKEBIT) (ACTION MD-CHALK-TUBE-F)>

<OBJECT MD-CAGE-PIN (IN MD-INSPECTION-CRADLE) (DESC "Haltestift")
 (SYNONYM PIN PEG STIFT BOLZEN HALTESTIFT) (ADJECTIVE RETAINING STEEL)
 (FLAGS TAKEBIT) (ACTION MD-CAGE-PIN-F)>

<OBJECT MD-HOIST-NET (IN MD-INSPECTION-CRADLE) (DESC "Sicherheitsnetz")
 (SYNONYM NET MESH NETZ) (ADJECTIVE SAFETY)
 (FLAGS CONTBIT OPENBIT) (CAPACITY 8) (DESCFCN MD-HOIST-NET-F)
 (ACTION MD-HOIST-NET-F)>

<OBJECT MD-SORTING-HOOKS (IN MD-SORTING-LOFT) (DESC "Kleiderhaken")
 (SYNONYM HOOK HOOKS PEGS HAKEN BOLZEN KLEIDERHAKEN) (ADJECTIVE COAT SORTING)
 (FLAGS PLURALBIT NDESCBIT) (ACTION MD-SORTING-HOOKS-F)>

<OBJECT MD-WET-CLOTHESLINE (IN MD-SORTING-LOFT) (DESC "Wäscheleine")
 (SYNONYM LINE CLOTHESLINE CORD LEINE SCHNUR WÄSCHELEINE WAESCHELEINE) (ADJECTIVE WET LAUNDRY)
 (FLAGS NDESCBIT) (ACTION MD-WET-CLOTHESLINE-F)>

<OBJECT MD-COAT-CLAIM (IN MD-SORTING-LOFT) (DESC "Mantelschein")
 (SYNONYM CLAIM TICKET SLIP SCHEIN ZETTEL MANTELSCHEIN ANHÄNGER ANHAENGER BELEG) (ADJECTIVE COAT WET BLUE PAPER BLAU BLAUE BLAUEN NASS NASSEN)
 (FLAGS NDESCBIT READBIT TAKEBIT) (ACTION MD-COAT-CLAIM-F)>

<OBJECT MD-RETURN-CLIPS (IN MD-SORTING-LOFT) (DESC "Rückgabeklammern")
 (SYNONYM CLIP CLIPS KLAMMER KLAMMERN RÜCKGABEKLAMMERN RUECKGABEKLAMMERN RÜCKGABECLIPS) (FLAGS NDESCBIT CONTBIT OPENBIT)
 (CAPACITY 2) (ACTION MD-RETURN-CLIPS-F)>

<OBJECT MD-BELL-MOULD (IN MD-BELL-BENCH) (DESC "Gussform")
 (SYNONYM MOULD MOLD VISE JAWS FORM GUSSFORM SCHRAUBSTOCK) (ADJECTIVE BELL EMPTY)
 (FLAGS NDESCBIT) (ACTION MD-BELL-MOULD-F)>

<OBJECT MD-PRACTICE-BELL (IN MD-BELL-BENCH) (DESC "Übungsglocke")
 (SYNONYM BELL CHIME GLOCKE LAEUTEL GELAEUTEL ÜBUNGSGLOCKE UEBUNGSGLOCKE PROBENGLOCKE) (ADJECTIVE PRACTICE LITTLE BRASS)
 (FLAGS TAKEBIT CONTBIT OPENBIT) (CAPACITY 2) (ACTION MD-PRACTICE-BELL-F)>

<OBJECT MD-FELT-PAD (IN MD-BELL-BENCH) (DESC "Filzstreifen")
 (SYNONYM PAD FELT CRESCENT FILZ STREIFEN HALBMOND FILZHALBMOND FILZSTREIFEN) (ADJECTIVE FELT GREY GRAY)
 (FLAGS TAKEBIT) (ACTION MD-FELT-PAD-F)>

<OBJECT MD-REHEARSAL-HOOK (IN MD-COMMON-LANDING) (DESC "Wandhaken")
 (SYNONYM HOOK HANGER HAKEN WANDHAKEN PROBENHAKEN) (ADJECTIVE LOW BELL)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 10)
 (ACTION MD-REHEARSAL-HOOK-F)>

<OBJECT MD-REHEARSAL-CURTAIN (IN MD-COMMON-LANDING) (DESC "Probenvorhang")
 (SYNONYM CURTAIN CLOTH DRAPE VORHANG TUCH PROBENVORHANG) (FLAGS NDESCBIT) (ACTION MD-REHEARSAL-CURTAIN-F)>

<OBJECT MD-TURN-GATE (IN MD-TURN-ARCH) (DESC "Wendetor")
 (SYNONYM GATE LATCH TOR RIEGEL WENDETOR) (ADJECTIVE TURN LOW)
 (FLAGS NDESCBIT) (ACTION MD-TURN-GATE-F)>

<OBJECT MD-SIGNAL-ARM (IN MD-TURN-ARCH) (DESC "Signalausleger")
 (SYNONYM ARM SIGNAL POST BRACKET AUSLEGER HALTER SIGNALAUSLEGER) (ADJECTIVE SIGNAL IRON)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 2) (ACTION MD-SIGNAL-ARM-F)>

<OBJECT MD-HANDOVER-SLATE (IN MD-HANDOVER-PORCH) (DESC "Übergabetafel")
 (SYNONYM SLATE BOARD TAFEL BRETT ÜBERGABETAFEL UEBERGABETAFEL) (ADJECTIVE HANDOVER CHALK)
 (FLAGS NDESCBIT READBIT) (ACTION MD-HANDOVER-SLATE-F)>

<OBJECT MD-SUPPLY-WELL (IN MD-HANDWHEEL-ARCH) (DESC "eingelassene Luke")
 (SYNONYM HATCH RECESS WELL LUKE AUSSPARUNG SCHACHT KLAPPE GERÄTELUKE GERAETELUKE) (FLAGS NDESCBIT CONTBIT OPENBIT)
 (CAPACITY 20) (ACTION MD-SUPPLY-WELL-F)>

<OBJECT MD-RESCUE-COT (IN MD-SUPPLY-WELL) (DESC "Rettungstrage")
 (SYNONYM COT STRETCHER BED TRAGE LIEGE BETT RETTUNGSTRAGE RETTUNGSBETT) (ADJECTIVE RESCUE CANVAS)
 (FLAGS NDESCBIT VEHBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 16)
 (ACTION MD-RESCUE-COT-F)>

<OBJECT MD-COT-BRAKE (IN MD-RESCUE-COT) (DESC "Fußbremse")
 (SYNONYM BRAKE PEDAL BREMSE FUSSBREMSE FUẞBREMSE FUßBREMSE) (ADJECTIVE FOOT)
 (FLAGS NDESCBIT) (ACTION MD-COT-BRAKE-F)>

<OBJECT MD-DOOR-STEM (IN MD-HANDWHEEL-ARCH) (DESC "Vierkantdorn")
 (SYNONYM STEM SPINDLE SOCKET SHAFT SPINDEL BUCHSE WELLE SCHAFT DORN VIERKANTDORN) (ADJECTIVE SQUARE DOOR QUADRATISCH QUADRATISCHEN)
 (FLAGS NDESCBIT CONTBIT OPENBIT TURNBIT) (CAPACITY 6)
 (ACTION MD-DOOR-STEM-F)>

<OBJECT MD-UNDERBRIDGE-DOOR (IN MD-HANDWHEEL-ARCH) (DESC "Unterbrückentür")
 (SYNONYM DOOR BAR ESCAPE TUR TÜR TUER STANGE FLUCHT DIENSTTÜR DIENSTTUER SPERRBALKEN) (ADJECTIVE UNDERBRIDGE BARRED HEAVY LOW)
 (FLAGS NDESCBIT DOORBIT) (ACTION MD-UNDERBRIDGE-DOOR-F)>

<ROUTINE MD-RESCUE-STRAP-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL "Am Geländer liegt ein orangefarbener Rettungsgurt mit zwei Stahlhaken." CR>)
       (.CONTEXT <RFALSE>)
       (<NOT <EQUAL? ,PRSO ,MD-RESCUE-STRAP>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (<MD-STRAP-TAUT?>
               <TELL "Der Gurt hält den Wagen am Geländer fest. Unter der Tür spannt sich das Netz." CR>)
              (T <TELL "Die beiden Haken haben genau die richtige Weite für die Haltestange am Wagen und das Geländer." CR>)>)
       (<AND <MD-STRAP-TAUT?> <VERB? TAKE UNTIE>>
        <COND (,RESCUED <TELL "Der Gurt bleibt für den Reparaturtrupp an Ort und Stelle." CR>)
              (<ITAKE> <TELL "Du löst die Haken. Sofort schwingt der Wagen wieder übers Wasser." CR>)>
        <RTRUE>)
       (<VERB? TAKE>
        <COND (<EQUAL? <ITAKE> T>
               <TELL "Du nimmst den Gurt. Ein Haken passt um die Haltestange am Wagen. Der andere schlägt gegen das feste Brückengeländer." CR>)>
        <RTRUE>)
       (<VERB? TIE PUT-ON USE MD-FIT> <MD-SECURE-TRAM ,PRSI>)>>

<ROUTINE MD-SECURE-TRAM (TARGET)
 <COND (,RESCUED <TELL "Die Fahrgäste sind in Sicherheit. Den Wagen übernimmt der Reparaturtrupp." CR>)
       (<MD-STRAP-TAUT?> <TELL "Der Gurt hält. Jetzt brauchen die Fahrgäste deine Hilfe beim Aussteigen." CR>)
       (<NOT <HELD? ,MD-RESCUE-STRAP>> <TELL "Der orangefarbene Gurt liegt noch neben dem Geländer." CR>)
       (<NOT .TARGET>
        <TELL "Ein Haken greift um die Haltestange am Wagen. Eine Bö reißt dich fast mit. Für das andere Ende brauchst du einen festen Halt." CR>)
       (<NOT <EQUAL? .TARGET ,RAILS ,TRAM>>
        <TELL "Der Haken rutscht ab. Das andere Ende muss den ganzen Wagen halten." CR>)
       (T <MOVE ,MD-RESCUE-STRAP ,RAILS>
          <FSET ,MD-RESCUE-STRAP ,NDESCBIT>
          <TELL "Du hakst den Gurt am Wagen und am Geländer ein. Er strafft sich. Der Wagen steht still. Die Retter schieben das Netz unter die Tür. Ein Junge im gelben Regenmantel streckt dir die Hand hin. »Einer nach dem anderen!«, ruft die Chefin." CR>)>>

<ROUTINE TRAM-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (,RESCUED <TELL "Der leere Wagen hängt noch am Brückenrand." CR>)
              (<MD-STRAP-TAUT?> <TELL "Der Gurt hält den Wagen ruhig. Ein Junge in Gelb wartet mit ausgestreckter Hand über dem Netz." CR>)
              (T <TELL "Die Straßenbahn schwingt übers Wasser. Das Netz verfehlt die Tür. »Der Wagen muss stillstehen!«, ruft die Chefin." CR>)>
        <CRLF> <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<NOT <EQUAL? ,PRSO ,TRAM>> <RFALSE>)
       (<EQUAL? ,HERE ,MD-HANDOVER-PORCH ,MD-HANDWHEEL-ARCH> <MD-TRAM-BELOW>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (,RESCUED <MSG-TRAM-EXAMINE-RESCUED>)
              (T <MSG-TRAM-EXAMINE>)>)
       (<VERB? LISTEN>
        <COND (,RESCUED <MSG-TRAM-LISTEN-RESCUED>)
              (T <MSG-TRAM-LISTEN>)>)
       (<VERB? PUSH> <MSG-TRAM-PUSH>)
       (<VERB? RPG-ATTACK> <MSG-TRAM-ATTACK>)
       (<OR <AND <VERB? TIE> <NOT ,PRSI>>
            <AND <VERB? TIE USE> <EQUAL? ,PRSI ,MD-RESCUE-STRAP ,RAILS>>>
        <MD-SECURE-TRAM ,TRAM>)
       (<VERB? TAKE CLIMB-ON CLIMB-FOO THROUGH USE>
        <COND (,RESCUED <MSG-TRAM-RESCUE-RESCUED>)
              (T <MSG-TRAM-TRY-RESCUE>)>)
       (<AND <VERB? UNTIE> <MD-STRAP-TAUT?>> <PERFORM ,V?UNTIE ,MD-RESCUE-STRAP> <RTRUE>)
       (<VERB? RPG-RESCUE PULL MOVE RAISE LOWER>
        <COND (,RESCUED <MSG-TRAM-RESCUE-RESCUED>)
              (<MD-STRAP-TAUT?>
               <SETG RESCUED T>
               <MOVE ,MD-YELLOW-BOY ,MD-HANDOVER-PORCH>
               <SCORE-UPD 5>
               <MSG-TRAM-RESCUED-NOW>)
              (T <TELL "Die Straßenbahn schwingt zu wild. Ohne festen Halt würde sie dich mitreißen." CR>)>
        <RTRUE>)>>

<ROUTINE RAILS-F ()
 <COND (<VERB? EXAMINE> <MSG-RAILS-EXAMINE>)
       (<AND <EQUAL? ,PRSO ,RAILS> <VERB? KNOCK>>
        <COND (<MD-BRIDGE-CALL-AVAILABLE?>
               <SETG MD-BRIDGE-CALL 2>
               <TELL "Du klopfst zweimal an die Schiene. Der Junge unten klopft zweimal an den Schienenpfosten, lässt dann seine Foliendecke lange genug los, um zu winken. Diesmal kannst du ihn lächeln sehen" ,PERIOD>)
              (T <TELL "Der Stahl tönt einmal und der Wind trägt es davon" ,PERIOD>)>)
       (<VERB? LEAP> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)
       (<VERB? CLIMB-ON CLIMB-FOO CLIMB-UP> <MSG-RAILS-CLIMB-ON>)
       (<VERB? TAKE PULL MOVE PUSH RAISE> <MSG-RAILS-TAKE>)
       (<VERB? RUB> <MSG-RAILS-RUB>)
       (<VERB? RPG-ATTACK> <MSG-RAILS-ATTACK>)>>

<ROUTINE CABLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,CABLE>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,RESCUED <MSG-CABLE-EXAMINE-RESCUED>)
              (T <MSG-CABLE-EXAMINE>)>)
       (<VERB? LISTEN> <MSG-CABLE-LISTEN>)
       (<VERB? RUB> <MSG-CABLE-RUB>)
       (<VERB? RPG-ATTACK> <MSG-CABLE-ATTACK>)
       (<VERB? TAKE CLIMB-ON CLIMB-FOO CLIMB-UP>
        <COND (,RESCUED <MSG-CABLE-TAKE-RESCUED>)
              (T <MSG-CABLE-TRY-RESCUE>)>)
       (<VERB? PULL MOVE RAISE RPG-RESCUE>
        <COND (,RESCUED <MSG-CABLE-TAKE-RESCUED>)
              (T <PERFORM ,V?RPG-RESCUE ,TRAM>)>
        <RTRUE>)>>

<ROUTINE MD-AIM-LAMP ()
 <COND (,MD-LAMP-AIMED
        <TELL "Der Lichtfleck liegt schon auf der Wand." CR>
        <COND (<NOT ,DISABLED> <TELL "Die Drohne starrt noch immer auf die Wand. Der Hebel ist frei." CR>)>)
       (T <SETG MD-LAMP-AIMED T>
          <TELL "Du schwenkst den Lichtkegel zur Wand." CR>
          <COND (<NOT ,DISABLED>
                 <TELL "Das rote Auge folgt dem Licht. Die Drohne dreht dir den Rücken zu. Der Hebel ist frei." CR>)>)>
 <CRLF> <RTRUE>>

<ROUTINE MD-INSPECTION-LAMP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-INSPECTION-LAMP>> <RFALSE>)
       (<VERB? LAMP-OFF> <TELL "Die Lampe hängt direkt am Notstrom. Ihr Kopf sitzt auf einem beweglichen Gelenk." CR>)
       (<VERB? EXAMINE LOOK-BEHIND LAMP-ON>
        <COND (,MD-LAMP-AIMED
               <TELL "Der Lichtfleck steht auf der gegenüberliegenden Wand, weit weg vom Hebel." CR>)
              (,DISABLED <TELL "Die Lampe wirft einen hellen Fleck an die Wand." CR>)
              (T <TELL "Der Lichtkegel streift den Hebel. Bei jedem Zittern der Lampe zuckt das rote Auge mit. Das Gelenk reicht bis zur gegenüberliegenden Wand." CR>)>)
       (<AND <VERB? MOVE PUSH TURN PULL> <NOT ,PRSI> ,MD-LAMP-AIMED>
        <SETG MD-LAMP-AIMED <>>
        <TELL "Du schwenkst die Lampe zum Hebel zurück." CR>
        <COND (<NOT ,DISABLED> <TELL "Die Drohne kehrt an ihren Posten zurück." CR>)>
        <CRLF> <RTRUE>)
       (<VERB? MOVE PUSH TURN PULL MD-AIM MD-DISTRACT USE>
        <COND (<OR <NOT ,PRSI> <EQUAL? ,PRSI ,DRONE>> <MD-AIM-LAMP>)
              (T <TELL "Das Gelenk reicht von der Tür bis zur gegenüberliegenden Wand." CR>)>
        <RTRUE>)
       (<VERB? TAKE>
        <TELL "Der Fuß sitzt fest. Der Lampenkopf lässt sich schwenken." CR>
        <COND (<NOT ,DISABLED> <TELL "Die Drohne folgt dem Licht." CR>)>
        <CRLF> <RTRUE>)>>

<ROUTINE CONSOLE-F ("AUX" DISTRACTED)
 <COND (<NOT <EQUAL? ,PRSO ,CONSOLE>> <RFALSE>)
       (<VERB? EXAMINE OPEN LOOK-INSIDE SEARCH READ>
        <MSG-CONSOLE-EXAMINE>
        <COND (<MD-DRONE-WATCHING-WALL?>
               <TELL "Die Drohne schaut zur Wand. Der Hebel ist frei." CR>)
              (<NOT ,DISABLED> <MSG-CONSOLE-EXAMINE-NOT-DISABLED> <CRLF>)
              (T <RTRUE>)>)
       (<VERB? RUB LISTEN> <MSG-CONSOLE-RUB>)
       (<VERB? TAKE> <MSG-CONSOLE-TAKE>)
       (<VERB? RPG-ATTACK> <MSG-CONSOLE-ATTACK>)
       (<VERB? RPG-DISABLE PULL MOVE PUSH TURN USE LAMP-ON>
        <COND (,MD-CLEAR
               <MD-CITY-ENDING>
               <MSG-CONSOLE-WIN>
               <FINISH>)
              (,MD-RELAY
               <TELL "Die Anzeigen leuchten auf." CR>
               <MSG-CONSOLE-EXAMINE>)
              (<OR ,DISABLED <SET DISTRACTED <MD-DRONE-WATCHING-WALL?>>>
               <COND (.DISTRACTED
                      <TELL "Während die Drohne zur Wand schaut, erreichst du den Hebel." CR>)>
               <SETG DISABLED T>
               <SETG MD-RELAY T>
               <SCORE-UPD 5>
               <TELL "Die Konsole erwacht. Klinik und Markt blinken rot. Im Westen ist der Weg über die Brücke zum Fähranleger jetzt frei." CR>
               <RTRUE>)
              (T <TELL "Die Drohne drängt dich durch die Westtür zurück auf die Brücke. Dabei folgt ihr Auge kurz dem Licht der Prüflampe." CR>
                 <WALK-TO-BRIDGE>)>
        <RTRUE>)>>

<ROUTINE KIT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,SUPPLIES>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,BOOSTED <MSG-KIT-EXAMINE-BOOSTED>)
              (T <MSG-KIT-EXAMINE>)>)
       (<VERB? OPEN LOOK-INSIDE SEARCH>
        <COND (,BOOSTED <MSG-KIT-EXAMINE-BOOSTED>)
              (T <MSG-KIT-OPEN>)>)
       (<VERB? TAKE> <MSG-KIT-TAKE>)
       (<VERB? RPG-ATTACK> <MSG-KIT-ATTACK>)
       (<VERB? RPG-POWER USE>
        <COND (,BOOSTED <MSG-KIT-POWER-BOOSTED>)
              (T <SETG BOOSTED T>
                 <SCORE-UPD 3>
                 <TELL "Du öffnest die Ausrüstung und drückst das Pflaster an deine Rippen. Das Stechen lässt nach und deine Hände hören auf zu zittern." CR>)>
        <RTRUE>)>>

<ROUTINE RAIN-F ()
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? ,HERE ,BRIDGE> <MSG-RAIN-BRIDGE>)
              (T <MSG-RAIN-EXAMINE>)>)
       (<VERB? LISTEN> <MSG-RAIN-LISTEN>)
       (<VERB? SMELL> <MSG-RAIN-SMELL>)
       (<VERB? TAKE RUB> <MSG-RAIN-TAKE>)>>

<ROUTINE CITY-F ()
 <COND (<VERB? EXAMINE> <MSG-CITY-EXAMINE>)
       (<VERB? LISTEN> <MSG-CITY-LISTEN>)>>

<ROUTINE RIVER-F ()
 <COND (<VERB? EXAMINE> <MSG-RIVER-EXAMINE>)
       (<VERB? SWIM LEAP THROUGH> <MSG-RIVER-SWIM>)
       (<VERB? DRINK> <MSG-RIVER-DRINK>)
       (<VERB? LISTEN> <MSG-RIVER-LISTEN>)>>

<ROUTINE BRIDGE-SPAN-F ()
 <COND (<AND <EQUAL? ,HERE ,BRIDGE> <VERB? LOOK-UNDER>>
        <COND (,RESCUED
               <TELL "Die Treppe der Mannschaft führt seitlich der Brücke hinunter. Darunter hat jemand Folie unter die letzte Sprosse gelegt, damit sie nicht davonfliegt." CR>)
              (T <TELL "Du siehst das Netz der Mannschaft unter dem schwingenden Wagen. Bleib bei den Schienen, bis die Passagiere frei sind." CR>)>)
       (<VERB? EXAMINE>
        <COND (<EQUAL? ,HERE ,BRIDGE> <MSG-BRIDGE-SPAN-BRIDGE>)
              (T <MSG-BRIDGE-SPAN-EXAMINE>)>)
       (<VERB? THROUGH CLIMB-ON WALK-TO>
        <COND (<EQUAL? ,HERE ,RELAY> <WALK-TO-BRIDGE>)
              (T <MSG-BRIDGE-SPAN-THROUGH>)>
        <RTRUE>)
       (<VERB? LEAP> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)>>

<ROUTINE MD-TRAM-BELOW ()
 <COND (<VERB? LISTEN>
        <TELL "Über dir tickt ein Rad. Durch den Stahl hörst du, wie ein leerer Sitz zurückklappt." CR>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "Das Brückendeck liegt zwischen dir und der Straßenbahn. Das letzte Geräusch von ihrem Kabel dringt durch den Stahl, nicht durch eine Öffnung, durch die du klettern könntest." CR>)
       (<VERB? RPG-RESCUE> <MSG-TRAM-RESCUE-RESCUED>)
       (T <TELL "Die Straßenbahn hängt außer Reichweite über dir. Du würdest nur das Brückendeck treffen." CR>)>>

<ROUTINE STATION-F ()
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? ,HERE ,RELAY> <MSG-STATION-INSIDE>)
              (T <MSG-STATION-EXAMINE>)>)
       (<VERB? THROUGH WALK-TO>
        <COND (<EQUAL? ,HERE ,RELAY> <MSG-STATION-ALREADY-INSIDE>) (T <WALK-TO-RELAY>)>
        <RTRUE>)
       (<VERB? LISTEN> <MSG-STATION-LISTEN>)>>

<ROUTINE STATION-DOOR-F ()
 <COND (<VERB? EXAMINE> <MSG-STATION-DOOR-EXAMINE>)
       (<VERB? CLOSE LOCK> <MSG-STATION-DOOR-CLOSE>)
       (<VERB? OPEN> <MSG-STATION-DOOR-OPEN>)
       (<VERB? KNOCK> <MSG-STATION-DOOR-KNOCK>)
       (<VERB? THROUGH>
        <COND (<EQUAL? ,HERE ,RELAY> <WALK-TO-BRIDGE>) (T <WALK-TO-RELAY>)>
        <RTRUE>)>>

<ROUTINE MD-FERRY-BOAT-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (,MD-FERRY <TELL "Nur die nassen Fußspuren der Matrosin sind noch zu sehen." CR>)
              (<NOT ,MD-PLATFORM>
               <TELL "Die Fähre schwimmt, doch die Plattform ist abgesackt. Unter dem Anleger dröhnt eine Pumpe." CR>)
              (,MD-LINE <TELL "Die Fähre liegt fest an der Plattform. Die Matrosin wartet auf deine Hand." CR>)
              (T <TELL "Die Fähre ist auf gleicher Höhe, treibt aber an der losen Leine ab." CR>)>)>>

<ROUTINE MD-FERRY-PLATFORM-F ()
 <COND (<VERB? WALK-TO THROUGH> <TELL "Du stehst schon am Anleger. Im Süden führt die Treppe unter die Plattform." CR>)
       (<VERB? EXAMINE TOUCH>
        <COND (,MD-PLATFORM <TELL "Die Plattform steht auf Höhe des Anlegers." CR>)
              (T <TELL "Wasser bedeckt die Plattform. Unter dem Anleger staut es sich am Pumpentor." CR>)>)>>

<ROUTINE MD-CATCH-FERRY-LINE ()
 <COND (,MD-LINE <TELL "Der Haken hält die Fähre bereits fest." CR>)
       (<NOT <HELD? ,MD-FERRY-HOOK>>
        <TELL "Jedes Mal, wenn du nach der Öse greifst, taucht sie unter. Ein langer Haken könnte sie fassen." CR>)
       (T <MOVE ,MD-FERRY-HOOK ,MD-FERRY-LINE>
          <SETG MD-LINE T>
          <SCORE-UPD 3>
          <COND (,MD-PLATFORM
                 <TELL "Du fängst die Öse mit dem Haken ein. Die Fähre gleitet an den Steg. Die Matrosin streckt dir die Hand hin." CR>)
                (T <TELL "Du erwischst die Öse mit dem Haken. Die Fähre liegt jetzt ruhig, aber die Plattform ist noch zu tief." CR>)>)>>

<ROUTINE MD-FERRY-LINE-F ()
 <COND (<AND <VERB? PUT PUT-ON TIE USE MD-SNAG>
             <OR <AND <EQUAL? ,PRSO ,MD-FERRY-HOOK> <EQUAL? ,PRSI ,MD-FERRY-LINE>>
                 <AND <EQUAL? ,PRSO ,MD-FERRY-LINE> <EQUAL? ,PRSI <> ,MD-FERRY-HOOK>>>>
        <MD-CATCH-FERRY-LINE>)
       (<AND <VERB? EXAMINE PULL MOVE> <EQUAL? ,PRSO ,MD-FERRY-LINE>>
        <COND (,MD-LINE <TELL "Die Leine ist straff. Ihre eiserne Öse sitzt fest im Haken." CR>)
              (<VERB? EXAMINE>
               <TELL "Am losen Ende sitzt eine eiserne Öse. Sie hüpft über die Planken, wenn die Fähre abtreibt." CR>)
              (T <TELL "Die nasse Leine gleitet dir durch die Finger. Die Öse schnellt außer Reichweite." CR>)>)>>

<ROUTINE MD-FERRY-HOOK-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-FERRY-HOOK>> <RFALSE>)
       (<AND <VERB? TAKE UNTIE> <IN? ,MD-FERRY-HOOK ,MD-FERRY-LINE>>
        <TELL "Der Haken muss in der Öse bleiben, solange die Fähre hier liegt." CR>)
       (<VERB? TAKE>
        <COND (<EQUAL? <ITAKE> T>
               <TELL "Du nimmst den langen Fährhaken. Seine gebogene Spitze passt durch die Öse der Fährleine." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "Die schmale Spitze ist dafür gemacht, eine Öse aus dem Wasser zu fischen." CR>)
       (<AND <VERB? TIE USE> <NOT ,PRSI> <EQUAL? ,HERE ,MD-FERRY-LANDING>>
        <MD-CATCH-FERRY-LINE>)>>

<ROUTINE MD-CLINIC-LEVER-F ()
 <MD-SEND-CREW 1>>

<ROUTINE MD-MARKET-LEVER-F ()
 <MD-SEND-CREW 2>>

<ROUTINE MD-SEND-CREW (ROUTE)
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? .ROUTE 1> <TELL "Auf dem Schild steht »Klinik – Rampe«.">)
              (T <TELL "Auf dem Schild steht »Markt – Durchgang«.">)>
        <COND (<EQUAL? .ROUTE ,MD-CREW> <TELL " Der Hebel steht unten. Inez hat den Ruf beantwortet." CR>)
              (,MD-CREW <TELL " Der Hebel steht oben. Das Team ist schon im anderen Bezirk." CR>)
              (T <TELL " Der Hebel steht oben. Für beide Einsätze gibt es nur ein Team." CR>)>)
       (<VERB? PULL PUSH MOVE TURN USE>
        <COND (,MD-CREW
               <TELL "Die Retter sind schon unterwegs zum Einsatz ">
               <COND (<EQUAL? ,MD-CREW 1> <TELL "in der Klinik">)
                     (T <TELL "auf dem Markt">)>
               <TELL ". Im Kaiverzeichnis südlich von hier steht, wer dort Hilfe braucht." CR>)
              (<NOT ,MD-FERRY>
               <TELL "Der Hebel bewegt sich, aber niemand antwortet. Durch das Ostfenster siehst du die Matrosin auf der Fähre." CR>)
              (T
               <MD-DISPATCH-CREW .ROUTE>
               <COND (<EQUAL? .ROUTE 1> <TELL "Inez meldet sich vom Kai. »Klinik. Wir übernehmen die Rampe.">)
                     (T <TELL "Inez meldet sich vom Kai. »Markt. Wir räumen den Gang unter den Ständen frei.">)>
               <TELL " Meine Notizen stehen im Kaiverzeichnis unter dem Schutzdach im Süden.«" CR>)>)>>

<ROUTINE MD-MANIFEST-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,MD-FERRY> <TELL "Die Unterschrift der Matrosin fehlt. Ihre Fähre liegt noch am Anleger." CR>)
              (<NOT ,MD-CREW> <TELL "Inez hat unterschrieben. Neben ihrem Namen sind zwei Einsätze offen. Darüber ist das Signalhaus im Norden eingezeichnet." CR>)
              (T <COND (<NOT ,MD-MANIFEST-READ> <SCORE-UPD 1>)>
                 <SETG MD-MANIFEST-READ T>
                 <TELL "Inez hat zwei Namen eingetragen. Mara wartet mit den Patienten am Wagen auf der Isolierstation. Tomas sucht einen Weg von den hohen Marktständen übers Wasser. Beide Wege beginnen am Triagepunkt im Osten." CR>)>)>>

<ROUTINE MD-INCIDENT-BOARD-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "Rettungsteam – ">
        <COND (<EQUAL? ,MD-CREW 1> <TELL "Klinik">)
              (<EQUAL? ,MD-CREW 2> <TELL "Markt">)
              (T <TELL "wartet auf ein Signal">)>
        <COND (<AND ,MD-CREW <L? ,MD-CREW-PHASE 3>>
               <TELL " (unterwegs)">)>
        <TELL "." CR "Klinik – ">
        <COND (,MD-CLINIC-REPORT <TELL "Entwarnung bestätigt">)
              (,MD-CLINIC <TELL "Station geräumt, Meldung im Krankenwagenhof fehlt">)
              (,MD-RAMP <TELL "Rampe oben, Patienten warten auf der Station">)
              (T <TELL "Rampe im Krankenwagenhof abgesackt">)>
        <TELL "." CR "Markt – ">
        <COND (,MD-MARKET-REPORT <TELL "Entwarnung bestätigt">)
              (,MD-MARKET <TELL "Halle geräumt, Meldung vom Dach fehlt">)
              (,MD-BENCH <TELL "Bank steht fest, Händler warten">)
              (T <TELL "Händler auf den Ständen eingeschlossen">)>
        <TELL "." CR>
        <COND (,MD-ROOFS <TELL "Die Treppe zur Höhenstation ist frei." CR>)>)>>

<ROUTINE MD-INTERCOM-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Rufknopf unter dem Lautsprecher verbindet den Hof mit der Höhenstation und dem Rampenteam." CR>)
       (<VERB? LISTEN>
        <COND (,MD-CLINIC-REPORT <TELL "Die Höhenstation bestätigt die Entwarnung für die Klinik." CR>)
              (,MD-CLINIC <TELL "Die Höhenstation fragt immer wieder, ob die Station leer ist." CR>)
              (T <TELL "Zwischen den Störgeräuschen hörst du Mara und das Rampenteam." CR>)>)
       (<VERB? USE PUSH TALK RPG-POWER MD-REPORT>
        <COND (<AND ,MD-CLINIC ,MD-RAMP <NOT ,MD-CLINIC-REPORT>>
               <SETG MD-CLINIC-REPORT T>
               <SCORE-UPD 1>
               <TELL "Du meldest Entwarnung für die Klinik. Die Höhenstation bestätigt und fragt nach der isolierten Verbindung aus dem Regal auf der Station. Der Verstärker braucht sie." CR>
               <MD-CHECK-ROOFS>)
              (,MD-CLINIC-REPORT <TELL "Die Meldung ist schon durch. Mara hält den Kanal für den Markt frei." CR>)
              (<VERB? MD-REPORT> <TELL "»Wie viele sind noch auf der Station?«, fragt die Leitstelle." CR>)
              (,MD-RAMP <TELL "»Die Rampe steht. Die Patienten warten im Norden.«" CR>)
              (<AND <EQUAL? ,MD-CREW 1> <G=? ,MD-CREW-PHASE 3>>
               <SETG MD-RAMP T>
               <SCORE-UPD 3>
               <TELL "Inez antwortet. »Wir übernehmen die Rampe. Hilf Mara mit dem Wagen.«" CR>)
              (<EQUAL? ,MD-CREW 1>
               <TELL "Schritte nähern sich dem Mikrofon. »Wir sind gleich bei der Rampe.«" CR>)
              (T <TELL "»Niemand an der Rampe. Die Handpumpe steht im Hof.«" CR>)>)>>

<ROUTINE MD-HAND-PUMP-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-RAMP <TELL "Der Kolben steht oben. Die Rampe liegt waagerecht." CR>)
              (T <TELL "Die Rampe hängt eine Radbreite zu tief. Unter ihr führt eine Leitung zum Kolben der Handpumpe." CR>)>)
       (<VERB? TURN USE MOVE PULL PUSH RAISE PUMP>
        <COND (,MD-RAMP <TELL "Die Rampe ist schon oben und hält." CR>)
              (T <SETG MD-RAMP T>
                 <SCORE-UPD 3>
                 <TELL "Du pumpst, bis die Rampe einrastet. Jetzt kann der Wagen von der Station im Norden hinunterrollen." CR>)>)>>

<ROUTINE MD-WARD-TROLLEY-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-TROLLEY <TELL "Die Bremse hält das Rad fest." CR>)
              (T <TELL "Der Wagen rutscht über den nassen Boden. Über dem Rad sitzt eine kleine Bremse." CR>)>)
       (<VERB? PUSH MOVE TURN USE TIE LOCK>
        <COND (,MD-TROLLEY <TELL "Die Bremse ist bereits angezogen." CR>)
              (T <SETG MD-TROLLEY T>
                 <SCORE-UPD 3>
                 <TELL "Du drückst die Bremse ans Rad. Der Wagen steht fest. Mara nickt den Patienten zu." CR>)>)>>

<ROUTINE MD-INSULATED-LINK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Zwei Messingkontakte ragen aus der Isolierung. Auf der Hülle steht »Verstärkergalerie«." CR>)
       (<VERB? MD-FIT USE> <MD-FIT-PART>)
       (<VERB? TAKE>
        <COND (,MD-LINK <TELL "Die Halterung hält die Verbindung fest." CR>)
              (<EQUAL? <ITAKE> T>
               <TELL "Du nimmst die isolierte Verbindung. Die Messingkontakte sind für den Verstärker der Höhenstation bestimmt." CR>)>
        <RTRUE>)>>

<ROUTINE MD-LOAD-BOARD-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,MD-LOAD> <SCORE-UPD 3>)>
        <SETG MD-LOAD T>
        <TELL "Eine Kreidezeichnung zeigt die Bank quer zum Gang. Mit einem Ende unter dem Stand und dem anderen an der Wand wird sie zur festen Stufe." CR>)>>

<ROUTINE MD-RESCUE-BENCH-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-BENCH <TELL "Ein Ende sitzt unter dem Stand, das andere fest an der Wand." CR>)
              (T <TELL "Die breiten Füße rutschen auf den Fliesen. Unter dem Stand ist eine passende Lücke." CR>)>)
       (<VERB? MOVE PUSH PULL TURN USE>
        <COND (,MD-BENCH <TELL "Die Bank sitzt schon fest." CR>)
              (T <SETG MD-BENCH T>
                 <SCORE-UPD 2>
                 <TELL "Du schiebst die Bank unter den Stand, bis sie sich an der Wand verkeilt. Jetzt kommen die Händler über das Wasser." CR>)>)>>

<ROUTINE MD-BUFFER-CELL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Der Zeiger steht auf voll. Die Kontakte sind für die Buchse in der Akkumulatorhalle bestimmt." CR>)
       (<VERB? MD-FIT USE> <MD-FIT-PART>)
       (<VERB? TAKE>
        <COND (,MD-BUFFER <TELL "Die Buchse hält die Zelle fest." CR>)
              (<EQUAL? <ITAKE> T>
               <TELL "Du nimmst die geladene Pufferzelle. Auf der Rückseite steht »Akkumulatorhalle«." CR>)>
        <RTRUE>)>>

<ROUTINE MD-ROOF-BEACON-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-MARKET-REPORT <TELL "Die Lampe blinkt zur Höhenstation hinüber." CR>)
              (T <TELL "Die dunkle Lampe ist auf die Höhenstation gerichtet. An ihrer Seite sitzt ein Schalter." CR>)>)
       (<VERB? MOVE PULL PUSH TURN USE MD-REPORT>
        <COND (,MD-MARKET-REPORT <TELL "Die Bake gibt schon Entwarnung." CR>)
              (<NOT ,MD-MARKET> <TELL "Tomas ruft aus der Halle. »Hier unten warten noch Leute!«" CR>)
              (T <SETG MD-MARKET-REPORT T>
                 <SCORE-UPD 1>
                 <TELL "Die Bake blinkt. Die Höhenstation bestätigt die Entwarnung für den Markt. Oben braucht man noch die Pufferzelle vom Dach." CR>
                 <MD-CHECK-ROOFS>)>)>>

<ROUTINE MD-CIRCUIT-LEDGER-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,MD-LEDGER> <SCORE-UPD 1>)>
        <SETG MD-LEDGER T>
        <TELL "Zwei Stromkreise versorgen das Weichenhorn. Die Verbindung aus der Klinik passt in den Verstärkerhalter im Norden. Die Zelle vom Markt gehört in die Buchse der Akkumulatorhalle dahinter." CR>
        <COND (<AND <NOT ,MD-LINK> <NOT <HELD? ,MD-INSULATED-LINK>>>
               <TELL "Letzter Standort der Verbindung – " D <LOC ,MD-INSULATED-LINK> "." CR>)>
        <COND (<AND <NOT ,MD-BUFFER> <NOT <HELD? ,MD-BUFFER-CELL>>>
               <TELL "Letzter Standort der Zelle – " D <LOC ,MD-BUFFER-CELL> "." CR>)>
        <RTRUE>)>>

<ROUTINE MD-BOOSTER-MOUNT-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,MD-BOOSTER-MOUNT>>
        <COND (<EQUAL? ,PRSO ,MD-BUFFER-CELL> <TELL "Die Zelle gehört in die Ladebuchse der Akkumulatorhalle im Norden." CR>)
              (<NOT <EQUAL? ,PRSO ,MD-INSULATED-LINK>> <TELL "Zwischen die beiden Kontakte passt nur die isolierte Verbindung aus der Klinik." CR>)
              (,MD-LINK <TELL "Die Verbindung sitzt schon fest." CR>)
              (<NOT ,MD-LEDGER> <TELL "Auf den Stufen im Süden liegt das Schaltungsbuch. Ohne den Schaltplan riskierst du einen Kurzschluss." CR>)
              (T <SETG MD-LINK T>
                 <SCORE-UPD 3>
                 <MOVE ,MD-INSULATED-LINK ,MD-BOOSTER-MOUNT>
                 <TELL "Die Verbindung rastet ein. Ein heller Ring leuchtet auf. Im Norden summt die Akkumulatorhalle." CR>)>)
       (<AND <VERB? USE> <EQUAL? ,PRSO ,MD-BOOSTER-MOUNT> <HELD? ,MD-INSULATED-LINK>>
        <PERFORM ,V?PUT ,MD-INSULATED-LINK ,MD-BOOSTER-MOUNT> <RTRUE>)
       (<AND <VERB? EXAMINE USE> <EQUAL? ,PRSO ,MD-BOOSTER-MOUNT>>
        <COND (,MD-LINK <TELL "Die Verbindung sitzt fest. Der Verstärker läuft." CR>)
              (T <TELL "Die beiden blanken Kontakte liegen genau so weit auseinander wie die Enden der isolierten Verbindung." CR>)>)>>

<ROUTINE MD-BUFFER-SOCKET-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,MD-BUFFER-SOCKET>>
        <COND (<EQUAL? ,PRSO ,MD-INSULATED-LINK> <TELL "Die Verbindung gehört in den Verstärkerhalter im Süden." CR>)
              (<NOT <EQUAL? ,PRSO ,MD-BUFFER-CELL>> <TELL "Die Fassung ist für die Pufferzelle vom Marktdach gebaut." CR>)
              (,MD-BUFFER <TELL "Die Pufferzelle sitzt schon fest." CR>)
              (<NOT ,MD-LEDGER> <TELL "Das Schaltungsbuch auf den Höhenstufen zeigt, wie die beiden Stromkreise zusammengehören." CR>)
              (T <SETG MD-BUFFER T>
                 <SCORE-UPD 3>
                 <MOVE ,MD-BUFFER-CELL ,MD-BUFFER-SOCKET>
                 <TELL "Die Zelle gleitet in die Buchse. Der Zeiger schlägt aus." CR>
                 <COND (,MD-LINK <TELL "Vom Aussichtspunkt im Norden dringt eine Stimme durch das Rauschen des Weichenhorns." CR>)>
                 <RTRUE>)>)
       (<AND <VERB? USE> <EQUAL? ,PRSO ,MD-BUFFER-SOCKET> <HELD? ,MD-BUFFER-CELL>>
        <PERFORM ,V?PUT ,MD-BUFFER-CELL ,MD-BUFFER-SOCKET> <RTRUE>)
       (<AND <VERB? EXAMINE USE> <EQUAL? ,PRSO ,MD-BUFFER-SOCKET>>
        <COND (,MD-BUFFER <TELL "Die Zelle sitzt fest in der Buchse." CR>)
              (T <TELL "Das unruhige Licht fällt auf die Umrisse einer Pufferzelle." CR>)>)>>

<ROUTINE MD-CROSSOVER-HORN-F ()
 <COND (<VERB? LISTEN EXAMINE USE>
        <COND (,MD-HORN <TELL "Die beiden kurzen Töne wiederholen sich. Beide Teams sind in Sicherheit." CR>)
              (<NOT <AND ,MD-LINK ,MD-BUFFER>>
               <TELL "Du hörst nur Wind und ein dünnes Pfeifen. Das Horn braucht Strom vom Verstärker und vom Akkumulator." CR>)
              (T <SETG MD-HORN T>
                 <SCORE-UPD 3>
                 <COND (<EQUAL? ,MD-CREW 1>
                        <TELL "Mara meldet sich über Inez’ Funkgerät. »Klinik geräumt. Tomas?« Vom Markt kommt die Antwort. Beide Dächer sind bereit." CR>)
                       (T <TELL "Tomas meldet sich über Inez’ Funkgerät. »Markt geräumt. Mara, hörst du mich?« Dann antwortet die Klinik. Beide Dächer sind bereit." CR>)>
                 <TELL "Zwei kurze Töne. Im Umspannhaus im Norden klickt die Sperre der Trommel." CR>)>)>>

<ROUTINE MD-TRANSFER-DRUM-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-TRANSFER <TELL "Die Nadel steht ruhig. Die Trommel ist eingerastet." CR>)
              (,MD-HORN <TELL "Die Sperre ist frei. Am Rand der Trommel sind tiefe Griffmulden." CR>)
              (T <TELL "Die Trommel ist gesperrt. Neben der Sperre sind zwei kurze Töne eingezeichnet." CR>)>)
       (<VERB? TURN MOVE PULL PUSH USE>
        <COND (,MD-TRANSFER <TELL "Die Hauptleitung ist schon stabil." CR>)
              (<NOT ,MD-HORN> <TELL "Die Sperre sitzt fest. Das Signal muss vom Weichenhorn im Süden kommen." CR>)
              (T <SETG MD-TRANSFER T>
                 <SCORE-UPD 3>
                 <TELL "Die Trommel rastet ein. Die Leitung hält. Im Leitungsgang im Osten leuchtet über dem Prüfriegel ein grünes Licht." CR>)>)>>

<ROUTINE MD-INSPECTION-LATCH-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-LATCH <TELL "Der Riegel ist oben. Der Weg nach Osten ist frei." CR>)
              (,MD-TRANSFER <TELL "Der Stift ist zurückgezogen. Der Riegel hebt sich leicht unter deinen Fingern." CR>)
              (T <TELL "Ein Stahlstift blockiert den Riegel. Ein rotes Licht warnt vor der ungeprüften Leitung." CR>)>)
       (<VERB? OPEN MOVE PUSH PULL USE RAISE TURN>
        <COND (,MD-LATCH <TELL "Der Weg ist schon frei." CR>)
              (<NOT ,MD-TRANSFER> <TELL "Der Stift sitzt fest. Im Umspannhaus im Westen steht die Prüftrommel für die Leitung." CR>)
              (T <SETG MD-LATCH T>
                 <SCORE-UPD 3>
                 <TELL "Der Riegel gleitet nach oben. Im Osten ist der Weg zur Versorgungsebene frei." CR>)>)>>

<ROUTINE MD-FEEDER-HANDSET-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,MD-CLEAR <TELL "Die Leitstelle hat die Treppe zum Relais freigegeben." CR>)
              (T <TELL "Im Hörer knistert eine Stimme. »Hier Leitstelle. Wir brauchen noch deine Meldung zur Hauptleitung, bevor wir die Treppe öffnen.«" CR>)>)
       (<VERB? USE TALK PUSH TAKE TELL MD-REPORT>
        <COND (,MD-CLEAR <TELL "Die Treppe führt jetzt hinunter zur Relaiskonsole." CR>)
              (T <SETG MD-CLEAR T>
                 <SCORE-UPD 3>
                 <TELL "»Beide Bezirke sicher, Hauptleitung stabil«, meldest du. Die Treppe hinunter zur Relaisstation öffnet sich. Unten leuchtet der Hebel an der Konsole auf." CR>)>)>>

<ROUTINE MD-INSPECTION-BENCH-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-INSPECTION-BENCH> <VERB? PUT PUT-ON>>
        <COND (<AND <EQUAL? ,PRSO ,MD-CHALK-TUBE> <HELD? ,PRSO>>
               <MOVE ,PRSO ,PRSI>
               <TELL "Du legst das Kreiderohr mit der flachen Seite auf die Bank. Der nächste Prüfer muss nicht über den Balken hinauslehnen, um danach zu suchen." CR>)
              (<EQUAL? ,PRSO ,MD-CHALK-TUBE>
               <TELL "Nimm das Rohr auf, bevor du versuchst, es hier hinzulegen." CR>)
              (T <RFALSE>)>)
       (<AND <EQUAL? ,PRSO ,MD-INSPECTION-BENCH> <VERB? EXAMINE SEARCH>>
        <TELL "Die Bank ist eben genug für ein offenes Kreiderohr. Eine ältere weiße Linie beginnt am Ende und verläuft entlang des Balkens." CR>)>>

<ROUTINE MD-X-BOLLARD-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BOLLARD>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Eine Bronzekappe schützt einen alten Holzpfosten mit einer hohlen Seite." CR>)
       (<VERB? PUSH> <TELL "Die Kappe bewegt sich nicht; die Fähre versucht es die ganze Nacht." CR>)
       (<VERB? LISTEN> <TELL "Die lose Kette schlägt paarweise. Ein einzelner harter Schlag kommt von weiter nördlich." CR>)>>

<ROUTINE MD-X-CHAIN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CHAIN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Die Kette verläuft unter dem Pflaster, nicht in den Fluss." CR>)
       (<AND <VERB? MD-DETACH> <NOT <EQUAL? ,PRSI ,MD-X-BOLLARD>>> <RFALSE>)
       (<VERB? MOVE PULL TAKE MD-DETACH>
        <TELL "Du hebst die Kette an. Sie ist unter dem Pflaster verankert. Als das Klappern verstummt, hörst du die Pumpe hinter dem Lesesaal im Norden." CR>)
       (<VERB? RUB> <TELL "Schwarzes Fett bleibt an deinem Handschuh. Jemand hat das vor dem Regen geölt." CR>)>>

<ROUTINE MD-X-SLATE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SLATE>> <RFALSE>)
       (<VERB? EXAMINE READ>
        <SETG MD-X-RIVER-READY T>
        <SETG MD-GAUGE T>
        <TELL "Bei steigendem Wasser zeigt die Zeichnung den roten Riegel oben. Das Tor öffnet sich, das Wasser fließt ab und die Plattform steigt auf Höhe des Anlegers." CR>)
       (<VERB? RUB> <TELL "Der Regen hat die Kreide fast abgewaschen." CR>)>>

<ROUTINE MD-RIVER-PENNANT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-RIVER-PENNANT>> <RFALSE>)
       (<VERB? TAKE> <MD-TAKE-TOOL "Du fasst den Wimpel an der Schlaufe. Selbst im Nebel hebt er sich weiß vom Stein ab.">)
       (<VERB? EXAMINE>
        <TELL "Ein weißer Wimpel mit einer Schlaufe und einer blau geflickten Stelle. Im Nebel ist das Weiß gut zu sehen." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Der Stoff ist feucht. Die blauen Fäden sind dichter gewebt als das weiße Tuch." CR>)>>

<ROUTINE MD-X-FOOTBOLT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-FOOTBOLT>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,MD-X-RIVER-OPEN <TELL "Der Riegel ruht in der oberen Kerbe. Das Tor ist offen und die Plattform oben." CR>)
              (T <TELL "Wasserdruck hält den roten Riegel fest. Seine Markierungen gleichen denen auf der Gezeitentafel im Lesesaal westlich von hier." CR>)>)
       (<VERB? MOVE PULL USE RAISE>
        <COND (,MD-X-RIVER-OPEN
               <TELL "Der Riegel steht schon oben. Über der Arkade ist die Plattform wieder auf Höhe des Anlegers." CR>)
              (<NOT ,MD-X-RIVER-READY>
               <TELL "Der Riegel bewegt sich kaum. Die Markierungen auf dem Gehäuse entsprechen der Schrift auf der Gezeitentafel im Westen." CR>)
              (T <SETG MD-PLATFORM T>
                 <SETG MD-X-RIVER-OPEN T>
                 <SCORE-UPD 3>
                 <TELL "Der Riegel rastet oben ein. Das Wasser läuft ab. Über der Arkade hebt sich die Plattform bis zum Anleger." CR>)>)
       (<VERB? LISTEN>
        <COND (,MD-X-RIVER-OPEN <TELL "Das Wasser rauscht durch das offene Tor." CR>)
              (T <TELL "Wasser hämmert gegen das geschlossene Tor." CR>)>)>>

<ROUTINE MD-X-BASKET-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BASKET>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Eine alte Schnur hält den Korb außer Reichweite kleinerer Wellen." CR>)
       (<VERB? SEARCH> <TELL "Drinnen sind lose Federn und eine einzelne hölzerne Wäscheklammer. Nichts Wertvolles, es sei denn, du bist ein Vogel." CR>)
       (<VERB? MOVE PULL> <TELL "Du ziehst es aus der Gischt; die Schnur läuft zurück, sobald du loslässt." CR>)>>

<ROUTINE MD-CHECK-ROOFS ()
 <COND (<AND ,MD-CLINIC-REPORT ,MD-MARKET-REPORT <NOT ,MD-ROOFS>>
        <SETG MD-ROOFS T>
        <SCORE-UPD 2>
        <TELL "Beide Bezirke haben Entwarnung gegeben. Am Triagepunkt ist die Treppe zur Höhenstation jetzt frei." CR>)>
 <RTRUE>>

<ROUTINE MD-EXTRA-ENDING ()
 <COND (,MD-X-RIVER-OPEN <TELL "Unter der Brücke hängt die Fährenbesatzung Decken den gesamten trockenen Pumpweg entlang." CR>)>
 <COND (,MD-X-CLINIC-OPEN <TELL "Beim Dachübergang ruft ein Elternteil ein Kind beim einzigen Namen, der laut genug ist, um über den Regen zu reichen." CR>)>
 <COND (,MD-X-MARKET-OPEN <TELL "Auf dem Kühlhausübergang trägt jemand Brot hoch. Von hier aus sieht es wie eine Laterne aus." CR>)>
 <COND (,MD-X-CIVIC-OPEN <TELL "Eine Reihe kleiner Kreidesonnen führt die Schutzraumfreiwilligen bis zur Kreuzung." CR>)>
 <COND (,MD-X-HEIGHTS-OPEN <TELL "Der erste Schutzraumzettel hat zwei verschwommene Ohren, die neben dem Datum gestempelt sind." CR>)>>

<ROUTINE MD-TAKE-TOOL (DETAIL)
 <COND (<EQUAL? <ITAKE> T> <TELL .DETAIL CR>)>
 <RTRUE>>


<ROUTINE MD-CHALK-TUBE-F ()
 <COND (<VERB? TAKE> <MD-TAKE-TOOL "Das Kreiderohr rollt in deiner Hand, bis die flache, abgenutzte Seite aufliegt.">)
       (<VERB? EXAMINE>
        <TELL "Eine glatte, flache Seite hält das Kreiderohr auf einer Werkbank fest. Der Deckel hält die Kreide trocken." CR>)>>
<ROUTINE MD-CAGE-PIN-F ()
 <COND (<VERB? TAKE> <MD-TAKE-TOOL "Du hebst den Haltestift auf. Zwei blanke Ringe liegen so weit auseinander wie die Ösen an der Sicherung.">)
       (<VERB? EXAMINE>
        <TELL "Ein kleiner Haltestift aus Messing. Zwei blanke Ringe zeigen, wo er in den Ösen sitzt." CR>)>>
<ROUTINE MD-PRACTICE-BELL-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-PRACTICE-BELL> <VERB? PUT PUT-ON USE>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-FELT-PAD>>
               <TELL "Das drückt gegen den Klöppel. Die schmale Rille am Rand bleibt leer." CR>)
              (<IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>
               <TELL "Der Filzhalbmond sitzt schon in der Rille." CR>)
              (<NOT <HELD? ,PRSO>>
               <TELL "Du hast den Filz nicht in der Hand. Die Rille am Glockenrand bleibt leer." CR>)
              (T <MOVE ,MD-FELT-PAD ,MD-PRACTICE-BELL>
                 <TELL "Der Filzhalbmond schmiegt sich in die Rille. Der Klöppel kann frei schwingen." CR>)>)
       (<NOT <EQUAL? ,PRSO ,MD-PRACTICE-BELL>> <RFALSE>)
       (<VERB? TAKE>
        <MD-NOTICE-PRACTICE-BELL>
        <COND (<IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>
               <MD-TAKE-TOOL "Du hebst die Glocke am Griff an. Der Filz dämpft das erste Antippen des Klöppels.">)
              (T <MD-TAKE-TOOL "Du hebst die Glocke am Griff an. Dein Daumen findet am Rand eine halbmondförmige Rille.">)>)
       (<VERB? EXAMINE>
        <COND (<IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>
               <TELL "In der kleinen Übungsglocke sitzt ein Filzhalbmond dicht am Rand. Der Klöppel hat Platz." CR>)
              (T <TELL "Eine kleine Übungsglocke mit glattem Griff. In ihrem blanken Rand verläuft eine halbmondförmige Rille." CR>)>
        <MD-NOTICE-PRACTICE-BELL>)
       (<VERB? LISTEN>
        <TELL "Der Klöppel steht still." CR>)
       (<VERB? RING KNOCK>
        <MD-NOTICE-PRACTICE-BELL>
        <COND (<NOT <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
               <TELL "Der blanke Rand gibt einen dünnen, scharfen Ton von sich. Er übertönt sogar deine Schuhe." CR>)
              (<NOT <EQUAL? ,HERE ,MD-COMMON-LANDING>>
               <TELL "Der Filz dämpft den Ton. Er verklingt vor dem Probenpodest." CR>)
              (T <SETG MD-PRACTICE-HEARD T>
                 <TELL "Du schlägst die Glocke einmal an. Nach dem tiefen Ton hörst du Minas Schuhe scharren. »Ich höre meine Füße«, sagt sie." CR>)>)>>
<ROUTINE MD-FELT-PAD-F ()
 <COND (<VERB? TAKE> <MD-TAKE-TOOL "Du drückst den Filz zwischen zwei Fingern zusammen. Er federt in seine Halbmondform zurück.">)
       (<VERB? EXAMINE>
        <TELL "Ein Halbmond aus dickem Filz mit abgeschrägtem Außenrand. Er gibt unter deinem Daumen nach und federt zurück." CR>)>>
<ROUTINE MD-SORTING-HOOKS-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Jeder Haken hat zwei Zettel: eine Nummer für den Mantel und einen Namen für die Person. Ein leerer Haken hat noch einen blauen Faden um seinen Hals." CR>)
       (<VERB? PULL MOVE>
        <TELL "Der leere Haken wackelt, und Jude fängt ihn ohne hinzuschauen auf. Er hat das die ganze Nacht so gemacht." CR>)>>

<ROUTINE MD-WET-CLOTHESLINE-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Von den Ärmeln tropft Wasser auf ein einziges Brett.">
        <COND (<IN? ,MD-COAT-CLAIM ,HERE> <TELL " An den Dielen darunter klebt flaches blaues Papier. Es ist ein Mantelschein.">)
              (T <TELL " Der feuchte Umriss des rechteckigen Zettels ist noch zu sehen.">)>
        <CRLF>)
       (<VERB? PULL MOVE>
        <COND (<IN? ,MD-COAT-CLAIM ,HERE>
               <TELL "Die Leine zittert. Ihr Schatten gibt kurz den blauen Mantelschein frei." CR>)
              (T <TELL "Die Leine zittert. Wasser tropft auf die leere Stelle." CR>)>)>>
<ROUTINE MD-COAT-CLAIM-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-COAT-CLAIM>> <RFALSE>)
       (<AND <VERB? TAKE> <IN? ,MD-COAT-CLAIM ,MD-SORTING-LOFT> <NOT ,MD-CLAIM-DRY>>
        <COND (<EQUAL? <ITAKE> T>
               <TELL "Du löst einen nassen blauen Mantelschein von den Dielen. Die Tinte scheint stellenweise durch." CR>)>
        <RTRUE>)
       (<VERB? READ EXAMINE>
        <COND (,MD-CLAIM-DRY
               <TELL "Auf dem Mantelschein steht: Mantel Nr. 14, EIN ROTER KNOPF." CR>)
              (<NOT <HELD? ,MD-COAT-CLAIM>>
               <TELL "Der blaue Mantelschein liegt in einer Pfütze. Das Wasser verwischt die Tinte." CR>)
              (T <SETG MD-CLAIM-DRY T>
                 <SCORE-UPD 1>
                 <TELL "Du tupfst den Schein mit deinem trockenen Ärmel ab. Jetzt kannst du ihn lesen: Mantel Nr. 14, EIN ROTER KNOPF." CR>)>)>>
<ROUTINE MD-RETURN-CLIPS-F ()
 <COND (<EQUAL? ,PRSI ,MD-RETURN-CLIPS>
        <COND (<VERB? PUT PUT-ON USE>
               <COND (<NOT <EQUAL? ,PRSO ,MD-COAT-CLAIM>>
                      <TELL "Die Klammern halten nur Papier. Alles andere würde durchfallen." CR>)
                     (<NOT ,MD-CLAIM-DRY>
                      <TELL "Die Klammer würde das nasse Papier zerreißen. Ein Tropfen zittert direkt über der Schrift." CR>)
                     (<IN? ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
                      <TELL "Der blaue Schein hängt schon so, dass die Wartenden ihn lesen können." CR>)
                     (<NOT <HELD? ,MD-COAT-CLAIM>>
                      <TELL "Du hast den Mantelschein nicht in der Hand." CR>)
                     (T <MOVE ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
                        <TELL "Du klemmst den alten Schein an die Luke. EIN ROTER KNOPF ist auch von der Schlange aus zu lesen. Niemand muss sich mehr gegen den Regen Gehör verschaffen." CR>)>)>)
       (<NOT <EQUAL? ,PRSO ,MD-RETURN-CLIPS>> <RFALSE>)
       (<VERB? EXAMINE SEARCH LOOK-ON>
        <COND (<IN? ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
               <TELL "Der blaue Schein hängt an einer Klammer. EIN ROTER KNOPF ist zur Warteschlange hin zu lesen." CR>)
              (T <TELL "In jeder Klammer hängt ein trockener Schein, von beiden Seiten der Luke lesbar. Die letzte Klammer ist frei." CR>)>)>>
<ROUTINE MD-LOW-CALL-F () <MD-HOIST-CALL <>>>
<ROUTINE MD-HIGH-CALL-F () <MD-HOIST-CALL T>>

<ROUTINE MD-HOIST-CALL (HIGH)
 <COND (<VERB? EXAMINE>
        <TELL "Die Kette ist mit dem Riegel verbunden, nicht mit dem Motor. Ein Zug fordert diese Plattform an, wenn die Wiege angehalten ist." CR>)
       (<VERB? PULL MOVE USE>
        <COND (<NOT <0? ,MD-CAGE-PHASE>>
               <TELL "Die Kette ruckt gegen deine Hand zurück. Eine Anforderung läuft bereits; warte, bis die Wiege anhält." CR>)
              (<OR <AND .HIGH ,MD-CAGE-HIGH> <AND <NOT .HIGH> ,MD-CAGE-LOW>>
               <TELL "Die Wiege ist bereits auf Höhe dieser Schwelle." CR>)
              (T <MD-HOIST-START .HIGH>
                 <TELL "Du ziehst. Weit unten an der Führungsbahn hebt sich ein Riegel von seinem Haken." CR>)>)>>

<ROUTINE MD-CAGE-CONTROL-F ()
 <COND (<VERB? EXAMINE>
        <COND (<0? ,MD-CAGE-PHASE>
               <TELL "Eine Feder hebt den Fahrgriff aus der Kerbe. Ein eingestanzter Pfeil zeigt entlang seines Schlitzes." CR>)
              (T <TELL "Während die Kabine fährt, sitzt der Fahrgriff bündig im Schlitz." CR>)>)
       (<VERB? PUSH>
        <TELL "Auf dieser Seite endet der Schlitz. Auf der anderen ist er blank gerieben." CR>)
       (<VERB? PULL MOVE USE>
        <COND (<0? ,MD-CAGE-PHASE>
               <TELL "Salma hebt ihren Stiefel von der Diele. »Los geht’s. Finger drinlassen.«" CR>
               <MD-HOIST-START ,MD-CAGE-LOW>)
              (T <TELL "Der Fahrgriff bleibt im Schlitz, bis die Kabine die Schwelle erreicht." CR>)>)>>
<ROUTINE MD-CAGE-KEEPER-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-CAGE-KEEPER> <VERB? PUT PUT-ON USE>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-CAGE-PIN>>
               <TELL "Nur ein Stift passt durch beide Ösen." CR>)
              (<IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>
               <TELL "Der Haltestift steckt bereits in beiden Ösen." CR>)
              (<NOT <0? ,MD-CAGE-PHASE>>
               <TELL "Die Messingösen klackern gegeneinander. Solange die Kabine fährt, fluchten sie nicht." CR>)
              (<NOT <HELD? ,PRSO>>
               <TELL "Du hast den Haltestift nicht in der Hand." CR>)
              (T <MOVE ,PRSO ,PRSI>
                 <TELL "Der Stift gleitet durch beide Ösen. Die Sicherung hält die Werkzeugschale zu." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-CAGE-KEEPER> <VERB? EXAMINE SEARCH>>
        <COND (<IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>
               <TELL "Durch beide Ösen läuft der Stift. Die Sicherung hält den Inhalt der Werkzeugschale fest." CR>)
              (T <TELL "Im Messing steht VOR DER FAHRT SICHERN. Über der Schale liegen zwei leere Ösen übereinander. In der Kurve kann die Sicherung aufschwingen." CR>)>)>>
<ROUTINE MD-TOOL-CUP-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-TOOL-CUP> <VERB? EXAMINE SEARCH>>
        <COND (<IN? ,MD-CHALK-TUBE ,MD-TOOL-CUP>
               <TELL "Das Kreiderohr liegt mit der flachen Seite nach außen in der Schale. Eine bewegliche Sicherung liegt quer vor der Öffnung." CR>)
              (T <TELL "Eine Kreidespur markiert die Stelle, an der das Rohr lag." CR>)>)>>
<ROUTINE MD-HOIST-NET-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,MD-CHALK-TUBE ,MD-HOIST-NET>
               <TELL "Das Kreiderohr hängt im Sicherheitsnetz fest." CR>
               <THIS-IS-IT ,MD-CHALK-TUBE>)
              (T <TELL "Das Sicherheitsnetz hängt lose." CR>)>
        <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-HOIST-NET> <VERB? EXAMINE SEARCH LOOK-INSIDE>>
        <COND (<IN? ,MD-CHALK-TUBE ,MD-HOIST-NET>
               <TELL "In der unteren Ecke des Sicherheitsnetzes hat sich der Deckel des Kreiderohrs verfangen. Von der Kabine aus ist das Rohr in Reichweite." CR>)
              (T <TELL "Der Wind hebt das Netz. In seiner untersten Ecke bildet ein Knoten eine kleine Schale. Jetzt ist nichts darin." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-HOIST-NET> <VERB? TAKE MOVE>>
        <TELL "Wenn du das Netz löst, fällt das nächste, was es auffängt, direkt in den Fluss." CR>)>>

<ROUTINE MD-HOIST-BELL-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <TELL "Ein Schlitz in der Wand leitet den Glockenton die Strecke hinunter. Er ist klein genug, damit jemand auf dem Käfig hören kann, ohne die Menschen am Boden zu erschrecken." CR>)
       (<VERB? RING KNOCK>
        <COND (,MD-CAGE-HIGH <TELL "Salma hebt eine offene Hand vom angedockten Käfig. Kein Signal, nur eine Antwort." CR>)
              (T <TELL "Der Ton geht durch den Schlitz hinunter. Keine Hand erscheint über der Schwelle." CR>)>)>>

<ROUTINE MD-HOIST-SIGHT-F ()
 <COND (<VERB? EXAMINE READ LOOK-INSIDE>
        <COND (,MD-CAGE-HIGH <TELL "Die beiden gemalten Linien treffen sich: Schwelle und Käfig sind auf gleicher Höhe." CR>)
              (,MD-CAGE-LOW <TELL "Die obere Linie ist leer. Blickst du daran vorbei nach unten, siehst du den Käfig an der unteren Schwelle." CR>)
              (T <TELL "Die Linie am Käfig bewegt sich an der festen vorbei. Sie haben sich nicht getroffen." CR>)>)>>

<ROUTINE MD-SHEAVE-MARK-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,MD-CAGE-LOW <TELL "Die rotierende Naht trifft die Messingmarke. Die Hebevorrichtung ruht auf Höhe der unteren Plattform." CR>)
              (,MD-CAGE-HIGH <TELL "Die Naht befindet sich in der anderen Hälfte des Schutzes. Von hier aus kannst du erkennen, dass die Wiege oben gestoppt hat." CR>)
              (T <TELL "Ein Faden Fett kriecht zur Messingmarke, während sich die Wiege bewegt." CR>)>)>>

<ROUTINE MD-STAIR-RAIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Das Geländer hat helle Bogenverzierungen auf der Innenseite, eine für jede Stelle, an der ein Maler anhalten könnte, ohne nach unten zu schauen." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Die Außenseite ist kalt. Die Innenseite behält gerade genug Wärme vom Rohr unten, um deine Hand darauf zu halten." CR>)
       (<VERB? LISTEN>
        <COND (<0? ,MD-CAGE-PHASE>
               <TELL "Sogar das Geländer hat aufgehört zu summen; die Wiege ist angedockt." CR>)
              (T <TELL "Das Geländer summt zurück, während das Gegengewicht die Höhe deiner Füße passiert." CR>)>)>>

<ROUTINE MD-BELL-MOULD-F ()
 <COND (<VERB? EXAMINE TOUCH>
        <TELL "In die Form ist ein kleiner Kreis geschnitten. Wo am Schraubstock Metall auf Metall trifft, hat Edda hellen Filz eingelegt." CR>)
       (<VERB? OPEN PULL>
        <TELL "Die Schraube dreht sich ein Viertel weiter und stößt an den Stift. Der Schraubstock schließt wieder fast geräuschlos." CR>)>>
<ROUTINE MD-FELT-CUTTER-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "Jemand hat einen Halbmond gegen die Faser geschnitten. Er passt unter eine abgerundete Kante und lässt die Mitte frei, um sich zu bewegen." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Der Schnitt ist so dünn wie ein Augenlid. Stücke so klein sind leichter aufzuheben als aufzufegen." CR>)>>

<ROUTINE MD-ENAMEL-SINK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Der Riss verläuft über den Mund des Fisches. Alle anderen Emails sind glatt; jemand hat es ausgeliehen, um zu testen, wie sich Geräusche zur Gardine hin ausbreiten." CR>)
       (<VERB? LISTEN KNOCK TOUCH>
        <TELL "Du hörst ein hohles Ticken, und dann wiederholt der alte Abfluss es aus der Ferne, so ordentlich, dass du dich umdrehst, um zu sehen, wer geantwortet hat." CR>)>>

<ROUTINE MD-REHEARSAL-CURTAIN-F ()
 <COND (<VERB? EXAMINE LOOK-BEHIND>
        <TELL "Hinter dem Vorhang ist nichts versteckt außer einem Abschnitt, wo deine Schritte nicht hallen. Er streift eine Schulter; die andere Hälfte des Weges ist weit offen." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Unter der obersten Schicht fühlst du die Nähte alter Ärmel, dick genug, um zwei Noten daran zu hindern, sich in vier zu verwandeln." CR>)
       (<VERB? LISTEN>
        <COND (,MD-PRACTICE-HEARD
               <TELL "Du hörst das Scharren von Mina, die ihre Füße auf der Plattform neu positioniert. Die Glocke hat aufgehört und niemand muss die Stimme heben." CR>)
              (T <TELL "Auf dieser Seite des Vorhangs kannst du gerade noch das Knarren des Abflusses ausmachen. Das Geräusch folgt dir nicht." CR>)>)>>

<ROUTINE MD-REHEARSAL-HOOK-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-REHEARSAL-HOOK> <VERB? PUT PUT-ON USE>>
        <COND (<EQUAL? ,PRSO ,MD-PRACTICE-BELL> <MD-HANG-PRACTICE-BELL>)
              (T <TELL "Der Haken trägt die Glocke am Griff. Alles andere würde auf den Weg fallen." CR>)>)
       (<VERB? EXAMINE SEARCH>
        <COND (<IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
               <TELL "Die Übungsglocke hängt so tief, dass Mina sie erreicht." CR>)
              (T <TELL "Der Haken ist leer. Mina erreicht ihn, ohne sich auf die Zehen zu stellen." CR>)>)>>
<ROUTINE MD-HANG-PRACTICE-BELL ()
 <COND (<IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
        <TELL "Die Glocke hängt schon in Minas Reichweite." CR>)
       (<NOT <HELD? ,MD-PRACTICE-BELL>>
        <TELL "Mina hält beide Hände für die Glocke hin." CR>)
       (<NOT <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
        <TELL "Mina zuckt zusammen, als der blanke Rand gegen den Haken klickt. Du behältst die Glocke." CR>)
       (<NOT ,MD-PRACTICE-HEARD>
        <TELL "Mina hält eine Hand darunter, ohne sie zu nehmen. »Hier klingen meine Schritte anders. Ich will sie nach dem Glockenton hören.«" CR>)
       (T <MOVE ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
          <TELL "Mina nimmt die Glocke mit beiden Händen und hängt sie in Reichweite auf. Sie tippt an den Haken, damit sie ihn auch ohne Licht findet." CR>)>
 <RTRUE>>
<ROUTINE MD-RAIL-CORD-F ()
 <COND (<VERB? EXAMINE TOUCH RUB>
        <TELL "Der Knoten hält eine Schlaufe frei, gerade groß genug für zwei nasse Finger. Er markiert die Seite des Geländers, wo noch Steine unter den Füßen sind." CR>)
       (<VERB? PULL MOVE>
        <TELL "Die Schlaufe zieht sich am Geländer fest. Wer immer sie gebunden hat, meinte, jemand Schwererem als dir könne ihr vertrauen." CR>)>>

<ROUTINE MD-POLE-RACK-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Lange Stangen würden an die Decke stoßen. Ein kürzerer Haken kann entlang der Schräge herausgezogen werden. Jemand hat das Wort TUCH neben seinen Schlitz gekreidet." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Das Innere des Schlitzes ist von Leuten in Eile glattgeschliffen worden." CR>)>>

<ROUTINE MD-SIGNAL-ARM-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-SIGNAL-ARM> <VERB? PUT PUT-ON USE>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-RIVER-PENNANT>>
               <TELL "Das klemmt schon am Rand. Der Schlitz hält gerade eine Schlaufe." CR>)
              (<IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>
               <TELL "Der Wimpel weht bereits über dem Pfeilerstein." CR>)
              (<NOT <HELD? ,PRSO>>
               <TELL "Du hast den Wimpel nicht in der Hand. Der Schlitz bleibt leer." CR>)
              (T <MOVE ,PRSO ,PRSI>
                 <TELL "Die nasse Schlaufe liegt dicht am Ausleger an. Der Wind zieht das weiße Tuch über den Pfeilerstein, wo man es jenseits des Tors sehen kann." CR>
                 <MD-ARM-LOW-WALK> <RTRUE>)>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>
               <TELL "Das weiße Tuch leuchtet über dem Pfeilerstein. Der blaue Flicken ist aus dieser Entfernung kaum zu sehen." CR>)
              (T <TELL "Der leere Ausleger reicht über den Pfeilerstein. An der Spitze ist ein Schlitz blank gerieben, wo früher eine Schlaufe saß." CR>)>)
       (<VERB? PUSH PULL TURN>
        <TELL "Der Ausleger ist im Stein verankert. Nur seine Spitze ragt aus dem Schatten des Bogens." CR>)>>
<ROUTINE MD-TURN-GATE-F ()
 <COND (<VERB? EXAMINE OPEN PULL PUSH CROSS THROUGH>
        <COND (,MD-LOW-WALK-OPEN
               <TELL "Nabil hat das offene Tor an der Wand festgebunden. Dahinter liegt die niedrige Stufe für die Ankommenden. Der Gezeitengang hat im Süden einen eigenen Durchgang." CR>)
              (<VERB? EXAMINE>
               <TELL "Auf Nabils Seite sichert ein Riegel das Tor vor der überspülten Stufe. Der Ausleger ragt für ihn sichtbar über den Pfeilerstein." CR>)
              (T <TELL "Das Tor ruckt gegen den Riegel. Dahinter schwappt Flusswasser über die Stufe." CR>)>)>>
<ROUTINE MD-MASONS-STONE-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Das Zeichen ist ein Daumenabdruck, bis hinunter zu seinen Rillen. Darunter gehört eine zweite Reihe abgenutzter Stellen zu Menschen, die kleiner sind als der Maurer." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Dein Daumen findet den unteren Rand des Abdrucks, aber der Stein bleibt immer ein wenig kälter als eine Hand." CR>)>>

<ROUTINE MD-WARM-FOIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Folie hat die Form einer kleinen Schulter behalten. Die unterste Sprosse hat gerade genug Gewicht darauf, um das Quadrat an Ort und Stelle zu halten." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Sie knistert einmal, dann liegt sie still. Auf dieser Seite brauchst du sie nicht, um den Regen fernzuhalten." CR>)
       (<VERB? TAKE PULL MOVE>
        <TELL "Die Sprosse hält eine Ecke fest. Jemand, der herunterkommen wird, sieht das Licht daran aufblitzen, bevor er sieht, wo er einen Fuß hinsetzen soll." CR>)>>

<ROUTINE MD-HANDOVER-SLATE-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Unter der Passagierliste steht: TRAGE DECKT LUKE AB. HANDRAD BLEIBT TROCKEN. RETTUNGSMANNSCHAFT WARTET AN DER DIENSTTÜR." CR>)
       (<VERB? RUB TOUCH>
        <TELL "In den Vertiefungen der Tafel hängt Kreidestaub. Hier hat jemand einen Namen besonders groß geschrieben." CR>)>>
<ROUTINE MD-SUPPLY-WELL-CONT ()
 ;"Zork ruft dies für direkte Objekte in der Luke auf."
 <COND (<AND <IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
             <NOT <EQUAL? ,PRSO ,MD-RESCUE-COT>>>
        <COND (<VERB? EXAMINE>
               <TELL "Zwischen den Holmen der Trage siehst du drei Speichen. Deine Hand passt kaum dazwischen." CR>)
              (T <TELL "Dein Handgelenk bleibt zwischen dem Holm der Trage und dem Rand der Luke hängen." CR>)>
        <RTRUE>)>>
<ROUTINE MD-SUPPLY-WELL-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-SUPPLY-WELL> <VERB? PUT PUT-ON>>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <TELL "Die Trage deckt die Luke ab. Zwischen den Holmen ist kein Platz." CR>)
              (<AND <EQUAL? ,PRSO ,MD-ESCAPE-WHEEL> <HELD? ,PRSO>>
               <MOVE ,PRSO ,PRSI>
               <TELL "Das Handrad liegt wieder in seinen drei Druckstellen. Wer es als Nächstes braucht, findet es hier." CR>)
              (T <TELL "Das Fach hat nur Platz für das Handrad." CR>)>)
       (<VERB? OPEN CLOSE>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <TELL "Die Trage deckt das Fach ab. Die Luke hat keinen Deckel." CR>)
              (T <TELL "Vom Bogen tropft es in das offene Fach. Die Luke hat keinen Deckel." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                      <TELL "Die Trage steht quer über der Luke. Am hinteren Rand siehst du eine rote Speiche, an die du nicht herankommst." CR>)
                     (T <TELL "Die Trage deckt die Luke ab. Am Rand siehst du das leere Fach, in dem das Handrad lag." CR>)>)
              (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
               <TELL "Die offene Luke ist flacher als gedacht. Ein rotes Handrad liegt darin." CR>)
              (T <TELL "Das Fach ist leer. In den drei Dellen hat einmal das Handrad geruht." CR>)>)>>
<ROUTINE MD-RESCUE-COT-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-BEG>
        <COND (<VERB? WALK>
               <TELL "Steig von der Trage, bevor du den Raum verlässt." CR> <RTRUE>)>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSI ,MD-RESCUE-COT> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,ADVENTURER>
               <TELL "Du kannst direkt auf der Trage stehen." CR>)
              (T <RFALSE>)>)
       (<VERB? OPEN CLOSE>
        <TELL "Die Trage passt gerade in die Rillen der Dielen. Die Fußbremse greift an einer der Rollen." CR>)
       (<VERB? EXAMINE>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <TELL "Die gefaltete Plane reicht über den scharfen Rand der Luke. ">)
              (T <TELL "Die Trage steht neben der Luke. Die Rollen liegen noch in ihren Rillen. ">)>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT>
               <TELL "Die Fußbremse ist oben und gibt die Rolle frei." CR>)
              (T <TELL "Der Klotz der Fußbremse drückt fest gegen eine der Eisenrollen." CR>)>)
       (<VERB? LOOK-UNDER LOOK-BEHIND>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                      <TELL "Durch den Rahmen siehst du eine rote Speiche. Die Trage sitzt so dicht auf der Luke, dass deine Hand nicht dazwischenpasst." CR>)
                     (T <TELL "Durch den Rahmen siehst du eine leere Ecke der Luke. Den Rest deckt die Trage ab." CR>)>)
              (T <TELL "Unter der Plane ist es leer und erstaunlich warm." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RESCUE-COT> <VERB? MD-MOUNT BOARD CLIMB-ON>>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <TELL "Du stehst schon auf der Trage." CR>)
              (T <MOVE ,WINNER ,MD-RESCUE-COT>
                 <TELL "Du setzt einen Fuß auf den Holm und steigst auf. Die Plane hört langsam auf zu zittern." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RESCUE-COT> <VERB? EXIT DISEMBARK>>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <MOVE ,WINNER ,HERE> <TELL "Du steigst auf die trockenen Dielen." CR>)
              (T <TELL "Beide Füße stehen schon auf den Dielen." CR>)>)
       (<VERB? CROSS>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <TELL "Du machst zwei vorsichtige Schritte. Die Plane gibt kaum nach. Du stehst noch auf der Trage." CR>)
              (T <TELL "Du steigst über den niedrigen Holm auf die Dielen, ohne die Trage zu verschieben." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RESCUE-COT> <VERB? PUSH PULL MOVE>>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <TELL "Die Trage lässt sich nicht verschieben, solange du darauf stehst." CR>)
              (<NOT <FSET? ,MD-COT-BRAKE ,OPENBIT>>
               <TELL "Die Rolle dreht sich ein Stück und stößt gegen die Fußbremse." CR>)
              (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <MOVE ,MD-RESCUE-COT ,HERE>
               <TELL "Die Rollen laufen in ihren Rillen. Die Luke ist frei.">
               <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                      <FSET ,MD-ESCAPE-WHEEL ,TAKEBIT>
                      <FCLEAR ,MD-ESCAPE-WHEEL ,NDESCBIT>
                      <TELL " Ein rotes Handrad liegt in der Vertiefung.">)>
               <CRLF> <RTRUE>)
              (T <MOVE ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
                 <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                        <FCLEAR ,MD-ESCAPE-WHEEL ,TAKEBIT>
                        <FSET ,MD-ESCAPE-WHEEL ,NDESCBIT>)>
                 <TELL "Die Trage rollt zurück über die Luke. Die Plane hält das Wasser ab." CR>)>)
       (<VERB? TAKE>
        <TELL "Die Trage ist zu sperrig zum Tragen. Ihre Räder laufen in Rillen in den Dielen." CR>)>>
<ROUTINE MD-COT-BRAKE-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT> <TELL "Das Pedal ist oben. Die Rolle kann sich drehen." CR>)
              (T <TELL "Das Pedal ist unten. Sein Bremsklotz drückt gegen die Eisenrolle." CR>)>)
       (<VERB? PUSH LOCK>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT>
               <FCLEAR ,MD-COT-BRAKE ,OPENBIT>
               <TELL "Das Pedal rastet ein. Der Klotz drückt auf die Rolle." CR>)
              (T <TELL "Das Pedal ist schon unten. Die Rolle sitzt fest." CR>)>)
       (<VERB? PULL MOVE RAISE USE UNTIE>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT>
               <TELL "Das Pedal ist schon oben. Die Trage kann rollen." CR>)
              (T <FSET ,MD-COT-BRAKE ,OPENBIT>
                 <TELL "Das Pedal rastet oben ein. Der Klotz gibt die Rolle frei." CR>)>)>>
<ROUTINE MD-ESCAPE-WHEEL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-ESCAPE-WHEEL>> <RFALSE>)
       (<AND <VERB? TAKE> <IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
             <IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>>
        <TELL "Am Holm der Trage bleibt dein Handgelenk hängen, kurz bevor du das Rad erreichst." CR>)
       (<VERB? TAKE>
        <MD-TAKE-TOOL "Du hebst das rote Handrad an. Seine Vierkantaufnahme hat vier blanke Flächen.">)
       (<AND <VERB? TURN MOVE> <IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM>>
        <MD-TURN-ESCAPE-STEM>)
       (<VERB? TURN MOVE>
        <TELL "Das Rad dreht sich frei. In der Vierkantaufnahme steckt nichts." CR>)
       (<VERB? EXAMINE>
        <TELL "Ein rotes Handrad aus Eisen. Die vier Flächen in der Aufnahme sind blank gerieben." CR>)>>
<ROUTINE MD-FOLDED-BLANKETS-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Einige Decken wurden zu kleinen Quadraten gefaltet, andere lang genug zum Teilen. Der Stapel wartet auf die Menschen, die die Treppe herunterkommen." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Die Wolle ist rau, wenn man dagegen reibt, und weich, wenn man still bleibt." CR>)>>

<ROUTINE MD-WHITE-FOOTPRINTS-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Die weißen Sohlen beginnen dort, wo die Stufen blind werden und die nächste Wand für eine Hand frei lassen." CR>)
       (<VERB? CROSS>
        <TELL "Du gehst über die aufgemalten Abdrücke. Deine Füße sind größer, aber die Stelle zum Wenden funktioniert noch." CR>)>>

<ROUTINE MD-GREASE-CARD-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Jemand hat mit dickem Bleistift geschrieben: WENN DAS OBERSTE RELAIS NOCH ROT IST, HALTE DIE UNTERBRUECKEN-TUER GESCHLOSSEN. SIE WERDEN IM DUNKELN AM KAI ARBEITEN." CR>)
       (<VERB? PULL TAKE>
        <TELL "Es muss hier im Sturm lesbar sein. Wer auch immer den Bleistift befestigt hat, will, dass er bei der Karte bleibt." CR>)>>

<ROUTINE MD-BALCONY-TILE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Kachel ist an einer Kante rau. Du kannst diese Kante entlang der Brüstung finden, ohne den Fluss sehen zu müssen." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Du findest die raue Kante genau dort, wo deine Finger die Ecke erwarten. Dann fühlen sich die Bretter unter deinen Füßen nicht mehr ganz so schmal an." CR>)>>

<ROUTINE MD-RUN-SLATE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Es ist der einzige Ort, wo die sich bewegenden Streifen nicht aufeinandertreffen. Du kannst die Augen auf die Schiefertafel richten, bis das Gefühl, dass sich die Brücke bewegt, vergeht." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Es fühlt sich genauso fest an, wenn der gespiegelte Fluss ganz verschwindet." CR>)>>

<ROUTINE MD-LOW-CANVAS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die niedrige Schlaufe ist keine verkleinerte Kopie der hohen Schlaufe. Jemand hat sie seitwärts verschoben, damit eine kleinere Person um die Leinwand herumgehen kann, statt darunter." CR>)
       (<VERB? PULL MOVE RUB TOUCH>
        <TELL "Die Naht hält. Du könntest sie wieder finden, selbst wenn du sie fallen lässt." CR>)>>

<ROUTINE MD-WHITE-VALVE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Farbe überbrückt den Spalt unter der Spindel. Wenn das Ventil sich gedreht hätte, wäre die Markierung gebrochen." CR>)
       (<VERB? TURN MOVE PUSH PULL>
        <TELL "Dieses geschlossene Ventil schützt diesen trockenen Gang vor dem Hauptfluss. Es ist der blanke quadratische Schaft an der verriegelten Tür, der ein separates Handrad braucht." CR>)>>

<ROUTINE MD-DRY-PRINT-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Der nächste Abdruck hätte auf der anderen Seite der niedrigen Tür sein sollen. Wer auch immer diese Stiefel trug, kehrte um, sobald er die Stange sah." CR>)
       (<VERB? CROSS RUB TOUCH>
        <TELL "Der trockene Teil ist nur eine dünne Form. Du kannst ihn mit einem nassen Fußabdruck bedecken, ohne dem Kai näher zu kommen." CR>)>>

<ROUTINE MD-ROUND-BENCH-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Der gesamte Raum unter der Bank ist offen. Es ist der erste Platz unter der Brücke, wo man sitzen und beide Enden des Raums sehen kann." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Die trockene Seite der Bank ist gerade warm genug, um dich zum Bleiben zu verleiten." CR>)>>

<ROUTINE MD-DOOR-STEM-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-DOOR-STEM> <VERB? PUT PUT-ON USE>>
        <COND (<IN? ,PRSO ,MD-DOOR-STEM>
               <TELL "Das Handrad sitzt bereits auf dem Vierkantdorn." CR>)
              (<AND <EQUAL? ,PRSO ,MD-ESCAPE-WHEEL> <HELD? ,PRSO>>
               <MOVE ,PRSO ,PRSI>
               <TELL "Das rote Handrad gleitet über die vier Flächen des Dorns." CR>)
              (T <TELL "An den vier flachen Seiten des Vierkantdorns findet das keinen Halt." CR>)>)
       (<VERB? EXAMINE READ>
        <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM>
               <TELL "Das Handrad sitzt über den vier Flächen des Dorns. Die Speichen stehen frei vor der Tür." CR>)
              (T <TELL "Rund um die vier flachen Seiten der Achse hat jemand die Tür blank gescheuert. Der Vierkantdorn liegt frei." CR>)>)
       (<VERB? TURN MOVE USE>
        <MD-TURN-ESCAPE-STEM>)>>
<ROUTINE MD-TURN-ESCAPE-STEM ()
 <COND (,MD-UNDERBRIDGE-OPEN
        <TELL "Die Diensttür steht offen. Der Balken ist oben eingerastet." CR>)
       (<NOT <IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM>>
        <TELL "Der blanke Dorn lässt sich nicht von Hand drehen. Die vier Flächen bieten kaum Halt." CR>)
       (<NOT ,MD-RELAY>
        <TELL "Der Balken bewegt sich bis zur Sicherung. Die Freigabeleuchte der Relaisstation ist dunkel." CR>)
       (T
        <SETG MD-UNDERBRIDGE-OPEN T>
        <SCORE-UPD 2>
        <FSET ,MD-UNDERBRIDGE-DOOR ,OPENBIT>
        <MOVE ,MD-YELLOW-BOY ,MD-HANDWHEEL-ARCH>
        <TELL "Der Balken hebt sich und rastet senkrecht ein. Von der Diensttreppe ruft die Mannschaft: »Jetzt können wir sie durchbringen!«" CR>)>
 <RTRUE>>
<ROUTINE MD-UNDERBRIDGE-DOOR-F ()
 <COND (<VERB? EXAMINE LOOK-AT THROUGH CROSS>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "Der Balken ist oben eingerastet. Die Mannschaft hält die offene Tür für die Passagiere von der Diensttreppe frei." CR>)
              (<EQUAL? ,HERE ,MD-HANDWHEEL-ARCH>
               <TELL "Der Sperrbalken liegt waagerecht in zwei Haltern. Ein kurzes Gestänge verbindet ihn mit dem Vierkantdorn." CR>)
              (T <TELL "Der Balken ist auf der anderen Seite. Von hier erreichst du nur die glatte Türfläche." CR>)>)
       (<VERB? OPEN PULL MOVE>
        <COND (,MD-UNDERBRIDGE-OPEN <TELL "Die Tür ist offen. Der Balken ist an der Wand eingerastet." CR>)
              (<EQUAL? ,HERE ,MD-HANDWHEEL-ARCH>
               <TELL "Die Tür gibt einen Spalt nach. Dann stößt der Balken an die Halter." CR>)
              (T <TELL "Das Gestänge liegt unter der Brücke. Von der Diensttreppe aus kommst du nicht daran heran." CR>)>)
       (<VERB? CLOSE>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "Der Balken bleibt oben eingerastet. Wer hindurchgeht, kann ihn mit der Schulter nicht herunterstoßen." CR>)
              (T <TELL "Der Sperrbalken hält die Tür bereits zu." CR>)>)
       (<VERB? KNOCK>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "Jemand auf der Diensttreppe antwortet mit zwei Schlägen." CR>)
              (T <TELL "Der dicke Balken wirft ein dumpfes Klopfen zurück." CR>)>)>>
<ROUTINE MSG-TRAM-EXAMINE-RESCUED ()
 <TELL "Der leere Wagen knarrt an seinem Kabel. Niemand ist jetzt drinnen." CR>>

<ROUTINE MSG-TRAM-EXAMINE ()
 <TELL "Der Wagen hängt schräg am Kabel. Neben der Tür ragt eine Haltestange hervor. ">
 <COND (<MD-STRAP-TAUT?> <TELL "Der Gurt verhindert, dass die Straßenbahn schwingt.">)
       (T <TELL "Das Kabel spannt sich bei jedem Schwung weiter.">)>
 <CRLF>>

<ROUTINE MSG-TRAM-LISTEN-RESCUED ()
 <TELL "Nur das Kabel knarrt." CR>>

<ROUTINE MSG-TRAM-LISTEN ()
 <TELL "Ein Kind weint. Jemand zählt laut die Sekunden zwischen den Böen." CR>>

<ROUTINE MSG-TRAM-PUSH ()
 <COND (,RESCUED <TELL "Das Kabel spannt sich. Den leeren Wagen übernimmt der Reparaturtrupp." CR>)
       (T <TELL "Beim kleinsten Stoß schwingt der Wagen weiter hinaus. Er braucht Halt von der Brücke aus." CR>)>>

<ROUTINE MSG-TRAM-ATTACK ()
 <COND (,RESCUED <TELL "Unter dem leeren Wagen stehen noch Menschen am Ufer." CR>)
       (T <TELL "Darin sind Menschen." CR>)>>

<ROUTINE MSG-TRAM-TRY-RESCUE ()
 <COND (<MD-STRAP-TAUT?> <TELL "Der Wagen steht still. Die Fahrgäste warten auf deine Hilfe beim Aussteigen." CR>)
       (T <TELL "Mit jedem Fahrgast, der aussteigt, würde der Wagen ausschlagen. Neben dem Geländer liegt ein Gurt." CR>)>>

<ROUTINE MSG-TRAM-RESCUE-RESCUED ()
 <TELL "Alle sind bereits in Sicherheit." CR>>

<ROUTINE MSG-RAILS-EXAMINE ()
 <COND (<MD-STRAP-TAUT?> <TELL "Das Geländer hält der Last stand. Der Gurt ist straff." CR>)
       (T <TELL "Die Schienen sind verbogen. Das Geländer daneben sitzt fest im Beton. Seine Streben sind so dick wie die Haltestange am Wagen." CR>)>>

<ROUTINE MSG-RAILS-CLIMB-ON ()
 <TELL "Sie lehnen sich über die Lücke. Es ist ein weiter Weg hinunter zum Fluss." CR>>

<ROUTINE MSG-RAILS-TAKE ()
 <TELL "Die Schienen sind in die Brücke geschraubt und über die Reparatur hinaus verbogen." CR>>

<ROUTINE MSG-RAILS-RUB ()
 <TELL "Kalter, nasser Stahl, noch brummend von der Belastung des Wagens." CR>>

<ROUTINE MSG-RAILS-ATTACK ()
 <TELL "Die Schienen haben heute Nacht genug Schaden genommen." CR>>

<ROUTINE MSG-CABLE-EXAMINE-RESCUED ()
 <TELL "Da der Wagen jetzt leer ist, hat das Oberkabel aufgehört, im Wind zu singen." CR>>

<ROUTINE MSG-CABLE-EXAMINE ()
 <COND (<MD-STRAP-TAUT?>
        <TELL "Das Oberkabel trägt noch immer das Gewicht. Der orange Gurt verhindert, dass die Straßenbahn es seitlich wegzieht." CR>)
       (T <TELL "Das Oberkabel hängt schlaff unter der Straßenbahn. Während du hinsiehst, reißt ein weiterer Strang." CR>)>>

<ROUTINE MSG-CABLE-LISTEN ()
 <COND (,RESCUED <TELL "Das Kabel ist verstummt. Du hörst die Foliendecken unten rascheln." CR>)
       (<MD-STRAP-TAUT?> <TELL "Das Kabel singt nicht mehr. Ein Passagier hat begonnen, die Kinder zu zählen" ,PERIOD>)
       (T <TELL "Es knarrt und singt im Wind." CR>)>>

<ROUTINE MSG-CABLE-RUB ()
 <TELL "Es ist tot. Heute Nacht fließt kein Strom hindurch, was das einzige Glück in diesem Sturm ist." CR>>

<ROUTINE MSG-CABLE-ATTACK ()
 <TELL "Dieses Kabel ist alles, was die Straßenbahn hält." CR>>

<ROUTINE MSG-CABLE-TRY-RESCUE ()
 <TELL "Du greifst nicht zu. Das Kabel hält einen ganzen Wagen aus dem Fluss. Die Rettungsmannschaft kann die Passagiere auffangen, wenn du sie herunterlässt." CR>>

<ROUTINE MSG-CABLE-TAKE-RESCUED ()
 <TELL "Das Kabel kann dort hängen, bis die Stadt Strom hat, um es zu reparieren." CR>>

<ROUTINE MSG-CONSOLE-EXAMINE ()
 <COND (,MD-CLEAR
        <TELL "Klinik und Markt leuchten grün. Die Stadt hat wieder Strom." CR>)
       (,MD-ROOFS <TELL "Klinik und Markt leuchten grün. Oben an der Höhenstation wartet die Umschaltung." CR>)
       (,MD-CLINIC-REPORT <TELL "Die Klinik leuchtet grün. Vom Markt fehlt noch die Entwarnung." CR>)
       (,MD-MARKET-REPORT <TELL "Der Markt leuchtet grün. Aus der Klinik fehlt noch die Entwarnung." CR>)
       (,MD-RELAY
        <TELL "Der Hebel ist eingerastet. Zwei rote Felder zeigen Klinik und Markt." CR>)
       (T <TELL "Über dem langen Hebel brennt die Bereitschaftslampe." CR>)>>

<ROUTINE MSG-CONSOLE-EXAMINE-NOT-DISABLED ()
 <TELL "Die Wachdrohne schwebt vor dem Hebel. Ihr Auge folgt dem Licht der Prüflampe.">>

<ROUTINE MSG-CONSOLE-RUB ()
 <TELL "Es ist warm und zittert unter der Last, die es nicht tragen sollte." CR>>

<ROUTINE MSG-CONSOLE-TAKE ()
 <TELL "Der Hebel ist im Beton verankert. Sein Griff hat Spiel." CR>>

<ROUTINE MSG-CONSOLE-ATTACK ()
 <TELL "Zerstöre die Konsole und die Stadt bleibt wochenlang dunkel. Der Hebel wird es tun." CR>>

<ROUTINE MSG-KIT-EXAMINE-BOOSTED ()
 <TELL "Das Kit hängt offen und leer." CR>>

<ROUTINE MSG-KIT-EXAMINE ()
 <TELL "Im roten Notfallkoffer an der Wand liegt ein einziges Schmerzpflaster." CR>>

<ROUTINE MSG-KIT-OPEN ()
 <TELL "Durch die Klappe siehst du ein Schmerzpflaster. Das Siegel ist noch unversehrt." CR>>

<ROUTINE MSG-KIT-TAKE ()
 <COND (,BOOSTED <MSG-KIT-EXAMINE-BOOSTED>)
       (T <TELL "Der Koffer ist festgeschraubt. Das Pflaster klebt schon an der Lasche. Du kannst es gleich hier benutzen." CR>)>>

<ROUTINE MSG-KIT-ATTACK ()
 <TELL "Du könntest brauchen, was darin ist." CR>>

<ROUTINE MSG-KIT-POWER-BOOSTED ()
 <TELL "Das Kit ist leer." CR>>

<ROUTINE MSG-RAIN-BRIDGE ()
 <TELL "Der Regen kommt seitlich über die Brücke, kalt genug, um zu stechen." CR>>

<ROUTINE MSG-RAIN-EXAMINE ()
 <TELL "Regen trommelt auf das Betondach der Halle." CR>>

<ROUTINE MSG-RAIN-LISTEN ()
 <TELL "Ein gleichmäßiges Rauschen, nur durch Donner unterbrochen." CR>>

<ROUTINE MSG-RAIN-SMELL ()
 <TELL "Nasser Stein und der scharfe Geruch verbrannter Leitungen." CR>>

<ROUTINE MSG-RAIN-TAKE ()
 <TELL "Es läuft durch deine Finger." CR>>

<ROUTINE MSG-CITY-EXAMINE ()
 <TELL "Meridian ist dunkel vom Fluss bis zu den Hügeln: keine Straßenlaternen, keine erleuchteten Fenster, nur der Sturm." CR>>

<ROUTINE MSG-CITY-LISTEN ()
 <TELL "Autoalarmanlagen, weit entfernt, und nichts außer dem Regen." CR>>

<ROUTINE MSG-RIVER-EXAMINE ()
 <TELL "Der Fluss ist hoch und schnell, braun vom Sturm." CR>>

<ROUTINE MSG-RIVER-SWIM ()
 <TELL "Die Strömung würde dich in Sekunden unter die Brücke ziehen. Die Stadt braucht dich trocken und am Leben." CR>>

<ROUTINE MSG-RIVER-DRINK ()
 <TELL "Nicht heute Nacht, und niemals." CR>>

<ROUTINE MSG-RIVER-LISTEN ()
 <TELL "Es rauscht gegen die Pfeiler der Brücke." CR>>

<ROUTINE MSG-BRIDGE-SPAN-BRIDGE ()
 <TELL "Die Fahrbahn fällt zu beiden Seiten ab. Von hier oben wirkt der Fluss breit." CR>>

<ROUTINE MSG-BRIDGE-SPAN-EXAMINE ()
 <TELL "Eine Straßenbahnbrücke über den Fluss, am Ostende beschädigt." CR>>

<ROUTINE MSG-BRIDGE-SPAN-THROUGH ()
 <TELL "Du bist bereits auf der Brücke." CR>>

<ROUTINE MSG-STATION-INSIDE ()
 <TELL "Du bist darin. Der gesamte Strom der Stadt fließt durch diese Halle." CR>>

<ROUTINE MSG-STATION-EXAMINE ()
 <TELL "Ein gedrungenes Betongebäude am Ostende der Brücke, brummend vor Strom, den es nicht haben sollte. Seine Stahltür wurde aufgebrochen." CR>>

<ROUTINE MSG-STATION-ALREADY-INSIDE ()
 <TELL "Du bist bereits drin." CR>>

<ROUTINE MSG-STATION-LISTEN ()
 <TELL "Ein tiefes elektrisches Summen, lauter als der Regen." CR>>

<ROUTINE MSG-STATION-DOOR-EXAMINE ()
 <TELL "Die Stahltür des Relaisgebäudes wurde von innen aus dem Schloss gerissen." CR>>

<ROUTINE MSG-STATION-DOOR-CLOSE ()
 <TELL "Es ist beschädigt und lässt sich nicht schließen." CR>>

<ROUTINE MSG-STATION-DOOR-OPEN ()
 <COND (<AND <EQUAL? ,HERE ,BRIDGE> <NOT ,RESCUED>>
        <COND (<MD-STRAP-TAUT?> <TELL "Die Wagentür steht offen. Der Junge hält dir die Hand hin." CR>)
              (T <TELL "Die Wagentür steht offen, schwingt aber immer wieder am Netz vorbei." CR>)>)
       (T <TELL "Die Stationstür steht schon offen." CR>)>>

<ROUTINE MSG-STATION-DOOR-KNOCK ()
 <TELL "Niemand drinnen wird antworten." CR>>
