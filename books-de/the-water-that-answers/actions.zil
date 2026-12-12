;"Character setup."

;"The Water That Answers character identity and setup.
   No stats, no dice — pure puzzle-solving."

<CONSTANT CHARACTER-SIZE 32>
<GLOBAL HERO <ITABLE 32 0>>
<GLOBAL HERO-NAME <ITABLE 33 (BYTE) 0>>

<ROUTINE BECOME (TBL KIND)
 <PUT .TBL 0 .KIND>
 .TBL>

<ROUTINE BECAME? (TBL) <NOT <0? <GET .TBL 0>>>>

;"The hero's name: a line the reader types, kept in HERO-NAME. READ stores
  the reply lowercase, so the name is capitalised word by word. A line with
  characters outside printable ASCII is refused rather than stored half; a
  blank line keeps the current name."
<ROUTINE NAME-STATUS ("AUX" (I 1) C (STATUS 1))
 <REPEAT ()
  <SET C <GETB ,P-INBUF .I>>
  <COND (<OR <0? .C> <G? .I 119>> <RETURN>)
        (<OR <L? .C 32> <G? .C 126>> <SET STATUS 0> <RETURN>)
        (<N==? .C 32> <SET STATUS 2>)>
  <SET I <+ .I 1>>>
 .STATUS>

;"Spaces are collapsed, and a name longer than the table is cut at the last
  whole word that fits."
<ROUTINE COPY-NAME ("AUX" (I 1) (J 0) C (CAP T) (SPACE 0))
 <REPEAT ()
  <SET C <GETB ,P-INBUF .I>>
  <COND (<OR <0? .C> <G? .I 119>> <RETURN>)
        (<G? .J 31>
         <COND (<AND <N==? .C 32> <G? .SPACE 0>> <SET J .SPACE>)>
         <RETURN>)>
  <COND (<AND <==? .C 32> <OR <0? .J> <==? <GETB ,HERO-NAME <- .J 1>> 32>>>)
        (T
         <COND (<==? .C 32> <SET SPACE .J>)>
         <COND (<AND .CAP <NOT <L? .C 97>> <NOT <G? .C 122>>> <SET C <- .C 32>>)>
         <SET CAP <EQUAL? .C 32 45>>
         <PUTB ,HERO-NAME .J .C>
         <SET J <+ .J 1>>)>
  <SET I <+ .I 1>>>
 <COND (<AND <G? .J 0> <==? <GETB ,HERO-NAME <- .J 1>> 32>> <SET J <- .J 1>>)>
 <PUTB ,HERO-NAME .J 0>>

<ROUTINE NAMED? () <OR ,RPG-PRESET-NAME <NOT <0? <GETB ,HERO-NAME 0>>>>>

<ROUTINE PRINT-NAME ("AUX" (I 0) C)
 <COND (,RPG-PRESET-NAME <PRINT ,RPG-PRESET-NAME> <RTRUE>)>
 <REPEAT () <SET C <GETB ,HERO-NAME .I>> <COND (<0? .C> <RETURN>)>
  <PRINTC .C> <SET I <+ .I 1>>>>

;"Asks for a name (the book's prompt), stores it, and returns 0 when the
  line was refused, 1 when it was blank and 2 when the name was stored."
<ROUTINE ASK-NAME ("AUX" STATUS)
 <NAME-PROMPT>
 <READ ,P-INBUF ,P-LEXV>
 <SET STATUS <NAME-STATUS>>
 <COND (<==? .STATUS 2> <COPY-NAME> <SETG RPG-PRESET-NAME <>>)>
 .STATUS>

;"Objects handle story actions first; these are fallback replies."
<ROUTINE V-RPG-CHOOSE () <SAY-NO-PROFILE>>
<ROUTINE V-RPG-NAME () <SAY-NO-NAME>>
<ROUTINE V-RPG-STATUS ()
 <COND (<BECAME? ,HERO>
        <COND (<NAMED?> <PRINT-NAME> <TELL ", ">)>
        <RPG-PRESET-TITLE ,RPG-PRESET-INDEX> <TELL "." CR>)
       (T <TELL "Öffne zuerst eine Fallakte." CR>)>>

<ROUTINE V-RPG-DIAGNOSE ()
 <COND (<NOT ,CLOCK-PAUSED> <SETG CLOCK-WAIT T>)>
 <V-RPG-STATUS>>

<SYNTAX STATUS = V-RPG-CHARACTER>
<SYNONYM STATUS STAT STATS>

<ROUTINE V-RPG-CHARACTER ()
 <COND (<NOT ,CLOCK-PAUSED> <SETG CLOCK-WAIT T>)>
 <COND (<NOT <BECAME? ,HERO>> <TELL "Öffne zuerst eine Fallakte." CR>)
       (T <COND (<NAMED?> <PRINT-NAME> <CRLF>)>
          <COND (<G? ,RPG-PRESET-INDEX 0>
                 <STATUS-PROFILE> <RPG-PRESET-TITLE ,RPG-PRESET-INDEX> <CRLF>)>)>>

;"The story calls this once, after it has accepted the player's character.
  Selection, previews and naming are setup, so play starts at turn zero."
<GLOBAL RPG-STARTED <>>

<ROUTINE RPG-PREPARE () <SETG CLOCK-PAUSED T>>

<ROUTINE RPG-BEGIN (OPENING)
 <COND (,RPG-STARTED <RFALSE>)>
 <SETG RPG-STARTED T>
 <SETG CLOCK-PAUSED <>>
 <SETG CLOCK-WAIT T>
 <APPLY .OPENING>
 <RTRUE>>

;"Optional pre-game contract."
<GLOBAL RPG-PRESETS 0>
<GLOBAL RPG-PRESET-INDEX 0>
<GLOBAL RPG-PRESET-NAME <>>

<ROUTINE RPG-PRESET-COUNT ()
 <COND (<0? ,RPG-PRESETS> 0) (T <GET ,RPG-PRESETS 0>)>>

<ROUTINE RPG-PRESET-AT (INDEX)
 <COND (<OR <L? .INDEX 1> <G? .INDEX <RPG-PRESET-COUNT>>> <RFALSE>)
       (T <GET ,RPG-PRESETS .INDEX>)>>

<ROUTINE RPG-EXPORT-PRESETS ("AUX" (I 1) ENTRY ID TITLE DESC)
 <REPEAT ()
  <SET ENTRY <RPG-PRESET-AT .I>>
  <COND (<NOT .ENTRY> <RETURN>)>
  <TELL <GET .ENTRY 0>> <SET ID <TAKE-OUTPUT>>
  <RPG-PRESET-TITLE .I> <SET TITLE <TAKE-OUTPUT>>
  <RPG-PRESET-SUMMARY .I> <SET DESC <TAKE-OUTPUT>>
  <SETUP-PRESET .ID .TITLE .DESC>
  <SET I <+ .I 1>>>>

<ROUTINE RPG-SELECT-PRESET (INDEX "OPTIONAL" NAME "AUX" ENTRY)
 <SET ENTRY <RPG-PRESET-AT .INDEX>>
 <COND (<OR <NOT .ENTRY> ,RPG-STARTED <BECAME? ,HERO>> <RFALSE>)>
 <BECOME ,HERO <GET .ENTRY 1>>
 <SETG RPG-PRESET-INDEX .INDEX>
 <SETG RPG-PRESET-NAME .NAME>
 <RTRUE>>

;"Story parser vocabulary. Objects can handle each action before these defaults."

<ROUTINE NAME-PROMPT () <TELL "Gib deinen Ermittlernamen ein (bis zu 32 einfache Buchstaben, Ziffern oder Satzzeichen)." CR>>

<SYNTAX CHOOSE OBJECT = V-RPG-CHOOSE>
<SYNONYM CHOOSE SELECT WÄHLE WAEHLE>

<SYNTAX NAME OBJECT = V-RPG-NAME>
<SYNTAX DIAGNOSE = V-RPG-DIAGNOSE>
<SYNONYM DIAGNOSE CHECKUP>
<SYNTAX HINT = V-HINTS>
<SYNONYM HINT HINTS HELP>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION ACTION COMMAND)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 4>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (<EQUAL? ,HINT-LEVEL 3> <TELL .ACTION CR>)
          (T <TELL .COMMAND CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
 <COND (<NOT ,HAVE-MARKER>
        <SHOW-HINT 1
         "Die Tonbandspulen drehen sich. Jemand hat eine Aufnahme hinterlassen."
         "Der Pumpstation westlich des Treppenabsatzes beherbergt das Tonbandgerät."
         "Hör dir das Tonband an, um den Arbeitsauftrag zu hören."
         "HÖRE TONBAND">)
       (T
        <SHOW-HINT 2
         "Du hast den Arbeitsauftrag aufgeschrieben. Jemand wartet darauf."
         "Noor hat das Telefon auf dem Treppenabsatz östlich des Pumpstations installiert."
         "Benutze das Telefon, um Noor den Arbeitsauftrag zu melden."
         "BENUTZE TELEFON">)>>

<ROUTINE STATUS-PROFILE () <TELL "Profil: ">>

<ROUTINE SAY-NO-PROFILE () <TELL "Das ist kein Profil." CR>>
<ROUTINE SAY-NO-NAME () <TELL "Das hat keinen Namen zu vergeben." CR>>

;"Evidence state for the tape investigation."
<CONSTANT INV-SOLVED 2>

;"District actions."

<SYNTAX TURN OBJECT (FIND TURNBIT) (HELD CARRIED ON-GROUND IN-ROOM) = V-TURN-BARE>

<ROUTINE V-TURN-BARE () <TELL "Es lässt sich nicht drehen." CR>>

<GLOBAL SCORE-MAX 50>
<GLOBAL RANKINGS
    <LTABLE "Anrufer"
         "Leitungshorcher"
         "Vermittlungsoperator"
         "Signalverfolger"
         "Schaltkreismeister">>

<GLOBAL WT-CHART-READ <>>
<GLOBAL WT-DIVERTED <>>
<GLOBAL WT-HUMAN-BEAT <>>
<GLOBAL WT-INSTRUCTIONS <>>
<GLOBAL WT-ISOLATED <>>
<GLOBAL WT-MAP-COPY <>>
<GLOBAL WT-PROVEN <>>
<GLOBAL WT-RELEASED <>>
<GLOBAL WT-SAFETY-READ <>>
<GLOBAL WT-SIGNED <>>
<GLOBAL WT-WITNESS-HEARD <>>

<ROUTINE WT-FIXTURE-F ()
 <COND (<VERB? TAKE MOVE> <TELL "Die Bolzen reichen bis in den Beton." CR>)
       (<VERB? EXAMINE SEARCH>
        <COND (<==? ,PRSO ,WT-DIVIDER> <TELL "Zwei blanke Kratzer umrahmen den Schlitz C/4. Sonst sind die Schienen matt." CR>)
              (T <TELL "Ein weißer Faden hängt am Splitter. Hier hat jemand in Eile eine Naht aufgerissen." CR>)>)>>

<ROUTINE WT-SWITCH-BAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Zeichnung zeigt, wo Leitung C die menschliche Vermittlung verlässt. Die Übergabe ist am Messgerät unten markiert." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <COND (<NOT ,WT-CHART-READ> <SCORE-UPD 2>)> <SETG WT-CHART-READ T> <TELL "Zwei Striche stehen für Stimmen, einer für das Netz. Der dritte Strich führt zur Zählerbank, nicht zum Tor." CR>)> <RTRUE>)>>

<ROUTINE WT-METER-BANK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die weiße Nadel hat sich in einem tintengetränkten Halbmond niedergelassen, nicht an ihrem Anschlag." CR> <RTRUE>)
       (<VERB? KNOCK>
        <COND (<NOT ,WT-HUMAN-BEAT> <SETG WT-HUMAN-BEAT T> <SCORE-UPD 3>)>
        <TELL "Bei den ersten beiden Klicks hebt sich eine rote Lasche: NETZ. Dieselbe Lasche sitzt an der Sicherung im Osten." CR>
        <TELL "Die Nadel zuckt beim dritten Klick des Tonbands. Ein Geräusch könnte die Brücke überqueren, auch wenn der Tormotor das nicht konnte." CR> <RTRUE>)>>

<ROUTINE WT-FUSE-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE SEARCH MOVE USE TAKE>
        <COND (,WT-ISOLATED <TELL "Die rote Lasche steht heraus. Der Draht liegt still." CR>)
              (<VERB? EXAMINE SEARCH>
               <TELL "Eine Kupferbrücke umgeht die Sicherung. Ein Zug an der roten Lasche trennt das Netz. Zwei Striche erinnern an den Schaltplan." CR>)
              (<NOT ,WT-CHART-READ> <TELL "Zwei Striche oder drei? Der Plan nördlich des Messgeräts müsste das klären." CR>)
              (<NOT ,WT-HUMAN-BEAT> <TELL "Welche Lasche reagiert auf die ersten beiden Klicks? Klopf an das Messgerät im Westen." CR>)
              (T <SETG WT-ISOLATED T> <SETG LOUD <>> <SCORE-UPD 4>
                 <TELL "Du ziehst die rote Lasche. Zwei Klicks verstummen. Der dritte bleibt. Im Gegenrelais im Osten summt es leise." CR>)>
        <RTRUE>)>>

<ROUTINE WT-COUNTER-RELAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Shunt ist mit C/4 gestempelt, dann noch einmal mit einem zweiten Satz Initialen. Er könnte in die schwarze Prüfbuchse des Insel-Messgeräts passen." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,WT-COUNTER-RELAY-PROP ,WINNER>>>
        <TELL "Eine Seite des Shunts ist warm, obwohl keine Schiene ihn berührt." CR> <RFALSE>)>>

<ROUTINE WT-SURVEY-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Karte hat eine Vertiefung dort, wo das Relief eine Insel zeigen sollte." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Ein Grenzstift wurde über die ausgelassene Insel getrieben. Unter deinem Daumen ist er rau, nicht wie die anderen glattgewetzt." CR> <RTRUE>)>>

<ROUTINE WT-MAP-CABINET-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Schrank enthält das leere Registrierbrett, das eine vollständige zweite Vermessung enthalten sollte." CR> <RTRUE>)
       (<VERB? OPEN>
        <COND (T <COND (<NOT ,WT-MAP-COPY> <SCORE-UPD 2>)> <SETG WT-MAP-COPY T> <TELL "Ein ausgekratzter Pauspapier zeigt noch immer einen Kriechgang zwischen dem ursprünglichen Tor und der Rettungsrutsche. Er ist nicht im öffentlichen Plan eingezeichnet." CR>)> <RTRUE>)>>

<ROUTINE WT-WASHDOWN-RACK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein weißer Tuchlappen trägt den gedruckten Namen Elin Reed. Risa am Kai führt die Namensliste." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,WT-WASHDOWN-RACK-PROP ,WINNER>>>
        <TELL "Die Stichlöcher sind trocken; er wurde von einem nassen Mantel abgeschnitten und hierher gebracht." CR> <RFALSE>)>>

<ROUTINE WT-SAMPLERS-NOOK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Messpunkt hat dasselbe C/4-Präfix wie der nummerierte Shunt. Ein isolierter Prüfpunkt führt in den Torrücklauf." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN USE>
        <COND (,WT-PROVEN <TELL "Du hast die Rücklaufquelle bereits lokal nachgewiesen." CR>) (<NOT <IN? ,WT-COUNTER-RELAY-PROP ,WINNER>> <TELL "Die Messbuchse nimmt einen nummerierten Shunt. Ohne ihn würde die Anzeige schweben." CR>) (<NOT ,WT-ISOLATED> <TELL "Beide Leitungen bewegen den Zeiger. Zieh erst die Sicherung auf der Netzseite." CR>)
              (T <SETG WT-PROVEN T> <SCORE-UPD 5> <TELL "Die isolierte Nadel bewegt sich über ihre Markierungslinie. Der Ruf ist im Insel-Rücklauf, selbst wenn die Telefonvermittlung getrennt ist." CR>)> <RTRUE>)>>

<ROUTINE WT-RELAY-STAIR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Spulenkern wurde so dünn abgezogen, dass er ein Signal ohne eine physische Leitung aufnehmen kann." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Der dritte Klick klingt durch deinen Daumen. Der Ermittler auf dem Tonband ritt auf dem Schaltkreis." CR> <RTRUE>)>>

<ROUTINE WT-HAND-LATCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Torriegel ist eine manuelle Sicherheitsfreigabe, kein Schloss. Auf der Bleiplatte südlich der Rückkehrfahne steht, was du zuerst tun musst." CR> <RTRUE>)
       (<VERB? MOVE>
        <COND (,WT-RELEASED <TELL "Der Torriegel ist in Ruhestellung; die doppelte Einspeisung bleibt isoliert." CR>) (<NOT ,WT-SAFETY-READ> <TELL "Ein Bleisiegel verweist auf die Platte unter der Rückführungsfahne." CR>)
              (<NOT ,WT-PROVEN> <TELL "Der Griff springt zurück. Ohne Messung am Probenknopf gibt es keine Freigabe." CR>)
              (<NOT ,WT-ISOLATED> <TELL "Der Riegel widersteht. Die Rücklaufleitung ist noch aktiv." CR>) (T <SETG WT-RELEASED T> <SCORE-UPD 5> <TELL "Du bewegst den Riegel gegen den Restdruck. Die westliche Führung ist frei; die doppelte Einspeisung ist jetzt sowohl mechanisch als auch elektrisch isoliert." CR>)> <RTRUE>)>>

<ROUTINE WT-SIGNAL-SHELTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Unter dem Brett befinden sich Kratzer, die von der Flussseite gemacht wurden." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Ein Datum stimmt mit dem Band überein. Eine Reihe großer Kreuze folgt, dann die kleinen Initialen E.R." CR> <RTRUE>)>>

<ROUTINE WT-FOG-LOOKOUT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Fenstersims bietet einen klaren Sichtstrahl zur verlorenen Rettungsrutsche." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Aus dem kleinen Fenster fluchten die alte Fährlaterne und die Scheinfassade der Station. Du kannst genau sehen, warum der Straßenposten das Boot nicht gesehen hat." CR> <RTRUE>)>>

<ROUTINE WT-DISPATCH-ALCOVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Horn hat zwei Wege zur Außenwelt. Die Leitung ist nicht die, die zurück zu Noor führt." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (T <COND (<NOT ,WT-WITNESS-HEARD> <SCORE-UPD 3>)> <SETG WT-WITNESS-HEARD T> <TELL "Eine ferne Frau sagt, deine Position nicht preiszugeben. Dieses Mal sagt sie es nach einer Pause und wartet auf deine Antwort." CR>)> <RTRUE>)>>

<ROUTINE WT-RETURN-VANE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Wetterfahne ändert die Richtung, in die die Rücklaufleitung ausstrahlt. Ohne das Notfallverfahren könnte der Sender in jede Richtung zeigen." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <COND (,WT-DIVERTED <TELL "Die Übertragung bleibt auf den Signalunterstand gerichtet." CR>) (<NOT ,WT-INSTRUCTIONS> <TELL "Der Stab dreht sich nicht ohne das Notfallverfahren." CR>)
              (<NOT <AND ,WT-ISOLATED ,WT-PROVEN ,WT-RELEASED>>
               <TELL "Das Schild fordert zuerst drei Prüfungen: die Vermittlung isolieren, den Insel-Rücklauf nachweisen und den Handriegel öffnen." CR>)
              (T <SETG WT-DIVERTED T> <SCORE-UPD 5> <TELL "Der Stab zeigt auf den alten Signalunterstand. Die Torlinie kann jetzt gemeldet werden, ohne zu sagen, wo du bist." CR>)> <RTRUE>)>>

<ROUTINE WT-BYPASS-STAIR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Schild wurde von jemandem geätzt, der erwartete, dass die Stationsmannschaft es auf dem Weg zurück nach oben lesen würde." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <COND (<NOT ,WT-INSTRUCTIONS> <SCORE-UPD 3>)> <SETG WT-INSTRUCTIONS T> <SETG WT-SAFETY-READ T> <TELL "Es listet drei physische Operationen auf: die öffentliche Leitung isolieren, den Insel-Rücklauf nachweisen, den Torriegel lösen. Mit allen dreien kann Noor die Warnung erhalten, ohne die Stimme weiterzuleiten." CR>)> <RTRUE>)>>

<ROUTINE WT-DISTRICT-CHOICES ()
 <COND (<==? ,HERE ,WT-QUAY-TURN>
   <CHOICE "wt-quay-turn.north" "Nord: Tallyvorraum" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-quay-turn.west" "West: Expeditionsecke" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
        <CHOICE "wt-quay.ask" "Mit Risa über die vermisste Arbeiterin sprechen" "untersuche Risa" ,CHOICE-INVESTIGATE 85>)
       (<==? ,HERE ,WT-TALLY-PORCH>
   <CHOICE "wt-tally-porch.south" "Süd: Quaiwende" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-tally-porch.west" "West: Rückführungsflügel" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
        <CHOICE "wt-tally.rope" "Das trockene Seil untersuchen" "untersuche Seil" ,CHOICE-INVESTIGATE 75>)>
 <COND
  (<EQUAL? ,HERE ,WT-SWITCH-BAY>
   <CHOICE "wt-switch-bay.observe" "Schaltplan untersuchen" "untersuche plan" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-switch-bay.act" "Schaltplan lesen" "lies plan" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-switch-bay.south" "Geh nach Süden zur Zählerbank" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-switch-bay.north" "Geh nach Norden zur Pumpstation" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-METER-BANK>
   <CHOICE "wt-meter-bank.observe" "Ersatzmessgerät untersuchen" "untersuche ersatzmessgerät" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-meter-bank.act" "Ersatzmessgerät klopfen" "klopfe ersatzmessgerät" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-meter-bank.east" "Geh nach Osten zum Sicherungsraum" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-meter-bank.north" "Geh nach Norden zum Schaltfeld" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-FUSE-ROOM>
   <CHOICE "wt-fuse-room.east" "Ost: Gegenrelaisraum" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fuse-room.observe" "Bypass-Sicherung untersuchen" "untersuche bypass-sicherung" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-fuse-room.act" "Fittings der Bypass-Sicherung prüfen" "durchsuche bypass-sicherung" ,CHOICE-PROGRESS 85>
   <COND (<NOT ,WT-ISOLATED>
          <CHOICE "wt-fuse-room.pull" "Die Netzsicherung ziehen" "ziehe Sicherung" ,CHOICE-PROGRESS 88>)>
   <CHOICE "wt-fuse-room.west" "Geh nach Westen zur Zählerbank" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-COUNTER-RELAY>
   <CHOICE "wt-counter-relay.west" "West: Sicherungsraum" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <COND (<IN? ,WT-COUNTER-RELAY-PROP ,HERE>
   <CHOICE "wt-counter-relay.observe" "Nummerierten Shunt untersuchen" "untersuche nummerierten shunt" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,WT-COUNTER-RELAY-PROP ,HERE>
   <CHOICE "wt-counter-relay.act" "Nummerierten Shunt nehmen" "nimm nummerierten shunt" ,CHOICE-PROGRESS 85>
          )> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SURVEY-LANDING>
   <CHOICE "wt-survey-landing.east" "Ost: Kartenschrank" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-survey-landing.observe" "Reliefplan untersuchen" "untersuche reliefplan" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-survey-landing.act" "Reliefplan ertasten" "berühre reliefplan" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-survey-landing.up" "Geh nach oben zum Treppenabsatz" "oben" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-MAP-CABINET>
   <CHOICE "wt-map-cabinet.east" "Ost: Spülgestell" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-map-cabinet.west" "West: Vermessungsabsatz" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-map-cabinet.observe" "Stahlschrank untersuchen" "untersuche stahlschrank" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-map-cabinet.act" "Stahlschrank öffnen" "öffne stahlschrank" ,CHOICE-PROGRESS 85> <RTRUE>)
  (<EQUAL? ,HERE ,WT-WASHDOWN-RACK>
   <CHOICE "wt-washdown-rack.east" "Ost: Probentmulde" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-washdown-rack.west" "West: Kartenschrank" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <COND (<IN? ,WT-WASHDOWN-RACK-PROP ,HERE>
   <CHOICE "wt-washdown-rack.observe" "Untersuche den Namensaufnäher" "untersuche Namensaufnäher" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,WT-WASHDOWN-RACK-PROP ,HERE>
   <CHOICE "wt-washdown-rack.act" "Nimm den Namensaufnäher" "nimm Namensaufnäher" ,CHOICE-PROGRESS 85>
          )> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SAMPLERS-NOOK>
   <CHOICE "wt-samplers-nook.west" "West: Spülgestell" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-samplers-nook.observe" "Untersuche den Probenknopf" "untersuche Probenknopf" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-samplers-nook.act" "Drehe den Probenknopf" "drehe Probenknopf" ,CHOICE-PROGRESS 85> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RELAY-STAIR>
   <CHOICE "wt-relay-stair.south" "Süd: Handriegel" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-relay-stair.north" "Nord: Signalunterstand" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-relay-stair.observe" "Untersuche die Induktionsspule" "untersuche Induktionsspule" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-relay-stair.act" "Betaste die Induktionsspule" "berühre Induktionsspule" ,CHOICE-PROGRESS 85> <RTRUE>)
  (<EQUAL? ,HERE ,WT-HAND-LATCH>
   <CHOICE "wt-hand-latch.north" "Nord: Relaistreppe" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-hand-latch.observe" "Untersuche den Torverschluss" "untersuche Torverschluss" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-hand-latch.act" "Ziehe den Torverschluss" "ziehe Torverschluss" ,CHOICE-PROGRESS 85> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SIGNAL-SHELTER>
   <CHOICE "wt-signal-shelter.west" "West: Nebelausguck" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-signal-shelter.south" "Süd: Relaistreppe" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-signal-shelter.observe" "Untersuche die zersplitterte Bank" "untersuche zersplitterte Bank" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-signal-shelter.act" "Durchsuche die zersplitterte Bank" "durchsuche zersplitterte Bank" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-signal-shelter.down" "Geh hinunter zum Treppenabsatz" "unten" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-FOG-LOOKOUT>
   <CHOICE "wt-fog-lookout.east" "Ost: Signalunterstand" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fog-lookout.observe" "Untersuche den Ausguckladen" "untersuche Ausguckladen" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-fog-lookout.act" "Öffne den Ausguckladen" "öffne Ausguckladen" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-fog-lookout.south" "Geh nach Süden zur Expeditionsecke" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-DISPATCH-ALCOVE>
   <CHOICE "wt-dispatch-alcove.observe" "Untersuche das Notfallhorn" "untersuche Notfallhorn" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-dispatch-alcove.act" "Höre auf das Notfallhorn" "höre Notfallhorn" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-dispatch-alcove.north" "Geh nach Norden zum Nebelausguck" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-dispatch-alcove.east" "Geh nach Osten zur Quaiwende" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RETURN-VANE>
   <CHOICE "wt-return-vane.south" "Süd: Bypasstreppe" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-return-vane.east" "Ost: Tallyvorraum" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-return-vane.observe" "Untersuche die Rückführungsfahne" "untersuche Rückführungsfahne" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-return-vane.act" "Drehe die Rückführungsfahne" "drehe Rückführungsfahne" ,CHOICE-PROGRESS 85> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BYPASS-STAIR>
   <CHOICE "wt-bypass-stair.north" "Nord: Rückführungsflügel" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-bypass-stair.observe" "Untersuche die Bleiplatte" "untersuche Bleiplatte" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-bypass-stair.act" "Lies die Bleiplatte" "lies Bleiplatte" ,CHOICE-PROGRESS 85> <RTRUE>)>>

<GLOBAL DOCTOR-SKILLS <LTABLE 0>>
<GLOBAL REPORTER-SKILLS <LTABLE 0>>
<GLOBAL MECHANIC-SKILLS <LTABLE 0>>
<SETG RPG-PRESETS <LTABLE <TABLE "doctor" DOCTOR-SKILLS>
                         <TABLE "reporter" REPORTER-SKILLS>
                         <TABLE "mechanic" MECHANIC-SKILLS>>>

<GLOBAL HAVE-MARKER <>>
<GLOBAL HEARD-TRACK <>>
<GLOBAL REPORT-DETAIL 0>
<GLOBAL LOUD <>>
<GLOBAL RESPONSE-LOGGED <>>
<GLOBAL CALLED-PARTNER <>>
<GLOBAL EVIDENCE-CHECK <TABLE 0>>

<SYNTAX USE OBJECT = V-USE>
<SYNONYM USE BENUTZ BENUTZE NUTZE>
<SYNTAX STUDY OBJECT = V-SEARCH>
<SYNTAX PRY OBJECT = V-OPEN>
<SYNTAX CALL OBJECT = V-CALL-PARTNER>
<SYNONYM CALL RUF RUFE>
<SYNTAX CALL NOOR = V-CALL-NOOR>

<ROUTINE V-CALL-PARTNER () <TELL "Du brauchst das Stationstelefon, um Noor anzurufen." CR>>

<ROUTINE V-CALL-NOOR ()
 <COND (<==? ,HERE ,PUMP-LANDING> <PERFORM ,V?CALL-PARTNER ,TELEPHONE>)
       (T <V-CALL-PARTNER>)>>

<ROUTINE RPG-PRESET-TITLE (INDEX)
 <COND (<==? .INDEX 1> <TELL "Ärztin">)
       (<==? .INDEX 2> <TELL "Reporterin">)
       (T <TELL "Mechaniker">)>>

<ROUTINE RPG-PRESET-SUMMARY (INDEX)
 <COND (<==? .INDEX 1> <TELL "Hör, was ein versagender Atemzug verrät. Höchste Beherrschung.">)
       (<==? .INDEX 2> <TELL "Ertappe eine Stimme, die ihrer eigenen Geschichte widerspricht. Geschickt bei Befragungen.">)
       (T <TELL "Hör den Unterschied zwischen einer laufenden Pumpe und einer Aufnahme. Geschickt bei Reparaturen.">)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG HERE ,PROFILE-DESK> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <RPG-PREPARE>
 <COND (<0? ,RPG-PRESET-INDEX> <V-LOOK>)
       (T <RPG-BEGIN ,OPEN-CASE> <SETG CLOCK-WAIT <>>)>
 <MAIN-LOOP> <AGAIN>>

<ROUTINE PROFILE-DESK-F (RARG)
 <COND (<==? .RARG ,M-LOOK>
        <TELL "Um den Fall zu öffnen, gib WÄHLE ARZT, WÄHLE REPORTER oder WÄHLE MECHANIKER ein." CR>)>>

<ROUTINE CHOOSE-F ("AUX" INDEX)
 <SET INDEX <COND (<==? ,PRSO ,CARD-DOCTOR> 1)
                  (<==? ,PRSO ,CARD-REPORTER> 2) (T 3)>>
 <COND (<VERB? EXAMINE READ> <RPG-PRESET-SUMMARY .INDEX> <CRLF>)
       (<VERB? RPG-CHOOSE>
        <COND (<RPG-SELECT-PRESET .INDEX> <RPG-BEGIN ,OPEN-CASE>)>)
       (<VERB? TAKE TOUCH> <TELL "Die Akte kann hier bleiben. Wähle das Profil, um den Fall zu übernehmen." CR>)>>

<ROUTINE OPEN-CASE ()
 <SETG HERE ,PUMP-ROOM> <MOVE ,WINNER ,HERE>
 <TELL "Um 02:13 Uhr leitete Noor einen Anruf weiter, in dem du gebeten wurdest, Tor Vier zu öffnen. Es wurde vor neunzehn Jahren zugemauert." CR CR>
 <TELL D ,HERE CR> <V-LOOK>>

<ROUTINE PUMP-ROOM-F (RARG)
 <COND (<==? .RARG ,M-LOOK>
        <TELL "Schlick zeichnet die Wand hinter einer laufenden Kassettenmaschine. Eine Relaisklappe liegt daneben. Der Gang nach Osten führt zum Telefon, und ein frisches Kabel verläuft südwärts zum Schaltfeld." CR>
        <COND (<AND ,HEARD-TRACK <NOT ,RESPONSE-LOGGED>>
               <TELL "Die zweite Spur spielt noch." CR>)> <RTRUE>)>>

<ROUTINE LANDING-F (RARG)
 <COND (<==? .RARG ,M-LOOK>
        <TELL "Ein Telefon hängt an der kalten Wand. Die Kassettenrollen drehen sich durch den Eingang nach Westen. Eine Treppe führt hinunter und eine Leiter klettert hinauf zum Signalunterstand." CR>
        <COND (,LOUD <TELL "Von unten an der Treppe kommt ein langsames Schaben, als würde jemand jede Stufe mit einem Stab abtasten." CR>)> <RTRUE>)>>

<ROUTINE TAPE-F ()
 <COND (<NOT ,RPG-STARTED> <TELL "Öffne zuerst eine Fallakte." CR>)
       (<VERB? READ LISTEN EXAMINE>
        <COND (<NOT ,HAVE-MARKER>
               <SETG HAVE-MARKER T>
               <SCORE-UPD 2>
               <TELL "Eine Frau liest einen Arbeitsauftrag in ruhiger Stimme vor: »Tor Vier. Gegengewicht blockiert. Schalterkreis C vor dem Öffnen isolieren.« Du schreibst es auf. Ihr Stuhl scharrt. Von viel weiter entfernt nennt eine zweite Stimme deinen Namen." CR>
               <SETG HEARD-TRACK T>
               <SCORE-UPD 2>
               <TELL "Deine Hände umklammern das Aufnahmegerät. Die zweite Spur liegt im Schatten der ersten." CR>)
              (T <TELL "Deine Notizen sagen noch immer: Tor Vier, Schalterkreis C. Der Arbeitsauftrag ändert sich nicht." CR>)>
        <COND (<0? <GET ,EVIDENCE-CHECK 0>>
               <TELL "Die Kassette enthält noch mehr als die Worte, die du aufgeschrieben hast." CR>)>
        <RTRUE>)
       (<VERB? SEARCH>
        <COND (<NOT ,HAVE-MARKER> <TELL "Die Rollen laufen noch. Du hast nicht gehört, was auf der Kassette ist." CR>)
              (<NOT <0? <GET ,EVIDENCE-CHECK 0>>> <TELL "Du hast bereits alles mitgenommen, was du aus einem sauberen Zuhören mitnehmen kannst." CR>)
              (T <PUT ,EVIDENCE-CHECK 0 ,INV-SOLVED> <CORROBORATE>)>
        <RTRUE>)
       (<VERB? TAKE REMOVE TOUCH> <TELL "Die Rollen drehen sich. Besser die Kassette auf ihren Spulen lassen." CR>)>>

<ROUTINE CORROBORATE ()
 <SCORE-UPD 3>
 <COND (<==? ,REPORT-DETAIL 4> <FSET ,RELAY-BOX ,OPENBIT>)>
 <SETG REPORT-DETAIL ,RPG-PRESET-INDEX>
 <COND (<==? ,REPORT-DETAIL 1>
        <TELL "Zwischen den beiden Stimmen hörst du eine lange Einatmung, dann keine mehr. Die erste Frau las eine Anweisung vor. Die zweite Stimme spricht ohne zu atmen." CR>)
       (<==? ,REPORT-DETAIL 2>
        <TELL "Die erste Frau nennt ihren Nachnamen. Die zweite antwortet, bevor die Frage gestellt wurde. Jemand hat eine Antwort zu einem Gespräch hinzugefügt, das nie stattgefunden hat." CR>)
       (T <TELL "Das Pumpenrelais klickt normalerweise zweimal. Die Kassette hat drei Klicks, genau eine Sekunde auseinander. Der Ersatzauslöser ist in die Telefonleitung eingeschleift." CR>)>>

<ROUTINE WT-EXPOSED? () <OR <FSET? ,RELAY-BOX ,OPENBIT> <==? ,REPORT-DETAIL 4>>>

<ROUTINE I-WT-ANSWER ()
 <DISABLE <INT I-WT-ANSWER>>
 <COND (<OR ,WT-ISOLATED ,WT-DIVERTED> <RFALSE>)>
 <SETG LOUD T>
 <COND (<==? ,HERE ,PUMP-ROOM> <TELL CR "Ein drittes Klicken. Die Spulen drehen sich rückwärts, genau um die Länge deines Namens." CR>)
       (<==? ,HERE ,PUMP-LANDING> <TELL CR "Etwas scharrt auf der untersten Stufe. Den nächsten Schritt hörst du zuerst im Hörer." CR>)
       (T <RFALSE>)>>

<ROUTINE COVER-F ()
 <COND (<AND <WT-EXPOSED?> <VERB? EXAMINE SEARCH TOUCH>>
        <TELL "Im offenen Kasten glänzt die Spleißstelle. Ein neues Kabel führt von dort nach Süden." CR>)
       (<VERB? EXAMINE SEARCH TOUCH>
        <TELL "Die Klappe wölbt sich um eine verrostete Schraube. Sie wird sich lösen, wenn du sie vorsichtig aufhebst." CR> <RTRUE>)
       (<VERB? OPEN PUSH MOVE TAKE>
        <COND (<NOT ,HAVE-MARKER>
               <TELL "Die Klappe kann warten. Höre zuerst die Kassette." CR>)
              (<WT-EXPOSED?>
               <TELL "Die Verbindungsstelle liegt bereits frei. Bring den Arbeitsauftrag zum " THE ,TELEPHONE ,PERIOD>)
              (T <FSET ,RELAY-BOX ,OPENBIT>
                 <COND (<0? ,REPORT-DETAIL> <SETG REPORT-DETAIL 4>)>
                 <ENABLE <QUEUE I-WT-ANSWER 3>>
                 <TELL "Du löst die Klappe behutsam von der verrosteten Schraube. Darunter verbindet eine Spleißstelle das Aufnahmegerät mit der Hauptleitung." CR>)>
        <RTRUE>)>>

<ROUTINE TRACK-F ()
 <COND (<VERB? EXAMINE LISTEN READ>
        <COND (<NOT ,HEARD-TRACK> <TELL "Die zweite Spur liegt im Schatten der Hauptaufnahme." CR>)
              (,RESPONSE-LOGGED <TELL "Du hast die letzten Worte aufgezeichnet. Nichts folgt darauf." CR>)
              (T <SETG RESPONSE-LOGGED T>
                 <SCORE-UPD 5>
                 <TELL "Du spulst die zweite Spur zurück. Die Stimme bittet nicht darum, herausgelassen zu werden. Sie sagt: »Wenn sie anruft, sag nicht, wo du bist.«" CR>)>
        <RTRUE>)
       (<VERB? TAKE TOUCH> <TELL "Es ist eine zweite Aufnahme auf derselben Kassette." CR>)>>

<ROUTINE PHONE-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <TELL "Noor hat das Telefon an ihrem Schreibtisch angeschlossen. Der Hörer ist noch warm von ihrem letzten Anruf." CR>)
       (<VERB? CALL-PARTNER>
        <COND (<NOT ,HAVE-MARKER>
               <TELL "Noor hebt ab. »Höre zuerst die Kassette. Ich bin hier, wenn du mich brauchst.«" CR>)
              (<NOT ,CALLED-PARTNER>
               <SETG CALLED-PARTNER T>
               <SCORE-UPD 3>
               <TELL "Noor fragt nach der Uhrzeit, dann nach einer Sache, die du sehen kannst. Das Wachs an der Schnur ist grün. Du sagst es ihr. Sie bleibt in der Leitung, während du entscheidest, ob du zur Kassette zurückgehst oder das Telefon benutzt, um den Arbeitsauftrag zu melden." CR>)
              (T <TELL "Noor ist noch in der Leitung. Nimm dir die Zeit, die du brauchst." CR>)>
        <RTRUE>)
       (<VERB? USE>
        <COND (<NOT ,HAVE-MARKER>
               <TELL "»Ich brauche den Arbeitsauftrag«, sagt Noor. Die Kassettenmaschine ist im Westen." CR>)
              (T
               <TELL "Du liest den Auftrag zurück: Tor Vier, Schalterkreis C. Noor wiederholt den Auftrag Wort für Wort." CR>
               <COND (<G? ,REPORT-DETAIL 0> <TELL "Sie protokolliert dein bestätigendes Detail als separates Beweisstück und lässt den ursprünglichen Arbeitsauftrag für das Team unberührt." CR>
                      <COND (<==? ,REPORT-DETAIL 1> <TELL "Sie ergänzt: »zweite Sprecherin, kein Atem.« " CR>)
                            (<==? ,REPORT-DETAIL 2> <TELL "Sie bewahrt die Antwort getrennt vom ursprünglichen Anruf auf." CR>)
                            (<==? ,REPORT-DETAIL 3> <TELL "Sie schickt ein Team, um die Telefonleitung nachzuverfolgen, sobald das Wasser sinkt." CR>)
                      >)>
               <COND (<WT-EXPOSED?> <TELL "Sie sagt dem ersten Team, die Spleißstelle zu fotografieren, bevor sie sie berühren." CR>)>
               <COND (,RESPONSE-LOGGED <TELL "Du gibst ihr die letzte Warnung, ohne ihr zu sagen, wo du bist." CR>)>
               <COND (,LOUD <TELL "Als das Schaben den Treppenabsatz erreicht, trennt Noor die Verbindung. Die Schritte hören eine Stufe vor dem Ziel auf." CR>)
                     (T <TELL "In der Pumpstation verlangsamen sich die Rollen bis zum Stillstand. Zum ersten Mal heute Nacht hat das Telefon einen Wählton." CR>)>
               <COND (<AND ,WT-ISOLATED ,WT-PROVEN ,WT-RELEASED ,WT-DIVERTED>
                      <TELL "Du gibst Noor die Isolation, den lokalen Abtasttest und die manuelle Freigabe in dieser Reihenfolge. Sie hält die Rettungsleitung offen in Richtung des Unterstands, nicht des öffentlichen Netzes. Eine klare Stimme dankt dir einmal. Die Warnung ist noch auf der Kassette; sie muss nicht mehr weiter rufen." CR>)
                     (,WT-MAP-COPY
                      <TELL "Du liest ihr die fehlende Verbindung auf der Karte vor. Wenn der nächste Anrufer ein Boot einsetzen muss, hat das Team diesmal eine ehrliche Karte." CR>)>
               <COND (,WT-SIGNED
                      <TELL "Noor wiederholt Elin Reeds Namen und buchstabiert ihn für das Protokoll. Der Bericht sagt nicht mehr »unidentifizierte zweite Arbeiterin«." CR>)>
               <TELL "FALL GESCHLOSSEN" CR> <FINISH>)>
        <RTRUE>)
       (<VERB? TAKE TOUCH> <TELL "Das Telefon ist an der Wand des Treppenabsatzes festgeschraubt." CR>)>>

<ROUTINE V-USE () <TELL "Benutze etwas in der Nähe." CR>>
<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
 <TELL "Punkte: " N ,SCORE " von " N ,SCORE-MAX " Punkten, in " N ,MOVES>
 <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
 <CRLF>
 <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 12> 1>> "." CR>
 ,SCORE>

<ROUTINE RPG-EXPORT-SHEET ("AUX" NAME)
 <COND (<NOT ,RPG-STARTED> <RFALSE>)>
 <COND (<NAMED?> <PRINT-NAME>) (T <TELL "Ermittler">)>
 <SET NAME <TAKE-OUTPUT>>
 <RPG-PRESET-TITLE ,RPG-PRESET-INDEX>
 <SHEET-IDENTITY .NAME <TAKE-OUTPUT>>
 <RTRUE>>

;"Reader choices."

<ROUTINE SUGGEST-ACTIONS ()
 <COND (<EQUAL? ,HERE ,PROFILE-DESK>
        <CHOICE "case.doctor" "Fall als Ärztin übernehmen" "choose doctor" ,CHOICE-INVESTIGATE 100>
        <CHOICE "case.reporter" "Fall als Reporterin übernehmen" "choose reporter" ,CHOICE-INVESTIGATE 99>
        <CHOICE "case.mechanic" "Fall als Mechaniker übernehmen" "choose mechanic" ,CHOICE-INVESTIGATE 98>)
       (<EQUAL? ,HERE ,PUMP-ROOM>
        <COND (<NOT ,HAVE-MARKER>
               <CHOICE "pump.order" "Aufgezeichneten Arbeitsauftrag anhören" "höre tape" ,CHOICE-PROGRESS 100>)
              (T
               <COND (<0? <GET ,EVIDENCE-CHECK 0>>
                      <CHOICE "pump.check" "Zwei Stimmen zur Bestätigung trennen" "durchsuche tape" ,CHOICE-INVESTIGATE 90>)>
               <COND (<NOT <WT-EXPOSED?>>
                      <CHOICE "pump.push" "Relaisklappe für physische Beweise aufhebeln" "öffne relaisklappe" ,CHOICE-INVESTIGATE 85>)>
               <COND (<NOT ,RESPONSE-LOGGED>
                      <CHOICE "pump.listen" "Zweite Spur anhören" "höre zweite spur" ,CHOICE-INVESTIGATE 80>)>)>
        <CHOICE "pump.switchbay" "Dem frischen Kabel in das Schaltfeld folgen" "süd" ,CHOICE-INVESTIGATE 75>
        <CHOICE "pump.landing" "Zum Telefon am Treppenabsatz gehen" "ost" ,CHOICE-PROGRESS 95>)
       (<EQUAL? ,HERE ,PUMP-LANDING>
        <COND (,HAVE-MARKER
               <CHOICE "landing.report" "Arbeitsauftrag melden und Fall schließen" "benutze telefon" ,CHOICE-PROGRESS 100>
               <COND (<NOT ,CALLED-PARTNER>
                      <CHOICE "landing.support" "Noor um Unterstützung anrufen, bevor du zurückgehst" "ruf telefon" ,CHOICE-INVESTIGATE 90>)>)>
        <CHOICE "landing.return" "Zur Pumpstation zurückkehren" "west" ,CHOICE-RETURN 70>
        <CHOICE "landing.survey" "Die alten Treppenstufen der Bestandsaufnahme hinuntergehen" "unten" ,CHOICE-INVESTIGATE 75>
        <CHOICE "landing.signal" "Zum Signalunterstand hinaufklettern" "oben" ,CHOICE-INVESTIGATE 73>)
       (T <WT-DISTRICT-CHOICES>)>>

<ROUTINE WT-QUAY-ROPE-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Das Seil wurde in losen Rollen getrocknet, damit es sich noch biegt, wenn jemand es mit kalten Händen ergreift." CR>)
       (<VERB? MOVE PULL TAKE>
        <TELL "Die Arbeitslänge ist noch am Steg befestigt. Lass das lose Ende für die nächste Person." CR>)>>

<ROUTINE WT-NAME-WITNESS ()
 <COND (,WT-SIGNED <TELL "Risa hält den Finger auf den Eintrag. »Reed. Diesmal verliere ich sie nicht.«" CR>)
       (<IN? ,WT-WASHDOWN-RACK-PROP ,WINNER>
        <SETG WT-SIGNED T> <SCORE-UPD 3>
        <TELL "Risa dreht den Aufnäher in deiner Hand um. »Meine Naht. Elin hat nie gerade nähen können.« Sie setzt den Namen neben ihren eigenen und unterschreibt." CR>)
       (T <TELL "»Zwei Mäntel kamen zurück. Ein Name war herausgeschnitten.« Risa zeigt auf die Lücke in der Liste. »Unten am Waschplatz, unter dem Treppenabsatz, hingen sie.«" CR>)>
 <RTRUE>>

<ROUTINE WT-RISA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <TELL "Risa beobachtet den Teil des Quais, wo Stiefel aus dem Wasser kommen würden." CR>
        <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<AND <VERB? GIVE> <==? ,PRSO ,WT-WASHDOWN-RACK-PROP>> <WT-NAME-WITNESS>)
       (<AND <EQUAL? ,PRSO ,WT-RISA> <VERB? TELL HELLO EXAMINE>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <WT-NAME-WITNESS>)>>
