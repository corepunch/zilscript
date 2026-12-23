;"Orte, Ausgänge, Raumbeschreibungen und Raumaktionen."

;"Brücke und Relaisstation."
<ROOM BRIDGE (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR MD-YELLOW-BOY) (ACTION BRIDGE-F)
 (DESC "Meridian-Brücke")
 (EAST TO RELAY IF RESCUED ELSE "Die Fahrgäste hängen noch über dem Fluss.")
 (WEST TO MD-FERRY-LANDING IF MD-RELAY ELSE "Der Uferweg wird frei, sobald das Relais gesichert ist.")
 (DOWN TO MD-HANDOVER-PORCH IF RESCUED ELSE "Die untere Treppe ist unsicher, solange die Straßenbahn schwingt.")>

<ROOM RELAY (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR) (ACTION RELAY-F)
 (PSEUDO "TOR" MD-RELAY-GATE-F "TREPPE" MD-RELAY-GATE-F)
 (DESC "Relaisstation")
 (WEST TO BRIDGE)
 (OUT TO BRIDGE)
 (SOUTH TO MD-INSPECTION-CRADLE)
 (UP TO MD-FEEDER-LANDING IF MD-CLEAR ELSE "Die Versorgungstreppe öffnet sich, sobald die Höhen die Freigabe erteilen.")>

;"Flussufer."
<ROOM MD-FERRY-LANDING (IN ROOMS) (DESC "Fähranleger") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-FERRY-LOOK-F)
 (PSEUDO "FÄHRE" MD-FERRY-BOAT-F "FAEHRE" MD-FERRY-BOAT-F "BOOT" MD-FERRY-BOAT-F "PLATTFORM" MD-FERRY-PLATFORM-F "STEG" MD-FERRY-PLATFORM-F
         "ANLEGER" MD-FERRY-PLATFORM-F "FÄHRANLEGER" MD-FERRY-PLATFORM-F "FAEHRANLEGER" MD-FERRY-PLATFORM-F)
 (EAST TO BRIDGE)
 (WEST TO MD-SIGNAL-CABIN)
 (SOUTH TO MD-X-TIDE-ARCADE)>

<ROOM MD-SIGNAL-CABIN (IN ROOMS) (DESC "Signalhaus") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-SIGNAL-CABIN-LOOK-F)
 (EAST TO MD-FERRY-LANDING)
 (SOUTH TO MD-QUAY)>

<ROOM MD-QUAY (IN ROOMS) (DESC "Kaiüberdachung") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-QUAY-LOOK-F)
 (NORTH TO MD-SIGNAL-CABIN)
 (EAST TO MD-TRIAGE)
 (WEST TO MD-SORTING-LOFT)
 (SOUTH TO MD-TURN-ARCH)>

;"Stadtbezirke."
<ROOM MD-TRIAGE (IN ROOMS) (DESC "Triagepunkt") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-TRIAGE-LOOK-F)
 (NORTH TO MD-AMBULANCE-BAY)
 (WEST TO MD-MARKET-HALL)
 (SOUTH TO MD-QUAY)
 (UP TO MD-HEIGHTS-STEPS IF MD-ROOFS ELSE "Das Rettungsteam in den Höhen benötigt Berichte vom Klinik- und Marktdach.")>

<ROOM MD-AMBULANCE-BAY (IN ROOMS) (DESC "Krankenwagenhof") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-BAY-LOOK-F)
 (SOUTH TO MD-TRIAGE)
 (NORTH TO MD-CLINIC-WARD)
 (EAST TO MD-BELL-BENCH)>

<ROOM MD-CLINIC-WARD (IN ROOMS) (DESC "Isolierstation") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-WARD-LOOK-F)
 (SOUTH TO MD-AMBULANCE-BAY)>

<ROOM MD-MARKET-HALL (IN ROOMS) (DESC "Markthalle") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-MARKET-LOOK-F)
 (EAST TO MD-TRIAGE)
 (NORTH TO MD-MARKET-ROOF)>

<ROOM MD-MARKET-ROOF (IN ROOMS) (DESC "Marktdach") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-MARKET-ROOF-LOOK-F)
 (SOUTH TO MD-MARKET-HALL)>

;"Meridian-Höhen."
<ROOM MD-HEIGHTS-STEPS (IN ROOMS) (DESC "Höhenstufen") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-HEIGHTS-STEPS-LOOK-F)
 (DOWN TO MD-TRIAGE)
 (NORTH TO MD-BOOSTER-GALLERY)>

<ROOM MD-BOOSTER-GALLERY (IN ROOMS) (DESC "Verstärkergalerie") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-BOOSTER-GALLERY-LOOK-F)
 (SOUTH TO MD-HEIGHTS-STEPS)
 (NORTH TO MD-ACCUMULATOR)
 (EAST TO MD-LOOKOUT)>

<ROOM MD-ACCUMULATOR (IN ROOMS) (DESC "Akkumulatorhalle") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-ACCUMULATOR-LOOK-F)
 (SOUTH TO MD-BOOSTER-GALLERY)
 (NORTH TO MD-LOOKOUT)>

<ROOM MD-LOOKOUT (IN ROOMS) (DESC "Höhenaussichtspunkt") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-LOOKOUT-LOOK-F)
 (SOUTH TO MD-ACCUMULATOR)
 (WEST TO MD-BOOSTER-GALLERY)
 (NORTH TO MD-TRANSFER-HOUSE)>

<ROOM MD-TRANSFER-HOUSE (IN ROOMS) (DESC "Umspannhaus") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-TRANSFER-HOUSE-LOOK-F)
 (SOUTH TO MD-LOOKOUT)
 (EAST TO MD-LINE-WALK)>

<ROOM MD-LINE-WALK (IN ROOMS) (DESC "Leitungsgang") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-LINE-WALK-LOOK-F)
 (WEST TO MD-TRANSFER-HOUSE)
 (EAST TO MD-FEEDER-LANDING IF MD-LATCH ELSE "Der Inspektionsriegel hält den Versorgungsweg geschlossen.")>

<ROOM MD-FEEDER-LANDING (IN ROOMS) (DESC "Versorgungsebene") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-FEEDER-LOOK-F)
 (WEST TO MD-LINE-WALK)
 (DOWN TO RELAY IF MD-CLEAR ELSE "Die Relaisstufen sind gesperrt. Das Handset-Licht blinkt.")>

;"Flussroute."
<ROOM MD-X-TIDE-ARCADE (IN ROOMS)
 (DESC "Gezeitenarkade") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-X-TIDE-ARCADE-LOOK-F)
 (NORTH TO MD-X-DROWNED-READING-ROOM)
 (UP TO MD-FERRY-LANDING)
 (SOUTH TO MD-TURN-ARCH)>

<ROOM MD-X-DROWNED-READING-ROOM (IN ROOMS)
 (DESC "Versunkener Lesesaal") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-X-DROWNED-READING-ROOM-LOOK-F)
 (PSEUDO "LESESAAL" MD-READING-ROOM-F "BIBLIOTHEK" MD-READING-ROOM-F "FÄHRBIBLIOTHEK" MD-READING-ROOM-F)
 (SOUTH TO MD-X-TIDE-ARCADE)
 (EAST TO MD-X-PUMP-WALK)>

<ROOM MD-X-PUMP-WALK (IN ROOMS)
 (DESC "Pumpengang") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-X-PUMP-WALK-LOOK-F)
 (WEST TO MD-X-DROWNED-READING-ROOM)
 (EAST TO MD-QUAY)>

;"Hebewerk."
<ROOM MD-INSPECTION-CRADLE (IN ROOMS) (DESC "Inspektionskabine") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-CRADLE-ROOM-F)
 (PSEUDO "KABINE" MD-CRADLE-F "INSPEKTIONSKABINE" MD-CRADLE-F
         "LICHT" MD-DOOR-LIGHT-F "LAMPE" MD-DOOR-LIGHT-F)
 (NORTH TO RELAY)>

;"Civic route."
<ROOM MD-SORTING-LOFT (IN ROOMS) (DESC "Sortierboden")
 (FLAGS RLANDBIT ONBIT) (ACTION MD-SORTING-LOFT-F)
 (EAST TO MD-QUAY)>

;"Probensaal."
<ROOM MD-BELL-BENCH (IN ROOMS) (DESC "Glockenbank") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-BELL-BENCH-LOOK-F)
 (WEST TO MD-AMBULANCE-BAY)
 (NORTH TO MD-COMMON-LANDING)>

<ROOM MD-COMMON-LANDING (IN ROOMS) (DESC "Probenpodest") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-COMMON-LANDING-LOOK-F)
 (SOUTH TO MD-BELL-BENCH)>

;"Tiefgang."
<ROOM MD-TURN-ARCH (IN ROOMS) (DESC "Drehbogen") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-TURN-ARCH-LOOK-F)
 (NORTH TO MD-QUAY)
 (SOUTH TO MD-X-TIDE-ARCADE)>

;"Unter der Brücke."
<ROOM MD-HANDOVER-PORCH (IN ROOMS) (DESC "Übergabeplatz") (FLAGS RLANDBIT ONBIT)
 (GLOBAL TRAM)
 (ACTION MD-HANDOVER-PORCH-LOOK-F)
 (UP TO BRIDGE)
 (EAST TO MD-HANDWHEEL-ARCH)>

<ROOM MD-HANDWHEEL-ARCH (IN ROOMS) (DESC "Handradbogen") (FLAGS RLANDBIT ONBIT)
 (GLOBAL TRAM)
 (ACTION MD-HANDWHEEL-LOOK-F)
 (WEST TO MD-HANDOVER-PORCH)>

<ROUTINE ROOM-BEG ()
 <COND (<SCENE-REACTION> <RTRUE>) (<AND <VERB? LEAP> <NOT ,PRSO>>
        <COND (<EQUAL? ,HERE ,BRIDGE> <MSG-LEAP-BRIDGE>)
              (T <MSG-LEAP-IDLE>)>)
       (<AND <VERB? SWIM> <NOT ,PRSO>> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)>>

<ROUTINE BRIDGE-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG>
        <COND (<AND ,RESCUED <VERB? TAKE> <EQUAL? ,PRSO ,HANDS>>
               <TELL "Der Junge ist schon bei den Rettern am Ufer." CR> <RTRUE>)
              (<AND <NOT ,RESCUED> <MD-STRAP-TAUT?>>
               <COND (<AND <VERB? WALK> <EQUAL? ,PRSO ,P?DOWN ,P?EAST>>
                      <TELL "Die Fahrgäste sitzen noch fest. Nur du bist nah genug, um ihnen aus dem Wagen zu helfen." CR>
                      <RTRUE>)
                     (<AND <VERB? TAKE> <NOT ,PRSI> <EQUAL? ,PRSO ,HANDS ,MD-YELLOW-BOY ,TRAM>>
                      <PERFORM ,V?RPG-RESCUE ,TRAM> <RTRUE>)>)>
        <ROOM-BEG>)
       (<EQUAL? .RARG ,M-ENTER>
        <COND (<AND <MD-BRIDGE-CALL-AVAILABLE?> <0? ,MD-BRIDGE-CALL>>
               <ENABLE <QUEUE I-MD-BRIDGE-CALL 3>>)>
        <RFALSE>)
       (<EQUAL? .RARG ,M-LOOK>
        <TELL "Regen peitscht über die Brücke. ">
        <COND (,RESCUED
               <TELL "Im Osten liegt die Relaisstation. Stufen führen hinunter zur Veranda.">
               <COND (,MD-RELAY <TELL " Im Westen liegt der Fähranleger.">)>)
              (T <TELL "Der Wagen versperrt den Weg nach Osten zur Relaisstation.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE RELAY-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG> <ROOM-BEG>)
       (<EQUAL? .RARG ,M-LOOK>
        <TELL "Die Relaiskonsole erhellt den Flur. Neben der Brückentür im Westen hängen eine schwenkbare Prüflampe und ein Notfallkoffer.">
        <TELL " Im Süden liegt die Inspektionskabine.">
        <COND (,MD-CLEAR <TELL " Die Treppe nach oben zur Versorgungsebene ist frei.">)
              (T <TELL " Ein Tor versperrt die Treppe nach oben.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-RELAY-GATE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,PSEUDO-OBJECT>> <RFALSE>)
       (,MD-CLEAR <TELL "Das Tor steht offen." CR>)
       (T <TELL "Das Tor bleibt verriegelt, bis die Versorgungsebene Entwarnung gibt." CR>)>>

<ROUTINE MD-FERRY-LOOK-F (RARG)
 <COND (<AND <EQUAL? .RARG ,M-BEG> <VERB? BOARD THROUGH>
             <EQUAL? ,PRSO ,PSEUDO-OBJECT>
             <EQUAL? <GETP ,PRSO ,P?ACTION> ,MD-FERRY-BOAT-F>>
        <COND (,MD-FERRY <TELL "Die Fähre ist leer. Du bleibst am Anleger." CR>)
              (T <TELL "Du bleibst am Anleger. Von hier aus kannst du der Matrosin an Land helfen." CR>)>)
       (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-FERRY <TELL "Die leere Fähre liegt ruhig am Anleger. ">)
              (<NOT ,MD-PLATFORM> <TELL "Auf der Fähre wartet eine Matrosin. Die Plattform am Ufer ist abgesackt. ">)
              (,MD-LINE <TELL "Die Leine hält die Fähre am Anleger. Die Matrosin streckt dir die Hand hin. ">)
              (T <TELL "Die Plattform ist wieder oben. Die Fähre treibt ab, die lose Leine schleift im Wasser. ">)>
        <TELL "Die Brücke liegt im Osten, das Signalhaus im Westen. Eine Treppe führt im Süden unter den Anleger zur Gezeitenarkade." CR>)>>

<ROUTINE MD-TRIAGE-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "An der Einsatztafel teilt sich der Weg. Im Norden liegt die Klinik, im Westen der Markt und im Süden der Kai.">
        <COND (,MD-ROOFS <TELL " Die Treppe nach oben zur Höhenstation ist frei.">)
              (T <TELL " Die Treppe nach oben bleibt gesperrt, bis beide Bezirke Entwarnung geben.">)>
        <CRLF>)>>

<ROUTINE MD-BAY-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-RAMP <TELL "Die Rampe steht waagerecht. ">)
              (T <TELL "Die Rampe hängt schief. ">)>
        <TELL "Eine Handpumpe steht neben der Gegensprechanlage. Im Norden liegt die Isolierstation, im Osten die Glockenbank und im Süden der Triagepunkt." CR>)>>

<ROUTINE MD-WARD-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-CLINIC <TELL "Wasser schwappt um den leeren Wagen. ">)
              (,MD-TROLLEY <TELL "Die Patienten stehen neben dem gebremsten Wagen bereit. ">)
              (T <TELL "Die Patienten warten neben einem Wagen, der auf den nassen Fliesen immer wieder wegrollt. ">)>
        <TELL "Im Süden liegt der Krankenwagenhof." CR>)>>

<ROUTINE MD-MARKET-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-MARKET <TELL "Über der verkeilten Bank sind die Stände leer. ">)
              (,MD-BENCH <TELL "Die Händler warten über der verkeilten Bank. ">)
              (T <TELL "Die Händler drängen sich auf den hohen Ständen. Im Wasser wackelt eine Rettungsbank. ">)>
        <TELL "Neben der Treppe zum Dach im Norden steht eine Lastentafel. Im Osten liegt der Triagepunkt." CR>)>>

<ROUTINE MD-FEEDER-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Über der Prüfbank knistert der Hörer eines Telefons. Im Westen liegt der Leitungsgang. ">
        <COND (,MD-CLEAR <TELL "Die Treppe hinunter zum Relais ist frei.">)
              (T <TELL "Die Treppe hinunter zum Relais ist gesperrt.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-SORTING-LOFT-F (CTX)
 <COND (<EQUAL? .CTX ,M-ENTER> <MD-ARM-COAT-VOICES> <RFALSE>)
       (<EQUAL? .CTX ,M-LOOK>
        <TELL "Auf dem Sortierboden tropft eine Wäscheleine auf die Dielen. In der Luke hängen Rückgabeklammern, direkt vor den Wartenden. Der Kaiunterstand liegt im Osten." CR>)>>
<ROUTINE MD-CRADLE-ROOM-F (CTX)
 <COND (<EQUAL? .CTX ,M-LOOK>
        <COND (,MD-CAGE-LOW <TELL "Die Inspektionskabine steht auf Höhe der unteren Schwelle. ">)
              (,MD-CAGE-HIGH <TELL "Die Inspektionskabine steht unter dem oberen Träger. ">)
              (T <TELL "Die Inspektionskabine summt auf ihrer Führungsschiene. ">)>
        <TELL "Der Fahrgriff steht neben der Messingsicherung. Die Relaisstation liegt im Norden." CR>)>>
<ROUTINE MD-CRADLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,PSEUDO-OBJECT>> <RFALSE>)
       (<AND <VERB? RAISE> ,MD-CAGE-HIGH> <TELL "Die Inspektionskabine steht schon an der oberen Schwelle." CR>)
       (<AND <VERB? LOWER> ,MD-CAGE-LOW> <TELL "Die Inspektionskabine steht schon an der unteren Schwelle." CR>)
       (<VERB? USE MOVE RAISE LOWER>
        <PERFORM ,V?USE ,MD-CAGE-CONTROL> <RTRUE>)
       (T <TELL "Die Inspektionskabine trägt das Werkzeug unter dem Balken hindurch. Der Fahrgriff steuert die Winde. Die Relaisstation liegt im Norden." CR>)>>


<ROUTINE MD-DOOR-LIGHT-F ()
 <TELL "Licht fällt aus der Relaisstation im Norden durch die Tür. Die Lampe hängt dort an der Wand, außerhalb deiner Reichweite." CR>>


<ROUTINE MD-HANDWHEEL-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Unter der Brücke liegen Geräteluke und Rettungstrage an derselben schmalen Spur. ">
        <COND (,MD-UNDERBRIDGE-OPEN <TELL "Durch die offene Diensttür dringen die Stimmen der Rettungsmannschaft am Fluss. ">)
              (T <TELL "Aus der verriegelten Diensttür ragt ein Vierkantdorn. ">)>
        <TELL "Der Übergabeplatz liegt im Westen." CR>)>>
<ROUTINE MD-SIGNAL-CABIN-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (<EQUAL? ,MD-CREW 1> <TELL "Der Klinikhebel ist eingerastet. ">)
              (<EQUAL? ,MD-CREW 2> <TELL "Der Markthebel ist eingerastet. ">)
              (T <TELL "Ein roter Klinikhebel und ein weißer Markthebel stehen nebeneinander. ">)>
        <TELL "Im Osten liegt der Fähranleger. Im Süden geht es zum Kai." CR>)>>

<ROUTINE MD-QUAY-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-MANIFEST-READ <TELL "Das Kaiverzeichnis liegt aufgeschlagen da. Die Route der Retter ist markiert. ">)
              (,MD-FERRY <TELL "Inez hat gerade das Kaiverzeichnis unterschrieben. ">)
              (T <TELL "Im offenen Kaiverzeichnis fehlt eine Unterschrift. ">)>
        <TELL "Im Norden liegt das Signalhaus, im Osten der Triagepunkt, im Westen der Sortierboden und im Süden der Drehbogen." CR>)>>

<ROUTINE MD-MARKET-ROOF-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Die Dachbake ragt über das Geländer. ">
        <COND (,MD-MARKET-REPORT <TELL "Ihr Licht blinkt. ">)
              (,MD-MARKET <TELL "Die Händler stehen neben der dunklen Lampe. ">)
              (T <TELL "Ihre Lampe ist dunkel. ">)>
        <TELL "Im Süden liegt die Markthalle." CR>)>>

<ROUTINE MD-HEIGHTS-STEPS-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Die letzte warme Luft steigt am Schaltungsbuch vorbei. Die Verstärkergalerie liegt nördlich und Triage unten." CR>)>>

<ROUTINE MD-BOOSTER-GALLERY-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-LINK <TELL "Ein Lichtring umgibt die Verbindung im Verstärkerhalter. ">)
              (T <TELL "Im Verstärkerhalter klafft eine Lücke zwischen zwei Kontakten. ">)>
        <TELL "Im Norden liegt die Akkumulatorhalle, im Osten der Aussichtspunkt, im Süden die Höhenstufen." CR>)>>

<ROUTINE MD-ACCUMULATOR-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-BUFFER <TELL "Die Ladebuchse leuchtet gleichmäßig. ">)
              (T <TELL "Die Ladebuchse ist leer. ">)>
        <TELL "Vom Aussichtspunkt im Norden weht Wind herein. Im Süden liegt die Verstärkergalerie." CR>)>>

<ROUTINE MD-LOOKOUT-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-HORN <TELL "Aus dem Weichenhorn kommen immer wieder zwei kurze Töne. ">)
              (<AND ,MD-LINK ,MD-BUFFER> <TELL "Im Rauschen des Weichenhorns sind Stimmen zu hören. ">)
              (T <TELL "Wind pfeift durch das stumme Weichenhorn. ">)>
        <TELL "Im Süden liegt die Akkumulatorhalle, im Westen die Verstärkergalerie und im Norden das Umspannhaus." CR>)>>

<ROUTINE MD-TRANSFER-HOUSE-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Der Boden vibriert unter der Übertragungstrommel. Der Aussichtspunkt liegt südlich und der Leitungsgang östlich." CR>)>>

<ROUTINE MD-LINE-WALK-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-LATCH <TELL "Der Prüfriegel ist oben. ">)
              (,MD-TRANSFER <TELL "Über dem Prüfriegel leuchtet ein grünes Licht. ">)
              (T <TELL "Der Prüfriegel ist gesperrt. ">)>
        <TELL "Im Osten liegt die Versorgungsebene, im Westen das Umspannhaus." CR>)>>

<ROUTINE MD-X-TIDE-ARCADE-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Eine Kette tickt gegen den Festmachpoller. Im Norden liegt der versunkene Lesesaal. Oben liegt der Anleger." CR>)>>

<ROUTINE MD-READING-ROOM-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE WALK-TO>
        <TELL "Im Lesesaal sind die Regale leer. Nur die Gezeitentafel ist geblieben. Ihre roten Markierungen wiederholen sich am Pumpentor im Osten." CR>)>>

<ROUTINE MD-X-DROWNED-READING-ROOM-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Die Gezeitentafel hängt in der alten Fährbibliothek. Im Süden liegt die Arkade, im Osten der Pumpengang." CR>)>>

<ROUTINE MD-X-PUMP-WALK-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-X-RIVER-OPEN <TELL "Der rote Fußriegel steht oben. Das Wasser läuft ab. ">)
              (T <TELL "Hinter dem Pumpentor staut sich das Wasser. Ein roter Fußriegel hält es zu. ">)>
        <TELL "Über der Gischt hängt ein Weidenkorb. Im Westen liegt der Lesesaal, im Osten der Kai." CR>)>>

<ROUTINE MD-BELL-BENCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "In der Klinikwerkstatt hält ein Schraubstock die Gussform. Der Krankenwagenhof liegt im Westen. Eine Rampe führt nach Norden zum Probenpodest." CR>)>>
<ROUTINE MD-COMMON-LANDING-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Der Probenvorhang dämpft das Echo auf dem Podest. Das Geländer endet an einem niedrigen Wandhaken. Die Rampe führt nach Süden zurück zur Glockenbank." CR>)>>
<ROUTINE MD-TURN-ARCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-LOW-WALK-OPEN <TELL "Das Wendetor steht offen. Dahinter liegt die niedrige Stufe für die Fährmannschaft. ">)
              (T <TELL "Das Wendetor versperrt die niedrige Stufe für die Fährmannschaft. ">)>
        <TELL "Ein Signalausleger reicht über den Pfeilerstein. Der Kaiunterstand liegt im Norden, der Gezeitengang im Süden." CR>)>>
<ROUTINE MD-HANDOVER-PORCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Hier nimmt die Rettungsmannschaft die Passagiere in Empfang. Ihre Übergabetafel hängt an der Wand. Die Treppe führt hinauf zur Brücke. Der Handradbogen liegt im Osten." CR>)>>
