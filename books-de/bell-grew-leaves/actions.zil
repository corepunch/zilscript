<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX WALK ACROSS OBJECT = V-CROSS>
<SYNTAX PULL OBJECT FROM OBJECT = V-TAKE PRE-TAKE>
;"Words a child reaches for: the tile shows the wick fitted and dipped."
<SYNTAX FIT OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX FIT OBJECT (HELD HAVE) ON OBJECT = V-PUT PRE-PUT>
<SYNTAX HANG OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX HANG OBJECT (HELD HAVE) ON OBJECT = V-PUT PRE-PUT>
<SYNTAX DIP OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX DIP OBJECT = V-SOAK>
<SYNONYM DIP SOAK DUNK>
<SYNTAX ATTACK OBJECT = V-ATTACK>
<SYNTAX HINT = V-BOOK-HINT>
<SYNTAX CALL TO OBJECT = V-CALL-ACROSS>
<SYNTAX YELL TO OBJECT = V-CALL-ACROSS>

<ROUTINE V-CALL-ACROSS ()
 <COND (<EQUAL? ,PRSO ,HOLLOW> <TELL "Du formst die Hände zum Trichter und rufst. Der Nebel gibt deine Stimme ein wenig leiser zurück. Die Nachbarn antworten nicht." CR>)
       (T <TELL "Deine Stimme trägt bis zum nächsten Stein und verschwindet dann im Nebel." CR>)>>
<SYNONYM HINT HINTS HELP>
<ROUTINE V-SOAK ()
 <COND (<NOT <EQUAL? ,PRSO ,WICK>> <TELL "Das braucht nicht nass zu werden." CR>)
       (<NOT <HELD? ,WICK>> <TELL "Du müsstest den Docht zuerst in der Hand halten." CR>)
       (<EQUAL? ,HERE ,SPRING> <PERFORM ,V?PUT ,WICK ,TROUGH> <RTRUE>)
       (T <TELL "Hier gibt es kein Wasser. Am Quellweg kannst du Dinge einweichen." CR>)>>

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
 <COND (<NOT ,PATTERN-KNOWN>
        <SHOW-HINT 1
           "Die Glocke schweigt schon lange."
           "Im Schilflager erfährst du, wie man sie versorgt."
           "Suche bei den Vorräten nach einer bemalten Tafel."
           "UNTERSUCHE SIGNALTAFEL im Schilflager.">)
       (<AND <NOT ,WET-WICK> <IN? ,WICK ,BELL>>
        <SHOW-HINT 2
           "Der Docht klingt an seinem Platz nicht richtig."
           "Wasser verändert, was Schilf vermag."
           "Nimm den Docht heraus und weiche ihn an der Quelle ein."
           "NIMM DOCHT; geh zum Quellweg; LEGE DOCHT IN SCHALE.">)
       (<AND <NOT ,WET-WICK> <NOT <HELD? ,WICK>>>
        <SHOW-HINT 3
           "Das erste Bild auf der Tafel zeigt etwas, das du halten kannst."
           "Der Docht wartet ganz in der Nähe."
           "Heb den Schilfdocht auf."
           "NIMM DOCHT.">)
       (<AND <NOT ,WET-WICK> <NOT ,FLOWING>>
        <SHOW-HINT 4
           "Der Docht braucht Wasser, aber es fließt nicht."
           "Am Quellweg gibt es einen Messingauslauf."
           "Sieh nach, wohin der Auslauf zeigt, und dreh den Hahn."
           "UNTERSUCHE AUSLAUF; DREHE HAHN am Quellweg.">)
       (<NOT ,WET-WICK>
        <SHOW-HINT 5
           "Der Docht ist trocken und das Wasser fließt."
           "Die Einweichschale fängt das Wasser auf."
           "Leg den Docht in die Einweichschale, während das Wasser fließt."
           "LEGE DOCHT IN SCHALE.">)
       (<NOT <FSET? ,SHUTTER ,OPENBIT>>
        <SHOW-HINT 6
           "Die Blätter brauchen einen Weg nach draußen."
           "Am Ladenabsatz gibt es einen Frostladen."
           "Öffne den Laden als Ausgang zur Senke."
           "ÖFFNE LADEN.">)
       (<NOT <IN? ,WICK ,BELL>>
        <SHOW-HINT 7
           "Die Glocke ist leer."
           "Der Docht ist nass und bereit."
           "Leg den nassen Docht zurück in die Glocke."
           "LEGE DOCHT IN GLOCKE.">)
       (T
        <SHOW-HINT 8
           "Alles ist an seinem Platz."
           "Die Glocke ist bereit."
           "Läute die Glocke."
           "LÄUTE GLOCKE.">)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T>
 <SETG HERE ,COURT> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "Drei Klopfzeichen dringen durch den Nebel. Das Dorf jenseits der Senke wartet auf eine Antwort. Die Erwachsenen haben dir die Glocke anvertraut." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE COURT-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Nebel perlt an der Hofmauer. Die alte Wurzelglocke hängt tief.">
        <COND (<IN? ,WICK ,BELL> <TELL " Ein Docht hängt an einer Wurzel.">)>
        <COND (,LEAF-GROWN <TELL " Ein blasses Blatt hält sich noch am Rand.">)>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL " Ein Luftzug bewegt die Wurzeln.">)>
        <TELL " Ein niedriger Durchgang führt im Osten ins Schilflager. Der Quellweg steigt nach Norden an." CR>
        <TELL "Asche treibt vom unteren Tor herauf. Über dir fangen blasse Blätter auf dem Dach das Licht ein." CR>)>>
<ROUTINE STORE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Die Schilfbündel duften wie ein Feld im August. Über einem Regal hängt eine bemalte Signaltafel.">
        <TELL " Im Westen geht es zurück zum Hof." CR>
        <TELL "Unten liegt der Lagerfuß, oben die Regalluke." CR>)>>
<ROUTINE SPRING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Neben einer Einweichschale ragt ein Drehauslauf aus dem moosigen Fels.">
        <COND (,FLOWING <TELL " Wasser zittert in der Schale.">)
              (T <TELL " Die Schale ist trocken.">)>
        <TELL " Der Hof liegt im Süden; Steinstufen führen nach Osten zum Laden." CR>
        <TELL "Vom Weg hinauf zur Wärmhütte klingt Wasser herüber." CR>)>>
<ROUTINE LANDING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Wo der Absatz endet, beginnt der Nebel.">
        <COND (<FSET? ,SHUTTER ,OPENBIT>
               <TELL " Nebel zieht durch den offenen Frostladen.">)
              (T <TELL " Ein geschlossener Frostladen zeigt zur Senke.">)>
        <TELL " Steinstufen führen westwärts zum Quellweg hinunter." CR>
        <TELL "Hinauf zum Grat wird der Nebel dünner." CR>)>>

<ROUTINE BELL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Glocke ist aus einem Stück alten Holzes geschnitzt, nicht aus Metall. Ein harter Schlag würde sie nur zerbrechen. Blasse, trockene und dünne Wurzeln wachsen um ihren Rand. Eine davon hat ein kleines rundes Loch, genau groß genug für einen Docht.">
        <COND (<IN? ,WICK ,BELL> <TELL " Der Schilfdocht sitzt fest in dem Loch.">)
              (<HELD? ,WICK> <TELL " Der Schilfdocht, den du trägst, würde hineinpassen.">)>
        <COND (,LEAF-GROWN <TELL " Ein winziges blasses Blatt hängt vom Rand und neigt sich noch immer zur Senke.">)>
        <CRLF>)
       (<VERB? LISTEN>
        <COND (,LEAF-GROWN <TELL "Ein kleines Blatt streift das Holz. Es hebt sich zum Laden und kommt dann zur Ruhe, die weiße Seite verborgen. Die Glocke wartet nicht auf ein lauteres Geräusch." CR>)
              (<AND ,WET-WICK <IN? ,WICK ,BELL>> <TELL "Du hörst Wasser durch das Holz aufsteigen, einen leiseren Klang als Regen." CR>)
              (T <TELL "Mit dem Ohr am Holz hörst du deinen Herzschlag und dann drei sehr ferne Klopfzeichen von jenseits der Senke." CR>)>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,BELL> <EQUAL? ,PRSO ,WICK>>
        <MOVE ,WICK ,BELL> <FSET ,WICK ,NDESCBIT>
        <TELL "Du schiebst den Schilfdocht in das Loch, und die Wurzel hält ihn fest. Genug schaut noch heraus, um ihn wieder herauszuziehen." CR>)
       (<VERB? RING>
        <COND (<NOT <IN? ,WICK ,BELL>> <TELL "Tuk. Die Holzglocke gibt einen dumpfen Schlag von sich, der nicht einmal die Mauer erreicht. Eine blasse Wurzel krümmt sich wie ein trockener Finger. Festeres Läuten hilft nicht. Diese Glocke muss anders sprechen." CR>)
              (<NOT ,WET-WICK> <TELL "Der trockene Schilfdocht klappert im Loch. Das Holz ist durstig, nicht locker, und ein trockener Docht hat ihm nichts zu geben." CR>)
              (<AND <NOT <FSET? ,SHUTTER ,OPENBIT>> ,LEAF-GROWN>
               <TELL "Das kleine Blatt hebt sich und fällt dann wieder an den Rand. Es braucht einen Luftzug bis zur Senke, kein weiteres Läuten." CR>)
              (<NOT <FSET? ,SHUTTER ,OPENBIT>>
               <SETG LEAF-GROWN T>
               <TELL "Wasser steigt durch den nassen Docht ins Holz, und mit leisem Rascheln entfaltet sich am Rand ein winziges blasses Blatt. Es neigt sich zur Senke, hält dann inne und sinkt herab. Etwas Eckiges hält den Nebel zurück, und das Blatt findet keinen Ausweg." CR>)
              (T <SCORE-UPD 10> <TELL "Die Glocke gibt keinen Laut von sich. ">
                 <COND (,LEAF-GROWN <TELL "Das hängende Blatt hebt sich in den Luftzug. Zwei weitere entfalten sich daneben.">)
                       (T <TELL "Wasser steigt durch den nassen Docht, und drei kleine Blätter entfalten sich am Rand.">)>
                 <TELL " Alle drei lösen sich und segeln durch den Laden. Das erste dreht seine weiße Seite nach oben, dann das zweite und das dritte. Du wartest, bis deine Finger kalt werden. Dann drehen sich weit draußen im Nebel drei weiße Blätter zur Antwort. Die ganze Zeit hat jemand mit dir in der Kälte gestanden." CR CR>
                 <BL-ROUNDS-EPILOGUE>
                 <COND (,BL-TAP-HEARD <TELL "Du denkst an das Lachen, das die Schale auffing, und daran, wie schnell es wieder verstummte. Du winkst, statt zu rufen." CR CR>)>
                 <TELL "ENDE – DREI BLÄTTER FÜR JA" CR>
                 <FINISH> <RTRUE>)>)
       (<VERB? RUB>
        <TELL "Das Holz ist glatt und kühl, die Wurzeln fühlen sich trocken an wie alte Brotkrusten. Eine Wurzel krümmt sich sanft zu deinen Fingern, als hätte sie Durst." CR>)
       (<VERB? BRUSH>
        <TELL "Du streichst etwas grauen Staub vom Rand. Darunter liegt das warme Braun einer Kastanie." CR>)
       (<VERB? SMELL>
        <TELL "Es riecht nach Waldboden nach einer langen trockenen Woche: Sägespäne, Rinde und alte Blätter." CR>)
       (<VERB? KNOCK>
        <TELL "Du klopfst leise. Tok. Der Klang ist klein und flach und verstummt, bevor er die Mauer erreicht. Jenseits der Senke könnte ihn niemand hören." CR>)
       (<VERB? MOVE PUSH>
        <TELL "Du gibst der Glocke einen sanften Schubs. Sie schwingt ein wenig am Balken und knarrt; ein paar Flocken trockener Rinde schweben herab." CR>)
       (<VERB? LOOK-UNDER LOOK-INSIDE SEARCH>
        <TELL "Du gehst in die Hocke und siehst in die Glocke hinauf. Innen ist sie hohl und dunkel, und es riecht nach Staub. Wurzeln durchziehen das Holz wie die Adern eines Blattes.">
        <COND (<IN? ,WICK ,BELL> <TELL " Der Schilfdocht ragt aus seinem Loch in der Wurzel.">)>
        <CRLF>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BELL>>
        <TELL "Die Glocke hängt an einem dicken Balken und ist viel zu groß zum Tragen. Außerdem gehört sie genau hierher." CR>)
       (<VERB? KICK ATTACK STRIKE>
        <TELL "Du würdest der Dorfglocke niemals wehtun. Sie ist so alt und brüchig, dass ein harter Schlag sie zerbrechen würde; dabei ist sie die einzige Stimme des Dorfes." CR>)>>
<ROUTINE WICK-F ()
 <COND (<AND <VERB? TAKE> <FSET? ,WICK ,NDESCBIT>> <FCLEAR ,WICK ,NDESCBIT> <RFALSE>)
       (<AND <VERB? MOVE> <IN? ,WICK ,BELL>>
        <MOVE ,WICK ,WINNER> <FCLEAR ,WICK ,NDESCBIT>
        <TELL "Du ziehst den Schilfdocht aus der Wurzel. Er löst sich leicht." CR>)
       (<AND <VERB? MOVE> <HELD? ,WICK>>
        <TELL "Du schwenkst den Docht. Er ist federleicht." CR>)
       (<VERB? MOVE>
        <TELL "Du stupst den Docht mit der Fußspitze an, und er rollt ein Stück." CR>)
       (<VERB? EXAMINE>
        <COND (,WET-WICK <TELL "Das Schilf ist dunkel und schwer vom Quellwasser. Wenn du es drückst, läuft etwas davon über deinen Daumen." CR>)
              (T <TELL "Ein kurzer, hohler Schilfhalm, federleicht und so zugeschnitten, dass er genau in etwas Kleines passt. Steht ein Ende eines Dochts im Wasser, kriecht das Wasser darin empor, sogar bergauf." CR>)>)
       (<VERB? SMELL>
        <COND (,WET-WICK <TELL "Es riecht nach kaltem Quellwasser und grünen Halmen." CR>)
              (T <TELL "Es riecht wie ein sommerliches Flussufer, trocken und süß." CR>)>)
       (<VERB? WAVE>
        <COND (,WET-WICK <TELL "Du winkst einen kleinen Gruß. Zwei kalte Tropfen landen auf deiner Nase, doch das Schilf bleibt durchnässt." CR>)
              (T <TELL "Du dirigierst drei imaginäre Töne. Das Schilf ist ein ausgezeichneter Taktstock und hat keine Meinung zu deinem Gesang." CR>)>)
       (<VERB? SHAKE>
        <COND (,WET-WICK <TELL "Tropfen fliegen ab und prasseln auf deine Schuhe, doch das Schilf bleibt dunkel und ganz durchtränkt." CR>)
              (T <TELL "Es klappert leise und trocken wie ein Strohhalm mit einem Samenkorn darin." CR>)>)
       (<VERB? SQUEEZE>
        <COND (,WET-WICK <TELL "Ein Rinnsal kalten Wassers läuft über deinen Daumen. Innen ist noch reichlich mehr." CR>)
              (T <TELL "Es knistert leise. Kein Tropfen Wasser ist darin." CR>)>)
       (<VERB? LOOK-INSIDE>
        <COND (,WET-WICK <TELL "Du spähst ins Ende und siehst Wasser im hohlen Halm glänzen." CR>)
              (T <TELL "Du schaust durch den hohlen Halm wie durch ein winziges Fernrohr. Er ist leer, und am anderen Ende siehst du Tageslicht." CR>)>)>>
<ROUTINE TILE-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (<NOT ,PATTERN-KNOWN> <SCORE-UPD 5>)>
        <SETG PATTERN-KNOWN T>
        <TELL "Auf der Tafel stehen keine Worte, nur drei Bilder nebeneinander, wie eine Anleitung für jemanden, der noch nicht lesen kann. Erstens: ein Schilfdocht in einer Schale Wasser. Zweitens: der Docht in einem Loch in den Wurzeln der Glocke. Drittens: drei weiße Blätter, die durch einen offenen Laden hinausfliegen. Darunter hat jemand ein viertes Blatt gemalt, es sich dann anders überlegt und es durchgestrichen." CR>)
       (<VERB? RUB>
        <TELL "Die Farbe ist glatt und stellenweise abgeplatzt. Viele Finger sind diesen Bildern schon vor deinen gefolgt." CR>
        <COND (,LEAF-GROWN
               <TELL "Dein Finger kehrt zum durchgestrichenen Blatt zurück. Sein Stiel biegt sich genau wie der des kleinen Blattes an deiner Glocke. Vielleicht hat auch die Person, die es malte, eines zurücksinken sehen." CR>)>)
       (<VERB? SMELL>
        <TELL "Alte Farbe und Staub, mit einer Spur Leinöl." CR>)
       (<VERB? LOOK-UNDER>
        <COND (<IN? ,WICK ,STORE> <TELL "Auf dem Regal darunter liegt ein kurzer Schilfdocht, sorgfältig abgelegt, als sollte gerade du ihn finden." CR>)
              (T <TELL "Auf dem staubigen Regal ist eine saubere Stelle in Form eines Dochts, wo er früher lag." CR>)>
        <TELL "In die Unterkante der Tafel ist ein schiefes Blatt geritzt. Deine Mutter hat es dir gezeigt, bevor sie zur Backstube hinunterging. „Meines ist beim ersten Mal zurückgefallen“, sagte sie. „Ich kümmere mich ums Brot. Ich stehe nicht im Durchgang und zähle deine.“" CR>)
       (<VERB? MOVE SPIN>
        <TELL "Die Tafel ist fest an der Wand befestigt. Die Bilder liest man von links nach rechts; man dreht sie nicht wie ein Rad." CR>)
       (<VERB? KNOCK>
        <TELL "Tok, tok. Fester gebrannter Ton, gut an der Wand befestigt." CR>)
       (<VERB? TAKE>
        <TELL "Die Tafel ist fest an der Wand befestigt. Sie soll für die nächste Person bleiben, die sie braucht." CR>)>>
<ROUTINE BUNDLES-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Dutzende lange Schilfhalme, mit Schnur zu Bündeln gebunden, warten darauf, eines Tages zu Dochten geschnitten zu werden. Sie sind lang und gebogen und an den Enden grün. Der eine gute Docht wurde bereits zugeschnitten und aufs Regal gelegt." CR>)
       (<VERB? TAKE MOVE PULL>
        <TELL "Du ziehst einen langen Halm heraus, betrachtest ihn und schiebst ihn zurück. Er ist viel zu lang und krumm, um irgendwo hineinzupassen. Die Bündel rascheln, als würden sie sich wieder zurechtrücken." CR>)
       (<VERB? SMELL>
        <TELL "Sie riechen wie ein Heuboden im Sommer." CR>)
       (<VERB? RUB LISTEN>
        <TELL "Als du sie streifst, flüstern die Halme aneinander wie Menschen, die ein Geheimnis teilen." CR>)>>
<ROUTINE SPOUT-F ()
 <COND (<VERB? EXAMINE>
        <SETG SPOUT-SEEN T>
        <COND (,FLOWING <TELL "Die Messingöffnung des Auslaufs zeigt in die Einweichschale. Sie dreht sich auf einem Stift." CR>)
              (T <TELL "Die Messingöffnung zeigt an der Einweichschale vorbei, sodass das Quellwasser in einer Felsspalte versickert. Der Auslauf sitzt auf einem Stift; du könntest ihn drehen und das Wasser in die Schale leiten." CR>)>)
       (<VERB? SPIN>
        <SETG SPOUT-SEEN T>
        <COND (,FLOWING <SETG FLOWING <>> <TELL "Du drehst den Auslauf weg. Das Wasser spritzt wieder in die Felsen, und die Schale leert sich durch einen haardünnen Riss." CR>)
              (T <SETG FLOWING T> <TELL "Quietschend drehst du den Auslauf. Wasser strömt in die Einweichschale und füllt sie schneller, als es durch den Riss abfließt." CR>)>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,WICK> <EQUAL? ,PRSI ,SPOUT>>
        <TELL "Der Strahl würde dir den Docht aus den Fingern reißen. Dreh den Auslauf zur Einweichschale, wo du dem Schilf ordentlich zu trinken geben kannst." CR>)
       (<VERB? MOVE PUSH>
        <TELL "Der Auslauf wackelt auf seinem Stift. Er ist zum Drehen gemacht, nicht zum Schieben." CR>)
       (<VERB? RUB>
        <TELL "Das Messing ist eisig kalt und glatt von Spritzwasser. Deine Finger kribbeln, als du sie zurückziehst." CR>)
       (<VERB? LISTEN>
        <COND (,FLOWING <TELL "Das Wasser trommelt mit fröhlichem, hohlem Klang in die Schale." CR>)
              (T <TELL "Das Wasser gurgelt aus dem Auslauf und plätschert an der Schale vorbei in die Felsen." CR>)>)
       (<VERB? SMELL>
        <TELL "Kaltes Wasser und nasses Messing, wie Münzen in einer Pfütze." CR>)
       (<VERB? TAKE>
        <TELL "Der Auslauf sitzt tief im Fels. Er lässt sich drehen, aber nicht herausziehen." CR>)>>
<ROUTINE TROUGH-F ()
 <COND (<VERB? EXAMINE>
        <COND (,FLOWING <TELL "Klares Wasser schwappt über den niedrigen Rand der Schale. Es ist gerade tief genug, um etwas Kleines wie einen Docht einzuweichen.">
               <COND (<HELD? ,WICK> <TELL " Du hältst den Schilfdocht über das Wasser.">)>
               <CRLF>)
              (T <TELL "Die Steinschale ist leer, bis auf einen haardünnen Riss am Boden. Der Drehauslauf ist nah genug, sie zu füllen, wenn er in diese Richtung zeigte." CR>)>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,WICK> <EQUAL? ,PRSI ,TROUGH>>
        <COND (,FLOWING <COND (<NOT ,WET-WICK> <SCORE-UPD 5>)> <SETG WET-WICK T> <TELL "Du tauchst den Schilfdocht ins Wasser. Er saugt sich voll und wird von einem Ende bis zum anderen dunkel. Du hebst ihn heraus, bevor er forttreiben kann." CR>)
              (T <TELL "Die Schale ist leer. Hier würde das Schilf nicht nasser werden." CR>)>)
       (<VERB? RUB>
        <COND (,FLOWING <TELL "Das Wasser ist so kalt, dass deine Finger schmerzen. Du ziehst die Hand schnell heraus." CR>)
              (T <TELL "Der Stein ist trocken und rau. Dein Finger findet den dünnen Riss am Boden." CR>)>)
       (<VERB? LOOK-INSIDE SEARCH>
        <COND (,FLOWING <TELL "Dein Gesicht wackelt im Wasser, dahinter der weiße Himmel." CR>)
              (T <TELL "Darin ist nichts außer dem haardünnen Riss und etwas trockenem Moos." CR>)>)
       (<VERB? LISTEN>
        <COND (,FLOWING <TELL "Große Tropfen platschen in die Schale. Kleinere antworten aus dem Riss darunter." CR>)
              (T <TELL "Die leere Schale ist still. Das ganze Plätschern kommt vom Auslauf daneben." CR>)>)
       (<VERB? SMELL>
        <TELL "Es riecht nach nassem Stein, wie die Luft nach Regen." CR>)
       (<VERB? DRINK DRINK-FROM>
        <COND (,FLOWING <TELL "Du schöpfst mit den Händen Wasser aus der Schale und trinkst. Es ist so kalt, dass deine Zähne schmerzen." CR>)
              (T <TELL "Die Schale ist trocken. Es gibt nichts darin zu trinken." CR>)>)
       (<AND <VERB? TAKE MOVE> <EQUAL? ,PRSO ,TROUGH>>
        <TELL "Die Schale ist direkt aus dem Fels gehauen. Sie bleibt, wo sie ist." CR>)>>
<ROUTINE SHUTTER-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "Nebel zieht durch das offene Quadrat. Weit dahinter haben die Nachbarn eine Lampe angezündet." CR>)
              (T <TELL "Der Laden hält im Winter den Frost draußen. Ein Holzriegel hält ihn geschlossen; du kannst ihn von dieser Seite anheben." CR>)>)
       (<OR <VERB? OPEN> <AND <VERB? RAISE MOVE> <NOT <FSET? ,SHUTTER ,OPENBIT>>>>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "Er ist bereits offen." CR>)
              (T <COND (<NOT ,BL-SHUTTER-SCORED> <SETG BL-SHUTTER-SCORED T> <SCORE-UPD 5>)> <FSET ,SHUTTER ,OPENBIT> <TELL "Du hebst den Riegel und schwingst den Laden auf. Nebel kommt herein, so leise wie eine Katze." CR>)>)
       (<VERB? SPIN>
        <TELL "Der Laden schwingt in Scharnieren. Der kleine Riegel hält ihn geschlossen." CR>)
       (<VERB? CLOSE>
        <COND (<FSET? ,SHUTTER ,OPENBIT>
               <FCLEAR ,SHUTTER ,OPENBIT> <TELL "Du schwingst ihn zu. Der Laden sitzt wieder fest in seinem Rahmen." CR>)
              (T <TELL "Er ist bereits geschlossen." CR>)>)
       (<VERB? RAISE>
        <TELL "Der Riegel ist schon angehoben, und der Laden steht offen." CR>)
       (<VERB? KNOCK>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "Du klopfst an die Kante des offenen Ladens. Der Klang verliert sich im Nebel." CR>)
              (T <TELL "Klopf, klopf. Das Holz ist kalt, und an den Ecken knistert Frost. Niemand antwortet. Mit offenem Laden wäre das Sprechen leichter." CR>)>)
       (<VERB? LISTEN>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "Weit über die Senke kommen wieder drei leise Klopfzeichen. Sie warten noch." CR>)
              (T <TELL "Durch die Bretter hörst du gerade noch drei leise Klopfzeichen, sehr weit entfernt." CR>)>)
       (<VERB? RUB>
        <TELL "Das Holz ist so kalt, dass es sticht. Kleine Frostfarne wachsen an den Brettern entlang." CR>)
       (<VERB? SMELL>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "Der Nebel riecht schwach nach Kaminrauch aus dem anderen Dorf." CR>)
              (T <TELL "Kaltes Holz und Frost, wie das Innere eines Wintermantels." CR>)>)
       (<VERB? PUSH MOVE>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "Der Laden schwingt ein wenig in seinen Scharnieren und bleibt offen." CR>)
              (T <TELL "Er rührt sich nicht, solange der Holzriegel ihn hält. Du müsstest den Riegel anheben und ihn richtig öffnen." CR>)>)
       (<VERB? LOOK-INSIDE LOOK-BEHIND>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "Du blickst durch das offene Quadrat hinaus. Nebel füllt die Senke wie Milch eine Schale, und weit drüben leuchtet eine kleine Lampe, wo das andere Dorf sein muss." CR>)
              (T <TELL "Der Laden ist geschlossen. Du müsstest ihn öffnen, um hinauszusehen." CR>)>)
       (<VERB? THROUGH CLIMB-ON CLIMB-UP>
        <TELL "Der Laden gehört zu einem Fenster. Dahinter fällt der Hang steil in den Nebel ab, also bleibst du sicher auf dem Absatz." CR>)>>
<ROUTINE FOG-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Der Nebel ist dicht und weiß, weich wie Wolle. Er verbirgt die ganze Senke, sodass das andere Dorf dich nicht sehen kann und du es auch nicht." CR>)
       (<VERB? SMELL>
        <TELL "Er riecht nach kaltem Wasser und ganz schwach nach jemandes Kaminrauch." CR>)
       (<VERB? LISTEN>
        <COND (<AND <EQUAL? ,HERE ,LANDING> <NOT <FSET? ,SHUTTER ,OPENBIT>>> <TELL "Der Nebel ist still, doch weit weg klopft etwas auf der anderen Seite der Bretter." CR>)
              (T <TELL "Du hörst die kleinen Geräusche, die der Nebel durchlässt: einen Tropfen, deinen Atem, dann drei ferne Klopfzeichen." CR>)>)
       (<VERB? TAKE RUB>
        <TELL "Du schließt die Hand um einen Nebelfetzen. Als du sie öffnest, bleibt nur ein kühler feuchter Fleck auf deiner Handfläche." CR>)>>
<ROUTINE HOLLOW-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Unter dem Dorf fällt der Hang in eine weite, bis zum Rand mit Nebel gefüllte Senke ab. Irgendwo auf der anderen Seite liegt das andere Dorf, nah genug zum Hören, aber viel zu weit zum Rufen.">
        <COND (<AND <EQUAL? ,HERE ,LANDING> <FSET? ,SHUTTER ,OPENBIT>> <TELL " Durch den offenen Laden siehst du dort drüben eine kleine Lampe leuchten.">)>
        <CRLF>)
       (<VERB? LISTEN>
        <TELL "Von jenseits der Senke kommen drei leise Klopfzeichen: klopf, klopf, klopf. Sie warten noch auf eine Antwort." CR>)
       (<VERB? YELL>
        <TELL "Du rufst, doch der Nebel verschluckt deine Stimme, bevor sie irgendwo ankommt." CR>)>>
<ROUTINE COURT-YARD-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Runde graue Pflastersteine, grün vom Moos dazwischen, und ringsum eine niedrige Steinmauer. Ein Stein wackelt mit leisem Klacken. Der Hof ist gerade groß genug für das ganze Dorf, wenn die Glocke geläutet wird, aber heute bist nur du hier." CR>)
       (<VERB? LISTEN>
        <TELL "Ein Tropfen tickt von der niedrigen Mauer. Du wartest auf den nächsten und hörst stattdessen deinen Schuh quietschen." CR>)
       (<VERB? RUB>
        <TELL "Das Moos ist kalt und federnd wie ein nasser Schwamm." CR>)
       (<VERB? SMELL>
        <TELL "Nasser Stein und Moos: der Geruch eines Morgens, der noch nicht warm geworden ist." CR>)>>
<ROUTINE STORE-SHED-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,STORE-SHED>>
        <MOVE ,PRSO ,STORE>
        <TELL "Du legst " D ,PRSO " zurück aufs Regal." CR>)
       (<VERB? EXAMINE>
        <COND (<IN? ,WICK ,STORE> <TELL "Der Schuppen ist schlicht und ordentlich: Holzwände, ein staubiger Boden und ein Regal unter der Tafel, auf dem ein kurzer Schilfdocht liegt." CR>)
              (T <TELL "Der Schuppen ist schlicht und ordentlich: Holzwände, ein staubiger Boden und ein leeres Regal unter der Tafel." CR>)>)
       (<VERB? SMELL>
        <TELL "Trockenes Gras und Staub. Es riecht, als wäre der Sommer hier für später eingelagert." CR>)
       (<VERB? KNOCK>
        <TELL "Die dünne Holzwand macht Bumm, und ein wenig Staub schwebt vom Dach herab." CR>)>>
<ROUTINE SPRING-LEDGE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Der Absatz ist ein flaches Felsband am Hang, weich vor Moos. In den Fels sind Steinstufen gehauen, in der Mitte von vielen Füßen ausgetreten." CR>)
       (<VERB? RUB>
        <TELL "Das Moos ist weich und durchnässt. Deine Finger werden grün." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Du hebst eine Ecke Moos an. Darunter eilt ein winziger Käfer davon, um ein trockeneres Zuhause zu finden." CR>)>>
<ROUTINE WATER-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,WATER> <EQUAL? ,PRSO ,WICK>>
        <COND (,FLOWING <PERFORM ,V?PUT ,WICK ,TROUGH> <RTRUE>)
              (T <TELL "Das Wasser spritzt zu schnell vorbei und läuft in die Felsen. Der Docht würde sich in einer Schale mit ruhigem Wasser besser vollsaugen." CR>)>)
       (<VERB? EXAMINE>
        <COND (,FLOWING <TELL "Klares, kaltes Quellwasser strömt aus dem Auslauf in die Einweichschale." CR>)
              (T <TELL "Klares, kaltes Quellwasser sprudelt aus dem Hang durch den Messingauslauf und spritzt dann in die Felsen, an der Einweichschale vorbei." CR>)>)
       (<VERB? DRINK DRINK-FROM>
        <TELL "Du schöpfst mit den Händen und trinkst. Das Wasser ist so kalt, dass deine Zähne schmerzen, und es schmeckt nach Stein." CR>)
       (<VERB? RUB>
        <TELL "Brr! Das Quellwasser ist eiskalt." CR>)
       (<VERB? LISTEN>
        <TELL "Es plätschert und gurgelt, als hätte es viel zu erzählen." CR>)
       (<VERB? TAKE>
        <TELL "Es läuft dir durch die Finger. Eine Schale könnte es besser halten." CR>)>>
<ROUTINE PLATFORM-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Ein kleiner Steinabsatz ganz am Dorfrand, mit einer niedrigen Mauer und dem quadratischen Frostladen darin. Hinter der Mauer fällt der Hang steil in den Nebel ab." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Du spähst über den Rand. Tief unten rollt der Nebel langsam wie Milch, die umgerührt wird." CR>)
       (<VERB? RUB>
        <TELL "Die Steine sind kalt und pelzig vor Frost." CR>)>>
<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punktzahl: " N ,SCORE " von " N ,SCORE-MAX " Punkten in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 18> 1>> "." CR>
    ,SCORE>

;"Optional field routes."

;"Adventure-specific optional routes. Each repair is monotone and cannot make the original route unwinnable."
<GLOBAL SCORE-MAX 73>
<GLOBAL RANKINGS
    <LTABLE "Nebelhorcher"
         "Schilflehrling"
         "Quellwanderer"
         "Glockenflicker"
         "Nebelbrecher">>

<GLOBAL BL-SHUTTER-SCORED <>>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<GLOBAL BL-WHITE-BOUNDARY-TABLET-DONE <>>
<GLOBAL BL-SQUARE-MASK-DONE <>>
<GLOBAL BL-TIN-LANTERN-HOOD-DONE <>>
<GLOBAL BL-THREE-WINDOW-COVER-DONE <>>

<ROUTINE BL-ROPE-HANDLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-ROPE-HANDLE> <TELL "Ein Kind kann das Tor öffnen, ohne den Eisenriegel zu erreichen. Auf der Bergseite verhindert ein Knoten, dass der Griff durchgezogen wird." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-ROPE-HANDLE>
        <TELL "Du ziehst den winzigen Knoten fest. Als sich das Tor öffnet, klingt die Senke ein wenig näher." CR> <RTRUE>)>>

<ROUTINE BL-IRON-PEEL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-IRON-PEEL> <TELL "Ohne den Ziegel ist die Öffnung groß genug, um so viel Nebel hereinzulassen, dass die Flamme erlischt." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-IRON-PEEL>
        <TELL "Das Ende hebt sich; ein matter orangefarbener Streifen kehrt in den Ziegel zurück." CR> <RTRUE>)>>

<ROUTINE BL-WHITE-BOUNDARY-TABLET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-WHITE-BOUNDARY-TABLET> <TELL "Licht im Nebel nicht höher als diese Tafel. Wer nach oben schaut, sieht nur Nebel; wer nach unten schaut, kann die Flammen zählen." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-WHITE-BOUNDARY-TABLET>
        <COND (,BL-WHITE-BOUNDARY-TABLET-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-WHITE-BOUNDARY-TABLET-DONE T> <SCORE-UPD 2>)>
        <TELL "Die Lampenzeichen markieren drei Stellen an der sicheren Seite der Brücke. Eins, zwei und drei, keine vierte." CR> <RTRUE>)>>

<ROUTINE BL-LOW-LAMP-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-LOW-LAMP-CUP> <TELL "Der alte Ruß zeigt, dass das Licht der Lampe zum Weg gerichtet war. Du kannst sie drehen, ohne die Flamme zu berühren." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-LOW-LAMP-CUP>
        <TELL "Du drehst ihre kleine klare Seite zur Wand. Der Ruß darin sieht wie ein Berg aus Papier aus." CR> <RTRUE>)>>

<ROUTINE BL-TIN-LANTERN-HOOD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-TIN-LANTERN-HOOD> <TELL "Der Wächter hat diesen Schlitz einst verkürzt, damit kein Licht auf das Brückengeländer fällt. Ein kleiner zweiter Flügel wird darunter eingeschraubt." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-TIN-LANTERN-HOOD>
        <COND (<NOT ,BL-SQUARE-MASK-DONE> <TELL "Untersuche und hebe die Blende in der Brückennische, um die Einstellung für den quadratischen Schatten zu finden." CR> <RTRUE>)>
        <COND (,BL-TIN-LANTERN-HOOD-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-TIN-LANTERN-HOOD-DONE T> <SCORE-UPD 2>)>
        <TELL "Der schmale Schlitz zeigt den Hang hinab, ohne über der Stützmauer zu blenden." CR> <RTRUE>)>>

<ROUTINE BL-WAX-SPAN-LINE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-WAX-SPAN-LINE> <TELL "Das Wachs hält auf einer Seite die Feuchtigkeit ab, auf der anderen nicht. Zwei Knoten führen zählende Finger zur Brücke." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-WAX-SPAN-LINE>
        <TELL "Du entlastest die Mitte, bis die Leine in ihre Rille zurückfallen kann." CR> <RTRUE>)>>

<ROUTINE BL-SQUARE-MASK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SQUARE-MASK> <TELL "Der kürzere Schlitz zeigt einen Schritt, ohne ein Gesicht zu zeigen. Die Anweisung an der Setzstufe nennt dies das zweite Licht." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-SQUARE-MASK>
        <COND (<NOT ,BL-WHITE-BOUNDARY-TABLET-DONE> <TELL "Die Blende ist schwerer, als sie aussieht, und die geschnitzten Flächen verraten nicht, welches Ende bleiben soll." CR> <RTRUE>)>
        <COND (,BL-SQUARE-MASK-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-SQUARE-MASK-DONE T> <SCORE-UPD 2>)>
        <TELL "Hinter der Blende liegt ein Schlitz, die schmale Seite nach unten. Du merkst dir seine Form für die Haube." CR> <RTRUE>)>>

<ROUTINE BL-BRASS-COLLAR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BRASS-COLLAR> <TELL "Er passt unter ein Lampenrohr, wo zu dickes Metall Wärme in den Stein leitet." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-BRASS-COLLAR>
        <TELL "Dein Finger wischt einen Halbmond Schmutz vom Ring. Darunter hat alles denselben sanften Goldton." CR> <RTRUE>)>>

<ROUTINE BL-FELT-FOOTPAD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FELT-FOOTPAD> <TELL "Eine kurze Naht hält den Regen, den die Matte vom Weg aufsaugt, auf einer Seite zurück. Hier kann jemand warten, ohne noch nasser zu werden." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-FELT-FOOTPAD>
        <TELL "Dein Zeigefinger versinkt im weichen Filz. Jemand hat an die wartende Person gedacht." CR> <RTRUE>)>>

<ROUTINE BL-DARK-RATTLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-DARK-RATTLE> <TELL "Der kleinste Kiesel ist zu leicht, um hörbar zu sein, bis du das Ganze dicht ans Ohr hältst." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,BL-DARK-RATTLE>
        <TELL "Drei Klopfzeichen, das letzte halb so stark wie das erste. Die Rassel wurde gemacht, damit immer nur eine Person sie hört." CR> <RTRUE>)>>

<ROUTINE BL-THREE-WINDOW-COVER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-THREE-WINDOW-COVER> <TELL "Drei Glasscheiben liegen auf Bodenhöhe. Jede zeigt ein kleines Spiegelbild der Brücke." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-THREE-WINDOW-COVER>
        <COND (<NOT ,BL-TIN-LANTERN-HOOD-DONE> <TELL "Das Glas liegt dunkel. Ohne das richtige Licht bleibt der Weg über die Brücke verborgen." CR> <RTRUE>)>
        <COND (,BL-THREE-WINDOW-COVER-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-THREE-WINDOW-COVER-DONE T> <SCORE-UPD 2>)>
        <TELL "Drei Lichtquadrate gleiten auf Bodenhöhe auf. Ihr Licht bleibt dicht am Boden und zeigt die Menschen auf der Brücke, bis ihre Füße wieder auf Stein stehen." CR> <RTRUE>)>>
<GLOBAL BL-GREEN-TILE-DONE <>>
<GLOBAL BL-FOLDED-TEST-LEAF-DONE <>>
<GLOBAL BL-KNIT-LANDING-NET-DONE <>>
<GLOBAL BL-WOVEN-MARKER-DONE <>>

<ROUTINE BL-PLIANT-RIB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-PLIANT-RIB> <TELL "Die Bruchstelle zeigt vom Wind weg. Jemand hat eine weiche Rippe zwischen zwei harte geflochten, damit das stärkste Stück nicht allein halten muss." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-PLIANT-RIB>
        <TELL "Du steckst das lose Ende durch die erste Lücke. Das ganze Spalier seufzt leise und zufrieden." CR> <RTRUE>)>>

<ROUTINE BL-GREEN-TILE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-GREEN-TILE> <TELL "Die Blattseiten sind mit Hell für Antwort und Grün für Warten markiert. Halte jede Kante in denselben Wind, bevor du ein Blatt in die eine oder andere Richtung bewegst." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-GREEN-TILE>
        <COND (,BL-GREEN-TILE-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-GREEN-TILE-DONE T> <SCORE-UPD 2>)>
        <TELL "Das alte Zeichen bedeutet: Antworte mit der weißen Unterseite zur Senke. So unterscheidet man es von einem Blatt, das von selbst fiel." CR> <RTRUE>)>>

<ROUTINE BL-NARROW-TURNTABLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-NARROW-TURNTABLE> <TELL "Er hat kein Schloss. Eine Gärtnerin kann die Richtung eines Zweigs beobachten, ohne nach jeder Drehung aufzustehen." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-NARROW-TURNTABLE>
        <TELL "Du drehst ihn, bis hinter der Armlehne Platz für den Schatten ist." CR> <RTRUE>)>>

<ROUTINE BL-FRAYED-TASSEL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FRAYED-TASSEL> <TELL "Eine Handvoll alter Blätter hat eine Stelle an der Quaste glatt gerieben. Hier an dieser Ecke ruht der Nebel." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-FRAYED-TASSEL>
        <TELL "Du löst vorsichtig ein Blatt und lässt die anderen sich bewegen, wie sie möchten." CR> <RTRUE>)>>

<ROUTINE BL-UNGLAZED-TROUGH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-UNGLAZED-TROUGH> <TELL "Die Erde reißt an den Rändern, obwohl die Mitte nass ist. Ein Dachgarten lässt sich Zeit beim Trinken." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-UNGLAZED-TROUGH>
        <TELL "Du spürst, wie sich eine kühle Perle zum trockeneren Rand bewegt." CR> <RTRUE>)>>

<ROUTINE BL-PRACTICE-RAIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Drei Klammern lassen sich seitlich auf einer niedrigen Holzschiene verschieben. Die dünnste lässt den Stiel eines Blattes gerade frei; die anderen beiden würden es am Drehen hindern." CR> <RTRUE>)
       (<VERB? CROSS>
        <TELL "Du steigst über die Schiene. Jede Klammer wirft einen kleinen Schatten auf die Fliesen. Nichts hier ist hoch genug zum Hinaufklettern." CR> <RTRUE>)
       (<VERB? TAKE MOVE>
        <TELL "Die Schiene ist in den Fliesen verankert. Nur die Klammern können sich an ihr entlang bewegen." CR> <RTRUE>)>>

<ROUTINE BL-FOLDED-TEST-LEAF-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FOLDED-TEST-LEAF> <TELL "Eine Seite ist hell, die andere dunkel. Eine Falte hält das Blatt gegen den Wind eingerollt." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-FOLDED-TEST-LEAF>
        <COND (<NOT ,BL-GREEN-TILE-DONE> <TELL "Du drehst es, aber es fällt falsch. Ohne zu wissen, welche Seite du zeigen sollst, sieht ein Versuch wie der andere aus." CR> <RTRUE>)>
        <COND (,BL-FOLDED-TEST-LEAF-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-FOLDED-TEST-LEAF-DONE T> <SCORE-UPD 2>)>
        <TELL "Das gefaltete Blatt dreht sich einmal mit der hellen Seite nach oben und fliegt eine halbe Schienenlänge, bevor es sanft herabfällt." CR> <RTRUE>)>>

<ROUTINE BL-STIFF-ROSE-TAP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-STIFF-ROSE-TAP> <TELL "Die kleinen Löcher sind so weit abgenutzt, dass Tropfen entstehen und keine Nadeln. Jemand hat daran gearbeitet, statt einen neuen Hahn zu kaufen." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-STIFF-ROSE-TAP>
        <TELL "Der erste runde Tropfen kommt aus der größten Ecke. Die Brause gibt den kleinsten Tropfen zuletzt ab." CR> <RTRUE>)>>

<ROUTINE BL-GLASS-BAFFLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-GLASS-BAFFLE> <TELL "Eine Ecke der Blende ist durchsichtig; der alte Gärtner hat genau eine Handbreit unbemalt gelassen." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-GLASS-BAFFLE>
        <TELL "Du drückst das Glas bündig in den Rahmen. Zwei schattenhafte Ansichten eines Blattes überlagern sich." CR> <RTRUE>)>>

<ROUTINE BL-KNIT-LANDING-NET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-KNIT-LANDING-NET> <TELL "Vom Wind getragene Blätter purzeln über das Netz. Antworten mit der hellen Seite nach oben bleiben im weißen Faden hängen, wenn du ihn hebst, nachdem das Übungsblatt richtig fliegt.">
        <COND (,BL-KNIT-LANDING-NET-DONE <TELL " Der weiße Faden ist gehoben und spannt sich quer durch den Luftzug.">)
              (T <TELL " Der Faden ist heruntergeklappt. Was jetzt hindurchkommt, fällt auf das Fangbrett.">)>
        <CRLF> <RTRUE>)
       (<VERB? LOWER>
        <COND (,BL-KNIT-LANDING-NET-DONE
               <SETG BL-KNIT-LANDING-NET-DONE <>>
               <TELL "Der weiße Faden klappt herunter. Jetzt liegt nichts mehr zwischen dem Windschlitz und dem Fangbrett." CR>
               <COND (<IN? ,BL-RUSSET-LEAF ,BL-KNIT-LANDING-NET>
                      <TELL "Das gefangene Blatt bleibt in einem Knoten eingeklemmt." CR>)>)
              (T <TELL "Das Netz ist bereits unten." CR>)>
        <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE>
        <COND (<IN? ,BL-RUSSET-LEAF ,BL-KNIT-LANDING-NET>
               <TELL "Das rotbraune Übungsblatt liegt ordentlich auf dem weißen Faden. Du kannst es am Stiel aufheben." CR> <RTRUE>)
              (<FIRST? ,BL-KNIT-LANDING-NET> <RFALSE>)
              (T <TELL "Der weiße Faden ist leer." CR> <RTRUE>)>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-KNIT-LANDING-NET>
        <COND (<NOT ,BL-FOLDED-TEST-LEAF-DONE> <TELL "Der Faden hängt schlaff. Erst muss etwas zeigen, was der Wind tragen kann, bevor sich das Heben des Fängers lohnt." CR> <RTRUE>)>
        <COND (,BL-KNIT-LANDING-NET-DONE
               <TELL "Es ist bereits eingestellt. Der weiße Faden bleibt gespannt." CR> <RTRUE>)>
        <SETG BL-KNIT-LANDING-NET-DONE T> <SCORE-UPD 2>
        <TELL "Das Probeblatt schwebt flach auf den Faden. Eine echte Antwort ließe sich leicht festhalten, ohne sie zu zerreißen." CR> <RTRUE>)>>

<ROUTINE BL-SILVER-GUTTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SILVER-GUTTER> <TELL "Der Abfluss gibt einen hohen Ton von sich, wenn sein Gefälle frei ist. Wenn ein Rohr geknickt ist, sammelt sich Nebel lautlos." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,BL-SILVER-GUTTER>
        <TELL "Der Ton kommt von unten statt hinter der Wolke." CR> <RTRUE>)>>

<ROUTINE BL-WOVEN-MARKER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-WOVEN-MARKER> <TELL "Ein geflochtenes Zeichen auf einem Drehpunkt. Seine helle Seite fängt das Licht anders ein als seine dunkle." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-WOVEN-MARKER>
        <COND (<NOT ,BL-KNIT-LANDING-NET-DONE> <TELL "Das Zeichen dreht sich locker. Ohne den bereiten Fänger darunter würde ein Signal vom Dach verstreut." CR> <RTRUE>)>
        <COND (,BL-WOVEN-MARKER-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-WOVEN-MARKER-DONE T> <SCORE-UPD 2>)>
        <TELL "Die helle Seite fängt beim Drehen die leichte Brise ein. Jemand hinter einer Mauer legt eine Gartenschere ab, um zuzusehen." CR> <RTRUE>)>>
<GLOBAL BL-PLANK-LEDGER-DONE <>>
<GLOBAL BL-BROWN-BINDING-DONE <>>
<GLOBAL BL-BEECH-TREADLE-DONE <>>
<GLOBAL BL-HEEL-LATCH-DONE <>>

<ROUTINE BL-BOOT-SCRAPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BOOT-SCRAPER> <TELL "Die oberen Zähne bleiben sauber. Seit die Schösslinge nicht mehr zu tief eindringen, spült kein Schlamm über diese Stufe." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-BOOT-SCRAPER>
        <TELL "Dein Finger nimmt einen dünnen Streifen durchsichtigen Grüns mit." CR> <RTRUE>)>>

<ROUTINE BL-ROUNDED-GATE-MARKER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-ROUNDED-GATE-MARKER> <TELL "Die Markierung neigt sich zum stillen Weg. Eine Hand kann ihre schmale Seite ertasten, ohne das Wasser zu sehen." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-ROUNDED-GATE-MARKER>
        <TELL "Du drückst sie zurück. Der innere Wirbel trägt das Wasser weniger als eine Daumenbreit nach innen." CR> <RTRUE>)>>

<ROUTINE BL-PLANK-LEDGER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-PLANK-LEDGER> <TELL "Verbinde keinen starken Halm mit einem anderen starken Halm: Zusammen splittern sie. Das Bootszeichen ist eine weiche Hülse mit einem harten aufrechten Stab darin." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-PLANK-LEDGER>
        <COND (,BL-PLANK-LEDGER-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-PLANK-LEDGER-DONE T> <SCORE-UPD 2>)>
        <TELL "Ein kleines Bild zeigt, wie die Hülse über die Rippe statt darunter geschoben wird. Das ferne Ende des Bildes ist wie eine Flussbiegung eingekerbt." CR> <RTRUE>)>>

<ROUTINE BL-SMALL-PLUMB-BOB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SMALL-PLUMB-BOB> <TELL "Der Mensch, der es gemacht hat, hat die Seite zum Wehr abgeflacht. Wenn du es rückwärts drehst, macht es den falschen hohlen Ton." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,BL-SMALL-PLUMB-BOB>
        <TELL "Ein tiefes Klopfen. Auf der dir zugewandten Seite muss es flacher sein." CR> <RTRUE>)>>

<ROUTINE BL-BONE-SEPARATOR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BONE-SEPARATOR> <TELL "Eine dünne Klinge mit abgeschrägter Schneide. Der Griff ist so geformt, dass die Hand niedrig bleibt und der Biegung eines Halms folgt." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-BONE-SEPARATOR>
        <TELL "Du hebst sie langsam. Die erste Locke, die du freiziehst, hat drei unversehrte Rippen." CR> <RTRUE>)>>

<ROUTINE BL-BROWN-BINDING-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BROWN-BINDING> <TELL "Eine weiche Hülse aus braunem Stoff, locker genug, um sie über einen nassen Halm zu schieben, ohne ihn einzuklemmen." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-BROWN-BINDING>
        <COND (<NOT ,BL-PLANK-LEDGER-DONE> <TELL "Die Hülse gibt nicht nach. Solange du nicht weißt, welcher Halm sich biegt und welcher bricht, würdest du den Stängel nur zerbrechen." CR> <RTRUE>)>
        <COND (,BL-BROWN-BINDING-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-BROWN-BINDING-DONE T> <SCORE-UPD 2>)>
        <TELL "Du ziehst die Hülse über das angehobene Ende. Der Halm biegt sich und richtet sich ohne Knacken wieder auf." CR> <RTRUE>)>>

<ROUTINE BL-TIN-BASIN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-TIN-BASIN> <TELL "Kupfersprenkel im Becken werden alle auf eine Seite gespült. Fast kein Wasser im Kanal nimmt den anderen Weg." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-TIN-BASIN>
        <TELL "Das Wasser ist entlang der ausgekleideten Kante kälter. Nur dort spürst du Bewegung." CR> <RTRUE>)>>

<ROUTINE BL-SLATE-OUTLINE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SLATE-OUTLINE> <TELL "In der obersten Zeile stand früher Nicht benutzen. Jemand hat stattdessen ein Boot darunter gemalt." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-SLATE-OUTLINE>
        <TELL "Dein Finger findet den zerfaserten Rand der alten Worte. Das Boot verläuft quer darüber." CR> <RTRUE>)>>

<ROUTINE BL-BEECH-TREADLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BEECH-TREADLE> <TELL "Ein breites Buchenpedal auf einem einzelnen Drehpunkt. Der Knochen darunter ist zum Drücken und Halten geformt." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-BEECH-TREADLE>
        <COND (<NOT ,BL-BROWN-BINDING-DONE> <TELL "Das Trittbrett drückt ins Leere. Der Knochen hat keine Hülse zum Festhalten." CR> <RTRUE>)>
        <COND (,BL-BEECH-TREADLE-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-BEECH-TREADLE-DONE T> <SCORE-UPD 2>)>
        <TELL "Eine leise Falte wandert die Hülse hinauf. Du drückst nicht weiter, als sie innehält." CR> <RTRUE>)>>

<ROUTINE BL-CURVED-HOLDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-CURVED-HOLDER> <TELL "Das gebogene Ende folgt dem Boot, nachdem es vorbeigefahren ist. Ein gerades Ende würde nahelegen, dass das Boot umkehren muss." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-CURVED-HOLDER>
        <TELL "Du drehst die Halterung um eine Kerbe und spürst, wie sie deinem Finger zu folgen versucht." CR> <RTRUE>)>>

<ROUTINE BL-HEEL-LATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-HEEL-LATCH> <TELL "Ein Riegel hält die Signalstange waagerecht. Das Scharnier ist vom Salz schwergängig." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-HEEL-LATCH>
        <COND (<NOT ,BL-BEECH-TREADLE-DONE> <TELL "Die Stange wackelt. Ohne eine Stütze für die Biegung würde das Signal eine Bugwelle nicht überstehen." CR> <RTRUE>)>
        <COND (,BL-HEEL-LATCH-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-HEEL-LATCH-DONE T> <SCORE-UPD 2>)>
        <TELL "Die Hülse nimmt die Biegung auf, ohne zu reißen. Eine kleine Fahne neigt sich zum wartenden Boot, und die Person darin antwortet mit einem niedrigen Winken." CR> <RTRUE>)>>
<GLOBAL BL-DOVE-GREY-TAG-DONE <>>
<GLOBAL BL-GROOVED-RIB-BED-DONE <>>
<GLOBAL BL-NOTCHED-REED-COMB-DONE <>>
<GLOBAL BL-SOFT-ARMATURE-DONE <>>

<ROUTINE BL-SLOTTED-HATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SLOTTED-HATCH> <TELL "Die Luft entweicht seitlich aus den Schlitzen. Öffnest du den Deckel zu weit, trocknen die frischen Halme auf dem Boden zuerst an den Spitzen statt an den Wurzeln." CR> <RTRUE>)
       (<VERB? OPEN> <THIS-IS-IT ,BL-SLOTTED-HATCH>
        <TELL "Er öffnet sich zwei Fingerbreit und ruht auf einer weichen Holzzunge." CR> <RTRUE>)>>

<ROUTINE BL-WOOL-BINDING-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-WOOL-BINDING> <TELL "Es sieht straff aus, aber die Innenseite ist locker aufgeraut. Junge Halme mögen keinen Knoten auf ihrer Haut." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-WOOL-BINDING>
        <TELL "Es wird unter deinen Fingern warm und federt von der weichen Kante zurück, als du loslässt." CR> <RTRUE>)>>

<ROUTINE BL-DOVE-GREY-TAG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-DOVE-GREY-TAG> <TELL "Ein taubengraues Schild mit verblassten Zeichen. Die unterste Zeile benennt Schilf nach seiner Weichheit." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-DOVE-GREY-TAG>
        <COND (,BL-DOVE-GREY-TAG-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-DOVE-GREY-TAG-DONE T> <SCORE-UPD 2>)>
        <TELL "Die unterste Zeile nennt die Schutzhüttenhalme als einzige, die weich genug für einen Bogen sind." CR> <RTRUE>)>>

<ROUTINE BL-FLAT-ELBOW-PEG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FLAT-ELBOW-PEG> <TELL "Der Pflock hält das nasse Ende ruhig. Er soll es nicht trocken drücken." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-FLAT-ELBOW-PEG>
        <TELL "Du verschiebst ihn weit genug, um das weiche Ende am Wackeln zu hindern." CR> <RTRUE>)>>

<ROUTINE BL-GROOVED-RIB-BED-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-GROOVED-RIB-BED> <TELL "Drei flache Rillen verlaufen nebeneinander, jede etwas anders breit. Eine verblasste Markierung ordnet sie nach Material." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-GROOVED-RIB-BED>
        <COND (<NOT ,BL-DOVE-GREY-TAG-DONE> <TELL "Die Rillen nehmen verschiedene Materialien auf. Ohne das Schild kannst du nicht erkennen, welche Halme hierher gehören." CR> <RTRUE>)>
        <COND (,BL-GROOVED-RIB-BED-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-GROOVED-RIB-BED-DONE T> <SCORE-UPD 2>)>
        <TELL "Die Rillen gleiten zu einer stillen Form zusammen. Wasser schaut zwischen drei gebogenen Streifen hervor." CR> <RTRUE>)>>

<ROUTINE BL-SEWN-BELLOWS-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SEWN-BELLOWS> <TELL "Ein breiter Lederblasebalg, mit gewachstem Faden genäht. Die Düse ist schmaler als dein Daumen." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-SEWN-BELLOWS>
        <TELL "Die Luft läuft mit einem leise klopfenden Ton am Filz entlang und lässt dann die gute Faser liegen." CR> <RTRUE>)>>

<ROUTINE BL-HEM-WEIGHT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-HEM-WEIGHT> <TELL "Ein Bleigewicht am Saum hängt an einer Schnur. Der Wind drückt es nach außen und hält das nasse Segeltuch vom Rahmen fern." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-HEM-WEIGHT>
        <TELL "Du hebst es einen halben Zoll, und die Tropfen fallen außerhalb der Reihe abgenutzter Fußspuren." CR> <RTRUE>)>>

<ROUTINE BL-NOTCHED-REED-COMB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-NOTCHED-REED-COMB> <TELL "Ein Holzkamm mit unterschiedlich großen eingekerbten Zähnen. Die drei kleinsten sitzen an einem Ende." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-NOTCHED-REED-COMB>
        <COND (<NOT ,BL-GROOVED-RIB-BED-DONE> <TELL "Die Halme sind scharf und trocken. Ohne das richtige Bett würde das Kämmen sie spalten." CR> <RTRUE>)>
        <COND (,BL-NOTCHED-REED-COMB-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-NOTCHED-REED-COMB-DONE T> <SCORE-UPD 2>)>
        <TELL "Die Schutzhüttenhalme biegen sich zusammen und bilden einen Bogen, breit genug, um ein hockendes Kind zu verbergen." CR> <RTRUE>)>>

<ROUTINE BL-LOOSE-SHUTTLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-LOOSE-SHUTTLE> <TELL "Jemand hat am Ende genug Faden gelassen, um den Stoff zurückzubinden, ohne eine Seite zu zerschneiden." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-LOOSE-SHUTTLE>
        <TELL "Du drückst den frischen Faden in eine Schlaufe. Der Stoff legt sich etwas gleichmäßiger." CR> <RTRUE>)>>

<ROUTINE BL-THREE-TOOTHED-RAKE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-THREE-TOOTHED-RAKE> <TELL "Ein Zahn ist stumpf geworden, weil er nasse Schilflocken weggeschoben hat. Die beiden scharfen haben den Boden kaum berührt." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-THREE-TOOTHED-RAKE>
        <TELL "Du streichst über die Rückseite und fühlst die zwei unbenutzten Spitzen, ohne dir einen Finger zu schneiden." CR> <RTRUE>)>>

<ROUTINE BL-SOFT-ARMATURE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SOFT-ARMATURE> <TELL "Ein biegsames Gestell aus gebogenem Draht. Drei Lücken zwischen den Rippen lassen Licht hindurch." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-SOFT-ARMATURE>
        <COND (<NOT ,BL-NOTCHED-REED-COMB-DONE> <TELL "Das Gestell hat nichts, woran es sich halten kann. Die Halme sind noch gerade." CR> <RTRUE>)>
        <COND (,BL-SOFT-ARMATURE-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-SOFT-ARMATURE-DONE T> <SCORE-UPD 2>)>
        <TELL "Du setzt den Schilfbogen vorsichtig ein. Drei perlmuttfarbene Stücke der Senke sind dadurch zu sehen." CR> <RTRUE>)>>
<GLOBAL BL-FLUTED-PIPE-DONE <>>
<GLOBAL BL-TWO-WAY-SCREW-DONE <>>
<GLOBAL BL-GROOVED-LEVER-DONE <>>
<GLOBAL BL-FINAL-BALANCE-VALVE-DONE <>>

<ROUTINE BL-SMALL-THERMOMETER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SMALL-THERMOMETER> <TELL "Blau unter dem Stein bedeutet Frost. Rot im Wasser ist flaches Sonnenlicht, nicht genug Wärme, um einen Knoten im Rohr zu lösen." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-SMALL-THERMOMETER>
        <TELL "Der kleine rote Faden endet genau an der Trennlinie." CR> <RTRUE>)>>

<ROUTINE BL-FLUTED-PIPE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FLUTED-PIPE> <TELL "Die hohe Seite leitet den schnellen Strom; die Riffelung klingt tiefer, wenn auch die Häuser Wasser bekommen." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,BL-FLUTED-PIPE>
        <COND (,BL-FLUTED-PIPE-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-FLUTED-PIPE-DONE T> <SCORE-UPD 2>)>
        <TELL "Du hörst einen trockenen hohen und einen sehr dünnen tiefen Ton. Bei den Häusern sollte mehr davon ankommen." CR> <RTRUE>)>>

<ROUTINE BL-DRIP-PAN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-DRIP-PAN> <TELL "Die Tropfen sollen aus der Wanne ungefähr in die richtige Richtung laufen. Ist der Tonklumpen zu hoch, werden die Tropfen anderswo zu Eis." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-DRIP-PAN>
        <TELL "Die Wanne richtet sich gerade, und ein winziges Rinnsal findet hinten die freie Rille." CR> <RTRUE>)>>

<ROUTINE BL-BIRCH-SPLINT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BIRCH-SPLINT> <TELL "Die innere Maserung bildet eine Mulde, an der eine Ferse hängen bleiben kann. Sie wurde für Finger geschnitten, nicht für einen Zimmermannshammer." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-BIRCH-SPLINT>
        <TELL "Du hebst die Schiene an und schaffst es, den Stein mit dem Fuß ruhig zu halten." CR> <RTRUE>)>>

<ROUTINE BL-TWO-WAY-SCREW-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-TWO-WAY-SCREW> <TELL "Der Weg für den tiefen Ton bekommt nur eine Vierteldrehung. Mehr würde das ganze Wasser von der Schale im Hof wegschicken." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-TWO-WAY-SCREW>
        <COND (<NOT ,BL-FLUTED-PIPE-DONE> <TELL "Das ist nicht der Haupthahn. Das Wasser findet seinen Weg ohne Anleitung." CR> <RTRUE>)>
        <COND (,BL-TWO-WAY-SCREW-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-TWO-WAY-SCREW-DONE T> <SCORE-UPD 2>)>
        <TELL "Ein tieferer Ton wandert die Rillen entlang, ohne den eiligen hohen Klang zu verändern." CR> <RTRUE>)>>

<ROUTINE BL-CORK-COLLAR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-CORK-COLLAR> <TELL "Eine kleine Lücke zwischen Ring und Eisen lässt den weichen Korken trocken bleiben, wenn darunter Eis wächst." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-CORK-COLLAR>
        <TELL "Du reibst einen durchsichtigen Block fort. Der Korken bleibt locker." CR> <RTRUE>)>>

<ROUTINE BL-ELBOW-STOPPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-ELBOW-STOPPER> <TELL "Das Kreuzmuster leitet den Überschuss vom hangabwärts gelegenen Ufer ab, wenn der Weg zu den Häusern offen ist. Die Rille sollte gerade eben sichtbar sein." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-ELBOW-STOPPER>
        <TELL "Du ziehst einen Fingerbreit und siehst, wie etwas Wasser die trockene Kante des Grabens am Hang hinab nimmt." CR> <RTRUE>)>>

<ROUTINE BL-GROOVED-LEVER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-GROOVED-LEVER> <TELL "Ein gerillter Hebel an der Verzweigung. Zwei Kanäle führen weiter, der hohe und der niedrige Strom." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-GROOVED-LEVER>
        <COND (<NOT ,BL-TWO-WAY-SCREW-DONE> <TELL "Der Hebel bewegt sich, aber der niedrige Weg hat nichts zu halten. Beide Kanäle laufen trocken." CR> <RTRUE>)>
        <COND (,BL-GROOVED-LEVER-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-GROOVED-LEVER-DONE T> <SCORE-UPD 2>)>
        <TELL "Das Wasser wird gerade so viel mehr, dass ein schmaler Tropfenfaden hält. Beide kleinen Kanäle bleiben lebendig." CR> <RTRUE>)>>

<ROUTINE BL-BROWN-DIPPING-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BROWN-DIPPING-CUP> <TELL "Die nasse Seite des Bechers riecht wie eine im Regen aufgebrochene Haselnuss. Die trockene Seite trug früher heißen Brei." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,BL-BROWN-DIPPING-CUP>
        <TELL "Du wärmst den Griff, und ein Hauch gerösteter Nüsse steigt auf." CR> <RTRUE>)>>

<ROUTINE BL-SMALL-SEALING-STAMP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SMALL-SEALING-STAMP> <TELL "Auf einer Seite steht genug, auf der anderen mehr. Mehr ist nicht willkommen, wenn es kommt, bevor jemand bereit ist." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-SMALL-SEALING-STAMP>
        <TELL "Du drückst auf die unbedruckte Seite; ein Abdruck auf deiner Handfläche sagt genau genug." CR> <RTRUE>)>>

<ROUTINE BL-FINAL-BALANCE-VALVE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FINAL-BALANCE-VALVE> <TELL "Ein Ausgleichsventil aus Messing an einer gemeinsamen Leitung. Seine Stellung ist empfindlich – die kleinste Drehung ändert die Verteilung." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-FINAL-BALANCE-VALVE>
        <COND (<NOT ,BL-GROOVED-LEVER-DONE> <TELL "Das Ventil dreht sich frei, aber der Fluss ist ungleichmäßig. Die Quellen speisen nicht gleich stark." CR> <RTRUE>)>
        <COND (,BL-FINAL-BALANCE-VALVE-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-FINAL-BALANCE-VALVE-DONE T> <SCORE-UPD 2>)>
        <TELL "Das Ventil kommt waagerecht zur Ruhe. Wasser fädelt sich zu den fernen Häusern hinab, ohne der Schale im Hof einen Tropfen zu nehmen." CR> <RTRUE>)>>
<GLOBAL BL-COPPER-SOUNDING-PLATE-DONE <>>
<GLOBAL BL-HORN-PIVOT-DONE <>>
<GLOBAL BL-WILLOW-BAFFLE-DONE <>>
<GLOBAL BL-GROOVED-LISTENING-REED-DONE <>>

<ROUTINE BL-ROPE-CLEAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-ROPE-CLEAT> <TELL "Die harte Hälfte hält die Gratführung, die weiche gibt nach, wenn jemand dagegenfällt. Sicherheit hat hier zwei Seiten." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-ROPE-CLEAT>
        <TELL "Die äußere Rippe hält deine Handfläche fest, aber dein Ärmel löst sich leicht." CR> <RTRUE>)>>

<ROUTINE BL-COPPER-SOUNDING-PLATE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-COPPER-SOUNDING-PLATE> <TELL "Nach der Glocke haben zwei zurückkehrende Töne unterschiedliche Formen. Der zweite kommt von unten, nicht aus der Nähe der Glocke." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,BL-COPPER-SOUNDING-PLATE>
        <COND (,BL-COPPER-SOUNDING-PLATE-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-COPPER-SOUNDING-PLATE-DONE T> <SCORE-UPD 2>)>
        <TELL "Ein hartes Klicken kommt zu schnell zurück, um eine Stimme zu sein. Etwas später folgt ein leises Klopfen im eigenen Rhythmus der Senke." CR> <RTRUE>)>>

<ROUTINE BL-LOOSE-HAND-LOOP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-LOOSE-HAND-LOOP> <TELL "Der untere Knoten liegt eine Faustbreit unter der Stelle, nach der jemand in Eile greifen würde." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-LOOSE-HAND-LOOP>
        <TELL "Du ziehst die lose Schnur von unten durch. Beim ersten Zug kommt der Knoten an die sichere Stufe." CR> <RTRUE>)>>

<ROUTINE BL-HINGE-PIN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-HINGE-PIN> <TELL "Schmiere ist um die Ecke schwarz geworden, während die Mitte frei blieb. Kürzt man sie zu stark, wackelt der Sitz im Wind." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-HINGE-PIN>
        <TELL "Du fährst über die abgenutzte Mitte und lässt die dunkle Schmiere, wo sie ist." CR> <RTRUE>)>>

<ROUTINE BL-HORN-PIVOT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-HORN-PIVOT> <TELL "Das Horn sitzt auf einem Drehpunkt und kann zu jedem Teil der Senke zeigen." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-HORN-PIVOT>
        <COND (<NOT ,BL-COPPER-SOUNDING-PLATE-DONE> <TELL "Das Horn dreht sich, aber du zielst blind. Die Echos vermischen sich alle." CR> <RTRUE>)>
        <COND (,BL-HORN-PIVOT-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-HORN-PIVOT-DONE T> <SCORE-UPD 2>)>
        <TELL "Das Echo klingt ab. Aus der Senke steigt noch immer ein leicht unregelmäßiges Klopfen auf." CR> <RTRUE>)>>

<ROUTINE BL-SCORED-BOARD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SCORED-BOARD> <TELL "Eine einzelne hohe Linie war für das Dorf, das spricht. Die drei niedrigeren Linien lassen Raum für die andere Stimme." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-SCORED-BOARD>
        <TELL "Du zählst eine frühe und drei späte Markierungen. Wer gewartet hat, ritzte die tieferen Linien." CR> <RTRUE>)>>

<ROUTINE BL-BLACK-GASKET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BLACK-GASKET> <TELL "Eine dicke Gummidichtung, an einer Kante so zugeschnitten, dass ein schmaler Spalt bleibt." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-BLACK-GASKET>
        <TELL "Du drückst eine raue Ecke flach und hörst die Hülse atmen, ohne zu ticken." CR> <RTRUE>)>>

<ROUTINE BL-WILLOW-BAFFLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-WILLOW-BAFFLE> <TELL "Ein gebogener Weidenschirm auf einem Drehgelenk. Eine Seite hält den Wind ab; die andere bleibt offen." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-WILLOW-BAFFLE>
        <COND (<NOT ,BL-HORN-PIVOT-DONE> <TELL "Die Blende dreht sich, aber du rätst nur, welche Böen sie abhalten soll. Das Horn ist noch nicht ausgerichtet." CR> <RTRUE>)>
        <COND (,BL-WILLOW-BAFFLE-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-WILLOW-BAFFLE-DONE T> <SCORE-UPD 2>)>
        <TELL "Die Weide biegt sich gerade so weit, dass deine Schritte nicht mehr von der Wand zurückprallen. Das andere Dorf erreicht dich noch." CR> <RTRUE>)>>

<ROUTINE BL-FELT-COAT-PATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FELT-COAT-PATCH> <TELL "Du kannst einen Finger unter den Flicken schieben, ohne ein sauber gewaschenes Etikett anzuheben." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-FELT-COAT-PATCH>
        <TELL "Selbst hier oben ist hinter dem Filz ein Stück Wand warm." CR> <RTRUE>)>>

<ROUTINE BL-RED-HOOD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-RED-HOOD> <TELL "Die Haube ist für die lauschende Person da, nicht für das Horn. Heb zuerst ihr trockenes Ende, dann macht das nasse deine Haare nicht nass." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-RED-HOOD>
        <TELL "Du hebst das trockene Ende und stehst einen Moment in einem kleinen Raum stiller Luft." CR> <RTRUE>)>>

<ROUTINE BL-GROOVED-LISTENING-REED-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-GROOVED-LISTENING-REED> <TELL "Ein gerillter Halm ist schräg in die Wand gesetzt, um Klänge aus der Senke aufzufangen. Seine Maserung ist vom Lauschen glatt poliert." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,BL-GROOVED-LISTENING-REED>
        <COND (<NOT ,BL-WILLOW-BAFFLE-DONE> <TELL "Du hörst dein eigenes Gratecho zu deutlich. Der späte Ton geht darin verloren." CR> <RTRUE>)>
        <COND (,BL-GROOVED-LISTENING-REED-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-GROOVED-LISTENING-REED-DONE T> <SCORE-UPD 2>)>
        <TELL "Du wartest über das einfache erste Klopfen hinaus. Drei unregelmäßige Klopfzeichen erreichen das Geländer. Jemand dort drüben weiß, wann du aufgehört hast, selbst Geräusche zu machen." CR> <RTRUE>)>>

<ROUTINE BL-ROUNDS-EPILOGUE ()
 <COND (,BL-THREE-WINDOW-COVER-DONE <TELL "Die Kinder unten im Dorf zünden auf der sicheren Seite der Brücke drei kleine Lampen an. Das ferne Dorf antwortet mit einem Licht, das so niedrig gehalten wird, dass es ein sehr kleiner Arm sein muss." CR>)>
 <COND (,BL-WOVEN-MARKER-DONE <TELL "Ein nasses Blatt fällt auf ein Dach, das den ganzen Morgen trocken war. Eine Gärtnerin, die nicht gewagt hat, über den Nebel zu schauen, hebt den Blick lange genug für die nächste Antwort." CR>)>
 <COND (,BL-HEEL-LATCH-DONE <TELL "An der tiefen Biegung lesen die Schilfschneider die Antwort, ohne ihr Boot anzuhalten. Die Fahne ist gerade lang genug für ein langsames Winken, bevor sie wieder zum Trocknen kommt." CR>)>
 <COND (,BL-SOFT-ARMATURE-DONE <TELL "Die Schilfhalme heben sich, ohne zu knacken: kleine Schirme von einem Ende des Ufers zum anderen. Die wartenden Menschen sehen schon einen Teil der Antwort, bevor der Nebel den Rest durchlässt." CR>)>
 <COND (,BL-FINAL-BALANCE-VALVE-DONE <TELL "Ein silberner Faden Quellwasser erreicht die Häuser unten. Auch die Kinder drüben haben genug, um ihre Dochte zu befeuchten. Als sie antworten, siehst du, dass sie nicht nur zurückwinken." CR>)>
 <COND (,BL-GROOVED-LISTENING-REED-DONE <TELL "Eine Reihe Menschen auf dem Grat lauscht lange genug, bis der zweite Laut zurückkehrt. Es ist kein gewaltiges Echo. Das ferne Dorf beendet seine Antwort in seinem eigenen Tempo." CR>)>>

<ROUTINE BL-ROUNDS-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,BL-LOWER-GATE>
        <CHOICE "bl.1.1.inspect" "Seilgriff ansehen" "untersuche seilgriff" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.1.action" "Seilgriff ziehen" "zieh seilgriff" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.1.north" "Zur Aschenbackstube gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.1.east" "Zum schattigen Juwelier gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.1.south" "Zur Ellbogenmauer gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.1.west" "Zur Handlampenbrücke gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.1.up" "Zum Glockenhof gehen" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-ASH-BAKEHOUSE>
        <CHOICE "bl.1.2.inspect" "Brotschieber ansehen" "untersuche brotschieber" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.2.action" "Brotschieber anheben" "hebe brotschieber" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.2.south" "Zum unteren Tor gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.2.north" "Zu den Treppenkerben gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-NOTCHES-IN-THE-STAIR>
        <CHOICE "bl.1.3.inspect" "Grenztafel ansehen" "untersuche grenztafel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.3.action" "Grenztafel lesen" "lies grenztafel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.3.south" "Zur Aschenbackstube gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.3.east" "Zur ersten Lampenstufe gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-FIRST-LAMP-STEP>
        <CHOICE "bl.1.4.inspect" "Lampenschale ansehen" "untersuche lampenschale" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.4.action" "Lampenschale drehen" "drehe lampenschale" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.4.west" "Zu den Treppenkerben gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.4.south" "Zum schattigen Juwelier gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SHADED-JEWELER>
        <CHOICE "bl.1.5.inspect" "Laternenhaube ansehen" "untersuche laternenhaube" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.5.action" "Laternenhaube drehen" "drehe laternenhaube" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.5.north" "Zur ersten Lampenstufe gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.5.west" "Zum unteren Tor gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.5.east" "Zum Kreidegang gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-CHALK-CRAWL>
        <CHOICE "bl.1.6.inspect" "Spannleine ansehen" "untersuche spannleine" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.6.action" "Spannleine berühren" "berühre spannleine" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.6.west" "Zum schattigen Juwelier gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.6.south" "Zur Brückennische gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-BRIDGE-ALCOVE>
        <CHOICE "bl.1.7.inspect" "Blende ansehen" "untersuche blende" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.7.action" "Blende anheben" "hebe blende" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.7.north" "Zum Kreidegang gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.7.west" "Zur Ellbogenmauer gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-ELBOW-WALL>
        <CHOICE "bl.1.8.inspect" "Messingring ansehen" "untersuche messingring" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.8.action" "Messingring reiben" "berühre messingring" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.8.east" "Zur Brückennische gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.8.north" "Zum unteren Tor gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.8.south" "Zum Ruheplatz gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-REST-SEAT>
        <CHOICE "bl.1.9.inspect" "Filzauflage ansehen" "untersuche filzauflage" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.9.action" "Filzauflage berühren" "berühre filzauflage" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.9.north" "Zur Ellbogenmauer gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.9.west" "Zur Wächternische gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WATCHMAN-S-NOOK>
        <CHOICE "bl.1.10.inspect" "Rassel ansehen" "untersuche rassel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.10.action" "Der Rassel lauschen" "höre rassel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.10.east" "Zum Ruheplatz gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.10.north" "Zur Handlampenbrücke gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-HAND-LAMP-BRIDGE>
        <CHOICE "bl.1.11.inspect" "Fensterabdeckung ansehen" "untersuche abdeckung" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.11.action" "Fensterabdeckung ziehen" "zieh abdeckung" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.11.south" "Zur Wächternische gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.11.east" "Zum unteren Tor gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-FROST-TRELLIS>
        <CHOICE "bl.2.1.inspect" "Rippe ansehen" "untersuche rippe" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.1.action" "Rippe ziehen" "zieh rippe" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.1.north" "Zum grünen Fliesenbrett gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.1.east" "Zum Gartenbecken gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.1.nw" "Zum Dachbeetsignal gehen" "nordwesten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.1.down" "Zum Glockenhof gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-GREEN-TILE-SHELF>
        <CHOICE "bl.2.2.inspect" "Fliese ansehen" "untersuche fliese" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.2.action" "Fliese lesen" "lies fliese" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.2.south" "Zum Frostspalier gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.2.up" "Zum Schattenhocker gehen" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SHADOW-STOOL>
        <CHOICE "bl.2.3.inspect" "Drehteller ansehen" "untersuche drehteller" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.3.action" "Drehteller drehen" "drehe drehteller" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.3.down" "Zum grünen Fliesenbrett gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.3.east" "Zum Wirrgang gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-PASSAGE-OF-TANGLES>
        <CHOICE "bl.2.4.inspect" "Quaste ansehen" "untersuche quaste" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.4.action" "Quaste berühren" "berühre quaste" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.4.west" "Zum Schattenhocker gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.4.down" "Zu den ummauerten Töpfen gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WALLED-POTS>
        <CHOICE "bl.2.5.inspect" "Trog ansehen" "untersuche trog" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.5.action" "Trog berühren" "berühre trog" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.5.up" "Zum Wirrgang gehen" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.5.east" "Zur Übungsblattschiene gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-PRACTICE-LEAF-RAIL>
        <CHOICE "bl.2.6.inspect" "Probeblatt ansehen" "untersuche probeblatt" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.6.action" "Probeblatt drehen" "drehe probeblatt" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.6.west" "Zu den ummauerten Töpfen gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.6.south" "Zum Gartenbecken gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-GARDEN-SINK>
        <CHOICE "bl.2.7.inspect" "Brausehahn ansehen" "untersuche brausehahn" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.7.action" "Brausehahn drehen" "drehe brausehahn" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.7.north" "Zur Übungsblattschiene gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.7.south" "Zur hellen Leeseite gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.7.west" "Zum Frostspalier gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-PALE-LEEWARD>
        <CHOICE "bl.2.8.inspect" "Glasblende ansehen" "untersuche glasblende" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.8.action" "Glasblende schieben" "drücke glasblende" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.8.north" "Zum Gartenbecken gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.8.west" "Zum Blattfänger gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-LEAF-CATCHER>
        <CHOICE "bl.2.9.inspect" "Fangnetz ansehen" "untersuche fangnetz" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.9.action" "Fangnetz anheben" "hebe fangnetz" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.9.east" "Zur hellen Leeseite gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.9.north" "Zur Tauwarte gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DEW-WATCH>
        <CHOICE "bl.2.10.inspect" "Rinne ansehen" "untersuche rinne" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.10.action" "Der Rinne lauschen" "höre rinne" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.10.south" "Zum Blattfänger gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.10.west" "Zum Dachbeetsignal gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-ROOF-BED-SIGNAL>
        <CHOICE "bl.2.11.inspect" "Zeichen ansehen" "untersuche zeichen" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.11.action" "Zeichen drehen" "drehe zeichen" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.11.east" "Zur Tauwarte gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.11.se" "Zum Frostspalier gehen" "südosten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DAMP-STORE-FOOT>
        <CHOICE "bl.3.1.inspect" "Stiefelkratzer ansehen" "untersuche stiefelkratzer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.1.action" "Stiefelkratzer berühren" "berühre stiefelkratzer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.1.west" "Zum Fliesenwehr gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.1.north" "Zum Hülsengestell gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.1.east" "Zum Biegepedal gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.1.up" "Zum Schilflager gehen" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-TILE-WEIR>
        <CHOICE "bl.3.2.inspect" "Tormarkierung ansehen" "untersuche tormarkierung" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.2.action" "Tormarkierung schieben" "drücke tormarkierung" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.2.east" "Zum feuchten Lagerfuß gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.2.west" "Zum Schilfregister gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-REED-LEDGER>
        <CHOICE "bl.3.3.inspect" "Bretterregister ansehen" "untersuche bretterregister" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.3.action" "Bretterregister lesen" "lies bretterregister" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.3.east" "Zum Fliesenwehr gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.3.north" "Zum stillen Sonar gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-QUIET-SONAR>
        <CHOICE "bl.3.4.inspect" "Senkblei ansehen" "untersuche senkblei" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.4.action" "Dem Senkblei lauschen" "höre senkblei" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.4.south" "Zum Schilfregister gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.4.north" "Zum Schilfspalter gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-REED-SPLITTER>
        <CHOICE "bl.3.5.inspect" "Knochenspalter ansehen" "untersuche knochenspalter" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.5.action" "Knochenspalter anheben" "hebe knochenspalter" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.5.south" "Zum stillen Sonar gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.5.east" "Zum Hülsengestell gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SLEEVE-RACK>
        <CHOICE "bl.3.6.inspect" "Bindung ansehen" "untersuche bindung" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.6.action" "Bindung ziehen" "zieh bindung" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.6.west" "Zum Schilfspalter gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.6.east" "Zum Nassprüfstuhl gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.6.south" "Zum feuchten Lagerfuß gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WET-TEST-CHAIR>
        <CHOICE "bl.3.7.inspect" "Blechbecken ansehen" "untersuche blechbecken" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.7.action" "Blechbecken berühren" "berühre blechbecken" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.7.west" "Zum Hülsengestell gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.7.south" "Zur vertäuten Skizze gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-MOORED-SKETCH>
        <CHOICE "bl.3.8.inspect" "Schieferkontur ansehen" "untersuche schieferkontur" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.8.action" "Schieferkontur berühren" "berühre schieferkontur" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.8.north" "Zum Nassprüfstuhl gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.8.south" "Zum Biegepedal gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-BEND-PEDAL>
        <CHOICE "bl.3.9.inspect" "Buchentritt ansehen" "untersuche buchentritt" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.9.action" "Buchentritt schieben" "drücke buchentritt" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.9.north" "Zur vertäuten Skizze gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.9.east" "Zur Halterung am Fernpfosten gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.9.west" "Zum feuchten Lagerfuß gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-FAR-POST-CRADLE>
        <CHOICE "bl.3.10.inspect" "Halterung ansehen" "untersuche halterung" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.10.action" "Halterung drehen" "drehe halterung" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.10.west" "Zum Biegepedal gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.10.north" "Zur Stange der Schilfhüter gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-REEDKEEPER-S-POLE>
        <CHOICE "bl.3.11.inspect" "Fersenriegel ansehen" "untersuche fersenriegel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.11.action" "Fersenriegel anheben" "hebe fersenriegel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.11.south" "Zur Halterung am Fernpfosten gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SHELF-HATCH>
        <CHOICE "bl.4.1.inspect" "Luke ansehen" "untersuche luke" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.1.action" "Luke öffnen" "öffne luke" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.1.east" "Zur Wickelkreuzung gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.1.nw" "Zum Schutztisch gehen" "nordwesten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.1.south" "Zur umgedrehten Fliese gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.1.down" "Zum Schilflager gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WRAP-CROSSING>
        <CHOICE "bl.4.2.inspect" "Wollbindung ansehen" "untersuche wollbindung" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.2.action" "Wollbindung berühren" "berühre wollbindung" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.2.west" "Zur Regalluke gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.2.north" "Zu den Losmarken gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-LOT-MARKS>
        <CHOICE "bl.4.3.inspect" "Schild ansehen" "untersuche schild" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.3.action" "Schild lesen" "lies schild" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.3.south" "Zur Wickelkreuzung gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.3.east" "Zum Trockenbalken gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DRYING-BEAM>
        <CHOICE "bl.4.4.inspect" "Winkelpflock ansehen" "untersuche winkelpflock" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.4.action" "Winkelpflock drücken" "drücke winkelpflock" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.4.west" "Zu den Losmarken gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.4.up" "Zum Rippenbett gehen" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-RIB-BED>
        <CHOICE "bl.4.5.inspect" "Rippenbett ansehen" "untersuche rippenbett" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.5.action" "Rippenbett drehen" "drehe rippenbett" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.5.down" "Zum Trockenbalken gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.5.west" "Zum Filzdeckelkasten gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-FELT-LID-CASE>
        <CHOICE "bl.4.6.inspect" "Blasebalg ansehen" "untersuche blasebalg" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.6.action" "Blasebalg drücken" "drücke blasebalg" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.6.east" "Zum Rippenbett gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.6.west" "Zur Regenseide gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-RAIN-SILK>
        <CHOICE "bl.4.7.inspect" "Saumgewicht ansehen" "untersuche saumgewicht" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.7.action" "Saumgewicht anheben" "hebe saumgewicht" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.7.east" "Zum Filzdeckelkasten gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.7.down" "Zum Schutztisch gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SHELTER-TABLE>
        <CHOICE "bl.4.8.inspect" "Schilfkamm ansehen" "untersuche schilfkamm" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.8.action" "Schilfkamm ziehen" "zieh schilfkamm" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.8.up" "Zur Regenseide gehen" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.8.south" "Zum weißen Vorhang gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.8.se" "Zur Regalluke gehen" "südosten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WHITE-CURTAIN>
        <CHOICE "bl.4.9.inspect" "Weberschiffchen ansehen" "untersuche weberschiffchen" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.9.action" "Weberschiffchen berühren" "berühre weberschiffchen" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.9.north" "Zum Schutztisch gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.9.west" "Zur umgedrehten Fliese gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-UPTURNED-TILE>
        <CHOICE "bl.4.10.inspect" "Rechen ansehen" "untersuche rechen" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.10.action" "Rechen berühren" "berühre rechen" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.10.east" "Zum weißen Vorhang gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.10.up" "Zum Wartebogen gehen" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.10.north" "Zur Regalluke gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WAITING-ARCH>
        <CHOICE "bl.4.11.inspect" "Gestell ansehen" "untersuche gestell" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.11.action" "Gestell drücken" "drücke gestell" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.11.down" "Zur umgedrehten Fliese gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WARMING-HUT>
        <CHOICE "bl.5.1.inspect" "Thermometer ansehen" "untersuche thermometer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.1.action" "Thermometer lesen" "lies thermometer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.1.south" "Zum Quellgeheimnis gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.1.north" "Zur Tagessiegelgasse gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.1.east" "Zum Häuserwasserlauf gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.1.down" "Zum Quellweg gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SPRING-SECRET>
        <CHOICE "bl.5.2.inspect" "Rohr ansehen" "untersuche rohr" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.2.action" "Dem Rohr lauschen" "höre rohr" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.2.north" "Zur Wärmhütte gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.2.east" "Zur Tropfkammer gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DROP-CELL>
        <CHOICE "bl.5.3.inspect" "Tropfwanne ansehen" "untersuche tropfwanne" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.3.action" "Tropfwanne drücken" "drücke tropfwanne" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.3.west" "Zum Quellgeheimnis gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.3.up" "Zum Trittstein gehen" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-STEPPING-STONE>
        <CHOICE "bl.5.4.inspect" "Birkenschiene ansehen" "untersuche birkenschiene" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.4.action" "Birkenschiene anheben" "hebe birkenschiene" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.4.down" "Zur Tropfkammer gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.4.west" "Zur Rundhausanzeige gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-ROUNDHOUSE-GAUGE>
        <CHOICE "bl.5.5.inspect" "Zweiwegschraube ansehen" "untersuche zweiwegschraube" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.5.action" "Zweiwegschraube drehen" "drehe zweiwegschraube" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.5.east" "Zum Trittstein gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.5.north" "Zum Eisschraubenhof gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-ICE-SCREW-YARD>
        <CHOICE "bl.5.6.inspect" "Korkring ansehen" "untersuche korkring" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.6.action" "Korkring berühren" "berühre korkring" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.6.south" "Zur Rundhausanzeige gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.6.east" "Zu den Schleusenstufen gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SLUICE-STEPS>
        <CHOICE "bl.5.7.inspect" "Winkelstopfen ansehen" "untersuche winkelstopfen" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.7.action" "Winkelstopfen ziehen" "zieh winkelstopfen" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.7.west" "Zum Eisschraubenhof gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.7.down" "Zum Häuserwasserlauf gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-COTTAGE-THREAD>
        <CHOICE "bl.5.8.inspect" "Hebel ansehen" "untersuche hebel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.8.action" "Hebel ziehen" "zieh hebel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.8.up" "Zu den Schleusenstufen gehen" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.8.north" "Zum Nassfußbecher gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.8.west" "Zur Wärmhütte gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WET-FOOT-CUP>
        <CHOICE "bl.5.9.inspect" "Schöpfbecher ansehen" "untersuche schöpfbecher" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.9.action" "Am Schöpfbecher riechen" "rieche schöpfbecher" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.9.south" "Zum Häuserwasserlauf gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.9.west" "Zur Tagessiegelgasse gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DAY-SEAL-LANE>
        <CHOICE "bl.5.10.inspect" "Siegelstempel ansehen" "untersuche siegelstempel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.10.action" "Siegelstempel drücken" "drücke siegelstempel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.10.east" "Zum Nassfußbecher gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.10.west" "Zum Ventil der fernen Häuser gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.10.south" "Zur Wärmhütte gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-FAR-COTTAGE-VALVE>
        <CHOICE "bl.5.11.inspect" "Ausgleichsventil ansehen" "untersuche ausgleichsventil" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.11.action" "Ausgleichsventil drehen" "drehe ausgleichsventil" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.11.east" "Zur Tagessiegelgasse gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SHARDS-OF-LIGHT>
        <CHOICE "bl.6.1.inspect" "Seilklemme ansehen" "untersuche seilklemme" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.1.action" "Seilklemme berühren" "berühre seilklemme" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.1.west" "Zum Doppelecho-Kasten gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.1.east" "Zur stillen Kehre gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.1.north" "Zum Grat-Lauschgeländer gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.1.down" "Zum Ladenabsatz gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DOUBLE-ECHO-CASE>
        <CHOICE "bl.6.2.inspect" "Klangplatte ansehen" "untersuche klangplatte" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.2.action" "Der Klangplatte lauschen" "höre klangplatte" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.2.east" "Zu den Lichtscherben gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.2.up" "Zum Hängegriff gehen" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-HANGING-GRIP>
        <CHOICE "bl.6.3.inspect" "Handschlaufe ansehen" "untersuche handschlaufe" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.3.action" "Handschlaufe ziehen" "zieh handschlaufe" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.3.down" "Zum Doppelecho-Kasten gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.3.east" "Zum Wettersitz gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WEATHER-SEAT>
        <CHOICE "bl.6.4.inspect" "Scharnierstift ansehen" "untersuche scharnierstift" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.4.action" "Scharnierstift berühren" "berühre scharnierstift" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.4.west" "Zum Hängegriff gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.4.north" "Zum Zweitklangrahmen gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SECOND-SOUND-FRAME>
        <CHOICE "bl.6.5.inspect" "Horn ansehen" "untersuche horn" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.5.action" "Horn drehen" "drehe horn" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.5.south" "Zum Wettersitz gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.5.up" "Zur Zählmauer gehen" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-COUNTING-WALL>
        <CHOICE "bl.6.6.inspect" "Brett ansehen" "untersuche brett" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.6.action" "Brett lesen" "lies brett" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.6.down" "Zum Zweitklangrahmen gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.6.east" "Zur Hängehülse gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-HANGING-SLEEVE>
        <CHOICE "bl.6.7.inspect" "Dichtung ansehen" "untersuche dichtung" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.7.action" "Dichtung drücken" "drücke dichtung" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.7.west" "Zur Zählmauer gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.7.south" "Zum Wächtersitz gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WATCHER-SEAT>
        <CHOICE "bl.6.8.inspect" "Weidenblende ansehen" "untersuche weidenblende" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.8.action" "Weidenblende drehen" "drehe weidenblende" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.8.north" "Zur Hängehülse gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.8.down" "Zur Schutzmantelstange gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SHELTER-COAT-RAIL>
        <CHOICE "bl.6.9.inspect" "Filzflicken ansehen" "untersuche filzflicken" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.9.action" "Filzflicken berühren" "berühre filzflicken" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.9.up" "Zum Wächtersitz gehen" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.9.west" "Zur stillen Kehre gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-QUIET-TURN>
        <CHOICE "bl.6.10.inspect" "Haube ansehen" "untersuche haube" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.10.action" "Haube anheben" "hebe haube" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.10.east" "Zur Schutzmantelstange gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.10.south" "Zum Grat-Lauschgeländer gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.10.west" "Zu den Lichtscherben gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-RIDGE-LISTENING-RAIL>
        <CHOICE "bl.6.11.inspect" "Lauschhalm ansehen" "untersuche lauschhalm" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.11.action" "Dem Lauschhalm lauschen" "höre lauschhalm" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.11.north" "Zur stillen Kehre gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.11.south" "Zu den Lichtscherben gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,COURT>
        <CHOICE "bl.anchor.bl-lower-gate" "Unteres Tor erkunden" "unten" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.anchor.bl-frost-trellis" "Frostspalier erkunden" "oben" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,STORE>
        <CHOICE "bl.anchor.bl-damp-store-foot" "Feuchten Lagerfuß erkunden" "unten" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.anchor.bl-shelf-hatch" "Regalluke erkunden" "oben" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,SPRING>
        <CHOICE "bl.anchor.bl-warming-hut" "Wärmhütte erkunden" "oben" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,LANDING>
        <CHOICE "bl.anchor.bl-shards-of-light" "Lichtscherben erkunden" "oben" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)>>

;"Book state."

<GLOBAL FLOWING <>>
<GLOBAL WET-WICK <>>
<GLOBAL PATTERN-KNOWN <>>
<GLOBAL SPOUT-SEEN <>>
<GLOBAL LEAF-GROWN <>>

;"Reader choices."

<ROUTINE C-MOVE (ID LABEL CMD)
 <CHOICE .ID .LABEL .CMD ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">>
<ROUTINE BL-EXTRA-CHOICES ()
 <COND (<EQUAL? ,HERE ,BL-WIND-SLOT>
        <CHOICE "extra.wind.board" "Startbrett ansehen" "untersuche startbrett" ,CHOICE-INVESTIGATE 80>
        <CHOICE "extra.wind.catch" "Holzriegel drücken" "drücke holzriegel" ,CHOICE-EXPERIMENT 85>
        <COND (<IN? ,BL-RUSSET-LEAF ,BL-LAUNCH-BOARD>
               <CHOICE "extra.wind.take" "Übungsblatt aufnehmen" "nimm übungsblatt" ,CHOICE-EXPERIMENT 70>)
              (<HELD? ,BL-RUSSET-LEAF>
               <CHOICE "extra.wind.place" "Übungsblatt auf das Startbrett legen" "lege übungsblatt auf startbrett" ,CHOICE-PROGRESS 90>)>)
       (<EQUAL? ,HERE ,BL-KNITTER-STEP>
        <CHOICE "extra.step.ring" "Geteilten Ring ansehen" "untersuche ring" ,CHOICE-INVESTIGATE 70>
        <CHOICE "extra.step.white" "An der weißen Schnur ziehen" "zieh weisse schnur" ,CHOICE-EXPERIMENT 60>
        <CHOICE "extra.step.dun" "An der graubraunen Schnur ziehen" "zieh graubraune schnur" ,CHOICE-EXPERIMENT 60>)
       (<EQUAL? ,HERE ,BL-SNAG-SHELF>
        <CHOICE "extra.shelf.search" "Fangschnur durchsuchen" "durchsuche fangschnur" ,CHOICE-INVESTIGATE 80>
        <COND (<IN? ,BL-RUSSET-LEAF ,BL-SNAG-CORD>
               <CHOICE "extra.shelf.take" "Übungsblatt aufnehmen" "nimm übungsblatt" ,CHOICE-PROGRESS 90>)>)
       (<EQUAL? ,HERE ,BL-DRY-CUBBY>
        <CHOICE "extra.cubby.inspect" "Filzzunge ansehen" "untersuche filzzunge" ,CHOICE-INVESTIGATE 75>
        <COND (<IN? ,BL-FELT-TONGUE ,HERE>
               <CHOICE "extra.cubby.take" "Filzzunge nehmen" "nimm filzzunge" ,CHOICE-PROGRESS 90>)>)
       (<EQUAL? ,HERE ,BL-KNOCKING-ARCH>
        <CHOICE "extra.arch.inspect" "Klopfblock ansehen" "untersuche block" ,CHOICE-INVESTIGATE 80>
        <CHOICE "extra.arch.knock" "An den Block klopfen" "klopfe an block" ,CHOICE-EXPERIMENT 85>
        <COND (<HELD? ,BL-FELT-TONGUE>
               <CHOICE "extra.arch.felt" "Filzzunge in den Block legen" "lege filzzunge in block" ,CHOICE-PROGRESS 95>)>)
       (<EQUAL? ,HERE ,BL-WAITERS-LEDGE>
        <CHOICE "extra.ledge.listen" "An der Klangschale lauschen" "höre klangschale" ,CHOICE-INTERACT 90>)
       (<EQUAL? ,HERE ,BL-KNEADING-ROOM>
        <CHOICE "extra.kitchen.mother" "Mit Mutter sprechen" "rede mit mutter" ,CHOICE-INTERACT 70>
        <COND (<IN? ,BL-SUPPER-LOAF ,HERE>
               <CHOICE "extra.kitchen.take" "Das Brot nehmen" "nimm brot" ,CHOICE-PROGRESS 85>)
              (<HELD? ,BL-SUPPER-LOAF>
               <CHOICE "extra.kitchen.split" "Das Brot teilen" "brich brot" ,CHOICE-PROGRESS 90>)>)
       (<EQUAL? ,HERE ,BL-PANTRY-WINDOW>
        <CHOICE "extra.window.inspect" "Die Fensterklappe ansehen" "untersuche klappe" ,CHOICE-INVESTIGATE 70>
        <COND (<HELD? ,BL-LOAF-HEART>
               <CHOICE "extra.window.share" "Oma die Brotmitte reichen" "lege mitte auf klappe" ,CHOICE-PROGRESS 95>)>)
       (<EQUAL? ,HERE ,BL-LOW-BENCH>
        <CHOICE "extra.bench.gran" "Mit Oma sprechen" "rede mit oma" ,CHOICE-INTERACT 70>
        <COND (<HELD? ,BL-LOAF-HEART>
               <CHOICE "extra.bench.share" "Oma die Brotmitte geben" "gib mitte zu oma" ,CHOICE-PROGRESS 95>)>)>>

<ROUTINE BL-EXTRA-MOVES ()
 <COND (<EQUAL? ,HERE ,BL-ASH-BAKEHOUSE>
        <C-MOVE "extra.move.kneading" "Zur Knetstube gehen" "westen">)
       (<EQUAL? ,HERE ,BL-HAND-LAMP-BRIDGE>
        <C-MOVE "extra.move.ramp" "Zur schrägen Rampe gehen" "norden">)
       (<EQUAL? ,HERE ,BL-PRACTICE-LEAF-RAIL>
        <C-MOVE "extra.move.wind" "Zum Windschlitz gehen" "osten">)
       (<EQUAL? ,HERE ,BL-LEAF-CATCHER>
        <C-MOVE "extra.move.knitter" "Zur Strickerstufe gehen" "unten">)
       (<EQUAL? ,HERE ,BL-RIDGE-LISTENING-RAIL>
        <C-MOVE "extra.move.felt" "Zum Filzweg gehen" "osten">)
       (<EQUAL? ,HERE ,BL-WIND-SLOT>
        <C-MOVE "extra.wind.rail" "Zur Übungsblattschiene gehen" "westen">
        <C-MOVE "extra.wind.step" "Zur Strickerstufe gehen" "süden">)
       (<EQUAL? ,HERE ,BL-KNITTER-STEP>
        <C-MOVE "extra.step.net" "Zum Blattfänger gehen" "oben">
        <C-MOVE "extra.step.shelf" "Zum Fangbrett gehen" "unten">
        <C-MOVE "extra.step.wind" "Zum Windschlitz gehen" "norden">)
       (<EQUAL? ,HERE ,BL-SNAG-SHELF>
        <C-MOVE "extra.shelf.step" "Zur Strickerstufe gehen" "oben">)
       (<EQUAL? ,HERE ,BL-FELT-WALK>
        <C-MOVE "extra.felt.rail" "Zum Lauschgeländer gehen" "westen">
        <C-MOVE "extra.felt.arch" "Zum Klopfbogen gehen" "osten">
        <C-MOVE "extra.felt.cubby" "Zur Trockennische gehen" "norden">)
       (<EQUAL? ,HERE ,BL-DRY-CUBBY>
        <C-MOVE "extra.cubby.felt" "Zum Filzweg gehen" "süden">
        <C-MOVE "extra.cubby.ledge" "Zum Warteabsatz gehen" "osten">)
       (<EQUAL? ,HERE ,BL-KNOCKING-ARCH>
        <C-MOVE "extra.arch.feltwalk" "Zum Filzweg gehen" "westen">
        <C-MOVE "extra.arch.mouth" "Zur Schilfmündung gehen" "osten">
        <C-MOVE "extra.arch.ledge" "Zum Warteabsatz gehen" "norden">)
       (<EQUAL? ,HERE ,BL-REED-MOUTH>
        <C-MOVE "extra.mouth.arch" "Zum Klopfbogen gehen" "westen">
        <C-MOVE "extra.mouth.window" "Zum Fenster der Schlafenden gehen" "norden">)
       (<EQUAL? ,HERE ,BL-SLEEPERS-WINDOW>
        <C-MOVE "extra.sleepers.mouth" "Zur Schilfmündung gehen" "süden">
        <C-MOVE "extra.sleepers.ledge" "Zum Warteabsatz gehen" "westen">)
       (<EQUAL? ,HERE ,BL-WAITERS-LEDGE>
        <C-MOVE "extra.ledge.cubby" "Zur Trockennische gehen" "westen">
        <C-MOVE "extra.ledge.arch" "Zum Klopfbogen gehen" "süden">
        <C-MOVE "extra.ledge.window" "Zum Fenster der Schlafenden gehen" "osten">)
       (<EQUAL? ,HERE ,BL-KNEADING-ROOM>
        <C-MOVE "extra.kitchen.bakehouse" "Zur Backstube gehen" "osten">
        <C-MOVE "extra.kitchen.threshold" "Zur Mehlschwelle gehen" "westen">)
       (<EQUAL? ,HERE ,BL-FLOUR-THRESHOLD>
        <C-MOVE "extra.threshold.kitchen" "Zur Knetstube gehen" "osten">
        <C-MOVE "extra.threshold.window" "Zum Speisekammerfenster gehen" "westen">
        <C-MOVE "extra.threshold.bench" "Zur niedrigen Bank gehen" "unten">)
       (<EQUAL? ,HERE ,BL-PANTRY-WINDOW>
        <C-MOVE "extra.window.threshold" "Zur Mehlschwelle gehen" "osten">)
       (<EQUAL? ,HERE ,BL-LOW-BENCH>
        <C-MOVE "extra.bench.threshold" "Zur Mehlschwelle gehen" "oben">
        <C-MOVE "extra.bench.ramp" "Zur schrägen Rampe gehen" "süden">)
       (<EQUAL? ,HERE ,BL-SLOPING-RAMP>
        <C-MOVE "extra.ramp.bench" "Zur niedrigen Bank gehen" "norden">
        <C-MOVE "extra.ramp.bridge" "Zur Handlampenbrücke gehen" "süden">)>>

<ROUTINE SUGGEST-ACTIONS ()
 <BL-ROUNDS-CHOICES>
 <BL-EXTRA-CHOICES>
 <BL-EXTRA-MOVES>
 <COND (<EQUAL? ,HERE ,COURT>
        <CHOICE "court.inspect" "Die Wurzeln der Glocke ansehen" "untersuche glocke" ,CHOICE-INVESTIGATE 76>
        <CHOICE "court.listen" "An der Glocke lauschen" "höre glocke" ,CHOICE-INTERACT 45>
        <CHOICE "court.ring" "Auf das ferne Klopfen antworten" "läute glocke" ,CHOICE-PROGRESS 93>
        <COND (<HELD? ,WICK>
               <CHOICE "court.fit" "Den Docht in die Glocke stecken" "lege docht in glocke" ,CHOICE-EXPERIMENT 83>)
              (<IN? ,WICK ,BELL>
               <CHOICE "court.retrieve" "Den Docht wieder herausziehen" "nimm docht" ,CHOICE-EXPERIMENT 40>)>
        <C-MOVE "court.store" "Zum Schilflager gehen" "osten">
        <C-MOVE "court.spring" "Zum Quellweg gehen" "norden">)
       (<EQUAL? ,HERE ,STORE>
        <CHOICE "store.tile" "Die Bilder auf der Signaltafel betrachten" "lies signaltafel" ,CHOICE-INVESTIGATE 97>
        <C-MOVE "store.court" "Zum Glockenhof zurückkehren" "westen">)
       (<EQUAL? ,HERE ,SPRING>
        <CHOICE "spring.spout" "Dem Quellwasser folgen" "untersuche auslauf" ,CHOICE-INVESTIGATE 78>
        <CHOICE "spring.bowl" "Die Einweichschale ansehen" "untersuche schale" ,CHOICE-INVESTIGATE 50>
        <COND (,SPOUT-SEEN
               <COND (,FLOWING
                      <CHOICE "spring.drain" "Den Auslauf von der Schale wegdrehen" "drehe auslauf" ,CHOICE-EXPERIMENT 39>)
                     (T <CHOICE "spring.fill" "Den Auslauf zur Schale drehen" "drehe auslauf" ,CHOICE-PROGRESS 93>)>)>
        <COND (<AND <HELD? ,WICK> ,FLOWING <NOT ,WET-WICK>>
               <CHOICE "spring.soak" "Den Docht ins Quellwasser tauchen" "lege docht in schale" ,CHOICE-PROGRESS 98>)>
        <C-MOVE "spring.court" "Zum Glockenhof zurückkehren" "süden">
        <C-MOVE "spring.landing" "Zum Ladenabsatz gehen" "osten">)
       (<EQUAL? ,HERE ,LANDING>
        <CHOICE "landing.inspect" "Den Frostladen untersuchen" "untersuche laden" ,CHOICE-INVESTIGATE 74>
        <COND (<FSET? ,SHUTTER ,OPENBIT>
               <CHOICE "landing.close" "Den Nebel wieder aussperren" "schließe laden" ,CHOICE-EXPERIMENT 40>)
              (T <CHOICE "landing.open" "Den Laden zur Senke öffnen" "öffne laden" ,CHOICE-PROGRESS 94>)>
        <C-MOVE "landing.spring" "Zum Quellweg zurückkehren" "westen">)>
 <COND (<IN? ,WICK ,HERE>
        <CHOICE "wick.take" "Den Schilfdocht aufheben" "nimm docht" ,CHOICE-PROGRESS 91>)
       (<HELD? ,WICK>
        <CHOICE "wick.inspect" "Den getragenen Docht ansehen" "untersuche docht" ,CHOICE-INVESTIGATE 45>)>>

;"The launch has no audience requirement. Catching follows the position of
  the net at arrival, not the position when the leaf left the board."
<GLOBAL BL-TEST-LEAF-IN-FLIGHT <>>

<ROUTINE I-BL-PRACTICE-LEAF ()
 <DISABLE <INT I-BL-PRACTICE-LEAF>>
 <SETG BL-TEST-LEAF-IN-FLIGHT <>>
 <COND (,BL-KNIT-LANDING-NET-DONE
        <MOVE ,BL-RUSSET-LEAF ,BL-KNIT-LANDING-NET>
        <COND (<EQUAL? ,HERE ,BL-LEAF-CATCHER>
               <TELL CR "Plopp. Das rotbraune Blatt zuckt einmal und bleibt still auf dem weißen Faden liegen." CR> <RTRUE>)
              (<EQUAL? ,HERE ,BL-KNITTER-STEP>
               <TELL CR "Die weiße Schnur zuckt. Etwas Leichtes ist oben im Netz gelandet." CR> <RTRUE>)>)
       (T <MOVE ,BL-RUSSET-LEAF ,BL-SNAG-CORD>
          <COND (<EQUAL? ,HERE ,BL-SNAG-SHELF>
                 <TELL CR "Eine rotbraune Spitze ragt aus dem Nebel, und das Übungsblatt hakt sich in der Schnur fest." CR> <RTRUE>)
                (<EQUAL? ,HERE ,BL-KNITTER-STEP>
                 <TELL CR "Die graubraune Schnur zieht leicht von unten. Die weiße bleibt schlaff." CR> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE BL-LAUNCH-BOARD-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Unter dem Daumenriegel ist gerade Platz für ein Blatt. Drei Fingernagelmulden markieren die Kante, an der Kinder Blätter in den Luftzug gehalten haben.">
        <COND (<IN? ,BL-RUSSET-LEAF ,BL-LAUNCH-BOARD> <TELL " Das rotbraune Übungsblatt ist hier unten eingeklemmt.">)>
        <CRLF> <RTRUE>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,BL-LAUNCH-BOARD>>
        <COND (<AND <EQUAL? ,PRSO ,BL-RUSSET-LEAF> <HELD? ,BL-RUSSET-LEAF>>
               <MOVE ,BL-RUSSET-LEAF ,BL-LAUNCH-BOARD>
               <TELL "Du schiebst das Blatt unter den Riegel. Der breite Teil seines Stiels sitzt ordentlich in der dritten Mulde." CR>)
              (T <TELL "Der Daumenriegel ist schmaler. Das Brett nimmt dünne Blätter auf, keine gewöhnlichen Dinge aus deiner Tasche." CR>)>
        <RTRUE>)>>

<ROUTINE BL-THUMB-CATCH-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Das breite Ende ist von Daumen poliert, die viel kleiner sind als deiner. Drückt man darauf, hebt sich am anderen Ende ein schmaler Zahn." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Ziehen setzt den Zahn tiefer ein. Drücke mit dem Daumen auf das breite Ende, um ihn zu heben." CR> <RTRUE>)
       (<VERB? PUSH>
        <COND (,BL-TEST-LEAF-IN-FLIGHT <TELL "Er klickt gegen das leere Brett. Das Blatt ist noch in der Luft." CR>)
              (<NOT <IN? ,BL-RUSSET-LEAF ,BL-LAUNCH-BOARD>>
               <TELL "Der Riegel klickt gegen blankes Holz. Ein Blatt wäre schon fort, bevor du den Daumen hebst." CR>)
              (T <REMOVE ,BL-RUSSET-LEAF>
                 <SETG BL-TEST-LEAF-IN-FLIGHT T>
                 <ENABLE <QUEUE I-BL-PRACTICE-LEAF 6>>
                 <TELL "Der Riegel gibt nach. Der breite Blattstiel hebt sich zuerst; eine rotbraune Ecke steigt über die Töpfe und verschwindet im Nebel." CR>)>
        <RTRUE>)>>

<ROUTINE BL-RUSSET-LEAF-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Dieses Blatt ist aus Papier genäht und auf beiden Seiten mit ROTBRAUN beschriftet. Die kleinen Stiche entlang seines dicken Stiels haben mehr Fänge überlebt, als du zählen kannst; niemand könnte es mit einer echten Nachricht verwechseln." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Die Naht fühlt sich an wie drei kleine Knoten nebeneinander. Das Blatt selbst ist dünn genug, um sich dazwischen zu biegen." CR> <RTRUE>)>>

<ROUTINE BL-SPLIT-RING-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,BL-KNIT-LANDING-NET-DONE
               <TELL "Die weiße Schnur ist in der oberen Hälfte des Rings gespannt. Ein Blatt, das gerade bleibt, fängt sich im Netz." CR>)
              (T <TELL "Die weiße Schnur hängt durch den Ring. Verfehlt das Netz etwas, hält die graubraune Schnur auf dem Brett fest, was herunterfällt." CR>)>
        <RTRUE>)
       (<VERB? RUB> <TELL "Jemand hat die Bruchstellen mit Wolle umwickelt, damit eher der Ring verschleißt als die Schnur." CR> <RTRUE>)>>

<ROUTINE BL-KNITTER-LINE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,BL-WHITE-LINE ,BL-DUN-LINE>> <RFALSE>)
       (<VERB? EXAMINE LISTEN MOVE RUB>
        <COND (<EQUAL? ,PRSO ,BL-WHITE-LINE>
               <COND (,BL-KNIT-LANDING-NET-DONE
                      <TELL "Die weiße Schnur ist straff. Sie trägt ein Zittern vom Netz herab, ohne es zu lockern." CR>)
                     (T <TELL "Die schlaffe Schnur läuft durch den Ring nach oben. Du müsstest hinaufgehen und das Netz selbst heben, um sie einzuziehen." CR>)>)
              (<IN? ,BL-RUSSET-LEAF ,BL-SNAG-CORD>
               <TELL "Die graubraune Schnur hält an ihrem fernen Ende ein kleines Gewicht. Das Brett darunter ist nah genug, um hinabzusteigen und nachzusehen, was sich gefangen hat." CR>)
              (T <TELL "Ein Zug bewegt die Schlaufen auf dem Brett darunter kaum. Dort ist die Leine festgebunden, um aufzufangen, was dem Netz entgeht." CR>)>
        <RTRUE>)>>

<ROUTINE BL-SNAG-CORD-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,BL-RUSSET-LEAF ,BL-SNAG-CORD>
               <TELL "Eine dreieckige Ecke ragt zwischen zwei Schlaufen hervor. Es ist das rotbraune Übungsblatt. Seine Nähte haben wieder gehalten." CR> <RTRUE>)
              (<FIRST? ,BL-SNAG-CORD> <RFALSE>)
              (T <TELL "Nebel perlt an der losen Schnur herab. Was auch immer aus dem Windschlitz fällt, würde hier anhalten, ohne über die Kante zu fallen." CR> <RTRUE>)>)
       (<VERB? RUB> <TELL "Die graubraune Wolle ist rau genug, um Papier aufzufangen, ohne es zu zerreißen." CR> <RTRUE>)>>

;"The tapping walk: sound is an answer in its own right, not another ending gate."

<GLOBAL BL-TAP-PENDING <>>
<GLOBAL BL-TAP-ANSWERED <>>
<GLOBAL BL-TAP-HEARD <>>

<ROUTINE BL-HEEL-STONE-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Zwei halbe Sohlen haben diesen Stein glatt gerieben, die Zehen voneinander weg gerichtet. Hier hältst du an, damit die Person hinter dir vorbeikann, ohne ihre Angst verbergen zu müssen." CR> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "Dein Fingernagel erzeugt ein trockenes Ticken. Die gepolsterte Wand fängt es auf, bevor es über die Senke fliegen kann." CR> <RTRUE>)>>

<ROUTINE BL-FELT-TONGUE-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Der Filz wird am genähten Ende dünner. Ein wenig Birnbaumstaub hängt in der Naht, als hätte jemand ihn aus einer Holzfassung genommen und zum Trocknen aufgehängt." CR> <RTRUE>)
       (<VERB? SMELL>
        <TELL "Es riecht wie ein Mantel in dem Augenblick, in dem du ihn aus der Kälte hereinbringst." CR> <RTRUE>)>>

<ROUTINE BL-TAP-BLOCK-F ()
 <COND (<AND <EQUAL? ,PRSI ,BL-TAP-BLOCK> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,BL-FELT-TONGUE>
               <MOVE ,BL-FELT-TONGUE ,BL-TAP-BLOCK>
               <TELL "Das genähte Ende passt unter die Kante. Die tiefe Lücke wird dunkel; die kleinen Schilflöcher zeigen noch immer hinaus über die Senke." CR>)
              (T <TELL "Das würde die tiefe Lücke nicht ruhig halten, ohne die dünnen Schilflöcher zu verschließen. Du behältst es in der Hand." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE SEARCH>
        <TELL "Drei dünne Löcher zeigen vom Dorf weg, und eine tiefe Lücke öffnet sich hinter dir. ">
        <COND (<IN? ,BL-FELT-TONGUE ,BL-TAP-BLOCK> <TELL "Filz füllt die tiefe Lücke. Die dünnen Löcher sind noch offen." CR>)
              (T <TELL "Eine Kante der leeren Fassung ist mit alten braunen Fasern ausgekleidet." CR>)>
        <RTRUE>)
       (<VERB? KNOCK>
        <COND (,BL-TAP-PENDING
               <TELL "Ein Klopfen genügt vorerst. Die Antwort braucht Zeit, um die Senke zu überqueren." CR>)
              (<NOT <IN? ,BL-FELT-TONGUE ,BL-TAP-BLOCK>>
               <TELL "Ein tiefes BONG kommt durch die Lücke in dein eigenes Dorf zurück. Du hältst eine Hand über die leere Fassung. Sie braucht etwas Weiches darin, keinen härteren Schlag." CR>)
              (T <SETG BL-TAP-PENDING T>
                 <ENABLE <QUEUE I-BL-QUIET-TAPPING 4>>
                 <TELL "Du klopfst einmal auf den Block. Durch die dünnen Löcher geben die Halme es als drei kleine Ticks weiter. Hinter dir klappert das Fenster der Schlafenden nicht." CR>)>
        <RTRUE>)>>

<ROUTINE BL-FIXED-REEDS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Drei Schilfhalme teilen sich einen Holzschuh, doch jeder ist etwas kürzer als der vorige. Der Atem eines Klopfens geht in drei Teilen hinaus." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (,BL-TAP-PENDING <TELL "Der letzte Ton hat die Öffnung bereits verlassen. Nichts berührt die Halme jetzt." CR>)
              (T <TELL "Zwischen den Tönen klingen sie genau wie der Wind." CR>)>
        <RTRUE>)>>

<ROUTINE BL-SLEEPERS-PANE-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <TELL "Das Tuch in der Ecke hält das lose Glas am Rahmen. Auf der anderen Seite atmet jemand so leise, dass ein halber Atemzug vergeht, bevor du es bemerkst." CR> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "Du führst deinen Fingerknöchel fast bis zum Glas und hältst inne. Diese Seite ist zum Stillsein da, nicht um das andere Dorf zum Zuhören aufzufordern." CR> <RTRUE>)>>

<ROUTINE BL-SOUNDING-BOWL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Schale liegt auf der Seite. Sie sammelt, was die Senke heraufkommt, ohne selbst einen Ton zu erzeugen." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (,BL-TAP-PENDING <TELL "Du hältst still. Der Wind versucht, einen eigenen Ton zu erzeugen, und gibt dann auf." CR>)
              (,BL-TAP-HEARD <TELL "Die Antwort ist verstummt, aber dein Ohr erinnert sich an ihren Platz: ein tiefer Ton, genau dort, wo der Wind eine Lücke ließ." CR>)
              (,BL-TAP-ANSWERED <TELL "Die Schale ist jetzt still. Wenn du eine Antwort hören möchtest, kannst du zurückgehen und noch einmal klopfen." CR>)
              (T <TELL "Ein Tropfen vom Dach ist das Einzige, was nah genug zum Zählen ist." CR>)>
        <RTRUE>)>>

<ROUTINE I-BL-QUIET-TAPPING ()
 <COND (<NOT ,BL-TAP-PENDING> <RFALSE>)>
 <SETG BL-TAP-PENDING <>>
 <SETG BL-TAP-ANSWERED T>
 <COND (<EQUAL? ,HERE ,BL-WAITERS-LEDGE>
        <SETG BL-TAP-HEARD T>
        <TELL CR "Die Schale fängt einen tiefen Ton von der anderen Seite auf. Gleich dahinter ist ein Lachen: das Lachen eines Kindes, absichtlich abgebrochen. Auch dort drüben versucht jemand leise zu sein." CR> <RTRUE>)
       (<EQUAL? ,HERE ,BL-REED-MOUTH ,BL-KNOCKING-ARCH>
        <SETG BL-TAP-HEARD T>
        <TELL CR "Eine tiefe Antwort kommt durch die Halme, gefolgt vom Anfang eines Lachens." CR> <RTRUE>)>
 <RFALSE>>

<SYNTAX SPLIT OBJECT = V-SPLIT-BREAD>
<SYNTAX BREAK OBJECT = V-SPLIT-BREAD>
<SYNONYM BREAK BRICH TEILE>
<SYNTAX PASS OBJECT (HELD HAVE) WITH OBJECT = V-PASS-THROUGH>

<ROUTINE V-PASS-THROUGH ()
 <COND (<EQUAL? ,PRSI ,BL-SILL-WICKET>
        <PERFORM ,V?PUT-ON ,PRSO ,PRSI> <RTRUE>)
       (T <TELL "Dort gibt es keine Stelle, um etwas hindurchzureichen." CR>)>>

<ROUTINE V-SPLIT-BREAD ()
 <TELL "Du könntest es versuchen, würdest dir aber nur die Hände wehtun." CR>>

<ROUTINE BL-MOTHER-F ()
 <COND (<EQUAL? ,PRSI ,BL-MOTHER>
        <COND (<VERB? GIVE>
               <TELL "Sie zeigt dir ihre weißen Handflächen. „Lass es einen Moment dort. Ich bin mit dem Aufräumen noch nicht fertig.“" CR>)
              (T <RFALSE>)>)
       (<VERB? HELLO TELL EXAMINE>
        <TELL "„Ich wünschte, ich hätte es größer gebacken“, sagt sie und schiebt das Mehl zu einer dünnen Linie. „Ihr beide könnt es teilen. Behalte die Kruste für dich. Sag Oma nicht, dass ich das gesagt habe. Sie behauptet sonst wieder, sie könne noch eine Walnuss beißen.“" CR>)>>

<ROUTINE BL-SUPPER-LOAF-F ()
 <COND (<VERB? DESTROY SPLIT-BREAD>
        <COND (<NOT <HELD? ,BL-SUPPER-LOAF>> <TELL "Heb zuerst das Brot auf; mit beiden Händen lässt es sich leichter brechen." CR>)
              (T
               <REMOVE ,BL-SUPPER-LOAF>
               <MOVE ,BL-BREAD-TOPIC ,LOCAL-GLOBALS>
               <MOVE ,BL-LOAF-HEEL ,WINNER>
               <MOVE ,BL-LOAF-HEART ,WINNER>
               <TELL "Die Kruste gibt mit einem Knacken wie trockene Kreide nach. Du fängst die weiche Mitte in einer Hand und behältst das knusprige Endstück in der anderen." CR>)>)
       (<VERB? EXAMINE SMELL>
        <TELL "Die Enden sind dunkel und knusprig, aber ein kleiner Riss oben lässt warmen Dampf aus der Mitte." CR>)
       (<VERB? EAT>
        <TELL "Du könntest es in sechs Bissen aufessen. Der Gedanke, alle sechs zählen zu müssen, lässt dich den ersten aufschieben." CR>)>>

<ROUTINE BL-GRAN-VIEW-F (R)
 <COND (<NOT <EQUAL? .R ,M-LOOK>> <RFALSE>)
       (<EQUAL? ,HERE ,BL-PANTRY-WINDOW>
        <TELL "Die Fensterbank ist von Generationen von Ellbogen glatt gerieben. Durch eine kleine offene Klappe kannst du ">
        <COND (<IN? ,BL-LOAF-HEART ,BL-GRAN>
               <TELL "einen Spatz sehen, der die Nähte von Omas Stiefel nach Krümeln absucht.">)
              (T <TELL "Omas grauen Haarschopf sehen; sie dreht einen Schnürsenkel um ein Loch in ihrer Socke.">)>
        <TELL " Die Mehlschwelle liegt im Osten." CR>)
       (T
        <COND (<IN? ,BL-LOAF-HEART ,BL-GRAN>
               <TELL "Oma hat beide Stiefel an. Mit dem Kinn auf die Hand gestützt sieht sie zu, wie ein Spatz die Nähte nach Krümeln absucht.">)
              (T <TELL "Oma sitzt mit einem ausgezogenen Stiefel da und steckt eine Zehe zurück in ihre Socke.">)>
        <TELL " Du kannst zur Mehlschwelle hinaufsteigen oder nach Süden eine Rampe hinuntergehen." CR>)>>

<ROUTINE BL-BAKE-SHARE ()
 <COND (<EQUAL? ,HERE ,BL-PANTRY-WINDOW>
        <TELL "Du legst die warme Mitte auf die Fensterbank und schiebst sie so weit, dass Omas Finger sie finden." CR>)>
 <MOVE ,BL-LOAF-HEART ,BL-GRAN>
 <FCLEAR ,BL-SUPPER-SPARROW ,INVISIBLE>
 <FCLEAR ,BL-SUPPER-CRUMBS ,INVISIBLE>
 <TELL "Oma hört auf, an ihrer Socke zu ziehen. „Das Stück genügt.“ Sie isst es in kleinen Zupfen und lässt den letzten für einen Spatz, der ihren Fuß beobachtet hat." CR>>

<ROUTINE BL-GRAN-F ()
 <COND (<EQUAL? ,PRSI ,BL-GRAN>
        <COND (<VERB? GIVE>
               <COND (<EQUAL? ,PRSO ,BL-LOAF-HEART> <BL-BAKE-SHARE>)
                     (<EQUAL? ,PRSO ,BL-SUPPER-LOAF>
                      <TELL "„Gib mir nicht das Ganze. Siehst du, wo es im Ofen aufgeplatzt ist? Brich es dort.“" CR>)
                     (<EQUAL? ,PRSO ,BL-LOAF-HEEL>
                      <TELL "Oma klopft auf ihr Zahnfleisch. „Morgen früh säße ich noch hier und versuchte, damit fertig zu werden.“" CR>)
                     (T <TELL "Oma hält den Stiefel hoch, den sie noch nicht anziehen konnte. „Beide Hände besetzt.“" CR>)>)
              (T <RFALSE>)>)
       (<AND <VERB? TELL> <EQUAL? ,PRSI ,BL-SUPPER-LOAF ,BL-BREAD-TOPIC ,BL-LOAF-HEEL ,BL-LOAF-HEART>>
        <COND (<IN? ,BL-LOAF-HEART ,BL-GRAN>
               <TELL "Oma zeigt auf die drei Krümel auf ihrem Knie. „Frag den mit den Federn. Zusammen haben wir es aufgegessen.“" CR>)
              (T <TELL "„Wenn es in der Mitte ein weiches Stück hat, genügt das“, sagt Oma. „Ich lasse nicht zu, dass du auf die gute Kruste verzichtest.“" CR>)>)
       (<VERB? HELLO TELL EXAMINE>
        <COND (<IN? ,BL-LOAF-HEART ,BL-GRAN>
               <TELL "„Ich habe dir wirklich etwas aufgehoben“, sagt sie. Auf ihrem Knie liegen drei Krümel und die schwache Spur von Spatzenfüßen." CR>)
              (T <TELL "„Kannst du ihr Brot da oben riechen?“, fragt sie. „Sag es mir nicht, wenn nicht. Ich möchte es lieber weiterriechen.“" CR>)>)>>

<ROUTINE BL-SILL-WICKET-F ()
 <COND (<EQUAL? ,PRSI ,BL-SILL-WICKET>
        <COND (<VERB? PUT PUT-ON>
               <COND (<EQUAL? ,PRSO ,BL-LOAF-HEART>
                      <BL-BAKE-SHARE>)
                     (<EQUAL? ,PRSO ,BL-SUPPER-LOAF>
                      <TELL "Das ganze Brot passt nicht durch die Klappe. Oma hebt einen Finger und zeigt auf den Riss in der Kruste." CR>)
                     (T <TELL "Oma blickt auf und zupft dann weiter am Knoten. Du behältst, was du hältst." CR>)>)
              (T <RFALSE>)>)
       (<VERB? EXAMINE LOOK-INSIDE LOOK-THROUGH>
        <TELL "Eine Öffnung gerade breit genug für eine Hand hält die Steinmauer zwischen der Kälte und dem Mehl." CR>)
       (<VERB? CLOSE>
        <TELL "Es ist keine Scheibe darin. Nur Wolle, die von Ärmeln glatt gerieben wurde." CR>)>>

<ROUTINE BL-LOAF-HEEL-F ()
 <COND (<VERB? EAT> <REMOVE ,BL-LOAF-HEEL>
        <TELL "Es knuspert so laut, dass du aufhörst zu kauen und horchst, ob es jemand bemerkt hat. Niemand hat es." CR>)
       (<VERB? EXAMINE SMELL> <TELL "Der schwarze Rand riecht nach einem Stück Toast, das du nicht hättest machen sollen." CR>)>>

<ROUTINE BL-LOAF-HEART-F ()
 <COND (<VERB? EAT>
        <TELL "Du lässt das weiche Stück ganz. Manche Dinge sind schöner, wenn jemand anderes sie haben kann." CR>)
       (<VERB? EXAMINE SMELL> <TELL "Dort, wo der Teig an sich selbst aufgegangen ist, liegt eine kleine Tasche warmer Luft." CR>)>>

<ROUTINE BL-SUPPER-SPARROW-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Er hält den Kopf schief, um in die Naht von Omas Stiefel zu sehen. Ein heller Krümel klebt an einer Seite seines Schnabels." CR>)
       (<VERB? LISTEN>
        <TELL "Seine Füße klicken auf der Stiefelschnalle und halten dann still. Er wartet, bis du dich nicht mehr bewegst." CR>)
       (<VERB? TAKE TOUCH>
        <TELL "Der Spatz hüpft zurück zur Stiefelspitze, gerade außer Reichweite deiner Finger." CR>)>>

<ROUTINE BL-SUPPER-CRUMBS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Krümel auf dem Knie von Omas Rock sind gerade groß genug, um Schatten zu werfen. Der Spatz behält alle drei im Auge." CR>)
       (<VERB? TAKE EAT>
        <TELL "Oma hält ihr Knie ganz still. Diese Krümel sind vergeben." CR>)>>
