;"Story actions."

<SYNTAX TILT OBJECT = V-TILT-LENS>
<SYNONYM TILT ADJUST ANGLE KIPPE KIPP>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX SIT ON OBJECT = V-MUSEUM-SIT>
<SYNTAX PRESS OBJECT = V-PUSH>
<SYNTAX PLAY OBJECT = V-MUSEUM-PLAY>
<SYNTAX SHOW OBJECT (HELD HAVE) TO OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX LISTEN = V-MUSEUM-LISTEN>
<SYNTAX HINT = V-HINTS>
<SYNONYM HINT HINTS HELP TIPP HILFE>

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
 <COND (<NOT ,LENS-READ>
        <SHOW-HINT 1
         "Bei der unzustellbaren Post fällt etwas nur in einem bestimmten Winkel ins Licht."
         "Die Prüflupe stand noch nie schräg zum Deckenlicht."
         "Kipp die Prüflupe aus Messing und lies, was ins Glas geritzt ist."
         "KIPPE PRÜFLUPE">)
       (<NOT <IN? ,MESSAGE-SPOOL ,READING-BASIN>>
        <SHOW-HINT 2
         "Die Holzspule hat eine private Adresse. Hör sie dir an."
         "In der Signalkabine kannst du die Spule in der Abspielmulde hören."
         "Leg die Spule zuerst in die Mulde."
         "STECKE HOLZSPULE IN ABSPIELMULDE">)
       (<NOT ,SIGNAL-HEARD>
        <SHOW-HINT 3
         "Auf dem Band wartet eine Stimme."
         "Die Abhörtaste neben der Mulde steuert die Wiedergabe."
         "Drück die Abhörtaste, um die Aufnahme zu hören."
         "DRÜCKE ABHÖRTASTE">)
       (<ROUTE-ARMED?>
        <SHOW-HINT 4
         "Zwei Sendetasten leuchten. Bei beiden bleibt die Stimme in der Kabine."
         "Die Antworttaste sendet eine Nachricht an eine Person. Die Gedenktaste teilt die Stille mit dem Saal."
         "Wähle die Taste, die ihrer Absicht am ehesten entspricht."
         "DRÜCKE ANTWORTTASTE oder DRÜCKE GEDENKTASTE">)
       (T <TELL "Für heute hat dir das Museum alles erzählt, was es erzählen kann." CR>)>>

<GLOBAL LENS-READ <>>
<GLOBAL SIGNAL-HEARD <>>
<GLOBAL MUSEUM-END 0>
<GLOBAL MS-MIRA-BENCH <>>

<ROUTINE V-SHOW ()
 <TELL "Hier ist niemand, dem du das zeigen kannst." CR>>

<ROUTINE MUSEUM-PLAQUE-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "Auf der Tafel steht in erhabenen Buchstaben die einzige Regel des Museums: HIER WURDE NIE ETWAS GESENDET. LASST ES BITTE RUHEN. Darunter klebt ein Zettel in der Handschrift des Hausmeisters: »Die Holzspule bei der unzustellbaren Post ist als leer eingetragen. Aber jemand hat sie vierzig Jahre lang jeden Tag in die Hand genommen. Bitte sieh nach, bevor wir das Relais abschalten.»" CR>)
       (<VERB? RUB>
  <TELL "Von den vielen Fingern sind die erhabenen Buchstaben fast flach. Das Klebeband des Hausmeisters ist frisch und klebt noch ein wenig." CR>)
       (<VERB? TAKE MOVE>
  <TELL "Die Tafel ist an die Wand geschraubt. Der Zettel ist für alle gedacht, die hier vorbeikommen." CR>)>>

<ROUTINE TICKET-COUNTER-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "Ein abgenutzter Holzschalter mit einer alten Messingkasse. Auf der obersten Karte steht der frische Stempel LETZTE NACHT. Die Tinte könnte noch verwischen. Heute kommt niemand mehr, um eine Karte zu kaufen. Morgen ist der Schalter leer. Was die letzte Schicht hinterlässt, kannst du heute noch entscheiden." CR>)
       (<VERB? RUB>
  <TELL "Du fährst über die Holzplatte. An zwei Stellen ist der Lack hell geworden. Dort hat sich der Hausmeister jeden Abend abgestützt." CR>)
       (<VERB? TAKE>
  <TELL "Du nimmst eine Karte und legst sie zurück. Sie trägt eine Platznummer, aber kein Datum. Für heute Nacht scheint das genau richtig." CR>)
       (<VERB? SMELL>
  <TELL "Frische Stempelfarbe und alter Holzlack." CR>)
       (<VERB? KNOCK>
  <TELL "Dein Klopfen hallt durchs leere Museum. Es antwortet nur das Summen des Relais, das einen Moment den Atem anzuhalten scheint." CR>)>>

<ROUTINE GLASS-CASES-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,GLASS-CASES>>
  <TELL "Die Vitrinen sind verschlossen. Die leere wartet auf eine Entscheidung. Die triffst du heute in der Signalkabine." CR>)
       (<EQUAL? ,PRSI ,GLASS-CASES> <RFALSE>)
       (<VERB? EXAMINE LOOK-INSIDE SEARCH>
  <TELL "In jeder Vitrine liegt eine ungesendete Nachricht mit einer kleinen Karte. Eine Wachswalze: eine zweimal aufgenommene Entschuldigung. Ein Telefonband: ein nie abgespielter Heiratsantrag. In Bodennähe ein Dutzend Aufnahmen, die alle mit »Schon gut» beginnen. Eine Vitrine ist leer. Auf ihrer Karte steht nur LEER. Von dort stammt die Holzspule." CR>)
       (<VERB? OPEN>
  <TELL "Die Vitrinen sind verschlossen. Die Schlüssel hat der Hausmeister mit nach Hause genommen. Draußen ist nur die Spule, die du prüfen sollst." CR>)
       (<VERB? RUB>
  <TELL "Das Glas ist kühl. Schwache Abdrücke zeigen, wo Besucher die Fingerspitzen anlegten, als wollten sie sich den Nachrichten nähern." CR>)
       (<VERB? KNOCK>
  <TELL "Klopf, klopf. Das Glas klingt leise. Die ganze Reihe Vitrinen summt ein wenig mit." CR>)
       (<VERB? LISTEN>
  <TELL "Nichts. Hier warten lauter Nachrichten auf jemanden, der sie abspielt. Dafür ist niemand mehr da." CR>)
       (<VERB? ATTACK KICK>
  <TELL "In einem Raum voller unausgesprochener Worte wäre zerbrochenes Glas wohl die schlechteste Art, etwas zu sagen." CR>)>>

<ROUTINE RELAY-F ()
 <COND (<VERB? EXAMINE>
  <COND (<EQUAL? ,HERE ,SIGNAL-BOOTH> <TELL "Hier schlägt das Herz des Relais. Die Kabel verschwinden unter dem Pult und führen durch die Wände zu allen Lautsprechern unter der Kuppel. Morgen früh schaltet jemand das Relais ab." CR>)
        (T <TELL "Von hier siehst du das Relais nicht. Aus der Signalkabine dringt ein tiefes, gleichmäßiges Summen durch die Wände." CR>)>)
       (<VERB? LISTEN>
  <TELL "Das Summen steigt und sinkt ganz leicht wie ein ruhiger Atemzug. Nach vierzig Jahren ist es das vertrauteste Geräusch im Haus." CR>)>>

<ROUTINE LOBBY-F ()
 <COND (<VERB? OPEN UNLOCK>
  <TELL "Die Eingangstür ist für die Nacht abgeschlossen. Der Hausmeister hat dir das Relais anvertraut, nicht die Straße." CR>)
       (<VERB? EXAMINE>
  <TELL "Eine altmodische Kassenhalle mit Fliesenboden und gedämpftem Licht. Kassenschalter und Messingtafel liegen gegenüber der verschlossenen Eingangstür. Im Osten und Westen führen Türen zu den Sälen. Im Norden geht ein kurzer Gang zur Signalkabine." CR>)
       (<VERB? LISTEN>
  <TELL "Nur das Summen des Relais und deine Schritte auf den Fliesen." CR>)>>

<ROUTINE GALLERY-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Ein langer, dämmriger Raum. Vom Boden bis zur Decke reichen Glasvitrinen mit kleinen Karteikarten. Wie eine Bibliothek für Dinge, die jemand beinahe gesagt hätte." CR>)
       (<VERB? LISTEN>
  <TELL "Es ist vollkommen still. Hunderte Nachrichten liegen in diesem Raum. Keine gibt einen Laut von sich." CR>)>>

<ROUTINE QUIET-ROOM-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Dicker grauer Teppich, schlichte Wände, eine Bank und ein Schaltplan. Im Saal der Stille soll nichts den Blick festhalten. Hier kann man sitzen und warten." CR>)
       (<VERB? LISTEN>
  <TELL "Teppich und Wände verschlucken alle Geräusche. Vor lauter Stille beginnt es in deinen Ohren zu klingeln." CR>)
       (<VERB? RUB>
  <TELL "Der Teppich ist dick und weich. Deine Hand hinterlässt einen Abdruck, der langsam verschwindet." CR>)>>

<ROUTINE BOOTH-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Eine kleine verglaste Kabine mit abgenutztem Pult. Auf dem Pult stehen die Abspielmulde und die Abhörtaste. Daneben liegen zwei Sendetasten: links die Antworttaste, rechts die Gedenktaste." CR>)
       (<VERB? PUSH>
  <TELL "Wähle die Antworttaste oder die Gedenktaste." CR>)
       (<VERB? RUB>
  <TELL "Das Glas ist warm. Du lehnst die Stirn kurz an die Scheibe, wie so viele Menschen vor dir." CR>)>>

<ROUTINE RETURN-LENS-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
  <COND (,LENS-READ <TELL "Die zum Licht geneigte Lupe zeigt die eingeritzte Anweisung deutlich: Drei Kerben am Holzrand einer Spule bedeuten NUR ZURÜCKSENDEN. Keine öffentliche Weiterleitung." CR>)
        (T <TELL "Wenn du gerade durch die Lupe schaust, erscheint die Karte der leeren Vitrine groß und deutlich. Bei der Spule steht nur LEER. Die Lupe hängt lose in ihrer Messingfassung. Du könntest sie zum Licht kippen." CR>)>)
       (<AND <VERB? TILT-LENS MOVE PUSH PULL SPIN> ,LENS-READ>
  <TELL "Die Lupe ist schon zum Licht geneigt. Die eingeritzte Anweisung leuchtet deutlich: Drei Kerben am Holzrand bedeuten NUR ZURÜCKSENDEN." CR>)
       (<VERB? TILT-LENS MOVE PUSH PULL SPIN>
        <SETG LENS-READ T> <SCORE-UPD 3>
        <TELL "Du kippst die Lupe zur Deckenleuchte. Vorher unsichtbare Kratzer im Glas fangen das Licht ein. Eine alte Anweisung der Relaiswarte: Drei Kerben am Holzrand bedeuten NUR ZURÜCKSENDEN. Keine öffentliche Weiterleitung. Jemand hat Rand unterstrichen." CR>)
       (<VERB? RUB>
  <TELL "Das Glas ist kühl und makellos. Eine Seite der Messingfassung ist blank gerieben. Dort haben schon viele Hände die Lupe gekippt." CR>)
       (<VERB? KNOCK>
  <TELL "Ting. Die Lupe zittert in der Fassung. Sie sitzt weniger fest, als sie aussieht." CR>)
       (<VERB? TAKE>
  <TELL "Die Lupe ist mit dem Gestell verschraubt. Kippen kannst du sie, mitnehmen nicht." CR>)>>

<ROUTINE MESSAGE-SPOOL-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,READING-BASIN> <HELD? ,MESSAGE-SPOOL>>
  <SETG SIGNAL-HEARD <>>
  <MOVE ,MESSAGE-SPOOL ,READING-BASIN>
  <TELL "Du setzt die Holzspule in die Abspielmulde. Sie rastet ein und beginnt sich zu drehen. Am Rand leuchtet die Abhörtaste auf." CR>)
       (<AND <VERB? TAKE> <IN? ,MESSAGE-SPOOL ,READING-BASIN>>
        <COND (<EQUAL? <ITAKE> T>
               <SETG SIGNAL-HEARD <>>
               <TELL "Du hebst die Spule heraus. Das Band hält an, die Zielanzeige erlischt und beide Sendetasten werden dunkel." CR>)>
        <RTRUE>)
       (<AND <VERB? MUSEUM-PLAY> <EQUAL? ,PRSO ,MESSAGE-SPOOL>>
        <COND (<IN? ,MESSAGE-SPOOL ,READING-BASIN>
               <PERFORM ,V?PUSH ,AUDITION-STUD>)
              (T <TELL "In deiner Hand dreht sich die Holzspule, doch sie bleibt stumm. In der Signalkabine gibt es eine Abspielmulde." CR>)>
        <RTRUE>)
       (<VERB? SPIN>
        <COND (<IN? ,MESSAGE-SPOOL ,READING-BASIN>
               <TELL "Die Spindel dreht die Spule schon. Drück die Abhörtaste, um die Aufnahme zu hören." CR>)
              (T <TELL "Du drehst die Spule eine halbe Runde weiter. Jemand hat das lose Bandende zweimal gefaltet, damit es nicht reißt." CR>)>)
       (<AND <VERB? PUSH> <EQUAL? ,PRSO ,MESSAGE-SPOOL>>
        <TELL "An der Spule ist kein Schalter. Um etwas zu hören, brauchst du die Abspielmulde und ein offenes Ohr." CR>)
       (<VERB? EXAMINE READ>
  <COND (,LENS-READ
    <TELL "Ein schmales Tonband auf einer Holzspule. Auf dem Etikett steht ZUR PRÜFUNG. ALS LEER VERZEICHNET. Drei feine, gleichmäßige Kerben am Holzrand entsprechen genau der Anweisung an der Prüflupe. Was im Katalog steht, stimmt nicht. Die Spule war zur Rücksendung an eine Person bestimmt." CR>)
   (T <TELL "Ein schmales Tonband auf einer Holzspule. Das Holz ist blank, wo immer ein Daumen lag. Auf dem Etikett steht ZUR PRÜFUNG. ALS LEER VERZEICHNET. Drei feine Kerben am Holzrand siehst du zuerst als Beschädigung an." CR>)>)
       (<VERB? SMELL>
  <TELL "Zedernholz und Maschinenöl, darunter ganz schwach der Geruch einer Handcreme." CR>)
       (<VERB? LISTEN>
  <COND (<IN? ,MESSAGE-SPOOL ,READING-BASIN>
         <TELL "Nur das Flüstern des Bands am Kopf. Drück die Abhörtaste, um die Stimme zu hören." CR>)
        (T <TELL "Du hältst das Ohr eine Fingerbreite entfernt, doch die Spule bleibt still. Um sie abzuspielen, brauchst du die Abspielmulde in der Signalkabine." CR>)>)
       (<VERB? RUB>
  <TELL "Dein Daumen findet die blanke Mulde im Holz. Jemand hat die Spule immer wieder genau so gehalten." CR>)
       (<VERB? SHAKE>
  <TELL "Du schüttelst sie behutsam. Das Band bleibt straff auf der Spule. Es wurde sorgfältig aufgewickelt." CR>)>>

<ROUTINE HALL-BENCH-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Eine schlichte Holzbank. In der Sitzfläche sind zwei flache Mulden dicht beieinander. Hier haben wohl Menschen zu zweit gesessen, Schulter an Schulter, ohne zu sprechen." CR>)
       (<VERB? RUB>
  <TELL "Das Holz ist glatt und noch ein wenig warm. Jemand könnte eben erst aufgestanden sein." CR>)
       (<VERB? LISTEN>
  <TELL "Du bleibst neben der Bank stehen und lauschst. Es ist so still, dass du deinen Herzschlag hörst, darunter ganz leise das Summen aus der Signalkabine." CR>)
       (<VERB? CLIMB-ON CLIMB-FOO MUSEUM-SIT>
  <TELL "Du setzt dich in eine der beiden Mulden. Die andere bleibt neben dir leer. Die Stille legt sich über beide. ">
        <COND (,MS-MIRA-BENCH
               <TELL "Du legst die Hände flach aufs Holz, wie Mira es beschrieben hat. Erst da merkst du, dass du gerade aufstehen wolltest. Du bleibst ein wenig länger sitzen." CR>)
              (T <TELL "Nach einer Weile stehst du auf. Die Spule wartet noch darauf, dass du sie prüfst." CR>)>)
       (<VERB? LOOK-UNDER>
  <TELL "Unter der Bank ist der Teppich kaum abgenutzt. Wer hier saß, hat die Füße ganz ruhig gehalten." CR>)
       (<VERB? TAKE MOVE PUSH>
  <TELL "Die Bank ist am Boden befestigt und steht seit langer Zeit vor dem Schaltplan." CR>)>>

<ROUTINE SERVICE-DIAGRAM-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "Das Relais ist als Netz aus Linien gezeichnet. Zwei führen aus der Kabine. Die dicke Leitung, GEDENKKANAL, führt zu allen Lautsprechern unter der Kuppel. Gesendet wird darüber nur, was am Pult neu ausgewählt wurde. Die dünne Leitung, RÜCKKANAL, schickt eine neue Empfangsbestätigung allein an den Absender. In einer Ecke hat jemand sorgfältig eingerahmt, was das Museum behalten darf: die Stille zwischen den Nachrichten." CR>)
       (<VERB? RUB>
  <TELL "Dein Finger folgt der dünnen Rückleitung über das Glas bis zu ihrem einzigen kleinen Ziel." CR>)
       (<VERB? TAKE MOVE>
  <TELL "Der Plan ist gerahmt und an die Wand geschraubt. Er gehört zum Gebäude." CR>)>>

<ROUTINE READING-BASIN-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
  <COND (<IN? ,MESSAGE-SPOOL ,READING-BASIN>
         <TELL "Die Holzspule dreht sich langsam in der Mulde. Drück die Abhörtaste. Was du dann hörst, bleibt hier in der Kabine." CR>)
        (T <TELL "Eine flache Schale aus schwarzem Glas für eine Spule beim Abspielen. Sie ist leer. Leg die Holzspule hinein." CR>)>)
       (<VERB? MUSEUM-PLAY>
        <PERFORM ,V?PUSH ,AUDITION-STUD> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "Das Glas antwortet mit einem hellen Ton. Es ist das Einzige hier, was keinen Lautsprecher braucht." CR>)
       (<VERB? CLOSE> <TELL "Die Mulde hat keinen Deckel. Der Ton bleibt in der Kabine, solange du nichts sendest." CR>)
       (<VERB? RUB>
  <TELL "Das schwarze Glas ist warm und glatt wie ein Stein, den man in der Tasche trägt." CR>)
       (<VERB? LISTEN>
  <COND (<IN? ,MESSAGE-SPOOL ,READING-BASIN> <TELL "Ein leises Zischen, während sich das Band dreht. Erst mit der Abhörtaste kommt ein richtiger Ton." CR>)
        (T <TELL "Ein tiefes, geduldiges Summen wie ein Radio zwischen zwei Sendern." CR>)>)>>

<ROUTINE AUDITION-STUD-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Ein runder Messingknopf neben der Mulde. Er spielt die eingelegte Spule über einen kleinen Lautsprecher in der Kabine ab. Was du hier hörst, verlässt den Raum nicht." CR>)
       (<VERB? PUSH>
        <COND (<NOT <IN? ,MESSAGE-SPOOL ,READING-BASIN>>
               <TELL "Der Lautsprecher klickt einmal und verstummt. Die Abspielmulde ist leer." CR>)
              (<NOT ,LENS-READ>
               <TELL "Eine Frauenstimme sagt: »Ich bin da.» Nach einer langen Stille läuft das Band aus. Die Zielanzeige blinkt. ÖFFENTLICH ODER PRIVAT? Das erkennst du noch nicht. Die Relaiswarte müssen ihre Spulen irgendwie gekennzeichnet haben. Kipp die Prüflupe bei der unzustellbaren Post zum Licht. Vielleicht zeigt sie mehr." CR>)
              (,SIGNAL-HEARD
               <TELL "Die Frau sagt: »Ich bin da.» Diesmal hörst du, wie viel in der Minute steckt, die auf ihre Worte folgt." CR>)
              (T <SETG SIGNAL-HEARD T> <SCORE-UPD 5>
                 <TELL "Eine Frauenstimme sagt: »Ich bin da.» Eine ganze Minute lang hörst du nur ihren langsamen, gleichmäßigen Atem, als warte sie auf eine Antwort. Die Zielanzeige ordnet die drei Kerben einem Eintrag im privaten Rücksenderegister zu. Die Frau sprach zu einer Person, die wohl auf sie gewartet hatte. Unter der Mulde leuchten beide Sendetasten auf. Mit der einen kannst du privat antworten, ohne zu wissen, ob noch jemand wartet. Mit der anderen lässt du den Saal an der Stille teilhaben. Die Stimme bleibt in der Kabine." CR>)>)
       (<VERB? MUSEUM-PLAY>
        <PERFORM ,V?PUSH ,AUDITION-STUD> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "Du hältst das Ohr ans Gitter. Der Lautsprecher wartet auf die Taste." CR>)
       (<VERB? RUB>
  <TELL "Viele Daumen haben im Messing der Taste eine flache Kuhle hinterlassen." CR>)
       (<VERB? TAKE>
  <TELL "Die Taste gehört zum Pult. Du kannst sie drücken." CR>)>>

<ROUTINE ADDRESS-INDICATOR-F ()
 <COND (<VERB? EXAMINE READ>
  <COND (<ROUTE-ARMED?>
         <TELL "Auf der kleinen Anzeige steht PRIVATES RÜCKSENDEREGISTER. Die drei Kerben gehören zu einer einzelnen Adresse. Die Sendetasten warten auf deine Entscheidung." CR>)
        (T
         <TELL "Eine kleine Zielanzeige im Pult neben den Tasten. ÖFFENTLICH ODER PRIVAT? blinkt darauf. Erst muss jemand die Spule abspielen und ihre Markierungen verstehen." CR>)>)
       (<VERB? RUB PUSH>
  <TELL "Das Glas ist warm. Es zeigt an, was die Kabine herausgefunden hat. Berührungen nimmt es nicht entgegen." CR>)>>

<ROUTINE ROUTE-ARMED? ()
 <AND ,SIGNAL-HEARD <IN? ,MESSAGE-SPOOL ,READING-BASIN>>>

<ROUTINE ROUTING-READY ()
 <COND (<ROUTE-ARMED?> <RTRUE>)
       (T <TELL "Die Tasten bleiben dunkel. Im Register ist noch kein Ziel für das Signal eingetragen." CR> <RFALSE>)>>

<ROUTINE RETURN-KEY-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "Eine kleine Taste mit der Aufschrift ANTWORT. Ein Druck sendet eine neue Nachricht über das private Register zurück an den ursprünglichen Absender. Die Frauenstimme bleibt in der Kabine und der öffentliche Kanal bleibt stumm. Vielleicht erreicht die Antwort jemanden, der lange gewartet hat. Ob diese Person noch eine Antwort will, kannst du nicht wissen.">
  <COND (<ROUTE-ARMED?> <TELL " Sie leuchtet jetzt schwach." CR>) (T <TELL " Sie ist dunkel." CR>)>)
       (<VERB? PUSH>
        <COND (<ROUTING-READY>
          <SETG MUSEUM-END 1> <SCORE-UPD 12>
          <MS-DISTRICT-CODA>
          <TELL "Du tippst »Niemand musste warten» ins Rücksenderegister und drückst die Taste. Die Anzeige lässt sich unerträglich lange Zeit. Dann erscheint EMPFANGEN und darunter eine Zeile, die jemand mit der Hand getippt haben muss: ICH HABE DAS LICHT TROTZDEM ANGELASSEN." CR CR "ENDE – PRIVATE ANTWORT" CR>
          <FINISH>)>
        <RTRUE>)
       (<VERB? LISTEN>
  <TELL "An diesem Ende hörst du nichts. So war es für eine private Leitung schon immer gedacht." CR>)
       (<VERB? RUB>
  <TELL "Die Antworttaste ist blank gerieben. Jemand hat oft einen Finger daraufgelegt und nie heruntergedrückt." CR>)>>

<ROUTINE MEMORIAL-KEY-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "Eine kleine Taste mit der Aufschrift GEDENKEN. Sie kann eine Minute Stille an alle Lautsprecher unter der Kuppel senden. Die Stimme und ihre Adresse bleiben verborgen. Im Saal hören alle dieselbe Stille. Am anderen Ende trifft keine Antwort ein.">
  <COND (<ROUTE-ARMED?> <TELL " Sie leuchtet jetzt schwach." CR>) (T <TELL " Sie ist dunkel." CR>)>)
       (<VERB? PUSH>
        <COND (<ROUTING-READY>
          <SETG MUSEUM-END 2> <SCORE-UPD 12>
          <MS-DISTRICT-CODA>
          <TELL "Du drückst die Taste und sendest die Minute ohne die Stimme. Unter der Kuppel geben alle Lautsprecher Stille wieder. Du erwartest Beschwerden darüber, was schiefgelaufen ist. Stattdessen sendet die Nachtzentrale eine kurze Nachricht: »Bitte noch nicht zurücksetzen. Jemand hört noch zu.»" CR CR "ENDE – EINE MINUTE FÜR DIE LEBENDEN" CR>
          <FINISH>)>
        <RTRUE>)
       (<VERB? LISTEN>
  <TELL "Die Taste ist still. Dahinter summt das Relais weiter und wartet darauf, dass ein voller Saal innehält und zuhört." CR>)
       (<VERB? RUB>
  <TELL "Die Gedenktaste ist kühl und so gut wie neu. Sie wurde fast nie benutzt." CR>)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG HERE ,ADMISSIONS> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "Das Museum schließt für immer. Im Morgengrauen verstummt das Relais. »Du musst nicht alles zum Sprechen bringen», hat der Hausmeister gesagt." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punkte: " N ,SCORE " von " N ,SCORE-MAX " in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 15> 1>> "." CR>
    ,SCORE>

<ROUTINE V-TILT-LENS ()
 <TELL "Das lässt sich nicht kippen. Die Prüflupe sitzt in einer beweglichen Fassung." CR>>

<ROUTINE V-MUSEUM-SIT ()
 <TELL "Dort ist kein Platz zum Sitzen. Im Saal der Stille steht eine Bank." CR>>

<ROUTINE V-MUSEUM-PLAY ()
 <TELL "Das ist keine Aufnahme, die du abspielen kannst. In der Signalkabine ist eine Mulde für Spulen." CR>>

<ROUTINE V-MUSEUM-LISTEN ()
 <COND (<EQUAL? ,HERE ,ADMISSIONS> <PERFORM ,V?LISTEN ,LOBBY>)
       (<EQUAL? ,HERE ,DEAD-LETTERS> <PERFORM ,V?LISTEN ,GALLERY>)
       (<EQUAL? ,HERE ,QUIET-HALL> <PERFORM ,V?LISTEN ,QUIET-ROOM>)
       (<NOT <EQUAL? ,HERE ,SIGNAL-BOOTH>> <MS-DISTRICT-LISTEN>)
       (T <PERFORM ,V?LISTEN ,READING-BASIN>)>
 <RTRUE>>

;"Museum districts."

;"Native Zork actions for the additional districts. All world declarations live in dungeon.zil."
<SYNTAX FIT OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX FIT OBJECT (HELD HAVE) ON OBJECT = V-PUT-ON PRE-PUT>

<GLOBAL MS-DOME-DONE <>>

<GLOBAL MS-DOME-FEED <>>

<GLOBAL MS-DOME-REED <>>

<GLOBAL MS-RETURN-DONE <>>

<GLOBAL MS-RETURN-LOOP <>>

<GLOBAL MS-ROOF-DIM <>>

<GLOBAL MS-ROOF-DONE <>>

<GLOBAL MS-ROOF-SIGHT <>>

<GLOBAL MS-SHOP-DONE <>>

<GLOBAL MS-SHOP-GLASS <>>

<GLOBAL MS-STORE-CHECK <>>

<GLOBAL MS-STORE-DONE <>>

<GLOBAL MS-STORE-MASK <>>

<GLOBAL MS-TRANSIT-DIAL <>>

<GLOBAL MS-TRANSIT-DONE <>>

<ROUTINE MS-DISTRICT-CODA ()
 <COND (<OR ,MS-RETURN-DONE ,MS-STORE-DONE ,MS-DOME-DONE ,MS-SHOP-DONE ,MS-TRANSIT-DONE ,MS-ROOF-DONE>
        <TELL "In der Kabine wirken die Lücken zwischen den Tönen nicht mehr ganz so leer." CR>
        <COND (,MS-RETURN-DONE <TELL "Du weißt jetzt, wie eine Antwort anders sein kann, ohne das Erste auszulöschen." CR>)>
        <COND (,MS-STORE-DONE <TELL "Du lässt den wiedergewonnenen Ton vorhanden sein, ohne ihm eine öffentliche Bezeichnung zu geben." CR>)>
        <COND (,MS-DOME-DONE <TELL "Das Intervall wird gemessen, ohne jemandes Stille durch die Stadt zu senden." CR>)>
        <COND (,MS-SHOP-DONE <TELL "Die Markierungen zeigen einen Unterschied, ohne die Person zu benennen, die ihn hinterließ." CR>)>
        <COND (,MS-TRANSIT-DONE <TELL "Einmal behandelt das Register einen leeren Platz nicht als Fehler." CR>)>
        <COND (,MS-ROOF-DONE <TELL "Jemand kann nach der Wache bleiben, ohne dass die Stadt es erfahren muss." CR>)>)>>

<ROUTINE MS-REGISTER-RACK-F ()
 <COND (<VERB? EXAMINE> <TELL "Adressbücher wurden hier im Registergestell flach aufbewahrt, damit eine eingerollte Kante keinen Namen preisgibt." CR>)
       (<VERB? SEARCH> <TELL "Ein Trennblatt trägt die Aufschrift EINLEGEN IST KEINE ERLAUBNIS. Darunter befinden sich Schalen zum Erlernen der Geräte, ohne ein echtes Ziel zu berühren." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-REGISTER-RACK>> <TELL "Du lässt das Registraturgestell an seinem Platz. Adressbücher wurden hier flach aufbewahrt, damit eine eingerollte Kante keinen Namen preisgibt." CR>)>>

<ROUTINE MS-DUMMY-SEAL-F ()
 <COND (<VERB? EXAMINE> <TELL "In erhabenen Buchstaben steht ÜBUNG darauf; eine Schnur ermöglicht es einem Auszubildenden, es zurückzubringen." CR>)
       (<VERB? RUB> <TELL "Die erhabenen Buchstaben sind fast ganz abgerieben. Die Auszubildenden müssen lange damit verbracht haben, herauszufinden, welche Dinge sie gefahrlos berühren durften." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DUMMY-SEAL>> <TELL "Du lässt das Übungssiegel an seinem Platz. In erhabenen Buchstaben steht ÜBUNG darauf; eine Schnur ermöglicht es einem Auszubildenden, es zurückzubringen." CR>)>>

<ROUTINE MS-HINGED-GRILLE-F ()
 <COND (<VERB? EXAMINE> <TELL "Das zarte Scharnier ist noch original; der Raum dahinter ist absichtlich leer." CR>)
       (<VERB? OPEN> <TELL "Das Gitter öffnet sich weg von deinen Ärmeln. Ein Schreiber prüfte früher, ob niemandes Mantel hängenblieb, denn ein Mantel könnte die ganze Schubladenreihe aufziehen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-HINGED-GRILLE>> <TELL "Du lässt das Scharnierrost an seinem Platz. Das zarte Scharnier ist noch original; der Raum dahinter ist absichtlich leer." CR>)>>

<ROUTINE MS-DRUM-BRAKE-F ()
 <COND (<VERB? EXAMINE> <TELL "Er ist so gebaut, dass er auf der Trommel aufliegt, ohne sie am Drehen von Hand zu hindern." CR>)
       (<VERB? LOWER> <TELL "Du senkst den Bremsring, und die Reibung nimmt den letzten Bruchteil einer Umdrehung weg. Hier ist nichts mit dem Rest des Museums verbunden." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DRUM-BRAKE>> <TELL "Du lässt den Trommelbremsring an seinem Platz. Er ist so gebaut, dass er auf der Trommel aufliegt, ohne sie am Drehen von Hand zu hindern." CR>)>>

<ROUTINE MS-WAX-SLIP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Schrift ist graues Wachs, in schwarzes Papier gerieben. Darunter erscheinen keine Adressen." CR>)
       (<VERB? READ> <TELL "»Verwende das Übungsblei, um die Rücksendefassung zu überbrücken. Die andere Fassung hat noch eine echte Adresse.« Jemand hat zur Betonung einen Strich durch ANDERE gezogen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WAX-SLIP>> <TELL "Du lässt den Wachszettel an seinem Platz. Die Schrift ist graues Wachs, in schwarzes Papier gerieben. Darunter erscheinen keine Adressen." CR>)>>

<ROUTINE MS-LEAD-LOCKER-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,MS-PRACTICE-LEAD ,HERE> <TELL "Ein Übungsblei liegt in einer flachen Vertiefung. Seine Schutzhülle wurde mit einem Papieretikett repariert.">)
              (T <TELL "Die Vertiefung ist leer bis auf den Umriss zweier Steckverbinder.">)>
        <TELL " Im Norden die Inspektionsbank. Im Westen die Siegelkabine. Im Osten die Schaltbucht. Im Süden der Tonfalz." CR>)>>

<ROUTINE MS-PRACTICE-LEAD-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Übungsblei hat ein flaches und ein rundes Ende; das runde gehört zur Prüfschaltung. Du könntest es mitnehmen, ohne einen Datensatz preiszugeben." CR>)
       (<VERB? RUB> <TELL "Die Reparatur ist an der Naht warm. Das flache Ende ist zu breit, um aus Versehen in die öffentliche Fassung gedrückt zu werden." CR>)
       (<VERB? TAKE> <COND (<ITAKE> <TELL "Übungsblei genommen." CR>) (T <RFALSE>)>)
       (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,MS-LEAD-LOCKER> <FSET ,MS-PRACTICE-LEAD ,NDESCBIT>)
              (T <FCLEAR ,MS-PRACTICE-LEAD ,NDESCBIT>)>
        <RFALSE>)>>

<ROUTINE MS-RETURN-SOCKET-F ()
 <COND (<VERB? EXAMINE> <TELL "Zwei Federkontakte sitzen in unterschiedlichen Tiefen. Das Etikett sagt, das Übungsblei einzusetzen, keine Aufnahme." CR>)
       (<AND <VERB? PUT> <EQUAL? ,PRSI ,MS-RETURN-SOCKET>>
        <COND (<NOT <EQUAL? ,PRSO ,MS-PRACTICE-LEAD>> <TELL "Die Rücksendefassung nimmt das Übungsblei auf, keine Aufnahme oder einen anderen persönlichen Gegenstand." CR>)
              (,MS-RETURN-LOOP <TELL "Das runde Ende passt. Ein kleiner Prüfkontakt schnellt hoch. Du nimmst das Blei wieder mit; die abgeschirmte Schleife bleibt gespannt." CR>)
              (T <SETG MS-RETURN-LOOP T> <TELL "Das runde Ende passt. Ein kleiner Prüfkontakt schnellt hoch. Du nimmst das Blei wieder mit; die abgeschirmte Schleife bleibt gespannt." CR>)>)
       (<VERB? LISTEN> <TELL "Du hörst einen Mitnehmer, der einen Kontakt schließt und den anderen offen lässt. Mit dem eingesteckten Stecker sendet der andere Kontakt einen Prüfton an sich selbst zurück." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-RETURN-SOCKET>> <TELL "Du lässt die Rücksendefassung an ihrem Platz. Zwei Federkontakte sitzen in unterschiedlichen Tiefen. Das Etikett sagt, das Übungsblei einzusetzen, keine Aufnahme." CR>)>>

<ROUTINE MS-PARITY-GLASS-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Glas hat eine blasse Linie auf der unbeleuchteten Seite. Dreht man es, lassen sich zwei Verläufe vergleichen, ohne ihre Adressen zu lesen." CR>)
       (<VERB? TURN SPIN> <TELL "Die beiden Verläufe beginnen zusammen und enden auseinander. Was auch immer das Signal tat, die Antwort war keine bloße Kopie." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PARITY-GLASS>> <TELL "Du lässt das Paritätsglas an seinem Platz. Das Glas hat eine blasse Linie auf der unbeleuchteten Seite. Dreht man es, lassen sich zwei Verläufe vergleichen, ohne ihre Adressen zu lesen." CR>)>>

<ROUTINE MS-CORK-PANEL-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Ecken sind viel dunkler als die Mitte. Jemand muss sich wohl vorgelehnt haben, um etwas hindurch zu hören." CR>)
       (<VERB? KNOCK> <TELL "Dein Klopfen klingt zuerst dumpf. Das Echo von der anderen Seite ist ebenfalls dumpf, fast spät genug, um ein Gegenanklopfen zu sein." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-CORK-PANEL>> <TELL "Du lässt die Korkplatte an ihrem Platz. Die Ecken sind viel dunkler als die Mitte. Jemand muss sich wohl vorgelehnt haben, um etwas hindurch zu hören." CR>)>>

<ROUTINE MS-VERIFICATION-BELL-F ()
 <COND (<VERB? EXAMINE> <TELL "Statt eines Klöppels hält ein Magnetstift einen schmalen Spalt über seiner Innenkante offen." CR>)
       (<VERB? KNOCK>
        <COND (<NOT ,MS-RETURN-LOOP> <TELL "Die Glocke gibt einen flachen Ton. Es gibt keinen Rückweg in der Schaltung." CR>)
              (,MS-RETURN-DONE <TELL "Ein Ton geht hinaus. Der Ton, der zurückkommt, ist kürzer. Die Glocke bestätigt, dass eine Antwort die Nachricht nicht kopieren muss." CR>)
              (T <SETG MS-RETURN-DONE T> <SCORE-UPD 5> <TELL "Die Prüfglocke sendet einen Ton aus. Der zurückkommende Ton ist kürzer. Sie bestätigt, dass eine Antwort die Nachricht nicht kopieren muss." CR>)>)
       (<VERB? LISTEN> <TELL "Ein Klopfen könnte diese Glocke zum Sprechen bringen, aber nur eine funktionierende Rückschleife kann den Ton in der Ferne wiederholen lassen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-VERIFICATION-BELL>> <TELL "Du lässt die Prüfglocke an ihrem Platz. Statt eines Klöppels hält ein Magnetstift einen schmalen Spalt über seiner Innenkante offen." CR>)>>

<ROUTINE MS-EMPTY-INSCRIBER-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-RETURN-DONE <TELL "Der Prüfabdrucker hat eine Rücksendung markiert, ohne aufzuschreiben, wer sie zurückgebracht hat." CR>) (T <TELL "Nur der Teil, der einen erfolgreichen Test markiert, wurde in der Maschine belassen. Sein Typenrad kann keine andere Markierung drucken." CR>)>)
       (<VERB? SEARCH> <TELL "Unter dem Bett befindet sich eine Reihe Punkte. Der letzte Prüfschreiber druckte weder einen Namen noch ein Datum." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-EMPTY-INSCRIBER>> <TELL "Du lässt den Leerabdrucker an seinem Platz. Nur der Teil, der einen erfolgreichen Test markiert, wurde in der Maschine belassen. Sein Typenrad kann keine andere Markierung drucken." CR>)>>

<ROUTINE MS-TRANSFER-WRAPPER-F ()
 <COND (<VERB? EXAMINE> <TELL "Drei frühere Etiketten wurden sorgfältig abgelöst, ohne das darunter liegende Papier einzureißen." CR>)
       (<VERB? READ> <TELL "»Eine Aufnahme hat einen Eigentümer, kein Datum.« Die nächste Zeile endet bei LÖSCHEN, als ob noch ein weiteres Wort folgen sollte." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TRANSFER-WRAPPER>> <TELL "Du lässt den Versandumschlag an seinem Platz. Drei frühere Etiketten wurden sorgfältig abgelöst, ohne das darunter liegende Papier einzureißen." CR>)>>

<ROUTINE MS-FOAM-CRADLE-F ()
 <COND (<VERB? EXAMINE> <TELL "An den Rändern wurden kleine Schaumstücke herausgeschnitten, damit die Spule hineinpasst, ohne darin gefangen zu sein." CR>)
       (<VERB? PUSH> <TELL "Deine Finger verschwinden ein wenig. Die Schaumwiege nimmt die Form der Spule erst an, wenn du aufhörst zu drücken." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-FOAM-CRADLE>> <TELL "Du lässt die Schaumwiege an ihrem Platz. An den Rändern wurden kleine Schaumstücke herausgeschnitten, damit die Spule hineinpasst, ohne darin gefangen zu sein." CR>)>>

<ROUTINE MS-LACQUER-BRUSH-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Stiel ist auf zwei gegenüberliegenden Seiten abgegriffen. Er hat linke und rechte Hände durchlaufen." CR>)
       (<VERB? SMELL> <TELL "Er riecht nach Öl und stickiger Luft, wie ein Hallenbad in dem Moment, wenn man im Winter eine Tür dorthin öffnet." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-LACQUER-BRUSH>> <TELL "Du lässt den Lackpinsel an seinem Platz. Der Stiel ist auf zwei gegenüberliegenden Seiten abgegriffen. Er hat linke und rechte Hände durchlaufen." CR>)>>

<ROUTINE MS-DISPOSAL-LIST-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Spalte trägt die Aufschrift ZU LANGE BEHALTEN. Eine zweite, schmalere, lautet OHNE ANFRAGE BEHALTEN." CR>)
       (<VERB? READ>
        <COND (,MS-STORE-CHECK <TELL "Die zweite Spalte wurde von jemandem eingeführt, der seinen Namen nicht auf dem Formular ließ. Kein Hinweis darauf, dass diese Person dachte, die Entscheidung müsse ihr obliegen." CR>)
              (T <SETG MS-STORE-CHECK T> <TELL "Die zweite Spalte wurde von jemandem eingeführt, der seinen Namen nicht auf dem Formular ließ. Kein Hinweis darauf, dass diese Person dachte, die Entscheidung müsse ihr obliegen." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DISPOSAL-LIST>> <TELL "Du lässt die Abgabeliste an ihrem Platz. Eine Spalte trägt die Aufschrift ZU LANGE BEHALTEN. Eine zweite, schmalere, lautet OHNE ANFRAGE BEHALTEN." CR>)>>

<ROUTINE MS-PEELING-STRIP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der alte Klebstoff ist sauber abgelöst. Die Rückseite ist leer, was es schwer macht zu sagen, was entfernt wurde." CR>)
       (<VERB? MOVE> <TELL "Du hebst die Kante an. Der Streifen ist ein neues Übungsetikett; das Schild, von dem er stammt, wurde bereits zurückgegeben." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PEELING-STRIP>> <TELL "Du lässt den Abziehstreifen an seinem Platz. Der alte Klebstoff ist sauber abgelöst. Die Rückseite ist leer, was es schwer macht zu sagen, was entfernt wurde." CR>)>>

<ROUTINE MS-IMPRESSION-TRAY-F ()
 <COND (<VERB? EXAMINE> <TELL "Die schwachen Abdrücke um das mittlere Rechteck machen deutlich, dass etwas geprüft, aber nicht behalten wurde." CR>)
       (<VERB? LOOK-INSIDE> <TELL "Der flachste Schlitz ist der einzige mit einer Nullmarkierung am Boden. Eine Leerstelle darf unausgefüllt bleiben und ist trotzdem Teil des Eintrags." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-IMPRESSION-TRAY>> <TELL "Du lässt die Abdruckschale an ihrem Platz. Die schwachen Abdrücke um das mittlere Rechteck machen deutlich, dass etwas geprüft, aber nicht behalten wurde." CR>)>>

<ROUTINE MS-BLANK-BLOCK-F ()
 <COND (<VERB? EXAMINE> <TELL "Er wurde ohne Namen gegossen. Eine Korkrückseite ermöglicht es, ihn auf einem Pult abzulegen, ohne dass er verrutscht." CR>)
       (<VERB? RUB> <TELL "Du fährst mit dem Daumen über die Vorderseite. Etwas ohne Buchstaben kann hier trotzdem seinen Platz haben; der Schreiber hat eine Stelle freigelassen, um es zurückzulegen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-BLANK-BLOCK>> <TELL "Du lässt den Leerblock an seinem Platz. Er wurde ohne Namen gegossen. Eine Korkrückseite ermöglicht es, ihn auf einem Pult abzulegen, ohne dass er verrutscht." CR>)>>

<ROUTINE MS-MASK-FRAME-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Rahmen liegt umgekehrt, sodass seine Vorderseite herabsinken kann, ohne das Papier beiseite zu schieben." CR>)
       (<VERB? LOWER>
        <COND (,MS-STORE-MASK <TELL "Er senkt sich, ohne das darunter Liegende zu verändern. Ein Eintrag kann bestätigt werden, ohne dass etwas daran sichtbar gemacht wird." CR>)
              (T <SETG MS-STORE-MASK T> <TELL "Er senkt sich, ohne das darunter Liegende zu verändern. Ein Eintrag kann bestätigt werden, ohne dass etwas daran sichtbar gemacht wird." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-MASK-FRAME>> <TELL "Du lässt den Maskenrahmen an seinem Platz. Der Rahmen liegt umgekehrt, sodass seine Vorderseite herabsinken kann, ohne das Papier beiseite zu schieben." CR>)>>

<ROUTINE MS-EXPIRY-LEVER-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-STORE-DONE <TELL "Die klare Abdeckung hält den Übungszettel fest. Seine Katalogsspalte ist noch leer." CR>) (T <TELL "Der Hebel ist steif. Der Zettel liegt noch auf der offenen Schale." CR>)>)
       (<VERB? MOVE>
        <COND (<NOT <AND ,MS-STORE-CHECK ,MS-STORE-MASK>> <TELL "Du lässt den Zettel, wo er ist. Die Schale ist noch nicht bereit." CR>)
              (,MS-STORE-DONE <TELL "Die klare Abdeckung hält den Übungszettel fest. Seine Katalogsspalte ist noch leer." CR>)
              (T <SETG MS-STORE-DONE T> <SCORE-UPD 5> <TELL "Der Hebel fällt. Der unnummerierte Zettel liegt unter einer durchsichtigen Abdeckung: noch vorhanden, kein öffentlicher Eintrag mehr." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-EXPIRY-LEVER>> <TELL "Du lässt den Ablagebalken an seinem Platz. Der Hebel ist steif. Der Zettel liegt noch auf der offenen Schale." CR>)>>

<ROUTINE MS-TWO-WAY-SHELF-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Kante ist von Händen abgegriffen, die Dinge herunternehmen. Die andere von Händen, die sie zurücklegen." CR>)
       (<VERB? PUSH> <TELL "Das Regal zittert und hält an den Stützen an. Es bewegt sich, aber es macht aus der Rücksendung von jemandem keine neue Aufnahme." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TWO-WAY-SHELF>> <TELL "Du lässt die Zweiwegablage an ihrem Platz. Eine Kante ist von Händen abgegriffen, die Dinge herunternehmen. Die andere von Händen, die sie zurücklegen." CR>)>>

<ROUTINE MS-THERMOMETER-BULB-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Skala ist nur mit Bleistift markiert, und die höchste Markierung ist zuerst verblasst." CR>)
       (<VERB? RUB> <TELL "Einen Moment lang steigt die Temperatur von deinem Finger aus an. Sobald du ihn wegnimmst, hat das Museum wieder Raum, kalt zu sein." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-THERMOMETER-BULB>> <TELL "Du lässt die Thermometerkugel an ihrem Platz. Die Skala ist nur mit Bleistift markiert, und die höchste Markierung ist zuerst verblasst." CR>)>>

<ROUTINE MS-SPEAKER-SKIRT-F ()
 <COND (<VERB? EXAMINE> <TELL "Einst strahlte Klang nach allen Seiten aus. Die untere Lippe hat eine schmale Lücke, damit das Treppenhaus ruhig bleiben konnte." CR>)
       (<VERB? LISTEN> <TELL "Die Luft unter dem Bord klingt fremd und leicht hohl, als gehöre sie zu mehr als einem Raum." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-SPEAKER-SKIRT>> <TELL "Du lässt das Lautsprecherbord an seinem Platz. Einst strahlte Klang nach allen Seiten aus. Die untere Lippe hat eine schmale Lücke, damit das Treppenhaus ruhig bleiben konnte." CR>)>>

<ROUTINE MS-BROADCAST-DIAGRAM-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Prüfschleife ist blau. Die Leitung zu den öffentlichen Lautsprechern ist schwarz und endet an einer echten Adresse." CR>)
       (<VERB? READ> <TELL "»Trenne die schwarze Einspeisung, bevor du die Trockenzunge prüfst. Ein stiller Test ist kein Grund, eine Live-Adresse zu verwenden.«" CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-BROADCAST-DIAGRAM>> <TELL "Du lässt den Sendeplan an seinem Platz. Die Prüfschleife ist blau. Die Leitung zu den öffentlichen Lautsprechern ist schwarz und endet an einer echten Adresse." CR>)>>

<ROUTINE MS-ECHO-COLLAR-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein dünner Keil hält eine Kurve etwas weiter nach außen als die andere." CR>)
       (<VERB? TURN SPIN> <TELL "Die beiden Echos driften auseinander. Eines ist eindeutig eine Rücksendung, keine Person, die zufällig dasselbe sagte." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ECHO-COLLAR>> <TELL "Du lässt die Echohalterung an ihrem Platz. Ein dünner Keil hält eine Kurve etwas weiter nach außen als die andere." CR>)>>

<ROUTINE MS-DRY-REED-F ()
 <COND (<VERB? EXAMINE> <TELL "Sie kann ein einsekundiges Trockenintervall messen, ohne Sprache zu senden. Ihr unterer Stift schwingt nur frei, wenn die öffentliche Einspeisung abgetrennt ist." CR>)
       (<VERB? KNOCK>
        <COND (<NOT ,MS-DOME-FEED> <TELL "Der untere Stift der Zunge ist blockiert, solange die öffentliche Einspeisung aktiv ist." CR>)
              (,MS-DOME-REED <TELL "Dein Klopfen versetzt die Zunge in Schwingung; sie endet, ohne den Konus zum Sprechen zu bringen. Das gilt als Test, nicht als Nachricht." CR>)
              (T <SETG MS-DOME-REED T> <TELL "Dein Klopfen versetzt die Zunge in Schwingung; sie endet, ohne den Konus zum Sprechen zu bringen. Das gilt als Test, nicht als Nachricht." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DRY-REED>> <TELL "Du lässt die Trockenzunge an ihrem Platz. Sie kann ein einsekundiges Trockenintervall messen, ohne Sprache zu senden. Ihr unterer Stift schwingt nur frei, wenn die öffentliche Einspeisung abgetrennt ist." CR>)>>

<ROUTINE MS-CLOTH-SPEAKER-F ()
 <COND (<VERB? EXAMINE> <TELL "Das äußere Tuch ist weicher als das Tuch, das sein schmales Ende berührt." CR>)
       (<VERB? RUB> <TELL "Du hörst den Stoff an deinem Finger und glaubst fast, er gehöre zu einer Person, die im Dunkeln neben dir steht." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-CLOTH-SPEAKER>> <TELL "Du lässt den Tuchlautsprecher an seinem Platz. Das äußere Tuch ist weicher als das Tuch, das sein schmales Ende berührt." CR>)>>

<ROUTINE MS-FEED-SWITCH-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Etikett benennt beide Enden der schwarzen Einspeisung. Es gibt keinen Hinweis darauf, wohin die Stadt sie seitdem möglicherweise umgeleitet hat." CR>)
       (<VERB? LOWER>
        <COND (,MS-DOME-FEED <TELL "Du senkst den Schalter. Die schwarze Einspeisung bleibt getrennt, auch nachdem du die Hand weggenommen hast." CR>)
              (T <SETG MS-DOME-FEED T> <TELL "Du senkst den Schalter. Die schwarze Einspeisung bleibt getrennt, auch nachdem du die Hand weggenommen hast." CR>)>)
       (<VERB? RAISE> <TELL "Ein roter Sicherungsstift hält die getrennte Einspeisung unten. Ein Test kann nichts in die Stadt senden." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-FEED-SWITCH>> <TELL "Du lässt den Einspeiseschalter an seinem Platz. Das Etikett benennt beide Enden der schwarzen Einspeisung. Es gibt keinen Hinweis darauf, wohin die Stadt sie seitdem möglicherweise umgeleitet hat." CR>)>>

<ROUTINE MS-MUTED-HORN-F ()
 <COND (<VERB? EXAMINE> <TELL "Über einem Viertel verläuft eine Naht, eingepasst ohne eine einzige scharfe Kante." CR>)
       (<VERB? LISTEN> <TELL "Das Horn hat kein eigenes Echo. Sein Konstrukteur dachte an Menschen, die den Raum hören konnten, wenn er keinen Lärm machte." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-MUTED-HORN>> <TELL "Du lässt das gedämpfte Horn an seinem Platz. Über einem Viertel verläuft eine Naht, eingepasst ohne eine einzige scharfe Kante." CR>)>>

<ROUTINE MS-THICK-STRAP-F ()
 <COND (<VERB? EXAMINE> <TELL "Er ist aus einem Streifen geschnitten, der ursprünglich dazu diente, eine Tür für eine Schlange von Menschen offen zu halten." CR>)
       (<VERB? MOVE> <TELL "Er wird straff, gibt dann leicht nach. Ein Regal, das sich in einer Menge nicht bewegt, kann sich für eine einzelne Hand trotzdem ein wenig bewegen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-THICK-STRAP>> <TELL "Du lässt das breite Band an seinem Platz. Er ist aus einem Streifen geschnitten, der ursprünglich dazu diente, eine Tür für eine Schlange von Menschen offen zu halten." CR>)>>

<ROUTINE MS-ISOLATION-STUD-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-DOME-DONE <TELL "Ein blasser Kreis verzeichnet ein bewiesenes Intervall. Die Stadt hat keinen Test gehört." CR>) (T <TELL "Er markiert ein Intervall, ohne es zu senden. Der Knopf ist dunkel." CR>)>)
       (<VERB? PUSH>
        <COND (<NOT <AND ,MS-DOME-FEED ,MS-DOME-REED>> <TELL "Der Knopf reagiert nicht. Die Einspeisung ist noch aktiv und die Zunge wurde noch nicht geprüft." CR>)
              (,MS-DOME-DONE <TELL "Ein blasser Kreis verzeichnet ein bewiesenes Intervall. Die Stadt hat keinen Test gehört." CR>)
              (T <SETG MS-DOME-DONE T> <SCORE-UPD 5> <TELL "Ein weißer Kreis weitet sich aus und zieht sich zusammen, ohne gehört zu werden. Niemand in der Stadt musste geweckt werden, um zu beweisen, dass diese Schaltung funktioniert." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ISOLATION-STUD>> <TELL "Du lässt den Isolierknopf an seinem Platz. Er markiert ein Intervall, ohne es zu senden. Der Knopf ist dunkel." CR>)>>

<ROUTINE MS-SILENCE-COUNTER-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Skala reicht von EINE PERSON bis RAUMVOLL. Es gibt keine Einstellung für alle." CR>)
       (<VERB? READ> <TELL "Die Nadel steht nicht auf null. Sie zählt, wie viele Menschen wählen können zu bleiben, ohne zum Zuhören aufgefordert zu werden." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-SILENCE-COUNTER>> <TELL "Du lässt den Stille-Zähler an seinem Platz. Die Skala reicht von EINE PERSON bis RAUMVOLL. Es gibt keine Einstellung für alle." CR>)>>

<ROUTINE MS-TEST-SCORECARD-F ()
 <COND (<VERB? EXAMINE> <TELL "Die geprägte Linie nahe dem unteren Rand lässt Raum, einen stillen Test zu verzeichnen, nicht seinen Inhalt." CR>)
       (<VERB? LOOK-UNDER> <TELL "Auf der Rückseite hat jemand die Worte BESTANDEN oder NICHT BESTANDEN weggerieben, aber das Datum gelassen. Die Nacht, in der das geschah, zählte." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TEST-SCORECARD>> <TELL "Du lässt die Testkarte an ihrem Platz. Die geprägte Linie nahe dem unteren Rand lässt Raum, einen stillen Test zu verzeichnen, nicht seinen Inhalt." CR>)>>

<ROUTINE MS-ENAMEL-BADGE-F ()
 <COND (<VERB? EXAMINE> <TELL "Einige der letzten Buchstaben sind abgeblättert. Die Schrift hätte nicht kleiner gemacht werden können, ohne den Titel zu verlieren." CR>)
       (<VERB? READ> <TELL "»Das Wartungspersonal verdient dieselbe Stille wie die Menschen, die die Geschichte schrieben.« Die Emaille hatte keinen Platz für eine Unterschrift." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ENAMEL-BADGE>> <TELL "Du lässt das Emailleabzeichen an seinem Platz. Einige der letzten Buchstaben sind abgeblättert. Die Schrift hätte nicht kleiner gemacht werden können, ohne den Titel zu verlieren." CR>)>>

<ROUTINE MS-CUTTING-JIG-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Backen haben weiche Kanten, um nichts deutlicher zu markieren als beabsichtigt." CR>)
       (<VERB? PUSH> <TELL "Die linke Backe bewegt sich ohne die rechte. Diese Lehre könnte eine Markierung hinterlassen, ohne etwas von der Kante wegzunehmen, die sie kennzeichnen sollte." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-CUTTING-JIG>> <TELL "Du lässt die Schneidlehre an ihrem Platz. Die Backen haben weiche Kanten, um nichts deutlicher zu markieren als beabsichtigt." CR>)>>

<ROUTINE MS-TUNING-FORK-F ()
 <COND (<VERB? EXAMINE> <TELL "Die beiden Zinken haben unterschiedliche Töne von mattem Metall, weil eine repariert wurde." CR>)
       (<VERB? LISTEN> <TELL "Schon wenn sie anfängt zu klingen, gibt die reparierte Zinke dieselbe Note. Die Reparatur war nicht für die Ausstellung gedacht." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TUNING-FORK>> <TELL "Du lässt die Stimmgabel an ihrem Platz. Die beiden Zinken haben unterschiedliche Töne von mattem Metall, weil eine repariert wurde." CR>)>>

<ROUTINE MS-PERFORATION-SCREEN-F ()
 <COND (<VERB? EXAMINE> <TELL "Wenn du hindurchsiehst, erkennst du mehr Verfahren als Botschaft. Eine Übungskarte lässt sich ablesen, wenn das Handprisma in den Halter eingesetzt ist." CR>)
       (<VERB? READ> <TELL "Eine Reihe soll abgedeckt werden. Eine mit Bleistift geschriebene Anweisung in der Ecke lautet: Vergleiche die zwei Löcher, die nach der abgedeckten Reihe übrig bleiben." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PERFORATION-SCREEN>> <TELL "Du lässt die Lochschablone an ihrem Platz. Wenn du hindurchsiehst, erkennst du mehr Verfahren als Botschaft. Eine Übungskarte lässt sich ablesen, wenn das Handprisma in den Halter eingesetzt ist." CR>)>>

<ROUTINE MS-FINISHERS-SHOP-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,MS-HAND-PRISM ,HERE> <TELL "Ein Handprisma steht auf drei Filzfüßen. Jemand hat die Stelle, wo früher ein vierter Fuß war, unbedeckt gelassen.">)
              (T <TELL "Drei blasse Filzspuren bleiben zurück, wo das Handprisma stand.">)>
        <TELL " Im Osten das Schneidregal. Im Süden die Abstimmecke. Im Norden der Musterschacht. Im Westen der Übungsboden." CR>)>>

<ROUTINE MS-HAND-PRISM-F ()
 <COND (<VERB? EXAMINE> <TELL "An einer Seite wurde eine Fase abgeschliffen, damit ein Arbeiter durch Berührung erkennen konnte, welche Seite die Lochschablone beleuchtet. Es ist klein genug, um es zu tragen." CR>)
       (<VERB? TURN SPIN> <TELL "Umgedreht lässt es die Messigkante hinter ihrer Spiegelung verschwinden. Eine Übungsmarkierung ist leicht zu sehen, wenn man das Glas in die richtige Richtung dreht." CR>)
       (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,MS-FINISHERS-SHOP> <FSET ,MS-HAND-PRISM ,NDESCBIT>)
              (T <FCLEAR ,MS-HAND-PRISM ,NDESCBIT>)>
        <RFALSE>)>>

<ROUTINE MS-PRISM-HOLDER-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Filz auf seinem Boden ist flach in den Umriss des Handprismas abgerieben. Seine Außenwand verhindert, dass Licht über die Schablone fällt." CR>)
       (<AND <VERB? PUT> <EQUAL? ,PRSI ,MS-PRISM-HOLDER>>
        <COND (<NOT <EQUAL? ,PRSO ,MS-HAND-PRISM>> <TELL "Nur das Handprisma passt ins Filzbett." CR>)
              (,MS-SHOP-GLASS <TELL "Die zwei kleinen Ecken passen genau. Der Prüfer hält die Übungskarte ins Licht, während du das Handprisma wieder herausnimmst." CR>)
              (T <SETG MS-SHOP-GLASS T> <TELL "Die zwei kleinen Ecken passen genau. Der Prüfer hält die Übungskarte ins Licht, während du das Handprisma wieder herausnimmst." CR>)>)
       (<VERB? RUB> <TELL "Du spürst eine abgebrochene Ecke unter der Lippe, hinterlassen, wo jemand das Glas in Eile herausnahm." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PRISM-HOLDER>> <TELL "Du lässt den Prismenhalter an seinem Platz. Der Filz auf seinem Boden ist flach in den Umriss des Handprismas abgerieben. Seine Außenwand verhindert, dass Licht über die Schablone fällt." CR>)>>

<ROUTINE MS-TRAINING-CARD-F ()
 <COND (<VERB? EXAMINE> <TELL "Zwei Reihen ähneln einer Adresse, aber die Karte hat keine Kontaktstreifen und kann nicht in ein Register eingetragen werden." CR>)
       (<VERB? READ> <TELL "Die zwei Löcher unterscheiden sich um eine Spalte. Es war immer möglich, einen echten Unterschied zu markieren, ohne jemandes Adresse preiszugeben." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TRAINING-CARD>> <TELL "Du lässt die Übungskarte an ihrem Platz. Zwei Reihen ähneln einer Adresse, aber die Karte hat keine Kontaktstreifen und kann nicht in ein Register eingetragen werden." CR>)>>

<ROUTINE MS-CARBON-PAD-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-SHOP-DONE <TELL "Zwei namenlose Stellen unterbrechen das Licht. Keine verweist auf den Eigentümer von irgendetwas." CR>) (T <TELL "Dunkle Flecken markieren die Stellen, die von Menschen benutzt wurden, die immer auf derselben Zeile unterschrieben." CR>)>)
       (<VERB? LOOK-UNDER> <TELL "Ein leeres Papierstück wurde für jemanden vorbereitet, der seine eigene Mitarbeiternummer nicht kannte." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-CARBON-PAD>> <TELL "Du lässt das Kohlepapier an seinem Platz. Dunkle Flecken markieren die Stellen, die von Menschen benutzt wurden, die immer auf derselben Zeile unterschrieben." CR>)>>

<ROUTINE MS-NAMEPLATE-TRAY-F ()
 <COND (<VERB? EXAMINE> <TELL "Spuren um den sauberen Fleck zeigen, dass mehr als ein Schild denselben Halter hatte." CR>)
       (<VERB? SEARCH> <TELL "Ein gestanzter Buchstabe steckt in der Auskleidung. Er sagt dir, dass hier einmal etwas war, nicht wer es war." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-NAMEPLATE-TRAY>> <TELL "Du lässt die Namenschildablage an ihrem Platz. Spuren um den sauberen Fleck zeigen, dass mehr als ein Schild denselben Halter hatte." CR>)>>

<ROUTINE MS-RELEASE-CATCH-F ()
 <COND (<VERB? EXAMINE> <TELL "Mit dem Handprisma im Halter gibt der Auslösehaken die Schablone frei, um den Übungsunterschied zu projizieren, keine Adresse." CR>)
       (<VERB? MOVE>
        <COND (<NOT ,MS-SHOP-GLASS> <TELL "Der Verschluss geht hoch und zeigt nur ein Quadrat aus leerem Messing. Der Halter im Musterschacht ist leer." CR>)
              (,MS-SHOP-DONE <TELL "Die Lampe wirft zwei kleine Flecken auf die Arbeitsfläche. Einer ist etwas niedriger als der andere. Eine Hand könnte einen davon abdecken, ohne seinen Gegenpart zu verändern." CR>)
              (T <SETG MS-SHOP-DONE T> <SCORE-UPD 5> <TELL "Die Lampe wirft zwei kleine Flecken auf die Arbeitsfläche. Einer ist etwas niedriger als der andere. Eine Hand könnte einen davon abdecken, ohne seinen Gegenpart zu verändern." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-RELEASE-CATCH>> <TELL "Du lässt den Auslösehaken an seinem Platz. Mit dem Handprisma im Halter gibt der Auslösehaken die Schablone frei, um den Übungsunterschied zu projizieren, keine Adresse." CR>)>>

<ROUTINE MS-WORK-APRON-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Verschleiß vorne hat die Form einer Werkbank, die nicht mehr im Raum steht." CR>)
       (<VERB? RUB> <TELL "Du spürst eine raue Naht an der Ecke. Die Schürze hält einen kleinen Gegenstand selbst dann, wenn der Träger sie umstülpt." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WORK-APRON>> <TELL "Du lässt die Arbeitsschürze an ihrem Platz. Der Verschleiß vorne hat die Form einer Werkbank, die nicht mehr im Raum steht." CR>)>>

<ROUTINE MS-TIMETABLE-SLEEVE-F ()
 <COND (<VERB? EXAMINE> <TELL "Die leersten Felder sind mit WARTEN markiert, nicht UNGÜLTIG. Das Museum hatte einst Disponenten ebenso wie Besucher." CR>)
       (<VERB? READ> <TELL "»Suche die Ankunft auf der Bahnzeituhr. Die leere Zelle daneben ist mit WARTEN markiert.« Die Zeile endet, bevor ein Name gedruckt wird." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TIMETABLE-SLEEVE>> <TELL "Du lässt die Fahrplanhülle an ihrem Platz. Die leersten Felder sind mit WARTEN markiert, nicht UNGÜLTIG. Das Museum hatte einst Disponenten ebenso wie Besucher." CR>)>>

<ROUTINE MS-PARCEL-SCALE-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein zweiter Zeiger misst das Gewicht des Behälters, bevor etwas hineinkommt." CR>)
       (<VERB? PUSH> <TELL "Wenn gedrückt, bewegen sich die zwei Zeiger zu unterschiedlichen Zeiten. Einer misst deinen Finger, der andere alles, durch das dein Finger drücken musste." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PARCEL-SCALE>> <TELL "Du lässt die Paketwaage an ihrem Platz. Ein zweiter Zeiger misst das Gewicht des Behälters, bevor etwas hineinkommt." CR>)>>

<ROUTINE MS-SORTING-TRAY-F ()
 <COND (<VERB? EXAMINE> <TELL "Die erhöhten Ecken fangen Papierstreifen auf, wenn ein Zug abfährt. Die niedrigen Ecken ermöglichen es, eine Schale in Eile zu leeren." CR>)
       (<VERB? SEARCH> <TELL "Ein dünner Zettel unter dem Rand trägt die Aufschrift ANGEKOMMEN, nennt aber niemanden." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-SORTING-TRAY>> <TELL "Du lässt die Sortierschale an ihrem Platz. Die erhöhten Ecken fangen Papierstreifen auf, wenn ein Zug abfährt. Die niedrigen Ecken ermöglichen es, eine Schale in Eile zu leeren." CR>)>>

<ROUTINE MS-WINDOW-SHADE-F ()
 <COND (<VERB? EXAMINE> <TELL "Er endet mit einer Rolle Stoff, die einen Fahrgast davon abhält, sich am Fensterbrett einen Finger einzuklemmen." CR>)
       (<VERB? LOWER> <TELL "Halb heruntergelassen lässt er gerade genug Licht, um den Sitz zu sehen, aber nicht darüber hinaus." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WINDOW-SHADE>> <TELL "Du lässt den Fensterrollo an seinem Platz. Er endet mit einer Rolle Stoff, die einen Fahrgast davon abhält, sich am Fensterbrett einen Finger einzuklemmen." CR>)>>

<ROUTINE MS-ARRIVAL-DIAL-F ()
 <COND (<VERB? EXAMINE> <TELL "Sie beschriftet eine bestimmte Ankunft, aber nicht die Person, die sie sah. Das WARTE-Feld im Fahrplan hat absichtlich keinen Namen." CR>)
       (<VERB? TURN SPIN>
        <COND (,MS-TRANSIT-DIAL <TELL "Du drehst die Ankunft zur abgesplitterten Markierung. Die leere Zelle darunter bleibt genauso leer wie zuvor." CR>)
              (T <SETG MS-TRANSIT-DIAL T> <TELL "Du drehst die Ankunft zur abgesplitterten Markierung. Die leere Zelle darunter bleibt genauso leer wie zuvor." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ARRIVAL-DIAL>> <TELL "Du lässt die Ankunftsanzeige an ihrem Platz. Sie beschriftet eine bestimmte Ankunft, aber nicht die Person, die sie sah. Das WARTE-Feld im Fahrplan hat absichtlich keinen Namen." CR>)>>

<ROUTINE MS-DELAY-TICKET-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Papier wurde auf einer Seite häufiger angefasst. Jemandem wurde ein Grund angeboten, den er nicht noch einmal hören wollte." CR>)
       (<VERB? READ> <TELL "»Du kannst irgendwo warten, ohne ein öffentlicher Grund für eine Verspätung zu werden.« Der Schaffner behielt den Rest des Tickets." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DELAY-TICKET>> <TELL "Du lässt den Verzögerungszettel an seinem Platz. Das Papier wurde auf einer Seite häufiger angefasst. Jemandem wurde ein Grund angeboten, den er nicht noch einmal hören wollte." CR>)>>

<ROUTINE MS-CROSSING-MAT-F ()
 <COND (<VERB? EXAMINE> <TELL "Fäden an der gebogenen Kante sind dünn geworden. Die Kanten der ebenen Mitte sind noch ganz." CR>)
       (<VERB? RUB> <TELL "Du reibst den dünnen Teil, bis er warm wird. Ein stetiger Strom von Absätzen ging über diese Kante, einfach um jemandem Platz zu machen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-CROSSING-MAT>> <TELL "Du lässt den Übergangsläufer an seinem Platz. Fäden an der gebogenen Kante sind dünn geworden. Die Kanten der ebenen Mitte sind noch ganz." CR>)>>

<ROUTINE MS-ROUTE-MAP-F ()
 <COND (<VERB? EXAMINE> <TELL "Es gibt keine Markierung für den Sitz neben dem Schaffner. Die Leute hatten gelernt, wo er war, ohne es gesagt zu bekommen." CR>)
       (<VERB? READ> <TELL "Die Strecke ist mit HIER ZU LESEN markiert. Jemand hat einen Punkt hinzugefügt, wo der Zug wartet, nicht wo er herkommt." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ROUTE-MAP>> <TELL "Du lässt den Streckenplan an seinem Platz. Es gibt keine Markierung für den Sitz neben dem Schaffner. Die Leute hatten gelernt, wo er war, ohne es gesagt zu bekommen." CR>)>>

<ROUTINE MS-SEAT-CATCH-F ()
 <COND (<VERB? EXAMINE> <TELL "Jemand hat ihn so konstruiert, dass er offen bleibt, ohne einen Mantel hinterlassen zu müssen, um den Sitz zu reservieren." CR>)
       (<VERB? RAISE MOVE PUSH OPEN> <TELL "Hochgestellt, hält er. Ein leerer Sitz könnte noch für jemanden bestimmt sein, auch wenn kein Mantel für ihn einsteht. Du lässt die Leisten, wie du sie vorfandst." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-SEAT-CATCH>> <TELL "Du lässt den Sitzhalter an seinem Platz. Jemand hat ihn so konstruiert, dass er offen bleibt, ohne einen Mantel hinterlassen zu müssen, um den Sitz zu reservieren." CR>)>>

<ROUTINE MS-LAST-PLATFORM-F (ARG)
 <COND (<EQUAL? .ARG ,M-LOOK>
        <COND (<FSET? ,MS-DISPATCH-SHUTTER ,OPENBIT>
               <TELL "Die hochgezogene Absendeklappe rahmt eine einzelne Ankunftszeit ein. Dahinter bleibt ein Sitz leer.">)
              (T <TELL "Die Absendeklappe bedeckt die Modellfahrplananzeige.">)>
        <TELL " Im Osten der Warteraum. Im Süden das Ruheraum." CR>
        <RTRUE>)>>

<ROUTINE MS-DISPATCH-SHUTTER-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-TRANSIT-DONE <TELL "Es gibt eine Ankunftsanzeige und einen leeren Sitz daneben. Die Anzeige blinkt keinen Fehler." CR>) (T <TELL "Der Hinweis auf der Rückseite sagt, keinen Namen zu bestätigen. Er bittet darum, die Anzeige stattdessen auf die aufgezeichnete Ankunft zu stellen." CR>)>)
       (<VERB? OPEN>
        <COND (<NOT ,MS-TRANSIT-DIAL> <TELL "Die Anzeige hat keine Ankunft zu zeigen. Die Anzeige auf der Bahnzeituhr steht in ihrer Ruhestellung." CR>)
              (,MS-TRANSIT-DONE <TELL "Es gibt eine Ankunftsanzeige und einen leeren Sitz daneben. Die Anzeige blinkt keinen Fehler." CR>)
              (T <FSET ,MS-DISPATCH-SHUTTER ,OPENBIT> <SETG MS-TRANSIT-DONE T> <SCORE-UPD 5> <TELL "Die geöffnete Klappe zeigt die Ankunftszeit und eine schmale Leerstelle daneben. Ausnahmsweise wird die Leerstelle nicht als Fehler behandelt." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,MS-DISPATCH-SHUTTER ,OPENBIT>
               <TELL "Ein Messingschieber hält die Klappe hochgezogen, bis die Ankunft gelöscht ist. Die Wartezelle bleibt leer." CR>)
              (T <TELL "Die Absendeklappe ist bereits unten." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DISPATCH-SHUTTER>> <TELL "Du lässt die Absendeklappe an ihrem Platz. Der Hinweis auf der Rückseite sagt, keinen Namen zu bestätigen. Er bittet darum, die Anzeige stattdessen auf die aufgezeichnete Ankunft zu stellen." CR>)>>

<ROUTINE MS-STAFF-MUG-F ()
 <COND (<VERB? EXAMINE> <TELL "Jemand dreht den Henkel immer wieder nach innen, damit er nicht am Mantel dahinter hängen bleibt." CR>)
       (<VERB? SMELL> <TELL "Er riecht schwach nach Tee, der abkühlen gelassen wurde, nicht nach einer Person, die absichtlich geplant hatte, ihn ungetrunken zu lassen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-STAFF-MUG>> <TELL "Du lässt den Personalbecher an seinem Platz. Jemand dreht den Henkel immer wieder nach innen, damit er nicht am Mantel dahinter hängen bleibt." CR>)>>

<ROUTINE MS-NIGHT-RAIL-F ()
 <COND (<VERB? EXAMINE> <TELL "Am Ende, wo jeder den Anfang finden muss, befindet sich ein tiefer Fingerabdruck." CR>)
       (<VERB? RUB> <TELL "Du spürst eine kleine Rauheit links von der Verbindungsstelle. Jemand hat sie hinzugefügt, damit eine Person das Geländer finden kann, wenn das Licht aus ist." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-NIGHT-RAIL>> <TELL "Du lässt das Nachtgeländer an seinem Platz. Am Ende, wo jeder den Anfang finden muss, befindet sich ein tiefer Fingerabdruck." CR>)>>

<ROUTINE MS-LAMP-HOOD-F ()
 <COND (<VERB? EXAMINE> <TELL "Sie verbreitet gerade genug Licht für einen einzelnen Besucher, ohne die Leute in anderen Räumen zum Herüberschauen zu veranlassen." CR>)
       (<VERB? CLOSE>
        <COND (,MS-ROOF-DIM <TELL "Du schließt sie auf einen Spalt. Die Stufen bleiben lesbar, aber das Licht hört auf, nach jemandem Ausschau zu halten." CR>)
              (T <SETG MS-ROOF-DIM T> <FCLEAR ,MS-LAMP-HOOD ,OPENBIT> <TELL "Du schließt sie auf einen Spalt. Die Stufen bleiben lesbar, aber das Licht hört auf, nach jemandem Ausschau zu halten." CR>)>)
       (<VERB? OPEN> <FSET ,MS-LAMP-HOOD ,OPENBIT> <SETG MS-ROOF-DIM <>> <TELL "Der breite Strahl beleuchtet die gegenüberliegenden Stufen und die Räume darunter." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-LAMP-HOOD>> <TELL "Du lässt die Lampenkappe an ihrem Platz. Sie verbreitet gerade genug Licht für einen einzelnen Besucher, ohne die Leute in anderen Räumen zum Herüberschauen zu veranlassen." CR>)>>

<ROUTINE MS-WEATHER-GLASS-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Linie im Glas ist dort am saubersten, wo die Nadel am häufigsten niedrig stand." CR>)
       (<VERB? RUB> <TELL "Du wischst etwas Beschlag mit dem weichen Teil deiner Hand weg. Heute Nacht gibt es kein Gewitter, nur Zeit für das Dach, um abzukühlen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WEATHER-GLASS>> <TELL "Du lässt das Wetterbarometer an seinem Platz. Die Linie im Glas ist dort am saubersten, wo die Nadel am häufigsten niedrig stand." CR>)>>

<ROUTINE MS-SIGHT-SHUTTER-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Schrägschnitt ermöglicht es dir, in die leere Nebenlinie hinunterzusehen, nicht auf die Gesichter im gegenüberliegenden Gebäude." CR>)
       (<VERB? OPEN>
        <COND (,MS-ROOF-SIGHT <TELL "Du öffnest die Blende und siehst die Nebenstrecke darunter – eine dunkle Route, die du hättest gehen können, ohne gesehen zu werden." CR>)
              (T <SETG MS-ROOF-SIGHT T> <FSET ,MS-SIGHT-SHUTTER ,OPENBIT> <TELL "Du öffnest die Blende und siehst die Nebenstrecke darunter – eine dunkle Route, die du hättest gehen können, ohne gesehen zu werden." CR>)>)
       (<VERB? CLOSE> <FCLEAR ,MS-SIGHT-SHUTTER ,OPENBIT> <SETG MS-ROOF-SIGHT <>> <TELL "Der Schrägschnitt verschwindet; du kannst die Nebenlinie nicht durch eine geschlossene Blende prüfen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-SIGHT-SHUTTER>> <TELL "Du lässt die Sichtblende an ihrem Platz. Ein Schrägschnitt ermöglicht es dir, in die leere Nebenlinie hinunterzusehen, nicht auf die Gesichter im gegenüberliegenden Gebäude." CR>)>>

<ROUTINE MS-COPPER-CATCH-F ()
 <COND (<VERB? EXAMINE> <TELL "Älterer Regen hat Ringe darin hinterlassen; der nächste Ring ist dünner als die anderen." CR>)
       (<VERB? LISTEN> <TELL "Ein einzelner Tropfen vom Dach landet im letzten Ring. Er macht weniger Lärm, als du gedacht hättest." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-COPPER-CATCH>> <TELL "Du lässt die Kupferauffangschale an ihrem Platz. Älterer Regen hat Ringe darin hinterlassen; der nächste Ring ist dünner als die anderen." CR>)>>

<ROUTINE MS-WINDOW-BLANK-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Platte verhindert eine Lampenspiegelung, ohne die Aussicht von innen wegzunehmen." CR>)
       (<VERB? PUSH> <TELL "Du drückst sie tiefer in ihre Rille. Eine Person könnte dahinter bleiben und hinaussehen, ohne von der gegenüberliegenden Treppe aus sichtbar zu werden." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WINDOW-BLANK>> <TELL "Du lässt den Fenstereinsatz an seinem Platz. Die Platte verhindert eine Lampenspiegelung, ohne die Aussicht von innen wegzunehmen." CR>)>>

<ROUTINE MS-DUMMY-PLUG-F ()
 <COND (<VERB? EXAMINE> <TELL "Messing-Kontaktpunkte sind leer. Die kleine Hülle sagt, er hält einen Platz frei, wenn die Leitung frei gehalten werden muss." CR>)
       (<VERB? MOVE> <TELL "Er gleitet heraus, ohne etwas zu unterbrechen. Du hältst noch immer etwas, das dazu gemacht wurde, zurückgelegt zu werden, nicht zu leiten." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-DUMMY-PLUG>> <TELL "Du lässt den Blindstecker an seinem Platz. Messing-Kontaktpunkte sind leer. Die kleine Hülle sagt, er hält einen Platz frei, wenn die Leitung frei gehalten werden muss." CR>)>>

<ROUTINE MS-ROOF-BRACE-F ()
 <COND (<VERB? EXAMINE> <TELL "Das neue Teil ist leichter. Das alte Teil ist größer, als es sein müsste, ursprünglich darauf erpicht, seine Arbeit zu zeigen." CR>)
       (<VERB? KNOCK> <TELL "Das neue Teil antwortet zuerst; das alte antwortet etwas später. Weil beide da sind, muss keines das ganze Dach tragen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ROOF-BRACE>> <TELL "Du lässt die Dachstrebe an ihrem Platz. Das neue Teil ist leichter. Das alte Teil ist größer, als es sein müsste, ursprünglich darauf erpicht, seine Arbeit zu zeigen." CR>)>>

<ROUTINE MS-SLOTTED-JOURNAL-F ()
 <COND (<VERB? EXAMINE> <TELL "Die letzten Seiten bieten eine Spalte dafür, was geprüft wurde, und keine Spalte dafür, bei wem es geprüft wurde." CR>)
       (<VERB? READ> <TELL "»Lass die Sichtblende offen. Dimme die Lampe, bevor du die Wachflagge senkst. Liste die Menschen nicht auf, die sich entschieden zu bleiben.«" CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-SLOTTED-JOURNAL>> <TELL "Du lässt das Schlitzlogbuch an seinem Platz. Die letzten Seiten bieten eine Spalte dafür, was geprüft wurde, und keine Spalte dafür, bei wem es geprüft wurde." CR>)>>

<ROUTINE MS-WATCH-FLAG-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-ROOF-DONE <TELL "Auf der dunklen Seite des Dachs bleibt die alte Sichtlinie offen. Eine Person kann warten, ohne beobachtet zu werden." CR>) (T <TELL "Sie zu senken beendet die Wache, ohne Aufmerksamkeit zu erregen. Die Nebenlinie ist noch nicht sichtbar und die Lampe ist noch hell." CR>)>)
       (<VERB? LOWER>
        <COND (<NOT <AND ,MS-ROOF-DIM ,MS-ROOF-SIGHT>> <TELL "Die Flagge bleibt hochgezogen. Die Nebenlinie ist verborgen und das Licht von der Kappe erreicht noch die fernen Stufen." CR>)
              (,MS-ROOF-DONE <TELL "Auf der dunklen Seite des Dachs bleibt die alte Sichtlinie offen. Eine Person kann warten, ohne beobachtet zu werden." CR>)
              (T <SETG MS-ROOF-DONE T> <SCORE-UPD 5> <TELL "Die Wachfahne gleitet außer Sicht. Jeder, der wartete, ohne dass die Stadt es wissen sollte, kann ein wenig länger bleiben." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WATCH-FLAG>> <TELL "Du lässt die Wachflagge an ihrem Platz. Sie zu senken beendet die Wache, ohne Aufmerksamkeit zu erregen. Die Nebenlinie ist noch nicht sichtbar und die Lampe ist noch hell." CR>)>>

<ROUTINE MS-PAINTED-BASELINE-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Farbe endet dort, wo sie einen kleinen Pflock für eine Flagge getroffen hätte." CR>)
       (<VERB? RUB> <TELL "Ein Daumen, der die ganze Länge entlangfährt, kommt sauber zurück. Sie wurde hinterlassen, um einen Platz zu markieren, nicht um jemanden dorthin zu rufen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PAINTED-BASELINE>> <TELL "Du lässt die Markierungslinie an ihrem Platz. Die Farbe endet dort, wo sie einen kleinen Pflock für eine Flagge getroffen hätte." CR>)>>

<ROUTINE MS-DISTRICT-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,QUIET-HALL>
        <CHOICE "museum.annex.entry.3" "Kuppelfuß erkunden" "norden" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.entry.6" "Nachttreppe erkunden" "westen" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,DEAD-LETTERS>
        <CHOICE "museum.annex.entry.2" "Eingangsgang erkunden" "osten" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.entry.4" "Arbeitertor erkunden" "norden" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,ADMISSIONS>
        <CHOICE "museum.annex.entry.1" "Registerflur erkunden" "oben" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.entry.5" "Nachteingang erkunden" "süden" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-REGISTER-LANDING>
        <CHOICE "museum.annex.1.1.inspect" "Registraturgestell untersuchen" "untersuche Registraturgestell" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.1.try" "Registraturgestell durchsuchen" "durchsuche Registraturgestell" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.1.east" "Nach Osten zur Inspektionsbank" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.1.south" "Nach Süden zur Siegelkabine" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.1.down" "Nach unten zur Kassenhalle" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-INSPECTORS-BENCH>
        <CHOICE "museum.annex.1.2.inspect" "Übungssiegel untersuchen" "untersuche Übungssiegel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.2.try" "Übungssiegel abreiben" "reibe Übungssiegel" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.2.west" "Nach Westen zum Registerflur" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.2.east" "Nach Osten zum Registraturkäfig" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.2.south" "Nach Süden zum Steckerlager" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-REGISTRY-CAGE>
        <CHOICE "museum.annex.1.3.inspect" "Scharnierrost untersuchen" "untersuche Scharnierrost" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.3.try" "Scharnierrost öffnen" "öffne Scharnierrost" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.3.west" "Nach Westen zur Inspektionsbank" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.3.east" "Nach Osten zur Wickelgalerie" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.3.south" "Nach Süden zur Schaltbucht" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-WINDING-GALLERY>
        <CHOICE "museum.annex.1.4.inspect" "Trommelbremsring untersuchen" "untersuche Trommelbremsring" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.4.try" "Trommelbremsring senken" "senke Trommelbremsring" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.4.west" "Nach Westen zum Registraturkäfig" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.4.south" "Nach Süden zur Vergleichszelle" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SEAL-BOOTH>
        <CHOICE "museum.annex.1.5.inspect" "Wachszettel untersuchen" "untersuche Wachszettel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.5.try" "Wachszettel lesen" "lies Wachszettel" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.5.north" "Nach Norden zum Registerflur" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.5.east" "Nach Osten zum Steckerlager" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.5.south" "Nach Süden zum Korkgang" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LEAD-LOCKER>
        <COND (<OR <HELD? ,MS-PRACTICE-LEAD> <IN? ,MS-PRACTICE-LEAD ,HERE>> <CHOICE "museum.annex.1.6.inspect" "Übungsblei untersuchen" "untersuche Übungsblei" ,CHOICE-INVESTIGATE 76> <CHOICE "museum.annex.1.6.try" "Übungsblei abreiben" "reibe Übungsblei" ,CHOICE-INTERACT 73> <COND (<IN? ,MS-PRACTICE-LEAD ,HERE> <CHOICE "museum.annex.1.6.take" "Übungsblei mitnehmen" "nimm Übungsblei" ,CHOICE-PROGRESS 96>)>)>
        <CHOICE "museum.annex.1.6.north" "Nach Norden zur Inspektionsbank" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.6.west" "Nach Westen zur Siegelkabine" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.6.east" "Nach Osten zur Schaltbucht" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.6.south" "Nach Süden zum Tonfalz" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CIRCUIT-BAY>
        <CHOICE "museum.annex.1.7.inspect" "Rücksendefassung untersuchen" "untersuche Rücksendefassung" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.7.try" "Rücksendefassung abhören" "höre Rücksendefassung" ,CHOICE-INTERACT 73>
        <COND (<AND <HELD? ,MS-PRACTICE-LEAD> <NOT ,MS-RETURN-LOOP>> <CHOICE "museum.annex.1.7.return-loop" "Übungsblei in Rücklaufbuchse stecken" "stecke Übungsblei in Rücklaufbuchse" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.1.7.north" "Nach Norden zum Registraturkäfig" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.7.west" "Nach Westen zum Steckerlager" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.7.east" "Nach Osten zur Vergleichszelle" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.7.south" "Nach Süden zum Schreiberbalkon" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-COMPARISON-CELL>
        <CHOICE "museum.annex.1.8.inspect" "Paritätsglas untersuchen" "untersuche Paritätsglas" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.8.try" "Paritätsglas drehen" "drehe Paritätsglas" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.8.north" "Nach Norden zur Wickelgalerie" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.8.west" "Nach Westen zur Schaltbucht" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CORK-CORRIDOR>
        <CHOICE "museum.annex.1.9.inspect" "Korkplatte untersuchen" "untersuche Korkplatte" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.9.try" "An Korkplatte klopfen" "klopfe Korkplatte" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.9.north" "Nach Norden zur Siegelkabine" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.9.east" "Nach Osten zum Tonfalz" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TONE-FOLD>
        <CHOICE "museum.annex.1.10.inspect" "Prüfglocke untersuchen" "untersuche Prüfglocke" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.10.try" "Prüfglocke abhören" "höre Prüfglocke" ,CHOICE-INTERACT 73>
        <COND (<AND ,MS-RETURN-LOOP <NOT ,MS-RETURN-DONE>> <CHOICE "museum.annex.1.10.return-done" "An Prüfglocke klopfen" "klopfe Prüfglocke" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.1.10.north" "Nach Norden zum Steckerlager" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.10.west" "Nach Westen zum Korkgang" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.10.east" "Nach Osten zum Schreiberbalkon" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CLERKS-BALCONY>
        <CHOICE "museum.annex.1.11.inspect" "Leerabdrucker untersuchen" "untersuche Leerabdrucker" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.11.try" "Leerabdrucker durchsuchen" "durchsuche Leerabdrucker" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.11.north" "Nach Norden zur Schaltbucht" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.11.west" "Nach Westen zum Tonfalz" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-RETURN-DONE <CHOICE "museum.annex.1.11.up" "Nach oben zur Grauen Treppe" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-ACCESSION-WALK>
        <CHOICE "museum.annex.2.1.inspect" "Versandumschlag untersuchen" "untersuche Versandumschlag" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.1.try" "Versandumschlag lesen" "lies Versandumschlag" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.1.east" "Nach Osten zur Packbank" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.1.south" "Nach Süden zum Lackraum" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.1.west" "Nach Westen zur Unzustellbaren Post" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PACKING-BENCH>
        <CHOICE "museum.annex.2.2.inspect" "Schaumwiege untersuchen" "untersuche Schaumwiege" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.2.try" "Schaumwiege drücken" "drücke Schaumwiege" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.2.west" "Nach Westen zum Eingangsgang" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.2.east" "Nach Osten zum Listenschrank" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.2.south" "Nach Süden zum Etikettentrockner" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LACQUER-ROOM>
        <CHOICE "museum.annex.2.3.inspect" "Lackpinsel untersuchen" "untersuche Lackpinsel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.3.try" "Lackpinsel riechen" "rieche Lackpinsel" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.3.north" "Nach Norden zum Eingangsgang" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.3.east" "Nach Osten zum Etikettentrockner" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.3.south" "Nach Süden zum Nummernbett" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CABINET-OF-LISTS>
        <CHOICE "museum.annex.2.4.inspect" "Abgabeliste untersuchen" "untersuche Abgabeliste" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,MS-STORE-CHECK>> <CHOICE "museum.annex.2.4.store-check" "Abgabeliste lesen" "lies Abgabeliste" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.2.4.west" "Nach Westen zur Packbank" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.4.south" "Nach Süden zum Glasschrank" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LABEL-DRYER>
        <CHOICE "museum.annex.2.5.inspect" "Abziehstreifen untersuchen" "untersuche Abziehstreifen" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.5.try" "Abziehstreifen ziehen" "ziehe Abziehstreifen" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.5.north" "Nach Norden zur Packbank" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.5.west" "Nach Westen zum Lackraum" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.5.east" "Nach Osten zum Glasschrank" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.5.south" "Nach Süden zur Maskenbank" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-NUMBER-BED>
        <CHOICE "museum.annex.2.6.inspect" "Abdruckschale untersuchen" "untersuche Abdruckschale" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.6.try" "In Abdruckschale schauen" "sieh in Abdruckschale" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.6.north" "Nach Norden zum Lackraum" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.6.east" "Nach Osten zur Maskenbank" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-GLASS-CUPBOARD>
        <CHOICE "museum.annex.2.7.inspect" "Leerblock untersuchen" "untersuche Leerblock" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.7.try" "Leerblock abreiben" "reibe Leerblock" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.7.north" "Nach Norden zum Listenschrank" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.7.west" "Nach Westen zum Etikettentrockner" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.7.south" "Nach Süden zum Rotstempelraum" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.7.east" "Nach Osten zum Kühllager" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-MASK-BENCH>
        <CHOICE "museum.annex.2.8.inspect" "Maskenrahmen untersuchen" "untersuche Maskenrahmen" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,MS-STORE-MASK>> <CHOICE "museum.annex.2.8.store-mask" "Maskenrahmen senken" "senke Maskenrahmen" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.2.8.north" "Nach Norden zum Etikettentrockner" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.8.west" "Nach Westen zum Nummernbett" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.8.east" "Nach Osten zum Rotstempelraum" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-RED-STAMP-ROOM>
        <CHOICE "museum.annex.2.9.inspect" "Ablagebalken untersuchen" "untersuche Ablagebalken" ,CHOICE-INVESTIGATE 76>
        <COND (<AND <AND ,MS-STORE-CHECK ,MS-STORE-MASK> <NOT ,MS-STORE-DONE>> <CHOICE "museum.annex.2.9.store-done" "Ablagebalken ziehen" "ziehe Ablagebalken" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.2.9.north" "Nach Norden zum Glasschrank" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.9.west" "Nach Westen zur Maskenbank" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.9.east" "Nach Osten zum Regalgang" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SHELVING-TURN>
        <CHOICE "museum.annex.2.10.inspect" "Zweiwegablage untersuchen" "untersuche Zweiwegablage" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.10.try" "Zweiwegablage drücken" "drücke Zweiwegablage" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.10.west" "Nach Westen zum Rotstempelraum" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.10.north" "Nach Norden zum Kühllager" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-COLD-STORE>
        <CHOICE "museum.annex.2.11.inspect" "Thermometerkugel untersuchen" "untersuche Thermometerkugel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.11.try" "Thermometerkugel berühren" "berühre Thermometerkugel" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.11.south" "Nach Süden zum Regalgang" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.11.west" "Nach Westen zum Glasschrank" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-STORE-DONE <CHOICE "museum.annex.2.11.up" "Nach oben zum Ruheraum" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-DOME-FOOT>
        <CHOICE "museum.annex.3.1.inspect" "Lautsprecherbord untersuchen" "untersuche Lautsprecherbord" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.1.try" "Lautsprecherbord abhören" "höre Lautsprecherbord" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.1.east" "Nach Osten zur Öffentlichen Treppe" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.1.south" "Nach Süden zum Saal der Stille" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PUBLIC-STEPS>
        <CHOICE "museum.annex.3.2.inspect" "Sendeplan untersuchen" "untersuche Sendeplan" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.2.try" "Sendeplan lesen" "lies Sendeplan" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.2.west" "Nach Westen zum Kuppelfuß" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.2.east" "Nach Osten zum Pfeilergang" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.2.south" "Nach Süden zum Blinden Horn" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PILLAR-TURN>
        <CHOICE "museum.annex.3.3.inspect" "Echohalterung untersuchen" "untersuche Echohalterung" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.3.try" "Echohalterung drehen" "drehe Echohalterung" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.3.west" "Nach Westen zur Öffentlichen Treppe" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.3.east" "Nach Osten zum Schallkäfig" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SOUND-CAGE>
        <CHOICE "museum.annex.3.4.inspect" "Trockenzunge untersuchen" "untersuche Trockenzunge" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,MS-DOME-FEED <NOT ,MS-DOME-REED>> <CHOICE "museum.annex.3.4.dome-reed" "An Trockenzunge klopfen" "klopfe Trockenzunge" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.3.4.west" "Nach Westen zum Pfeilergang" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.4.south" "Nach Süden zum Lautsprecherlager" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SPEAKER-STORE>
        <CHOICE "museum.annex.3.5.inspect" "Tuchlautsprecher untersuchen" "untersuche Tuchlautsprecher" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.5.try" "Tuchlautsprecher abreiben" "reibe Tuchlautsprecher" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.5.north" "Nach Norden zum Schallkäfig" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.5.west" "Nach Westen zur Drahtstiege" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-WIRE-STAIR>
        <CHOICE "museum.annex.3.6.inspect" "Einspeiseschalter untersuchen" "untersuche Einspeiseschalter" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,MS-DOME-FEED>> <CHOICE "museum.annex.3.6.dome-feed" "Einspeiseschalter senken" "senke Einspeiseschalter" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.3.6.east" "Nach Osten zum Lautsprecherlager" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.6.west" "Nach Westen zum Blinden Horn" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-BLIND-HORN>
        <CHOICE "museum.annex.3.7.inspect" "Gedämpftes Horn untersuchen" "untersuche gedämpftes Horn" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.7.try" "Gedämpftes Horn abhören" "höre gedämpftes Horn" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.7.east" "Nach Osten zur Drahtstiege" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.7.north" "Nach Norden zur Öffentlichen Treppe" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.7.south" "Nach Süden zum Besuchergeländer" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-VISITOR-RAIL>
        <CHOICE "museum.annex.3.8.inspect" "Breites Band untersuchen" "untersuche breites Band" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.8.try" "Breites Band ziehen" "ziehe breites Band" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.8.north" "Nach Norden zum Blinden Horn" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.8.west" "Nach Westen zur Testgalerie" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.8.south" "Nach Süden zum Hinteren Podium" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TEST-GALLERY>
        <CHOICE "museum.annex.3.9.inspect" "Isolierknopf untersuchen" "untersuche Isolierknopf" ,CHOICE-INVESTIGATE 76>
        <COND (<AND <AND ,MS-DOME-FEED ,MS-DOME-REED> <NOT ,MS-DOME-DONE>> <CHOICE "museum.annex.3.9.dome-done" "Isolierknopf drücken" "drücke Isolierknopf" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.3.9.east" "Nach Osten zum Besuchergeländer" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.9.south" "Nach Süden zur Kuppelschwelle" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-DOME-SILL>
        <CHOICE "museum.annex.3.10.inspect" "Stille-Zähler untersuchen" "untersuche Stille-Zähler" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.10.try" "Stille-Zähler ablesen" "lies Stille-Zähler" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.10.north" "Nach Norden zur Testgalerie" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.10.east" "Nach Osten zum Hinteren Podium" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-FAR-DAIS>
        <CHOICE "museum.annex.3.11.inspect" "Testkarte untersuchen" "untersuche Testkarte" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.11.try" "Unter Testkarte schauen" "sieh unter Testkarte" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.11.west" "Nach Westen zur Kuppelschwelle" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.11.north" "Nach Norden zum Besuchergeländer" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-DOME-DONE <CHOICE "museum.annex.3.11.up" "Nach oben zum Himmelshof" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-WORKERS-GATE>
        <CHOICE "museum.annex.4.1.inspect" "Emailleabzeichen untersuchen" "untersuche Emailleabzeichen" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.1.try" "Emailleabzeichen lesen" "lies Emailleabzeichen" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.1.north" "Nach Norden zum Schneidregal" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.1.west" "Nach Westen zur Abstimmecke" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.1.south" "Nach Süden zur Unzustellbaren Post" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CUTTING-SHELF>
        <CHOICE "museum.annex.4.2.inspect" "Schneidlehre untersuchen" "untersuche Schneidlehre" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.2.try" "Schneidlehre drücken" "drücke Schneidlehre" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.2.south" "Nach Süden zum Arbeitertor" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.2.north" "Nach Norden zur Lochstanzbrücke" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.2.west" "Nach Westen zum Fertigungsraum" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TUNING-CORNER>
        <CHOICE "museum.annex.4.3.inspect" "Stimmgabel untersuchen" "untersuche Stimmgabel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.3.try" "Stimmgabel abhören" "höre Stimmgabel" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.3.east" "Nach Osten zum Arbeitertor" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.3.north" "Nach Norden zum Fertigungsraum" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PERFORATION-BRIDGE>
        <CHOICE "museum.annex.4.4.inspect" "Lochschablone untersuchen" "untersuche Lochschablone" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.4.try" "Lochschablone lesen" "lies Lochschablone" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.4.south" "Nach Süden zum Schneidregal" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.4.west" "Nach Westen zum Musterschacht" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-FINISHERS-SHOP>
        <COND (<OR <HELD? ,MS-HAND-PRISM> <IN? ,MS-HAND-PRISM ,HERE>> <CHOICE "museum.annex.4.5.inspect" "Handprisma untersuchen" "untersuche Handprisma" ,CHOICE-INVESTIGATE 76> <CHOICE "museum.annex.4.5.try" "Handprisma drehen" "drehe Handprisma" ,CHOICE-INTERACT 73> <COND (<IN? ,MS-HAND-PRISM ,HERE> <CHOICE "museum.annex.4.5.take" "Handprisma mitnehmen" "nimm Handprisma" ,CHOICE-PROGRESS 96>)>)>
        <CHOICE "museum.annex.4.5.east" "Nach Osten zum Schneidregal" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.5.south" "Nach Süden zur Abstimmecke" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.5.north" "Nach Norden zum Musterschacht" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.5.west" "Nach Westen zum Übungsboden" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PATTERN-WELL>
        <CHOICE "museum.annex.4.6.inspect" "Prismenhalter untersuchen" "untersuche Prismenhalter" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.6.try" "Prismenhalter berühren" "berühre Prismenhalter" ,CHOICE-INTERACT 73>
        <COND (<AND <HELD? ,MS-HAND-PRISM> <NOT ,MS-SHOP-GLASS>> <CHOICE "museum.annex.4.6.shop-glass" "Handprisma in Prismenhalter legen" "lege Handprisma in Prismenhalter" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.4.6.east" "Nach Osten zur Lochstanzbrücke" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.6.south" "Nach Süden zum Fertigungsraum" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.6.north" "Nach Norden zum Markenregal" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.6.west" "Nach Westen zum Arbeiterpodest" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PRACTICE-LOFT>
        <CHOICE "museum.annex.4.7.inspect" "Übungskarte untersuchen" "untersuche Übungskarte" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.7.try" "Übungskarte lesen" "lies Übungskarte" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.7.east" "Nach Osten zum Fertigungsraum" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.7.north" "Nach Norden zum Arbeiterpodest" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TOKEN-SHELF>
        <CHOICE "museum.annex.4.8.inspect" "Kohlepapier untersuchen" "untersuche Kohlepapier" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.8.try" "Unter Kohlepapier schauen" "sieh unter Kohlepapier" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.8.south" "Nach Süden zum Musterschacht" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.8.west" "Nach Westen zum Ausgabetisch" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-WORKERS-LANDING>
        <CHOICE "museum.annex.4.9.inspect" "Namenschildablage untersuchen" "untersuche Namenschildablage" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.9.try" "Namenschildablage durchsuchen" "durchsuche Namenschildablage" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.9.east" "Nach Osten zum Musterschacht" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.9.south" "Nach Süden zum Übungsboden" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.9.north" "Nach Norden zum Ausgabetisch" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-OUTPUT-TABLE>
        <CHOICE "museum.annex.4.10.inspect" "Auslösehaken untersuchen" "untersuche Auslösehaken" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,MS-SHOP-GLASS <NOT ,MS-SHOP-DONE>> <CHOICE "museum.annex.4.10.shop-done" "Auslösehaken ziehen" "ziehe Auslösehaken" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.4.10.east" "Nach Osten zum Markenregal" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.10.south" "Nach Süden zum Arbeiterpodest" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.4.10.west" "Nach Westen zur Grauen Treppe" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-GREY-STAIRS>
        <CHOICE "museum.annex.4.11.inspect" "Arbeitsschürze untersuchen" "untersuche Arbeitsschürze" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.11.try" "Arbeitsschürze abreiben" "reibe Arbeitsschürze" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.4.11.east" "Nach Osten zum Ausgabetisch" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-RETURN-DONE <CHOICE "museum.annex.4.11.down" "Nach unten zum Schreiberbalkon" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-NIGHT-ENTRANCE>
        <CHOICE "museum.annex.5.1.inspect" "Fahrplanhülle untersuchen" "untersuche Fahrplanhülle" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.1.try" "Fahrplanhülle lesen" "lies Fahrplanhülle" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.1.east" "Nach Osten zum Paketgang" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.1.north" "Nach Norden zur Kassenhalle" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-PARCEL-WALK>
        <CHOICE "museum.annex.5.2.inspect" "Paketwaage untersuchen" "untersuche Paketwaage" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.2.try" "Paketwaage drücken" "drücke Paketwaage" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.2.west" "Nach Westen zum Nachteingang" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.2.east" "Nach Osten zu den Sortierstufen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.2.south" "Nach Süden zum Warteraum" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SORTING-STEPS>
        <CHOICE "museum.annex.5.3.inspect" "Sortierschale untersuchen" "untersuche Sortierschale" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.3.try" "Sortierschale durchsuchen" "durchsuche Sortierschale" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.3.west" "Nach Westen zum Paketgang" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.3.south" "Nach Süden zur Waggonnische" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-COACH-ALCOVE>
        <CHOICE "museum.annex.5.4.inspect" "Fensterrollo untersuchen" "untersuche Fensterrollo" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.4.try" "Fensterrollo herunterlassen" "senke Fensterrollo" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.4.north" "Nach Norden zu den Sortierstufen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.4.east" "Nach Osten zur Bahnzeituhr" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.4.south" "Nach Süden zum Stillen Übergang" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TRANSIT-CLOCK>
        <CHOICE "museum.annex.5.5.inspect" "Ankunftsanzeige untersuchen" "untersuche Ankunftsanzeige" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,MS-TRANSIT-DIAL>> <CHOICE "museum.annex.5.5.transit-dial" "Ankunftsanzeige drehen" "drehe Ankunftsanzeige" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.5.5.west" "Nach Westen zur Waggonnische" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.5.south" "Nach Süden zum Nachtschalter" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LATE-DESK>
        <CHOICE "museum.annex.5.6.inspect" "Verzögerungszettel untersuchen" "untersuche Verzögerungszettel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.6.try" "Verzögerungszettel lesen" "lies Verzögerungszettel" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.6.north" "Nach Norden zur Bahnzeituhr" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.6.west" "Nach Westen zum Stillen Übergang" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-QUIET-CROSSING>
        <CHOICE "museum.annex.5.7.inspect" "Übergangsläufer untersuchen" "untersuche Übergangsläufer" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.7.try" "Übergangsläufer abreiben" "reibe Übergangsläufer" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.7.east" "Nach Osten zum Nachtschalter" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.7.north" "Nach Norden zur Waggonnische" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.7.west" "Nach Westen zur Halle der Orte" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-HALL-OF-PLACES>
        <CHOICE "museum.annex.5.8.inspect" "Streckenplan untersuchen" "untersuche Streckenplan" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.8.try" "Streckenplan lesen" "lies Streckenplan" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.8.east" "Nach Osten zum Stillen Übergang" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.8.north" "Nach Norden zum Warteraum" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.8.west" "Nach Westen zum Ruheraum" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-WAITING-ROOM>
        <CHOICE "museum.annex.5.9.inspect" "Sitzhalter untersuchen" "untersuche Sitzhalter" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.9.try" "Sitzhalter hochstellen" "hebe Sitzhalter" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.9.south" "Nach Süden zur Halle der Orte" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.9.west" "Nach Westen zum Letzten Bahnsteig" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.9.north" "Nach Norden zum Paketgang" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LAST-PLATFORM>
        <CHOICE "museum.annex.5.10.inspect" "Absendeklappe untersuchen" "untersuche Absendeklappe" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,MS-TRANSIT-DIAL <NOT ,MS-TRANSIT-DONE>> <CHOICE "museum.annex.5.10.transit-done" "Absendeklappe öffnen" "öffne Absendeklappe" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.5.10.east" "Nach Osten zum Warteraum" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.10.south" "Nach Süden zum Ruheraum" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-OFF-DUTY-ROOM>
        <CHOICE "museum.annex.5.11.inspect" "Personalbecher untersuchen" "untersuche Personalbecher" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.5.11.try" "Personalbecher riechen" "rieche Personalbecher" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.5.11.north" "Nach Norden zum Letzten Bahnsteig" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.5.11.east" "Nach Osten zur Halle der Orte" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-STORE-DONE <CHOICE "museum.annex.5.11.down" "Nach unten zum Kühllager" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-NIGHT-STAIR>
        <CHOICE "museum.annex.6.1.inspect" "Nachtgeländer untersuchen" "untersuche Nachtgeländer" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.1.try" "Nachtgeländer berühren" "berühre Nachtgeländer" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.1.south" "Nach Süden zur Lampennische" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.1.east" "Nach Osten zum Saal der Stille" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LAMP-NOOK>
        <CHOICE "museum.annex.6.2.inspect" "Lampenkappe untersuchen" "untersuche Lampenkappe" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,MS-ROOF-DIM>> <CHOICE "museum.annex.6.2.roof-dim" "Lampenkappe schließen" "schließe Lampenkappe" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.6.2.north" "Nach Norden zur Nachttreppe" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.2.east" "Nach Osten zur Dachzelle" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.2.south" "Nach Süden zum Kabelhalter" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-ROOF-CELL>
        <CHOICE "museum.annex.6.3.inspect" "Wetterbarometer untersuchen" "untersuche Wetterbarometer" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.3.try" "Wetterbarometer abreiben" "reibe Wetterbarometer" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.3.west" "Nach Westen zur Lampennische" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.3.east" "Nach Osten zum Nebenliniengang" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SIDELINE-WALK>
        <CHOICE "museum.annex.6.4.inspect" "Sichtblende untersuchen" "untersuche Sichtblende" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,MS-ROOF-SIGHT>> <CHOICE "museum.annex.6.4.roof-sight" "Sichtblende öffnen" "öffne Sichtblende" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.6.4.west" "Nach Westen zur Dachzelle" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.4.south" "Nach Süden zum Dachbecken" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-ROOFTOP-BOWL>
        <CHOICE "museum.annex.6.5.inspect" "Kupferauffangschale untersuchen" "untersuche Kupferauffangschale" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.5.try" "Kupferauffangschale abhören" "höre Kupferauffangschale" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.5.north" "Nach Norden zum Nebenliniengang" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.5.west" "Nach Westen zum Ungesendeten Fenster" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.5.south" "Nach Süden zum Wächtergang" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-UNSENT-WINDOW>
        <CHOICE "museum.annex.6.6.inspect" "Fenstereinsatz untersuchen" "untersuche Fenstereinsatz" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.6.try" "Fenstereinsatz drücken" "drücke Fenstereinsatz" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.6.east" "Nach Osten zum Dachbecken" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.6.west" "Nach Westen zum Kabelhalter" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CABLE-REST>
        <CHOICE "museum.annex.6.7.inspect" "Blindstecker untersuchen" "untersuche Blindstecker" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.7.try" "Blindstecker herausziehen" "ziehe Blindstecker" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.7.east" "Nach Osten zum Ungesendeten Fenster" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.7.north" "Nach Norden zur Lampennische" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.7.south" "Nach Süden zum Kalten Dach" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-COLD-ROOF>
        <CHOICE "museum.annex.6.8.inspect" "Dachstrebe untersuchen" "untersuche Dachstrebe" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.8.try" "An Dachstrebe klopfen" "klopfe Dachstrebe" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.8.north" "Nach Norden zum Kabelhalter" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.8.east" "Nach Osten zum Wächtersitz" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-WATCHKEEPERS-SEAT>
        <CHOICE "museum.annex.6.9.inspect" "Schlitzlogbuch untersuchen" "untersuche Schlitzlogbuch" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.9.try" "Schlitzlogbuch lesen" "lies Schlitzlogbuch" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.9.west" "Nach Westen zum Kalten Dach" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.9.east" "Nach Osten zum Wächtergang" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-WATCHMANS-TURN>
        <CHOICE "museum.annex.6.10.inspect" "Wachflagge untersuchen" "untersuche Wachflagge" ,CHOICE-INVESTIGATE 76>
        <COND (<AND <AND ,MS-ROOF-DIM ,MS-ROOF-SIGHT> <NOT ,MS-ROOF-DONE>> <CHOICE "museum.annex.6.10.roof-done" "Wachflagge senken" "senke Wachflagge" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.6.10.west" "Nach Westen zum Wächtersitz" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.10.north" "Nach Norden zum Dachbecken" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.6.10.south" "Nach Süden zum Himmelshof" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-SKY-COURT>
        <CHOICE "museum.annex.6.11.inspect" "Markierungslinie untersuchen" "untersuche Markierungslinie" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.11.try" "Markierungslinie abreiben" "reibe Markierungslinie" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.6.11.north" "Nach Norden zum Wächtergang" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-DOME-DONE <CHOICE "museum.annex.6.11.down" "Nach unten zum Hinteren Podium" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)>>

<ROUTINE MS-DISTRICT-LISTEN ()
 <COND
       (<EQUAL? ,HERE ,MS-CIRCUIT-BAY> <PERFORM ,V?LISTEN ,MS-RETURN-SOCKET>)
       (<EQUAL? ,HERE ,MS-TONE-FOLD> <PERFORM ,V?LISTEN ,MS-VERIFICATION-BELL>)
       (<EQUAL? ,HERE ,MS-DOME-FOOT> <PERFORM ,V?LISTEN ,MS-SPEAKER-SKIRT>)
       (<EQUAL? ,HERE ,MS-BLIND-HORN> <PERFORM ,V?LISTEN ,MS-MUTED-HORN>)
       (<EQUAL? ,HERE ,MS-TUNING-CORNER> <PERFORM ,V?LISTEN ,MS-TUNING-FORK>)
       (<EQUAL? ,HERE ,MS-ROOFTOP-BOWL> <PERFORM ,V?LISTEN ,MS-COPPER-CATCH>)
       (T <TELL "Hier ist nichts an die öffentliche Einspeisung angeschlossen. Du kannst nur den Raum hören, in dem du dich befindest." CR>)>>

;"Reader actions."

<ROUTINE SUGGEST-ACTIONS ()
 <MS-DISTRICT-CHOICES>
 <COND (<IN? ,MESSAGE-SPOOL ,HERE>
  <CHOICE "museum.take-spool" "Die zur Prüfung vorgemerkte Holzspule mitnehmen" "nimm Holzspule" ,CHOICE-PROGRESS 95>)>
 <COND (<OR <IN? ,MESSAGE-SPOOL ,HERE> <IN? ,MESSAGE-SPOOL ,WINNER> <AND <EQUAL? ,HERE ,SIGNAL-BOOTH> <IN? ,MESSAGE-SPOOL ,READING-BASIN>>>
  <CHOICE "museum.spool" "Den Rand der Holzspule genauer ansehen" "untersuche Holzspule" ,CHOICE-INVESTIGATE 75>)>
 <COND (<EQUAL? ,HERE ,ADMISSIONS>
  <CHOICE "museum.plaque" "Die Nachricht des Hausmeisters auf der Tafel lesen" "lies Messingtafel" ,CHOICE-INVESTIGATE 95>
  <CHOICE "museum.letters" "Zur unzustellbaren Post gehen" "osten" ,CHOICE-PROGRESS 90>
  <CHOICE-DETAILS "group" "move">
  <CHOICE "museum.quiet" "In den Saal der Stille gehen" "westen" ,CHOICE-INVESTIGATE 80>
  <CHOICE-DETAILS "group" "move">
  <CHOICE "museum.booth" "In die Signalkabine gehen" "norden" ,CHOICE-PROGRESS 85>
  <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,DEAD-LETTERS>
   <CHOICE "museum.glass" "An die Vitrinen klopfen und lauschen" "klopfe an Vitrinen" ,CHOICE-INVESTIGATE 65>
   <CHOICE "museum.lens" "Durch die Prüflupe schauen" "untersuche Prüflupe" ,CHOICE-INVESTIGATE 90>
   <COND (<NOT ,LENS-READ>
    <CHOICE "museum.turn-lens" "Die Prüflupe zum Licht kippen" "kippe Prüflupe" ,CHOICE-PROGRESS 100>)>
   <CHOICE "museum.letters-back" "In die Kassenhalle zurückgehen" "westen" ,CHOICE-RETURN 60>
   <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,QUIET-HALL>
   <CHOICE "museum.bench" "Die Spuren an der Bank betrachten" "untersuche Holzbank" ,CHOICE-INVESTIGATE 80>
   <CHOICE "museum.sit" "Sich hinsetzen und der Stille zuhören" "setz dich auf Holzbank" ,CHOICE-INVESTIGATE 70>
   <CHOICE "museum.diagram" "Den Leitungen auf dem Schaltplan folgen" "lies Schaltplan" ,CHOICE-INVESTIGATE 95>
   <CHOICE "museum.quiet-back" "In die Kassenhalle zurückgehen" "osten" ,CHOICE-RETURN 60>
   <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,SIGNAL-BOOTH>
   <CHOICE "museum.basin" "Die Abspielmulde untersuchen" "untersuche Abspielmulde" ,CHOICE-INVESTIGATE 80>
   <CHOICE "museum.check-return" "Nachsehen, wer eine Antwort bekäme" "untersuche Antworttaste" ,CHOICE-INVESTIGATE 82>
   <CHOICE "museum.check-memorial" "Nachsehen, was der Gedenkkanal senden würde" "untersuche Gedenktaste" ,CHOICE-INVESTIGATE 81>
   <COND (<IN? ,MESSAGE-SPOOL ,WINNER>
     <CHOICE "museum.load" "Die Holzspule in die Abspielmulde setzen" "stecke Holzspule in Abspielmulde" ,CHOICE-PROGRESS 100>)
    (<IN? ,MESSAGE-SPOOL ,READING-BASIN>
     <CHOICE "museum.audition" "Die Aufnahme in der Kabine abhören" "drücke Abhörtaste" ,CHOICE-PROGRESS 99>
     <CHOICE "museum.recover" "Die Holzspule aus der Mulde heben" "nimm Holzspule" ,CHOICE-INVESTIGATE 64>)>
   <COND (<ROUTE-ARMED?>
    <CHOICE "museum.reply" "Eine private Empfangsbestätigung senden" "drücke Antworttaste" ,CHOICE-PROGRESS 100>
    <CHOICE "museum.memorial" "Die Minute Stille ohne die Stimme senden" "drücke Gedenktaste" ,CHOICE-PROGRESS 99>)>
   <CHOICE "museum.booth-back" "In die Kassenhalle zurückgehen" "süden" ,CHOICE-RETURN 60>
   <CHOICE-DETAILS "group" "move">)>>

;"Loan return. No electrical link and no effect on either booth key."

<ROUTINE MS-LOAN-IN-CUSTODY? ()
 <IN? ,MS-LOAN-CASE ,MS-CUSTODY-DRAWER>>

<ROUTINE MS-MIRA-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Mira fährt mit dem Daumennagel über das Klebeband, bis es sich wellt. Sie kann das Leihstück oder den Zettel erklären, ohne das Band abzulegen." CR>
        <COND (<AND <HELD? ,MESSAGE-SPOOL> <NOT ,MS-MIRA-BENCH>>
               <TELL "Der Schaber hält einen Moment inne, als sie die Holzspule in deiner Hand sieht. Dann geht es weiter." CR>)>)
       (<AND <VERB? SHOW> <EQUAL? ,PRSI ,MS-MIRA>>
        <COND (<NOT <EQUAL? ,PRSO ,MESSAGE-SPOOL>>
               <TELL "Mira hält einen Finger auf dem Band, das sie anhebt. »Wenn es nicht die letzte Spule ist, lass sie dort, wo sie hingehört. Ich versuche, einen Tisch leer zu räumen, bevor sie ihn abholen.«" CR>)
              (,MS-MIRA-BENCH
               <TELL "»Ich erinnere mich an die Faltung«, sagt Mira. »Ich habe nicht gesagt, dass ich weiß, wer sie gemacht hat.« Sie faltet ihr eigenes Stück Klebeband so, dass die klebrige Seite nicht zu sehen ist." CR>)
              (T <SETG MS-MIRA-BENCH T> <SCORE-UPD 5>
                 <TELL "Mira legt den Schaber nieder und betrachtet das gefaltete Ende, ohne es zu berühren. »Meine Schwester hat unsere Eintrittskarten immer so gefaltet. Dann saß sie im Saal der Stille mit flach auf der Bank gelegten Händen, damit ich nicht dachte, sie wartete darauf, dass ich etwas sage.« Mira legt ihre eigene Hand flach auf den Tisch. »Ich stand immer wieder auf, um ein Glas Wasser zu holen.« Sie nimmt den Schaber wieder auf. »Frag mich nicht, ob diese hier von ihr war. Ich kenne nur die Faltung.«" CR>)>)
       (<VERB? HELLO>
        <TELL "»Guten Abend.« Sie zieht das letzte Stück Band mit beiden Daumen hoch. »Entschuldigung. Es hatte vierzig Jahre, um richtig festzukleben.«" CR>)
       (<VERB? TELL>
        <COND (<AND <EQUAL? ,PRSI ,MS-RUN-CYLINDER> <HELD? ,MS-RUN-CYLINDER>>
               <COND (,MS-TRANSFER-MARKED
                      <TELL "Mira stützt den Zylinder mit einem Knöchel. Ihr Finger hält dort an, wo die Kreide aufhört. »Da setzt du die Ferse auf der Treppe zum Saal der Stille auf. Wir haben den Teppich darum herum gelegt, damit die Person hinter dir merkte, dass jemand vor ihr war.« Sie zieht die Hand zurück. »Wir haben es nicht für vollständige Stille bis unten gebaut.«" CR>)
                     (T <TELL "Mira lässt beide Hände auf dem Tisch. »Diese Linien bedeuten etwas, wenn sie alle auf ein flaches Bett treffen. In der Luft drehen sagt dir nicht viel.«" CR>)>)
              (<EQUAL? ,PRSI ,MS-LOAN-TOPIC ,MS-LOAN-CASE ,MS-EARCAP>
               <COND (<MS-LOAN-IN-CUSTODY?>
                      <TELL "Mira wischt die letzten grauen Krümel in ihre Handfläche. »Dann ist es zu Hause. Schreib ein Datum dazu, keinen Namen.« Sie lässt eine freie Fläche auf dem Tisch für die Morgengruppe zurück." CR>)
                     (T <TELL "Mira dreht ein Klebebandstückchen so, dass die klebrige Seite deinen Ärmel nicht erfasst. »Das letzte Leihstück ist in der Anpassungsbucht. Schließ das Etui, bevor du es in die Verwahrschublade legst. Die Galerie muss nur wissen, dass es zurückgekommen ist.«" CR>)>)
              (<EQUAL? ,PRSI ,MS-RETURN-SLIP>
               <TELL "»Ein Haken für das Objekt. Ein Leerzeichen für den Entleiher.« Mira tippt mit einem Knöchel auf den unbedruckten Rand. »Eine leere Zeile kann gut geleistete Arbeit sein.«" CR>)
              (T <TELL "»Wolltest du das Leihstück, oder den Zettel? Ich kann dir über beides Auskunft geben.«" CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE MS-WOODEN-TABLE-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Altes Klebeband löst sich in Rollen von der Größe von Bleistiftspänen. Wo Mira das Holz gesäubert hat, siehst du eine einzige freie Stelle von der Größe eines Leihkoffers." CR> <RTRUE>)
       (<VERB? LOOK-UNDER>
        <TELL "Vier leere Schraubenlöcher zeigen, dass der Tisch einmal am Boden befestigt war. Sie holen ihn morgen früh weg." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Du rollst ein Flöckchen alten Klebstoffs zu einem kleinen Ball. Mira fängt ihn in ihrer Handfläche auf, bevor er fallen kann." CR> <RTRUE>)>>

<ROUTINE MS-RETURN-SLIP-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "VERWAHRSCHUBLADE: EINE GESCHLOSSENE LEIHKISTE EINLEGEN. Das Gewicht der Schublade dreht das öffentliche Schild. Der Entleiher hat kein Feld. Das Kleingedruckte besagt, den Deckel nicht gegen die Wand zu drücken." CR>
        <RTRUE>)
       (<VERB? TAKE>
        <TELL "Mira hat ihn festgeklemmt. »Lass ihn bitte für die Morgengruppe dort.«" CR> <RTRUE>)>>

<ROUTINE MS-LOAN-CASE-F ()
 <COND (<AND <EQUAL? ,PRSO ,MS-LOAN-CASE> <VERB? EXAMINE SEARCH LOOK-INSIDE>>
        <COND (<FSET? ,MS-LOAN-CASE ,OPENBIT>
               <TELL "Blaue Bänder halten eine Porzellan-Ohrmuschel in ihrer Wolle. Der Deckel steht offen." CR>)
              (T <TELL "Der Deckel ist geschlossen. Ein einziger Messingstift an der Unterseite liegt an der Schublade an. Nichts auf der Außenseite nennt den Entleiher." CR>)>)
       (<AND <EQUAL? ,PRSI ,MS-LOAN-CASE> <VERB? PUT PUT-ON>>
        <TELL "Die Wolle ist bereits für eine Ohrmuschel zugeschnitten. Es ist kein Platz, ein weiteres Exponat einzulegen, ohne die Bänder zu lösen." CR>)
       (<AND <EQUAL? ,PRSO ,MS-LOAN-CASE> <VERB? TAKE> <MS-LOAN-IN-CUSTODY?>>
        <COND (<ITAKE>
               <TELL "Du hebst die Leihkiste heraus. Hinter der Wand tickt eine leichte Feder, während das öffentliche Schild zurückdreht." CR>)
              (T <RTRUE>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE MS-EARCAP-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Der Rand hat eine flache Mondsichel, wo sie gegen ein Ohr gehalten wurde. Das Porzellan darunter ist noch kalt genug, um den Abdruck deines Atems anzunehmen." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Die blauen Bänder sind an den Falten weich. Jemand hat dies oft genug auseinandergenommen, um genau zu wissen, wie es wieder zusammengesetzt wird." CR>)
       (<VERB? TAKE>
        <TELL "Die Bänder lassen sich nicht ohne Schneiden lösen. Du kannst das ganze Etui nehmen, ohne das zu stören, was jemand ihm anvertraut hat." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE MS-CUSTODY-CONT ()
 <COND (<AND <EQUAL? ,PRSO ,MS-LOAN-CASE> <VERB? OPEN>>
        <TELL "Die Wand lässt keinen Platz für den Deckel zum Aufklappen." CR>
        <RTRUE>)>>

<ROUTINE MS-CUSTODY-DRAWER-F ()
 <COND (<AND <EQUAL? ,PRSI ,MS-CUSTODY-DRAWER> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,MS-LOAN-CASE>>
               <TELL "Die geformte Halterung nimmt nur die Leihkiste auf. Du behältst das, was du mitgebracht hast." CR>)
              (<NOT <HELD? ,MS-LOAN-CASE>>
               <TELL "Die geformte Halterung ist leer. Die Leihkiste ist nicht in deinen Händen." CR>)
              (<FSET? ,MS-LOAN-CASE ,OPENBIT>
               <TELL "Der offene Deckel klemmt an der Wand." CR>)
              (T <MOVE ,MS-LOAN-CASE ,MS-CUSTODY-DRAWER>
                 <TELL "Der Stift setzt sich auf die schmale Halterung. Die kleine Feder verlässt ihren Anschlag; du hörst, wie eine Platte auf der anderen Seite der Wand dreht." CR>)>)
       (<AND <EQUAL? ,PRSO ,MS-CUSTODY-DRAWER> <VERB? EXAMINE SEARCH LOOK-INSIDE>>
        <COND (<MS-LOAN-IN-CUSTODY?>
               <TELL "Die geschlossene Kiste sitzt in der Schublade. Ihr Messingstift drückt auf die Halterung, und ihr Griff ist noch in Reichweite." CR>)
              (T <TELL "Die Halterung ist leer. Sie hat eine Kerbe für den Stift an der angelenkten Leihkiste. Ihre Verbindung verschwindet durch die Wand in Richtung Öffentliche Nische." CR>)>)
       (<VERB? OPEN CLOSE PUSH MOVE>
        <TELL "Die Schublade gleitet nicht. Ihre schmale Halterung kippt unter der richtigen Kiste und federt zurück, wenn du die Kiste heraushebs." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE MS-PUBLIC-NICHE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Eine Ohrmuschel hat ein blasses Oval auf dem Ausstellungsfilz hinterlassen. Das Schild lautet ">
        <COND (<MS-LOAN-IN-CUSTODY?> <TELL "ZURÜCKGEGEBEN.">)
              (T <TELL "ZU ERSTATTEN.">)>
        <TELL " Im Westen liegt die Rückseite der Mauer beim Rückgabeschloss; die Anpassungsbucht liegt südlich." CR>
        <RTRUE>)>>

<ROUTINE MS-CUSTODY-LABEL-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (<MS-LOAN-IN-CUSTODY?>
               <TELL "ZURÜCKGEGEBEN. Man kann erkennen, dass das Leihstück zurückgekommen ist, ohne zu wissen, wessen Hand es gebracht hat. Die Ausstellung ist bewusst leer." CR>)
              (T <TELL "ZU ERSTATTEN. Kein Name und keine Adresse. Auch ohne sein Leihstück hat das alte Schild genau eine Aufgabe zu erfüllen." CR>)>)
       (<VERB? PUSH MOVE SPIN>
        <TELL "Die Platte ist auf ihrer Feder gefangen. Sie lässt sich von jemandem auf dieser Seite der Wand nicht dazu bringen, ZURÜCKGEGEBEN zu sagen." CR>)
       (T <RFALSE>)>
 <RTRUE>>

;"Transfer run. A single cylinder can fall into either catch or be reloaded."

<GLOBAL MS-RUN-IN-FLIGHT <>>
<GLOBAL MS-DIVERT-WEST T>
<GLOBAL MS-TRANSFER-MARKED <>>

<ROUTINE MS-GRILLE-LANDING-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Licht aus dem Saal der Stille streift durch das Transfergitter. ">
        <COND (<IN? ,MS-RUN-CYLINDER ,MS-TRANSFER-GRILLE>
               <TELL "Ein Buchenzylinder steht hinter den Stäben. ">)
              (,MS-RUN-IN-FLIGHT <TELL "Die Leiste zittert noch. Etwas ist im Lauf. ">)
              (T <TELL "Auf der gefederten Leiste liegt nichts. ">)>
        <TELL "Der Saal der Stille liegt oben; der Schacht führt ostwärts zum Jochboden." CR> <RTRUE>)>>

<ROUTINE MS-TRANSFER-GRILLE-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <TELL "Die Stäbe stehen eng genug, um den dicken Teil eines Daumens aufzuhalten. An der gegenüberliegenden Wand führt ein Schacht ostwärts zur Handkurbel." CR> <RTRUE>)
       (<VERB? OPEN MOVE PUSH>
        <TELL "Das Eisen ist an der Wand befestigt. Die Leiste fällt von der anderen Seite des Schachts." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (,MS-RUN-IN-FLIGHT <TELL "Ein leises Ticken entfernt sich von dir, die Schienen hinunter." CR>)
              (T <TELL "Du kannst dein eigenes Atmen zwischen den Stäben hören." CR>)>
        <RTRUE>)>>

<ROUTINE MS-HAND-WINCH-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Der Griff dreht eine halbe Umdrehung, bevor er die Leiste in den alten Transferlauf absenkt. Ein abgenutzter Pfeil liest GABEL UNTEN." CR> <RTRUE>)
       (<VERB? TURN SPIN MOVE>
        <COND (,MS-RUN-IN-FLIGHT
               <TELL "Der Griff bewegt sich unter deiner Hand. Eine weitere Umdrehung würde nur gegen die bewegliche Last ziehen." CR>)
              (<NOT <IN? ,MS-RUN-CYLINDER ,MS-TRANSFER-GRILLE>>
               <TELL "Eine lockere Umdrehung gibt dem Schacht nichts zum Absenken. Lege einen Zylinder in den Rückgabeschlitz, um es erneut zu versuchen." CR>)
              (T <REMOVE ,MS-RUN-CYLINDER>
                 <SETG MS-RUN-IN-FLIGHT T>
                 <ENABLE <QUEUE I-MS-TRANSFER-RUN 5>>
                 <TELL "Du lehnst dich auf den Griff. Die Leiste fällt; eine hölzerne Kante tickt über die erste Verbindung und bewegt sich hinunter zur Gabel." CR>)>
        <RTRUE>)>>

<ROUTINE MS-RELOAD-SLOT-F ()
 <COND (<AND <EQUAL? ,PRSI ,MS-RELOAD-SLOT> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,MS-RUN-CYLINDER>>
               <TELL "Das kann nicht durch den Schlitz rollen. Behalte es." CR>)
              (T <MOVE ,MS-RUN-CYLINDER ,MS-TRANSFER-GRILLE>
                 <TELL "Der Zylinder rollt knapp außer Reichweite und klopft einmal gegen die gefederte Leiste hinter dem Gitter." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE SEARCH>
        <TELL "Die Öffnung ist etwas breiter als der Transferzylinder. Sie führt westwärts und leicht abwärts zur gefederten Leiste." CR> <RTRUE>)>>

<ROUTINE MS-FORK-LANDING-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Eine Bronzegabel kippt eine Schiene nach unten und die andere nach oben. Die aktuelle Lippe zeigt ">
        <COND (,MS-DIVERT-WEST <TELL "westwärts in die gepolsterte Filztasche. ">)
              (T <TELL "ostwärts über den Drahtkorb. ">)>
        <TELL "Der Jochboden liegt oben nach Norden. Folge dem westlichen Zweig zur Filzauffangung oder dem östlichen zum Trockenenkorb." CR> <RTRUE>)>>

<ROUTINE MS-FORK-POINT-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Sein kurzer Griff ist an beiden Anschlägen poliert. Das Drehen ändert, welche Schiene ein ankommender Zylinder zuerst trifft." CR> <RTRUE>)
       (<VERB? TURN SPIN MOVE>
        <COND (,MS-DIVERT-WEST
               <SETG MS-DIVERT-WEST <>>
               <TELL "Die Bronzespitze gleitet ostwärts. Das nächste Ding im Lauf wird in den Drahtkorb fallen." CR>)
              (T <SETG MS-DIVERT-WEST T>
                 <TELL "Die Bronzespitze gleitet westwärts. Die Filztasche nimmt das nächste Ding auf." CR>)>
        <RTRUE>)
       (<VERB? LISTEN>
        <COND (,MS-RUN-IN-FLIGHT <TELL "Das Ticken kommt näher. Es hat sich noch nicht zu einer der Auffangungen abgezweigt." CR>)
              (T <TELL "Beide Schienen sind still." CR>)>
        <RTRUE>)>>

<ROUTINE I-MS-TRANSFER-RUN ()
 <COND (<NOT ,MS-RUN-IN-FLIGHT> <RFALSE>)>
 <SETG MS-RUN-IN-FLIGHT <>>
 <COND (,MS-DIVERT-WEST
        <MOVE ,MS-RUN-CYLINDER ,MS-FELT-POCKET>
        <COND (<EQUAL? ,HERE ,MS-FELT-CATCH>
               <TELL CR "Der Filz nimmt den Zylinder ohne einen Stoß auf. Der Boden der Tasche kommt herunter wie eine sich öffnende Hand." CR> <RTRUE>)
              (<EQUAL? ,HERE ,MS-FORK-LANDING>
               <TELL CR "Ein letztes Ticken folgt der westlichen Schiene. Dann sind deine eigenen Schritte das Einzige, das noch Geräusche macht." CR> <RTRUE>)>)
       (T <MOVE ,MS-RUN-CYLINDER ,MS-WIRE-BASKET>
          <COND (<EQUAL? ,HERE ,MS-DRY-BASKET>
                 <TELL CR "Klirr. Der Zylinder springt einmal im Drahtkorb und legt sich mit der breiten Seite nach unten." CR> <RTRUE>)
                (<EQUAL? ,HERE ,MS-FORK-LANDING>
                 <TELL CR "Die östliche Schiene singt einmal. Metall antwortet ihr vom Korbende." CR> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE MS-RUN-CATCH-F ()
 <COND (<AND <VERB? EXAMINE SEARCH LOOK-INSIDE>
             <EQUAL? ,PRSO ,MS-FELT-POCKET ,MS-WIRE-BASKET>>
        <COND (<IN? ,MS-RUN-CYLINDER ,PRSO>
               <TELL "Der Transferzylinder ist hier gelandet. Seine abgenutzten Ringe sind nah genug, um ihn jetzt zu nehmen." CR>)
              (T <TELL "Diese Auffangung ist leer. Die Gabel schickt eine Last jeweils nur eine Schiene hinunter." CR>)>
        <RTRUE>)>>

<ROUTINE MS-RUN-CYLINDER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MS-RUN-CYLINDER>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (<IN? ,MS-RUN-CYLINDER ,MS-TRANSFER-GRILLE>
               <TELL "Hinter den Stäben kannst du eine Naht und zwei erhabene Ringe erkennen. Es ist nicht genug Platz, eine Hand hineinzustecken." CR>)
              (,MS-TRANSFER-MARKED
               <TELL "Kreide haftet an den zwei erhabenen Ringen. Eine dritte Linie ist kürzer eingeschnitten: das Zeichen, das du auf dem Musterbett erscheinen sahst." CR>)
              (T <TELL "Zwei erhabene Ringe verlaufen rings herum, und ein Einschnitt hört halbwegs auf. Er passt zu einem Musterbett, nicht zum alten Relais." CR>)>
        <RTRUE>)
       (<VERB? SPIN TURN MOVE RUB>
        <COND (<IN? ,MS-RUN-CYLINDER ,MS-PATTERN-BED> <MS-ROLL-PATTERN>)
              (<HELD? ,MS-RUN-CYLINDER>
               <TELL "Die Ringe drehen sich in deinen Händen, ohne eine Spur zu hinterlassen. Du bräuchtest ein flaches, mit Kreide bestrichenes Bett, um zu sehen, wie weit jede Linie reicht." CR>)
              (T <TELL "Er wackelt auf einem Ring. Der Boden ist zu rau, um ein Muster aufzunehmen." CR>)>
        <RTRUE>)>>

<ROUTINE MS-PATTERN-BED-F ()
 <COND (<AND <EQUAL? ,PRSI ,MS-PATTERN-BED> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,MS-RUN-CYLINDER>
               <MOVE ,MS-RUN-CYLINDER ,MS-PATTERN-BED>
               <TELL "Die Ringe setzen sich zwischen die Führungsschienen. Etwas Kreide ist dort geblieben, wo der alte Papierhalter sie trocken gehalten hat." CR>)
              (T <TELL "Dieses Bett passt für einen Transferzylinder. Eine Aufnahmespule würde ihr Band an den Führungsschienen abschaben." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE SEARCH>
        <COND (,MS-TRANSFER-MARKED
               <TELL "Zwei gerade Kreidelinien überqueren das Bett. Die dritte hält bei einer Lücke auf, die breit genug für eine Ferse ist. Darunter hat jemand mit Bleistift SAAL DER STILLE geschrieben." CR>)
              (T <TELL "Die Führungsschienen halten einen Transferzylinder ruhig genug zum Rollen. Leerer Kreidestaub liegt unter dem Papierhalter." CR>)>
        <RTRUE>)>>

<ROUTINE MS-ROLL-PATTERN ()
 <COND (,MS-TRANSFER-MARKED
        <TELL "Dasselbe kurze dritte Zeichen erscheint. Die Lücke ist absichtlich, kein ausgelassener Strich." CR>)
       (T <SETG MS-TRANSFER-MARKED T> <SCORE-UPD 5>
          <TELL "Die ersten zwei Ringe ziehen volle Linien. Wo du das dritte erwartest, bricht die Kreide vor einer Lücke, die breit genug für eine Ferse ist. Unter den Führungsschienen, mit Bleistift: SAAL DER STILLE. Jemand hat im Muster einen Platz für eine Person zum Treten gemacht." CR>)>
 <RTRUE>>
