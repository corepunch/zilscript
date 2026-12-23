;"Story actions."

<SYNTAX TELL OBJECT (FIND ACTORBIT) (IN-ROOM) FROM OBJECT = V-TELL>
<SYNTAX TILT OBJECT = V-TILT-LENS>
<SYNONYM TILT ADJUST ANGLE KIPPE KIPP NEIGE NEIG>
<SYNTAX TILT OBJECT TO OBJECT = V-TILT-TOWARD>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX SIT ON OBJECT = V-MUSEUM-SIT>
<SYNTAX PRESS OBJECT = V-PUSH>
<SYNTAX PLAY OBJECT = V-MUSEUM-PLAY>
<SYNTAX PLAY AB OBJECT = V-MUSEUM-PLAY>
<SYNONYM PLAY SPIELE SPIEL>
<SYNTAX SHOW OBJECT (HELD HAVE) TO OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX SHOW OBJECT (FIND ACTORBIT) (IN-ROOM) OBJECT (HELD HAVE) = V-MS-ZEIGEN>
<ROUTINE V-MS-ZEIGEN () <PERFORM ,V?SHOW ,PRSI ,PRSO> <RTRUE>>
<SYNTAX LISTEN = V-MUSEUM-LISTEN>
<SYNTAX HINT = V-HINTS>
<SYNONYM HINT HINTS HELP TIPP HILFE HINWEIS>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION ACTION INFERENCE)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 4>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (<EQUAL? ,HINT-LEVEL 3> <TELL .ACTION CR>)
          (T <TELL .INFERENCE CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
 <COND (<AND <NOT ,MS-RETURN-DONE> <HERE? MS-REGISTER-LANDING MS-LEAD-LOCKER MS-CIRCUIT-BAY MS-TONE-FOLD>>
        <COND (,MS-RETURN-LOOP <TELL "Der Prüfkontakt steht hoch. Im Tonfalz südlich des Kabelschranks wartet die Prüfglocke auf einen Schlag." CR>)
              (<HELD? ,MS-PRACTICE-LEAD> <TELL "In der Kreisbucht östlich des Kabelschranks liegt die Rücklaufbuchse. Sie hat dieselbe Rundung wie ein Ende des Prüfkabels." CR>)
              (<IN? ,MS-PRACTICE-LEAD ,MS-LEAD-LOCKER> <TELL "Am Prüfkreis lässt sich eine Antwort erproben, ohne etwas zu senden. Das Prüfkabel liegt im Kabelschrank südlich des Registervorplatzes. Nach unten geht es zum Empfang." CR>)
              (T <TELL "Der Prüfkreis braucht das lose Prüfkabel. Die Signalkabine unten beim Empfang funktioniert auch ohne den Test." CR>)>)
       (<NOT ,LENS-READ>
        <SHOW-HINT 1
         "Bei der unzustellbaren Post fällt etwas nur in einem bestimmten Winkel ins Licht."
         "Zwischen den Vitrinen östlich vom Empfang steht eine Prüflupe. Ihr Gelenk lässt sie schräg zum Deckenlicht stehen."
         "Die Spuren sind im Glas. Wenn das Licht gerade hindurchfällt, verschwinden sie."
         "Die Messingfassung der Prüflupe gibt nach. Im schrägen Licht heben sich die Ritzungen vom Glas ab.">)
       (<NOT <IN? ,MESSAGE-SPOOL ,READING-BASIN>>
        <SHOW-HINT 2
         "Die Holzspule hat eine private Adresse. Hör sie dir an."
         "In der Signalkabine kannst du die Spule in der Abspielmulde hören."
         "Durch die Mitte der Spule führt ein kleines Loch."
         "Der Stift in der Abspielmulde passt genau durch das Loch in der Holzspule.">)
       (<NOT ,SIGNAL-HEARD>
        <SHOW-HINT 3
         "Auf dem Band wartet eine Stimme."
         "Die Abhörtaste neben der Mulde steuert die Wiedergabe."
         "Nur eine Taste leuchtet. Die beiden Sendetasten sind noch dunkel."
         "Die beleuchtete Abhörtaste spielt die Aufnahme in der Kabine ab. Die beiden Sendetasten bleiben bis dahin dunkel.">)
       (<ROUTE-ARMED?>
        <SHOW-HINT 4
         "Zwei Sendetasten leuchten. Bei beiden bleibt die Stimme in der Kabine."
         "Die Antworttaste sendet eine Nachricht an eine Person. Die Gedenktaste teilt die Stille mit dem Saal."
         "Sie hat eine private Anschrift hinterlassen. Für wen war die Nachricht bestimmt?"
         "Die Antworttaste sendet eine Antwort an das private Register. Die Gedenktaste wahrt die Stille im Saal.">)
       (T <TELL "Für heute hat dir das Museum alles erzählt, was es erzählen kann." CR>)>>

<GLOBAL LENS-READ <>>
<GLOBAL SIGNAL-HEARD <>>
<GLOBAL MS-AUDITION-CREDIT <>>
<GLOBAL MS-BENCH-PENDING <>>
<GLOBAL MS-BENCH-STAYED <>>
<GLOBAL MUSEUM-END 0>
<GLOBAL MS-MIRA-BENCH <>>

<ROUTINE V-SHOW ()
 <TELL "Hier ist niemand, dem du das zeigen kannst." CR>>

<ROUTINE MUSEUM-PLAQUE-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "Auf der Tafel steht in erhabenen Buchstaben die einzige Regel des Museums: HIER WURDE NIE ETWAS GESENDET. LASST ES BITTE RUHEN. Darunter klebt ein Zettel in der Handschrift des Hausmeisters: »Die Holzspule bei der unzustellbaren Post ist als leer eingetragen. Aber jemand hat sie vierzig Jahre lang jeden Tag in die Hand genommen. Bitte sieh nach, bevor wir das Relais abschalten.«" CR>)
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
  <TELL "In jeder Vitrine liegt eine ungesendete Nachricht mit einer kleinen Karte. Eine Wachswalze: eine zweimal aufgenommene Entschuldigung. Ein Telefonband: ein nie abgespielter Heiratsantrag. In Bodennähe ein Dutzend Aufnahmen, die alle mit »Schon gut« beginnen. Eine Vitrine ist leer. Auf ihrer Karte steht nur LEER. Von dort stammt die Holzspule." CR>)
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
        (T <TELL "Wenn du gerade durch die Lupe schaust, erscheint die Karte der leeren Vitrine groß und deutlich. Bei der Spule steht nur LEER. Die Messingfassung sitzt auf einem beweglichen Gelenk. Auf der Glaskante liegen matte Kratzer im Schatten der Deckenleuchte." CR>)>)
       (<AND <VERB? TILT-LENS MOVE PUSH PULL SPIN> ,LENS-READ>
  <TELL "Die Lupe ist schon zum Licht geneigt. Die eingeritzte Anweisung leuchtet deutlich: Drei Kerben am Holzrand bedeuten NUR ZURÜCKSENDEN." CR>)
       (<VERB? TILT-LENS MOVE PUSH PULL SPIN>
        <SETG LENS-READ T> <SCORE-UPD 3>
        <TELL "Du kippst die Lupe zur Deckenleuchte. Vorher unsichtbare Kratzer im Glas fangen das Licht ein. Eine alte Anweisung der Relaiswarte: Drei Kerben am Holzrand bedeuten NUR ZURÜCKSENDEN. Keine öffentliche Weiterleitung. Jemand hat das Wort »Holzrand« unterstrichen." CR>)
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
       (<AND <VERB? TAKE> <NOT <FSET? ,MESSAGE-SPOOL ,TOUCHBIT>> <NOT <HELD? ,MESSAGE-SPOOL>>>
        <COND (<EQUAL? <ITAKE> T> <TELL "Du nimmst die Holzspule. Dein Daumen streift drei gleichmäßige Kerben am Rand. Durch das Loch in der Mitte passt ein schmaler Stift." CR>)> <RTRUE>)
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

<ROUTINE I-MS-BENCH-SETTLES ()
 <DISABLE <INT I-MS-BENCH-SETTLES>>
 <SETG MS-BENCH-PENDING <>>
 <COND (<OR ,MS-BENCH-STAYED <NOT <EQUAL? ,HERE ,QUIET-HALL>>> <RFALSE>)>
 <SETG MS-BENCH-STAYED T> <SCORE-UPD 5>
 <TELL CR "Unter dem Museum fährt ein Zug vorbei. Ein loses Brett klopft zweimal gegen deine Handfläche. Die andere Mulde klopft zurück. Diesmal bleibst du sitzen, bis der ganze Zug vorbei ist." CR> <RTRUE>>

<ROUTINE MS-LISTEN-AGAIN ()
 <COND (,MS-BENCH-STAYED
        <TELL "Die beiden Mulden sitzen im selben Brett. Tippst du auf die eine, summt die andere mit." CR> <RTRUE>)
       (,MS-BENCH-PENDING
        <TELL "Unter dem Boden kommt etwas näher. Du hältst die Hände still." CR> <RTRUE>)
       (T <RFALSE>)>>

<ROUTINE HALL-BENCH-F ()
 <COND (<AND <VERB? LISTEN> <MS-LISTEN-AGAIN>> <RTRUE>)
       (<VERB? EXAMINE>
  <TELL "Eine schlichte Holzbank. In der Sitzfläche sind zwei flache Mulden dicht beieinander. Hier haben wohl Menschen zu zweit gesessen, Schulter an Schulter, ohne zu sprechen." CR>)
       (<VERB? RUB>
  <TELL "Das Holz ist glatt und noch ein wenig warm. Jemand könnte eben erst aufgestanden sein." CR>)
       (<VERB? LISTEN>
  <TELL "Du bleibst neben der Bank stehen und lauschst. Es ist so still, dass du deinen Herzschlag hörst, darunter ganz leise das Summen aus der Signalkabine." CR>)
       (<VERB? CLIMB-ON CLIMB-FOO MUSEUM-SIT>
  <TELL "Du setzt dich in eine der beiden Mulden. Die andere bleibt neben dir leer. Die Stille legt sich über beide. ">
        <COND (,MS-MIRA-BENCH
               <COND (<NOT <OR ,MS-BENCH-STAYED ,MS-BENCH-PENDING>>
                      <SETG MS-BENCH-PENDING T>
                      <ENABLE <QUEUE I-MS-BENCH-SETTLES 3>>)>
               <TELL "Du legst die Hände flach aufs Holz, wie Mira es beschrieben hat. Erst da merkst du, dass du gerade aufstehen wolltest. Du bleibst ein wenig länger sitzen." CR>)
              (,MS-AUDITION-CREDIT
               <TELL "Hier läuft kein Band. Trotzdem zählst du in Gedanken bis sechzig." CR>)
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
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,READING-BASIN>
             <NOT <EQUAL? ,PRSO ,MESSAGE-SPOOL>>>
        <TELL "Auf die Spindel passt nur eine Spule. Du hältst das Prüfkabel vom Tonkopf fern." CR> <RTRUE>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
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
               <TELL "Eine Frauenstimme sagt: »Ich bin da.« Nach einer langen Stille läuft das Band aus. Die Zielanzeige blinkt. ÖFFENTLICH ODER PRIVAT? Das erkennst du noch nicht. Die Relaiswarte müssen ihre Spulen irgendwie gekennzeichnet haben. Kipp die Prüflupe bei der unzustellbaren Post zum Licht. Vielleicht zeigt sie mehr." CR>)
              (,SIGNAL-HEARD
               <TELL "Die Frau sagt: »Ich bin da.« Diesmal hörst du, wie viel in der Minute steckt, die auf ihre Worte folgt." CR>)
              (T <SETG SIGNAL-HEARD T>
                 <COND (<NOT ,MS-AUDITION-CREDIT> <SETG MS-AUDITION-CREDIT T> <SCORE-UPD 5>)>
                 <TELL "Eine Frauenstimme sagt: »Ich bin da.« Eine ganze Minute lang hörst du nur ihren langsamen, gleichmäßigen Atem, als warte sie auf eine Antwort. Die Zielanzeige ordnet die drei Kerben einem Eintrag im privaten Rücksenderegister zu. Die Frau sprach zu einer Person, die wohl auf sie gewartet hatte. Unter der Mulde leuchten beide Sendetasten auf. Mit der einen kannst du privat antworten, ohne zu wissen, ob noch jemand wartet. Mit der anderen lässt du den Saal an der Stille teilhaben. Die Stimme bleibt in der Kabine." CR>)>)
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
       (<NOT <IN? ,MESSAGE-SPOOL ,READING-BASIN>>
        <TELL "Die Tasten bleiben dunkel. In der leeren Abspielmulde dreht sich die Spindel ohne Band." CR>)
       (<NOT ,LENS-READ>
        <TELL "Die Tasten bleiben dunkel. Die Anzeige blinkt. ÖFFENTLICH ODER PRIVAT? Drei Kerben am Spulenrand fangen das Licht ein wie die Kratzer auf der Prüflupe." CR>)
       (T <TELL "Die Tasten bleiben dunkel. Du kennst jetzt die Bedeutung der drei Kerben. Das Register liest sie erst beim Abspielen der Aufnahme. Die Abhörtaste leuchtet." CR>)>
 <RFALSE>>

<ROUTINE RETURN-KEY-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "Eine kleine Taste mit der Aufschrift ANTWORT. Ein Druck sendet eine neue Nachricht über das private Register zurück an den ursprünglichen Absender. Die Frauenstimme bleibt in der Kabine und der öffentliche Kanal bleibt stumm. Vielleicht erreicht die Antwort jemanden, der lange gewartet hat. Ob diese Person noch eine Antwort will, kannst du nicht wissen.">
  <COND (<ROUTE-ARMED?> <TELL " Sie leuchtet jetzt schwach." CR>) (T <TELL " Sie ist dunkel." CR>)>)
       (<VERB? PUSH>
        <COND (<ROUTING-READY>
          <SETG MUSEUM-END 1> <SCORE-UPD 12>
          <MS-DISTRICT-CODA>
          <TELL "Du tippst »Niemand musste warten« ins Rücksenderegister und drückst die Taste. Die Anzeige lässt sich unerträglich lange Zeit. Dann erscheint EMPFANGEN und darunter eine Zeile, die jemand mit der Hand getippt haben muss: ICH HABE DAS LICHT TROTZDEM ANGELASSEN." CR CR "ENDE – PRIVATE ANTWORT" CR>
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
          <TELL "Du drückst die Taste und sendest die Minute ohne die Stimme. Unter der Kuppel geben alle Lautsprecher Stille wieder. Du erwartest Beschwerden darüber, was schiefgelaufen ist. Stattdessen sendet die Nachtzentrale eine kurze Nachricht: »Bitte noch nicht zurücksetzen. Jemand hört noch zu.«" CR CR "ENDE – EINE MINUTE FÜR DIE LEBENDEN" CR>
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
 <TELL "Im Morgengrauen schließt das Museum für immer. Der Hausmeister sorgt sich um eine Holzspule bei der unzustellbaren Post. In der Signalkabine liegt die Entscheidung bei dir." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punkte: " N ,SCORE " von " N ,SCORE-MAX " in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 10> 1>> "." CR>
    ,SCORE>

<ROUTINE V-TILT-TOWARD ()
 <COND (<EQUAL? ,PRSI ,MS-CEILING-LIGHT> <PERFORM ,V?TILT-LENS ,PRSO> <RTRUE>)
       (T <TELL "Die Deckenleuchte wirft das einzige Licht auf das Glas." CR>)>>

<ROUTINE V-TILT-LENS ()
 <TELL "Das lässt sich nicht kippen. Die Prüflupe sitzt in einer beweglichen Fassung." CR>>

<ROUTINE V-MUSEUM-SIT ()
 <TELL "Dort ist kein Platz zum Sitzen. Im Saal der Stille steht eine Bank." CR>>

<ROUTINE V-MUSEUM-PLAY ()
 <TELL "Das ist keine Aufnahme, die du abspielen kannst. In der Signalkabine ist eine Mulde für Spulen." CR>>

<ROUTINE V-MUSEUM-LISTEN ()
 <COND (<EQUAL? ,HERE ,ADMISSIONS> <PERFORM ,V?LISTEN ,LOBBY>)
       (<EQUAL? ,HERE ,DEAD-LETTERS> <PERFORM ,V?LISTEN ,GALLERY>)
       (<EQUAL? ,HERE ,QUIET-HALL>
        <COND (<NOT <MS-LISTEN-AGAIN>> <PERFORM ,V?LISTEN ,QUIET-ROOM>)>)
       (<NOT <EQUAL? ,HERE ,SIGNAL-BOOTH>> <MS-DISTRICT-LISTEN>)
       (T <PERFORM ,V?LISTEN ,READING-BASIN>)>
 <RTRUE>>

;"Museum districts."

;"Native Zork actions for the additional districts. All world declarations live in dungeon.zil."
<SYNTAX FIT OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX FIT OBJECT (HELD HAVE) ON OBJECT = V-PUT-ON PRE-PUT>

<GLOBAL MS-DOME-DONE <>>

<GLOBAL MS-RETURN-DONE <>>

<GLOBAL MS-RETURN-LOOP <>>

<ROUTINE MS-DISTRICT-CODA ()
 <COND (,MS-BENCH-STAYED
        <TELL "Du legst die freie Hand flach aufs Pult. Durch das Holz dringt dasselbe leise Klopfen." CR>)>
 <COND (<OR ,MS-RETURN-DONE ,MS-DOME-DONE>
        <TELL "In der Kabine wirken die Lücken zwischen den Tönen nicht mehr ganz so leer." CR>
        <COND (,MS-RETURN-DONE <TELL "Du weißt jetzt, wie eine Antwort anders sein kann, ohne das Erste auszulöschen." CR>)>
        <COND (,MS-DOME-DONE <TELL "Das Intervall wird gemessen, ohne jemandes Stille durch die Stadt zu senden." CR>)>)>>

<ROUTINE MS-RACK-WEIGHT-F ()
 <COND (<VERB? EXAMINE TAKE PULL MOVE>
        <TELL "Das Gewicht sitzt fest an einer Schiene. Früher hielt es die Adressbücher geschlossen. Auf der Rückseite steht: Prüfkreis ohne Adressen im Kabelschrank im Süden." CR>)>>

<ROUTINE MS-CABLE-CABINET-F ()
 <COND (<VERB? EXAMINE SEARCH OPEN LOOK-INSIDE>
        <TELL "Die Schranktüren stehen offen.">
        <COND (<IN? ,MS-PRACTICE-LEAD ,HERE> <TELL " In der Vertiefung liegt das Prüfkabel.">)>
        <TELL " Eine Zeichnung verbindet die Rücklaufbuchse im Osten mit der Prüfglocke im Süden." CR>)>>

<ROUTINE MS-REGISTER-RACK-F ()
 <COND (<VERB? EXAMINE> <TELL "Adressbücher wurden hier im Registergestell flach aufbewahrt, damit eine eingerollte Kante keinen Namen preisgibt." CR>)
       (<VERB? SEARCH> <TELL "Ein Trennblatt trägt die Aufschrift EINLEGEN IST KEINE ERLAUBNIS. Darunter befinden sich Schalen zum Erlernen der Geräte, ohne ein echtes Ziel zu berühren." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-REGISTER-RACK>> <TELL "Du lässt das Registraturgestell an seinem Platz. Adressbücher wurden hier flach aufbewahrt, damit eine eingerollte Kante keinen Namen preisgibt." CR>)>>

<ROUTINE MS-LEAD-LOCKER-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,MS-PRACTICE-LEAD ,HERE> <TELL "Ein Prüfkabel liegt in einer flachen Vertiefung. Seine Schutzhülle wurde mit einem Papieretikett repariert.">)
              (T <TELL "Die Vertiefung ist leer bis auf den Umriss zweier Steckverbinder.">)>
        <TELL " Vom Kabelschrank geht es nach Norden zum Registervorplatz, nach Osten zur Kreisbucht und nach Süden zum Tonfalz." CR>)>>

<ROUTINE MS-PRACTICE-LEAD-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Prüfkabel hat ein flaches und ein rundes Ende; das runde gehört zur Prüfschaltung. Du könntest es mitnehmen, ohne einen Datensatz preiszugeben." CR>)
       (<VERB? RUB> <TELL "Die Reparatur ist an der Naht warm. Das flache Ende ist zu breit, um aus Versehen in die öffentliche Fassung gedrückt zu werden." CR>)
       (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,MS-LEAD-LOCKER> <FSET ,MS-PRACTICE-LEAD ,NDESCBIT>)
              (T <FCLEAR ,MS-PRACTICE-LEAD ,NDESCBIT>)>
        <RFALSE>)>>

<ROUTINE MS-RETURN-SOCKET-F ()
 <COND (<VERB? EXAMINE> <TELL "Zwei Federkontakte sitzen in unterschiedlichen Tiefen. Das Etikett sagt, das Prüfkabel einzusetzen, keine Aufnahme." CR>)
       (<AND <VERB? PUT> <EQUAL? ,PRSI ,MS-RETURN-SOCKET>>
        <COND (<NOT <EQUAL? ,PRSO ,MS-PRACTICE-LEAD>> <TELL "Die Rücklaufbuchse nimmt das Prüfkabel auf, keine Aufnahme oder einen anderen persönlichen Gegenstand." CR>)
              (,MS-RETURN-LOOP <TELL "Das runde Ende passt. Ein kleiner Prüfkontakt schnellt hoch. Du ziehst das Prüfkabel wieder ab. Die Schleife bleibt geschlossen. Aus dem Tonfalz südlich des Kabelschranks antwortet ein leises Klingen." CR>)
              (T <SETG MS-RETURN-LOOP T> <TELL "Das runde Ende passt. Ein kleiner Prüfkontakt schnellt hoch. Du ziehst das Prüfkabel wieder ab. Die Schleife bleibt geschlossen. Aus dem Tonfalz südlich des Kabelschranks antwortet ein leises Klingen." CR>)>)
       (<VERB? LISTEN> <TELL "Du hörst einen Mitnehmer, der einen Kontakt schließt und den anderen offen lässt. Mit dem eingesteckten Stecker sendet der andere Kontakt einen Prüfton an sich selbst zurück." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-RETURN-SOCKET>> <TELL "Du lässt die Rücklaufbuchse an ihrem Platz. Zwei Federkontakte sitzen in unterschiedlichen Tiefen. Das Etikett sagt, das Prüfkabel einzusetzen, keine Aufnahme." CR>)>>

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

<ROUTINE MS-ISOLATION-STUD-F ()
 <COND (<VERB? EXAMINE> <COND (,MS-DOME-DONE <TELL "Ein blasser Kreis verzeichnet ein bewiesenes Intervall. Die Stadt hat keinen Test gehört." CR>) (T <TELL "Er markiert ein Intervall, ohne es zu senden. Der Knopf ist dunkel." CR>)>)
       (<VERB? PUSH>
        <COND (,MS-DOME-DONE <TELL "Ein blasser Kreis verzeichnet ein bewiesenes Intervall. Die Stadt hat keinen Test gehört." CR>)
              (T <SETG MS-DOME-DONE T> <SCORE-UPD 5> <TELL "Ein weißer Kreis weitet sich aus und zieht sich zusammen, ohne gehört zu werden. Niemand in der Stadt musste geweckt werden, um zu beweisen, dass diese Schaltung funktioniert." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-ISOLATION-STUD>> <TELL "Du lässt den Isolierknopf an seinem Platz. Er markiert ein Intervall, ohne es zu senden. Der Knopf ist dunkel." CR>)>>

<ROUTINE MS-TEST-SCORECARD-F ()
 <COND (<VERB? EXAMINE> <TELL "Die geprägte Linie nahe dem unteren Rand lässt Raum, einen stillen Test zu verzeichnen, nicht seinen Inhalt." CR>)
       (<VERB? LOOK-UNDER> <TELL "Auf der Rückseite hat jemand die Worte BESTANDEN oder NICHT BESTANDEN weggerieben, aber das Datum gelassen. Die Nacht, in der das geschah, zählte." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-TEST-SCORECARD>> <TELL "Du lässt die Testkarte an ihrem Platz. Die geprägte Linie nahe dem unteren Rand lässt Raum, einen stillen Test zu verzeichnen, nicht seinen Inhalt." CR>)>>

<ROUTINE MS-WORK-APRON-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Verschleiß vorne hat die Form einer Werkbank, die nicht mehr im Raum steht." CR>)
       (<VERB? RUB> <TELL "Du spürst eine raue Naht an der Ecke. Die Schürze hält einen kleinen Gegenstand selbst dann, wenn der Träger sie umstülpt." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-WORK-APRON>> <TELL "Du lässt die Arbeitsschürze an ihrem Platz. Der Verschleiß vorne hat die Form einer Werkbank, die nicht mehr im Raum steht." CR>)>>

<ROUTINE MS-PAINTED-BASELINE-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Farbe endet dort, wo sie einen kleinen Pflock für eine Flagge getroffen hätte." CR>)
       (<VERB? RUB> <TELL "Ein Daumen, der die ganze Länge entlangfährt, kommt sauber zurück. Sie wurde hinterlassen, um einen Platz zu markieren, nicht um jemanden dorthin zu rufen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,MS-PAINTED-BASELINE>> <TELL "Du lässt die Markierungslinie an ihrem Platz. Die Farbe endet dort, wo sie einen kleinen Pflock für eine Flagge getroffen hätte." CR>)>>

<ROUTINE MS-DISTRICT-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,QUIET-HALL>
        <CHOICE "museum.annex.entry.3" "Prüfgalerie erkunden" "norden" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,DEAD-LETTERS>
        <CHOICE "museum.annex.entry.2" "Zugangspfad erkunden" "osten" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,ADMISSIONS>
        <CHOICE "museum.annex.entry.1" "Registervorplatz erkunden" "oben" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-REGISTER-LANDING>
        <CHOICE "museum.annex.1.1.inspect" "Registraturgestell untersuchen" "untersuche Registraturgestell" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.1.try" "Registraturgestell durchsuchen" "durchsuche Registraturgestell" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.1.south" "Nach Süden zum Kabelschrank" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.1.down" "Nach unten zur Kassenhalle" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-LEAD-LOCKER>
        <COND (<OR <HELD? ,MS-PRACTICE-LEAD> <IN? ,MS-PRACTICE-LEAD ,HERE>> <CHOICE "museum.annex.1.6.inspect" "Prüfkabel untersuchen" "untersuche Prüfkabel" ,CHOICE-INVESTIGATE 76> <CHOICE "museum.annex.1.6.try" "Prüfkabel abreiben" "reibe Prüfkabel" ,CHOICE-INTERACT 73> <COND (<IN? ,MS-PRACTICE-LEAD ,HERE> <CHOICE "museum.annex.1.6.take" "Prüfkabel mitnehmen" "nimm Prüfkabel" ,CHOICE-PROGRESS 96>)>)>
        <CHOICE "museum.annex.1.6.north" "Nach Norden zum Registervorplatz" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.6.east" "Nach Osten zur Kreisbucht" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.6.south" "Nach Süden zum Tonfalz" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CIRCUIT-BAY>
        <CHOICE "museum.annex.1.7.inspect" "Rücklaufbuchse untersuchen" "untersuche Rücklaufbuchse" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.7.try" "Rücklaufbuchse abhören" "höre Rücklaufbuchse" ,CHOICE-INTERACT 73>
        <COND (<AND <HELD? ,MS-PRACTICE-LEAD> <NOT ,MS-RETURN-LOOP>> <CHOICE "museum.annex.1.7.return-loop" "Prüfkabel in Rücklaufbuchse stecken" "stecke Prüfkabel in Rücklaufbuchse" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.1.7.west" "Nach Westen zum Kabelschrank" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.7.south" "Nach Süden zum Sachbearbeiterbalkon" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TONE-FOLD>
        <CHOICE "museum.annex.1.10.inspect" "Prüfglocke untersuchen" "untersuche Prüfglocke" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.10.try" "Prüfglocke abhören" "höre Prüfglocke" ,CHOICE-INTERACT 73>
        <COND (<AND ,MS-RETURN-LOOP <NOT ,MS-RETURN-DONE>> <CHOICE "museum.annex.1.10.return-done" "An Prüfglocke klopfen" "klopfe Prüfglocke" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.1.10.north" "Nach Norden zum Kabelschrank" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.10.east" "Nach Osten zum Sachbearbeiterbalkon" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-CLERKS-BALCONY>
        <CHOICE "museum.annex.1.11.inspect" "Leerabdrucker untersuchen" "untersuche Leerabdrucker" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.1.11.try" "Leerabdrucker durchsuchen" "durchsuche Leerabdrucker" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.1.11.north" "Nach Norden zur Kreisbucht" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.1.11.west" "Nach Westen zum Tonfalz" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-RETURN-DONE <CHOICE "museum.annex.1.11.up" "Nach oben zur Grauen Treppe" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-ACCESSION-WALK>
        <CHOICE "museum.annex.2.1.inspect" "Versandumschlag untersuchen" "untersuche Versandumschlag" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.2.1.try" "Versandumschlag lesen" "lies Versandumschlag" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.2.1.north" "Nach Norden zum Annahmetisch" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.2.1.west" "Nach Westen zur Unzustellbaren Post" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-TEST-GALLERY>
        <CHOICE "museum.annex.3.9.inspect" "Trenntaste untersuchen" "untersuche Trenntaste" ,CHOICE-INVESTIGATE 76>
        <COND (<NOT ,MS-DOME-DONE> <CHOICE "museum.annex.3.9.dome-done" "Trenntaste drücken" "drücke Trenntaste" ,CHOICE-PROGRESS 94>)>
        <CHOICE "museum.annex.3.9.south" "Nach Süden zum Saal der Stille" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "museum.annex.3.9.east" "Nach Osten zum Fernpodest" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MS-FAR-DAIS>
        <CHOICE "museum.annex.3.11.inspect" "Prüfbogen untersuchen" "untersuche Prüfbogen" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.3.11.try" "Prüfbogen umdrehen" "drehe Prüfbogen um" ,CHOICE-INTERACT 73>
        <CHOICE "museum.annex.3.11.west" "Nach Westen zur Prüfgalerie" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,MS-DOME-DONE <CHOICE "museum.annex.3.11.up" "Nach oben zum Himmelshof" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-GREY-STAIRS>
        <CHOICE "museum.annex.4.11.inspect" "Arbeitsschürze untersuchen" "untersuche Arbeitsschürze" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.4.11.try" "Arbeitsschürze abreiben" "reibe Arbeitsschürze" ,CHOICE-INTERACT 73>
        <COND (,MS-RETURN-DONE <CHOICE "museum.annex.4.11.down" "Nach unten zum Sachbearbeiterbalkon" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,MS-SKY-COURT>
        <CHOICE "museum.annex.6.11.inspect" "Markierungslinie untersuchen" "untersuche Markierungslinie" ,CHOICE-INVESTIGATE 76>
        <CHOICE "museum.annex.6.11.try" "Markierungslinie abreiben" "reibe Markierungslinie" ,CHOICE-INTERACT 73>
        <COND (,MS-DOME-DONE <CHOICE "museum.annex.6.11.down" "Nach unten zum Fernpodest" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)>>

<ROUTINE MS-DISTRICT-LISTEN ()
 <COND
       (<EQUAL? ,HERE ,MS-CIRCUIT-BAY> <PERFORM ,V?LISTEN ,MS-RETURN-SOCKET>)
       (<EQUAL? ,HERE ,MS-TONE-FOLD> <PERFORM ,V?LISTEN ,MS-VERIFICATION-BELL>)
       (T <TELL "Hier ist nichts auf dem öffentlichen Kanal. Du hörst nur den Raum, in dem du bist." CR>)>>

;"Reader actions."

<ROUTINE SUGGEST-ACTIONS ()
 <COND (<EQUAL? ,HERE ,MS-RECEIVING-TABLE>
        <CHOICE "museum.mira" "Mira bei der Arbeit zusehen" "untersuche Mira" ,CHOICE-INVESTIGATE 78>
        <COND (<HELD? ,MESSAGE-SPOOL>
               <CHOICE "museum.mira.fold" "Mira die gefaltete Bandspitze zeigen" "zeige Mira die Holzspule" ,CHOICE-INTERACT 89>)>)
       (<AND <EQUAL? ,HERE ,QUIET-HALL> ,MS-BENCH-PENDING>
        <CHOICE "museum.bench.listen" "Die Hände stillhalten und lauschen" "höre die Bank" ,CHOICE-INTERACT 97>)>
 <MS-DISTRICT-CHOICES>
 <COND (<IN? ,MESSAGE-SPOOL ,HERE>
  <CHOICE "museum.take-spool" "Die markierte Spule nehmen" "nimm holzspule" ,CHOICE-PROGRESS 95>)>
 <COND (<OR <IN? ,MESSAGE-SPOOL ,HERE> <IN? ,MESSAGE-SPOOL ,WINNER> <AND <EQUAL? ,HERE ,SIGNAL-BOOTH> <IN? ,MESSAGE-SPOOL ,READING-BASIN>>>
  <CHOICE "museum.spool" "Den Rand der Spule genau ansehen" "untersuche holzspule" ,CHOICE-INVESTIGATE 75>)>
 <COND (<EQUAL? ,HERE ,ADMISSIONS>
  <CHOICE "museum.plaque" "Lesen, was der Hausmeister auf der Tafel hinterließ" "lies messingtafel" ,CHOICE-INVESTIGATE 95>
  <CHOICE "museum.letters" "Zur unzustellbaren Post gehen" "osten" ,CHOICE-PROGRESS 90>
  <CHOICE-DETAILS "group" "move">
  <CHOICE "museum.quiet" "In den Saal der Stille treten" "westen" ,CHOICE-INVESTIGATE 80>
  <CHOICE-DETAILS "group" "move">
  <CHOICE "museum.booth" "Zur Signalkabine gehen" "norden" ,CHOICE-PROGRESS 85>
  <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,DEAD-LETTERS>
   <CHOICE "museum.glass" "Aufs Glas klopfen und lauschen" "klopfe vitrinen" ,CHOICE-INVESTIGATE 65>
   <CHOICE "museum.lens" "Durch die Prüflupe schauen" "untersuche prüflupe" ,CHOICE-INVESTIGATE 90>
   <COND (<NOT ,LENS-READ>
    <CHOICE "museum.turn-lens" "Die Messinglupe zum Licht kippen" "kippe prüflupe" ,CHOICE-PROGRESS 100>)>
   <CHOICE "museum.letters-back" "Zum Empfang zurückgehen" "westen" ,CHOICE-RETURN 60>
   <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,QUIET-HALL>
   <CHOICE "museum.bench" "Die Spuren auf der Bank ansehen" "untersuche holzbank" ,CHOICE-INVESTIGATE 80>
   <CHOICE "museum.sit" "Setzen und die Stille hören" "sitze auf holzbank" ,CHOICE-INVESTIGATE 70>
   <CHOICE "museum.diagram" "Nachsehen, wohin die alten Leitungen führen" "lies schaltplan" ,CHOICE-INVESTIGATE 95>
   <CHOICE "museum.quiet-back" "Zum Empfang zurückgehen" "osten" ,CHOICE-RETURN 60>
   <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,SIGNAL-BOOTH>
   <CHOICE "museum.basin" "Die Abspielmulde untersuchen" "untersuche abspielmulde" ,CHOICE-INVESTIGATE 80>
   <CHOICE "museum.check-return" "Herausfinden, wer eine Antwort erhält" "untersuche antworttaste" ,CHOICE-INVESTIGATE 82>
   <CHOICE "museum.check-memorial" "Herausfinden, was der Gedenkkanal sendet" "untersuche gedenktaste" ,CHOICE-INVESTIGATE 81>
   <COND (<IN? ,MESSAGE-SPOOL ,WINNER>
     <CHOICE "museum.load" "Die Spule in die Abspielmulde legen" "stecke holzspule in abspielmulde" ,CHOICE-PROGRESS 100>)
    (<IN? ,MESSAGE-SPOOL ,READING-BASIN>
     <CHOICE "museum.audition" "Die Spule hier in der Kabine hören" "drücke abhörtaste" ,CHOICE-PROGRESS 99>
     <CHOICE "museum.recover" "Die Spule aus der Mulde nehmen" "nimm holzspule" ,CHOICE-INVESTIGATE 64>)>
   <COND (<ROUTE-ARMED?>
    <CHOICE "museum.reply" "Eine private Empfangsbestätigung senden" "drücke antworttaste" ,CHOICE-PROGRESS 100>
    <CHOICE "museum.memorial" "Die aufgenommene Schweigeminute teilen" "drücke gedenktaste" ,CHOICE-PROGRESS 99>)>
   <CHOICE "museum.booth-back" "Zum Empfang zurückgehen" "süden" ,CHOICE-RETURN 60>
   <CHOICE-DETAILS "group" "move">)>>

;"Loan return."

<ROUTINE MS-MIRA-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Mira fährt mit dem Daumennagel am Klebeband entlang, bis es sich kringelt. Sie kann die Ausleihe oder den Zettel erklären, ohne das Band loszulassen." CR>
        <COND (<AND <HELD? ,MESSAGE-SPOOL> <NOT ,MS-MIRA-BENCH>>
               <TELL "Der Schaber bleibt einen Moment stehen, als sie die Holzspule in deiner Hand sieht. Dann geht er weiter." CR>)>)
       (<AND <VERB? SHOW> <EQUAL? ,PRSI ,MS-MIRA>>
        <COND (<NOT <EQUAL? ,PRSO ,MESSAGE-SPOOL>>
               <TELL "Mira hält einen Finger auf dem Klebeband. »Wenn es nicht die letzte Spule ist, leg es zurück, wo es hingehört. Ich versuche, einen Tisch leer zu räumen, bevor sie ihn abholen.«" CR>)
              (,MS-MIRA-BENCH
               <TELL "»Ich erinnere mich an die Falte«, sagt Mira. »Ich sagte nicht, ich erinnere mich, wer sie gemacht hat.« Sie faltet ihr eigenes Klebebandstück so, dass keine Klebeseite zu sehen ist." CR>)
              (T <SETG MS-MIRA-BENCH T> <SCORE-UPD 5>
                 <TELL "Mira legt den Schaber hin und betrachtet das gefaltete Ende, ohne es zu berühren. »Meine Schwester hat unsere Fahrkarten so gefaltet. Dann saß sie im Saal der Stille mit flachen Händen auf der Bank, damit ich nicht dachte, sie warte darauf, dass ich etwas sage.« Mira legt ihre eigene Hand flach auf den Tisch. »Ich stand ständig auf, um ein Glas Wasser zu holen.« Sie nimmt den Schaber wieder auf. »Frag mich nicht, ob das ihre war. Ich kenne nur die Falte.«" CR>)>)
       (<VERB? HELLO>
        <TELL "»Guten Abend.« Sie zieht das letzte Stück Band mit beiden Daumen ab. »Entschuldigung. Es hatte vierzig Jahre Zeit, gut zu kleben.«" CR>)
       (<VERB? TELL>
        <COND (<EQUAL? ,PRSI ,MESSAGE-SPOOL>
               <COND (,MS-MIRA-BENCH <TELL "»Die Falte erkenne ich«, sagt Mira. »Wer das Band besprochen hat, kann ich dir nicht sagen.«" CR>)
                     (T <TELL "»In der Kartei steht leer. Wenn du wissen willst, ob ich die Spule erkenne, zeig sie mir.«" CR>)>)
              (<AND ,MS-MIRA-BENCH <EQUAL? ,PRSI ,MS-SISTER-TOPIC>>
               <TELL "»Auf der Bank legte sie die Hände flach hin. Ich hätte einfach neben ihr sitzen bleiben können.«" CR>)
              (<EQUAL? ,PRSI ,MS-LOAN-TOPIC>
               <TELL "Mira wischt die letzten grauen Krümel in ihre Handfläche. »Die Ausleihe kam rechtzeitig zurück. Der Tisch ist, was von diesem Abend übrig bleibt.« Sie schmirgelt weiter." CR>)
              (<EQUAL? ,PRSI ,MS-RETURN-SLIP>
               <TELL "»Ein Häkchen für das Ding. Eine Leerstelle für den Ausleiher.« Mira tippt auf den unbedruckten Rand. »Eine leere Zeile kann ordentlich geleistete Arbeit bedeuten.«" CR>)
              (T <TELL "»Meinen Sie die Ausleihe oder den Zettel? Ich kann Ihnen beides erklären.«" CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE MS-WOODEN-TABLE-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Altes Klebeband löst sich in Rollen ab, so groß wie Bleistiftspäne. Wo Mira das Holz freigelegt hat, siehst du eine einzige saubere Stelle von der Größe einer Leihschatulle." CR> <RTRUE>)
       (<VERB? LOOK-UNDER>
        <TELL "Vier leere Schraublöcher zeigen, dass der Tisch früher am Boden befestigt war. Am Morgen tragen sie ihn fort." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Du rollst einen Fetzen alten Klebers zu einem kleinen Ball. Mira fängt ihn in der Handfläche auf, bevor er fallen kann." CR> <RTRUE>)>>

<ROUTINE MS-RETURN-SLIP-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "VERWAHRKASSETTE: EINE GESCHLOSSENE LEIHSCHATULLE EINLEGEN. Das Gewicht des Fachs dreht das öffentliche Schild um. Für den Ausleiher gibt es kein Feld. Im Kleingedruckten steht, den Deckel nicht gegen die Wand zu drücken." CR>
        <RTRUE>)
       (<VERB? TAKE>
        <TELL "Mira hat es eingeklemmt. »Lassen Sie es bitte für die Morgenpacker da.«" CR> <RTRUE>)>>

<ROUTINE MS-PUBLIC-NICHE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Eine Hörkappe hat ein blasses Oval auf dem Ausstellungsfilz hinterlassen. Das Schild lautet ZURÜCKGEGEBEN. Der Annahmetisch liegt östlich." CR>
        <RTRUE>)>>

<ROUTINE MS-EARCAP-MARK-F ()
 <COND (<VERB? EXAMINE SEARCH TAKE RUB> <TELL "Die Hörkappe ist fort. Nur der helle Abdruck im Filz und das Emailschild sind geblieben." CR>)>>

<ROUTINE MS-CUSTODY-LABEL-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "ZURÜCKGEGEBEN. Du erkennst, dass die Ausleihe zurückgebracht wurde, ohne zu wissen, wessen Hand sie brachte. Die Ausstellung ist bewusst leer." CR>)
       (<VERB? PUSH MOVE SPIN>
        <TELL "Das Schild sitzt auf einer Feder. Es lässt sich nicht von dieser Seite der Wand auf ZURÜCKGEGEBEN stellen." CR>)
       (T <RFALSE>)>
 <RTRUE>>
