<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-EBB-SHOW>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punktzahl: " N ,SCORE " von " N ,SCORE-MAX " Punkten, nach " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 15> 1>> "." CR>
    ,SCORE>

<ROUTINE GO ()
 <VOC-EXACT "signallinse" "linse">
 <VOC-EXACT "signalschild" "schild">
 <VOC-EXACT "fensterladen" "laden">
 <VOC-EXACT "seewärtigen" "seaward">
 <VOC-EXACT "seewärtige" "seaward">
 <VOC-EXACT "weißer" "weisser">
 <VOC-EXACT "weißen" "weissen">
 <VOC-EXACT "weiße" "weisse">
 <VOC-EXACT "gespleißtes" "gespleisstes">
 <VOC-EXACT "blechmundstück" "mundstück">
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T> <SETG HERE ,CAUSEWAY> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "Du und dein Bruder Kit wart nicht mehr hier, seit die letzte Fähre verloren ging. Das ist neun Winter her." CR CR> <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<SYNTAX HINT = V-BOOK-HINT>
<SYNONYM HINT HILFE HINWEIS>
<SYNTAX LISTEN = V-EBB-LISTEN>
<SYNTAX SMELL = V-EBB-SMELL>

<ROUTINE V-EBB-LISTEN ()
 <COND (<EQUAL? ,HERE ,CAUSEWAY> <PERFORM ,V?LISTEN ,ECAUSE>)
       (<EQUAL? ,HERE ,HALL> <PERFORM ,V?LISTEN ,ESTAIRS>)
       (<EQUAL? ,HERE ,KITCHEN> <TELL "Aus dem Herd kommt ein leises Ticken, das Geräusch von Eisen, wenn ein Feuer gerade erloschen ist." CR>)
       (<EQUAL? ,HERE ,OFFICE> <TELL "Die untere Ecke des Zählblatts tickt gegen das Brett. Es klingt, als warte jemand darauf, gezählt zu werden." CR>)
       (<EQUAL? ,HERE ,LANTERN-LANDING> <TELL "Du lauschst auf einen Tropfen. Doch das Wasser fällt nie." CR>)
       (<EQUAL? ,HERE ,LANTERN> <PERFORM ,V?LISTEN ,ESHUT>)
       (<EQUAL? ,HERE ,GALLERY> <PERFORM ,V?LISTEN ,EGALLERY>)
       (T <EBB-ANNEX-SENSE ,V?LISTEN>)>
 <RTRUE>>

<ROUTINE V-EBB-SMELL ()
 <COND (<EQUAL? ,HERE ,CAUSEWAY> <PERFORM ,V?SMELL ,ESEA>)
       (<EQUAL? ,HERE ,HALL> <PERFORM ,V?SMELL ,EBENCH>)
       (<EQUAL? ,HERE ,KITCHEN> <PERFORM ,V?SMELL ,ERANGE>)
       (<EQUAL? ,HERE ,OFFICE> <PERFORM ,V?SMELL ,ETALLY>)
       (<EQUAL? ,HERE ,LANTERN-LANDING> <PERFORM ,V?SMELL ,EWATER>)
       (<EQUAL? ,HERE ,LANTERN> <TELL "Salz ist an den Fensterrahmen getrocknet, aber das Glas riecht warm, wie das Innere einer Lampe." CR>)
       (<EQUAL? ,HERE ,GALLERY> <TELL "Der Wind riecht nach Seetang, wo er in die Galerie eintritt, und nach nassem Eisen, wo er sie verlässt." CR>)
       (T <EBB-ANNEX-SENSE ,V?SMELL>)>
 <RTRUE>>
<SYNTAX TURN OBJECT = V-SPIN>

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

<ROUTINE V-BOOK-HINT ()
 <COND (<EBB-ANNEX-HINT> <RTRUE>)>
 <COND (<NOT ,MUG-SEEN>
        <SHOW-HINT 1
           "Kit hat eine Geschichte, aber etwas in der Küche war Teil davon."
           "Der Becher steht da, wo jemand ihn gelassen hat."
           "Sieh dir den Becher an – die Gewohnheiten des Fährmanns verraten mehr als Kit."
           "UNTERSUCHE BECHER in der Küche.">)
       (<NOT ,TALLY-READ>
        <SHOW-HINT 2
           "Auf jeder Fahrt wurden die Menschen gezählt."
           "Im Büro liegt das offizielle Verzeichnis."
           "Lies das Zählblatt. Wer wurde gezählt und wer nicht?"
           "LIES ZÄHLBLATT im Büro.">)
       (<NOT ,PLATE-READ>
        <SHOW-HINT 3
           "Das Licht war auf einen Liegeplatz gerichtet."
           "Die Anweisungen auf dem Absatz erklären die Positionen."
           "Lies das Signalschild, um zu erfahren, welcher Liegeplatz wichtig war."
           "LIES SCHILD auf dem Absatz.">)
       (<NOT <FSET? ,ESHUT ,OPENBIT>>
        <SHOW-HINT 4
           "Der Lichtstrahl kommt nicht hinaus."
           "Die Laternenkammer hat ein Fenster."
           "Öffne den Fensterladen, damit das Signal hinausleuchten kann."
           "ÖFFNE LADEN in der Laternenkammer.">)
       (<NOT ,LENS-READY>
        <SHOW-HINT 5
           "Das Glas kann sich drehen."
           "Jede Kerbe passt zu einem Liegeplatz aus der Geschichte der Fähre."
           "Drehe die Linse zum Liegeplatz, zu dem kein Boot zurückkehrte."
           "DREHE LINSE.">)
       (T
        <SHOW-HINT 6
           "Jemand wartet draußen."
           "Die Galerie liegt östlich der Laternenkammer."
           "Läute die Glocke oder ziehe die Bremse, um auf das zu antworten, was du erfahren hast."
           "LÄUTE GLOCKE oder ZIEHE BREMSE auf der Galerie.">)>>

<ROUTINE CAUSEWAY-F (RARG)
 <COND (<AND <EQUAL? .RARG ,M-ENTER> <NOT ,LENS-READY>> <MOVE ,EKIT ,CAUSEWAY> <RFALSE>)
  (<EQUAL? .RARG ,M-LOOK> <TELL "Das Meer saugt an beiden Seiten des Damms.">
 <COND (,LENS-READY <TELL " Nur deine eigenen Stiefel antworten auf den Steinen.">)
       (T <TELL " Kit geht einen Schritt hinter dir.">)>
 <TELL " Im Gezeitenhaus im Norden brennt Licht." " Im Westen liegen die trockenen Stufen der Bootsrampe, im Osten schwankt der Steg. Im Süden reichen Kiesel bis in den Wasserlauf." CR>)>>

<ROUTINE HALL-F (RARG)
 <COND (<AND <EQUAL? .RARG ,M-ENTER> <NOT ,LENS-READY> <NOT <IN? ,EKIT ,HALL>>>
        <MOVE ,EKIT ,HALL>
        <TELL "Kit stellt seine Tasche neben die Bank." CR>
        <RFALSE>)
  (<EQUAL? .RARG ,M-LOOK> <TELL "Auf der Wartebank sammelt sich Regenwasser.">
 <COND (<IN? ,EKIT ,HALL> <TELL " Kit steht neben seiner Tasche und sieht zu, wie das Regenwasser näherkriecht.">)
       (T <TELL " Kits Tasche ist verschwunden. Wo sie stand, ist die Bank trocken.">)>
 <TELL " Auf der Treppe im Norden scharrt ein Stiefel. Im Westen liegt die Küche, im Osten das Zählbüro und im Süden der Damm." " Im Nordwesten liegt der Treppenabsatz des Leuchtfeuerwärters, im Nordosten weist ein Modellboot auf die Nische hin." CR>)>>

<ROUTINE KITCHEN-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Mondlicht fällt über den kalten eisernen Herd. Auf dem staubigen Regal steht ein Kinderbecher. Die Wartehalle liegt im Osten." " Im Westen führt die Speisekammer zum trockenen Vorratskrug." CR>)>>

<ROUTINE OFFICE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Essiggeruch liegt in der Luft. Ein altes Zählblatt rollt sich an der Wand auf. Im Westen liegt die Halle." " Im Osten führt der Nachrichtenbogen zum Telegraphenflügel. Ein Schritt nach Norden bringt dich zum Sichtfenster." CR>)>>

<ROUTINE EBB-LANTERN-LANDING-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Wassertropfen kriechen an der Wand empor, an einem Signalschild aus Messing vorbei. Die Treppe führt im Süden zur Halle hinab, eine Leiter hinauf zur Laternenkammer." " Im Osten führen Schachtstufen hinab zum Maschinenraum." CR>)>>

<ROUTINE LANTERN-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Die Signallinse färbt den Regen auf den Scheiben violett.">
 <COND (<FSET? ,ESHUT ,OPENBIT> <TELL " Der seewärtige Fensterladen steht offen.">)
       (T <TELL " Der seewärtige Fensterladen ist geschlossen.">)>
 <COND (,LENS-READY <TELL " Der Lichtstrahl ruht auf einem leeren Fleck Wasser.">)>
 <TELL " Eine Leiter führt zum Absatz hinab. Im Osten verläuft die Galerie." CR>)>>

<ROUTINE GALLERY-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der Wind summt unter dem Dach der Galerie. Eine Zeugenglocke aus Messing hängt in Reichweite.">
 <COND (,LENS-READY
        <COND (<FSET? ,EBELL ,TOUCHBIT> <TELL " Kit steht neben der Glocke; seine Hand liegt nicht mehr an der Klöppelbremse.">)
              (<FSET? ,EBRAKE ,TOUCHBIT> <TELL " Kit steht neben dir. Seine Hand ruht neben der Bremse.">)
              (T <TELL " Kit legt den Daumen auf die Klöppelbremse.">)>)>
 <TELL " Im Westen liegt die Laternenkammer." " Im Osten führt die Galerie am Zeugengeländer vorbei." CR>)>>

<ROUTINE EBENCH-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Eine lange Holzbank, an beiden Enden glänzend abgewetzt. In der Mitte saß niemand, es sei denn, eine ganze Familie wartete auf das Boot." CR>)
  (<VERB? CLIMB-ON CLIMB-FOO> <TELL "Du setzt dich an ein Ende. Nach einer Weile fällt dir auf, dass du am anderen Ende Platz gelassen hast, so wie immer." CR>)
  (<VERB? RUB> <TELL "Das Holz ist überall feucht, bis auf eine trockene Stelle, an der Kits Tasche stand." CR>)
  (<VERB? LOOK-UNDER> <TELL "Staub, eine tote Motte und ein Kreidestrich, mit dem ein Kind markiert hat, wie weit die Flut einmal reichte." CR>)
  (<VERB? SMELL> <TELL "Nasses Holz und Teer, der Geruch jedes Winters, den du hier wartend verbracht hast." CR>)
  (<VERB? TAKE MOVE> <TELL "Sie ist am Boden befestigt, damit die Stürme sie nicht umwerfen konnten." CR>)>>

<ROUTINE EKIT-F ()
 <COND
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,EBB-SIGHT-CARD>>
   <COND (,EBB-SIGHT-SHARED
          <TELL "Kit drückt Daumen und Zeigefinger zusammen. Der Spalt ist nicht breiter als der Knick auf der alten Karte. „Ein Licht. Dessen kannst du sicher sein, ohne alles andere zu wissen.“" CR>)
         (T <TELL "„Da war ein zweites Licht“, sagt Kit. Er dreht eine Hand halb herum, als hielte er noch immer die Karte. „Ich konnte nicht erkennen, ob es meins war. Versuch es in der Sichthaube, so wie früher.“" CR>)>
   <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,ETALLY>>
   <COND (,TALLY-READ
          <TELL "Kit gibt den Laut von sich, den er früher machte, wenn sich ein Knoten nicht lösen ließ. „Ich dachte, du würdest sagen, dass ich dabei war, als der Wärter fragte. Ich konnte nicht für dich antworten.“ Er lässt dir etwas Zeit, bevor er dich wieder ansieht." CR>)
         (T <TELL "Kit rollt die Ärmelnaht zwischen zwei Fingern. „Lies, was geschrieben wurde, bevor du mich fragst, was damit gemeint war.“" CR>)>
   <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<VERB? EXAMINE TELL>
   <COND (<AND ,LENS-READY <FSET? ,EBELL ,TOUCHBIT>>
          <TELL "Kit blickt zu den Lichtern am Ufer. „Sag ihnen nicht, ich hätte keine Angst gehabt“, sagt er. „Die hatte ich. Ich bin trotzdem gegangen.“" CR>)
         (<AND ,LENS-READY <FSET? ,EBRAKE ,TOUCHBIT>>
          <TELL "Er hört zu, ohne aufzublicken. „Du musst nicht warten, bis jemand am Ufer antwortet. Ich kann dich von hier aus hören.“" CR>)
         (,LENS-READY <TELL "Kits Mantel ist völlig durchnässt, obwohl die Galerie ein Dach hat. „Du musst es nicht beschönigen“, sagt er. „Du musst nur sagen, was passiert ist.“ Du kannst dich nicht erinnern, dass er die Treppe heraufgekommen ist." CR>)
    (,TALLY-READ <TELL "Kit sieht in seinem alten Ölzeug noch immer wie neunzehn aus. „Sie streichen nicht jeden Namen“, sagt er. „Nur die Namen, nach denen ihrer Meinung nach niemand fragen wird.“" CR>)
    (T <TELL "Kit sieht in seinem alten Ölzeug noch immer wie neunzehn aus. Regentropfen stehen auf seinem Kragen. „Du hast versprochen, mich nicht wieder allein zu lassen“, sagt er. Seltsam: Du warst immer sicher gewesen, dass er dir dieses Versprechen gegeben hatte." CR>)>)
  (<VERB? RUB> <TELL "Du greifst nach seinem Ärmel. Genau in diesem Augenblick weicht er aus, wie er es immer tat, und deine Hand schließt sich um kalte Luft." CR>)
  (<VERB? LISTEN> <TELL "Durch den Regen hörst du die Schnalle an seinem Stiefel, sonst nichts. Nicht einmal seinen Atem." CR>)
  (<VERB? SMELL> <TELL "Nasses Ölzeug und Meerwasser, als käme er gerade vom Boot." CR>)
  (<VERB? KISS> <TELL "Verlegen dreht er den Kopf weg, wie damals, als er klein war." CR>)
  (<VERB? HELLO> <TELL "„Hallo auch“, sagt Kit, als wärst du nur eine Stunde fort gewesen." CR>)
  (<VERB? FOLLOW> <TELL "Er ist direkt neben dir. Das war er heute Abend die ganze Zeit." CR>)
  (<VERB? TAKE PUSH MOVE> <TELL "Du streckst eine Hand aus, um ihn zu lenken, und irgendwie steht er schon einen Schritt weiter zur Seite." CR>)
  (<VERB? ATTACK KICK> <TELL "Du hast deinen Bruder nicht mehr geschlagen, seit du zwölf warst, und heute Abend fängst du nicht damit an." CR>)>>

<ROUTINE EMUG-F ()
 <COND
  (<VERB? EXAMINE SEARCH READ LOOK-UNDER> <COND (<NOT ,MUG-SEEN> <SCORE-UPD 3>)> <SETG MUG-SEEN T> <TELL "Die weiße Glasur am Rand ist sauber und dort abgeplatzt, wo Kit immer mit den Zähnen dagegenstieß. Jemand hat seine Initialen von der Seite gekratzt. Aber unter dem Henkel, wo sonst niemand nachsehen würde, hat er sie selbst noch einmal eingeritzt: K. R." CR>)
  (<VERB? TAKE> <TELL "Du hebst den Becher an und stellst ihn genau auf den sauberen Ring zurück. Er gehört auf dieses Bord." CR>)
  (<VERB? SMELL> <TELL "Ganz schwach und unmöglich genug nach warmem Kakao." CR>)
  (<VERB? RUB> <TELL "Der Rand ist glatt und leicht warm, als wäre der Becher gerade erst abgestellt worden." CR>)
  (<VERB? LOOK-INSIDE> <TELL "Er ist leer, trocken und sauber. In neun Wintern hat sich kein Staub darin abgesetzt." CR>)
  (<VERB? KNOCK> <TELL "Du tippst gegen die Glasur. Zwei Töne antworten: einer vom Becher, ein schwächerer von der Wand hinter dem Bord." CR>)
  (<VERB? DRINK DRINK-FROM> <TELL "Da ist nichts drin, und es ist nicht deins." CR>)>>

<ROUTINE ERANGE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein schwarzer eiserner Herd, einst das Herz des Hauses. Seit Jahren brannte kein Feuer mehr darin. Auf dem Bord darüber bewahrte der Wärter die Becher der Familie auf; nur einer ist übrig." CR>)
  (<VERB? OPEN LOOK-INSIDE> <TELL "Die Ofentür öffnet sich knarrend. Darin liegt nur alte Asche. Du drückst sie wieder zu." CR>)
  (<VERB? CLOSE> <TELL "Die Ofentür ist bereits geschlossen; dahinter liegt kalte Asche." CR>)
  (<VERB? RUB> <TELL "Steinkalt. Deine Finger sind grau vor Ruß." CR>)
  (<VERB? SMELL> <TELL "Alter Ruß und sehr schwach verbrannter Toast. Kit hat immer den Toast verbrannt." CR>)
  (<VERB? LIGHT> <TELL "Es gibt keine Kohle, und niemand hat seit Jahren welche mitgebracht." CR>)>>

<ROUTINE ETALLY-F ()
 <COND
  (<VERB? EXAMINE READ SEARCH> <COND (<NOT ,TALLY-READ> <SCORE-UPD 3>)> <SETG TALLY-READ T> <TELL "Das Blatt verzeichnet die letzte Überfahrt der Fähre. Drei Namen fuhren mit dem Boot hinaus, doch nur zwei wurden bei der Rückkehr gezählt. Der Wärter zählte den Dritten nicht; stattdessen strich er die Zeile durch. Am Rand stehen in deiner eigenen Handschrift die Worte: „Ich sagte, der Dritte sei nie an Bord gewesen.“ Unter dem Strich lassen sich noch die Initialen K. R. erkennen." CR>)
  (<VERB? LOOK-BEHIND LOOK-UNDER>
   <COND (<NOT ,TALLY-READ> <SCORE-UPD 3>)> <SETG TALLY-READ T>
   <TELL "Du hebst eine lose Ecke an, ohne die Reißzwecken herauszuziehen. Auf der Rückseite treten die ersten beiden Einträge des Wärters wie Nähte hervor. Unter dem kräftigen Strich durch den dritten fühlst du die beiden kleinen Buchstaben, die er zuerst schrieb: K. R. Am Rand sind die Spuren einer anderen Handschrift. Du erkennst das erste geschwungene I; du warst alt genug, um es zu schreiben, und alt genug, um zu wissen, was du meintest: „Ich sagte, der Dritte sei nie an Bord gewesen.“" CR>)
  (<VERB? RUB> <TELL "Unter deiner Fingerspitze ist die durchgestrichene Zeile rau. Jemand hat mit Essig daran gerieben, um die Tinte zu lösen." CR>)
  (<VERB? SMELL> <TELL "Essig, am stärksten an der dritten Zeile." CR>)
  (<VERB? TAKE MOVE> <TELL "Es ist fest auf dem Brett angeheftet, und du möchtest es nicht mitnehmen." CR>)
  (<VERB? DESTROY> <TELL "Du hast vor neun Wintern genug aus diesem Haus herausgerissen." CR>)>>

<ROUTINE EPLATE-F ()
 <COND
  (<VERB? EXAMINE READ> <COND (<NOT ,PLATE-READ> <SCORE-UPD 3>)> <SETG PLATE-READ T> <TELL "Anweisungen für eine Suche auf See, in Messing geprägt: ÖFFNE den seewärtigen Fensterladen. DREHE die Linse, bis ihr Licht auf dem fehlenden Liegeplatz ruht, wo das verlorene Boot sein sollte. LÄUTE dann auf der Galerie die Glocke, um die Menschen am Ufer als Zeugen zu rufen, oder ZIEHE die Bremse, um stattdessen in Stille Wache zu halten. Läute die Glocke NIEMALS über einem unbeleuchteten Meer." CR>)
  (<VERB? RUB> <TELL "Neben DREHEN sind die Buchstaben glatt abgewetzt, als hätten viele Finger dort geruht, bevor sie der Anweisung folgten." CR>)
  (<VERB? SMELL> <TELL "Messingpolitur. Jemand hat das Schild blank gehalten." CR>)
  (<VERB? TAKE MOVE> <TELL "Es ist fest mit der Wand verschraubt." CR>)>>

<ROUTINE EWATER-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Wassertropfen sammeln sich am Fuß der Wand und kriechen nach oben, langsam wie Schnecken, bis sie in die Decke verschwinden, in Richtung des Laternenraums." CR>)
  (<VERB? RUB> <TELL "Kalt. Als du den Finger an die Zunge hältst, schmeckst du Salz: Meerwasser, keinen Regen." CR>)
  (<VERB? SMELL> <TELL "Es riecht nach dem Meer an der Wende der Flut." CR>)
  (<VERB? TAKE> <TELL "Der Tropfen läuft unter deinem Finger aus und klettert weiter." CR>)>>

<ROUTINE ESHUT-F ()
 <COND
  (<VERB? EXAMINE> <COND (<FSET? ,ESHUT ,OPENBIT> <TELL "Der Fensterladen steht offen. Dahinter liegt nur das dunkle Meer und wartet auf ein Licht." CR>)
    (T <TELL "Ein schmaler eiserner Fensterladen in der seewärtigen Wand. Ein einfacher Riegel hält ihn im Rahmen. Nichts ist verschlossen; du musst ihn nur öffnen." CR>)>)
  (<VERB? OPEN> <COND (<FSET? ,ESHUT ,OPENBIT> <TELL "Es ist bereits offen." CR>)
    (T <FSET ,ESHUT ,OPENBIT> <TELL "Du hebst den Riegel und schwingst den Fensterladen auf. Der Wind tritt ins Zimmer wie jemand, der zu spät zum Abendessen kommt. Er riecht nach Kits nassem Mantel." CR>)>)
  (<VERB? CLOSE> <COND (,LENS-READY <TELL "Das Licht braucht jetzt das Meer. Du lässt den Fensterladen offen." CR>)
    (<FSET? ,ESHUT ,OPENBIT> <FCLEAR ,ESHUT ,OPENBIT> <TELL "Der Wind muss wieder draußen warten." CR>)
    (T <TELL "Schon geschlossen." CR>)>)
  (<VERB? KNOCK> <COND (<FSET? ,ESHUT ,OPENBIT> <TELL "Du kannst nur noch an den Wind klopfen." CR>)
    (T <TELL "Das Eisen klingt dumpf. Draußen klappert einmal ein loser Bolzen als Antwort." CR>)>)
  (<VERB? LISTEN> <COND (<FSET? ,ESHUT ,OPENBIT> <TELL "Ganz nah hörst du das Meer, wie es an den Felsen ein- und ausatmet." CR>)
    (T <TELL "Der Wind drückt von außen dagegen, wie jemand, der sich an eine Tür lehnt." CR>)>)
  (<VERB? RUB> <TELL "Kaltes Eisen mit einer Salzkruste. Der Riegel bewegt sich leicht unter deinem Daumen." CR>)>>

<ROUTINE ELENS-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Die Signallinse ist ein großer Ring aus violettem Glas. Eine fingergroße Mulde am Rand dient dazu, sie von Hand zu drehen. Statt Himmelsrichtungen sind auf dem Rand die Liegeplätze der Fähren markiert: die Stellen auf dem Wasser, an denen die Boote sein sollten. Ganz am Ende hat der Hersteller eine zusätzliche Kerbe eingeschnitten." CR>)
  (<VERB? TURN SPIN> <COND (,LENS-READY <TELL "Du wirst die Linse jetzt nicht wegdrehen. Das würde seinen Namen ein zweites Mal auslöschen." CR>)
    (<NOT <FSET? ,ESHUT ,OPENBIT>> <TELL "Der Strahl bricht sich am geschlossenen Fensterladen. Das Glas zittert vom gefangenen Licht." CR>)
    (<OR <NOT ,MUG-SEEN> <NOT ,TALLY-READ> <NOT ,PLATE-READ>>
     <TELL "Du drehst die Linse um eine Kerbe und hältst dann inne. Welcher Liegeplatz blieb leer? Das weißt du noch nicht. Die Signalanweisungen auf dem Absatz und die Aufzeichnungen und Erinnerungsstücke in den Räumen darunter könnten es dir sagen; ein glücklicher Dreh kann es nicht." CR>)
    (T <SETG LENS-READY T> <SCORE-UPD 10> <FCLEAR ,EBRAKE ,INVISIBLE> <MOVE ,EKIT ,GALLERY> <REMOVE ,EBAG>
     <TELL "Du drehst das Glas bis zur zusätzlichen Kerbe am Ende des Randes. Der Strahl schwenkt über das Wasser und bleibt auf einem leeren Liegeplatz stehen, an dem kein Boot liegt. Auf der Treppe unter dir hörst du die Stiefelschnalle, die du schon auf dem Damm gehört hast, und begreifst, dass Kit nicht mehr bei dir ist. Draußen auf der Galerie im Osten ruft jemand mit deiner Stimme seinen Namen." CR>)>)
  (<VERB? RUB> <TELL "Das Glas ist warm, als ob bereits ein Licht darin brennen würde." CR>)
  (<VERB? LISTEN> <TELL "Dein Ohr fängt einen anhaltenden Ton aus dem Glas auf. Es ist der Ton, den der Fährmann summte, während er die Lampe aufzog." CR>)
  (<VERB? LOOK-INSIDE> <TELL "Durch das violette Glas sieht der Regen an den Fenstern aus wie eine Menge kleiner, wartender Lichter." CR>)
  (<VERB? TAKE MOVE> <TELL "Sie wiegt mehr als du; du kannst sie nur drehen." CR>)>>

<ROUTINE EBELL-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Eine Messingglocke, fest mit ihrer Halterung verschraubt. Der lange Klöppel glänzt dort, wo Hände nach ihm gegriffen haben. Der Wärter läutete sie, um Menschen vom Ufer als Zeugen einer Suche herbeizurufen." CR>)
  (<VERB? TAKE> <TELL "Sie ist am Haus festgeschraubt. Du könntest sie hier läuten." CR>)
  (<VERB? RING> <COND (<NOT ,LENS-READY> <TELL "Nicht über einem dunklen Meer. Richte zuerst die Linse auf den fehlenden Liegeplatz; die Laternenkammer liegt im Westen." CR>)
    (T <COND (<NOT ,EBB-ENDING> <SCORE-UPD 6>)> <SETG EBB-ENDING T> <EBB-RETURN-DETAIL> <EBB-SIGHT-CODA> <EBB-DRIFT-CODA>
       <COND (<FSET? ,EBELL ,TOUCHBIT> <TELL "Du lässt die Worte weg, mit denen du früher aus einem verängstigten Jungen einen anderen gemacht hast." CR CR>)>
       <TELL "Der erste Ton ist hässlich. Der zweite weckt ein Licht jenseits des Wassers. Zwischen dem zweiten und dem dritten rufst du: „Kit Rook war an Bord! Ich habe zugelassen, dass ihr ihn aus dem Verzeichnis streicht.“ Du bleibst auf der Galerie, bis sich die erste Laterne am Ufer zu dir dreht. Jemand dort wird das Zählblatt öffnen und die Stelle finden müssen, an der sein Name weggekratzt wurde." CR CR "ENDE: DAS UFER HÖRT ZU" CR> <FINISH>)>)
  (<VERB? RUB> <TELL "Das Messing ist nass und kalt; unter deiner Hand summt es im Wind." CR>)
  (<VERB? LISTEN> <TELL "Auch ohne geläutet zu werden, gibt die Glocke einen schwachen hohen Ton von sich, wenn der Wind über ihre Öffnung streicht." CR>)
  (<VERB? KNOCK>
   <TELL "Du klopfst mit einem Fingerknöchel dagegen. Sie antwortet mit einem leisen Ton, zu leise, um weit zu tragen; er verklingt im Regen." CR>
   <COND (<AND ,LENS-READY <NOT <FSET? ,EBELL ,TOUCHBIT>>>
          <FSET ,EBELL ,TOUCHBIT> <FCLEAR ,EBRAKE ,TOUCHBIT>
          <TELL "Kit nimmt seine Hand von der Bremse. „Es muss nicht so weit reichen, dass sie es alle hören“, sagt er. „Eine Person, die sich umdreht, würde genügen.“" CR>)>
   <RTRUE>)>>

<ROUTINE EBRAKE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Eine Messingbremse, die den Klöppel von der Glocke zurückzieht und dort festhält. Wenn die Glocke schweigt, hört niemand am Ufer etwas, aber auch hier muss niemand auf eine Antwort warten. So kann man in Stille Wache halten." CR>)
  (<VERB? MOVE PULL> <COND (,LENS-READY <COND (<NOT ,EBB-ENDING> <SCORE-UPD 6>)> <SETG EBB-ENDING T>
   <EBB-RETURN-DETAIL> <EBB-SIGHT-CODA> <EBB-DRIFT-CODA>
   <COND (<FSET? ,EBRAKE ,TOUCHBIT> <TELL "Du drehst dich zu Kit, nicht zu den dunklen Fenstern am Ufer." CR CR>)>
   <TELL "Du ziehst den Klöppel zurück und hältst ihn fest. In der Stille, in der die Glocke geläutet hätte, sagst du einmal seinen Namen. Die Linse hält ihr Licht bis zum Morgen auf dem leeren Liegeplatz. Du wirst seinen Namen selbst über den Damm zurücktragen, ohne das Ufer als Zeugen zu rufen. Seine Erinnerung mit nach Hause zu nehmen heißt nicht, ihn hier zurückzulassen." CR CR "ENDE: DAS LICHT BLEIBT" CR> <FINISH>) (T <TELL "Das Licht muss zuerst bereit sein." CR>)>)
  (<VERB? RUB>
   <COND (<NOT ,LENS-READY> <TELL "Die Kälte des Messings dringt in deine Finger." CR>)
         (<FSET? ,EBRAKE ,TOUCHBIT> <TELL "Kit hält seine Hand neben deine. Das Messing ist noch immer kalt." CR>)
         (T <FSET ,EBRAKE ,TOUCHBIT> <FCLEAR ,EBELL ,TOUCHBIT>
            <TELL "Du legst einen Finger an die Bremse, ohne sie zu ziehen. Kit legt seine Hand neben deine, nicht darauf. „Wenn du es mir zuerst sagen willst, bleibe ich“, sagt er." CR>)>
   <RTRUE>)
  (<VERB? LISTEN> <TELL "Der Klöppel streift im Wind die Bremse. Es klingt, als würden sich Zähne beinahe schließen." CR>)>>

<ROUTINE ECAUSE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Große quadratische Steine, an den Rändern grün, mit getrocknetem Seetang in den Fugen. Du und Kit seid hier früher mit der Flut um die Wette gelaufen." CR>)
  (<VERB? RUB> <TELL "Die Steine sind glatt und kalt. Die Algen knistern unter den Fingern wie altes Papier." CR>)
  (<VERB? LISTEN>
   <COND (,LENS-READY <TELL "Deine Stiefel auf den Steinen, das Meer zu beiden Seiten. Als du diesmal stehen bleibst, hält kein zweites Paar Schritte mit dir an." CR>)
         (T <TELL "Deine Stiefel auf den Steinen, das Meer auf beiden Seiten und einmal, direkt hinter dir, ein zweites Paar Stiefel, das Schritt hält." CR>)>)>>

<ROUTINE ESEA-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Schwarzes Wasser zu beiden Seiten des Damms, glatt wie eine Schiefertafel. Weit draußen, wo früher die Fähre übersetzte, bewegt sich nichts." CR>)
  (<VERB? LISTEN> <TELL "Es saugt und seufzt an den Steinen, geduldig wie eh und je." CR>)
  (<VERB? SMELL> <TELL "Salz, Seetang und Kälte. Der Geruch von Zuhause." CR>)
  (<VERB? SWIM DRINK THROUGH> <TELL "Nicht heute Abend. Nicht hier." CR>)>>

<ROUTINE EHOUSE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Das Gezeitenhaus steht auf seinem Felsen am Ende des Damms, hoch und schmal, mit der verglasten Laternenkammer an der Spitze. Hinter einem Fenster brennt ein gleichmäßiges gelbes Licht. Seit Jahren hat sich niemand um das Haus gekümmert, und Strom hatte es nie." CR>)
  (<VERB? LISTEN> <TELL "Von hier hörst du nur das Meer. Das Licht flackert nicht." CR>)
  (<VERB? THROUGH> <DO-WALK ,P?NORTH> <RTRUE>)
  (<VERB? KNOCK> <TELL "Du klopfst an die dem Wind zugewandte Wand. Irgendwo über dir hebt und senkt sich ein Fensterladen." CR>)>>

<ROUTINE EPANE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Eine Scheibe des Hallenfensters ist zerbrochen. Der Regen dringt in kleinen Stößen hindurch. Jemand hat vor Jahren einen Lappen in die Ecke des Rahmens gestopft." CR>)
  (<VERB? RUB> <TELL "Die Bruchkante ist glatt geschliffen wie Meerglas." CR>)
  (<VERB? LISTEN> <TELL "Der Wind pfeift in einem einzigen tiefen Ton durch die Lücke." CR>)>>

<ROUTINE EBAG-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Kits alte Segeltuchtasche, die er auf die Fähre mitnahm. Sie ist dunkel vor Nässe, obwohl sie seit eurer Ankunft unter einem Dach stand." CR>)
  (<VERB? OPEN SEARCH LOOK-INSIDE TAKE MOVE> <COND (<IN? ,EKIT ,HALL> <TELL "Kit legt die Hand flach auf die Tasche, bevor du sie berühren kannst. „Noch nicht“, sagt er." CR>)
    (T <TELL "Du blickst zur Tür und erwartest halb, dass Kit dich aufhält. Er tut es nicht, und trotzdem lässt du die Tasche in Ruhe. Er selbst soll sie öffnen." CR>)>)
  (<VERB? SMELL> <TELL "Nasses Segeltuch und Meerwasser." CR>)
  (<VERB? LISTEN> <TELL "Wasser tropft vom Riemen, doch du hörst es nie auf dem Boden aufkommen." CR>)>>

<ROUTINE ESTAIRS-F ()
 <COND
  (<VERB? EXAMINE>
   <COND (<EQUAL? ,HERE ,HALL> <TELL "Eine steile Holztreppe, in der Mitte ausgetreten. Der Absatz oben liegt im Schatten." CR>)
         (T <TELL "Die Holztreppe führt im Süden zur Halle hinab. Eine separate Eisenleiter bringt dich hinauf." CR>)>)
  (<VERB? LISTEN> <TELL "Ein Stiefel wird ganz vorsichtig auf eine Stufe gesetzt, die du nicht sehen kannst. Dann nichts mehr." CR>)
  (<VERB? CLIMB-FOO CLIMB-ON CLIMB-UP CLIMB-DOWN>
   <COND (<EQUAL? ,HERE ,HALL>
          <COND (<VERB? CLIMB-DOWN> <TELL "Von hier führt die Treppe nur zum Absatz hinauf." CR>)
                (T <DO-WALK ,P?NORTH>)>)
         (<VERB? CLIMB-UP> <TELL "Die Treppe führt zurück in die Halle. Leiter: " D ,ELADDER ,PERIOD>)
         (T <DO-WALK ,P?SOUTH>)>
   <RTRUE>)>>

<ROUTINE ELADDER-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Die Treppe endet hier. Eine kurze eiserne Leiter führt den Rest des Weges hinauf, durch eine Luke in die Laternenkammer." CR>)
  (<VERB? RUB> <TELL "Die Sprossen sind kalt und nass, von den Händen des Wärters blank gerieben." CR>)
  (<VERB? CLIMB-FOO CLIMB-ON CLIMB-UP THROUGH> <DO-WALK ,P?UP> <RTRUE>)
  (<VERB? CLIMB-DOWN> <TELL "Du stehst am Fuß der Leiter. Die Holztreppe zurück zur Halle liegt im Süden." CR>)
  (<VERB? KNOCK> <TELL "Die Leiter klingt gegen ihre Halterungen. Das Wasser kriecht weiter die Wand hinauf." CR>)>>

<ROUTINE EMOON-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein schmaler Streifen Mondlicht fällt durchs Fenster und liegt wie ein verlorenes Band über dem kalten Herd." CR>)
  (<VERB? RUB> <TELL "Du legst deine Hand hinein. Es ist nicht wärmer als der Rest des Raumes." CR>)>>

<ROUTINE EWINDOWS-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Die Laternenkammer ist von Glas umgeben. Regen läuft über jede Scheibe, und die Linse färbt jeden Tropfen violett." CR>)
  (<VERB? RUB> <TELL "Du wischst eine Scheibe mit deinem Ärmel ab. Draußen ist nur das dunkle Meer und ein Ort darauf, an dem ein Licht sein sollte." CR>)
  (<VERB? KNOCK> <TELL "Das Glas antwortet mit einem dumpfen, zitternden Ton." CR>)>>

<ROUTINE EGALLERY-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein schmaler eiserner Laufgang um die Spitze des Hauses, mit einem Geländer zur See und einem kleinen Dach darüber. Von hier konnte der Wärter die ganze Überfahrt überblicken." CR>)
  (<VERB? RUB> <TELL "Das Geländer ist mit Salz verkrustet und an einer Stelle blank gerieben, wo sich jemand lange festgehalten hat." CR>)
  (<VERB? LISTEN> <TELL "Der Wind summt am Geländer entlang. Darunter glaubst du fast eine Melodie zu erkennen, die Kit früher pfiff." CR>)>>

; Optional routes. Their discoveries deepen the finding; none replace the original evidence.
<VOC-EXACT-FIRST "unfold" "open">
<VOC-EXACT-FIRST "unroll" "open">

; The rescue shore
<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<GLOBAL EBB-SLIP-1-USED <>>
<GLOBAL EBB-SLIP-2-USED <>>
<GLOBAL EBB-SLIP-3-USED <>>
<GLOBAL EBB-SLIP-4-USED <>>
<GLOBAL EBB-SLIP-5-USED <>>
<GLOBAL EBB-SLIP-6-USED <>>
<GLOBAL EBB-SLIP-7-USED <>>
<GLOBAL EBB-SLIP-8-USED <>>
<GLOBAL EBB-SLIP-9-USED <>>
<ROUTINE EBB-SLIP-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Trommel lässt sich noch um eine halbe Drehung bewegen; das Seil führt zur Bremsenüberdachung, nicht ins Wasser." CR>)
  (<VERB? PUSH TURN SPIN>
   <COND (,EBB-SLIP-1-USED <TELL "Das Seil liegt auf der trockenen Seite der Stufen." CR>)
         (T <SETG EBB-SLIP-1-USED T> <TELL "Die Trommel gibt eine halbe Drehung nach. Das leere Seil scheint absichtlich dort zu liegen, bis du siehst, wie sorgfältig es nach dem Unglück belegt wurde." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-1-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Auf halber Höhe der Stufen hat sich Seegras verfangen, neben einer rostenden Bootstrommel. Im Westen liegt die Bremsenüberdachung, im Osten der überflutete Damm." CR>
  <COND (,EBB-SLIP-8-USED <TELL "Der geöffnete Weg führt im Süden zur Rampengrenze." CR>)
        (T <TELL "Der Weg zur Rampengrenze im Süden ist geschlossen." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-SLIP-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Sperrklinke hält ein bereits ausgegebenes Seil. Knapp über der Rostspur befindet sich eine freie Kerbe." CR>)
  (<VERB? MOVE>
   <COND (,EBB-SLIP-2-USED <TELL "Die Sperrklinke sitzt nicht mehr in der alten Kerbe." CR>)
         (<NOT ,EBB-SLIP-1-USED> <TELL "Die Sperrklinke steht unter Spannung. Versuche, das Seil mit der Bootstrommel an der Rampe zu entlasten." CR>)
         (T <SETG EBB-SLIP-2-USED T> <TELL "Du ziehst die Sperrklinke in die freie Kerbe. Eine rostrote Litze fällt ab und gibt das saubere Seil frei, das sie in jener Nacht hinabgelassen haben." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-3-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Der Flicken verdeckt eine Naht. Der Schwimmer wurde mit drei verschiedenen Stichen geflickt, die einander nicht gleichen sollten." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,EBB-SLIP-3-USED <TELL "Die drei Stichmuster fangen das Licht aus unterschiedlichen Winkeln ein." CR>)
         (T <SETG EBB-SLIP-3-USED T> <TELL "Unter dem Flicken liegen die Stiche von drei Rettungskräften. Niemand sollte das Boot allein zu Wasser lassen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Weiße Pflöcke bedeuteten, dass jemand gesehen worden war. Schwarze Pflöcke bedeuteten, dass man das Boot nur gehört hatte." CR>)
  (<VERB? RUB>
   <COND (,EBB-SLIP-4-USED <TELL "Du nimmst die Hand vom Pflock, bevor du noch einmal zählst." CR>)
         (T <SETG EBB-SLIP-4-USED T> <TELL "Der Pflock fühlt sich rundherum glatt an. Du ertastest eine Bootsbesatzung von drei Personen: Ihre Hände haben denselben Pflock bearbeitet, während sie auf Tageslicht warteten." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das Tau wurde vom Ufer aus gespleißt. Es führt zurück zu dem leeren Seil unter dem Dach." CR>)
  (<VERB? MOVE>
   <COND (,EBB-SLIP-5-USED <TELL "Die Spleißstelle hält dein Gewicht aus, ohne zu knarren." CR>)
         (T <SETG EBB-SLIP-5-USED T> <TELL "Die Spleißstelle hält, und du erkennst die Art wieder, auf die Kit sein Kletterseil befestigte: Sie hält von beiden Seiten, selbst dort, wo niemand sie sehen kann." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Mit dem Gelenk des Bootshakens kann eine Person unter die Planken greifen, ohne sich darüberzulehnen. Das Gelenk klemmt halb geöffnet." CR>)
  (<VERB? OPEN>
   <COND (,EBB-SLIP-6-USED <FSET ,EBB-SLIP-6-FIX ,OPENBIT> <TELL "Das Gelenk lässt sich jetzt leicht bewegen." CR>)
         (T <SETG EBB-SLIP-6-USED T> <FSET ,EBB-SLIP-6-FIX ,OPENBIT> <TELL "Du richtest das Gelenk gerade. Darin klemmt ein Stück Wolle, in der Farbe der Decken auf der Fähre und nicht des Mantels des Wärters." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-SLIP-6-FIX ,OPENBIT> <FCLEAR ,EBB-SLIP-6-FIX ,OPENBIT>
          <TELL "Geschlossen: " D ,EBB-SLIP-6-FIX "." CR>)
         (T <TELL "Schon geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das ist eine Rückholkette. Sie hätte über dem Boot geklappert, hinter den Rettungskräften, als sie zurückkehrten." CR>)
  (<VERB? LISTEN>
   <COND (,EBB-SLIP-7-USED <TELL "Der Rhythmus ist nie ganz so schnell, wie du ihn in Erinnerung hast." CR>)
         (T <SETG EBB-SLIP-7-USED T> <TELL "Die Kette wiederholt ein doppeltes Klicken und macht dann eine Pause. Zwischen dem Ruf von der Fähre und diesem Geräusch blieb Zeit, bis drei zu zählen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das Gitter ist nicht das Seetor. Es schützt eine landseitige Notentriegelung; die Sperrklinke weiter oben hielt sie fest." CR>)
  (<VERB? PUSH>
   <COND (,EBB-SLIP-8-USED <TELL "Die Notfallskizze liegt noch in der trockenen Wand." CR>)
         (<NOT ,EBB-SLIP-2-USED> <TELL "Das Rückholseil hält das Gitter geschlossen. Weiter oben hält etwas die Spannung aufrecht." CR>)
         (T <SETG EBB-SLIP-8-USED T> <TELL "Das Gitter gleitet in die trockene Wand. Eine eingeritzte Skizze zeigt, dass das Rettungsboot zweimal zum verlorenen Liegeplatz hinüberfuhr, nicht nur einmal wie im offiziellen Zählblatt." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-8-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Schwarzes Wasser ist durch ein Schiebegitter zu sehen. Im Süden liegt die Kettenkammer, im Westen die Rückkehrstufen." CR>
  <COND (,EBB-SLIP-8-USED <TELL "Der geöffnete Weg führt im Norden zu den Stufen der Bootsrampe." CR>)
        (T <TELL "Der Weg zu den Stufen der Bootsrampe im Norden ist geschlossen." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-SLIP-9-FIX-F ()
 <COND
  (<AND <VERB? GIVE> <EQUAL? ,PRSI ,EKIT>>
   <COND (,EBB-KEEPSAKE-GIVEN <TELL "Kit schließt deine Finger wieder um den Knopf, statt ihn zu nehmen." CR>)
         (<NOT ,EBB-KEEPSAKE-MATCHED> <TELL "Kit betrachtet den Faden, greift aber nicht danach. „Finde zuerst heraus, wohin er gehört.“" CR>)
         (T <SETG EBB-KEEPSAKE-GIVEN T>
            <TELL "Kit greift nach dem Knopf und drückt ihn dir dann wieder in die Hand. „Behalte ihn. Er macht den Mantel jetzt nicht mehr schwerer.“" CR>)>)
  (<VERB? EXAMINE SEARCH> <TELL "Der Knopf ist zu klein für den Mantel eines Wärters und trägt auf der Unterseite dunkelblauen Faden." CR>)
  (<VERB? RUB>
   <COND (,EBB-SLIP-9-USED <TELL "Daneben ist Platz für einen zweiten Knopf; du lässt ihn frei." CR>)
         (T <SETG EBB-SLIP-9-USED T> <SCORE-UPD 5> <TELL "Du legst einen Finger auf den Faden. Die Rettungskräfte fanden jemanden, der klein genug war, um diesen Knopf zu tragen, auch wenn am Ufer nie jemand seinen Namen nannte." CR>)>)
  (T <RFALSE>)>>

; The ticket shore
<GLOBAL EBB-FARE-1-USED <>>
<GLOBAL EBB-FARE-2-USED <>>
<GLOBAL EBB-FARE-3-USED <>>
<GLOBAL EBB-FARE-4-USED <>>
<GLOBAL EBB-FARE-5-USED <>>
<GLOBAL EBB-FARE-6-USED <>>
<GLOBAL EBB-FARE-7-USED <>>
<GLOBAL EBB-FARE-8-USED <>>
<GLOBAL EBB-FARE-9-USED <>>
<ROUTINE EBB-FARE-1-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Der unterste Streifen ist die Fahrgeldleiste. Erwachsene konnten darübergreifen; ein Kind musste das Geld durch den Handspalt reichen." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,EBB-FARE-1-USED <TELL "Die Leiste sitzt am Spalt nie ganz gerade." CR>)
         (T <SETG EBB-FARE-1-USED T> <TELL "Sieben Daumenspuren biegen den Rand am Spalt nach außen. Hier wurde bezahlt; niemand wollte sich vor dem Fahrgeld drücken." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Zange stanzt für jede Kinderfahrkarte eine andere Form. Im Gegenstück ist noch schwach ein halb abgeriebener Halbmond zu erkennen." CR>)
  (<VERB? PUSH>
   <COND (,EBB-FARE-2-USED <TELL "Der Halbmond hebt sich noch immer sauber vom Staub ab." CR>)
         (T <SETG EBB-FARE-2-USED T> <TELL "Die Zange drückt einen Halbmond in den Staub auf dem Bord. Die Person, die die andere Hälfte dieses Halbmonds aufbewahrte, hatte bezahlt." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Hinter dem Schirm konnten kleine Menschen den Steg hören, ohne das aufgewühlte Wasser darunter zu sehen." CR>)
  (<VERB? LISTEN>
   <COND (,EBB-FARE-3-USED <TELL "Als du aufhörst zu zählen, wird es im Unterstand still." CR>)
         (T <SETG EBB-FARE-3-USED T> <TELL "Du hörst Stimmen aus dem Unterstand: zwei Erwachsene sprechen über das Wetter, ein Kind zählt Münzen, ohne um Hilfe zu bitten." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-4-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Hier hing einst jede Fahrkarte an ihrem Loch; der Haken bewahrte die Reihenfolge, in der die Menschen an Bord gingen." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,EBB-FARE-4-USED <TELL "Der Abdruck der kurzen Fahrkarte ist noch immer zwischen den beiden längeren zu sehen." CR>)
         (<NOT ,EBB-FARE-2-USED> <TELL "Der winzige Halbmond lässt sich kaum von einer Beschädigung unterscheiden. Ohne einen bekannten Abdruck zum Vergleich könnte die Spur alles Mögliche sein." CR>)
         (T <SETG EBB-FARE-4-USED T> <TELL "Zwischen zwei Fahrkarten für Erwachsene hing eine kurze. Ihre Öffnung passt zur Zange: ein Halbmond für ein Kind, kein Riss im Papier." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das Schulboot war näher am Ufer vertäut, damit kleine Fahrgäste ohne Sprung einsteigen konnten." CR>)
  (<VERB? MOVE>
   <COND (,EBB-FARE-5-USED <TELL "Das hinzugefügte Glied glänzt ein wenig heller als die übrigen." CR>)
         (T <SETG EBB-FARE-5-USED T> <TELL "Die Kette gibt genau um ein Glied nach. Jemand nahm sich die Zeit, dieses Glied einzufügen, damit das letzte Kind an Bord den Ring erreichen konnte." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Es zählt Drehungen statt Menschen. Durch die kleine Dienstöffnung an der Seite kann der Wärter gehen, ohne erfasst zu werden." CR>)
  (<VERB? TURN SPIN>
   <COND (,EBB-FARE-6-USED <TELL "Der Zähler trägt eine neue Kerbe im Holz, hat dir aber nichts verraten, was er nicht weiß." CR>)
         (T <SETG EBB-FARE-6-USED T> <TELL "Er erfasst deine Hand, doch die Dienstöffnung zählt er nicht. Die Regeln erfassten nie die Person, die zurückging, um jemand anderem zu helfen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-6-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der Holzzähler tickt mit höflicher, beinahe erschöpfter Stimme. Im Westen führt der Weg zum Liegeplatz der Schulfähre." CR>
  <COND (,EBB-FARE-4-USED <TELL "Der geöffnete Weg führt im Norden zum Absatz bei Niedrigwasser." CR>)
        (T <TELL "Der Weg zum Absatz bei Niedrigwasser im Norden ist geschlossen." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-FARE-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Sie weisen auf dem kürzesten trockenen Weg zum Häuschen; keiner führt zu einem Versteck vor dem Fahrkartensammler." CR>)
  (<VERB? RUB>
   <COND (,EBB-FARE-7-USED <TELL "Der kürzeste trockene Weg ist noch immer leicht zu erkennen." CR>)
         (T <SETG EBB-FARE-7-USED T> <TELL "Ein Pfeil hinterlässt eine Schicht Schieferstaub: Jemand hat ihn zweimal nachgezogen und stand im Regen, damit auch die letzte Person ihn sehen konnte." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Der Becher fängt das Tropfwasser direkt hinter dem Sitz auf, der für den letzten Fahrgast des Tages freigehalten wurde." CR>)
  (<VERB? KNOCK>
   <COND (,EBB-FARE-8-USED <TELL "Du klopfst kein zweites Mal dagegen." CR>)
         (T <SETG EBB-FARE-8-USED T> <TELL "Der Becher antwortet mit demselben Ton, den dein Küchenbecher voll angeschlagen hätte. Du erinnerst dich, wie Kit versuchte, die beiden Töne zur Deckung zu bringen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die im Spalt sichtbare Ecke scheint leer; von hier lassen sich weder Name noch Betrag lesen." CR>)
  (<VERB? MOVE>
   <COND (,EBB-FARE-9-USED <TELL "Du trägst den Beweis in deiner Erinnerung und schiebst das zerbrechliche Papier wieder hinter den Stein." CR>)
         (<NOT ,EBB-FARE-4-USED> <TELL "Du könntest es zerstören, wenn du blind daran ziehst. Untersuche den Zählhaken am Anlegebalken, um zu sehen, in welchem Winkel eine kurze Fahrkarte hängt." CR>)
         (T <SETG EBB-FARE-9-USED T> <SCORE-UPD 5> <TELL "Der Kartenrest gleitet heraus; auf der innersten Seite ist er trocken. Ein Halbmond und daneben das Zeichen des Sammlers für eine vollständig bezahlte Fahrt." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Vom Absatz bei Niedrigwasser erreichst du die steife Ecke eines Fahrkartenrests, der zwischen zwei Steinen steckt. Oben liegt das Fährendach; ein niedriger Türstein führt im Westen zum äußeren Wasserlauf." CR>
  <COND (,EBB-FARE-4-USED <TELL "Der geöffnete Weg führt im Süden zum Drehkreuz des Wärters." CR>)
        (T <TELL "Der Weg zum Drehkreuz des Wärters im Süden ist geschlossen." CR>)>
  <RTRUE>)>>

; The keeper's quarters
<GLOBAL EBB-KEEP-1-USED <>>
<GLOBAL EBB-KEEP-2-USED <>>
<GLOBAL EBB-KEEP-3-USED <>>
<GLOBAL EBB-KEEP-4-USED <>>
<GLOBAL EBB-KEEP-5-USED <>>
<GLOBAL EBB-KEEP-6-USED <>>
<GLOBAL EBB-KEEP-7-USED <>>
<GLOBAL EBB-KEEP-8-USED <>>
<GLOBAL EBB-KEEP-9-USED <>>
<ROUTINE EBB-KEEP-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Schatten der beiden untersten Haken sind gleich breit. Hier hätten zwei kleine Mäntel getrocknet, keiner davon geliehen." CR>)
  (<VERB? RUB>
   <COND (,EBB-KEEP-1-USED <TELL "An den Enden sind keine Splitter mehr." CR>)
         (T <SETG EBB-KEEP-1-USED T> <TELL "Beide Haken sind an den Enden glatt geworden. Du und Kit habt früher gemeinsam danach gegriffen und so getan, als könntet ihr durch das Holz das ganze Haus zum Klingen bringen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Der Ofen schließt eine eiserne Hülse um einen heißen Stein. Seine Feder funktioniert noch, obwohl kein Feuer brennt." CR>)
  (<VERB? OPEN>
   <COND (,EBB-KEEP-2-USED <FSET ,EBB-KEEP-2-FIX ,OPENBIT> <TELL "Die offene Hülse hat endlich begonnen abzukühlen." CR>)
         (T <SETG EBB-KEEP-2-USED T> <FSET ,EBB-KEEP-2-FIX ,OPENBIT> <TELL "Ein warmes Staubkorn fällt dir in die Hand. Der Wärter konnte einen Stein noch eine Stunde warm halten, nachdem das Feuer erloschen war." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-KEEP-2-FIX ,OPENBIT> <FCLEAR ,EBB-KEEP-2-FIX ,OPENBIT>
          <TELL "Geschlossen: " D ,EBB-KEEP-2-FIX "." CR>)
         (T <TELL "Schon geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das Schiffchen hält zwei Enden desselben blauen Fadens: Kein Flicken hätte fertig werden können, ohne beide Enden unter demselben Stich zu verbinden." CR>)
  (<VERB? MOVE>
   <COND (,EBB-KEEP-3-USED <TELL "Beide losen Enden hängen jetzt bis zum Boden." CR>)
         (T <SETG EBB-KEEP-3-USED T> <TELL "Du ziehst ein Ende los, und das andere fällt herab. Diese Arbeit wurde mittendrin aufgegeben; sie ist nicht der Rest eines misslungenen Versuchs." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Kein Flicken wiederholt sich. Ein kleines Quadrat im Blau der Fähre wurde aufgenäht, bevor das braune Quadrat darüber auszufransen begann." CR>)
  (<VERB? OPEN>
   <COND (,EBB-KEEP-4-USED <FSET ,EBB-KEEP-4-FIX ,OPENBIT> <TELL "Die Ecken bleiben oben, wo ein Kind einen Namen nachfahren könnte." CR>)
         (T <SETG EBB-KEEP-4-USED T> <FSET ,EBB-KEEP-4-FIX ,OPENBIT> <TELL "Du schlägst die Falte auf und streichst sie glatt. In den Ecken stehen die Namen zweier Kinder und das Datum, an dem der Wärter beide aufnahm." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-KEEP-4-FIX ,OPENBIT> <FCLEAR ,EBB-KEEP-4-FIX ,OPENBIT>
          <TELL "Geschlossen: " D ,EBB-KEEP-4-FIX "." CR>)
         (T <TELL "Schon geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das ist der Riegel eines Fensters, das einst auf eine bemalte Tafel blickte, nicht nach draußen." CR>)
  (<VERB? OPEN>
   <COND (,EBB-KEEP-5-USED <FSET ,EBB-KEEP-5-FIX ,OPENBIT> <TELL "Das kleine gemalte Boot ist nicht beleuchtet, aber unverkennbar." CR>)
         (T <SETG EBB-KEEP-5-USED T> <FSET ,EBB-KEEP-5-FIX ,OPENBIT> <TELL "Der Riegel schwingt nach innen. Jemand hat ein Boot unter den Verschluss gemalt und wusste, dass ein Kind es nur beim Öffnen des Fensters sehen würde." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-KEEP-5-FIX ,OPENBIT> <FCLEAR ,EBB-KEEP-5-FIX ,OPENBIT>
          <TELL "Geschlossen: " D ,EBB-KEEP-5-FIX "." CR>)
         (T <TELL "Schon geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-5-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der runde Riegel lässt jedes Mal, wenn er sich im Rahmen bewegt, einen winzigen Punkt orangefarbenen Lichts durch. Unten liegt das gemeinsame Bett." CR>
  <COND (,EBB-KEEP-8-USED <TELL "Der geöffnete Weg führt im Norden zum Schreibtisch des Wärters." CR>)
        (T <TELL "Der Weg zum Schreibtisch des Wärters im Norden ist geschlossen." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-KEEP-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "In dieser Klemme wurde ein Absatz repariert, aber die kleine Schraube ist noch nicht ganz herumgedreht." CR>)
  (<VERB? TURN SPIN>
   <COND (,EBB-KEEP-6-USED <TELL "Die Klemme scheint nicht mehr so klein wie zuvor." CR>)
         (T <SETG EBB-KEEP-6-USED T> <TELL "Die Schraube gibt einen dünnen Sohlenstreifen frei. Du erkennst die abgeplatzte Kante: Sie verursachte eine Pause bei jedem zweiten Schritt, den du hier gehört hast: " D ,ECAUSE ,PERIOD>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Truhe hat einen Deckel und zwei Schlitze, damit auch an einen nassen Mantel Luft kommt." CR>)
  (<VERB? OPEN>
   <COND (,EBB-KEEP-7-USED <FSET ,EBB-KEEP-7-FIX ,OPENBIT> <TELL "Du hast die Bündel nicht angerührt." CR>)
         (T <SETG EBB-KEEP-7-USED T> <FSET ,EBB-KEEP-7-FIX ,OPENBIT> <TELL "Darin liegen zwei Bündel, auf dieselbe Weise gefaltet. Eines ist vom Salz steif geworden; das andere kann noch von der Person geöffnet werden, die es gepackt hat." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-KEEP-7-FIX ,OPENBIT> <FCLEAR ,EBB-KEEP-7-FIX ,OPENBIT>
          <TELL "Geschlossen: " D ,EBB-KEEP-7-FIX "." CR>)
         (T <TELL "Schon geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Einst leitete es die Wärme der Küche durch die hohle Wand nach oben. Um etwas hindurchzuschicken, müsste es irgendwo unten warm sein." CR>)
  (<VERB? MOVE>
   <COND (,EBB-KEEP-8-USED <TELL "Die Klappe bleibt zur abkühlenden Wand hin geöffnet." CR>)
         (<NOT ,EBB-KEEP-2-USED> <TELL "Die Wand ist kalt. Seit langer Zeit hat nichts diese Steine erwärmt." CR>)
         (T <SETG EBB-KEEP-8-USED T> <TELL "Einmal steigt Wärme vom Stein im Abendzimmer durch die Wand auf. Im Ruß wird eine Zeile lesbar: Der Wärter wollte, dass an jenem Tag beide Kinder nach Hause kamen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Seine Schrauben wurden mehrfach übermalt. Zwischen ihnen ist Platz für zwei Namen." CR>)
  (<VERB? RUB>
   <COND (,EBB-KEEP-9-USED <TELL "Der zweite Platz auf dem Namensschild bleibt frei." CR>)
         (<NOT ,EBB-KEEP-8-USED> <TELL "Das Salz sitzt fest. Selbst mit deinen Fingernägeln kannst du es nicht lösen." CR>)
         (T <SETG EBB-KEEP-9-USED T> <SCORE-UPD 5> <TELL "Du wischst das Salz des Zimmers fort. Der zweite Name wurde von einer anderen, aber nicht weniger sorgfältigen Hand geschrieben." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Das emaillierte Namensschild fängt knapp hinter der Schreibtischkante ein Rechteck grauen Lichts auf. Im Osten führt der Weg zur schmalen Feuertreppe." CR>
  <COND (,EBB-KEEP-8-USED <TELL "Der geöffnete Weg führt im Süden zum Rundfensterzimmer." CR>)
        (T <TELL "Der Weg zum Rundfensterzimmer im Süden ist geschlossen." CR>)>
  <RTRUE>)>>

; The pantry of first aid
<GLOBAL EBB-AID-1-USED <>>
<GLOBAL EBB-AID-2-USED <>>
<GLOBAL EBB-AID-3-USED <>>
<GLOBAL EBB-AID-4-USED <>>
<GLOBAL EBB-AID-5-USED <>>
<GLOBAL EBB-AID-6-USED <>>
<GLOBAL EBB-AID-7-USED <>>
<GLOBAL EBB-AID-8-USED <>>
<GLOBAL EBB-AID-9-USED <>>
<ROUTINE EBB-AID-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Auf dem Deckel steht nur, dass er trocken zurückgebracht werden muss. Gewichts- oder Maßangaben fehlen." CR>)
  (<VERB? OPEN>
   <COND (,EBB-AID-1-USED <FSET ,EBB-AID-1-FIX ,OPENBIT> <TELL "Du lässt das trockene Leinen gefaltet dort, wo du es gefunden hast." CR>)
         (T <SETG EBB-AID-1-USED T> <FSET ,EBB-AID-1-FIX ,OPENBIT> <TELL "Das Gefäß enthält drei vollkommen trockene Leinenstreifen. Der Wärter ließ die Kinder dieses Regal mit dem Rücken zum Herd durch Tasten kennenlernen." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-AID-1-FIX ,OPENBIT> <FCLEAR ,EBB-AID-1-FIX ,OPENBIT>
          <TELL "Geschlossen: " D ,EBB-AID-1-FIX "." CR>)
         (T <TELL "Schon geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-2-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Drei Markierungen in der Schöpfkelle messen Trinkwasser, Waschwasser und eine Menge, die zu klein ist, um in einem Boot zu verschütten." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,EBB-AID-2-USED <TELL "Der Kratzer ist viel zu flach, um als Maß zu dienen." CR>)
         (T <SETG EBB-AID-2-USED T> <TELL "Du findest eine vierte Markierung am Griff: die Vorstellung eines Kindes, wie viel Tee nötig wäre, damit es allen dreien besser geht." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Kiste hat zwei Leisten. Die innere hält das feuchte Salz von der Reserve fern." CR>)
  (<VERB? OPEN>
   <COND (,EBB-AID-3-USED <FSET ,EBB-AID-3-FIX ,OPENBIT> <TELL "Das trockene Salz knirscht unter der Leiste." CR>)
         (T <SETG EBB-AID-3-USED T> <FSET ,EBB-AID-3-FIX ,OPENBIT> <TELL "Die Reserveseite ist voll. Wer die Helfenden in jener Nacht versorgte, benutzte eigenes Küchensalz, statt auf die Ausgabe der Station zu warten." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-AID-3-FIX ,OPENBIT> <FCLEAR ,EBB-AID-3-FIX ,OPENBIT>
          <TELL "Geschlossen: " D ,EBB-AID-3-FIX "." CR>)
         (T <TELL "Schon geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Ein Rand ist mit Segelgarn doppelt gelegt. Dasselbe Handtuch hätte sich ohne Zerschneiden zu einer Armschlinge machen lassen." CR>)
  (<VERB? MOVE>
   <COND (,EBB-AID-4-USED <TELL "Der Knoten ist noch lose; ihn wieder zu binden, würde einen Augenblick dauern." CR>)
         (T <SETG EBB-AID-4-USED T> <TELL "Du löst einen kleinen Knoten und siehst, dass das Handtuch bereits als Schlinge für einen linken Arm gebunden war – so, wie Kit seinen Arm hielt, als er nach Hause kam." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Es wurde immer wieder um etwas Kleines mit zwei runden Ecken gefaltet." CR>)
  (<VERB? OPEN>
   <COND (,EBB-AID-5-USED <FSET ,EBB-AID-5-FIX ,OPENBIT> <TELL "Der Beleg kommt zurück zwischen die Falten." CR>)
         (T <SETG EBB-AID-5-USED T> <FSET ,EBB-AID-5-FIX ,OPENBIT> <TELL "Darin liegt ein glatt gepresster Kantinenbeleg für Tee, der den Rettungskräften geschickt wurde: Sie kamen frierend nach Hause, ob das Zählblatt eine Rettung festhielt oder nicht." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-AID-5-FIX ,OPENBIT> <FCLEAR ,EBB-AID-5-FIX ,OPENBIT>
          <TELL "Geschlossen: " D ,EBB-AID-5-FIX "." CR>)
         (T <TELL "Schon geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-5-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Eine braune Verpackung liegt flach am dunklen Holz des Schranks. Im Osten führt der Weg zur Handtuchnische." CR>
  <COND (,EBB-AID-8-USED <TELL "Der geöffnete Weg führt im Süden zum Waschraum der Erste-Hilfe-Station." CR>)
        (T <TELL "Der Weg zum Waschraum der Erste-Hilfe-Station im Süden ist geschlossen." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-AID-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Der tiefe Schnitt verläuft in einem Winkel, der zu einem Kind passt; jemand hat die Stelle markiert, damit die Finger aus dem Weg bleiben." CR>)
  (<VERB? RUB>
   <COND (,EBB-AID-6-USED <TELL "Es gibt kein Brot zurechtzurücken, also tust du es nicht." CR>)
         (T <SETG EBB-AID-6-USED T> <TELL "Du findest die Kerbe mit der Fingerspitze und erinnerst dich, wie Kit erklärte, die verbrannten Hälften gehörten immer ihm. Sich abzuwechseln war hier einmal ein Vergnügen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Es enthält jetzt keine Medizin mehr. Der Verschluss wurde für einen Einsatz im Sturm festgebunden." CR>)
  (<VERB? LISTEN>
   <COND (,EBB-AID-7-USED <TELL "Die Warnung klappert erneut, unmissverständlich." CR>)
         (T <SETG EBB-AID-7-USED T> <TELL "Das Geräusch ist nicht Glas auf Holz. Jemand ließ eine Nadel im Fläschchen zurück, um die nächste Person zu warnen, dass niemand es nachgefüllt hatte." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das Becken lässt sich zu einer sauberen Ablage hochklappen. Dort bliebe das trockene Leinen über dem stehenden Wasser." CR>)
  (<VERB? PUSH>
   <COND (,EBB-AID-8-USED <TELL "Die saubere Ablage ist bereit, und die Kreideliste ist lesbar." CR>)
         (<NOT ,EBB-AID-1-USED> <TELL "Es ergibt keinen Sinn, eine Ablage für nasses Leinen hochzuklappen. Sieh beim trockenen Vorratskrug nach, was das Leinengefäß enthält." CR>)
         (T <SETG EBB-AID-8-USED T> <TELL "Das Becken rastet aufrecht ein. Darunter hat jemand die Helferliste mit Kreide notiert; hinter dem Namen des Wärters stehen drei Häkchen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-8-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Ein viel benutzter Wasserhahn hängt über dem hochklappbaren Becken. Die Arzneinische liegt im Osten, der Schrank für Leihgaben darunter." CR>
  <COND (,EBB-AID-8-USED <TELL "Der geöffnete Weg führt im Norden zum Verbandstoffschrank." CR>)
        (T <TELL "Der Weg zum Verbandstoffschrank im Norden ist geschlossen." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-AID-9-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Seine Hülle wurde über eine Verleihnummer genäht, nicht über den Namen einer Person." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,EBB-AID-9-USED <TELL "Die kleine Verleihanweisung ist noch lesbar." CR>)
         (<NOT ,EBB-AID-8-USED> <TELL "Sieh im Waschraum der Erste-Hilfe-Station nach, wer die saubere Schicht hatte, bevor du rätst, wer diese Feldflasche zurückließ." CR>)
         (T <SETG EBB-AID-9-USED T> <SCORE-UPD 5> <TELL "Du drehst die Hülle weit genug, um die Notiz des Wärters zu lesen: Verleihen, ohne zuerst nach dem Namen zu fragen. Zwei Hände nahmen in jener Nacht dieselbe Feldflasche mit hinaus." CR>)>)
  (T <RFALSE>)>>

; The station wire
<GLOBAL EBB-WIRE-1-USED <>>
<GLOBAL EBB-WIRE-2-USED <>>
<GLOBAL EBB-WIRE-3-USED <>>
<GLOBAL EBB-WIRE-4-USED <>>
<GLOBAL EBB-WIRE-5-USED <>>
<GLOBAL EBB-WIRE-6-USED <>>
<GLOBAL EBB-WIRE-7-USED <>>
<GLOBAL EBB-WIRE-8-USED <>>
<GLOBAL EBB-WIRE-9-USED <>>
<ROUTINE EBB-WIRE-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Ein Sprechrohr zum Nachrichtenraum. Eine Zugschnur verhindert, dass es einen lauten Ton in die Küche trägt." CR>)
  (<VERB? LISTEN>
   <COND (,EBB-WIRE-1-USED <TELL "Das Rohr gibt dem Wind eine Kehle." CR>)
         (T <SETG EBB-WIRE-1-USED T> <TELL "Zweimal hörst du Atem durch das Rohr, bevor jemand spricht. Wer am anderen Ende wartete, lauschte auf einen Namen, nicht auf eine Warnglocke." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Nasse Signalformulare werden zwischen zwei Leisten gelegt und dort gelassen. Eine unbeobachtete Änderung müsste warten, bis die Tinte trocken ist." CR>)
  (<VERB? MOVE>
   <COND (,EBB-WIRE-2-USED <TELL "Der kleine Satz hat sein Papier überdauert." CR>)
         (T <SETG EBB-WIRE-2-USED T> <TELL "Du spreizt die Leisten. Ein altes Formular hat nur den letzten Satz auf das Holz übertragen: Namen ans Ufer zurückmelden." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Spule wurde nach der Verbindungsstelle rückwärts gewickelt. Dieses Ende hätte ein Signal vom Ufer ins Haus getragen, nicht hinaus aufs Meer." CR>)
  (<VERB? TURN SPIN>
   <COND (,EBB-WIRE-3-USED <TELL "Die abgewickelte Wicklung zeigt, woher die Leitung kam." CR>)
         (T <SETG EBB-WIRE-3-USED T> <TELL "Du verfolgst das Ende eine halbe Umdrehung lang. Sie hätten am Ufer nachfragen können, ob alle Namen gezählt worden waren, selbst nachdem man ihnen befohlen hatte, die Suche einzustellen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Relaisfeder kann einen Impuls übertragen, wenn die Leitung vom Ufer richtig durch die weiße Spule gewickelt ist." CR>)
  (<VERB? WIND>
   <COND (,EBB-WIRE-4-USED <TELL "Die Feder ist aufgezogen. Ihre eine winzige Antwort genügte." CR>)
         (<NOT ,EBB-WIRE-3-USED> <TELL "Dieses Ende kann nicht blind ein Signal empfangen; folge dem Draht zur Porzellanspule und richte die Zuführung ein." CR>)
         (T <SETG EBB-WIRE-4-USED T> <TELL "Du ziehst sie auf, und ein kleiner Messingfinger klopft zurück. Seit der letzten Fähre hängt eine unbeantwortete Wiederholung in der Feder." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Mit der Platte wurden Nachrichten spiegelverkehrt geprägt, damit ein Lehrling ein Formular aufnehmen konnte, ohne den Namen zu sehen." CR>)
  (<VERB? TURN SPIN>
   <COND (,EBB-WIRE-5-USED <TELL "Die vorformulierte Verneinung ist noch immer in die Platte vertieft." CR>)
         (T <SETG EBB-WIRE-5-USED T> <TELL "Mit einer spiegelnden Fläche ist die Rückseite gut lesbar: Schon bevor jemand hätte zählen können, wurde eine Nachricht vorbereitet, die für jene Nacht eine Kinderfahrkarte verneinte." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-5-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Ein Kupfernegativ liegt mit der beschädigten Seite zur Decke. Im Süden führt der Weg zur Drahtbank." CR>
  <COND (,EBB-WIRE-4-USED <TELL "Der geöffnete Weg führt im Osten zum Relaisgang." CR>)
        (T <TELL "Der Weg zum Relaisgang im Osten ist geschlossen." CR>)>
  <COND (,EBB-PUMP-6-USED <TELL "Ein offener Durchgang führt hinab zum Ablaufschlitz." CR>)
        (T <TELL "Der Weg hinab zum Ablaufschlitz ist geschlossen." CR>)>
  <RTRUE>)>>

<ROUTINE EBB-WIRE-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das gebogene Ende diente dazu, an der Leitung zu lauschen, wenn die Erwachsenen dich baten, nicht im Weg zu stehen." CR>)
  (<VERB? LISTEN>
   <COND (,EBB-WIRE-6-USED <TELL "Du lässt die Spitze des Hörrohrs zum Boden sinken." CR>)
         (T <SETG EBB-WIRE-6-USED T> <TELL "Du hörst, wie das Kind einmal an der Leitung kratzt und dann innehält. Jemand anderes hat den Hörer bereits abgehoben, ohne es dem Kind zu sagen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Diese Sicherung stützt einen feuchten Stromkreis. Wäre sie ausgefallen, hätte jemand die Uhrzeit an die Kerbe geschrieben." CR>)
  (<VERB? RUB>
   <COND (,EBB-WIRE-7-USED <TELL "Es hat keinen Zweck, noch einmal mit dem Daumen darüberzufahren." CR>)
         (T <SETG EBB-WIRE-7-USED T> <TELL "Die Kerbe ist noch rau. Es gibt weder eine Markierung noch einen Bruch. Was auch immer die Antwort aufhielt, eine defekte Sicherung war es nicht." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Ein Empfänger wurde nur aufgezogen gehalten, solange jemand antwortete: Er hätte Geräusch vor einer Stille aufzeichnen müssen, keine bewusste Antwort." CR>)
  (<VERB? WIND>
   <COND (,EBB-WIRE-8-USED <TELL "Die Wiederholung ist ins Wachs zurückgekehrt, aber du erinnerst dich, wie die Stimme Atem holte." CR>)
         (<NOT ,EBB-WIRE-4-USED> <TELL "Der Empfänger hat keinen Impuls übrig. Ziehe das Federrelais an der Drahtbank auf." CR>)
         (T <SETG EBB-WIRE-8-USED T> <TELL "Der Empfänger spielt die unbeantwortete Wiederholung: „Kit hat bezahlt, Kit hat bezahlt.“ Beim zweiten Mal beginnt das dritte Wort nach einem scharfen Atemzug." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-8-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Flache Spuren zeichnen sich auf dem Wachsempfänger ab. Stufen führen zum Absatz des Lehrlings hinab; im Norden liegt der Signalrücklauf." CR>
  <COND (,EBB-WIRE-4-USED <TELL "Der geöffnete Weg führt im Westen zum Kupferschreibtisch." CR>)
        (T <TELL "Der Weg zum Kupferschreibtisch im Westen ist geschlossen." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-WIRE-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Klammer hält einen unbeschrifteten Streifen unter ihrer Backe fest. Wind oder ein Zufall könnten sie von dieser Seite nie öffnen." CR>)
  (<VERB? OPEN>
   <COND (,EBB-WIRE-9-USED <FSET ,EBB-WIRE-9-FIX ,OPENBIT> <TELL "Die alte Antwort steckt noch sicher unter ihrer Klammer." CR>)
         (<NOT ,EBB-WIRE-8-USED> <TELL "Die Klammer hält fest. Etwas antwortete auf diesen Ruf, aber du hast es noch nicht gehört." CR>)
         (T <SETG EBB-WIRE-9-USED T> <SCORE-UPD 5> <FSET ,EBB-WIRE-9-FIX ,OPENBIT> <TELL "Du hebst die Klammer und siehst die ursprüngliche Antwort: Sie wurde durchgestrichen, weil sie bewies, dass eine minderjährige Person bezahlt hatte und unbeaufsichtigt an Bord gegangen war." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-WIRE-9-FIX ,OPENBIT> <FCLEAR ,EBB-WIRE-9-FIX ,OPENBIT>
          <TELL "Geschlossen: " D ,EBB-WIRE-9-FIX "." CR>)
         (T <TELL "Schon geschlossen." CR>)>)
  (T <RFALSE>)>>

; Below the floor
<GLOBAL EBB-PUMP-1-USED <>>
<GLOBAL EBB-PUMP-2-USED <>>
<GLOBAL EBB-PUMP-3-USED <>>
<GLOBAL EBB-PUMP-4-USED <>>
<GLOBAL EBB-PUMP-5-USED <>>
<GLOBAL EBB-PUMP-6-USED <>>
<GLOBAL EBB-PUMP-7-USED <>>
<GLOBAL EBB-PUMP-8-USED <>>
<GLOBAL EBB-PUMP-9-USED <>>
<ROUTINE EBB-PUMP-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "An der Kette lässt sich der Schwimmer auch bei vollem Sumpf heben; damit konnte man den Alarm ohne steigendes Wasser testen." CR>)
  (<VERB? MOVE>
   <COND (,EBB-PUMP-1-USED <TELL "Der Schwimmer ist ohne Zittern abgesunken." CR>)
         (T <SETG EBB-PUMP-1-USED T> <TELL "Der Schwimmer springt hoch, und im Osten ertönt ein trockenes Klicken. Jemand hatte hier einen funktionierenden Alarm hinterlassen, wie oft auch das Gegenteil behauptet wurde." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Dort, wo der Sumpfschwimmer die Leitung prüft, lässt sich das Ventil ganz anheben. Andernfalls würde seine Manschette Luft ziehen und nie Wasser fördern." CR>)
  (<VERB? OPEN>
   <COND (,EBB-PUMP-2-USED <FSET ,EBB-PUMP-2-FIX ,OPENBIT> <TELL "Die Kappe ist oben, und das Leder hält." CR>)
         (<NOT ,EBB-PUMP-1-USED> <TELL "Prüfe den Schwimmer an den Sumpfstufen; ohne sein Klicken kannst du nicht erkennen, ob dieses Ventil hält." CR>)
         (T <SETG EBB-PUMP-2-USED T> <FSET ,EBB-PUMP-2-FIX ,OPENBIT> <TELL "Die Ledermanschette spannt sich um eine Ansammlung von Schlick aus dem Vorjahr. Von der trockenen Seite hätte man sie in Sekunden entfernen können." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-PUMP-2-FIX ,OPENBIT> <FCLEAR ,EBB-PUMP-2-FIX ,OPENBIT>
          <TELL "Geschlossen: " D ,EBB-PUMP-2-FIX "." CR>)
         (T <TELL "Schon geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das Wasser steht heute Nacht niedriger als der Stand, bei dem der Boden laut Meldung unpassierbar war. Die Farbe einer Markierung darüber enthält ein anderes Bindemittel." CR>)
  (<VERB? RUB>
   <COND (,EBB-PUMP-3-USED <TELL "Nur die alte Pegelmarke sieht jetzt noch aus, als gehöre sie zur Wand." CR>)
         (T <SETG EBB-PUMP-3-USED T> <TELL "Die neue Markierung löst sich als Pulver. Jemand ging mit trockenen Stiefeln über die Bretter und meldete später, bis zur Hüfte im Wasser gestanden zu haben." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das schmale Ende wurde absichtlich gebogen, damit es Schrauben von der trockenen Seite aus erreicht, ohne dass jemand durchs Wasser waten muss." CR>)
  (<VERB? MOVE>
   <COND (,EBB-PUMP-4-USED <TELL "Du lässt den Schlüssel an der einen Schraube, auf die er passt." CR>)
         (T <SETG EBB-PUMP-4-USED T> <TELL "Er bewegt sich weit genug, um zu zeigen, dass die Schraube noch erreichbar ist. Niemand musste sein Leben riskieren, damit die unteren Lichter weiterbrannten." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Sein Schaft ist mit Salz überzogen. Der Stempel oben besagt, dass er bei angehobenem Ventil durch das Rohr geführt werden soll." CR>)
  (<VERB? PUSH>
   <COND (,EBB-PUMP-5-USED <TELL "Der Schwimmer bewegt sich leicht über seine ganze Höhe." CR>)
         (<NOT ,EBB-PUMP-2-USED> <TELL "Hebe das Hubventil am Pumpenfuß an; sonst ist das Rohr des Schwimmers noch voller eingeschlossener Luft." CR>)
         (T <SETG EBB-PUMP-5-USED T> <TELL "Der Schwimmer sinkt, bis eine Linie nassen Holzes deine Finger berührt. Dann steigt er wieder auf; eine leere Fähre hätte ebenso aufsteigen müssen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Klappe soll vom trockenen Weg aus angehoben werden. Selbst eine stärkere Strömung im Sumpf würde sie nicht festklemmen." CR>)
  (<VERB? MOVE>
   <COND (,EBB-PUMP-6-USED <TELL "Die Leitung durch das Entlastungsrohr bleibt offen." CR>)
         (<NOT ,EBB-PUMP-5-USED> <TELL "Der Schwimmer hält noch die Verriegelung der Klappe. Öffne das Hubventil und prüfe: " D ,EBB-PUMP-5-FIX ,PERIOD>)
         (T <SETG EBB-PUMP-6-USED T> <TELL "Die Wand öffnet sich zu einem Gang, der vom Entlastungsrohr beleuchtet wird. Der Fluchtweg war wenige Minuten nach dem Ruf trocken." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-7-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Das Netz fängt Dinge aus dem Entlastungsweg auf: gefaltetes Papier, kleine Knöpfe, fingernagelgroße Holzsplitter." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,EBB-PUMP-7-USED <TELL "Die Streifen sind zu sauber, um von einem gestrigen Anstrich zu stammen." CR>)
         (T <SETG EBB-PUMP-7-USED T> <TELL "Ein Splitter trägt zwei blaue Streifen von der Schulfähre. Das Wasser erreichte einen Teil des Hauses, den der offizielle Weg nicht erwähnt." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die bemalte Spitze zeigt fehlenden Luftzug an, keine Überschwemmung. Die falsche Pegelmarke und dieser kleine Wimpel konnten zusammen lügen, ohne ein einziges gefälschtes Dokument." CR>)
  (<VERB? RUB>
   <COND (,EBB-PUMP-8-USED <TELL "An der roten Spitze bewegt sich noch immer Luft." CR>)
         (T <SETG EBB-PUMP-8-USED T> <TELL "Das Tuch hebt sich jetzt im Luftzug. Du könntest den unteren Gang nutzen, um den Entlastungsweg zu prüfen, ohne auf der Treppe ein Geräusch zu machen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-8-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der lange Anzeiger ist nur am frei hängenden Ende rot. Im Süden führt der Weg zum Ablaufschlitz." CR>
  <COND (,EBB-PUMP-6-USED <TELL "Der geöffnete Weg führt im Osten zur Luke unter dem Haus." CR>)
        (T <TELL "Der Weg zur Luke unter dem Haus im Osten ist geschlossen." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-PUMP-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Ohne Luftzug dahinter sitzt die Dichtung fest. Die angehobene Klappe würde sie öffnen lassen; jemand hat einen Drehknopf angebracht, damit kein Schlüssel nötig ist." CR>)
  (<VERB? OPEN>
   <COND (,EBB-PUMP-9-USED <FSET ,EBB-PUMP-9-FIX ,OPENBIT> <TELL "Die Luke verbirgt keine neuen Geheimnisse; die dritte Lampe bleibt." CR>)
         (<NOT ,EBB-PUMP-6-USED> <TELL "Die Wandklappe sperrt noch immer die Luft hinter der Dichtung ab. Hebe sie an der Wandöffnung." CR>)
         (T <SETG EBB-PUMP-9-USED T> <SCORE-UPD 5> <FSET ,EBB-PUMP-9-FIX ,OPENBIT> <TELL "Durch die Luke kannst du den trockenen Entlastungsgang entlangsehen. Der Wärter hatte drei Lampen bereitgestellt: Jemand erwartete drei Menschen auf diesem Weg und nicht zwei." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-PUMP-9-FIX ,OPENBIT> <FCLEAR ,EBB-PUMP-9-FIX ,OPENBIT>
          <TELL "Geschlossen: " D ,EBB-PUMP-9-FIX "." CR>)
         (T <TELL "Schon geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Die Salzluke quietscht einmal, obwohl sich der ganze Raum unter dem Haus mit dem Meer bewegt. Oben führt der Weg zur Wandöffnung." CR>
  <COND (,EBB-PUMP-6-USED <TELL "Der geöffnete Weg führt im Westen zum Vorplatz des trockenen Ventils." CR>)
        (T <TELL "Der Weg zum Vorplatz des trockenen Ventils im Westen ist geschlossen." CR>)>
  <RTRUE>)>>

; Shore witness walk
<GLOBAL EBB-WITNESS-1-USED <>>
<GLOBAL EBB-WITNESS-2-USED <>>
<GLOBAL EBB-WITNESS-3-USED <>>
<GLOBAL EBB-WITNESS-4-USED <>>
<GLOBAL EBB-WITNESS-5-USED <>>
<GLOBAL EBB-WITNESS-6-USED <>>
<GLOBAL EBB-WITNESS-7-USED <>>
<GLOBAL EBB-WITNESS-8-USED <>>
<GLOBAL EBB-WITNESS-9-USED <>>
<ROUTINE EBB-WITNESS-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Kerbe wurde genau dort eingeschnitten, wo Zeugen am Ufer ein Kind mit beiden Händen am Geländer sehen konnten." CR>)
  (<VERB? RUB>
   <COND (,EBB-WITNESS-1-USED <TELL "Selbst auf der nassen Oberfläche ist zu erkennen, dass der Schnitt alt ist." CR>)
         (T <SETG EBB-WITNESS-1-USED T> <TELL "In der Kerbe liegt Salz, kein frisches Holz. Kit stand hier in einem Sturm, lange bevor er groß genug war, um die Glocke zu läuten." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-1-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der Daumennagel eines Kindes würde in die Kerbe im niedrigen Zeugengeländer passen. Im Westen liegt die Außengalerie, im Osten der zweite Absatz." CR>
  <COND (,EBB-WITNESS-7-USED <TELL "Der geöffnete Weg führt im Nordosten zum letzten Gang." CR>)
        (T <TELL "Der Weg zum letzten Gang im Nordosten ist geschlossen." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-WITNESS-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Gewichte an seinen Enden passen nicht zusammen. Jemand hat es oft von links gelesen, aber die rechte Ecke fest geschlossen gehalten." CR>)
  (<VERB? OPEN>
   <COND (,EBB-WITNESS-2-USED <FSET ,EBB-WITNESS-2-FIX ,OPENBIT> <TELL "Die rechte Ecke versucht immer wieder, sich einzurollen." CR>)
         (T <SETG EBB-WITNESS-2-USED T> <FSET ,EBB-WITNESS-2-FIX ,OPENBIT> <TELL "Rechts folgen zwei Namen auf den des Wärters: keine Amtspersonen, sondern zwei Nachbarn, die zuhören sollten, falls die Glocke zum Ufer erneut läutete." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-WITNESS-2-FIX ,OPENBIT> <FCLEAR ,EBB-WITNESS-2-FIX ,OPENBIT>
          <TELL "Geschlossen: " D ,EBB-WITNESS-2-FIX "." CR>)
         (T <TELL "Schon geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Wer in Stille Wache halten wollte, konnte mit diesem kleinen Schieber trotzdem um einen ununterbrochenen Lichtstrahl bitten." CR>)
  (<VERB? OPEN>
   <COND (,EBB-WITNESS-3-USED <FSET ,EBB-WITNESS-3-FIX ,OPENBIT> <TELL "Der kleine Schieber lässt Raum für ein stilles Licht." CR>)
         (T <SETG EBB-WITNESS-3-USED T> <FSET ,EBB-WITNESS-3-FIX ,OPENBIT> <TELL "Der Mechanismus macht überhaupt kein Geräusch. Das Haus bot immer eine Möglichkeit, es nur der Person zu sagen, die anwesend war." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-WITNESS-3-FIX ,OPENBIT> <FCLEAR ,EBB-WITNESS-3-FIX ,OPENBIT>
          <TELL "Geschlossen: " D ,EBB-WITNESS-3-FIX "." CR>)
         (T <TELL "Schon geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Hier hing einst ein Schal als Zeichen, dass jemand vermisst wurde; die Glocke konnte dasselbe lauter verkünden." CR>)
  (<VERB? MOVE>
   <COND (,EBB-WITNESS-4-USED <TELL "Du hast den roten Faden in den Wind gebracht." CR>)
         (T <SETG EBB-WITNESS-4-USED T> <TELL "Der Haken gleitet in seinem Schlitz. Die Farbe kehrt an den Rand zurück, den der Wind erreichen kann; es sieht nach einer Arbeit aus, die jemand zu Ende bringen will." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Es bündelt die Stimme jeder Person, die dem Meer einen Namen sagt. Es sollte nicht benutzt werden, ohne dass jemand auf der anderen Seite zuhört." CR>)
  (<VERB? LISTEN>
   <COND (,EBB-WITNESS-5-USED <TELL "Der Wind ist jetzt etwas lauter als die Menschen." CR>)
         (T <SETG EBB-WITNESS-5-USED T> <TELL "Das Meer trägt Namen tatsächlich in diese Richtung, aber nicht laut genug, um zu erkennen, welche freiwillig ausgesprochen wurden." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "An beiden Enden befinden sich Kreidestriche. Jemand wartete hier lange genug, um auf dem Brett den eigenen Atem festzuhalten." CR>)
  (<VERB? RUB>
   <COND (,EBB-WITNESS-6-USED <TELL "Der kürzere Rhythmus ist noch da." CR>)
         (T <SETG EBB-WITNESS-6-USED T> <TELL "Du reibst den neueren Rhythmus ab. Darunter liegt ein kürzeres Muster: zwei Menschen warten, dann nur noch einer, und niemand gibt zu, dass einer gegangen ist." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Klappe lässt sich zum Land statt zum Meer ausrichten. So hätten die ungenannten Nachbarn besser gehört." CR>)
  (<VERB? TURN SPIN>
   <COND (,EBB-WITNESS-7-USED <TELL "Die Klappe zeigt zu den beiden ungenannten Nachbarn." CR>)
         (<NOT ,EBB-WITNESS-2-USED> <TELL "Die Klappe dreht sich schwerfällig zum Land. Du weißt noch nicht, wer gebeten wurde zuzuhören." CR>)
         (T <SETG EBB-WITNESS-7-USED T> <TELL "Das Hörstück rastet in der landseitigen Kerbe ein. Jemand am Ufer hustet und wird dann ganz still, damit du fortfahren kannst." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Menschen, die um Ungestörtheit baten, legten die Auflage an den Klöppel und überließen sie dem Wärter am Morgen. Der Verlust wurde dadurch nicht weniger offiziell." CR>)
  (<VERB? PUSH>
   <COND (,EBB-WITNESS-8-USED <TELL "Der Filz liegt noch an seinem Platz, trocken unter der Glockenwand." CR>)
         (<NOT ,EBB-WITNESS-3-USED> <TELL "Du kannst nicht erkennen, wohin es gehört, bevor stilles Licht durch den kleinen Schieber aus Knochen fällt." CR>)
         (T <SETG EBB-WITNESS-8-USED T> <TELL "Die Auflage macht kein Geräusch, als sie zur Ruhe kommt. Ein Name kann bewahrt werden, ohne dass jemand anderes ihn wiederholen muss." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Hier gab es Platz für beide Arten von Zeugenschaft. Jede Person konnte ihren Mantel aufhängen und bleiben, während ein Name ausgesprochen wurde, oder den Haken leer lassen." CR>)
  (<VERB? RUB>
   <COND (,EBB-WITNESS-9-USED <TELL "Du lässt ihn bis zum Morgen warten." CR>)
         (T <SETG EBB-WITNESS-9-USED T> <SCORE-UPD 5> <TELL "Er ist wärmer als die Wand. Du hast dein Wissen bis hierher getragen, ohne zu entscheiden, was du dem Ufer schuldest. Diese Entscheidung liegt noch immer bei dir." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der leere Haken ist der einzige neben der Außentür am Ende des Gangs. Im Norden führt der Weg zum Rückweg des Glockenwärters." CR>
  <COND (,EBB-WITNESS-7-USED <TELL "Der geöffnete Weg führt im Südwesten zum niedrigen Zeugengeländer." CR>)
        (T <TELL "Der Weg zum niedrigen Zeugengeländer im Südwesten ist geschlossen." CR>)>
  <RTRUE>)>>

<ROUTINE EBB-ANNEX-HINT ()
 <COND
  (<EQUAL? ,HERE ,EBB-SLIP-1>
   <TELL "Versuche: DREHE TROMMEL. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-2>
   <COND (<NOT ,EBB-SLIP-1-USED> <TELL "Die Sperrklinke steht unter Spannung. Versuche, das Seil mit der Bootstrommel an der Rampe zu entlasten." CR>)
         (T <TELL "Versuche: BEWEGE SPERRKLINKE." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-3>
   <TELL "Versuche: DURCHSUCHE SCHWIMMER. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-4>
   <TELL "Versuche: BERÜHRE PFLOCK. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-5>
   <TELL "Versuche: BEWEGE TAU. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-6>
   <TELL "Versuche: ÖFFNE BOOTSHAKEN. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-7>
   <TELL "Versuche: HÖRE KETTE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-8>
   <COND (<NOT ,EBB-SLIP-2-USED> <TELL "Das Rückholseil hält das Gitter geschlossen; löse zuerst seine Sperrklinke unter der Bremsenüberdachung." CR>)
         (T <TELL "Versuche: DRÜCKE GITTER." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-9>
   <TELL "Versuche: BERÜHRE KNOPF. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-1>
   <TELL "Versuche: DURCHSUCHE LEISTE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-2>
   <TELL "Versuche: DRÜCKE ZANGE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-3>
   <TELL "Versuche: HÖRE SCHIRM. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-4>
   <COND (<NOT ,EBB-FARE-2-USED> <TELL "Der winzige Halbmond lässt sich kaum von einer Beschädigung unterscheiden. Prüfe zuerst die Fahrkartenzange im Häuschen und sieh dir ihre Form an." CR>)
         (T <TELL "Versuche: DURCHSUCHE ZÄHLHAKEN." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-5>
   <TELL "Versuche: BEWEGE KETTE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-6>
   <TELL "Versuche: DREHE ZÄHLER. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-7>
   <TELL "Versuche: BERÜHRE PFEILE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-8>
   <TELL "Versuche: KLOPFE BECHER. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-9>
   <COND (<NOT ,EBB-FARE-4-USED> <TELL "Du könntest es zerstören, wenn du blind daran ziehst. Untersuche den Zählhaken am Anlegebalken, um zu sehen, in welchem Winkel eine kurze Fahrkarte hängt." CR>)
         (T <TELL "Versuche: BEWEGE FAHRKARTENREST." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-1>
   <TELL "Versuche: BERÜHRE HAKENLEISTE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-2>
   <TELL "Versuche: ÖFFNE STEINWÄRMER. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-3>
   <TELL "Versuche: BEWEGE SCHIFFCHEN. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-4>
   <TELL "Versuche: ÖFFNE DECKE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-5>
   <TELL "Versuche: ÖFFNE RIEGEL. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-6>
   <TELL "Versuche: DREHE KLEMME. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-7>
   <TELL "Versuche: ÖFFNE TRUHE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-8>
   <COND (<NOT ,EBB-KEEP-2-USED> <TELL "Die Wand ist kalt. Öffne den Steinwärmer im Abendzimmer, bevor du versuchst, Wärme hindurchzuleiten." CR>)
         (T <TELL "Versuche: BEWEGE FEDERKLAPPE." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-9>
   <COND (<NOT ,EBB-KEEP-8-USED> <TELL "Das Salz sitzt fest. Die Wärme der alten Klappe könnte helfen, es zu lösen." CR>)
         (T <TELL "Versuche: BERÜHRE NAMENSSCHILD." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-1>
   <TELL "Versuche: ÖFFNE KRUG. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-2>
   <TELL "Versuche: DURCHSUCHE KELLE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-3>
   <TELL "Versuche: ÖFFNE SALZBEHÄLTER. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-4>
   <TELL "Versuche: BEWEGE HANDTUCH. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-5>
   <TELL "Versuche: ÖFFNE VERPACKUNG. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-6>
   <TELL "Versuche: BERÜHRE BRETT. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-7>
   <TELL "Versuche: HÖRE FLÄSCHCHEN. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-8>
   <COND (<NOT ,EBB-AID-1-USED> <TELL "Es ergibt keinen Sinn, eine Ablage für nasses Leinen hochzuklappen. Sieh beim trockenen Vorratskrug nach, was das Leinengefäß enthält." CR>)
         (T <TELL "Versuche: DRÜCKE HEBEBECKEN." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-9>
   <COND (<NOT ,EBB-AID-8-USED> <TELL "Sieh im Waschraum der Erste-Hilfe-Station nach, wer die saubere Schicht hatte, bevor du rätst, wer diese Feldflasche zurückließ." CR>)
         (T <TELL "Versuche: DURCHSUCHE FELDFLASCHE." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-1>
   <TELL "Versuche: HÖRE MUNDSTÜCK. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-2>
   <TELL "Versuche: BEWEGE GESTELL. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-3>
   <TELL "Versuche: DREHE SPULE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-4>
   <COND (<NOT ,EBB-WIRE-3-USED> <TELL "Dieses Ende kann nicht blind ein Signal empfangen; folge dem Draht zur Porzellanspule und richte die Zuführung ein." CR>)
         (T <TELL "Versuche: WICKLE RELAIS." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-5>
   <TELL "Versuche: DREHE NEGATIV. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-6>
   <TELL "Versuche: HÖRE HÖRROHR. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-7>
   <TELL "Versuche: BERÜHRE SICHERUNG. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-8>
   <COND (<NOT ,EBB-WIRE-4-USED> <TELL "Der Empfänger hat keinen Impuls übrig. Ziehe das Federrelais an der Drahtbank auf." CR>)
         (T <TELL "Versuche: WICKLE EMPFÄNGER." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-9>
   <COND (<NOT ,EBB-WIRE-8-USED> <TELL "Höre, worauf der Wiederholer zu antworten versuchte, bevor du dem anonymen durchgestrichenen Zettel vertraust." CR>)
         (T <TELL "Versuche: ÖFFNE KLEMMBRETT." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-1>
   <TELL "Versuche: BEWEGE SUMPFKETTE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-2>
   <COND (<NOT ,EBB-PUMP-1-USED> <TELL "Prüfe den Schwimmer an den Sumpfstufen; ohne sein Klicken kannst du nicht erkennen, ob dieses Ventil hält." CR>)
         (T <TELL "Versuche: ÖFFNE HUBVENTIL." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-3>
   <TELL "Versuche: BERÜHRE PEGELMARKE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-4>
   <TELL "Versuche: BEWEGE SCHLÜSSEL. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-5>
   <COND (<NOT ,EBB-PUMP-2-USED> <TELL "Hebe das Hubventil am Pumpenfuß an; sonst ist das Rohr des Schwimmers noch voller eingeschlossener Luft." CR>)
         (T <TELL "Versuche: DRÜCKE SCHWIMMER." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-6>
   <COND (<NOT ,EBB-PUMP-5-USED> <TELL "Der Schwimmer hält noch die Verriegelung der Klappe. Öffne das Hubventil und prüfe: " D ,EBB-PUMP-5-FIX ,PERIOD>)
         (T <TELL "Versuche: BEWEGE WANDROLLLADEN." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-7>
   <TELL "Versuche: DURCHSUCHE GITTER. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-8>
   <TELL "Versuche: BERÜHRE WINDANZEIGER. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-9>
   <COND (<NOT ,EBB-PUMP-6-USED> <TELL "Die Wandklappe sperrt noch immer die Luft hinter der Dichtung ab. Hebe sie an der Wandöffnung." CR>)
         (T <TELL "Versuche: ÖFFNE LUKE." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-1>
   <TELL "Versuche: BERÜHRE KERBE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-2>
   <TELL "Versuche: ÖFFNE ZEUGENLISTE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-3>
   <TELL "Versuche: ÖFFNE KNOCHENVERSCHLUSS. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-4>
   <TELL "Versuche: BEWEGE HAKEN. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-5>
   <TELL "Versuche: HÖRE HOHLHORN. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-6>
   <TELL "Versuche: BERÜHRE SCHIEFERPLATTE. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-7>
   <COND (<NOT ,EBB-WITNESS-2-USED> <TELL "Lies, wer zuhören sollte, bevor du die Klappe zu einem Ufer drehst, das vielleicht nicht leer ist." CR>)
         (T <TELL "Versuche: DREHE OHR." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-8>
   <COND (<NOT ,EBB-WITNESS-3-USED> <TELL "Du kannst nicht erkennen, wohin es gehört, bevor stilles Licht durch den kleinen Schieber aus Knochen fällt." CR>)
         (T <TELL "Versuche: DRÜCKE FILZAUFLAGE." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-9>
   <TELL "Versuche: BERÜHRE HAKEN. Dieser Weg ist freiwillig; die ursprüngliche Untersuchung bleibt hinter dir offen." CR>
   <RTRUE>)
  (T <RFALSE>)>>

<ROUTINE EBB-RETURN-DETAIL ()
 <COND
  (,EBB-SLIP-8-USED <TELL "Du erinnerst dich an die eingeritzte Notfallskizze: Es gab zwei Rettungsfahrten, und keine der Besatzungen wollte ein Kind zurücklassen." CR CR>)
  (,EBB-FARE-9-USED <TELL "Du erinnerst dich an den kleinen Halbmond, wo eine bezahlte Fahrkarte in eine kleine Handfläche passte." CR CR>)
  (,EBB-WIRE-8-USED <TELL "Du hast schon einmal gehört, wie ein Name zum Ufer getragen wurde, und kannst endlich aufhören, auf seine Wiederholung zu warten." CR CR>)
  (,EBB-PUMP-9-USED <TELL "Du denkst an die dritte Lampe, die unten im trockenen Raum bereitstand. Jemand hatte gewusst, dass Kit zu den Lebenden gehörte." CR CR>)
  (,EBB-WITNESS-7-USED <TELL "Am alten Gang gibt es Plätze für Zeugen, die vielleicht nie erfahren werden, wer von ihnen dich gehört hat." CR CR>)
  (,EBB-KEEP-9-USED <TELL "Der zweite Name auf dem Schreibtisch des Wärters sah nicht aus wie einer, der je um Erlaubnis hätte bitten müssen." CR CR>)
  (,EBB-AID-9-USED <TELL "Du siehst die Verleihanweisung im Salzschrank vor dir: erst verleihen, später nach dem Namen fragen." CR CR>)
  (T <RFALSE>)>>

<ROUTINE EBB-ANNEX-SENSE (VERB)
 <COND
  (<EQUAL? ,HERE ,EBB-SLIP-1 ,EBB-SLIP-2 ,EBB-SLIP-3 ,EBB-SLIP-4 ,EBB-SLIP-5 ,EBB-SLIP-6 ,EBB-SLIP-7 ,EBB-SLIP-8 ,EBB-SLIP-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "Das Seil strafft sich mit einem kurzen Seufzen, nicht mit den vielen Geräuschen eines Boots." CR>)
         (T <TELL "Neben dem nassen Seil riechst du kurz erwärmten Teer." CR>)>)
  (<EQUAL? ,HERE ,EBB-FARE-1 ,EBB-FARE-2 ,EBB-FARE-3 ,EBB-FARE-4 ,EBB-FARE-5 ,EBB-FARE-6 ,EBB-FARE-7 ,EBB-FARE-8 ,EBB-FARE-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "Wasser schlägt unter den Planken. Eine Sekunde später antwortet der Steg mit demselben hohlen Ton." CR>)
         (T <TELL "Kaltes Eisen und ausgewaschenes Papier, darunter ein wenig alter Lack." CR>)>)
  (<EQUAL? ,HERE ,EBB-KEEP-1 ,EBB-KEEP-2 ,EBB-KEEP-3 ,EBB-KEEP-4 ,EBB-KEEP-5 ,EBB-KEEP-6 ,EBB-KEEP-7 ,EBB-KEEP-8 ,EBB-KEEP-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "Tief in der Wand tickt ein abkühlendes Rohr, das Geräusch eines Zimmers, das nach und nach leerer wird." CR>)
         (T <TELL "Zedernholz und Wolle, nur an den Ecken feucht." CR>)>)
  (<EQUAL? ,HERE ,EBB-AID-1 ,EBB-AID-2 ,EBB-AID-3 ,EBB-AID-4 ,EBB-AID-5 ,EBB-AID-6 ,EBB-AID-7 ,EBB-AID-8 ,EBB-AID-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "Irgendwo wurde ein Gefäß zum Trocknen stehen gelassen. Ein Tropfen trifft es, der nächste nicht." CR>)
         (T <TELL "Steinstaub, Speisesalz und der schwach süße Geruch trockenen Leinens." CR>)>)
  (<EQUAL? ,HERE ,EBB-WIRE-1 ,EBB-WIRE-2 ,EBB-WIRE-3 ,EBB-WIRE-4 ,EBB-WIRE-5 ,EBB-WIRE-6 ,EBB-WIRE-7 ,EBB-WIRE-8 ,EBB-WIRE-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "Ein trockenes Ticken wandert über den Draht und bringt keinen Namen mit." CR>)
         (T <TELL "Warmes Wachs unter dem Geruch des eingedrungenen Regens." CR>)>)
  (<EQUAL? ,HERE ,EBB-PUMP-1 ,EBB-PUMP-2 ,EBB-PUMP-3 ,EBB-PUMP-4 ,EBB-PUMP-5 ,EBB-PUMP-6 ,EBB-PUMP-7 ,EBB-PUMP-8 ,EBB-PUMP-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "Unter dem Boden hörst du ein tiefes, nasses Schlucken. Der offene trockene Weg ist immer leiser." CR>)
         (T <TELL "Eine süße Spur von Zedernholz endet dort, wo das Wasser das Metall erreicht." CR>)>)
  (<EQUAL? ,HERE ,EBB-WITNESS-1 ,EBB-WITNESS-2 ,EBB-WITNESS-3 ,EBB-WITNESS-4 ,EBB-WITNESS-5 ,EBB-WITNESS-6 ,EBB-WITNESS-7 ,EBB-WITNESS-8 ,EBB-WITNESS-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "Auf dieser Seite des Hauses ist das Meer gerade laut genug, um die Pausen zwischen den Böen zu hören." CR>)
         (T <TELL "Der Wind hat alles aus der Luft genommen außer kaltem Salz." CR>)>)
  (T <TELL "Nichts verändert sich, während du stillstehst." CR>)>>

;"The button is the one small thing you may take off the rescue shore.
  Either reading of the bell is still possible with it in any room."
<GLOBAL EBB-KEEPSAKE-MATCHED <>>
<GLOBAL EBB-KEEPSAKE-GIVEN <>>

<SYNTAX COMPARE OBJECT (HELD CARRIED HAVE) WITH OBJECT (ON-GROUND IN-ROOM) = V-EBB-COMPARE>

<ROUTINE V-EBB-COMPARE ()
 <COND
  (<NOT <EQUAL? ,PRSO ,EBB-SLIP-9-FIX>> <TELL "Du hast keinen Grund, diese beiden Dinge zusammenzupassen." CR>)
  (<NOT <EQUAL? ,PRSI ,EBB-KEEP-9-FIX>> <TELL "Der kleine Knopf könnte mehr bedeuten, wenn du ihn an die freigelegte Kante des Namensschilds des Wärters hältst." CR>)
  (<NOT ,EBB-KEEP-9-USED> <TELL "Salz bedeckt noch die Stelle für einen zweiten Namen. Säubere sie zuerst vorsichtig." CR>)
  (,EBB-KEEPSAKE-MATCHED <TELL "Der blaue Faden passt noch immer zu der kleinen unbemalten Stelle des Namensschilds." CR>)
  (T <SETG EBB-KEEPSAKE-MATCHED T>
   <TELL "Der Faden liegt genau im zweiten Schraubenloch. Der Wärter hatte das Namensschild und einen zusätzlichen Knopf für den kleinen Mantel beiseitegelegt, den er noch zu flicken gedachte. Du behältst den Knopf." CR>)>>

<ROUTINE EBB-BUTTON-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
  <TELL "Die Kanten der Stufen sind rund geschliffen, wo das Boot an Land gezogen wurde.">
  <COND (<IN? ,EBB-SLIP-9-FIX ,HERE> <TELL " Neben einer flachen Vertiefung liegt ein durchnässter Knopf auf den Steinen.">)
        (T <TELL " In der Vertiefung ist nur ein runder Abdruck zurückgeblieben.">)>
  <TELL " Im Osten führt der Weg zur Rampengrenze." CR>
  <COND (,EBB-SLIP-8-USED <TELL "Ein offener Durchgang führt im Nordosten zum Fährendach." CR>)
        (T <TELL "Der Weg zum Fährendach im Nordosten ist geschlossen." CR>)>
  <RTRUE>)>>

<ROUTINE EBB-FARE-8-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Ein Zinnbecher fängt langsam die Tropfen unter dem Fährendach auf. Im Westen liegt der Uferweg, unten der Absatz bei Niedrigwasser." CR>
  <COND (,EBB-SLIP-8-USED <TELL "Ein offener Durchgang führt im Südwesten zu den Rückkehrstufen." CR>)
        (T <TELL "Der Weg zu den Rückkehrstufen im Südwesten ist geschlossen." CR>)>
  <RTRUE>)>>

<ROUTINE EBB-PUMP-7-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Ein Netz raschelt im Ablaufschlitz. Im Osten liegt die Schwimmerkammer, im Norden der Vorplatz des trockenen Ventils." CR>
  <COND (,EBB-PUMP-6-USED <TELL "Ein offener Durchgang führt hinauf zum Kupferschreibtisch." CR>)
        (T <TELL "Der Weg hinauf zum Kupferschreibtisch ist geschlossen." CR>)>
  <RTRUE>)>>

;"Reader-facing suggestions, kept with the book rules they call."
<ROUTINE SUGGEST-ACTIONS ()
 <EBB-SIDE-CHOICES>
 <EBB-CONNECTING-ROUTES>
 <EBB-KEEPSAKE-CHOICES>
 <EBB-DRIFT-CHOICES>
 <COND
  (<EQUAL? ,HERE ,CAUSEWAY>
   <CHOICE "causeway.listen" "Den Schritten lauschen" "höre" ,CHOICE-INTERACT 60>
   <CHOICE "causeway.1" "Das Gezeitenhaus betreten" "norden" ,CHOICE-INVESTIGATE 99>
   <COND (<IN? ,EKIT ,CAUSEWAY> <CHOICE "causeway.kit" "Mit Kit sprechen" "untersuche kit" ,CHOICE-INTERACT 90>)>)
  (<EQUAL? ,HERE ,HALL>
   <COND (<IN? ,EKIT ,HALL> <CHOICE "hall.1" "Mit Kit sprechen" "untersuche kit" ,CHOICE-INVESTIGATE 99>)>
   <CHOICE "hall.bench" "Einen Moment auf der Wartebank sitzen" "setz dich auf bank" ,CHOICE-INTERACT 90>
   <CHOICE "hall.2" "In der Küche nachsehen" "westen" ,CHOICE-INVESTIGATE 98>
   <CHOICE "hall.3" "Im Zählbüro nachsehen" "osten" ,CHOICE-INVESTIGATE 97>
   <CHOICE "hall.4" "Die Treppe hinaufgehen" "norden" ,CHOICE-INVESTIGATE 96>
   <CHOICE "hall.5" "Auf den Damm zurückgehen" "süden" ,CHOICE-INVESTIGATE 95>)
  (<EQUAL? ,HERE ,KITCHEN>
   <CHOICE "kitchen.1" "Kits Becher ansehen" "untersuche becher" ,CHOICE-INVESTIGATE 99>
   <CHOICE "kitchen.mug-knock" "Mit dem Finger gegen den Becher tippen" "klopfe auf becher" ,CHOICE-INTERACT 60>
   <CHOICE "kitchen.range" "Den kalten eisernen Herd öffnen" "öffne herd" ,CHOICE-INTERACT 90>
   <CHOICE "kitchen.2" "Zurück in die Wartehalle" "osten" ,CHOICE-INVESTIGATE 98>)
  (<EQUAL? ,HERE ,OFFICE>
   <CHOICE "office.1" "Das Zählblatt lesen" "lies zählblatt" ,CHOICE-INVESTIGATE 99>
   <CHOICE "office.touch" "Mit dem Finger über die durchgestrichene Zeile fahren" "berühre zählblatt" ,CHOICE-INTERACT 90>
   <CHOICE "office.2" "Zurück in die Wartehalle" "westen" ,CHOICE-INVESTIGATE 98>)
  (<EQUAL? ,HERE ,LANTERN-LANDING>
   <CHOICE "stairs.1" "Das Signalschild lesen" "lies schild" ,CHOICE-INVESTIGATE 99>
   <CHOICE "stairs.water" "Das Wasser an der Wand berühren" "berühre wasser" ,CHOICE-INTERACT 90>
   <CHOICE "stairs.2" "Zur Laternenkammer hinaufsteigen" "oben" ,CHOICE-INVESTIGATE 98>
   <CHOICE "stairs.3" "Zurück in die Wartehalle" "süden" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,LANTERN>
   <CHOICE "lantern.listen" "Das Ohr an das warme Glas legen" "höre linse" ,CHOICE-INTERACT 60>
   <CHOICE "lantern.1" "Die Signallinse ansehen" "untersuche linse" ,CHOICE-INVESTIGATE 99>
   <COND (<NOT <FSET? ,ESHUT ,OPENBIT>> <CHOICE "lantern.2" "Den seewärtigen Fensterladen öffnen" "öffne laden" ,CHOICE-INVESTIGATE 98>)>
   <COND (<NOT ,LENS-READY> <CHOICE "lantern.3" "Eine Stellung der Linse versuchen" "drehe linse" ,CHOICE-INVESTIGATE 97>)>
   <CHOICE "lantern.4" "Auf die Außengalerie hinaustreten" "osten" ,CHOICE-INVESTIGATE 96>
   <CHOICE "lantern.5" "Wieder hinuntersteigen" "unten" ,CHOICE-INVESTIGATE 95>)
  (<EQUAL? ,HERE ,GALLERY>
   <CHOICE "gallery.1" "Die Zeugenglocke ansehen" "untersuche glocke" ,CHOICE-INVESTIGATE 99>
   <COND (,LENS-READY <CHOICE "gallery.2" "Das Ufer als Zeugen rufen" "läute glocke" ,CHOICE-INVESTIGATE 98>)>
   <COND (,LENS-READY <CHOICE "gallery.brake-listen" "Vor der Entscheidung an der Klöppelbremse lauschen" "höre bremse" ,CHOICE-INTERACT 60>)>
   <COND (,LENS-READY <CHOICE "gallery.3" "Die Bremse für eine stille Wache ziehen" "ziehe bremse" ,CHOICE-INVESTIGATE 97>)>
   <COND (<IN? ,EKIT ,GALLERY> <CHOICE "gallery.kit" "Vor der Entscheidung mit Kit sprechen" "untersuche kit" ,CHOICE-INTERACT 99>)>
   <COND (<NOT ,LENS-READY> <CHOICE "gallery.listen" "Der Glocke im Wind lauschen" "höre glocke" ,CHOICE-INTERACT 90>)>
   <CHOICE "gallery.4" "Zurück zur Laternenkammer" "westen" ,CHOICE-INVESTIGATE 96>)
 >>

;"Additional choices for open routes and for the objects on them."
<ROUTINE EBB-SIDE-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,CAUSEWAY>
   <CHOICE "ebb.annex.slip" "Die Stufen der Bootsrampe erkunden" "westen" ,CHOICE-INVESTIGATE 76>
   <CHOICE "ebb.annex.fare" "Den Fährsteg erkunden" "osten" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,HALL>
   <CHOICE "ebb.annex.keep" "Den Treppenabsatz des Wärters erkunden" "nordwesten" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,KITCHEN>
   <CHOICE "ebb.annex.aid" "Den Trockenvorrat erkunden" "westen" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,OFFICE>
   <CHOICE "ebb.annex.wire" "Den Nachrichtenbogen erkunden" "osten" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,LANTERN-LANDING>
   <CHOICE "ebb.annex.pump" "Die Sumpfstufen erkunden" "osten" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,GALLERY>
   <CHOICE "ebb.annex.witness" "Das niedrige Zeugengeländer erkunden" "osten" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,EBB-SLIP-1>
   <CHOICE "ebb.slip.1.examine" "Die Bootstrommel ansehen" "untersuche trommel" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.1.act" "Die Bootstrommel drücken" "drücke trommel" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.1.west" "Weiter zur Bremsenüberdachung" "westen" ,CHOICE-RETURN 85>
   <COND (,EBB-SLIP-8-USED
   <CHOICE "ebb.slip.1.south" "Weiter zur Rampengrenze" "süden" ,CHOICE-RETURN 85> )>
   <CHOICE "ebb.slip.1.east" "Weiter zum überfluteten Damm" "osten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-2>
   <CHOICE "ebb.slip.2.examine" "Die Bootssperrklinke ansehen" "untersuche sperrklinke" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.2.act" "Die Bootssperrklinke ziehen" "ziehe sperrklinke" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.2.east" "Weiter zu den Stufen der Bootsrampe" "osten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.2.west" "Weiter zum Rettungsschuppen" "westen" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-3>
   <CHOICE "ebb.slip.3.examine" "Den Korkschwimmer ansehen" "untersuche korkschwimmer" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.3.act" "Den Korkschwimmer durchsuchen" "durchsuche korkschwimmer" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.3.east" "Weiter zur Bremsenüberdachung" "osten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.3.south" "Weiter zum Zählpfosten" "süden" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-4>
   <CHOICE "ebb.slip.4.examine" "Den weißen Pflock ansehen" "untersuche pflock" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.4.act" "Den weißen Pflock berühren" "berühre pflock" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.4.north" "Weiter zum Rettungsschuppen" "norden" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.4.east" "Weiter zum Leinenbogen" "osten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-5>
   <CHOICE "ebb.slip.5.examine" "Das gespleißte Tau ansehen" "untersuche trosse" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.5.act" "Das gespleißte Tau ziehen" "ziehe trosse" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.5.west" "Weiter zum Zählpfosten" "westen" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.5.east" "Weiter zum Bootshakenboden" "osten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-6>
   <CHOICE "ebb.slip.6.examine" "Den klappbaren Bootshaken ansehen" "untersuche bootshaken" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.6.act" "Den klappbaren Bootshaken öffnen" "öffne bootshaken" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.6.west" "Weiter zum Leinenbogen" "westen" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.6.up" "Weiter zur Nasskettenkammer" "oben" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-7>
   <CHOICE "ebb.slip.7.examine" "Die tropfende Kette ansehen" "untersuche kette" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.7.act" "Der tropfenden Kette lauschen" "höre kette" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.7.down" "Weiter zum Bootshakenboden" "unten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.7.north" "Weiter zur Rampengrenze" "norden" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-8>
   <CHOICE "ebb.slip.8.examine" "Das Schiebegitter ansehen" "untersuche gitter" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.8.act" "Das Schiebegitter drücken" "drücke gitter" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.8.south" "Weiter zur Nasskettenkammer" "süden" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.8.west" "Weiter zu den Rückkehrstufen" "westen" ,CHOICE-RETURN 85>
   <COND (,EBB-SLIP-8-USED
   <CHOICE "ebb.slip.8.north" "Weiter zu den Stufen der Bootsrampe" "norden" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-SLIP-9>
   <CHOICE "ebb.slip.9.examine" "Den durchnässten Knopf ansehen" "untersuche knopf" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.9.act" "Den durchnässten Knopf berühren" "berühre knopf" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.9.east" "Weiter zur Rampengrenze" "osten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-1>
   <CHOICE "ebb.fare.1.examine" "Die Fahrgeldleiste ansehen" "untersuche sockelleiste" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.1.act" "Die Fahrgeldleiste durchsuchen" "durchsuche sockelleiste" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.1.east" "Weiter zum Fahrkartenhäuschen" "osten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.1.west" "Weiter zum überfluteten Damm" "westen" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-2>
   <CHOICE "ebb.fare.2.examine" "Die Fahrkartenzange ansehen" "untersuche fahrkartenzange" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.2.act" "Die Fahrkartenzange drücken" "drücke fahrkartenzange" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.2.west" "Weiter zum Fährsteg" "westen" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.2.up" "Weiter zum Unterstand" "oben" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.2.east" "Weiter zum Anlegebalken" "osten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-3>
   <CHOICE "ebb.fare.3.examine" "Den Weidenschirm ansehen" "untersuche weidenschirm" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.3.act" "Dem Weidenschirm lauschen" "höre weidenschirm" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.3.down" "Weiter zum Fahrkartenhäuschen" "unten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-4>
   <CHOICE "ebb.fare.4.examine" "Den bleiernen Zählhaken ansehen" "untersuche zählhaken" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.4.act" "Den bleiernen Zählhaken durchsuchen" "durchsuche zählhaken" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.4.west" "Weiter zum Fahrkartenhäuschen" "westen" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.4.down" "Weiter zum Liegeplatz der Schulfähre" "unten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.4.north" "Weiter zum Uferweg" "norden" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-5>
   <CHOICE "ebb.fare.5.examine" "Die kurze Kette ansehen" "untersuche kette" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.5.act" "Die kurze Kette ziehen" "ziehe kette" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.5.up" "Weiter zum Anlegebalken" "oben" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.5.east" "Weiter zum Drehkreuz des Wärters" "osten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-6>
   <CHOICE "ebb.fare.6.examine" "Den Holzzähler ansehen" "untersuche holzzähler" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.6.act" "Den Holzzähler drehen" "drehe holzzähler" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.6.west" "Weiter zum Liegeplatz der Schulfähre" "westen" ,CHOICE-RETURN 85>
   <COND (,EBB-FARE-4-USED
   <CHOICE "ebb.fare.6.north" "Weiter zum Absatz bei Niedrigwasser" "norden" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-FARE-7>
   <CHOICE "ebb.fare.7.examine" "Die Kreidepfeile ansehen" "untersuche kreidepfeile" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.7.act" "Die Kreidepfeile abtasten" "berühre kreidepfeile" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.7.south" "Weiter zum Anlegebalken" "süden" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.7.east" "Weiter zum Fährendach" "osten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-8>
   <CHOICE "ebb.fare.8.examine" "Den Zinnbecher ansehen" "untersuche zinnbecher" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.8.act" "An den Zinnbecher klopfen" "klopfe auf zinnbecher" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.8.west" "Weiter zum Uferweg" "westen" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.8.down" "Weiter zum Absatz bei Niedrigwasser" "unten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-9>
   <CHOICE "ebb.fare.9.examine" "Den Fahrkartenrest ansehen" "untersuche fahrkartenrest" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.9.act" "Den Fahrkartenrest ziehen" "ziehe fahrkartenrest" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.9.up" "Weiter zum Fährendach" "oben" ,CHOICE-RETURN 85>
   <COND (,EBB-FARE-4-USED
   <CHOICE "ebb.fare.9.south" "Weiter zum Drehkreuz des Wärters" "süden" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-KEEP-1>
   <CHOICE "ebb.keep.1.examine" "Die gebleichte Hakenleiste ansehen" "untersuche hakenleiste" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.1.act" "Die gebleichte Hakenleiste berühren" "berühre hakenleiste" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.1.nw" "Weiter zum Abendzimmer" "nordwesten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.1.se" "Weiter zur Wartehalle" "südosten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-2>
   <CHOICE "ebb.keep.2.examine" "Den Steinwärmer ansehen" "untersuche steinwärmer" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.2.act" "Den Steinwärmer öffnen" "öffne steinwärmer" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.2.se" "Weiter zum Treppenabsatz des Wärters" "südosten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.2.north" "Weiter zur Flicknische" "norden" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.2.west" "Weiter zum gemeinsamen Bett" "westen" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-3>
   <CHOICE "ebb.keep.3.examine" "Das Flickschiffchen ansehen" "untersuche webschiffchen" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.3.act" "Das Flickschiffchen ziehen" "ziehe webschiffchen" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.3.south" "Weiter zum Abendzimmer" "süden" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.3.ne" "Weiter zum Stiefelraum" "nordosten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.3.nw" "Weiter zur Abstellkammer" "nordwesten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-4>
   <CHOICE "ebb.keep.4.examine" "Die gefaltete Steppdecke ansehen" "untersuche steppdecke" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.4.act" "Die gefaltete Steppdecke entfalten" "öffne steppdecke" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.4.east" "Weiter zum Abendzimmer" "osten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.4.up" "Weiter zum Rundfensterzimmer" "oben" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-5>
   <CHOICE "ebb.keep.5.examine" "Den runden Fensterriegel ansehen" "untersuche fensterriegel" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.5.act" "Den runden Fensterriegel öffnen" "öffne fensterriegel" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.5.down" "Weiter zum gemeinsamen Bett" "unten" ,CHOICE-RETURN 85>
   <COND (,EBB-KEEP-8-USED
   <CHOICE "ebb.keep.5.north" "Weiter zum Schreibtisch des Wärters" "norden" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-KEEP-6>
   <CHOICE "ebb.keep.6.examine" "Die Sohlenklemme ansehen" "untersuche sohlenklemme" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.6.act" "Die Sohlenklemme drehen" "drehe sohlenklemme" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.6.sw" "Weiter zur Flicknische" "südwesten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-7>
   <CHOICE "ebb.keep.7.examine" "Die Rückreisekiste ansehen" "untersuche truhe" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.7.act" "Die Rückreisekiste öffnen" "öffne truhe" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.7.se" "Weiter zur Flicknische" "südosten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.7.up" "Weiter zur schmalen Feuertreppe" "oben" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-8>
   <CHOICE "ebb.keep.8.examine" "Die Federklappe ansehen" "untersuche federklappe" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.8.act" "Die Federklappe ziehen" "ziehe federklappe" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.8.down" "Weiter zur Abstellkammer" "unten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.8.west" "Weiter zum Schreibtisch des Wärters" "westen" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-9>
   <CHOICE "ebb.keep.9.examine" "Das emaillierte Namensschild ansehen" "untersuche namensschild" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.9.act" "Das emaillierte Namensschild abtasten" "berühre namensschild" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.9.east" "Weiter zur schmalen Feuertreppe" "osten" ,CHOICE-RETURN 85>
   <COND (,EBB-KEEP-8-USED
   <CHOICE "ebb.keep.9.south" "Weiter zum Rundfensterzimmer" "süden" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-AID-1>
   <CHOICE "ebb.aid.1.examine" "Den Steingutkrug ansehen" "untersuche steingutkrug" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.1.act" "Den Steingutkrug öffnen" "öffne steingutkrug" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.1.west" "Weiter zum Wasserregal" "westen" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.1.south" "Weiter zum Salzlager" "süden" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.1.east" "Weiter zur kalten Küche" "osten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-2>
   <CHOICE "ebb.aid.2.examine" "Die Messkelle ansehen" "untersuche messkelle" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.2.act" "Die Messkelle durchsuchen" "durchsuche messkelle" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.2.east" "Weiter zum Trockenvorrat" "osten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.2.north" "Weiter zur Handtuchnische" "norden" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-3>
   <CHOICE "ebb.aid.3.examine" "Den Salzbehälter ansehen" "untersuche salzbehälter" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.3.act" "Den Salzbehälter öffnen" "öffne salzbehälter" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.3.north" "Weiter zum Trockenvorrat" "norden" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.3.south" "Weiter zur Arzneinische" "süden" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-4>
   <CHOICE "ebb.aid.4.examine" "Das gesäumte Handtuch ansehen" "untersuche handtuch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.4.act" "Das gesäumte Handtuch ziehen" "ziehe handtuch" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.4.south" "Weiter zum Wasserregal" "süden" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.4.west" "Weiter zum Verbandstoffschrank" "westen" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.4.up" "Weiter zur Brotbank" "oben" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-5>
   <CHOICE "ebb.aid.5.examine" "Die braune Verpackung ansehen" "untersuche verpackung" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.5.act" "Die braune Verpackung entfalten" "öffne verpackung" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.5.east" "Weiter zur Handtuchnische" "osten" ,CHOICE-RETURN 85>
   <COND (,EBB-AID-8-USED
   <CHOICE "ebb.aid.5.south" "Weiter zum Waschraum" "süden" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-AID-6>
   <CHOICE "ebb.aid.6.examine" "Das eingekerbte Brett ansehen" "untersuche brett" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.6.act" "Das eingekerbte Brett berühren" "berühre brett" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.6.down" "Weiter zur Handtuchnische" "unten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-7>
   <CHOICE "ebb.aid.7.examine" "Das klirrende Fläschchen ansehen" "untersuche fläschchen" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.7.act" "Dem klirrenden Fläschchen lauschen" "höre fläschchen" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.7.north" "Weiter zum Salzlager" "norden" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.7.west" "Weiter zum Waschraum" "westen" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-8>
   <CHOICE "ebb.aid.8.examine" "Das Hebebecken ansehen" "untersuche becken" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.8.act" "Das Hebebecken drücken" "drücke becken" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.8.east" "Weiter zur Arzneinische" "osten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.8.down" "Weiter zum Leihschrank" "unten" ,CHOICE-RETURN 85>
   <COND (,EBB-AID-8-USED
   <CHOICE "ebb.aid.8.north" "Weiter zum Verbandstoffschrank" "norden" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-AID-9>
   <CHOICE "ebb.aid.9.examine" "Die Zinnfeldflasche ansehen" "untersuche feldflasche" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.9.act" "Die Zinnfeldflasche durchsuchen" "durchsuche feldflasche" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.9.up" "Weiter zum Waschraum" "oben" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-1>
   <CHOICE "ebb.wire.1.examine" "Das Blechmundstück ansehen" "untersuche mundstück" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.1.act" "Am Blechmundstück lauschen" "höre mundstück" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.1.east" "Weiter zum Papiertrockengestell" "osten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.1.west" "Weiter zum Zählbüro" "westen" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-2>
   <CHOICE "ebb.wire.2.examine" "Das Trockengestell ansehen" "untersuche trockengestell" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.2.act" "Das Trockengestell ziehen" "ziehe trockengestell" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.2.west" "Weiter zum Nachrichtenbogen" "westen" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.2.east" "Weiter zur Drahtverbindung" "osten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-3>
   <CHOICE "ebb.wire.3.examine" "Die Porzellanspule ansehen" "untersuche porzellanspule" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.3.act" "Die Porzellanspule drehen" "drehe porzellanspule" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.3.west" "Weiter zum Papiertrockengestell" "westen" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.3.down" "Weiter zur Drahtbank" "unten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.3.east" "Weiter zur Lehrlingsstufe" "osten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-4>
   <CHOICE "ebb.wire.4.examine" "Das Federrelais ansehen" "untersuche federrelais" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.4.act" "Das Federrelais aufziehen" "wickle federrelais" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.4.up" "Weiter zur Drahtverbindung" "oben" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.4.north" "Weiter zum Kupferschreibtisch" "norden" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-5>
   <CHOICE "ebb.wire.5.examine" "Das Kupfernegativ ansehen" "untersuche kupfernegativ" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.5.act" "Das Kupfernegativ drehen" "drehe kupfernegativ" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.5.south" "Weiter zur Drahtbank" "süden" ,CHOICE-RETURN 85>
   <COND (,EBB-WIRE-4-USED
   <CHOICE "ebb.wire.5.east" "Weiter zum Relaisgang" "osten" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-WIRE-6>
   <CHOICE "ebb.wire.6.examine" "Das Hörrohr ansehen" "untersuche hörrohr" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.6.act" "Am Hörrohr lauschen" "höre hörrohr" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.6.west" "Weiter zur Drahtverbindung" "westen" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.6.south" "Weiter zum Kabelraum" "süden" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.6.up" "Weiter zum Relaisgang" "oben" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-7>
   <CHOICE "ebb.wire.7.examine" "Die Schiefersicherung ansehen" "untersuche schiefersicherung" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.7.act" "Die Schiefersicherung berühren" "berühre schiefersicherung" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.7.north" "Weiter zur Lehrlingsstufe" "norden" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-8>
   <CHOICE "ebb.wire.8.examine" "Den Wachsempfänger ansehen" "untersuche wachsempfänger" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.8.act" "Den Wachsempfänger aufziehen" "wickle wachsempfänger" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.8.down" "Weiter zur Lehrlingsstufe" "unten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.8.north" "Weiter zum Signalrücklauf" "norden" ,CHOICE-RETURN 85>
   <COND (,EBB-WIRE-4-USED
   <CHOICE "ebb.wire.8.west" "Weiter zum Kupferschreibtisch" "westen" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-WIRE-9>
   <CHOICE "ebb.wire.9.examine" "Das Klemmbrett für ausgehende Nachrichten ansehen" "untersuche klemmbrett" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.9.act" "Das Klemmbrett für ausgehende Nachrichten öffnen" "öffne klemmbrett" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.9.south" "Weiter zum Relaisgang" "süden" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-1>
   <CHOICE "ebb.pump.1.examine" "Die Sumpfkette ansehen" "untersuche sumpfkette" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.1.act" "Die Sumpfkette ziehen" "ziehe sumpfkette" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.1.down" "Weiter zum Pumpenfuß" "unten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.1.west" "Weiter zum Laternenabsatz" "westen" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-2>
   <CHOICE "ebb.pump.2.examine" "Das Hubventil ansehen" "untersuche hubventil" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.2.act" "Das Hubventil öffnen" "öffne hubventil" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.2.up" "Weiter zu den Sumpfstufen" "oben" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.2.east" "Weiter zur Pegelhalle" "osten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-3>
   <CHOICE "ebb.pump.3.examine" "Die aufgemalte Pegelmarke ansehen" "untersuche messanzeige" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.3.act" "Die aufgemalte Pegelmarke abtasten" "berühre messanzeige" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.3.west" "Weiter zum Pumpenfuß" "westen" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.3.down" "Weiter zum Bodenknick" "unten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-4>
   <CHOICE "ebb.pump.4.examine" "Den verbogenen Schraubenschlüssel ansehen" "untersuche schraubenschlüssel" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.4.act" "Den verbogenen Schraubenschlüssel ziehen" "ziehe schraubenschlüssel" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.4.up" "Weiter zur Pegelhalle" "oben" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.4.north" "Weiter zur Schwimmerkammer" "norden" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-5>
   <CHOICE "ebb.pump.5.examine" "Den Zedernschwimmer ansehen" "untersuche zedernschwimmer" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.5.act" "Den Zedernschwimmer drücken" "drücke zedernschwimmer" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.5.south" "Weiter zum Bodenknick" "süden" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.5.east" "Weiter zur Wandöffnung" "osten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.5.west" "Weiter zum Ablaufschlitz" "westen" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-6>
   <CHOICE "ebb.pump.6.examine" "Den Wandrollladen ansehen" "untersuche wandverschluss" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.6.act" "Den Wandrollladen ziehen" "ziehe wandverschluss" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.6.west" "Weiter zur Schwimmerkammer" "westen" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.6.down" "Weiter zur Luke unter dem Haus" "unten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-7>
   <CHOICE "ebb.pump.7.examine" "Das raschelnde Messinggitter ansehen" "untersuche gitter" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.7.act" "Das raschelnde Messinggitter durchsuchen" "durchsuche gitter" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.7.east" "Weiter zur Schwimmerkammer" "osten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.7.north" "Weiter zum Vorplatz des trockenen Ventils" "norden" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-8>
   <CHOICE "ebb.pump.8.examine" "Den langen Windanzeiger ansehen" "untersuche anzeiger" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.8.act" "Den langen Windanzeiger berühren" "berühre anzeiger" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.8.south" "Weiter zum Ablaufschlitz" "süden" ,CHOICE-RETURN 85>
   <COND (,EBB-PUMP-6-USED
   <CHOICE "ebb.pump.8.east" "Weiter zur Luke unter dem Haus" "osten" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-PUMP-9>
   <CHOICE "ebb.pump.9.examine" "Die salzverkrustete Luke ansehen" "untersuche salzluke" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.9.act" "Die salzverkrustete Luke öffnen" "öffne salzluke" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.9.up" "Weiter zur Wandöffnung" "oben" ,CHOICE-RETURN 85>
   <COND (,EBB-PUMP-6-USED
   <CHOICE "ebb.pump.9.west" "Weiter zum Vorplatz des trockenen Ventils" "westen" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-WITNESS-1>
   <CHOICE "ebb.witness.1.examine" "Die Kerbe im Geländer ansehen" "untersuche kerbe" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.1.act" "Die Kerbe im Geländer berühren" "berühre kerbe" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.1.east" "Weiter zum zweiten Treppenabsatz" "osten" ,CHOICE-RETURN 85>
   <COND (,EBB-WITNESS-7-USED
   <CHOICE "ebb.witness.1.ne" "Weiter zum letzten Gang" "nordosten" ,CHOICE-RETURN 85> )>
   <CHOICE "ebb.witness.1.west" "Weiter zur Außengalerie" "westen" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-2>
   <CHOICE "ebb.witness.2.examine" "Die gerollte Zeugenliste ansehen" "untersuche liste" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.2.act" "Die gerollte Zeugenliste entrollen" "öffne liste" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.2.west" "Weiter zum niedrigen Zeugengeländer" "westen" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.2.up" "Weiter zum Lichtschacht" "oben" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-3>
   <CHOICE "ebb.witness.3.examine" "Den Knochenverschluss ansehen" "untersuche knochenverschluss" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.3.act" "Den Knochenverschluss öffnen" "öffne knochenverschluss" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.3.down" "Weiter zum zweiten Treppenabsatz" "unten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.3.north" "Weiter zur Gedenknische" "norden" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-4>
   <CHOICE "ebb.witness.4.examine" "Den Haken für rote Wolle ansehen" "untersuche wollhaken" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.4.act" "Den Haken für rote Wolle ziehen" "ziehe wollhaken" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.4.south" "Weiter zum Lichtschacht" "süden" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.4.down" "Weiter zur Rückseite der Lauschwand" "unten" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-5>
   <CHOICE "ebb.witness.5.examine" "Das hohle Horn ansehen" "untersuche horn" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.5.act" "Dem hohlen Horn lauschen" "höre horn" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.5.up" "Weiter zur Gedenknische" "oben" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.5.north" "Weiter zum Wächtersitz" "norden" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-6>
   <CHOICE "ebb.witness.6.examine" "Die lose Schieferplatte ansehen" "untersuche schiefer" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.6.act" "Die lose Schieferplatte abtasten" "berühre schiefer" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.6.south" "Weiter zur Rückseite der Lauschwand" "süden" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.6.west" "Weiter zur Lauscherecke" "westen" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-7>
   <CHOICE "ebb.witness.7.examine" "Das bewegliche Ohr ansehen" "untersuche ohr" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.7.act" "Das bewegliche Ohr drehen" "drehe ohr" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.7.east" "Weiter zum Wächtersitz" "osten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.7.up" "Weiter zum Rückweg des Glockenwärters" "oben" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-8>
   <CHOICE "ebb.witness.8.examine" "Die Filzauflage ansehen" "untersuche filzauflage" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.8.act" "Die Filzauflage drücken" "drücke filzauflage" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.8.down" "Weiter zur Lauscherecke" "unten" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.8.south" "Weiter zum letzten Gang" "süden" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-9>
   <CHOICE "ebb.witness.9.examine" "Den leeren Haken ansehen" "untersuche pflock" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.9.act" "Den leeren Haken berühren" "berühre pflock" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.9.north" "Weiter zum Rückweg des Glockenwärters" "norden" ,CHOICE-RETURN 85>
   <COND (,EBB-WITNESS-7-USED
   <CHOICE "ebb.witness.9.sw" "Weiter zum niedrigen Zeugengeländer" "südwesten" ,CHOICE-RETURN 85> )>)
 >>

<ROUTINE EBB-KEEPSAKE-CHOICES ()
 <COND
  (<AND <EQUAL? ,HERE ,EBB-SLIP-9> <IN? ,EBB-SLIP-9-FIX ,HERE>>
   <CHOICE "ebb.keepsake.take" "Den kleinen Knopf mitnehmen" "nimm knopf" ,CHOICE-INVESTIGATE 85>)
  (<AND <EQUAL? ,HERE ,EBB-KEEP-9> <HELD? ,EBB-SLIP-9-FIX> ,EBB-KEEP-9-USED <NOT ,EBB-KEEPSAKE-MATCHED>>
   <CHOICE "ebb.keepsake.compare" "Den Knopf mit dem Namensschild vergleichen" "vergleiche knopf mit namensschild" ,CHOICE-INVESTIGATE 94>)
  (<AND <IN? ,EKIT ,HERE> <HELD? ,EBB-SLIP-9-FIX> ,EBB-KEEPSAKE-MATCHED <NOT ,EBB-KEEPSAKE-GIVEN>>
   <CHOICE "ebb.keepsake.offer" "Kit den Knopf zurückgeben" "gib knopf zu kit" ,CHOICE-INTERACT 73>)>>

<ROUTINE EBB-CONNECTING-ROUTES ()
 <COND  (<AND <EQUAL? ,HERE ,EBB-SLIP-9> ,EBB-SLIP-8-USED>
   <CHOICE "ebb-slip-9.through" "Den Durchgang zum Fährendach nehmen" "nordosten" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,EBB-FARE-8> ,EBB-SLIP-8-USED>
   <CHOICE "ebb-fare-8.through" "Den Durchgang zu den Rückkehrstufen nehmen" "südwesten" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,EBB-PUMP-7> ,EBB-PUMP-6-USED>
   <CHOICE "ebb-pump-7.through" "Den Durchgang zum Kupferschreibtisch nehmen" "oben" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,EBB-WIRE-5> ,EBB-PUMP-6-USED>
   <CHOICE "ebb-wire-5.through" "Den Durchgang zum Ablaufschlitz nehmen" "unten" ,CHOICE-RETURN 84>)
>>

;"Sight rehearsal. Nothing here takes the place of the official evidence."
<GLOBAL EBB-SIGHT-INWARD <>>
<GLOBAL EBB-SIGHT-COVERED <>>
<GLOBAL EBB-SIGHT-SAW-NORMAL <>>
<GLOBAL EBB-SIGHT-SAW-REFLECTION <>>
<GLOBAL EBB-SIGHT-SHARED <>>

<ROUTINE EBB-MODEL-FERRY-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Auf den Bug ist ein Licht gemalt. Der weiße Punkt daneben ist eine Stelle, an der jemand den Lack abgerieben hat, keine zweite Lampe." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Zwei Bleistiftnotizen auf dem Regal lauten DREHEN und NOCHMALS HINEINSEHEN. Ein Nagel hält das Modell über den Notizen fest, damit die Kinder das Lehrstück nicht auseinandernehmen konnten." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Dein Daumen findet die blanke Stelle. Kit legte seinen früher genau dorthin, während er wartete, bis er an der Reihe war." CR>)
       (<VERB? TAKE>
        <TELL "Die Fähre ist von der Unterseite des Meeres aus am Regal festgeschraubt." CR>)>>

<ROUTINE EBB-SIGHT-CARD-F ()
 <COND (<AND <VERB? EBB-SHOW> <EQUAL? ,PRSI ,EKIT>>
        <COND (,EBB-SIGHT-SHARED
               <TELL "Kit gibt die Karte zurück und achtet darauf, sie nicht am alten Knick zu falten." CR>)
              (<AND ,EBB-SIGHT-SAW-NORMAL ,EBB-SIGHT-SAW-REFLECTION>
               <SETG EBB-SIGHT-SHARED T>
               <TELL "Du hältst die Karte so, dass Kit das eine kleine Loch sehen kann. Er wendet sich halb ab und sieht dann zurück. „Ich dachte, das zusätzliche Licht bedeutete, dass sie ein weiteres Boot geschickt hatten. Ich hielt einen Platz dafür frei.“ Er schiebt seine Hand ein Stück über die Bank und lässt den Platz zwischen euch frei." CR>)
              (T <TELL "„Früher dachte ich, es wären zwei Löcher.“ Kit fasst die Karte am Rand und lässt sie wieder los. „Steck sie in die Sichthaube und sieh mit der Klappe in beiden Stellungen hindurch. Ich möchte, dass du verstehst, warum.“" CR>)>)
       (<AND <EQUAL? ,PRSO ,EBB-SIGHT-CARD> <VERB? EXAMINE READ>>
        <TELL "Eine weiße Karte mit einem einzigen Nadelstich und einem dunklen Knick. Oben steht mit Bleistift: WEISSE KANTE ZUERST. ZÄHLE EIN LICHT ERST, WENN DU WEISST, WO ES IST." CR>)
       (<AND <EQUAL? ,PRSO ,EBB-SIGHT-CARD> <VERB? RUB>>
        <TELL "Der Knick wird nie mehr verschwinden. Die Ränder des Lochs dagegen sind noch scharf." CR>)>>

<ROUTINE EBB-SIGHT-HOOD-F ()
 <COND (<EQUAL? ,PRSI ,EBB-SIGHT-HOOD>
        <COND (<VERB? PUT PUT-ON>
               <COND (<NOT <EQUAL? ,PRSO ,EBB-SIGHT-CARD>>
                      <TELL "Nur eine feste Karte passt in die Rillen." CR>)
                     (<NOT <HELD? ,EBB-SIGHT-CARD>>
                      <TELL "Nimm zuerst die Übungskarte, damit du ihre weiße Kante einschieben kannst." CR>)
                     (T <MOVE ,EBB-SIGHT-CARD ,EBB-SIGHT-HOOD>
                        <TELL "Die weiße Kante gleitet in die beiden Rillen. Die Karte steht aufrecht, das kleine Loch genau vor der Mitte der Klappe." CR>)>)>)
       (<NOT <EQUAL? ,PRSO ,EBB-SIGHT-HOOD>> <RFALSE>)
       (<VERB? LOOK-INSIDE SEARCH>
        <COND (<NOT <IN? ,EBB-SIGHT-CARD ,EBB-SIGHT-HOOD>>
               <TELL "Du siehst eine deiner eigenen Wimpern, unscharf. In die leeren Rillen muss eine Karte, bevor der Blick etwas aussagt." CR>)
              (,EBB-SIGHT-COVERED
               <TELL "Aus der Haube siehst du nur das Gewebe des Segeltuchschirms; für den Versuch muss das Fenster frei sein." CR>)
              (,EBB-SIGHT-INWARD
               <SETG EBB-SIGHT-SAW-REFLECTION T>
               <TELL "Ein zweites Licht hängt eine Handbreit hinter dem ersten. Bewegst du den Kopf, gleitet es am kleinen Loch vorbei. Es bewegt sich mit dieser Scheibe, nicht mit dem Wasser." CR>)
              (T <SETG EBB-SIGHT-SAW-NORMAL T>
                 <TELL "Ein heller Punkt füllt das kleine Loch, genau über dem schwarzen Wasser. Wenn du den Kopf bewegst, bleibt der ferne Punkt, wo er war." CR>)>)
       (<VERB? EXAMINE>
        <TELL "Zwei Rillen weisen auf einen einzelnen Lichtpunkt am Fenster. Zum Hineinsehen halte dein Gesicht in die Haube; für eine andere Ansicht drehe die schwenkbare Klappe." CR>)>>

<ROUTINE EBB-SIGHT-FLAP-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Das Scharnier der Klappe hat zwei Anschläge: hinaus zum Wasser oder zurück vor ihre eigene Scheibe. Stellung: ">
        <COND (,EBB-SIGHT-INWARD <TELL "vor der Scheibe">)
              (T <TELL "nach draußen">)>
        <TELL ,PERIOD>)
       (<VERB? SPIN TURN MOVE PUSH>
        <SETG EBB-SIGHT-INWARD <NOT ,EBB-SIGHT-INWARD>>
        <COND (,EBB-SIGHT-INWARD
               <TELL "Du drehst die Klappe zurück vor die Scheibe. Vom Rand aus siehst du, wie sich das Silber einmal in seinem eigenen Spiegelbild dreht." CR>)
              (T <TELL "Du drehst die Klappe hinaus zum Wasser. Jetzt glänzt nur die vordere Kante." CR>)>)>>

<ROUTINE EBB-SIGHT-WINDOW-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE LISTEN>
        <COND (,EBB-SIGHT-COVERED
               <TELL "Der Schirm ist vor die Aussicht gezogen. Er hält Licht zurück, nicht Wind." CR>)
              (T <TELL "Auf dieser Seite des Glases siehst du eine Lampe draußen auf dem Wasser und die Übungsscheibe darüber, deutlich voneinander getrennt." CR>)>)
       (<VERB? RUB>
        <TELL "Unter deinem Ärmel wird ein beschlagenes Oval klar. Sofort beschlägt es wieder von beiden Seiten." CR>)>>

<ROUTINE EBB-SIGHT-SCREEN-F ()
 <COND (<VERB? EXAMINE LOOK-BEHIND>
        <COND (,EBB-SIGHT-COVERED
               <TELL "Der Schirm liegt flach am Fenster. Kein Licht erreicht den Sichtkasten." CR>)
              (T <TELL "Der Schirm hängt in Falten neben dem Fenster. Schließe ihn, um zu prüfen, was die Sichthaube ohne Licht zeigt." CR>)>)
       (<VERB? MOVE PULL PUSH OPEN CLOSE>
        <SETG EBB-SIGHT-COVERED
              <COND (<VERB? OPEN> <>) (<VERB? CLOSE> T) (T <NOT ,EBB-SIGHT-COVERED>)>>
        <COND (,EBB-SIGHT-COVERED
               <TELL "Das Segeltuch legt sich an das Glas und nimmt der Sichthaube das Licht, ohne die Klappe zu bewegen." CR>)
              (T <TELL "Du ziehst das Segeltuch zurück. Die echte Lampe ist noch dort, auf der anderen Seite des Wassers." CR>)>)>>

<ROUTINE EBB-SIGHT-CODA ()
 <COND (,EBB-SIGHT-SHARED
        <TELL "Einen Moment lang sucht ihr beide nach dem anderen Licht. Dann erinnert ihr euch gleichzeitig daran, warum es nur eines gab." CR CR>)>>

<ROUTINE V-EBB-SHOW ()
 <TELL "Sieht hin, hat aber nichts hinzuzufügen: " D ,PRSI "." CR>>

;"The night return: this tide moves once and strands the cork safely."

<GLOBAL EBB-DRIFT-PHASE 0>
<GLOBAL EBB-DRIFT-SWEEP-DOWN <>>
<GLOBAL EBB-DRIFT-NAMED <>>

<ROUTINE EBB-DRIFT-LAND ()
 <FSET ,EBB-DRIFT-FLOAT ,TAKEBIT>
 <COND (,EBB-DRIFT-SWEEP-DOWN
        <SETG EBB-DRIFT-PHASE 4> <MOVE ,EBB-DRIFT-FLOAT ,EBB-DRIFT-RIB>
        <COND (<EQUAL? ,HERE ,EBB-DRIFT-RIB>
               <TELL "Die Stange teilt die Strömung. Der Korken kommt in der flachen Mulde zu deinen Füßen zur Ruhe." CR>)>)
       (T <SETG EBB-DRIFT-PHASE 3> <MOVE ,EBB-DRIFT-FLOAT ,EBB-DRIFT-GRATE>
          <COND (<EQUAL? ,HERE ,EBB-DRIFT-GRATE>
                 <TELL "Der Korken stößt einmal gegen die Stäbe. Das letzte Wasser gleitet darunter hindurch und lässt ihn quer über zwei Stäben in Reichweite liegen." CR>)
                (<EQUAL? ,HERE ,EBB-DRIFT-RIB ,EBB-DRIFT-OAR>
                 <TELL "Etwas stößt einmal gegen den Fangrost und dann nicht wieder." CR>)>)>
 <DISABLE <INT I-EBB-DRIFT>>
 <RTRUE>>

<ROUTINE I-EBB-DRIFT ()
 <COND (<EQUAL? ,EBB-DRIFT-PHASE 1>
        <SETG EBB-DRIFT-PHASE 2> <MOVE ,EBB-DRIFT-FLOAT ,EBB-DRIFT-RIB>
        <COND (,EBB-DRIFT-SWEEP-DOWN <EBB-DRIFT-LAND>)
              (T <ENABLE <QUEUE I-EBB-DRIFT 3>>
                 <COND (<EQUAL? ,HERE ,EBB-DRIFT-TONGUE ,EBB-DRIFT-RIB>
                        <TELL "Die Strömung trägt den Korken um die versunkene Bootsrippe. Beim Drehen siehst du, dass auch seine Unterseite weiß ist." CR>)>)>)
       (<EQUAL? ,EBB-DRIFT-PHASE 2> <EBB-DRIFT-LAND>)>
 <RFALSE>>

<ROUTINE EBB-DRIFT-SHORE-F (RARG)
 <COND (<EQUAL? .RARG ,M-ENTER>
        <COND (<ZERO? ,EBB-DRIFT-PHASE>
               <SETG EBB-DRIFT-PHASE 1> <ENABLE <QUEUE I-EBB-DRIFT 3>>)> <RFALSE>)
       (<EQUAL? .RARG ,M-LOOK>
        <COND (<EQUAL? ,HERE ,EBB-DRIFT-TONGUE>
               <TELL "Die Kiesel geben unter deinen Stiefeln etwas nach. Dahinter ist die Strömung zu schnell, um hineinzutreten. Im Norden liegt der Damm, im Osten eine alte Bootsrippe und im Südwesten das hohle Ruder.">)
              (<EQUAL? ,HERE ,EBB-DRIFT-RIB>
               <TELL "Eine alte Bootsrippe bricht neben einer Eisenstange die Strömung. Im Westen liegen Kiesel, im Süden der Fangrost. Blauer Faden markiert die Rampe im Osten.">)
              (T <TELL "Du kannst auf dem landseitigen Rand des Fangrosts stehen. Wasser fließt frei durch seine langen Stäbe. Im Norden liegt die alte Bootsrippe, im Westen das hohle Ruder und im Osten eine trockene Wachsbank.">)>
        <COND (<AND <IN? ,EBB-DRIFT-FLOAT ,HERE> <FSET? ,EBB-DRIFT-FLOAT ,NDESCBIT>>
               <COND (<EQUAL? ,EBB-DRIFT-PHASE 1 2>
                      <TELL " Ein weißer Korkschwimmer treibt draußen in der Strömung, weit außerhalb der Reichweite deiner ausgestreckten Hand.">)
                     (<EQUAL? ,EBB-DRIFT-PHASE 3 4>
                      <TELL " Ein weißer Korkschwimmer liegt hier gestrandet, nah genug, um ihn zu nehmen.">)>)>
        <CRLF> <RTRUE>)>>

<ROUTINE EBB-DRIFT-FLOAT-F ()
 <COND (<AND <VERB? EBB-SHOW> <EQUAL? ,PRSI ,EKIT>>
        <COND (,EBB-DRIFT-NAMED <TELL "Kit blickt auf die feuchte Seite des Korkens. „Er brauchte uns nicht, um zurückzukommen“, sagt er." CR>)
              (T <SETG EBB-DRIFT-NAMED T>
                 <TELL "„Die Nachtrückkehr“, sagt Kit sofort. Er hält die Hände darum, ohne ihn ganz zu berühren. „Vor einer Überfahrt setzten wir ihn aus, damit der Rost uns zeigte, wohin das Wasser floss. In jener Nacht habe ich ihn selbst ausgesetzt.“ Er lässt die Hände sinken. „Als er zurückkam, wurde er eingetragen. Ich nicht.“" CR>)>
        <RTRUE>)
       (<AND <VERB? TAKE MOVE RUB> <EQUAL? ,EBB-DRIFT-PHASE 1 2>>
        <COND (<EQUAL? ,HERE ,EBB-DRIFT-TONGUE>
               <TELL "Der Korken ist eine Armlänge weiter entfernt, als dein Arm reicht. Die Strömung trägt ihn nach Osten an der Bootsrippe vorbei, nicht aufs Meer hinaus." CR>)
              (T <TELL "Deine Finger greifen ins Leere. Die Eisenstange könnte ihn ins flache Wasser lenken; der Fangrost liegt gleich stromabwärts." CR>)> <RTRUE>)
       (<VERB? EXAMINE READ>
        <COND (<EQUAL? ,EBB-DRIFT-PHASE 1 2>
               <TELL "Etwas Rundes und Hartes glänzt jedes Mal, wenn das Wasser es dreht. Aus dieser Entfernung kannst du den Rand nicht erkennen." CR>)
              (T <TELL "Im weißen Korken ist eine Kerbe, mit gelbem Wachs gefüllt. Das Wachs hat das Wasser von zwei kleinen eingestanzten Punkten ferngehalten." CR>)> <RTRUE>)
       (<VERB? SWIM> <TELL "Das ablaufende Wasser zerrt an den Steinen vor deinen Stiefeln. Der Korken hat einen sichereren Weg als du." CR> <RTRUE>)>>

<ROUTINE EBB-DRIFT-SWEEP-F ()
 <COND (<VERB? EXAMINE>
        <COND (,EBB-DRIFT-SWEEP-DOWN <TELL "Die Eisenstange liegt quer über der schmalen Strömung und weist in eine Mulde, die nicht tiefer als dein Daumen ist." CR>)
              (T <TELL "Das eiserne Ende hängt frei. Senkst du die Stange, teilt sie die Strömung und lenkt alles Treibende in eine flache Mulde zu deinen Füßen." CR>)> <RTRUE>)
       (<VERB? LOWER PUSH MOVE>
        <COND (,EBB-DRIFT-SWEEP-DOWN <TELL "Die Eisenstange liegt bereits quer über der schmalen Strömung." CR>)
              (T <SETG EBB-DRIFT-SWEEP-DOWN T>
                 <TELL "Du senkst das Eisen in den Strom. Eine Schaumlinie biegt ins flache Wasser ab." CR>
                 <COND (<EQUAL? ,EBB-DRIFT-PHASE 2> <EBB-DRIFT-LAND>)>)> <RTRUE>)
       (<VERB? RAISE>
        <COND (,EBB-DRIFT-SWEEP-DOWN <SETG EBB-DRIFT-SWEEP-DOWN <>> <TELL "Das Wasser gleitet wieder geradewegs unter dem angehobenen Eisen hindurch." CR>)
              (T <TELL "Das Eisen hängt bereits frei." CR>)> <RTRUE>)>>

<ROUTINE EBB-DRIFT-RIB-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Nur ein Stück des Boots ragt aus dem Wasser. Ein Faden sauberen Schaums zieht darum herum zum Rost; die Eisenstange könnte diesen Faden teilen." CR>)
       (<VERB? RUB LISTEN>
        <TELL "Die Rippe bewegt sich von selbst ein wenig in der Strömung. Kein Rumpf antwortet ihr." CR>)>>

<ROUTINE EBB-DRIFT-OAR-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE> <TELL "Die Unterseite ist blank gescheuert. Eine lange Rinne weist dem Wasser den Weg nach Osten zum Rost; unterwegs muss nichts herausgefischt werden." CR>)
       (<VERB? LISTEN KNOCK> <TELL "Das erste Klopfen ist Holz. Das zweite kommt aus der kleinen Lufttasche darunter. Dann wird der Wasserlauf still genug, um den Rost zu hören." CR>)
       (<VERB? TAKE> <TELL "Das Ruder steckt zwischen zwei Steinen, so absichtlich angebracht wie eine Rinne unter einem Dach." CR>)>>

<ROUTINE EBB-DRIFT-THREAD-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Der blaue Faden säumt die helle Salzlinie genau auf Daumenhöhe. Im Süden hat sich jemand die Mühe gemacht, die Bank trocken zu halten." CR>)
       (<VERB? RUB MOVE>
        <TELL "Der Faden schneidet eine weiße Linie in deinen Finger, bevor er sich bewegt. Er hat keinen Spielraum." CR>)>>

<ROUTINE EBB-DRIFT-GRATE-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<IN? ,EBB-DRIFT-FLOAT ,HERE> <TELL "Zwei Stäbe halten den Schwimmer am Rand fest. Nichts zieht ihn wieder hinaus." CR>)
              (T <TELL "Die Stäbe verlaufen längs zur Strömung. Alles, was breit genug ist, bleibt quer darauf liegen, wenn das letzte Wasser abläuft." CR>)>)
       (<VERB? OPEN MOVE>
        <TELL "Die beiden Enden sind am Stein befestigt. Du kannst alles erreichen, was an den Stäben strandet, ohne sie zu öffnen." CR>)>>

<ROUTINE EBB-DRIFT-BENCH-F ()
 <COND (<AND <EQUAL? ,PRSI ,EBB-DRIFT-BENCH-FIX> <VERB? PUT PUT-ON>
             <EQUAL? ,PRSO ,EBB-DRIFT-FLOAT>>
        <MOVE ,EBB-DRIFT-FLOAT ,EBB-DRIFT-BENCH-FIX>
        <TELL "Der Korken passt in die Rinne, ohne zu rollen. Das Wachs liegt genau auf einem der alten Daumenabdrücke. Jemand tat dies jedes Mal, wenn er zurückkam." CR>
        <RTRUE>)
       (<AND <EQUAL? ,PRSO ,EBB-DRIFT-BENCH-FIX> <VERB? EXAMINE SEARCH>>
        <TELL "Jemand hielt das Meerwasser gerade lange genug vom Wachs fern, um es zu erneuern. Die Rinne ist rund und etwa so breit wie ein Korken.">
        <COND (<IN? ,EBB-DRIFT-FLOAT ,EBB-DRIFT-BENCH-FIX> <TELL " Der Korken liegt jetzt darin.">)> <CRLF> <RTRUE>)>>

<ROUTINE EBB-DRIFT-DOORSTONE-F ()
 <COND (<VERB? EXAMINE READ LOOK-UNDER>
        <TELL "Die Kerbe für den Hinweg ist eckig, die für den Heimweg rund abgenutzt. Jemand gab jeder ankommenden Person eine leichte Stufe, die auf dem Weg hinaus niemand benutzte." CR>)
       (<VERB? RUB KNOCK>
        <TELL "Die glatt geriebene Kante bleibt wärmer als der Stein darum. Früher gab es hier eine Tür, durch die es sich lohnte, nach Hause zu kommen." CR>)>>

<ROUTINE EBB-DRIFT-CODA ()
 <COND (,EBB-DRIFT-NAMED
        <TELL "Du erinnerst dich, wie Kit den Korken nannte. Ein Ding konnte allein zurückkommen und ins Buch eingetragen werden. Ein Name sollte niemanden brauchen, der am Rost wartet." CR CR>)>>

;"Only bridge into older authored scenes. The new rooms use their own
   Zork declarations and the generic reader, not a duplicate exit list."
<ROUTINE EBB-DRIFT-CHOICES ()
 <COND (<EQUAL? ,HERE ,CAUSEWAY>
        <CHOICE "ebb.drift.enter" "Nach Süden auf die Kieselsteine treten" "süden" ,CHOICE-RETURN 65>
        <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,EBB-FARE-9>
        <CHOICE "ebb.drift.doorstone" "Nach Westen über den Türstein gehen" "westen" ,CHOICE-RETURN 65>
        <CHOICE-DETAILS "group" "move">)>
 <COND (<AND <IN? ,EKIT ,HERE> <HELD? ,EBB-DRIFT-FLOAT> <NOT ,EBB-DRIFT-NAMED>>
        <CHOICE "ebb.drift.recognize" "Kit den Korkschwimmer zeigen" "zeige korkschwimmer zu kit" ,CHOICE-INTERACT 79>)>>
