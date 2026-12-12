;"Orte, Ausgänge, Raumbeschreibungen und Raumaktionen."

;"Brücke und Relaisstation."
<ROOM BRIDGE (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR MD-PASSENGER-TOPIC) (ACTION BRIDGE-F)
 (DESC "Meridian-Brücke")
 (EAST TO RELAY IF RESCUED ELSE "Die Fahrgäste hängen noch über dem Fluss.")
 (WEST TO MD-FERRY-LANDING IF MD-RELAY ELSE "Der Uferweg wird frei, sobald das Relais gesichert ist.")
 (DOWN TO MD-HANDOVER-PORCH IF RESCUED ELSE "Die untere Treppe ist unsicher, solange die Straßenbahn schwingt.")>

<ROOM RELAY (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR) (ACTION RELAY-F)
 (DESC "Relaisstation")
 (WEST TO BRIDGE)
 (OUT TO BRIDGE)
 (SOUTH TO MD-INSPECTION-CRADLE)
 (UP TO MD-FEEDER-LANDING IF MD-CLEAR ELSE "Die Versorgungstreppe öffnet sich, sobald die Höhen die Freigabe erteilen.")>

;"Flussufer."
<ROOM MD-FERRY-LANDING (IN ROOMS) (DESC "Fähranleger") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-FERRY-LOOK-F)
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

<ROOM MD-COMMON-LANDING (IN ROOMS) (DESC "Probenanlegestelle") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-COMMON-LANDING-LOOK-F)
 (SOUTH TO MD-BELL-BENCH)>

;"Tiefgang."
<ROOM MD-TURN-ARCH (IN ROOMS) (DESC "Drehbogen") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-TURN-ARCH-LOOK-F)
 (NORTH TO MD-QUAY)
 (SOUTH TO MD-X-TIDE-ARCADE)>

;"Unter der Brücke."
<ROOM MD-HANDOVER-PORCH (IN ROOMS) (DESC "Übergabeveranda") (FLAGS RLANDBIT ONBIT)
 (GLOBAL DISTANT-TRAM)
 (ACTION MD-HANDOVER-PORCH-LOOK-F)
 (UP TO BRIDGE)
 (EAST TO MD-HANDWHEEL-ARCH)>

<ROOM MD-HANDWHEEL-ARCH (IN ROOMS) (DESC "Handradbogen") (FLAGS RLANDBIT ONBIT)
 (GLOBAL DISTANT-TRAM)
 (ACTION MD-HANDWHEEL-LOOK-F)
 (WEST TO MD-HANDOVER-PORCH)>

<ROUTINE ROOM-BEG ()
 <COND (<SCENE-REACTION> <RTRUE>) (<AND <VERB? LEAP> <NOT ,PRSO>>
        <COND (<EQUAL? ,HERE ,BRIDGE> <MSG-LEAP-BRIDGE>)
              (T <MSG-LEAP-IDLE>)>)
       (<AND <VERB? SWIM> <NOT ,PRSO>> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)>>

<ROUTINE BRIDGE-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG> <ROOM-BEG>)
       (<EQUAL? .RARG ,M-ENTER>
        <COND (<AND <MD-BRIDGE-CALL-AVAILABLE?> <0? ,MD-BRIDGE-CALL>>
               <ENABLE <QUEUE I-MD-BRIDGE-CALL 3>>)>
        <RFALSE>)
       (<EQUAL? .RARG ,M-LOOK>
        <TELL "Regen peitscht die Meridian-Brücke. ">
        <COND (,RESCUED
               <TELL "Die Relaisstation liegt östlich. Der Fähranleger liegt westlich. Eine Treppe führt hinunter zur Übergabeveranda.">)
              (T <TELL "Das Wrack versperrt den Weg nach Osten zur Relaisstation. Die Fahrgäste hängen noch über dem Fluss.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE RELAY-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG> <ROOM-BEG>)
       (<EQUAL? .RARG ,M-LOOK>
        <TELL "Die Relaiskonsole erhellt den Betonflur. Eine Prüflampe und der Notfallkoffer stehen an der Brückentür im Westen. Die Inspektionskabine liegt südlich. ">
        <COND (,MD-CLEAR <TELL "Die Treppe nach oben zur Versorgungsebene ist frei.">)
              (T <TELL "Ein Tor versperrt die Treppe nach oben.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-FERRY-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Die Fährleine hebt und senkt sich zu deinen Füßen. ">
        <COND (,MD-FERRY <TELL "Das Boot ist leer. ">)
              (,MD-LINE <TELL "Die Leine hält Inez' Fähre am Anleger. ">)
              (T <TELL "Die Decksfrau sitzt an Bord fest. ">)>
        <TELL "Die Brücke liegt östlich, die Signalkabine westlich und die Gezeitenarkade südlich.">
        <CRLF>)>>

<ROUTINE MD-TRIAGE-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Die Vorfallstafel steht vor dir. Die Klinik liegt nördlich, der Markt westlich und der Kaiunterstand südlich. ">
        <COND (,MD-ROOFS <TELL "Die Stufen hinauf zu den Höhen sind offen.">)
              (T <TELL "Die Stufen hinauf zu den Höhen bleiben geschlossen, bis beide Bezirke Entwarnung geben.">)>
        <CRLF>)>>

<ROUTINE MD-BAY-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Gegensprechanlage und Handpumpe stehen am Empfang. Die Klinikstation liegt nördlich, der Probenraum östlich und der Triagepunkt südlich." CR>)>>

<ROUTINE MD-WARD-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-CLINIC <TELL "Wasser kriecht über die leere Klinikstation. ">)
              (T <TELL "Die Klinikpatienten warten neben dem Stationswagen, während Wasser über die Station kriecht. ">)>
        <TELL "Der Ausgang zur Bucht liegt südlich." CR> <RTRUE>)>>

<ROUTINE MD-MARKET-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-MARKET <TELL "Die hohen Marktstände sind leer. ">)
              (T <TELL "Händler rufen von den hohen Marktständen. ">)>
        <TELL "Das Marktdach liegt nördlich; Triage ist östlich." CR> <RTRUE>)>>

<ROUTINE MD-FEEDER-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Der Speisehörer hängt über der Relaisstiege. Der Leitungsgang liegt westlich. ">
        <COND (,MD-CLEAR <TELL "Die Stufen hinunter zum Relais sind frei.">)
              (T <TELL "Die Stufen hinunter zum Relais sind geschlossen.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-SORTING-LOFT-F (CTX)
 <COND (<EQUAL? .CTX ,M-ENTER> <MD-ARM-COAT-VOICES> <RFALSE>)
       (<EQUAL? .CTX ,M-LOOK>
        <TELL "Ein schräger Sortiertisch fängt das Licht neben den Mantelhaken. Der Kaiunterstand liegt östlich." CR>)>>

<ROUTINE MD-CRADLE-ROOM-F (CTX)
 <COND (<EQUAL? .CTX ,M-LOOK>
        <TELL "In der schmalen Kabine erreichst du den Messinghalter, den Werkzeugbecher und den Fahrhebel. Der Rückweg zur Relaisstation führt nach Norden.">
        <CRLF> <RTRUE>)>>

<ROUTINE MD-HANDWHEEL-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Ein Vierkantdorn ragt aus der Tür unter der Brücke hervor.">
        <COND (<NOT ,MD-UNDERBRIDGE-OPEN> <TELL " Die Tür ist verbarrikadiert.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-SIGNAL-CABIN-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Die Kabine blickt auf zwei dunkle Bezirke. Klinikhebel und Markthebel stehen nebeneinander. Der Fähranleger liegt östlich und der Kaiunterstand südlich." CR>)>>

<ROUTINE MD-QUAY-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Regen tickt auf dem Schutzdach über dem Kaiverzeichnis. Die Signalkabine liegt nördlich, Triage östlich, der Sortierboden westlich und der Drehbogen südlich." CR>)>>

<ROUTINE MD-MARKET-ROOF-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Die Dachbake bietet etwas Schutz vor dem Wind. Die Markthalle liegt südlich." CR>)>>

<ROUTINE MD-HEIGHTS-STEPS-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Die letzte warme Luft steigt am Schaltungsbuch vorbei. Die Verstärkergalerie liegt nördlich und Triage unten." CR>)>>

<ROUTINE MD-BOOSTER-GALLERY-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Der Verstärkerhalter sitzt auf Augenhöhe. Nördlich fällt Licht aus der Akkumulatorhalle herein; östlich liegt der Aussichtspunkt." CR>)>>

<ROUTINE MD-ACCUMULATOR-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Die Pufferbuchse leuchtet in der dunklen Halle. Vom Aussichtspunkt im Norden weht Wind herein; im Süden verengt sich der Gang zur Verstärkergalerie." CR>)>>

<ROUTINE MD-LOOKOUT-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Beide Bezirksdächer sind neben dem Weichenhorn zu sehen. Die Akkumulatorhalle liegt südlich, die Verstärkergalerie westlich und das Übergabehaus nördlich." CR>)>>

<ROUTINE MD-TRANSFER-HOUSE-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Der Boden vibriert unter der Übertragungstrommel. Der Aussichtspunkt liegt südlich und der Leitungsgang östlich." CR>)>>

<ROUTINE MD-LINE-WALK-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Du befindest dich über dem Brückenzugang. Ein Prüfriegel sichert den Weg zur Versorgungsebene im Osten. Das Übergabehaus liegt im Westen." CR>)>>

<ROUTINE MD-X-TIDE-ARCADE-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Eine Kette tickt gegen den Festmachpoller. Der Versunkene Lesesaal liegt nördlich." CR>)>>

<ROUTINE MD-X-DROWNED-READING-ROOM-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Die Gezeitentafel hängt in der alten Fährbibliothek. Die Arkade liegt südlich." CR>)>>

<ROUTINE MD-X-PUMP-WALK-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Der letzte Bogen federt unter den Füßen. Der rote Fußriegel und der Weidenkorb liegen hier." CR>)>>

<ROUTINE MD-BELL-BENCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Ein Schraubstock hält die Glockenform." CR>)>>

<ROUTINE MD-COMMON-LANDING-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Das Geländer endet in einem Blechvogel neben dem niedrigen Probenhaken." CR>)>>

<ROUTINE MD-TURN-ARCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Der Bogen verengt sich auf eine Schulterbreite. Das Wendtor steht hier." CR>)>>

<ROUTINE MD-HANDOVER-PORCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Eine Übergabetafel hängt neben den nassen Mänteln." CR>)>>
