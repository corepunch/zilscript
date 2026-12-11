;"Orte, Ausgänge, Raumbeschreibungen und Raumaktionen."

;"Brücke und Relaisstation."
<ROOM BRIDGE (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR MD-PASSENGER-TOPIC) (ACTION BRIDGE-F)
 (DESC "Meridian-Brücke")
 (EAST TO RELAY IF RESCUED ELSE "Die Fahrgäste hängen noch über dem Fluss.")>

<ROOM RELAY (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR) (ACTION RELAY-F)
 (DESC "Relaisstation")
 (WEST TO BRIDGE)
 (OUT TO BRIDGE)
 (UP TO MD-FEEDER-LANDING IF MD-CLEAR ELSE "Die Versorgungstreppe öffnet sich, sobald die Höhen die Freigabe erteilen.")>

;"Flussufer."
<ROOM MD-FERRY-LANDING (IN ROOMS) (DESC "Fähranleger") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-FERRY-LOOK-F)
 (WEST TO MD-SIGNAL-CABIN)>

<ROOM MD-SIGNAL-CABIN (IN ROOMS) (DESC "Signalhaus") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-SIGNAL-CABIN-LOOK-F)
 (EAST TO MD-FERRY-LANDING)
 (SOUTH TO MD-QUAY)>

<ROOM MD-QUAY (IN ROOMS) (DESC "Kaiüberdachung") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-QUAY-LOOK-F)
 (NORTH TO MD-SIGNAL-CABIN)>

;"Stadtbezirke."
<ROOM MD-TRIAGE (IN ROOMS) (DESC "Triagepunkt") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-TRIAGE-LOOK-F)
 (NORTH TO MD-AMBULANCE-BAY)
 (UP TO MD-HEIGHTS-STEPS IF MD-ROOFS ELSE "Das Rettungsteam in den Höhen benötigt Berichte vom Klinik- und Marktdach.")>

<ROOM MD-AMBULANCE-BAY (IN ROOMS) (DESC "Krankenwagenhof") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-BAY-LOOK-F)
 (SOUTH TO MD-TRIAGE)>

<ROOM MD-CLINIC-WARD (IN ROOMS) (DESC "Isolierstation") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-WARD-LOOK-F)>

<ROOM MD-MARKET-HALL (IN ROOMS) (DESC "Markthalle") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-MARKET-LOOK-F)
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
 (NORTH TO MD-X-DROWNED-READING-ROOM)>

<ROOM MD-X-DROWNED-READING-ROOM (IN ROOMS)
 (DESC "Versunkener Lesesaal") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-X-DROWNED-READING-ROOM-LOOK-F)
 (SOUTH TO MD-X-TIDE-ARCADE)>

<ROOM MD-X-PUMP-WALK (IN ROOMS)
 (DESC "Pumpengang") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-X-PUMP-WALK-LOOK-F)>

;"Hebewerk."
<ROOM MD-INSPECTION-CRADLE (IN ROOMS) (DESC "Inspektionskabine") (FLAGS RLANDBIT ONBIT)
 (OUT PER MD-CRADLE-OUT)
 (ACTION MD-CRADLE-ROOM-F)>

;"Civic route."
<ROOM MD-SORTING-LOFT (IN ROOMS) (DESC "Sortierboden")
 (FLAGS RLANDBIT ONBIT) (ACTION MD-SORTING-LOFT-F)>

;"Probensaal."
<ROOM MD-BELL-BENCH (IN ROOMS) (DESC "Glockenbank") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-BELL-BENCH-LOOK-F)>

<ROOM MD-COMMON-LANDING (IN ROOMS) (DESC "Probenanlegestelle") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-COMMON-LANDING-LOOK-F)>

;"Tiefgang."
<ROOM MD-TURN-ARCH (IN ROOMS) (DESC "Drehbogen") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-TURN-ARCH-LOOK-F)>

;"Unter der Brücke."
<ROOM MD-HANDOVER-PORCH (IN ROOMS) (DESC "Übergabeveranda") (FLAGS RLANDBIT ONBIT)
 (GLOBAL DISTANT-TRAM)
 (ACTION MD-HANDOVER-PORCH-LOOK-F)>

<ROOM MD-HANDWHEEL-ARCH (IN ROOMS) (DESC "Handradbogen") (FLAGS RLANDBIT ONBIT)
 (GLOBAL DISTANT-TRAM)
 (ACTION MD-HANDWHEEL-LOOK-F)>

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
        <TELL "Regen peitscht die Brücke. ">
        <COND (,RESCUED
               <TELL CTHE ,STATION " liegt " DIR ,P?EAST ".">)
              (T <TELL "Die Ruine schneidet " THE ,STATION " nach " DIR ,P?EAST " ab.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE RELAY-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG> <ROOM-BEG>)
       (<EQUAL? .RARG ,M-LOOK>
        <TELL CA ,CONSOLE " erleuchtet den Betonkorridor. " CA ,MD-INSPECTION-LAMP " und " A ,SUPPLIES " flankieren die Brückentür " DIR ,P?WEST ".">
        <COND (,MD-CLEAR <TELL " Die Stufen " DIR ,P?UP " zum Relais sind frei.">)
              (T <TELL " Ein Tor versperrt die Treppe " DIR ,P?UP ".">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-FERRY-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL CTHE ,MD-FERRY-LINE " hebt und senkt sich zu Ihren Füßen. ">
        <COND (,MD-FERRY <TELL "Das Boot ist leer. ">)
              (,MD-LINE <TELL "Die Leine hält " THE ,MD-DECKHAND "s Fähre längsseits. ">)
              (T <TELL CA ,MD-DECKHAND " sitzt an Bord fest. ">)>
        <TELL "Die Signalkabine ist " DIR ,P?WEST ".">
        <CRLF>)>>

<ROUTINE MD-TRIAGE-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL CA ,MD-INCIDENT-BOARD " zeigt zur Klinik " DIR ,P?NORTH ".">
        <COND (,MD-ROOFS <TELL " Stufen führen " DIR ,P?UP " zu den Höhen.">)
              (T <TELL " Die Höhenstufen " DIR ,P?UP " sind geschlossen.">)>
        <CRLF>)>>

<ROUTINE MD-BAY-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL CA ,MD-INTERCOM " und " A ,MD-HAND-PUMP " flankieren den Empfangsbereich. Der Triagepunkt ist " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-WARD-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-CLINIC <TELL "Wasser kriecht über die leere Station. ">)
              (T <TELL CTHE ,MD-PATIENTS " warten neben " THE ,MD-WARD-TROLLEY ", während Wasser über die Station kriecht. ">)>
        <TELL "Der Schaltraum ist " DIR ,P?SOUTH "." CR> <RTRUE>)>>

<ROUTINE MD-MARKET-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-MARKET <TELL "Die hohen Stände sind leer über " THE ,MD-RESCUE-BENCH ". ">)
              (T <TELL "Händler rufen von den hohen Ständen über " THE ,MD-RESCUE-BENCH ". ">)>
        <TELL "Das Dach ist " DIR ,P?NORTH "." CR> <RTRUE>)>>

<ROUTINE MD-FEEDER-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL CA ,MD-FEEDER-HANDSET " hängt über den Relaistreppen. Der Linienweg ist " DIR ,P?WEST ". ">
        <COND (,MD-CLEAR <TELL "Die Stufen " DIR ,P?DOWN " zum Relais sind frei.">)
              (T <TELL "Die Relaistreppen " DIR ,P?DOWN " sind geschlossen.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-SORTING-LOFT-F (CTX)
 <COND (<EQUAL? .CTX ,M-ENTER> <MD-ARM-COAT-VOICES> <RFALSE>)
       (<EQUAL? .CTX ,M-LOOK>
        <TELL "Ein schräger Sortiertisch fängt das Licht neben " THE ,MD-SORTING-HOOKS "." CR>)>>

<ROUTINE MD-CRADLE-ROOM-F (CTX)
 <COND (<EQUAL? .CTX ,M-LOOK>
        <TELL "Von beiden Seiten der schmalen Gondel erreichst du " THE ,MD-CAGE-KEEPER ", " D ,MD-TOOL-CUP " und " D ,MD-CAGE-CONTROL ".">
        <COND (,MD-CAGE-LOW <TELL " Die untere Schwelle liegt " DIR ,P?WEST ".">)
              (,MD-CAGE-HIGH <TELL " Die obere Schwelle liegt " DIR ,P?EAST ".">)
              (T <TELL " Stein gleitet auf beiden Seiten vorbei.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-CRADLE-OUT ()
 <TELL "Für die Kabine ist hier kein zugängliches Podest." CR> <RFALSE>>

<ROUTINE MD-HANDWHEEL-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL CA ,MD-DOOR-STEM " ragt aus " THE ,MD-UNDERBRIDGE-DOOR " hervor.">
        <COND (<NOT ,MD-UNDERBRIDGE-OPEN> <TELL " Die Tür ist verbarrikadiert.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-SIGNAL-CABIN-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Die Kabine blickt auf zwei dunkle Bezirke. " CTHE ,MD-CLINIC-LEVER " und " D ,MD-MARKET-LEVER " stehen nebeneinander. Der Fähranlegesteg liegt " DIR ,P?EAST " und das Kaiunterstand " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-QUAY-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Regen tickt auf dem Schutzdach über " THE ,MD-MANIFEST ". Die Signalkabine liegt " DIR ,P?NORTH "." CR>)>>

<ROUTINE MD-MARKET-ROOF-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL CTHE ,MD-ROOF-BEACON " bietet etwas Schutz vor dem Wind. Die Markthalle liegt " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-HEIGHTS-STEPS-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Die letzte warme Luft steigt an " A ,MD-CIRCUIT-LEDGER " vorbei hoch. Die Galerie liegt " DIR ,P?NORTH " und die Kreuzung " DIR ,P?DOWN "." CR>)>>

<ROUTINE MD-BOOSTER-GALLERY-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL CTHE ,MD-BOOSTER-MOUNT " ist auf Augenhöhe. " DIR ,P?NORTH " sickert Licht aus der Akkumulatorhalle. Der Aussichtspunkt öffnet sich " DIR ,P?EAST "." CR>)>>

<ROUTINE MD-ACCUMULATOR-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL CTHE ,MD-BUFFER-SOCKET " leuchtet in der dunklen Halle. Wind bläst vom Aussichtspunkt " DIR ,P?NORTH " herein. Die Halle verengt sich " DIR ,P?SOUTH " zum Verstärker." CR>)>>

<ROUTINE MD-LOOKOUT-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Beide Bezirksdächer sind neben " THE ,MD-CROSSOVER-HORN " sichtbar. Die Akkumulatorhalle liegt " DIR ,P?SOUTH ", die Verstärkergalerie " DIR ,P?WEST " und das Übergabehaus " DIR ,P?NORTH "." CR>)>>

<ROUTINE MD-TRANSFER-HOUSE-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Der Boden vibriert unter " A ,MD-TRANSFER-DRUM ". Der Aussichtspunkt liegt " DIR ,P?SOUTH " und der Leitungsweg " DIR ,P?EAST "." CR>)>>

<ROUTINE MD-LINE-WALK-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Du befindest dich über dem Brückenzugang. " CA ,MD-INSPECTION-LATCH " sichert die Versorgungsebene " DIR ,P?EAST ". Das Übergabehaus liegt " DIR ,P?WEST "." CR>)>>

<ROUTINE MD-X-TIDE-ARCADE-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Eine Kette tickt gegen " A ,MD-X-BOLLARD ". Der Versunkene Lesesaal liegt " DIR ,P?NORTH "." CR>)>>

<ROUTINE MD-X-DROWNED-READING-ROOM-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL CA ,MD-X-SLATE " hängt in der alten Fährbibliothek. Die Arkade öffnet sich " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-X-PUMP-WALK-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Der letzte Bogen federt unter den Füßen. " CA ,MD-X-FOOTBOLT " und " CA ,MD-X-BASKET " sind hier." CR>)>>

<ROUTINE MD-BELL-BENCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Ein Schraubstock hält " A ,MD-BELL-MOULD "." CR>)>>

<ROUTINE MD-COMMON-LANDING-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Das Geländer endet in einem Blechvogel neben einem niedrigen " D ,MD-REHEARSAL-HOOK "." CR>)>>

<ROUTINE MD-TURN-ARCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Der Bogen verengt sich auf eine Schulterbreite. " CTHE ,MD-TURN-GATE " ist hier." CR>)>>

<ROUTINE MD-HANDOVER-PORCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL CA ,MD-HANDOVER-SLATE " hängt neben den nassen Mänteln." CR>)>>
