;"Physical objects, scenery and their actions."

<OBJECT TRAM (IN BRIDGE) (DESCFCN TRAM-F) (ACTION TRAM-F)
 (DESC "Straßenbahn")
 (SYNONYM TRAM CARRIAGE PASSENGERS PEOPLE STRASSENBAHN BAHN PASSAGIERE)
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
 (SYNONYM RAILS RAIL RAILING TRACKS SCHIENEN SCHIENE SCHIENENSTRANG)
 (ADJECTIVE BENT BROKEN)>

<OBJECT CABLE (IN BRIDGE) (FLAGS NDESCBIT) (ACTION CABLE-F)
 (DESC "Kabel")
 (SYNONYM CABLE WIRE KABEL DRAHT)
 (ADJECTIVE OVERHEAD SAGGING)>

<OBJECT CONSOLE (IN RELAY) (FLAGS NDESCBIT) (ACTION CONSOLE-F)
 (DESC "Relaiskonsole")
 (SYNONYM CONSOLE RELAY LEVER SCREENS KONSOLE RELAISKONSOLE HEBEL)
 (ADJECTIVE RELAY MANUAL)>

<OBJECT MD-INSPECTION-LAMP (IN RELAY) (DESC "Prüflampe")
 (SYNONYM LAMP LIGHT SPOTLIGHT PRUEFLAMPE LAMPE) (ADJECTIVE INSPECTION HINGED WORK)
 (FLAGS NDESCBIT) (ACTION MD-INSPECTION-LAMP-F)>

<OBJECT SUPPLIES (IN RELAY) (FLAGS NDESCBIT) (ACTION KIT-F)
 (DESC "Notfallkoffer")
 (SYNONYM KIT KOFFER NOTFALLKOFFER)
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
 (SYNONYM BRIDGE BRUECKE)
 (ADJECTIVE MERIDIAN)>

<OBJECT STATION (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION STATION-F)
 (DESC "Relaisstation")
 (SYNONYM STATION BUILDING HALL RELAISSTATION BAHNHOF)
 (ADJECTIVE RELAY CONCRETE)>

<OBJECT STATION-DOOR (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION STATION-DOOR-F)
 (DESC "Stationstür")
 (SYNONYM DOOR DOORWAY TUR STATIONSTUR)
 (ADJECTIVE STATION STEEL)>

<OBJECT MD-FERRY-LINE (IN MD-FERRY-LANDING) (DESC "Fährleine")
 (SYNONYM LINE ROPE LEINE FAEHRLEINE) (ADJECTIVE FERRY)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-FERRY-LINE-F)>

<OBJECT MD-FERRY-HOOK (IN MD-X-PUMP-WALK) (DESC "Fährhaken")
 (SYNONYM HOOK CATCH HAKEN FAEHRHAKEN) (ADJECTIVE FERRY)
 (FLAGS TAKEBIT) (ACTION MD-FERRY-HOOK-F)>

<OBJECT MD-CLINIC-LEVER (IN MD-SIGNAL-CABIN) (DESC "Klinkhebel")
 (SYNONYM LEVER SIGNAL HEBEL KLINKHEBEL KLINIK) (ADJECTIVE CLINIC RED)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-CLINIC-LEVER-F)>

<OBJECT MD-MARKET-LEVER (IN MD-SIGNAL-CABIN) (DESC "Markthebel")
 (SYNONYM LEVER SIGNAL HEBEL MARKTHEBEL MARKT) (ADJECTIVE MARKET WHITE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-MARKET-LEVER-F)>

<OBJECT MD-MANIFEST (IN MD-QUAY) (DESC "Kaiverzeichnis")
 (SYNONYM MANIFEST REGISTER VERZEICHNIS KAIVERZEICHNIS) (ADJECTIVE QUAY)
 (FLAGS NDESCBIT READBIT) (ACTION MD-MANIFEST-F)>

<OBJECT MD-INCIDENT-BOARD (IN MD-TRIAGE) (DESC "Vorfallstafel")
 (SYNONYM BOARD STATUS TAFEL VORFALLSTAFEL) (ADJECTIVE INCIDENT)
 (FLAGS NDESCBIT READBIT) (ACTION MD-INCIDENT-BOARD-F)>

<OBJECT MD-INTERCOM (IN MD-AMBULANCE-BAY) (DESC "Gegensprechanlage")
 (SYNONYM INTERCOM SPEAKER GEGENSPRECHANLAGE LAUTSPRECHER SPRECHANLAGE) (ADJECTIVE BAY)
 (FLAGS NDESCBIT) (ACTION MD-INTERCOM-F)>

<OBJECT MD-HAND-PUMP (IN MD-AMBULANCE-BAY) (DESC "Handpumpe")
 (SYNONYM PUMP HANDPUMPE) (ADJECTIVE HAND)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-HAND-PUMP-F)>

<OBJECT MD-WARD-TROLLEY (IN MD-CLINIC-WARD) (DESC "Stationswagen")
 (SYNONYM TROLLEY STRETCHER WAGEN STATIONSWAGEN) (ADJECTIVE WARD)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-WARD-TROLLEY-F)>

<OBJECT MD-INSULATED-LINK (IN MD-CLINIC-WARD) (DESC "isolierte Verbindung")
 (SYNONYM LINK CONNECTOR VERBINDUNG ANSCHLUSS LEITUNG) (ADJECTIVE INSULATED CLINIC)
 (FLAGS TAKEBIT NDESCBIT) (ACTION MD-INSULATED-LINK-F)>

<OBJECT MD-RESCUE-BENCH (IN MD-MARKET-HALL) (DESC "Rettungsbank")
 (SYNONYM BENCH SEAT BANK RETTUNGSBANK) (ADJECTIVE RESCUE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-RESCUE-BENCH-F)>

<OBJECT MD-LOAD-BOARD (IN MD-MARKET-HALL) (DESC "Lastentafel")
 (SYNONYM BOARD SIGN TAFEL LASTENTAFEL) (ADJECTIVE LOAD)
 (FLAGS NDESCBIT READBIT) (ACTION MD-LOAD-BOARD-F)>

<OBJECT MD-ROOF-BEACON (IN MD-MARKET-ROOF) (DESC "Dachbake")
 (SYNONYM BEACON LIGHT BAKE DACHBAKE) (ADJECTIVE ROOF)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-ROOF-BEACON-F)>

<OBJECT MD-BUFFER-CELL (IN MD-MARKET-ROOF) (DESC "Pufferzelle")
 (SYNONYM CELL BATTERY ZELLE BATTERIE AKKU) (ADJECTIVE BUFFER MARKET)
 (FLAGS TAKEBIT NDESCBIT) (ACTION MD-BUFFER-CELL-F)>

<OBJECT MD-CIRCUIT-LEDGER (IN MD-HEIGHTS-STEPS) (DESC "Schaltungsbuch")
 (SYNONYM LEDGER RECORD BUCH SCHALTUNGSBUCH) (ADJECTIVE CIRCUIT)
 (FLAGS NDESCBIT READBIT) (ACTION MD-CIRCUIT-LEDGER-F)>

<OBJECT MD-BOOSTER-MOUNT (IN MD-BOOSTER-GALLERY) (DESC "Verstärkerhalter")
 (SYNONYM MOUNT SOCKET HALTER VERSTAERKERHALTER) (ADJECTIVE BOOSTER)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-BOOSTER-MOUNT-F)>

<OBJECT MD-BUFFER-SOCKET (IN MD-ACCUMULATOR) (DESC "Pufferbuchse")
 (SYNONYM SOCKET CONTACT BUCHSE PUFFERBUCHSE) (ADJECTIVE BUFFER)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-BUFFER-SOCKET-F)>

<OBJECT MD-CROSSOVER-HORN (IN MD-LOOKOUT) (DESC "Weichenhorn")
 (SYNONYM HORN SIGNAL WEICHENHORN) (ADJECTIVE CROSSOVER)
 (FLAGS NDESCBIT) (ACTION MD-CROSSOVER-HORN-F)>

<OBJECT MD-TRANSFER-DRUM (IN MD-TRANSFER-HOUSE) (DESC "Übertragungstrommel")
 (SYNONYM DRUM CONTROL TROMMEL UEBERTRAGUNGSTROMMEL) (ADJECTIVE TRANSFER)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-TRANSFER-DRUM-F)>

<OBJECT MD-INSPECTION-LATCH (IN MD-LINE-WALK) (DESC "Prüfriegel")
 (SYNONYM LATCH CATCH RIEGEL PRUEFRIEGEL) (ADJECTIVE SURVEY NARROW)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-INSPECTION-LATCH-F)>

<OBJECT MD-FEEDER-HANDSET (IN MD-FEEDER-LANDING) (DESC "Speisehörer")
 (SYNONYM HANDSET PHONE HOERER HÖRER SPEISEHOERER SPEISEHÖRER) (ADJECTIVE FEEDER)
 (FLAGS NDESCBIT) (ACTION MD-FEEDER-HANDSET-F)>

<OBJECT MD-INSPECTION-BENCH (IN MD-FEEDER-LANDING) (DESC "Beobachtungsbank")
 (SYNONYM BENCH TABLE BANK TISCH) (ADJECTIVE INSPECTION)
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

<OBJECT MD-RIVER-PENNANT (IN MD-X-DROWNED-READING-ROOM) (DESC "weiße Wimpel")
 (SYNONYM PENNANT FLAG CLOTH BUNTING WIMPEL FAHNE TUCH) (ADJECTIVE WHITE BLUE RIVER WET)
 (FLAGS TAKEBIT) (ACTION MD-RIVER-PENNANT-F)>

<OBJECT MD-X-FOOTBOLT (IN MD-X-PUMP-WALK) (DESC "roter Fußriegel")
 (SYNONYM FOOTBOLT BOLT RIEGEL FUSSRIEGEL) (ADJECTIVE RED)
 (FLAGS NDESCBIT) (ACTION MD-X-FOOTBOLT-F)>

<OBJECT MD-X-BASKET (IN MD-X-PUMP-WALK) (DESC "Weidenkorb")
 (SYNONYM BASKET HAMPER KORB WEIDENKORB) (ADJECTIVE WICKER)
 (FLAGS NDESCBIT) (ACTION MD-X-BASKET-F)>

<OBJECT MD-CAGE-CONTROL (IN MD-INSPECTION-CRADLE) (DESC "Fahrgriff")
 (SYNONYM HANDLE LEVER GRIFF HEBEL) (ADJECTIVE TRAVEL HOIST)
 (FLAGS NDESCBIT) (ACTION MD-CAGE-CONTROL-F)>

<OBJECT MD-CAGE-KEEPER (IN MD-INSPECTION-CRADLE) (DESC "Messingsicherung")
 (SYNONYM KEEPER CATCH FASTENER SICHERUNG) (ADJECTIVE BRASS TOOL)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 2) (ACTION MD-CAGE-KEEPER-F)>

<OBJECT MD-TOOL-CUP (IN MD-INSPECTION-CRADLE) (DESC "Werkzeugschale")
 (SYNONYM CUP HOLDER SCHALE) (ADJECTIVE TOOL)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 5) (ACTION MD-TOOL-CUP-F)>

<OBJECT MD-CHALK-TUBE (IN MD-TOOL-CUP) (DESC "Kreiderohr")
 (SYNONYM TUBE CHALK CARRIER ROHR KREIDE) (ADJECTIVE CHALK WHITE)
 (FLAGS TAKEBIT) (ACTION MD-CHALK-TUBE-F)>

<OBJECT MD-CAGE-PIN (IN MD-INSPECTION-CRADLE) (DESC "Haltestift")
 (SYNONYM PIN PEG STIFT BOLZEN) (ADJECTIVE RETAINING STEEL)
 (FLAGS TAKEBIT) (ACTION MD-CAGE-PIN-F)>

<OBJECT MD-HOIST-NET (IN MD-INSPECTION-CRADLE) (DESC "Sicherheitsnetz")
 (SYNONYM NET MESH NETZ) (ADJECTIVE SAFETY)
 (FLAGS CONTBIT OPENBIT) (CAPACITY 8) (DESCFCN MD-HOIST-NET-F)
 (ACTION MD-HOIST-NET-F)>

<OBJECT MD-SORTING-HOOKS (IN MD-SORTING-LOFT) (DESC "Kleiderhaken")
 (SYNONYM HOOK HOOKS PEGS HAKEN BOLZEN) (ADJECTIVE COAT SORTING)
 (FLAGS PLURALBIT NDESCBIT) (ACTION MD-SORTING-HOOKS-F)>

<OBJECT MD-WET-CLOTHESLINE (IN MD-SORTING-LOFT) (DESC "Wäscheleine")
 (SYNONYM LINE CLOTHESLINE CORD LEINE SCHNUR) (ADJECTIVE WET LAUNDRY)
 (FLAGS NDESCBIT) (ACTION MD-WET-CLOTHESLINE-F)>

<OBJECT MD-COAT-CLAIM (IN MD-SORTING-LOFT) (DESC "Mantelschein")
 (SYNONYM CLAIM TICKET SLIP SCHEIN ZETTEL) (ADJECTIVE COAT WET BLUE PAPER)
 (FLAGS NDESCBIT READBIT TAKEBIT) (ACTION MD-COAT-CLAIM-F)>

<OBJECT MD-RETURN-CLIPS (IN MD-SORTING-LOFT) (DESC "Rückgabeclips")
 (SYNONYM CLIP CLIPS KLAMMER KLAMMERN) (FLAGS NDESCBIT CONTBIT OPENBIT)
 (CAPACITY 2) (ACTION MD-RETURN-CLIPS-F)>

<OBJECT MD-BELL-MOULD (IN MD-BELL-BENCH) (DESC "Glockenform")
 (SYNONYM MOULD MOLD VISE JAWS FORM) (ADJECTIVE BELL EMPTY)
 (FLAGS NDESCBIT) (ACTION MD-BELL-MOULD-F)>

<OBJECT MD-PRACTICE-BELL (IN MD-BELL-BENCH) (DESC "Übungsglocke")
 (SYNONYM BELL CHIME GLOCKE LAEUTEL GELAEUTEL) (ADJECTIVE PRACTICE LITTLE BRASS)
 (FLAGS TAKEBIT CONTBIT OPENBIT) (CAPACITY 2) (ACTION MD-PRACTICE-BELL-F)>

<OBJECT MD-FELT-PAD (IN MD-BELL-BENCH) (DESC "Filzstreifen")
 (SYNONYM PAD FELT CRESCENT FILZ STREIFEN HALBMOND) (ADJECTIVE FELT GREY GRAY)
 (FLAGS TAKEBIT) (ACTION MD-FELT-PAD-F)>

<OBJECT MD-REHEARSAL-HOOK (IN MD-COMMON-LANDING) (DESC "Glockenhaken")
 (SYNONYM HOOK HANGER HAKEN) (ADJECTIVE LOW BELL)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 10)
 (ACTION MD-REHEARSAL-HOOK-F)>

<OBJECT MD-REHEARSAL-CURTAIN (IN MD-COMMON-LANDING) (DESC "Probenvorhang")
 (SYNONYM CURTAIN CLOTH DRAPE VORHANG TUCH) (FLAGS NDESCBIT) (ACTION MD-REHEARSAL-CURTAIN-F)>

<OBJECT MD-TURN-GATE (IN MD-TURN-ARCH) (DESC "Wendetor")
 (SYNONYM GATE LATCH TOR RIEGEL) (ADJECTIVE TURN LOW)
 (FLAGS NDESCBIT) (ACTION MD-TURN-GATE-F)>

<OBJECT MD-SIGNAL-ARM (IN MD-TURN-ARCH) (DESC "Signalausleger")
 (SYNONYM ARM SIGNAL POST BRACKET AUSLEGER HALTER) (ADJECTIVE SIGNAL IRON)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 2) (ACTION MD-SIGNAL-ARM-F)>

<OBJECT MD-HANDOVER-SLATE (IN MD-HANDOVER-PORCH) (DESC "Übergabetafel")
 (SYNONYM SLATE BOARD TAFEL BRETT) (ADJECTIVE HANDOVER CHALK)
 (FLAGS NDESCBIT READBIT) (ACTION MD-HANDOVER-SLATE-F)>

<OBJECT MD-SUPPLY-WELL (IN MD-HANDWHEEL-ARCH) (DESC "eingelassene Luke")
 (SYNONYM HATCH RECESS WELL LUKE AUSSPARUNG SCHACHT) (FLAGS NDESCBIT CONTBIT OPENBIT)
 (CAPACITY 20) (ACTION MD-SUPPLY-WELL-F)>

<OBJECT MD-RESCUE-COT (IN MD-SUPPLY-WELL) (DESC "Rettungsbett")
 (SYNONYM COT STRETCHER BED TRAGE LIEGE BETT) (ADJECTIVE RESCUE CANVAS)
 (FLAGS NDESCBIT VEHBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 16)
 (ACTION MD-RESCUE-COT-F)>

<OBJECT MD-COT-BRAKE (IN MD-RESCUE-COT) (DESC "Fußbremse")
 (SYNONYM BRAKE PEDAL BREMSE) (ADJECTIVE FOOT)
 (FLAGS NDESCBIT) (ACTION MD-COT-BRAKE-F)>

<OBJECT MD-DOOR-STEM (IN MD-HANDWHEEL-ARCH) (DESC "quadratischer Schaft")
 (SYNONYM STEM SPINDLE SOCKET SHAFT SPINDEL BUCHSE WELLE) (ADJECTIVE SQUARE DOOR)
 (FLAGS NDESCBIT CONTBIT OPENBIT TURNBIT) (CAPACITY 6)
 (ACTION MD-DOOR-STEM-F)>

<OBJECT MD-UNDERBRIDGE-DOOR (IN MD-HANDWHEEL-ARCH) (DESC "Unterbrückentür")
 (SYNONYM DOOR BAR ESCAPE TUR STANGE FLUCHT) (ADJECTIVE UNDERBRIDGE BARRED HEAVY LOW)
 (FLAGS NDESCBIT DOORBIT) (ACTION MD-UNDERBRIDGE-DOOR-F)>

<ROUTINE MD-RESCUE-STRAP-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL "Ein orangefarbener " D ,MD-RESCUE-STRAP " liegt neben der Schiene." CR>)
       (.CONTEXT <RFALSE>)
       (<NOT <EQUAL? ,PRSO ,MD-RESCUE-STRAP>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (<MD-STRAP-TAUT?>
               <TELL "Der Gurt hält die Straßenbahn an der Schiene fest. Das Oberkabel ruckt nicht mehr, wenn der Wagen sich bewegt." CR>)
              (T <TELL "Der Gurt hat an jedem Ende einen Haken. Einer passt an die Schienen." CR>)>)
       (<AND <MD-STRAP-TAUT?> <VERB? TAKE UNTIE>>
        <COND (,RESCUED <TELL "'s Griffstange. Der andere könnte sich um eine der unversehrten " ,PERIOD>)
              (<ITAKE> <TELL " klemmen" ,PERIOD>)>
        <RTRUE>)
       (<VERB? TIE PUT-ON>
        <COND (,RESCUED <TELL "Lass den Gurt für die Reparaturmannschaft an Ort und Stelle" ,PERIOD>)
              (<NOT <EQUAL? ,PRSI ,RAILS>>
               <TELL "Du löst den Gurt. Die Straßenbahn schwankt wieder" ,PERIOD>)
              (<MD-STRAP-TAUT?> <TELL "Die Passagiere sind in Sicherheit. Lass die Straßenbahn für die Reparaturmannschaft" ,PERIOD>)
              (<NOT <HELD? ,MD-RESCUE-STRAP>> <TELL "Der Gurt braucht etwas Stabiles, das nicht mit der Straßenbahn mitschwingt" ,PERIOD>)
              (T <MOVE ,MD-RESCUE-STRAP ,RAILS>
                 <FSET ,MD-RESCUE-STRAP ,NDESCBIT>
                 <TELL "Du befestigst den Gurt. Die Straßenbahn schwingt nicht mehr." CR>)>)
       (<VERB? USE> <TELL "Heb zuerst den orangefarbenen Gurt auf" ,PERIOD>)>>

<ROUTINE TRAM-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (,RESCUED <TELL "Die leere " D ,TRAM " hängt noch über dem Fluss.">)
              (<MD-STRAP-TAUT?> <TELL "Der Gurt hält die gestrandete " D ,TRAM " ruhig.">)
              (T <TELL "Die Straßenbahn voller Passagiere schwingt über dem Fluss.">)>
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
       (<VERB? TAKE CLIMB-ON CLIMB-FOO THROUGH USE>
        <COND (,RESCUED <MSG-TRAM-RESCUE-RESCUED>)
              (T <MSG-TRAM-TRY-RESCUE>)>)
       (<VERB? RPG-RESCUE PULL MOVE RAISE>
        <COND (,RESCUED <MSG-TRAM-RESCUE-RESCUED>)
              (<MD-STRAP-TAUT?>
               <SETG RESCUED T>
               <MOVE ,MD-YELLOW-BOY ,MD-HANDOVER-PORCH>
               <SCORE-UPD 5>
               <MSG-TRAM-RESCUED-NOW>)
              (T <TELL "Die Straßenbahn schwankt zu heftig, um die Passagiere zu erreichen. Jeder Windstoß trägt den Wagen weiter vom Netz weg." CR>)>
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

<ROUTINE MD-INSPECTION-LAMP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-INSPECTION-LAMP>> <RFALSE>)
       (<VERB? EXAMINE LOOK-BEHIND>
        <COND (,MD-LAMP-AIMED
               <TELL "Sein helles Oval liegt an der gegenüberliegenden Wand. Das Scharnier kann zurück zur Tür schwingen" ,PERIOD>)
              (T <TELL "Es wirft ein scharfes Oval über die Schwelle. Das rote Auge der Drohne zuckt bei jedem Regenstrahl zum Lichtstrahl. Die Lampe dreht sich auf einem Scharnier" ,PERIOD>)>)
       (<AND <VERB? MOVE PUSH TURN> <NOT ,PRSI>>
        <COND (,MD-LAMP-AIMED
               <SETG MD-LAMP-AIMED <>>
               <TELL "Du schwingst die Lampe zurück zur Tür.">
               <COND (<NOT ,DISABLED> <TELL " Die Drohne verlässt die Wand und hängt wieder vor dem Hebel.">)>
               <CRLF>)
              (T <SETG MD-LAMP-AIMED T>
                 <TELL "Du schwingst die Lampe zur gegenüberliegenden Wand. Der Lichtfleck gleitet über den Beton.">
                 <COND (<NOT ,DISABLED>
                        <TELL " Das rote Auge folgt ihm, bleibt dann dort und durchsucht die Wand. Der Hebel ist frei.">)>
                 <CRLF>)>
        <RTRUE>)
       (<VERB? TAKE> <TELL "Sie ist an der Wand befestigt, aber das Scharnier bewegt sich" ,PERIOD>)>>

<ROUTINE CONSOLE-F ("AUX" DISTRACTED)
 <COND (<NOT <EQUAL? ,PRSO ,CONSOLE>> <RFALSE>)
       (<VERB? EXAMINE OPEN LOOK-INSIDE SEARCH>
        <MSG-CONSOLE-EXAMINE>
        <COND (<MD-DRONE-WATCHING-WALL?>
               <TELL " Die Drohne beobachtet das Licht an der gegenüberliegenden Wand. Du kannst den Hebel erreichen, während sie wegschaut" ,PERIOD>)
              (<NOT ,DISABLED> <MSG-CONSOLE-EXAMINE-NOT-DISABLED> <CRLF>)
              (T <CRLF>)>)
       (<VERB? RUB LISTEN> <MSG-CONSOLE-RUB>)
       (<VERB? TAKE> <MSG-CONSOLE-TAKE>)
       (<VERB? RPG-ATTACK> <MSG-CONSOLE-ATTACK>)
       (<VERB? RPG-DISABLE PULL MOVE PUSH TURN USE>
        <COND (,MD-CLEAR
               <MD-CITY-ENDING>
               <MSG-CONSOLE-WIN>
               <FINISH>)
              (,MD-RELAY
               <TELL "Das Relais wartet auf die Freigabe der Stadt. Zwei Bezirksleitungen zeigen noch Rot auf dem Tableau." CR>)
              (<OR ,DISABLED <SET DISTRACTED <MD-DRONE-WATCHING-WALL?>>>
               <COND (.DISTRACTED
                      <TELL "Du erreichst den Hebel, während die Drohne die Wand durchsucht. Als die Umgehung übernimmt, klappt sie ihre Rotoren ein und setzt sich ohne Schuss auf den Boden" ,PERIOD>)>
               <SETG DISABLED T>
               <SETG MD-RELAY T>
               <SCORE-UPD 5>
               <TELL "Die Konsole erwacht. Der letzte Befehl des Wächters lautete, das Relais zu halten, bis die Straßen frei waren. Zwei Bezirksleitungen zeigen noch Rot auf dem Tableau." CR>
               <RTRUE>)
              (T <TELL "Die Drohne blockiert deine Hand. Ihr Betäubungsstrahl leuchtet auf und du taumelst zurück." CR>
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

<ROUTINE MD-FERRY-LINE-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,MD-FERRY-HOOK> <EQUAL? ,PRSI ,MD-FERRY-LINE>>
        <COND (,MD-LINE <TELL "Die Fähre ist bereits gesichert." CR>)
              (T <MOVE ,MD-FERRY-HOOK ,MD-FERRY-LINE>
                 <SETG MD-LINE T>
                 <SCORE-UPD 3>
                 <TELL "Sie fangen die lose Öse mit dem Haken. Das Boot liegt an. Jetzt können Sie MATROSIN RETTEN." CR>)>)
       (<AND <VERB? EXAMINE PULL MOVE> <EQUAL? ,PRSO ,MD-FERRY-LINE>>
        <COND (,MD-LINE <TELL "Die Leine hält die Fähre am Anleger." CR>)
              (T <TELL "Die Leine braucht einen Fährhaken. Stecken Sie den Haken in die Fährleine, um das Boot zu halten." CR>)>)>>

<ROUTINE MD-FERRY-HOOK-F ()
 <COND (<AND <VERB? TAKE> <IN? ,MD-FERRY-HOOK ,MD-FERRY-LINE>>
        <TELL "Lassen Sie den Haken in der Leine. Er hält die Fähre." CR>)
       (<VERB? EXAMINE>
        <TELL "Der Haken greift in die Öse am Ende einer Fährleine. In die Leine eingehängt, kann er das Boot gegen den Anleger halten." CR>)>>

<ROUTINE MD-CLINIC-LEVER-F ()
 <MD-SEND-CREW 1>>

<ROUTINE MD-MARKET-LEVER-F ()
 <MD-SEND-CREW 2>>

<ROUTINE MD-SEND-CREW (ROUTE)
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? .ROUTE 1> <TELL "Dieses Signal schickt Inez' Mannschaft zur Klinik. Sie können die Aufnahmerampe hochziehen, während Sie drinnen arbeiten." CR>)
              (T <TELL "Dieses Signal schickt Inez' Mannschaft zum Markt. Sie können den Wagen sichern und den Lagergang freimachen." CR>)>
        <TELL "Die Mannschaft kann einen Einsatz annehmen. Der andere Bezirk hat einen manuellen Durchweg." CR>)
       (<VERB? PULL PUSH MOVE TURN USE>
        <COND (,MD-CREW <TELL "Die Mannschaft ist bereits im Einsatz. Der andere Bezirk hat einen manuellen Durchweg." CR>)
              (<NOT ,MD-FERRY> <TELL "Sie brauchen eine Mannschaft für dieses Signal. Retten Sie zuerst die Matrosin an der Fähranlegestelle." CR>)
              (T
               <MD-DISPATCH-CREW .ROUTE>
               <COND (<EQUAL? .ROUTE 1> <TELL "Inez antwortet vom Kai. Ihre Mannschaft ist auf dem Weg zur Klinik. Wenn Sie dort ankommen, nutzen Sie das Sprechgerät an der Bucht, um den Rampenaufzug zu koordinieren." CR>)
                     (T <TELL "Inez antwortet vom Kai. Ihre Mannschaft ist auf dem Weg zum Markt. Wenn Sie dort ankommen, ziehen Sie die Karrensperre, während die Mannschaft die Last hält." CR>)>)>)>>

<ROUTINE MD-MANIFEST-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,MD-FERRY> <TELL "Es ist ein Platz für die Matrosin der Fähre frei. Ihr Boot liegt noch am Anleger." CR>)
              (<NOT ,MD-CREW> <TELL "Inez hat sich eingetragen und wartet im Signalhäuschen auf Ihre Entscheidung." CR>)
              (T <COND (<NOT ,MD-MANIFEST-READ> <SCORE-UPD 1>)>
                 <SETG MD-MANIFEST-READ T>
                 <TELL "Inez hat sich eingetragen. Ihre Notizen besagen, dass Mara die Klinik zusammenhält und Tomas sich um den Markt kümmert. Die Klinik hat ihre Patienten auf den Wagen verlegt. Der Markt braucht etwas, um die letzte Lücke unter den Marktständen zu überbrücken." CR>)>)>>

<ROUTINE MD-INCIDENT-BOARD-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "Mannschaft: ">
        <COND (<EQUAL? ,MD-CREW 1> <TELL "Klinik">)
              (<EQUAL? ,MD-CREW 2> <TELL "Markt">)
              (T <TELL "wartet auf ein Signal">)>
        <COND (<AND ,MD-CREW <L? ,MD-CREW-PHASE 3>>
               <TELL " (unterwegs)">)>
        <TELL ". Klinikdach: ">
        <COND (,MD-CLINIC-REPORT <TELL "gemeldet">) (T <TELL "unbestätigt">)>
        <TELL ". Marktdach: ">
        <COND (,MD-MARKET-REPORT <TELL "gemeldet">) (T <TELL "unbestätigt">)>
        <TELL "." CR>)>>

<ROUTINE MD-INTERCOM-F ()
 <COND (<VERB? EXAMINE LISTEN> <TELL "Das Sprechgerät verbindet zur Rampenmannschaft. Benutzen Sie es, um sie zu bitten, die Rampe anzuheben." CR>)
       (<VERB? USE PUSH TALK RPG-POWER>
        <COND (<AND ,MD-CLINIC ,MD-RAMP <NOT ,MD-CLINIC-REPORT>>
               <SETG MD-CLINIC-REPORT T>
               <SCORE-UPD 1>
               <TELL "Die Klinik meldet über das Sprechgerät: Alle Patienten sind in Sicherheit. Eine Stimme aus den Höhen bestätigt die Meldung. Die Station kann nun ihre isolierte Verbindung abgeben." CR>
               <MD-CHECK-ROOFS>)
              (,MD-CLINIC-REPORT <TELL "Die Klinik hat bereits Entwarnung gegeben. Mara hält die Leitung für den Markt offen." CR>)
              (,MD-RAMP <TELL "»Die Rampe ist oben. Mara hat die Station«, antwortet jemand." CR>)
              (<AND <EQUAL? ,MD-CREW 1> <G=? ,MD-CREW-PHASE 3>>
               <SETG MD-RAMP T>
               <SCORE-UPD 3>
               <TELL "Inez antwortet durch das Sprechgerät. Die Mannschaft hebt die Rampe gemeinsam an. Sie hören Mara, wie sie einen Weg für den ersten Wagen freimacht." CR>)
              (<EQUAL? ,MD-CREW 1>
               <TELL "Schritte am anderen Ende. Die Mannschaft ist noch unterwegs. Sie können die Rampe stattdessen mit der Handpumpe anheben, statt zu warten." CR>)
              (T <TELL "»Noch niemand an der Hebebühne«, sagt Mara. »Drehen Sie hier in der Bucht die Handpumpe, und ich treffe Sie drinnen.«" CR>)>)>>

<ROUTINE MD-HAND-PUMP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Handpumpe hebt die Aufnahmerampe von der Bucht aus an. Ihr Griff ist in Reichweite." CR>)
       (<VERB? TURN USE MOVE PULL PUSH>
        <COND (,MD-RAMP <TELL "Die Rampe ist oben und hält." CR>)
              (T <SETG MD-RAMP T>
                 <SCORE-UPD 3>
                 <TELL "Sie betätigen die Pumpe, bis die Rampe bündig mit dem Boden liegt. Mara ruft, dass sie jetzt einen Wagen darüberfahren kann." CR>)>)>>

<ROUTINE MD-WARD-TROLLEY-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Wagen hat eine Sperre am äußeren Rad. Schiebe sie vor dem Transport der Patienten hinein." CR>)
       (<VERB? PUSH MOVE TURN USE>
        <COND (,MD-TROLLEY <TELL "Der Wagen ist unter Kontrolle." CR>)
              (T <SETG MD-TROLLEY T>
                 <SCORE-UPD 3>
                 <TELL "Du schiebst die Sperre am äußeren Rad hinein. Der Wagen dreht sich von der offenen Kante weg." CR>)>)>>

<ROUTINE MD-INSULATED-LINK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Klinikverbindung ist Teil der Einspeisung. Lass sie eingesetzt." CR>)>>

<ROUTINE MD-LOAD-BOARD-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,MD-LOAD> <SCORE-UPD 3>)>
        <SETG MD-LOAD T>
        <TELL "Eine Kreidezeichnung zeigt den beladenen Wagen, der am Rad abgestützt ist, bevor die Sperre gelöst wird. Ohne etwas unter dem Rad rollt das volle Gewicht frei." CR>)>>

<ROUTINE MD-RESCUE-BENCH-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Bank reicht von der hohen Reihe bis zum trockenen Boden, wenn Sie sie aufstellen." CR>)
       (<VERB? MOVE PUSH PULL TURN USE>
        <COND (,MD-BENCH <TELL "Die Bank steht bereits stabil unter den Ständen." CR>)
              (T <SETG MD-BENCH T>
                 <SCORE-UPD 2>
                 <TELL "Die Bank kommt auf ihren Beinen zu stehen, nah genug, damit zwei Personen eine dritte beim Herabsteigen stützen können." CR>)>)>>

<ROUTINE MD-BUFFER-CELL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Zelle hält eine Last. Lass sie eingesetzt." CR>)>>

<ROUTINE MD-ROOF-BEACON-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Leuchtfeuer ist die Verbindung des Markts zu den Höhen. Sein Griff ist kalt und steif." CR>)
       (<VERB? MOVE PULL PUSH TURN USE>
        <COND (,MD-MARKET-REPORT <TELL "Das Leuchtfeuer meldet den Markt als frei." CR>)
              (<NOT ,MD-MARKET> <TELL "Tomas zählt noch die Menschen in der Halle. Das Leuchtfeuer würde einen leeren Markt signalisieren." CR>)
              (T <SETG MD-MARKET-REPORT T>
                 <SCORE-UPD 1>
                 <TELL "Das Leuchtfeuer blitzt über die Dächer. Die Höhen wiederholen das Signal. Tomas sagt leise das Wort »alle«, als hätte er soeben diese Zahl erreicht." CR>
                 <MD-CHECK-ROOFS>)>)>>

<ROUTINE MD-CIRCUIT-LEDGER-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,MD-LEDGER> <SCORE-UPD 1>)>
        <SETG MD-LEDGER T>
        <TELL "Die Klinik hat einen isolierten Verbinder für den Höhenverstärkerhalter geschickt. Die Marktzelle gehört in die Akkumulatorenhalle. Sobald beide drin sind, horchen Sie am Aussichtspunkt auf eine Antwort. Die Antwort sagt Ihnen, wann Sie die Übergabetrommel drehen sollen." CR>)>>

<ROUTINE MD-BOOSTER-MOUNT-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,MD-BOOSTER-MOUNT>>
        <COND (<EQUAL? ,PRSO ,MD-BUFFER-CELL> <TELL "Die Pufferzelle gehört in die Akkumulatorenhalle im Norden. Dieser Halter nimmt nur den Klinikverbinder." CR>)
              (<NOT <EQUAL? ,PRSO ,MD-INSULATED-LINK>> <TELL "Der Halter nimmt nur den isolierten Verbinder der Klinik." CR>)
              (,MD-LINK <TELL "Der Klinikverbinder sitzt." CR>)
              (<NOT ,MD-LEDGER> <TELL "Prüfen Sie das Schaltungsbuch an der Höhentreppe, bevor Sie den Verbinder einsetzen." CR>)
              (T <SETG MD-LINK T>
                 <SCORE-UPD 3>
                 <MOVE ,MD-INSULATED-LINK ,MD-BOOSTER-MOUNT>
                 <TELL "Der Klinikverbinder sitzt in seinem Halter. Warmes Licht breitet sich in Richtung Klinikdach aus." CR>)>)
       (<VERB? EXAMINE>
        <COND (,MD-LINK <TELL "Der Klinikverbinder sitzt. Ein gleichmäßiges Licht umrahmt den Halter." CR>)
              (T <TELL "Jemand hat einen sauberen Kreis um die leere Buchse geputzt. Sie nimmt den isolierten Verbinder der Klinik." CR>)>)>>

<ROUTINE MD-BUFFER-SOCKET-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,MD-BUFFER-SOCKET>>
        <COND (<EQUAL? ,PRSO ,MD-INSULATED-LINK> <TELL "Der isolierte Verbinder gehört in die Verstärkergalerie im Süden. Diese Buchse nimmt nur die Pufferzelle." CR>)
              (<NOT <EQUAL? ,PRSO ,MD-BUFFER-CELL>> <TELL "Die Buchse nimmt nur die Pufferzelle des Markts." CR>)
              (,MD-BUFFER <TELL "Die Marktzelle sitzt." CR>)
              (<NOT ,MD-LEDGER> <TELL "Prüfen Sie das Schaltungsbuch an der Höhentreppe, bevor Sie die Zelle einsetzen." CR>)
              (T <SETG MD-BUFFER T>
                 <SCORE-UPD 3>
                 <MOVE ,MD-BUFFER-CELL ,MD-BUFFER-SOCKET>
                 <TELL "Die Pufferzelle fällt in die Buchse und übernimmt die Last. Der Raum hält sein Licht durch die nächste Böe." CR>)>)
       (<VERB? EXAMINE>
        <COND (,MD-BUFFER <TELL "Die Pufferzelle des Markts hält es durch die Böen stabil." CR>)
              (T <TELL "Die Buchse flackert bei jeder Böe. Sie nimmt die geladene Pufferzelle vom Markt." CR>)>)>>

<ROUTINE MD-CROSSOVER-HORN-F ()
 <COND (<VERB? LISTEN EXAMINE USE>
        <COND (<NOT <AND ,MD-LINK ,MD-BUFFER>>
               <TELL "Sie hören den Wind und ein dünnes Pfeifen. Das Horn überträgt die Antworten der Mannschaften, sobald Verstärker und Akkumulator bereit sind." CR>)
              (T <SETG MD-HORN T>
                 <SCORE-UPD 3>
                 <COND (<EQUAL? ,MD-CREW 1>
                        <TELL "Mara kommt zuerst durch. Sie hält Inez' Funkgerät. »Die Klinik ist frei. Warten Sie auf Tomas.« Eine zweite Stimme antwortet vom Markt. Beide Dächer sind bereit." CR>)
                       (T <TELL "Tomas kommt zuerst auf Inez' Funkgerät. »Der Markt ist frei. Geben Sie Mara einen Moment.« Dann antwortet die Klinik. Beide Dächer sind bereit." CR>)>
                 <TELL "Die beiden kurzen Töne sind das Zeichen: Dreh jetzt die Übertragungstrommel." CR>)>)>>

<ROUTINE MD-TRANSFER-DRUM-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Trommel überträgt den aktiven Stromkreis zum Haupteinspeiser. Das Aussichtshorn übermittelt das Bereitschaftssignal der Mannschaften." CR>)
       (<VERB? TURN MOVE PULL PUSH USE>
        <COND (,MD-TRANSFER <TELL "Der Haupteinspeiser hält stabil." CR>)
              (<NOT ,MD-HORN> <TELL "Horchen Sie am Aussichtspunkt, bevor Sie übertragen. Sie brauchen Meldungen von beiden Dächern." CR>)
              (T <SETG MD-TRANSFER T>
                 <SCORE-UPD 3>
                 <TELL "Die Trommel greift beim zweiten Ton. Der Einspeiser hält unter Last. Geh östlich am Leitungsweg entlang zum Prüfriegel." CR>)>)>>

<ROUTINE MD-INSPECTION-LATCH-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Prüfriegel hält den Einspeisungsweg geschlossen, solange der Stromkreis ungeprüft ist." CR>)
       (<VERB? OPEN MOVE PUSH PULL USE>
        <COND (,MD-LATCH <TELL "Der Einspeisungsweg ist bereits frei." CR>)
              (<NOT ,MD-TRANSFER> <TELL "Testen Sie den Einspeiser zuerst mit der Übergabetrommel." CR>)
              (T <SETG MD-LATCH T>
                 <SCORE-UPD 3>
                 <TELL "Der Riegel hebt sich. Der Einspeisungsweg ist bis zur Anlegestelle vollständig frei." CR>)>)>>

<ROUTINE MD-FEEDER-HANDSET-F ()
 <COND (<VERB? EXAMINE LISTEN> <TELL "Benutzen Sie das Handgerät, um der Übergabestation mitzuteilen, dass Sie den Einspeiser geprüft haben. Die Übergabebelegschaft öffnet die Treppe nach unten." CR>)
       (<VERB? USE TALK PUSH>
        <COND (,MD-CLEAR <TELL "Die Übergabestation ist für Sie bereit. Die Treppe nach unten zur Konsole ist frei." CR>)
              (T <SETG MD-CLEAR T>
                 <SCORE-UPD 3>
                 <TELL "»Beide Bezirke sicher, Einspeiser stabil«, melden Sie der Leitstelle. Die Treppe zur Übergabestation öffnet sich. An der Konsole können Sie die Stadt wieder ins Netz bringen." CR>)>)>>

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
       (<VERB? MOVE PULL> <TELL "Du hebst eine Handvoll Kette. Das Ticken des Pollers hört auf, bis du sie zurücklegst." CR>)
       (<VERB? RUB> <TELL "Schwarzes Fett bleibt an deinem Handschuh. Jemand hat das vor dem Regen geölt." CR>)>>

<ROUTINE MD-X-SLATE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SLATE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Kreidestriche enden bei einer kleinen Zeichnung des Pumpwegs." CR>)
       (<VERB? READ>
        <SETG MD-X-RIVER-READY T>
        <SETG MD-GAUGE T>
        <TELL "Der letzte Eintrag gilt für eine steigende Flut: Hebe den roten Fußriegel, damit das Pumpbecken abläuft und die Fährplattform bis zum Anleger steigt." CR>)
       (<VERB? RUB> <TELL "Der Regen hat alles abgewaschen, außer den tiefen Linien im Stein." CR>)>>

<ROUTINE MD-RIVER-PENNANT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-RIVER-PENNANT>> <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "Das weiße Tuch ist von hier aus klar zu sehen, aber du kannst gerade noch eine Ausbesserung in der Ecke sehen, in einer anderen Farbe als der Rest." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Das Wasser hat nicht alles Weiße ausgewaschen. Eine Ecke ist mit blauem Faden vernäht, Schlaufe und alles, von jemandem, der damit gerechnet hat, es wieder zu benutzen." CR>)>>

<ROUTINE MD-X-FOOTBOLT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-FOOTBOLT>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,MD-X-RIVER-OPEN <TELL "Der Übergang ist offen und hält." CR>)
              (T <TELL "Der Fußbolzen hält das Pumpentor geschlossen. Die Gezeitentafel im Lesesaal zeigt an, wann es sicher ist, ihn zu heben." CR>)>)
       (<VERB? MOVE PULL USE>
        <COND (,MD-X-RIVER-OPEN <TELL "Der Übergang ist bereits offen." CR>)
              (<NOT ,MD-X-RIVER-READY> <TELL "Überprüfe zuerst die Gezeitentafel im Lesesaal." CR>)
              (T <SETG MD-PLATFORM T>
                 <SETG MD-X-RIVER-OPEN T>
                 <SCORE-UPD 3>
                 <TELL "Der rote Fußriegel steigt hoch und bleibt oben. Das Pumpbecken läuft leer, und die Fährplattform steigt bis zum Anleger." CR>)>)
       (<VERB? LISTEN> <TELL "Unter dem Tor hörst du Wasser, das ohne Unterbrechung fließt." CR>)>>

<ROUTINE MD-X-BASKET-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BASKET>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Eine alte Schnur hält den Korb außer Reichweite kleinerer Wellen." CR>)
       (<VERB? SEARCH> <TELL "Drinnen sind lose Federn und eine einzelne hölzerne Wäscheklammer. Nichts Wertvolles, es sei denn, du bist ein Vogel." CR>)
       (<VERB? MOVE PULL> <TELL "Du ziehst es aus der Gischt; die Schnur läuft zurück, sobald du loslässt." CR>)>>

<ROUTINE MD-CHECK-ROOFS ()
 <COND (<AND ,MD-CLINIC-REPORT ,MD-MARKET-REPORT <NOT ,MD-ROOFS>>
        <SETG MD-ROOFS T>
        <SCORE-UPD 2>
        <TELL "Beide Dächer haben sich gemeldet. Die Treppe hinauf von der Triagekreuzung ist frei." CR>)>
 <RTRUE>>

<ROUTINE MD-EXTRA-ENDING ()
 <COND (,MD-X-RIVER-OPEN <TELL "Unter der Brücke hängt die Fährenbesatzung Decken den gesamten trockenen Pumpweg entlang." CR>)>
 <COND (,MD-X-CLINIC-OPEN <TELL "Beim Dachübergang ruft ein Elternteil ein Kind beim einzigen Namen, der laut genug ist, um über den Regen zu reichen." CR>)>
 <COND (,MD-X-MARKET-OPEN <TELL "Auf dem Kühlhausübergang trägt jemand Brot hoch. Von hier aus sieht es wie eine Laterne aus." CR>)>
 <COND (,MD-X-CIVIC-OPEN <TELL "Eine Reihe kleiner Kreidesonnen führt die Schutzraumfreiwilligen bis zur Kreuzung." CR>)>
 <COND (,MD-X-HEIGHTS-OPEN <TELL "Der erste Schutzraumzettel hat zwei verschwommene Ohren, die neben dem Datum gestempelt sind." CR>)>>

<ROUTINE MD-CHALK-TUBE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Das Rohr hält eine schmale Stange Vermessungskreide trocken. Eine flache Stelle auf einer Seite würde verhindern, dass sie auf der oberen Vermessungsbank rollt." CR>)>>

<ROUTINE MD-CAGE-PIN-F ()
 <COND (<VERB? EXAMINE>
        <TELL "OPT" CR>)>>

<ROUTINE MD-PRACTICE-BELL-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-PRACTICE-BELL> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-FELT-PAD>>
               <TELL "Nur der Filzhalbmond passt unter den Glockenrand." CR>)
              (<IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>
               <TELL "Der Filzhalbmond liegt bereits um den Rand." CR>)
              (T <MOVE ,MD-FELT-PAD ,MD-PRACTICE-BELL>
                 <TELL "Der Filzhalbmond schmiegt sich um den Rand, ohne den Klöppel zu blockieren." CR>)>)
       (<VERB? EXAMINE>
        <TELL "Eine kleine Probenglocke mit glattem Griff. Der Rand ist blankes Metall." CR>
        <MD-NOTICE-PRACTICE-BELL>)
       (<VERB? LISTEN>
        <TELL "Ein klarer Ton mit einer scharfen Kante am Ende." CR>)
       (<VERB? RING KNOCK>
        <COND (<NOT <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
               <TELL "Der blanke Rand erzeugt einen dünnen, scharfen Ton. Er wäre in der Klinik zu durchdringend." CR>)
              (<NOT <EQUAL? ,HERE ,MD-COMMON-LANDING>>
               <TELL "Der Filz dämpft den Ton. Mina kann ihn von hier aus nicht hören." CR>)
              (T <SETG MD-PRACTICE-HEARD T>
                 <TELL "Der Filz nimmt dem Rand die Schärfe. Mina schlägt die Glocke einmal tief an und wartet, bis du ihre Schritte auf dem Podest hörst." CR>)>)>>

<ROUTINE MD-FELT-PAD-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Es ist ein Halbmond aus Filz mit gerade genug Federkraft, um unter den Rand einer kleinen Glocke zu passen." CR>)>>

<ROUTINE MD-SORTING-HOOKS-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Jeder Haken hat zwei Zettel: eine Nummer für den Mantel und einen Namen für die Person. Ein leerer Haken hat noch einen blauen Faden um seinen Hals." CR>)
       (<VERB? PULL MOVE>
        <TELL "Der leere Haken wackelt, und Jude fängt ihn ohne hinzuschauen auf. Er hat das die ganze Nacht so gemacht." CR>)>>

<ROUTINE MD-WET-CLOTHESLINE-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Die Mäntel hängen mit den Ärmeln nach innen gekrempelt, damit das Wasser an den Manschetten vorbeiläuft. Die Leine neigt sich zu einer einzelnen nassen Planke.">
        <COND (<IN? ,MD-COAT-CLAIM ,HERE> <TELL " Etwas Flaches und Blaues klebt an den Brettern darunter.">)
              (T <TELL " Der feuchte Umriss eines rechteckigen Zettels ist noch zu sehen.">)>
        <CRLF>)
       (<VERB? PULL MOVE>
        <COND (<IN? ,MD-COAT-CLAIM ,HERE>
               <TELL "Die Leine zittert. Ihr Schatten hebt sich kurz von " CR>)
              (T <TELL "." CR>)>)>>

<ROUTINE MD-COAT-CLAIM-F ()
 <COND (<EQUAL? ,PRSI ,MD-RETURN-CLIPS>
        <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,MD-COAT-CLAIM>>
               <COND (<NOT ,MD-CLAIM-DRY>
                      <TELL "OPT" CR>)
                     (<NOT <HELD? ,MD-COAT-CLAIM>>
                      <TELL "Ein blauer " CR>)
                     (T <MOVE ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
                        <TELL " klebt an den Brettern unter " CR>)>)>)
       (<NOT <EQUAL? ,PRSO ,MD-COAT-CLAIM>> <RFALSE>)
       (<VERB? READ EXAMINE>
        <COND (<NOT ,MD-CLAIM-DRY> <SCORE-UPD 1>)>
        <SETG MD-CLAIM-DRY T>
        <COND (,MD-CLAIM-DRY
               <TELL "." CR>)
              (T <TELL "Blauer Mantel, ROTER KNOPF. Darunter, in einer anderen Handschrift: ER KANN DRINNEN WARTEN." CR>)>)>>

<ROUTINE MD-RETURN-CLIPS-F ()
 <COND (<EQUAL? ,PRSI ,MD-RETURN-CLIPS>
        <COND (<VERB? PUT PUT-ON>
               <COND (<NOT <EQUAL? ,PRSO ,MD-COAT-CLAIM>>
                      <TELL "Hier werden nur Papierbelege aufbewahrt; alles andere würde durchfallen." CR>)
                     (<NOT ,MD-CLAIM-DRY>
                      <TELL "Die Klammer würde das nasse Papier glatt durchreißen. Trockne den Beleg zuerst." CR>)
                     (<NOT <HELD? ,MD-COAT-CLAIM>>
                      <TELL "Nimm den Beleg zuerst auf, bevor du ihn an die Klammern hängst." CR>)
                     (T <MOVE ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
                        <TELL "Du klemmst den alten Beleg neben die Lücke in der Wand, mit dem ROTEN KNOPF zur Warteschlange gewandt. Die nächste Person muss nicht über den Regen hinaus sprechen, um verstanden zu werden." CR>)>)>)
       (<NOT <EQUAL? ,PRSO ,MD-RETURN-CLIPS>> <RFALSE>)
       (<VERB? EXAMINE SEARCH LOOK-ON>
        <COND (<IN? ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
               <TELL "Nur der trockene blaue Beleg ist hier. Sein Roter-Knopf-Zeichen weist zur Warteschlange." CR>)
              (T <TELL "Jede Klammer hält einen trockenen Beleg, den jemand auf beiden Seiten der Luke lesen kann. Die letzte Klammer ist leer." CR>)>)>>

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
        <TELL "Die Feder hinter dem Griff gibt ihn erst frei, wenn der Käfig an einem Ende eben ist. Daran zu ziehen schickt die Wiege zur anderen Plattform." CR>)
       (<VERB? PULL MOVE USE>
        <COND (<0? ,MD-CAGE-PHASE>
               <TELL "Salma hebt ihren Stiefel vom Brett. »Los. Finger drin, bitte.«" CR>
               <MD-HOIST-START ,MD-CAGE-LOW>)
              (T <TELL "Der Griff wird gehalten, bis die Hebevorrichtung andockt." CR>)>)>>

<ROUTINE MD-CAGE-KEEPER-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-CAGE-KEEPER> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-CAGE-PIN>>
               <TELL "Die beiden Löcher brauchen einen Stift, nicht etwas, das darauf balanciert." CR>)
              (<NOT <0? ,MD-CAGE-PHASE>>
               <TELL "Messing schlägt gegen Messing. Warte, bis der Kipphebel stillsteht, bevor du den Stift einsetzt." CR>)
              (<NOT <HELD? ,PRSO>>
               <TELL "Du musst den Stift zuerst in der Hand halten." CR>)
              (T <MOVE ,PRSO ,PRSI>
                 <TELL "Der Stift geht durch beide Löcher. Die Sicherung schließt sich über das Ende der Werkzeugschale." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-CAGE-KEEPER> <VERB? EXAMINE SEARCH>>
        <COND (<IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>
               <TELL "Du kannst durch beide Messinglöcher Stahl sehen. Die Sicherung hält den Inhalt der Werkzeugschale." CR>)
              (T <TELL "VOR DER BEWEGUNG SICHERN ist in die Messingsicherung gestempelt. Zwei leere Löcher richten sich über der Schale aus. Ohne einen Stift hält nichts die Sicherung davon ab, sich in der Kurve zu öffnen." CR>)>)>>

<ROUTINE MD-TOOL-CUP-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-TOOL-CUP> <VERB? EXAMINE SEARCH>>
        <COND (<IN? ,MD-CHALK-TUBE ,MD-TOOL-CUP>
               <TELL "Das Kreiderohr liegt mit der flachen Seite nach außen in der Schale, rollbereit, wenn die Sicherung es nicht hält." CR>)
              (T <TELL "Am Rand ist eine Kreideline, wo das Rohr früher lag." CR>)>)>>

<ROUTINE MD-HOIST-NET-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,MD-CHALK-TUBE ,MD-HOIST-NET>
               <TELL "Das Kreiderohr hängt im Sicherheitsnetz fest." CR>
               <THIS-IS-IT ,MD-CHALK-TUBE>)
              (T <TELL "Das Sicherheitsnetz hängt lose am Balken." CR>)>
        <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-HOIST-NET> <VERB? EXAMINE SEARCH LOOK-INSIDE>>
        <COND (<IN? ,MD-CHALK-TUBE ,MD-HOIST-NET>
               <TELL "In der unteren Ecke des Sicherheitsnetzes ist das Kreiderohr an seinem Deckel verheddert. Du kannst es vom Balken aus erreichen." CR>)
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
        <TELL "Edda hat beide Schraubstockbacken mit blassem Filz ausgekleidet. Die kleine Glocke könnte auf dieselbe Weise ausgekleidet werden. Nur ein Halbmond würde unter ihren Rand passen." CR>)
       (<VERB? OPEN PULL>
        <TELL "Die Schraube macht eine Vierteldrehung und stoppt an ihrem Stift. Sie schließt sich so leise wie zuvor." CR>)>>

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
 <COND (<AND <EQUAL? ,PRSI ,MD-REHEARSAL-HOOK> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,MD-PRACTICE-BELL> <MD-HANG-PRACTICE-BELL>)
              (T <TELL "Dieser Haken nimmt eine Glocke an ihrem Griff. Alles andere würde dort landen, wo Füße hin sollen." CR>)>)
       (<VERB? EXAMINE SEARCH>
        <COND (<IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
               <TELL "Die Übungsglocke hängt gerade noch in Minas Reichweite. Der Haken lässt Platz für ihre Knöchel." CR>)
              (T <TELL "Der leere Haken ist niedrig genug für Minas Hand, ohne sich zu strecken. Es ist Platz, eine Glocke an ihrem Griff auf- und abzuhängen." CR>)>)>>

<ROUTINE MD-HANG-PRACTICE-BELL ()
 <COND (<NOT <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
        <TELL "Mina hört, wie der blanke Rand gegen den Haken klickt. »Nicht so. Kannst du ihn am Rand leise machen?« Du behältst die Glocke." CR>)
       (<NOT ,MD-PRACTICE-HEARD>
        <TELL "Mina wölbt eine Hand unter die Glocke, nimmt sie aber nicht. »Läute sie zuerst am Vorhang. Ich möchte wissen, ob ich meine Füße noch hören kann.«" CR>)
       (T <MOVE ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
          <TELL "Mina nimmt sie mit beiden Händen und hängt sie dorthin, wo sie sie erreichen kann. Sie tippt auf den Haken, nur um zu prüfen, ob sie ihn auch ohne Licht finden wird." CR>)>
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
 <COND (<AND <EQUAL? ,PRSI ,MD-SIGNAL-ARM> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-RIVER-PENNANT>>
               <TELL "Nur eine Wimpel wird den Wind auf der fernen Seite des Pfeilersteins auffangen." CR>)
              (T <MOVE ,PRSO ,PRSI>
                 <TELL "Die nasse Schlaufe liegt eng am Ausleger. Der Wind zieht das weiße Tuch über den Pfeilerstein, so dass jemand jenseits des Tors es sehen kann." CR>
                 <MD-ARM-LOW-WALK> <RTRUE>)>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>
               <TELL "Das weiße Tuch ist das einzige helle Ding jenseits des Pfeilersteins. Seine blaue Reparatur ist zu klein, als dass jemand jenseits des Bogens sie sehen könnte." CR>)
              (T <TELL "Auf dem alten Signalausleger ist kein Tuch. Ein Schlitz an der Spitze würde eine Schlaufe in der richtigen Höhe halten, um vom Wendbogen aus gesehen zu werden." CR>)>)>>

<ROUTINE MD-TURN-GATE-F ()
 <COND (<VERB? EXAMINE OPEN PULL PUSH>
        <COND (,MD-LOW-WALK-OPEN
               <TELL "Nabil hat das offene Tor an der Wand festgebunden. Es lässt genug Platz, eine Person zu wenden, die seitlich hindurchwill." CR>)
              (T <TELL "Das Tor bleibt verriegelt, bis der Wächter bestätigen kann, dass die niedrige Stufe frei ist. Der Signalausleger ist dort, wo er es von dieser Seite sehen kann." CR>)>)>>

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
        <TELL "Unter den ausradierten Namen hat jemand geschrieben: BETT STOPPT AUF DER LUKE UM ES TROCKEN ZU HALTEN. FUSSBREMSE LOESEN UM ES ZU BEWEGEN. HANDRAD NACH GEBRAUCH ZURUECKLEGEN." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Kreidestaub haftet dicker, wo jemand einen Namen in großen Buchstaben geschrieben hat." CR>)>>

<ROUTINE MD-SUPPLY-WELL-CONT ()
 ;"Zork invokes this on a direct object inside the hatch."
 <COND (<AND <IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
             <NOT <EQUAL? ,PRSO ,MD-RESCUE-COT>>>
        <COND (<VERB? EXAMINE>
               <TELL "Zwischen den Schienen des Bettes kann man drei Speichen erkennen. Es ist kein Platz für eine Hand." CR>)
              (T <TELL "Der belegte Eingang der Luke ist zu eng. Löse die Fußbremse und rolle das Bett frei. Danach erreichst du den Gegenstand." CR>)>
        <RTRUE>)>>

<ROUTINE MD-SUPPLY-WELL-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-SUPPLY-WELL> <VERB? PUT PUT-ON>>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <TELL "Das Bett bedeckt die Öffnung der Luke. Beweg es, bevor du etwas hineinlegst." CR>)
              (<EQUAL? ,PRSO ,MD-ESCAPE-WHEEL>
               <MOVE ,PRSO ,PRSI>
               <TELL "Das Handrad setzt sich in seine drei alten Markierungen. Es wird hier sein, wenn jemand anderes es braucht." CR>)
              (T <TELL "Das ist eine schmale Werkzeugaussparung, kein Platz für loses Gerät." CR>)>)
       (<VERB? OPEN CLOSE>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <TELL "Es gibt keinen Deckel zum Heben oder Senken. Das Bett ist das Einzige, was die Aussparung abdeckt." CR>)
              (T <TELL "Die Aussparung hat keinen Deckel. Stell das Bett darüber, wenn du sie abdecken willst." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                      <TELL "Das Bett liegt quer über der Luke. Die hintere Kante zeigt eine rote Eisenspeiche, aber man kann sie von oben nicht erreichen." CR>)
                     (T <TELL "Das Bett bedeckt die Luke. An der hinteren Kante kann man das leere Regal sehen, wo das Handrad gewesen war." CR>)>)
              (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
               <TELL "Die offene Luke ist flacher als sie aussieht. Ein rotes Handrad liegt darin." CR>)
              (T <TELL "Die Aussparung ist leer. Ihre drei Dellen markieren die Stellen, wo das Rad früher ruhte." CR>)>)>>

<ROUTINE MD-RESCUE-COT-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-BEG>
        <COND (<VERB? WALK>
               <TELL "Steig vom Bett, bevor du in den nächsten Raum gehst." CR> <RTRUE>)>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSI ,MD-RESCUE-COT> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,ADVENTURER>
               <TELL "Du kannst direkt auf dem Bett stehen." CR>)
              (T <RFALSE>)>)
       (<VERB? OPEN CLOSE>
        <TELL "Dieses Bett rollt, wie es ist. Eine Fußbremse hält die nächste Laufrolle an der Schiene." CR>)
       (<VERB? EXAMINE>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <TELL "Die gefaltete Kante der Leinwand reicht über die scharfe Lippe der Luke. Eine Fußbremse hält die nächste der alten Eisenbahnrollen." CR>)
              (T <TELL "Das Bett ist frei von der Luke. Die Räder reihen sich auf der trockenen Spur auf, die zurück zu ihr führt." CR>)>)
       (<VERB? LOOK-UNDER LOOK-BEHIND>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                      <TELL "Von dieser Seite kann man eine rote Speiche durch den Rahmen sehen. Das Bett ist bündig mit der Luke und deine Hand passt nicht hinein." CR>)
                     (T <TELL "Durch den Rahmen siehst du eine leere Ecke der Luke. Das Bett bedeckt den Rest davon." CR>)>)
              (T <TELL "Der Raum unter der Leinwand ist völlig leer und unerwartet warm." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RESCUE-COT> <VERB? MD-MOUNT BOARD CLIMB-ON>>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <TELL "Du bist bereits auf dem Bett." CR>)
              (T <MOVE ,WINNER ,MD-RESCUE-COT>
                 <TELL "Du stellst einen Fuß auf die Schiene und steigst auf. Die Leinwand hört langsam auf zu zittern." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RESCUE-COT> <VERB? EXIT DISEMBARK>>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <MOVE ,WINNER ,HERE> <TELL "Du steigst auf die trockenen Planken." CR>)
              (T <TELL "Beide Füße sind bereits auf den Planken." CR>)>)
       (<VERB? CROSS>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <TELL "Du machst zwei vorsichtige Schritte und die Leinwand gibt kaum nach. Du bist noch auf dem Bett." CR>)
              (T <TELL "Du steigst über die niedrige Seite des Bettes und zurück auf die Planken, ohne es zu stören." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RESCUE-COT> <VERB? PUSH MOVE>>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <TELL "Du kannst das Bett nicht bewegen, während du darauf stehst. Steig zuerst ab." CR>)
              (<NOT <FSET? ,MD-COT-BRAKE ,OPENBIT>>
               <TELL "Das nächste Rad versucht sich zu drehen und die Fußbremse stoppt es." CR>)
              (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <MOVE ,MD-RESCUE-COT ,HERE>
               <FSET ,MD-ESCAPE-WHEEL ,TAKEBIT>
               <FCLEAR ,MD-ESCAPE-WHEEL ,NDESCBIT>
               <TELL "Die Rollen folgen ihren Rillen und die alte Luke ist frei." CR>)
              (T <MOVE ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
                 <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                        <FCLEAR ,MD-ESCAPE-WHEEL ,TAKEBIT>
                        <FSET ,MD-ESCAPE-WHEEL ,NDESCBIT>)>
                 <TELL "Das Bett schiebt sich an seinen alten Platz über der Luke, wo die Leinwand das Wasser abhält." CR>)>)
       (<VERB? TAKE>
        <TELL "Es ist ein Rollbett, nichts, das man unter den Arm nimmt. Löse die Bremse, wenn du es bewegen willst." CR>)>>

<ROUTINE MD-COT-BRAKE-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT> <TELL "Das Pedal ist oben. Das Rad ist frei." CR>)
              (T <TELL "Das Pedal ist unten. Wenn du es hochziehst, kann das Bett rollen." CR>)>)
       (<VERB? PUSH>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT>
               <FCLEAR ,MD-COT-BRAKE ,OPENBIT>
               <TELL "Das Pedal klickt auf das Rad." CR>)
              (T <TELL "Das Pedal ist bereits unten; das Rad kann sich nicht drehen." CR>)>)
       (<VERB? PULL MOVE RAISE USE>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT>
               <TELL "Das Pedal ist bereits oben. Das Bett kann rollen." CR>)
              (T <FSET ,MD-COT-BRAKE ,OPENBIT>
                 <TELL "Das Pedal kommt mit einem harten Klick hoch. Das Bett ist bereit zu rollen." CR>)>)>>

<ROUTINE MD-ESCAPE-WHEEL-F ()
 <COND (<AND <VERB? TAKE> <IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM>>
        <TELL "Der Kreis hat gerade genug Platz für einen Finger zwischen den Speichen. Es gibt keinen Entriegelungsknopf, nur ein quadratisches Loch, das genau dem Schaft neben der trockenen Tür entspricht." CR>)
       (<VERB? EXAMINE>
        <TELL "Das Rad funktioniert nur am quadratischen Schaft neben der trockenen Tür." CR>)>>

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
 <COND (<AND <EQUAL? ,PRSI ,MD-DOOR-STEM> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,MD-ESCAPE-WHEEL>
               <MOVE ,PRSO ,PRSI>
               <TELL "Das rote Handrad passt auf alle vier Seiten des quadratischen Schafts." CR>)
              (T <TELL "Der quadratische Schaft braucht das separate Handrad, kein anderes Werkzeug." CR>)>)
       (<VERB? EXAMINE READ>
        <TELL "." CR>)
       (<VERB? TURN MOVE USE>
        <MD-TURN-ESCAPE-STEM>)>>

<ROUTINE MD-TURN-ESCAPE-STEM ()
 <COND (,MD-UNDERBRIDGE-OPEN
        <TELL "Die Stange ist bereits aufgeklinkt; sie kann nicht mehr zurück über den Türdurchgang fallen." CR>)
       (<NOT <IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM>>
        <TELL "Der blanke Schaft dreht sich nicht von Hand. Die quadratischen Flächen brauchen etwas zum Greifen." CR>)
       (<NOT ,MD-RELAY>
        <TELL "Du spürst, wie sich die Stange bewegt. Die Schmierkarte warnte, dass die Nottreppe zuerst frei sein muss; lass die Relaismannschaft die Freigabe geben." CR>)
       (T
        <SETG MD-UNDERBRIDGE-OPEN T>
        <SCORE-UPD 2>
        <FSET ,MD-UNDERBRIDGE-DOOR ,OPENBIT>
        <MOVE ,MD-YELLOW-BOY ,MD-HANDWHEEL-ARCH>
        <TELL "Die Stange hebt sich schwer und nimmt dann ihr eigenes Gewicht. Ein Riegel klinkt sie an die Wand. Der trockene Weg zur Flussstreppe ist offen." CR>)>
 <RTRUE>>

<ROUTINE MD-UNDERBRIDGE-DOOR-F ()
 <COND (<VERB? EXAMINE LOOK-AT>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "Die Stange ist aufrecht eingeklinkt, damit sie nicht fallen kann, während jemand eine Hand an der Tür hat." CR>)
              (<EQUAL? ,HERE ,MD-HANDWHEEL-ARCH>
               <TELL "Die horizontale Stange wirkt wie ein Riegel. Sie wird sich heben, wenn du den quadratischen Schaft drehst, ohne deinen Griff zu verlieren." CR>)
              (T <TELL "Die Stange ist auf der anderen Seite. Von hier aus kann man nur das glatte Brett erreichen." CR>)>)
       (<VERB? OPEN PULL MOVE>
        <COND (,MD-UNDERBRIDGE-OPEN <TELL "Es ist offen und sicher an die Wand geklinkt." CR>)
              (<EQUAL? ,HERE ,MD-HANDWHEEL-ARCH> <MD-TURN-ESCAPE-STEM>)
              (T <TELL "Das Getriebe ist unter der Brücke. Von der Flussstreppe aus kann man es nicht erreichen." CR>)>)
       (<VERB? CLOSE>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "Lass den trockenen Weg offen; der Riegel ist zurückgesetzt, wo er nicht angestoßen werden kann." CR>)
              (T <TELL "Die Tür wird bereits durch die Stange geschlossen gehalten." CR>)>)
       (<VERB? KNOCK>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "Es klingt nur von der Seite, auf der sich deine Hand befindet. Mit dem offenen Weg könntest du einfach hindurchrufen." CR>)
              (T <TELL "Der dicke Riegel sendet seinen eigenen tieferen Klopfton zurück." CR>)>)>>

<ROUTINE MSG-TRAM-EXAMINE-RESCUED ()
 <TELL "Der leere Wagen knarrt an seinem Kabel. Niemand ist jetzt drinnen." CR>>

<ROUTINE MSG-TRAM-EXAMINE ()
 <TELL "Der vordere Wagen hängt mit der Nase nach unten; sein Gewicht liegt auf dem Oberkabel. Gesichter drücken sich ans obere Ende. ">
 <COND (<MD-STRAP-TAUT?> <TELL "Der Gurt verhindert, dass die Straßenbahn schwingt.">)
       (T <TELL "Mit jedem Schwung spannt sich das Oberkabel weiter.">)>
 <CRLF>>

<ROUTINE MSG-TRAM-LISTEN-RESCUED ()
 <TELL "Nur das Kabel, knarrend." CR>>

<ROUTINE MSG-TRAM-LISTEN ()
 <TELL "Through the rain you hear a child crying and someone counting loudly to stay calm." CR>>

<ROUTINE MSG-TRAM-PUSH ()
 <COND (,RESCUED <TELL "Der Wagen verschiebt sich gerade genug, um das Kabel wieder straff zu ziehen. Lassen Sie ihn für die Reparaturbelegschaft." CR>)
       (T <TELL "Schieben Sie ihn, und er fällt. Die Fahrgäste brauchen, dass er gehalten wird, nicht geschoben." CR>)>>

<ROUTINE MSG-TRAM-ATTACK ()
 <COND (,RESCUED <TELL "Niemand ist jetzt an Bord, aber es gibt noch immer Menschen unter der Brücke. Lassen Sie den Wagen hängen." CR>)
       (T <TELL "Darin sind Menschen." CR>)>>

<ROUTINE MSG-TRAM-TRY-RESCUE ()
 <TELL "Der ganze Wagen würde einen Ruck machen. RETTEN SIE DIE FAHRGÄSTE und reichen Sie sie der Mannschaft einzeln herunter." CR>>

<ROUTINE MSG-TRAM-RESCUE-RESCUED ()
 <TELL "Alle sind bereits in Sicherheit." CR>>

<ROUTINE MSG-RAILS-EXAMINE ()
 <TELL "Die Stahlschienen sind nach außen gebogen, wo der Wagen hindurchging. Jenseits der Lücke gibt es nur Regen und den Fluss." CR>>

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
        <TELL "Die Klinik- und Marktanzeigen leuchten beide grün. Der Verteiler hat sich gemeldet. Der manuelle Bypasshebel summt.">)
       (,MD-RELAY
        <TELL "Der manuelle Bypasshebel ist aktiv. Die Klinik- und Marktanzeigen zeigen noch Rot.">)
       (T <TELL "Die Bereitschaftslampe leuchtet über einem einzigen manuellen Bypasshebel. Die Bezirksanzeigen sind dunkel.">)>>

<ROUTINE MSG-CONSOLE-EXAMINE-NOT-DISABLED ()
 <TELL " Die Wachdrohne schwebt genau dort, wo du stehen musst. Ihr Auge dreht sich jedes Mal, wenn sich die Prüflampe bewegt.">>

<ROUTINE MSG-CONSOLE-RUB ()
 <TELL "Es ist warm und zittert unter der Last, die es nicht tragen sollte." CR>>

<ROUTINE MSG-CONSOLE-TAKE ()
 <TELL "Es ist in den Beton geschraubt." CR>>

<ROUTINE MSG-CONSOLE-ATTACK ()
 <TELL "Zerstöre die Konsole und die Stadt bleibt wochenlang dunkel. Der Hebel wird es tun." CR>>

<ROUTINE MSG-KIT-EXAMINE-BOOSTED ()
 <TELL "Das Kit hängt offen und leer." CR>>

<ROUTINE MSG-KIT-EXAMINE ()
 <TELL "Ein roter Notfallkoffer, an der Wand befestigt. Er wirkt einmal." CR>>

<ROUTINE MSG-KIT-OPEN ()
 <TELL "Durch die durchsichtige Klappe siehst du eine einzelne Dosis. Du kannst es inspizieren, ohne das Siegel zu brechen." CR>>

<ROUTINE MSG-KIT-TAKE ()
 <TELL "Es ist an der Wand befestigt. Benutze es dort, wo es hängt." CR>>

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
 <TELL "Es ist bereits offen und wird so bleiben." CR>>

<ROUTINE MSG-STATION-DOOR-KNOCK ()
 <TELL "Niemand drinnen wird antworten." CR>>
