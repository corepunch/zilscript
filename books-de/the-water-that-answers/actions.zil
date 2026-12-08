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

<ROUTINE WT-SWITCH-BAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Zeichnung zeigt, wo Leitung C die menschliche Vermittlung verlässt. Die Übergabe ist am Messgerät unten markiert." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <COND (<NOT ,WT-CHART-READ> <SCORE-UPD 2>)> <SETG WT-CHART-READ T> <TELL "Zwei Striche stehen für Stimmen, einer für das Netz. Der dritte Strich führt zur Zählerbank, nicht zum Tor." CR>)> <RTRUE>)>>

<ROUTINE WT-OPERATOR-BOOTH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Beide Ohrhörer sind mit der Vermittlung verdrahtet, aber nur der linke hat einen Mikrofon-Rückweg." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "Der rechte Hörer trägt das Atmen der alten Aufnahme. Der linke Hörer trägt einen Lüfter, der jetzt dreht." CR> <RTRUE>)>>

<ROUTINE WT-CLOCK-GALLERY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die mittlere Uhr ist angelenkt, nicht stehengeblieben. Wenn man sie dreht, würde die Stempelplatte freigelegt." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Ihre Rückseite trägt den Stempel NACH TRENNUNG. Jemand brauchte eine Uhr, die weiterläuft, wenn die anderen stehen." CR> <RTRUE>)>>

<ROUTINE WT-METER-BANK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die weiße Nadel hat sich in einem tintengetränkten Halbmond niedergelassen, nicht an ihrem Anschlag." CR> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "Die Nadel zuckt beim dritten Klick des Tonbands. Ein Geräusch könnte die Brücke überqueren, auch wenn der Tormotor das nicht konnte." CR> <RTRUE>)>>

<ROUTINE WT-FUSE-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Sicherungshalterung wurde rund um eine absichtliche Kupferbrücke neu eingesetzt. Es gibt kein Anzeichen eines Kurzschlusses." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Die behelfsmäßige Brücke wurde von Hand eingebaut, nachdem das Netz bereits getrennt worden war." CR> <RTRUE>)>>

<ROUTINE WT-CABLE-WELL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das gebrochene Leerrohr bildet ein flaches U unter der Schwelle. Jemand hat das offene Ende mit einer Platte abgedeckt." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "Aus der Sackgasse kommt das Klingeln eines Telefons, das nicht mit dieser Vermittlung verbunden ist." CR> <RTRUE>)>>

<ROUTINE WT-PATCH-BALCONY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Kreide-Pfeil weist dich zum Wähler. Das Schaltbild im Schaltfeld erklärt, welcher Zweig sicher isoliert werden kann." CR> <RTRUE>)
       (<VERB? MOVE>
        <COND (,WT-ISOLATED <TELL "Der öffentliche Zweig ist bereits isoliert." CR>) (<NOT ,WT-CHART-READ> <TELL "Die verblassten Beschriftungen sehen identisch aus. Ohne das Schaltbild sieht ein Zweig wie jeder andere aus." CR>) (T <SETG WT-ISOLATED T> <SCORE-UPD 5> <TELL "Du isolierst die Vermittlung vom Torrelais. Der Reserveruf hört nicht auf, aber er kann jetzt keine aktive öffentliche Leitung mehr erreichen." CR>)> <RTRUE>)>>

<ROUTINE WT-COUNTER-RELAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Shunt ist mit C/4 gestempelt, dann noch einmal mit einem zweiten Satz Initialen. Er könnte in die schwarze Prüfbuchse des Insel-Messgeräts passen." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,WT-COUNTER-RELAY-PROP ,WINNER>>>
        <TELL "Eine Seite des Shunts ist warm, obwohl keine Schiene ihn berührt." CR> <RFALSE>)>>

<ROUTINE WT-TELEPHONE-WALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die kleine Platte ist gefedert für einen schnellen Blick auf den dahinter liegenden Leiter." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Zwei Tuchhüllen erscheinen. Eine ist verrottet. Die, die noch immer die Stimme trägt, wurde kürzlich durchgezogen." CR> <RTRUE>)>>

<ROUTINE WT-SURVEY-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Karte hat eine Vertiefung dort, wo das Relief eine Insel zeigen sollte." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Ein Grenzstift wurde über die ausgelassene Insel getrieben. Unter deinem Daumen ist er rau, nicht wie die anderen glattgewetzt." CR> <RTRUE>)>>

<ROUTINE WT-HIGH-MARK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Bleistiftkreuze markieren frühere Hochwasserstände. Das neueste Kreuz wurde unterhalb der ältesten Ablagerungsschicht gemacht." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Die letzte namentlich erwähnte Flut war vor neunzehn Jahren. Ein Zeuge hat heute Morgen eine tiefere Markierung datiert." CR> <RTRUE>)>>

<ROUTINE WT-STONE-GAGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die zwei Klappen sind angelenkt, um einen Papiermesskopf vor dem Spritzwasser zu schützen." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Die Trockenmessung geht NACH UNTEN, wenn du die Klappe hebst. Die Echtzeitsmessung kommt von unterhalb des Flussbettes." CR> <RTRUE>)>>

<ROUTINE WT-FLOOD-DOOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die breite Gusstür ist durch zum nächsten Schacht verschraubt." CR> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "Das Klopfen kommt dreimal zurück. Das dritte Geräusch ist weich und nah, wie Knöchel auf deiner Seite der Tür." CR> <RTRUE>)>>

<ROUTINE WT-SURVEY-BED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Referenzbolzen hat einen Pfeil mit kurzem Schaft. Seine Muffe kann gedreht werden, um eine alte Zahl freizulegen." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Die Muffe zeigt eine Null unterhalb des aktuell veröffentlichten Flussbettes. Jemand hat ein falsches Bezugsniveau gewählt, um die überflutete Bucht verschwinden zu lassen." CR> <RTRUE>)>>

<ROUTINE WT-CRACK-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Mikrometer-Glas hält eine Aufzeichnung der Bewegung zwischen den Hälften der Verbindung." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Das Messgerät hängt bei leichter Berührung. Der Riss hat sich jüngst geschlossen, nicht geöffnet." CR> <RTRUE>)>>

<ROUTINE WT-OUTFLOW-BEND-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein trockener Blasebalg ist über das Proberohr gespannt. Ein Stoß würde zeigen, wo das Rohr endet." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "Luft kommt aus zwei Öffnungen im Kanal zurück. Was im Plan als Sackgasse bezeichnet wurde, ist ein aktiver Zweig." CR> <RTRUE>)>>

<ROUTINE WT-ROOST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Wartungsmarkierungen enden dort, wo man stehen kann, ohne nasse Knöchel zu bekommen." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "KEIN SIGNAL UNTERHALB DIESER LINIE wurde auf dem Kopf geschrieben: Es war dazu bestimmt, von jemandem gelesen zu werden, der heraufklettert, nicht von jemandem, der herunterblickt." CR> <RTRUE>)>>

<ROUTINE WT-MAP-CABINET-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Schrank enthält das leere Registrierbrett, das eine vollständige zweite Vermessung enthalten sollte." CR> <RTRUE>)
       (<VERB? OPEN>
        <COND (T <COND (<NOT ,WT-MAP-COPY> <SCORE-UPD 2>)> <SETG WT-MAP-COPY T> <TELL "Ein ausgekratzter Pauspapier zeigt noch immer einen Kriechgang zwischen dem ursprünglichen Tor und der Rettungsrutsche. Er ist nicht im öffentlichen Plan eingezeichnet." CR>)> <RTRUE>)>>

<ROUTINE WT-INSTRUCTION-HALL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Gestell lehrt eine Türöffnung mit dem tatsächlichen Gewicht des Schlosses entfernt." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "Drücken oder ziehen – der Nachbau-Riegel gibt nach, bevor sich sein Zeiger bewegt. Ein Auszubildender könnte auf einen falschen Erfolg zählen." CR> <RTRUE>)>>

<ROUTINE WT-HEARING-BENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Gabel hängt weit genug vom Brett, um zu schwingen, ohne es zu treffen." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (T <COND (<NOT ,WT-HUMAN-BEAT> <SCORE-UPD 3>)> <SETG WT-HUMAN-BEAT T> <TELL "Der linke Zinken gibt denselben fallenden Takt, den der Arbeitsauftrag als menschlichen Atemzug bezeichnet." CR>)> <RTRUE>)>>

<ROUTINE WT-RESCUE-MOCKUP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Geschirr kann dort gezerrt werden, wo ein zweiter Arbeiter es halten würde. Das Rückzugsband hat einen abgenutzten weißen Handabdruck." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Am anderen Ende landet der Knoten genau auf Schulterhöhe eines Erwachsenen. Es muss eine zweite Person in der überfluteten Bucht gewesen sein." CR> <RTRUE>)>>

<ROUTINE WT-LIFELINE-STORE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Kurbel dreht sich durch einen ungewöhnlich freien Bogen, bevor sie die Ratsche berührt." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Eine halbe Armspanne gibt lautlos nach. Ein Arbeiter hätte unter Wasser gezogen werden können, bevor der Posten die Ratsche hörte." CR> <RTRUE>)>>

<ROUTINE WT-INSTRUCTOR-BOX-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Ausbilder hat das Freigabe-Signal zweimal gezeichnet und dann die zweite Zeichnung durchgestrichen." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Ein Tippen bedeutet HILFE SCHICKEN. Drei bedeuten HALTE DAS TOR. Die zweite Stimme des Anrufers verlangt das falsche Signal." CR> <RTRUE>)>>

<ROUTINE WT-BREATHING-RIG-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Haube ist zu steif, um sie aufzufalten, ohne an der Naht anzufangen." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Das Namensschild sagt E. Reed, nicht den Namen im Protokoll. Jemand hat das Papier aktualisiert, aber nicht das Ausrüstungsset." CR> <RTRUE>)>>

<ROUTINE WT-LAUNCH-GANTRY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Federriegel hält den Bootstrainer senkrecht vom Boden frei." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Der Riegel öffnet sich zur Wand hin, wo ein zweiter Arbeiter stehen würde, nicht zum Wasser. Es war möglich, ein Boot freizugeben, ohne gesehen zu werden." CR> <RTRUE>)>>

<ROUTINE WT-WASHDOWN-RACK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein weißer Tuchlappen trägt den gedruckten Namen Elin Reed. Ein geprägtes Sicherheitsregister sollte ihn noch annehmen." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,WT-WASHDOWN-RACK-PROP ,WINNER>>>
        <TELL "Die Stichlöcher sind trocken; er wurde von einem nassen Mantel abgeschnitten und hierher gebracht." CR> <RFALSE>)>>

<ROUTINE WT-ASSESSMENT-DESK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Register klassifiziert fehlgeschlagene Läufe in Rot und erfolgreiche Rettungen in Bleistift." CR> <RTRUE>)
       (<VERB? READ>
        <COND (,WT-SIGNED <TELL "Du hast Elin Reeds Rettungsqualifikation bereits eingetragen." CR>) (<NOT <IN? ,WT-WASHDOWN-RACK-PROP ,WINNER>> <TELL "Der geprägte Abdruck ist leer. Er braucht einen gedruckten Namen, keinen geschriebenen." CR>) (T <SETG WT-SIGNED T> <SCORE-UPD 3> <TELL "Das Namensschild passt auf die Prägung im Ausbildungsregister. Elin Reed hat die Rettungsübung drei Wochen vor der Blockade von Tor Vier bestanden. Sie kann keine unbekannte Vertretung gewesen sein." CR>)> <RTRUE>)>>

<ROUTINE WT-ISLAND-APPROACH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Markierungsstein ist völlig verrottet bis auf ein eisernes Nummernschild." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Die Insel war keine der nummerierten Torbuchtenn. Es ist ein Ort, wo jemand außerhalb des Motorstroms Schutz suchen konnte." CR> <RTRUE>)>>

<ROUTINE WT-RUBBLE-SLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Räder der Schräge sind im selben Winkel fixiert, als wären sie für ein einziges schmales Boot gemacht." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "Eine halbe Handspanne vorgeschoben und die Rillen fluchten. Die Helling wurde lange nach ihrer Sperrung wieder in Betrieb genommen." CR> <RTRUE>)>>

<ROUTINE WT-SAMPLERS-NOOK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Messpunkt hat dasselbe C/4-Präfix wie der nummerierte Shunt. Ein isolierter Prüfpunkt führt in den Torrücklauf." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <COND (,WT-PROVEN <TELL "Du hast die Rücklaufquelle bereits lokal nachgewiesen." CR>) (<NOT <IN? ,WT-COUNTER-RELAY-PROP ,WINNER>> <TELL "Die Messbuchse nimmt einen nummerierten Shunt. Ohne ihn würde die Anzeige schweben." CR>) (T <SETG WT-PROVEN T> <SCORE-UPD 5> <TELL "Die isolierte Nadel bewegt sich über ihre Markierungslinie. Der Ruf ist im Insel-Rücklauf, selbst wenn die Telefonvermittlung getrennt ist." CR>)> <RTRUE>)>>

<ROUTINE WT-REED-BED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Vorhang aus Weide verbirgt den Rand des Anlegers. Eine Bindung scheint viel jünger als die anderen zu sein." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Unter der Befestigung ist ein Streifen Stationsabsicherungsband. Jemand ist hierher gekommen und hat keinen Namen hinterlassen." CR> <RTRUE>)>>

<ROUTINE WT-SPAN-FOOTING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Steinpfeiler ist alt. Das helle Fett in den Lagerschlitzen nicht." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Unter dem Wasser fühlt sich der Fuß warm an. Ein Motor ist noch immer in der Lage, von dieser Seite Strom zu ziehen." CR> <RTRUE>)>>

<ROUTINE WT-HIDE-OF-BELLS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Glas bildet eine ordentliche Regenabdeckung, ohne den Klang völlig zu dämpfen." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Du hebst das Glas. Die Glocke ist angeschraubt, aber nicht verbunden. Jemand testete einen Ersatzalarm für die Männer auf der Insel." CR> <RTRUE>)>>

<ROUTINE WT-RESCUE-SLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Seil des Rettungsrings wurde an einem anderen Punkt gespleißt als sein Zwilling an der Wand." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Das Seil endet knapp vor der Wasserlinie. Die eigentliche Rettung konnte nur von einem Boot aus stattgefunden haben, nicht vom Inselrand aus." CR> <RTRUE>)>>

<ROUTINE WT-ROPE-LOFT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Jacke hat eine alte diagonale Reparatur dort, wo ein nasser Gurt durchreißen könnte." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Du schlägst die Manschette zurück. Die schmale Innennaht hält zwei kleine Perforationen. Sie gehörte zum selben Rettungsgeschirr wie die Trainingsattrappe." CR> <RTRUE>)>>

<ROUTINE WT-SHINGLE-PERCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Wetterfahne hat keine Kompassbuchstaben. Ihr Hersteller benutzte sie, um die Strömungsrichtung von oben abzugleichen." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Quer zur Strömung gerichtet, wirft seine kurze Platte einen Lichtstreifen auf die verborgene Quelllinie unterhalb des Tores." CR> <RTRUE>)>>

<ROUTINE WT-RELAY-STAIR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Spulenkern wurde so dünn abgezogen, dass er ein Signal ohne eine physische Leitung aufnehmen kann." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Der dritte Klick klingt durch deinen Daumen. Der Ermittler auf dem Tonband ritt auf dem Schaltkreis." CR> <RTRUE>)>>

<ROUTINE WT-MESSAGE-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Wagen kann entweder eine empfangene Nachricht oder eine nur zur Zustellung gestanzte Nachricht stempeln." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Die Zeiten sind alle ausgehend. Die Station hat auf den ursprünglichen Notruf nie eine Antwort erhalten." CR> <RTRUE>)>>

<ROUTINE WT-CAPSTAN-CROWN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine kleine Ankerwinde könnte die Antenne geschwenkt haben, bevor Überkopf-Strom ankam." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Ihre Rastung zeigt flussabwärts, zur Insel hin. Das ursprüngliche Notsignal war dazu bestimmt, über Wasser zu gehen, nicht entlang der öffentlichen Leitung." CR> <RTRUE>)>>

<ROUTINE WT-INTERLOCK-CAGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Ende des Riegels ist mit neuerem Metall beschichtet als der Rest." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Die Klinke drückt in eine von Hand geschnittene Vertiefung. Wer immer den doppelten Torkreis eingebaut hat, konnte die Verriegelung von außerhalb des Käfigs geschlossen halten." CR> <RTRUE>)>>

<ROUTINE WT-CALL-REGISTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Anzeige zeigt einen Zählerstand statt eines Lautstärkepegels. Die letzte Ziffer kann nicht mit dem eigenen Schalter auf Null gestellt werden." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Die Station hat eine Adresse zweimal gewählt. Das zweite Mal wartete sie nicht einmal darauf, dass die Verbindung zustande kommt." CR> <RTRUE>)>>

<ROUTINE WT-DRAIN-LOOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Kabelform hält die Anschlussenden auseinander. Einige Zähne sind frei von Korrosion." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Zwei Kabel heben sich wie eines. Ein Abhörpaar wurde auf Tor Vier aufgeklebt, ohne das Gebäudeende zu öffnen." CR> <RTRUE>)>>

<ROUTINE WT-LAMP-TEST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Lampe hat einen separaten Testschalter mit einer Stellung, die NIEDRIGWASSER bezeichnet ist." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Die Versorgung bricht zusammen, wenn du ihn umlegst. Die Warnung für niedrigen Wasserstand war mit einem Anstieg von der anderen Seite der Insel verbunden." CR> <RTRUE>)>>

<ROUTINE WT-RECORDER-NICHE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das unmagnetisierte Stück Band dient als Trennwand. Eine laufende Wiedergabe kann nicht kopieren, was darauf ist." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,WT-RECORDER-NICHE-PROP ,WINNER>>>
        <TELL "Eine alte Fettstiftzeile liest HALTE EINEN ZOLL STUMM. Der dritte Sprecher erschien in einer absichtlichen Stille." CR> <RFALSE>)>>

<ROUTINE WT-COPPER-CISTERN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Schwimmerarm biegt sich fast im rechten Winkel über dem oberen Rand des Beckens." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Der Kontakt klickt nur auf dem Weg nach oben. In der alten Aufnahme muss der dritte Klick ein aufsteigender Stromalarm gewesen sein, kein sich schließendes Tor." CR> <RTRUE>)>>

<ROUTINE WT-SILL-CORRIDOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die breite Scheibe ist ein Warnschild auf einem einzigen Stift mit einem verblassten Pfeil und sonst nichts Offensichtlichem." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <COND (T <COND (<NOT ,WT-SAFETY-READ> <SCORE-UPD 2>)> <SETG WT-SAFETY-READ T> <TELL "Die Rückseite lautet: ISOLIERE DEN RÜCKLAUF VOR DEM LÖSEN DES HANDRIEGELS. Eine Handoperation kann selbst auf einem toten Schaltkreis aufgezeichnet werden." CR>)> <RTRUE>)>>

<ROUTINE WT-BALANCING-PIT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Boden des Betongewichts ist nass, obwohl die gesamte Grube trocken ist." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Es tropft zweimal, wartet eine Sekunde und tropft noch einmal. Das Atemintervall auf der Stimmspur hat eine physische Quelle." CR> <RTRUE>)>>

<ROUTINE WT-HAND-LATCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Torriegel ist eine manuelle Sicherheitsfreigabe, kein Schloss. Die Warnung im Schwellenkorridor gibt die sichere Reihenfolge." CR> <RTRUE>)
       (<VERB? MOVE>
        <COND (,WT-RELEASED <TELL "Der Torriegel ist in Ruhestellung; die doppelte Einspeisung bleibt isoliert." CR>) (<NOT <AND ,WT-SAFETY-READ ,WT-ISOLATED>> <TELL "Der Riegel widersteht. Die Rücklaufleitung ist noch aktiv." CR>) (T <SETG WT-RELEASED T> <SCORE-UPD 5> <TELL "Du bewegst den Riegel gegen den Restdruck. Die westliche Führung ist frei; die doppelte Einspeisung ist jetzt sowohl mechanisch als auch elektrisch isoliert." CR>)> <RTRUE>)>>

<ROUTINE WT-RELIEF-CHANNEL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Entlastungsrad hat seinen Schlitz gegen eine weiße Registrierungslinie gesetzt." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Das Sickern wird an der Markierung schmaler. Jemand hatte den Bypass so zugeschnitten, dass er leise durch die Nacht sickert." CR> <RTRUE>)>>

<ROUTINE WT-GATE-TUNNEL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Messingsschrauben der Muffe haben keine Köpfe. Sie wurden abgefeilt, nachdem die Buchse eingebaut wurde." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Unter der Muffe befindet sich ein Stück umgekehrter Stoff mit dem Stempel C/4. Er wurde von einer Elektriker-Rolle geschnitten, nicht aus dem Lager eines Tormonteurs." CR> <RTRUE>)>>

<ROUTINE WT-BEARING-WALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Stahlschiene könnte das Ende des Tores verschieben, ohne die gesamte Verbindung freizulegen." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "Nur einen Zahn verschoben, zeigt es einen gekritzelten Pfeil, der zur nassen Seite weist. Jemand hat das Tor von dort geschlossen, wo die Kassette sagt, dass niemand gestanden hat." CR> <RTRUE>)>>

<ROUTINE WT-WEIR-BRIDGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Eimer ist beschwert, um den Grund des Wehrs zu erreichen." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "Er berührt sofort den Grund. Ein weiterer Ruf kommt einen Takt später von unterhalb dessen, was der Boden sein müsste." CR> <RTRUE>)>>

<ROUTINE WT-BLIND-OPENING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Mörtelbereich um den einzigen stehenden Ziegel ist unter einem Nagel weich." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Das Zentrum der Reparatur ist kein Mauerwerk. Jemand hat einen dicken Gummistopfen über das ehemalige Sprachrohr eingehämmert." CR> <RTRUE>)>>

<ROUTINE WT-BAFFLE-YARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der bewegliche Rechen hält große Objekte auf, lässt aber das Wasser passieren." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Vollständig gehoben, gibt er ein kleines Reischen mit einem verblassten roten Faden frei. Die dunkle Strömung fließt zur Insel, nicht zur gestrandeten Straße." CR> <RTRUE>)>>

<ROUTINE WT-SIGNAL-SHELTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Unter dem Brett befinden sich Kratzer, die von der Flussseite gemacht wurden." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Ein Datum stimmt mit dem Band überein. Eine Reihe großer Kreuze folgt, dann die kleinen Initialen E.R." CR> <RTRUE>)>>

<ROUTINE WT-WATCH-WALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein kleines Paar ist eng zwischen einem modernen Isolator und der ursprünglichen Glocke gespannt." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Ein Ende führt über die Wand und wieder nach innen. Wer immer diese Wache improvisiert hat, hielt sie bewusst abseits der Telefonvermittlung." CR> <RTRUE>)>>

<ROUTINE WT-NIGHT-HUT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Etikett im Inneren der Mütze ist durchgerieben, bis auf eine lesbare Zeile: INFORMATIONSPUNKT." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,WT-NIGHT-HUT-PROP ,WINNER>>>
        <TELL "Die Mütze riecht nach Kohlerauch und frischem Regen. Sie gehört der Person, die das Feuer am Flussufer gelegt hat, nicht dem neunzehn Jahre alten Band." CR> <RFALSE>)>>

<ROUTINE WT-FERRYMAN-S-STEPS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Balken ist leicht genug zum Schleppen, liegt aber ungefähr dort, wo er abgelegt wurde." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Das Anheben des Endes legt einen geraden Stahlkratzer frei. Ganz kürzlich hat das Torteam den Steg statt der ausgeschilderten Straße benutzt." CR> <RTRUE>)>>

<ROUTINE WT-BOAT-OFFICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Dossier ist als Boot ohne Passagiere abgelegt, aber eine Markierung beim Gewicht wurde verändert." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Das Rückkehrkonto nennt zwei weitere Erwachsene. Jemand hat zwei weitere Leben genehmigt, ohne Namen einzutragen." CR> <RTRUE>)>>

<ROUTINE WT-FOG-LOOKOUT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Fenstersims bietet einen klaren Sichtstrahl zur verlorenen Rettungsrutsche." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Aus dem kleinen Fenster fluchten die alte Fährlaterne und die Scheinfassade der Station. Du kannst genau sehen, warum der Straßenposten das Boot nicht gesehen hat." CR> <RTRUE>)>>

<ROUTINE WT-STAITHE-STORE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Stützrohr ist viel breiter als nötig." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Der Schmutz bleibt an deiner Hand. Eine Kupferscheibe im Inneren des Rohres ist mit einer Gezeitenkarte eingraviert, die vor der offiziellen Flussvermessung gemacht wurde." CR> <RTRUE>)>>

<ROUTINE WT-BOATHOUSE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Nur die Schraube auf seinem Deckel ist durch Gebrauch poliert." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Im Inneren ist ein alter Überführungsanspruch um einen neuen gefaltet. Das Boot wurde als Bergungsgut neu gelistet, hat aber tatsächlich nie das Ufer verlassen." CR> <RTRUE>)>>

<ROUTINE WT-DISPATCH-ALCOVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Horn hat zwei Wege zur Außenwelt. Die Leitung ist nicht die, die zurück zu Noor führt." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (T <COND (<NOT ,WT-WITNESS-HEARD> <SCORE-UPD 3>)> <SETG WT-WITNESS-HEARD T> <TELL "Eine ferne Frau sagt, deine Position nicht preiszugeben. Dieses Mal sagt sie es nach einer Pause und wartet auf deine Antwort." CR>)> <RTRUE>)>>

<ROUTINE WT-BILLING-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Seiten wurden erst nummeriert, nachdem das überflutete Tor als verschlossen gemeldet wurde." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Das aktive Konto hat keine Adresse. Alle seine Rechnungen wurden mit einer unheilverkündenden Notiz an Noors Vermittlung geschickt: NUR STIMME." CR> <RTRUE>)>>

<ROUTINE WT-MAIL-CACHE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Umschlag ist weg; die Trockenhülse bewahrt den Poststempelabdruck." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Der Brief ging am Morgen nach der letzten Betriebsnacht durch die Post. Die offizielle Schließung beendete die Anrufe nicht." CR> <RTRUE>)>>

<ROUTINE WT-PUBLIC-REPEATER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Dienst-Repeater wiederholt denselben Impuls in jede Richtung, aber diese Halterung hat nur ein Eingangspaar." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "Zwei Stimmen sprechen übereinander. Keine der Stimmen ist die Wiederholung der anderen." CR> <RTRUE>)>>

<ROUTINE WT-BAND-CHAMBER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das isolierte Band ist eine Empfangsantenne, die unter einem Transformator offen ist, nicht durch die Erde." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Das Gummi schwillt an, wenn eine Glocke von unten klingt. Sein Empfangsende wurde auf das Telefon am Treppenabsatz gerichtet." CR> <RTRUE>)>>

<ROUTINE WT-LINE-SHOP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Schneider hat eine scharfe Backe und einen stumpfen Holzanschlag." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Das Rad hält an, bevor die Backen sich treffen. Es war so eingestellt, Draht abzuziehen, ohne ihn zu durchtrennen." CR> <RTRUE>)>>

<ROUTINE WT-PROVING-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Dichtung wurde gemacht, um den Wind auszusperren, ohne ihr Gewicht auf das arbeitende Leerrohr zu legen." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Dahinter befindet sich eine Hohlkehle von der Breite eines Mantelknopfs. Sie trägt das lebendige Echo, selbst wenn die öffentliche Leitung sicher isoliert ist." CR> <RTRUE>)>>

<ROUTINE WT-RETURN-VANE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Wetterfahne ändert die Richtung, in die die Rücklaufleitung ausstrahlt. Ohne das Notfallverfahren könnte der Sender in jede Richtung zeigen." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <COND (,WT-DIVERTED <TELL "Die Übertragung bleibt auf den Signalunterstand gerichtet." CR>) (<NOT ,WT-INSTRUCTIONS> <TELL "Der Stab dreht sich nicht ohne das Notfallverfahren." CR>)
              (<NOT <AND ,WT-ISOLATED ,WT-PROVEN ,WT-RELEASED>>
               <TELL "Das Schild fordert zuerst drei Prüfungen: die Vermittlung isolieren, den Insel-Rücklauf nachweisen und den Handriegel öffnen." CR>)
              (T <SETG WT-DIVERTED T> <SCORE-UPD 5> <TELL "Der Stab zeigt auf den alten Signalunterstand. Die Torlinie kann jetzt gemeldet werden, ohne zu sagen, wo du bist." CR>)> <RTRUE>)>>

<ROUTINE WT-ANSWER-BENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein dunkles Tuch nimmt einen Abdruck von der Unterseite der Schrift auf, wo sie zu fest gedrückt wurde." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Die einzige klare Zeile lautet NICHT DER ERSTE ANRUFER. Wer immer auf die Reservespur gesetzt wurde, versuchte noch immer, die nächste Person zu warnen." CR> <RTRUE>)>>

<ROUTINE WT-BYPASS-STAIR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Schild wurde von jemandem geätzt, der erwartete, dass die Stationsmannschaft es auf dem Weg zurück nach oben lesen würde." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <COND (<NOT ,WT-INSTRUCTIONS> <SCORE-UPD 3>)> <SETG WT-INSTRUCTIONS T> <TELL "Es listet drei physische Operationen auf: die öffentliche Leitung isolieren, den Insel-Rücklauf nachweisen, den Torriegel lösen. Mit allen dreien kann Noor die Warnung erhalten, ohne die Stimme weiterzuleiten." CR>)> <RTRUE>)>>

<ROUTINE WT-DISTRICT-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,WT-SWITCH-BAY>
   <CHOICE "wt-switch-bay.observe" "Schaltplan untersuchen" "untersuche plan" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-switch-bay.act" "Schaltplan lesen" "lies plan" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-switch-bay.east" "Geh nach Osten zur Bedienerkabine" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-switch-bay.south" "Geh nach Süden zur Zählerbank" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-switch-bay.north" "Geh nach Norden zur Pumpstation" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-OPERATOR-BOOTH>
   <CHOICE "wt-operator-booth.observe" "Gerissenes Headset untersuchen" "untersuche gerissenes headset" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-operator-booth.act" "Gerissenes Headset abhören" "höre gerissenes headset" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-operator-booth.west" "Geh nach Westen zum Schaltfeld" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-operator-booth.east" "Geh nach Osten zur Uhrgalerie" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-operator-booth.south" "Geh nach Süden zum Sicherungsraum" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-CLOCK-GALLERY>
   <CHOICE "wt-clock-gallery.observe" "Messinguhr untersuchen" "untersuche messinguhr" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-clock-gallery.act" "Messinguhr drehen" "drehe messinguhr" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-clock-gallery.west" "Geh nach Westen zur Bedienerkabine" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-clock-gallery.south" "Geh nach Süden zum Kabelschacht" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-METER-BANK>
   <CHOICE "wt-meter-bank.observe" "Ersatzmessgerät untersuchen" "untersuche ersatzmessgerät" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-meter-bank.act" "Ersatzmessgerät klopfen" "klopfe ersatzmessgerät" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-meter-bank.east" "Geh nach Osten zum Sicherungsraum" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-meter-bank.north" "Geh nach Norden zum Schaltfeld" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-meter-bank.south" "Geh nach Süden zum Patchbalkon" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-FUSE-ROOM>
   <CHOICE "wt-fuse-room.observe" "Bypass-Sicherung untersuchen" "untersuche bypass-sicherung" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-fuse-room.act" "Fittings der Bypass-Sicherung prüfen" "durchsuche bypass-sicherung" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-fuse-room.west" "Geh nach Westen zur Zählerbank" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fuse-room.east" "Geh nach Osten zum Kabelschacht" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fuse-room.north" "Geh nach Norden zur Bedienerkabine" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-CABLE-WELL>
   <CHOICE "wt-cable-well.observe" "Rücklaufkanal untersuchen" "untersuche rücklaufkanal" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-cable-well.act" "Rücklaufkanal abhören" "höre rücklaufkanal" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-cable-well.west" "Geh nach Westen zum Sicherungsraum" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-cable-well.north" "Geh nach Norden zur Uhrgalerie" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-cable-well.south" "Geh nach Süden zum Telefongang" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-PATCH-BALCONY>
   <CHOICE "wt-patch-balcony.observe" "Patchhebel untersuchen" "untersuche patchhebel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-patch-balcony.act" "Patchhebel ziehen" "ziehe patchhebel" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-patch-balcony.east" "Geh nach Osten zum Gegenrelaisraum" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-patch-balcony.north" "Geh nach Norden zur Zählerbank" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-COUNTER-RELAY>
   <COND (<IN? ,WT-COUNTER-RELAY-PROP ,HERE>
   <CHOICE "wt-counter-relay.observe" "Nummerierten Shunt untersuchen" "untersuche nummerierten shunt" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,WT-COUNTER-RELAY-PROP ,HERE>
   <CHOICE "wt-counter-relay.act" "Nummerierten Shunt nehmen" "nimm nummerierten shunt" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "wt-counter-relay.west" "Geh nach Westen zum Patchbalkon" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-counter-relay.east" "Geh nach Osten zum Telefongang" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-TELEPHONE-WALK>
   <CHOICE "wt-telephone-walk.observe" "Inspektionsplatte untersuchen" "untersuche inspektionsplatte" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-telephone-walk.act" "Inspektionsplatte öffnen" "öffne inspektionsplatte" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-telephone-walk.west" "Geh nach Westen zum Gegenrelaisraum" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-telephone-walk.north" "Geh nach Norden zum Kabelschacht" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-telephone-walk.up" "Geh nach oben zum Abrechnungsraum" "rauf" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SURVEY-LANDING>
   <CHOICE "wt-survey-landing.observe" "Reliefplan untersuchen" "untersuche reliefplan" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-survey-landing.act" "Reliefplan ertasten" "berühre reliefplan" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-survey-landing.east" "Geh nach Osten zur Hochwassermarke" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-survey-landing.south" "Geh nach Süden zur Flutschleuse" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-survey-landing.up" "Geh nach oben zum Treppenabsatz" "rauf" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-HIGH-MARK>
   <CHOICE "wt-high-mark.observe" "Eichenstab untersuchen" "untersuche eichenstab" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-high-mark.act" "Eichenstab lesen" "lies eichenstab" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-high-mark.west" "Geh nach Westen zum Vermessungsabsatz" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-high-mark.east" "Geh nach Osten zum Steinmessung" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-STONE-GAGE>
   <CHOICE "wt-stone-gage.observe" "Wandpegel untersuchen" "untersuche wandpegel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-stone-gage.act" "Wandpegel öffnen" "öffne wandpegel" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-stone-gage.west" "Geh nach Westen zur Hochwassermarke" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-stone-gage.south" "Geh nach Süden zum Rissraum" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-FLOOD-DOOR>
   <CHOICE "wt-flood-door.observe" "Eiserne Flutschleuse untersuchen" "untersuche eiserne fluttür" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-flood-door.act" "An eiserne Flutschleuse klopfen" "klopfe eiserne fluttür" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-flood-door.east" "Geh nach Osten zum Vermessungsbett" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-flood-door.north" "Geh nach Norden zum Vermessungsabsatz" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-flood-door.south" "Geh nach Süden zur Abflusskurve" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SURVEY-BED>
   <CHOICE "wt-survey-bed.observe" "Datumspflock untersuchen" "untersuche datumspflock" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-survey-bed.act" "Datumspflock drehen" "drehe datumspflock" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-survey-bed.west" "Geh nach Westen zur Flutschleuse" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-survey-bed.east" "Geh nach Osten zum Rissraum" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-survey-bed.south" "Geh nach Süden zum Horst" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-CRACK-ROOM>
   <CHOICE "wt-crack-room.observe" "Wegmessglas untersuchen" "untersuche wegmessglas" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-crack-room.act" "Wegmessglas ertasten" "berühre wegmessglas" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-crack-room.west" "Geh nach Westen zum Vermessungsbett" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-crack-room.north" "Geh nach Norden zum Steinmessung" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-crack-room.south" "Geh nach Süden zum Kartenschrank" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-crack-room.up" "Geh nach oben zum Inselzugang" "rauf" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-OUTFLOW-BEND>
   <CHOICE "wt-outflow-bend.observe" "Prüfblasebalg untersuchen" "untersuche prüfblasebalg" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-outflow-bend.act" "Prüfblasebalg drücken" "drücke prüfblasebalg" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-outflow-bend.east" "Geh nach Osten zum Horst" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-outflow-bend.north" "Geh nach Norden zur Flutschleuse" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-ROOST>
   <CHOICE "wt-roost.observe" "Höhenstreifen untersuchen" "untersuche höhenstreifen" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-roost.act" "Höhenstreifen lesen" "lies höhenstreifen" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-roost.west" "Geh nach Westen zur Abflusskurve" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-roost.east" "Geh nach Osten zum Kartenschrank" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-roost.north" "Geh nach Norden zum Vermessungsbett" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-MAP-CABINET>
   <CHOICE "wt-map-cabinet.observe" "Stahlschrank untersuchen" "untersuche stahlschrank" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-map-cabinet.act" "Stahlschrank öffnen" "öffne stahlschrank" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-map-cabinet.west" "Geh nach Westen zum Horst" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-map-cabinet.north" "Geh nach Norden zum Rissraum" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-map-cabinet.south" "Geh nach Süden zur Unterweisungshalle" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-INSTRUCTION-HALL>
   <CHOICE "wt-instruction-hall.observe" "Demonstrationsgestell untersuchen" "untersuche demonstrationsgestell" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-instruction-hall.act" "Demonstrationsgestell schieben" "schiebe demonstrationsgestell" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-instruction-hall.east" "Geh nach Osten zur Hörbank" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-instruction-hall.south" "Geh nach Süden zum Rettungsmittelspeicher" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-instruction-hall.north" "Geh nach Norden zum Kartenschrank" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-HEARING-BENCH>
   <CHOICE "wt-hearing-bench.observe" "Hörgabel untersuchen" "untersuche hörgabel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-hearing-bench.act" "Hörgabel abhören" "höre hörgabel" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-hearing-bench.west" "Geh nach Westen zur Unterweisungshalle" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-hearing-bench.east" "Geh nach Osten zum Rettungsattrappe" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RESCUE-MOCKUP>
   <CHOICE "wt-rescue-mockup.observe" "Rettungsgeschirr untersuchen" "untersuche rettungsgeschirr" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-rescue-mockup.act" "Rettungsgeschirr ziehen" "ziehe rettungsgeschirr" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-rescue-mockup.west" "Geh nach Westen zur Hörbank" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-rescue-mockup.south" "Geh nach Süden zum Atemschutzübungsraum" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-LIFELINE-STORE>
   <CHOICE "wt-lifeline-store.observe" "Untersuche die Wickeltrommel" "untersuche Wickeltrommel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-lifeline-store.act" "Drehe die Wickeltrommel" "drehe Wickeltrommel" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-lifeline-store.east" "Geh nach Osten zur Ausbilderkabine" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-lifeline-store.north" "Geh nach Norden zur Unterweisungshalle" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-lifeline-store.south" "Geh nach Süden zur Absetzhelling" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-INSTRUCTOR-BOX>
   <CHOICE "wt-instructor-box.observe" "Untersuche die Anweisungstafel" "untersuche Anweisungstafel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-instructor-box.act" "Lies die Anweisungstafel" "lies Anweisungstafel" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-instructor-box.west" "Geh nach Westen zum Rettungsmittelspeicher" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-instructor-box.east" "Geh nach Osten zum Atemschutzübungsraum" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BREATHING-RIG>
   <CHOICE "wt-breathing-rig.observe" "Untersuche die Leinwandhaube" "untersuche Leinwandhaube" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-breathing-rig.act" "Durchsuche die Leinwandhaube" "durchsuche Leinwandhaube" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-breathing-rig.west" "Geh nach Westen zur Ausbilderkabine" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-breathing-rig.north" "Geh nach Norden zur Rettungsattrappe" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-breathing-rig.south" "Geh nach Süden zum Bewertungspult" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-LAUNCH-GANTRY>
   <CHOICE "wt-launch-gantry.observe" "Untersuche die Abwurfklinke" "untersuche Abwurfklinke" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-launch-gantry.act" "Ziehe die Abwurfklinke" "ziehe Abwurfklinke" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-launch-gantry.east" "Geh nach Osten zum Spülgestell" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-launch-gantry.north" "Geh nach Norden zum Rettungsmittelspeicher" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-WASHDOWN-RACK>
   <COND (<IN? ,WT-WASHDOWN-RACK-PROP ,HERE>
   <CHOICE "wt-washdown-rack.observe" "Untersuche den Namensaufnäher" "untersuche Namensaufnäher" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,WT-WASHDOWN-RACK-PROP ,HERE>
   <CHOICE "wt-washdown-rack.act" "Nimm den Namensaufnäher" "nimm Namensaufnäher" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "wt-washdown-rack.west" "Geh nach Westen zur Absetzhelling" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-washdown-rack.east" "Geh nach Osten zum Bewertungspult" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-ASSESSMENT-DESK>
   <CHOICE "wt-assessment-desk.observe" "Untersuche das Ausbildungsregister" "untersuche Ausbildungsregister" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-assessment-desk.act" "Lies das Ausbildungsregister" "lies Ausbildungsregister" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-assessment-desk.west" "Geh nach Westen zum Spülgestell" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-assessment-desk.north" "Geh nach Norden zum Atemschutzübungsraum" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-ISLAND-APPROACH>
   <CHOICE "wt-island-approach.observe" "Untersuche die Teilungsmarkierung" "untersuche Teilungsmarkierung" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-island-approach.act" "Lies die Teilungsmarkierung" "lies Teilungsmarkierung" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-island-approach.east" "Geh nach Osten zur Schuttrampe" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-island-approach.south" "Geh nach Süden zum Schilfbett" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-island-approach.down" "Geh hinunter zum Rissraum" "runter" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RUBBLE-SLIP>
   <CHOICE "wt-rubble-slip.observe" "Untersuche die Eisenwiege" "untersuche Eisenwiege" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-rubble-slip.act" "Drücke die Eisenwiege" "drücke Eisenwiege" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-rubble-slip.west" "Geh nach Westen zum Inselzugang" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-rubble-slip.east" "Geh nach Osten zur Probentmulde" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SAMPLERS-NOOK>
   <CHOICE "wt-samplers-nook.observe" "Untersuche den Probenknopf" "untersuche Probenknopf" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-samplers-nook.act" "Drehe den Probenknopf" "drehe Probenknopf" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-samplers-nook.west" "Geh nach Westen zur Schuttrampe" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-samplers-nook.south" "Geh nach Süden zur Glockenbucht" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-REED-BED>
   <CHOICE "wt-reed-bed.observe" "Untersuche den Schilfschirm" "untersuche Schilfschirm" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-reed-bed.act" "Durchsuche den Schilfschirm" "durchsuche Schilfschirm" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-reed-bed.east" "Geh nach Osten zur Spannweite" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-reed-bed.north" "Geh nach Norden zum Inselzugang" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-reed-bed.south" "Geh nach Süden zur Rettungsrampe" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SPAN-FOOTING>
   <CHOICE "wt-span-footing.observe" "Untersuche den Lagerfuß" "untersuche Lagerfuß" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-span-footing.act" "Betaste den Lagerfuß" "berühre Lagerfuß" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-span-footing.west" "Geh nach Westen zum Schilfbett" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-span-footing.east" "Geh nach Osten zur Glockenbucht" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-HIDE-OF-BELLS>
   <CHOICE "wt-hide-of-bells.observe" "Untersuche das Glasgefäß" "untersuche Glasgefäß" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-hide-of-bells.act" "Hebe das Glasgefäß" "ziehe Glasgefäß" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-hide-of-bells.west" "Geh nach Westen zur Spannweite" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-hide-of-bells.north" "Geh nach Norden zur Probentmulde" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-hide-of-bells.south" "Geh nach Süden zur Schindelplatform" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RESCUE-SLIP>
   <CHOICE "wt-rescue-slip.observe" "Untersuche den Rettungsring" "untersuche Rettungsring" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-rescue-slip.act" "Ziehe den Rettungsring" "ziehe Rettungsring" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-rescue-slip.east" "Geh nach Osten zur Tauwerkkammer" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-rescue-slip.north" "Geh nach Norden zum Schilfbett" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-ROPE-LOFT>
   <CHOICE "wt-rope-loft.observe" "Untersuche die gerollte Jacke" "untersuche gerollte Jacke" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-rope-loft.act" "Durchsuche die gerollte Jacke" "durchsuche gerollte Jacke" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-rope-loft.west" "Geh nach Westen zur Rettungsrampe" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-rope-loft.east" "Geh nach Osten zur Schindelplatform" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-rope-loft.up" "Geh hinauf zum Nebelausguck" "rauf" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SHINGLE-PERCH>
   <CHOICE "wt-shingle-perch.observe" "Untersuche die Brüstungsfahne" "untersuche Brüstungsfahne" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-shingle-perch.act" "Drehe die Brüstungsfahne" "drehe Brüstungsfahne" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-shingle-perch.west" "Geh nach Westen zur Tauwerkkammer" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-shingle-perch.north" "Geh nach Norden zur Glockenbucht" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-shingle-perch.east" "Geh nach Osten zur Relaistreppe" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RELAY-STAIR>
   <CHOICE "wt-relay-stair.observe" "Untersuche die Induktionsspule" "untersuche Induktionsspule" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-relay-stair.act" "Betaste die Induktionsspule" "berühre Induktionsspule" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-relay-stair.east" "Geh nach Osten zum Meldungsabsatz" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-relay-stair.south" "Geh nach Süden zum Verriegelungskäfig" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-relay-stair.west" "Geh nach Westen zur Schindelplatform" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-MESSAGE-LANDING>
   <CHOICE "wt-message-landing.observe" "Untersuche den Fernschreibzettel" "untersuche Fernschreibzettel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-message-landing.act" "Lies den Fernschreibzettel" "lies Fernschreibzettel" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-message-landing.west" "Geh nach Westen zur Relaistreppe" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-message-landing.east" "Geh nach Osten zur Spillkrone" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-message-landing.south" "Geh nach Süden zum Anrufregister" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-CAPSTAN-CROWN>
   <CHOICE "wt-capstan-crown.observe" "Untersuche das Dachspill" "untersuche Dachspill" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-capstan-crown.act" "Drehe das Dachspill" "drehe Dachspill" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-capstan-crown.west" "Geh nach Westen zum Meldungsabsatz" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-capstan-crown.south" "Geh nach Süden zum Abwasserleitung" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-INTERLOCK-CAGE>
   <CHOICE "wt-interlock-cage.observe" "Untersuche die Verriegelungsklinke" "untersuche Verriegelungsklinke" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-interlock-cage.act" "Bewege die Verriegelungsklinke" "bewege Verriegelungsklinke" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-interlock-cage.east" "Geh nach Osten zum Anrufregister" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-interlock-cage.north" "Geh nach Norden zur Relaistreppe" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-interlock-cage.south" "Geh nach Süden zum Lampenprüfraum" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-CALL-REGISTER>
   <CHOICE "wt-call-register.observe" "Untersuche den Rufzähler" "untersuche Rufzähler" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-call-register.act" "Lies den Rufzähler" "lies Rufzähler" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-call-register.west" "Geh nach Westen zum Verriegelungskäfig" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-call-register.east" "Geh nach Osten zum Abwasserleitung" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-call-register.north" "Geh nach Norden zum Meldungsabsatz" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-DRAIN-LOOM>
   <CHOICE "wt-drain-loom.observe" "Untersuche den Kupferkamm" "untersuche Kupferkamm" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-drain-loom.act" "Betaste den Kupferkamm" "berühre Kupferkamm" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-drain-loom.west" "Geh nach Westen zum Anrufregister" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-drain-loom.north" "Geh nach Norden zur Spillkrone" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-drain-loom.south" "Geh nach Süden zur Kupferzisterne" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-LAMP-TEST>
   <CHOICE "wt-lamp-test.observe" "Untersuche die Bernsteinlampe" "untersuche Bernsteinlampe" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-lamp-test.act" "Teste die Bernsteinlampe" "drehe Bernsteinlampe" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-lamp-test.east" "Geh nach Osten zur Aufnahmenische" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-lamp-test.north" "Geh nach Norden zum Verriegelungskäfig" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RECORDER-NICHE>
   <COND (<IN? ,WT-RECORDER-NICHE-PROP ,HERE>
   <CHOICE "wt-recorder-niche.observe" "Untersuche das blaue Vorlaufband" "untersuche blaues Vorlaufband" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,WT-RECORDER-NICHE-PROP ,HERE>
   <CHOICE "wt-recorder-niche.act" "Nimm das blaue Vorlaufband" "nimm blaues Vorlaufband" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "wt-recorder-niche.west" "Geh nach Westen zum Lampenprüfraum" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-recorder-niche.east" "Geh nach Osten zur Kupferzisterne" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-COPPER-CISTERN>
   <CHOICE "wt-copper-cistern.observe" "Untersuche den Schwimmerarm" "untersuche Schwimmerarm" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-copper-cistern.act" "Hebe den Schwimmerarm" "ziehe Schwimmerarm" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-copper-cistern.west" "Geh nach Westen zur Aufnahmenische" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-copper-cistern.north" "Geh nach Norden zum Abwasserleitung" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-copper-cistern.down" "Geh hinunter zum Schwellenkorridor" "runter" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SILL-CORRIDOR>
   <CHOICE "wt-sill-corridor.observe" "Untersuche die Holzscheibe" "untersuche Holzscheibe" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-sill-corridor.act" "Drehe die Holzscheibe" "drehe Holzscheibe" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-sill-corridor.east" "Geh nach Osten zur Ausgleichsgrube" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-sill-corridor.south" "Geh nach Süden zum Entlastungskanal" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-sill-corridor.up" "Geh hinauf zur Kupferzisterne" "rauf" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BALANCING-PIT>
   <CHOICE "wt-balancing-pit.observe" "Untersuche das Hängegewicht" "untersuche Hängegewicht" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-balancing-pit.act" "Betaste das Hängegewicht" "berühre Hängegewicht" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-balancing-pit.west" "Geh nach Westen zum Schwellenkorridor" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-balancing-pit.east" "Geh nach Osten zum Handriegel" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-HAND-LATCH>
   <CHOICE "wt-hand-latch.observe" "Untersuche den Torverschluss" "untersuche Torverschluss" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-hand-latch.act" "Ziehe den Torverschluss" "ziehe Torverschluss" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-hand-latch.west" "Geh nach Westen zur Ausgleichsgrube" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-hand-latch.south" "Geh nach Süden zum Lagergang" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RELIEF-CHANNEL>
   <CHOICE "wt-relief-channel.observe" "Untersuche das Entlastungsrad" "untersuche Entlastungsrad" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-relief-channel.act" "Drehe das Entlastungsrad" "drehe Entlastungsrad" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-relief-channel.east" "Geh nach Osten zum Schleusendurchgang" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-relief-channel.north" "Geh nach Norden zum Schwellenkorridor" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-relief-channel.south" "Geh nach Süden zur Wehrbrücke" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-GATE-TUNNEL>
   <CHOICE "wt-gate-tunnel.observe" "Untersuche den Bronzekragen" "untersuche Bronzekragen" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-gate-tunnel.act" "Durchsuche den Bronzekragen" "durchsuche Bronzekragen" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-gate-tunnel.west" "Geh nach Westen zum Entlastungskanal" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-gate-tunnel.east" "Geh nach Osten zum Lagergang" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-gate-tunnel.south" "Geh nach Süden zur Blindöffnung" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BEARING-WALK>
   <CHOICE "wt-bearing-walk.observe" "Untersuche das Lagergleitstück" "untersuche Lagergleitstück" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-bearing-walk.act" "Drücke das Lagergleitstück" "drücke Lagergleitstück" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-bearing-walk.west" "Geh nach Westen zum Schleusendurchgang" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-bearing-walk.north" "Geh nach Norden zum Handriegel" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-bearing-walk.south" "Geh nach Süden zum Pralldamm" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-WEIR-BRIDGE>
   <CHOICE "wt-weir-bridge.observe" "Untersuche den Peilkübel" "untersuche Peilkübel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-weir-bridge.act" "Höre auf den Peilkübel" "höre Peilkübel" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-weir-bridge.east" "Geh nach Osten zur Blindöffnung" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-weir-bridge.north" "Geh nach Norden zum Entlastungskanal" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BLIND-OPENING>
   <CHOICE "wt-blind-opening.observe" "Untersuche den Probeziegel" "untersuche Probeziegel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-blind-opening.act" "Betaste den Probeziegel" "berühre Probeziegel" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-blind-opening.west" "Geh nach Westen zur Wehrbrücke" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-blind-opening.east" "Geh nach Osten zum Pralldamm" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-blind-opening.north" "Geh nach Norden zum Schleusendurchgang" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BAFFLE-YARD>
   <CHOICE "wt-baffle-yard.observe" "Untersuche das Gitterprallelement" "untersuche Gitterprallelement" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-baffle-yard.act" "Bewege das Gitterprallelement" "bewege Gitterprallelement" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-baffle-yard.west" "Geh nach Westen zur Blindöffnung" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-baffle-yard.north" "Geh nach Norden zum Lagergang" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-baffle-yard.up" "Geh hinauf zur Bypasstreppe" "rauf" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SIGNAL-SHELTER>
   <CHOICE "wt-signal-shelter.observe" "Untersuche die zersplitterte Bank" "untersuche zersplitterte Bank" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-signal-shelter.act" "Durchsuche die zersplitterte Bank" "durchsuche zersplitterte Bank" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-signal-shelter.east" "Geh nach Osten zum Wachweg" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-signal-shelter.south" "Geh nach Süden zur Fährertreppe" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-signal-shelter.down" "Geh hinunter zum Treppenabsatz" "runter" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-WATCH-WALK>
   <CHOICE "wt-watch-walk.observe" "Untersuche die Alarmleitung" "untersuche Alarmleitung" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-watch-walk.act" "Betaste die Alarmleitung" "berühre Alarmleitung" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-watch-walk.west" "Geh nach Westen zum Signalunterstand" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-watch-walk.east" "Geh nach Osten zur Nachthütte" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-NIGHT-HUT>
   <COND (<IN? ,WT-NIGHT-HUT-PROP ,HERE>
   <CHOICE "wt-night-hut.observe" "Untersuche die Eisenbahnmütze" "untersuche Eisenbahnmütze" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,WT-NIGHT-HUT-PROP ,HERE>
   <CHOICE "wt-night-hut.act" "Nimm die Eisenbahnmütze" "nimm Eisenbahnmütze" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "wt-night-hut.west" "Geh nach Westen zum Wachweg" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-night-hut.south" "Geh nach Süden zum Nebelausguck" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-FERRYMAN-S-STEPS>
   <CHOICE "wt-ferryman-s-steps.observe" "Untersuche den Abschussbalken" "untersuche Abschussbalken" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-ferryman-s-steps.act" "Bewege den Abschussbalken" "bewege Abschussbalken" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-ferryman-s-steps.east" "Geh nach Osten zum Bootskontor" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-ferryman-s-steps.north" "Geh nach Norden zum Signalunterstand" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-ferryman-s-steps.south" "Geh nach Süden zum Stapelplatz" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BOAT-OFFICE>
   <CHOICE "wt-boat-office.observe" "Untersuche den Auftragszettel" "untersuche Auftragszettel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-boat-office.act" "Lies den Auftragszettel" "lies Auftragszettel" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-boat-office.west" "Geh nach Westen zur Fährertreppe" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-boat-office.east" "Geh nach Osten zum Nebelausguck" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-FOG-LOOKOUT>
   <CHOICE "wt-fog-lookout.observe" "Untersuche den Ausguckladen" "untersuche Ausguckladen" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-fog-lookout.act" "Öffne den Ausguckladen" "öffne Ausguckladen" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-fog-lookout.west" "Geh nach Westen zum Bootskontor" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fog-lookout.north" "Geh nach Norden zur Nachthütte" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fog-lookout.south" "Geh nach Süden zur Expeditionsecke" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fog-lookout.down" "Geh hinunter zur Tauwerkkammer" "runter" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-STAITHE-STORE>
   <CHOICE "wt-staithe-store.observe" "Untersuche den Wartungshandlauf" "untersuche Wartungshandlauf" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-staithe-store.act" "Reibe den Wartungshandlauf" "reibe Wartungshandlauf" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-staithe-store.east" "Geh nach Osten zum Bootshaus" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-staithe-store.north" "Geh nach Norden zur Fährertreppe" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BOATHOUSE>
   <CHOICE "wt-boathouse.observe" "Untersuche die Teedose" "untersuche Teedose" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-boathouse.act" "Öffne die Teedose" "öffne Teedose" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-boathouse.west" "Geh nach Westen zum Stapelplatz" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-boathouse.east" "Geh nach Osten zur Expeditionsecke" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-DISPATCH-ALCOVE>
   <CHOICE "wt-dispatch-alcove.observe" "Untersuche das Notfallhorn" "untersuche Notfallhorn" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-dispatch-alcove.act" "Höre auf das Notfallhorn" "höre Notfallhorn" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-dispatch-alcove.west" "Geh nach Westen zum Bootshaus" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-dispatch-alcove.north" "Geh nach Norden zum Nebelausguck" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-dispatch-alcove.up" "Geh hinauf zum Öffentlichen Verstärker" "rauf" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BILLING-ROOM>
   <CHOICE "wt-billing-room.observe" "Untersuche das Kassenbuch" "untersuche Kassenbuch" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-billing-room.act" "Lies das Kassenbuch" "lies Kassenbuch" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-billing-room.east" "Geh nach Osten zum Postfach" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-billing-room.south" "Geh nach Süden zur Bandkammer" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-billing-room.down" "Geh hinunter zum Telefongang" "runter" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-MAIL-CACHE>
   <CHOICE "wt-mail-cache.observe" "Untersuche die Poststempelhülle" "untersuche Poststempelhülle" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-mail-cache.act" "Lies die Poststempelhülle" "lies Poststempelhülle" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-mail-cache.west" "Geh nach Westen zum Abrechnungsraum" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-mail-cache.east" "Geh nach Osten zum Öffentlichen Verstärker" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-PUBLIC-REPEATER>
   <CHOICE "wt-public-repeater.observe" "Untersuche den öffentlichen Verstärker" "untersuche öffentlichen Verstärker" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-public-repeater.act" "Höre dem öffentlichen Verstärker zu" "höre öffentlichen Verstärker" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-public-repeater.west" "Geh nach Westen zum Postfach" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-public-repeater.south" "Geh nach Süden zum Prüfraum" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-public-repeater.down" "Geh hinunter zur Expeditionsecke" "runter" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BAND-CHAMBER>
   <CHOICE "wt-band-chamber.observe" "Untersuche die weiße Schlaufe" "untersuche weiße Schlaufe" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-band-chamber.act" "Betaste die weiße Schlaufe" "berühre weiße Schlaufe" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-band-chamber.east" "Geh nach Osten zur Leitungswerkstatt" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-band-chamber.north" "Geh nach Norden zum Abrechnungsraum" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-band-chamber.south" "Geh nach Süden zum Rückführungsflügel" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-LINE-SHOP>
   <CHOICE "wt-line-shop.observe" "Untersuche den Wartungsschneider" "untersuche Wartungsschneider" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-line-shop.act" "Drehe den Wartungsschneider" "drehe Wartungsschneider" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-line-shop.west" "Geh nach Westen zur Bandkammer" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-line-shop.east" "Geh nach Osten zum Prüfraum" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-PROVING-ROOM>
   <CHOICE "wt-proving-room.observe" "Untersuche die Gummidichtung" "untersuche Gummidichtung" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-proving-room.act" "Ziehe die Gummidichtung" "ziehe Gummidichtung" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-proving-room.west" "Geh nach Westen zur Leitungswerkstatt" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-proving-room.north" "Geh nach Norden zum Öffentlichen Verstärker" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-proving-room.south" "Geh nach Süden zur Bypasstreppe" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RETURN-VANE>
   <CHOICE "wt-return-vane.observe" "Untersuche die Rückführungsfahne" "untersuche Rückführungsfahne" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-return-vane.act" "Drehe die Rückführungsfahne" "drehe Rückführungsfahne" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-return-vane.east" "Geh nach Osten zur Antwortbank" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-return-vane.north" "Geh nach Norden zur Bandkammer" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-ANSWER-BENCH>
   <CHOICE "wt-answer-bench.observe" "Untersuche die Tontafel" "untersuche Tontafel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-answer-bench.act" "Reibe die Tontafel" "reibe Tontafel" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-answer-bench.west" "Geh nach Westen zum Rückführungsflügel" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-answer-bench.east" "Geh nach Osten zur Bypasstreppe" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BYPASS-STAIR>
   <CHOICE "wt-bypass-stair.observe" "Untersuche die Bleiplatte" "untersuche Bleiplatte" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-bypass-stair.act" "Lies die Bleiplatte" "lies Bleiplatte" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-bypass-stair.west" "Geh nach Westen zur Antwortbank" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-bypass-stair.north" "Geh nach Norden zum Prüfraum" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-bypass-stair.down" "Geh hinunter zum Pralldamm" "runter" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)>>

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
<SYNTAX STUDY OBJECT = V-SEARCH>
<SYNTAX PRY OBJECT = V-OPEN>
<SYNTAX CALL OBJECT = V-CALL-PARTNER>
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
 <SETG REPORT-DETAIL ,RPG-PRESET-INDEX>
 <COND (<==? ,REPORT-DETAIL 1>
        <TELL "Zwischen den beiden Stimmen hörst du eine lange Einatmung, dann keine mehr. Die erste Frau las eine Anweisung vor. Die zweite Stimme spricht ohne zu atmen." CR>)
       (<==? ,REPORT-DETAIL 2>
        <TELL "Die erste Frau nennt ihren Nachnamen. Die zweite antwortet, bevor die Frage gestellt wurde. Jemand hat eine Antwort zu einem Gespräch hinzugefügt, das nie stattgefunden hat." CR>)
       (T <TELL "Das Pumpenrelais klickt normalerweise zweimal. Die Kassette hat drei Klicks, genau eine Sekunde auseinander. Der Ersatzauslöser ist in die Telefonleitung eingeschleift." CR>)>>

<ROUTINE COVER-F ()
 <COND (<VERB? EXAMINE SEARCH TOUCH>
        <TELL "Die Klappe wölbt sich um eine verrostete Schraube. Sie wird sich lösen, wenn du sie vorsichtig aufhebst." CR> <RTRUE>)
       (<VERB? OPEN PUSH PULL TAKE>
        <COND (<NOT ,HAVE-MARKER>
               <TELL "Die Klappe kann warten. Höre zuerst die Kassette." CR>)
              (<==? ,REPORT-DETAIL 4>
               <TELL "Die Verbindungsstelle liegt bereits frei. Bring den Arbeitsauftrag zum " THE ,TELEPHONE ,PERIOD>)
              (T <SETG REPORT-DETAIL 4>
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
               <TELL "Du liest den Auftrag zurück: Tor Vier, Schalterkreis C. Noor hat genug, um die Leitung von ihrer Seite zu sperren." CR>
               <COND (<G? ,REPORT-DETAIL 0> <TELL "Sie protokolliert dein bestätigendes Detail als separates Beweisstück und lässt den ursprünglichen Arbeitsauftrag für das Team unberührt." CR>
                      <COND (<==? ,REPORT-DETAIL 1> <TELL "Sie ergänzt: »zweite Sprecherin, kein Atem.« " CR>)
                            (<==? ,REPORT-DETAIL 2> <TELL "Sie bewahrt die Antwort getrennt vom ursprünglichen Anruf auf." CR>)
                            (<==? ,REPORT-DETAIL 3> <TELL "Sie schickt ein Team, um die Telefonleitung nachzuverfolgen, sobald das Wasser sinkt." CR>)
                            (T <TELL "Sie sagt dem ersten Team, die Spleißstelle zu fotografieren, bevor sie sie berühren." CR>)>)>
               <COND (,RESPONSE-LOGGED <TELL "Du gibst ihr die letzte Warnung, ohne ihr zu sagen, wo du bist." CR>)>
               <COND (,LOUD <TELL "Als das Schaben den Treppenabsatz erreicht, trennt Noor die Verbindung. Die Schritte hören eine Stufe vor dem Ziel auf." CR>)
                     (T <TELL "In der Pumpstation verlangsamen sich die Rollen bis zum Stillstand. Zum ersten Mal heute Nacht hat das Telefon einen Wählton." CR>)>
               <COND (<AND ,WT-ISOLATED ,WT-PROVEN ,WT-RELEASED ,WT-DIVERTED>
                      <TELL "Du gibst Noor die Isolation, den lokalen Abtasttest und die manuelle Freigabe in dieser Reihenfolge. Sie hält die Rettungsleitung offen in Richtung des Unterstands, nicht des öffentlichen Netzes. Eine klare Stimme dankt dir einmal. Die Warnung ist noch auf der Kassette; sie muss nicht mehr weiter rufen." CR>)
                     (,WT-MAP-COPY
                      <TELL "Du liest ihr die fehlende Verbindung auf der Karte vor. Wenn der nächste Anrufer ein Boot einsetzen muss, hat das Team diesmal eine ehrliche Karte." CR>)>
               <COND (,WT-SIGNED
                      <TELL "Noor wiederholt Elin Reeds Namen und buchstabiert ihn für das Protokoll. Der Bericht sagt nicht mehr »unidentifizierte zweite Arbeiterin«." CR>)>
               <COND (<AND ,WT-BOARD-ASHORE <WT-BOARD-VISIBLE?>>
                      <TELL "Du erzählst Noor von der einfachen Strichliste am Quai. Sie schreibt »an Land« auf eine eigene Zeile und lässt daneben Platz für einen Namen." CR>)>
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
               <COND (<0? ,REPORT-DETAIL>
                      <CHOICE "pump.check" "Zwei Stimmen zur Bestätigung trennen" "durchsuche tape" ,CHOICE-INVESTIGATE 90>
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
        <CHOICE "landing.survey" "Die alten Treppenstufen der Bestandsaufnahme hinuntergehen" "runter" ,CHOICE-INVESTIGATE 75>
        <CHOICE "landing.signal" "Zum Signalunterstand hinaufklettern" "rauf" ,CHOICE-INVESTIGATE 73>)
       (T <WT-DISTRICT-CHOICES>)>>

;"The two sides of the landing. A public status is reversible and never
  supplies evidence. Physical mounting and orientation are separate."
<GLOBAL WT-BOARD-ASHORE <>>

<SYNTAX HANG OBJECT (HELD HAVE) ON OBJECT = V-PUT-ON>

<ROUTINE WT-BOARD-VISIBLE? ()
 <IN? ,WT-TALLY-BOARD ,WT-TALLY-HOOKS>>

<ROUTINE WT-BOARD-READING ()
 <COND (,WT-BOARD-ASHORE <TELL "AN LAND">)
       (T <TELL "WARTEND">)>
 <RTRUE>>

<ROUTINE WT-UPDATE-QUAY ()
 <COND (<AND ,WT-BOARD-ASHORE <WT-BOARD-VISIBLE?>>
        <MOVE ,WT-RISA ,WT-CUP-STEP>)
       (T <MOVE ,WT-RISA ,WT-QUAY-TURN>)>
 <RTRUE>>

<ROUTINE WT-QUAY-ROPE-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Das Seil wurde in losen Rollen getrocknet, damit es sich noch biegt, wenn jemand es mit kalten Händen ergreift." CR>)
       (<VERB? MOVE PULL TAKE>
        <TELL "Die Arbeitslänge ist noch am Steg befestigt. Lass das lose Ende für die nächste Person." CR>)>>

<ROUTINE WT-BOARD-SHELF-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<IN? ,WT-TALLY-BOARD ,WT-PEG-SHELF>
               <TELL "Das Tallyboard ruht in seiner eigenen blassen Markierung. Seine zwei Seiten lassen sich drehen, ohne das Regal zu bewegen." CR>)
              (T <TELL "Die Stelle, wo das Board getrocknet ist, ist heller als der Rest des Regals." CR>)>)
       (<VERB? RUB>
        <TELL "Die Ecke ist gerade genug geglättet, um einen Fingernagel zu schonen." CR>)>>

<ROUTINE WT-CHALK-STRIP-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "Die sorgfältige Hand schreibt: BRINGE DAS BOARD ZU DEN ZWEI HAKEN. LEGE ES AUF DIE HAKEN. DREHE DAS BOARD, SODASS ES AN LAND ZEIGT. PRÜFE VON DER QUAISEITE." CR>)
       (<VERB? RUB>
        <TELL "Ein Teil der Kreide bleibt an deinem Finger. Dieselben Worte sind tiefer in den Stein darunter geritzt." CR>)>>

<ROUTINE WT-TALLY-BOARD-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Die bemalte Seite zeigt ">
        <WT-BOARD-READING>
        <TELL ". Pflocklöcher ermöglichen es dir, beide Seiten an den Tallyhaken zu montieren; du kannst das Board drehen, wo es hängt." CR>
        <RTRUE>)
       (<VERB? TURN-BARE TURN>
        <COND (<OR <HELD? ,WT-TALLY-BOARD> <WT-BOARD-VISIBLE?>>
               <SETG WT-BOARD-ASHORE <NOT ,WT-BOARD-ASHORE>>
               <TELL "Du wendest das Tallyboard. Die Seite zeigt jetzt ">
               <WT-BOARD-READING> <TELL ,PERIOD>
               <WT-UPDATE-QUAY>)
              (T <TELL "Nimm das Board oder häng es an die Haken, bevor du es wendest." CR>)>
        <RTRUE>)
       (<AND <VERB? TAKE> <WT-BOARD-VISIBLE?>>
        <MOVE ,WT-TALLY-BOARD ,WINNER>
        <TELL "Das Board hebt sich aus beiden Haken. Vom Quai aus ist kein Wort mehr in der Öffnung." CR>
        <WT-UPDATE-QUAY>
        <RTRUE>)>>

<ROUTINE WT-TALLY-HOOKS-F ()
 <COND (<AND <EQUAL? ,PRSI ,WT-TALLY-HOOKS> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,WT-TALLY-BOARD>>
               <TELL "Nur das Tallyboard hat die zwei Pflocklöcher. Du behältst " THE ,PRSO ,PERIOD>)
              (T <MOVE ,PRSO ,PRSI>
                 <TELL "Beide Pflöcke greifen. Vom Quai aus lautet das angezeigte Wort ">
                 <WT-BOARD-READING> <TELL ,PERIOD>
                 <WT-UPDATE-QUAY>)>
        <RTRUE>)
       (<VERB? EXAMINE SEARCH>
        <COND (<WT-BOARD-VISIBLE?>
               <TELL "Das Board hängt weit genug heraus, um es zu drehen, ohne es fallen zu lassen. Die Buchstaben zeigen zum Sehschlitz." CR>)
              (T <TELL "Die zwei leeren Haken nehmen das Board auf gleicher Höhe. Es gibt keine Drähte zu überprüfen." CR>)>)
       (<VERB? CLOSE OPEN>
        <TELL "Die Haken haben keine Tür. Du kannst etwas herausheben, ohne etwas zu öffnen." CR>)>>

<ROUTINE WT-QUAY-SLIT-F ()
 <COND (<VERB? EXAMINE READ LOOK-INSIDE LOOK-THROUGH>
        <COND (<WT-BOARD-VISIBLE?>
               <TELL "Von dieser Seite des Sehschlitzes, wo jemand in einem Boot es lesen könnte, lautet das Wort ">
               <WT-BOARD-READING> <TELL ,PERIOD>)
              (T <TELL "Licht erreicht dich durch den Sehschlitz, aber kein Wort. Auf der anderen Seite hängt nichts an den Haken." CR>)>)
       (<VERB? TAKE MOVE RUB>
        <TELL "Du erreichst Stein, bevor du das Board erreichst. Die Montageseite liegt im Westen." CR>)>>

<ROUTINE WT-WAITING-CUP-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <COND (<IN? ,WT-RISA ,WT-CUP-STEP> <TELL "Risa hat den Haltebecher dort hingestellt, wo eine andere Hand ihn erreichen kann, ohne zu fragen, welche ihrer ist." CR>)
              (T <TELL "Der Boden ist trocken. Jemand hat den Griff von der Wand abgewandt gelassen." CR>)>)
       (<VERB? TAKE>
        <TELL "Eines Tages wird jemand froh sein, dass niemand diesen Haltebecher weggenommen hat." CR>)>>

<ROUTINE WT-RISA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<EQUAL? ,HERE ,WT-CUP-STEP>
               <TELL "Risa wartet an der Stufe mit einer Hand nahe dem leeren Haltebecher." CR>)
              (T <TELL "Risa beobachtet den Teil des Quais, wo Stiefel aus dem Wasser kommen würden." CR>)>
        <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,WT-RISA> <VERB? TELL HELLO EXAMINE>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<EQUAL? ,HERE ,WT-CUP-STEP>
               <TELL "»An Land sagt mir nicht, wer zurückgekommen ist«, sagt Risa. »Es sagt mir, wo ich auf sie warten soll.«" CR>)
              (T <TELL "»Ich streiche einen Namen nicht durch, weil ich die Person noch nicht gesehen habe. Wenn das Tallyboard oben ist, kann ich den Haltebecher hinausstellen, sobald es AN LAND zeigt.«" CR>)>
        <RTRUE>)>>
