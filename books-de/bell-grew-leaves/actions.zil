;"Showing a possession brings it into the conversation. Only GIVE offers it."
<SYNTAX TELL OBJECT (FIND ACTORBIT) (IN-ROOM) FROM OBJECT = V-TELL>
<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-SHOW>
<SYNTAX SHOW OBJECT (HAVE) AN OBJECT (FIND ACTORBIT) (IN-ROOM) = V-SHOW>
<ROUTINE V-SHOW ()
 <COND (<AND <EQUAL? ,PRSI ,BL-GRAN ,BL-MOTHER> <EQUAL? ,PRSO ,WICK ,BL-SUPPER-LOAF ,BL-LOAF-HEEL ,BL-LOAF-HEART>>
        <PERFORM ,V?TELL ,PRSI ,PRSO>)
       (<FSET? ,PRSI ,ACTORBIT> <TELL "Das weckt kein besonderes Interesse." CR>)
       (T <TELL "Wem möchtest du das zeigen?" CR>)>
 <RTRUE>>
<SYNTAX SHOW OBJECT (FIND ACTORBIT) (IN-ROOM) OBJECT (HAVE) = V-SHOW-TO>
<ROUTINE V-SHOW-TO () <PERFORM ,V?SHOW ,PRSI ,PRSO> <RTRUE>>

<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX TURN ON OBJECT = V-SET-SPOUT-ON>
<SYNTAX TURN TO OBJECT = V-SET-SPOUT-OFF>
<SYNTAX WEICHE EIN OBJECT = V-SOAK>
<SYNONYM WEICHE WEICH>
<SYNTAX WALK ACROSS OBJECT = V-CROSS>
<SYNTAX PULL OBJECT FROM OBJECT = V-TAKE PRE-TAKE>
;"Words a child reaches for: the tile shows the wick fitted and dipped."
<SYNTAX FIT OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX FIT OBJECT (HELD HAVE) ON OBJECT = V-PUT PRE-PUT>
<SYNTAX HANG OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX HANG OBJECT (HELD HAVE) ON OBJECT = V-PUT PRE-PUT>
<SYNTAX DIP OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX DIP OBJECT = V-SOAK>
<SYNTAX LOOK AN OBJECT (HELD CARRIED ON-GROUND IN-ROOM MANY) = V-EXAMINE>
<SYNTAX KNOCK AN OBJECT = V-KNOCK>
<SYNTAX BENUTZE OBJECT (HELD HAVE) WITH OBJECT = V-BL-USE>
<SYNTAX BENUTZE OBJECT (HELD HAVE) AN OBJECT = V-BL-USE>
<SYNONYM BENUTZE BENUTZ>

<ROUTINE V-BL-USE ()
 <COND (<EQUAL? ,PRSO ,WICK>
        <COND (<EQUAL? ,PRSI ,WATER ,TROUGH ,BELL>
               <PERFORM ,V?PUT ,WICK ,PRSI> <RTRUE>)>)>
 <TELL "Sag genauer, was du damit tun willst." CR>>

<ROUTINE BL-COURT-LEAVES-F ()
 <COND (<AND <VERB? EXAMINE> ,LEAF-GROWN> <PERFORM ,V?EXAMINE ,BELL> <RTRUE>)
       (<VERB? EXAMINE> <TELL "Die blassen Dachblätter fangen das Licht ein. Sie sitzen hoch über dem Hof." CR>)
       (<VERB? TAKE> <TELL "Die Blätter auf dem Dach sind außer Reichweite." CR>)>>

<ROUTINE BL-ASH-GATE-F ()
 <TELL "Das untere Tor liegt auf dem Weg ins Dorf. Der Duft nach Asche kommt aus der Backstube westlich des Hofs." CR>>

<ROUTINE BL-SPRING-PATH-F ()
 <COND (<VERB? WALK-TO> <GOTO ,SPRING> <RTRUE>)
       (<VERB? EXAMINE> <TELL "Der Quellweg führt vom Hof nach Norden hinauf." CR>)>>

<ROUTINE BL-OVEN-F ()
 <COND (<VERB? EXAMINE> <TELL "Warme Asche liegt im Ofen. Quer darüber ruht der eiserne Brotschieber." CR>)
       (<VERB? TAKE MOVE> <TELL "Der Ofen ist aus schwerem Stein gemauert." CR>)>>

<ROUTINE BL-RACK-APPROACH-F ()
 <TELL "Das Hülsengestell steht am Nordende des feuchten Lagerfußes." CR>>

<ROUTINE BL-RACK-F ()
 <COND (<VERB? EXAMINE> <TELL "Im Gestell stehen Bündel von Schilf. Dazwischen liegt eine braune Bindung neben einem geraden Halm." CR>)
       (<VERB? TAKE MOVE> <TELL "Das Gestell bleibt hier. Es hält die Schilfbündel aufrecht." CR>)>>

<ROUTINE BL-RACK-REED-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein schlanker gerader Halm steckt zwischen den Bündeln. Sein Ende liegt neben der braunen Bindung." CR>)
       (<VERB? TAKE MOVE> <TELL "Der Halm steckt fest im Bündel. Nur sein Ende gibt ein wenig nach." CR>)>>
<SYNONYM DIP SOAK DUNK>
<SYNTAX ATTACK OBJECT = V-ATTACK>
<SYNTAX HINT = V-BOOK-HINT>
<SYNTAX CALL TO OBJECT = V-CALL-ACROSS>
<SYNTAX YELL TO OBJECT = V-CALL-ACROSS>

<ROUTINE V-CALL-ACROSS ()
 <COND (<EQUAL? ,PRSO ,HOLLOW> <TELL "Du höhlst die Hände und rufst. Der Nebel gibt deine Stimme zurück, ein wenig kleiner. Die Nachbarn antworten nicht." CR>)
       (T <TELL "Deine Stimme trägt bis zum nächsten Stein, dann verliert sie sich im Nebel." CR>)>>
<SYNONYM HINT HINTS HELP TIPP HILFE HINWEIS>
<ROUTINE V-SOAK ()
 <COND (<NOT <EQUAL? ,PRSO ,WICK>> <TELL "Das muss nicht nass werden." CR>)
       (<NOT <HELD? ,WICK>> <TELL "Zuerst müsstest du den Docht in der Hand halten." CR>)
       (<EQUAL? ,HERE ,SPRING> <PERFORM ,V?PUT ,WICK ,TROUGH> <RTRUE>)
       (T <TELL "Hier gibt es kein Wasser. Der Quellweg ist der richtige Ort zum Einweichen." CR>)>>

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

<ROUTINE V-BOOK-HINT ()
 <COND (<NOT ,PATTERN-KNOWN>
        <SHOW-HINT 1
           "Die Wurzelglocke bleibt stumm. Im Schilflager haben die Erwachsenen eine bemalte Tafel aufgehängt."
           "Im Schilflager erfährst du, wie man sie versorgt."
           "Über dem Regal im Schilflager hängt eine bemalte Tafel."
           "Die drei Bilder auf der Tafel zeigen, was eine Holzglocke zum Antworten braucht.">)
       (<AND <NOT ,WET-WICK> <IN? ,WICK ,BELL>>
        <SHOW-HINT 2
           "Der Docht klingt an seinem Platz nicht richtig."
           "Wasser verändert, was Schilf vermag."
           "Das freie Ende ragt weit genug heraus, um es mit zwei Fingern zu fassen."
           "Das freie Ende des Dochts ragt noch aus der Wurzel. Ein trockener Docht leitet kein Wasser ins Holz.">)
       (<AND <NOT ,WET-WICK> <NOT <HELD? ,WICK>>>
        <SHOW-HINT 3
           "Das erste Bild auf der Tafel zeigt etwas, das du halten kannst."
           "Der Docht wartet ganz in der Nähe."
           "Die langen Halme sind zusammengebunden. Ein kurzer liegt für sich."
           "Auf dem Regal liegt ein Halm, der anders aussieht als das gebündelte Schilf.">)
       (<AND <NOT ,WET-WICK> <NOT ,FLOWING>>
        <SHOW-HINT 4
           "Der Docht braucht Wasser. Der Quellweg beginnt nördlich vom Glockenhof."
           "Am Quellweg gibt es einen Messingauslauf."
           "Am Auslauf ist nur der Hahn beweglich."
           "Der Messinghahn lässt sich drehen. Sein Rohr endet genau über der Schale.">)
       (<NOT ,WET-WICK>
        <SHOW-HINT 5
           "Der Docht ist trocken und das Wasser fließt."
           "Die Einweichschale fängt das Wasser auf."
           "Ein paar Tropfen an der Spitze lassen den Rest des Halms trocken."
           "Die Schale ist gerade lang genug für den ganzen Schilfdocht.">)
       (<NOT <FSET? ,SHUTTER ,OPENBIT>>
        <SHOW-HINT 6
           "Die Blätter brauchen einen Weg nach draußen."
           "Am Ladenabsatz gibt es einen Frostladen."
           "Am Rand des Ladens schimmert ein schmaler Streifen Tageslicht."
           "Hinter dem Frostladen führt der Luftzug direkt hinaus in die Senke.">)
       (<NOT <IN? ,WICK ,BELL>>
        <SHOW-HINT 7
           "Die Glocke ist leer."
           "Der Docht ist nass und bereit."
           "Ein Ende des nassen Halms ist kreisrund zugeschnitten."
           "Das kleine Loch in der Wurzel hat genau den Durchmesser des nassen Halms.">)
       (T
        <SHOW-HINT 8
           "Alles ist an seinem Platz."
           "Die Glocke ist bereit."
           "Zum letzten Bild fehlt nur noch der Klang."
           "Beim Läuten kann das Wasser aus dem Docht ins Holz steigen und das Blatt mit dem Wind fortfliegen.">)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T>
 <SETG HERE ,COURT> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "Drei Klopfzeichen im Nebel. Das Dorf jenseits der Senke wartet auf Antwort. Die Erwachsenen haben dir die Wurzelglocke anvertraut. Warum bleibt sie stumm?" CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE COURT-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Nebel perlt an der Hofmauer. Die alte Wurzelglocke hängt tief.">
        <COND (<IN? ,WICK ,BELL> <TELL " Ein Docht hängt an einer Wurzel.">)>
        <COND (,LEAF-GROWN <TELL " Ein blasses Blatt hält sich noch am Rand.">)>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL " Ein Luftzug bewegt die Wurzeln.">)>
        <TELL " Ein niedriger Durchgang führt im Osten ins Schilflager. Der Quellweg steigt nach Norden an; die Aschenbackstube liegt im Westen." CR>
        <TELL "Asche treibt vom unteren Tor herauf. Über dir fangen blasse Blätter auf dem Dach das Licht ein." CR>)>>
<ROUTINE STORE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Die Rohrbündel duften wie ein Feld im August. Über einem Regal hängt eine bemalte Signaltafel.">
        <TELL " Im Westen geht es zurück zum Hof." CR>
        <TELL "Unten liegt der Lagerfuß, oben die Übungsschiene und im Süden der Klopfbogen." CR>)>>
<ROUTINE SPRING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Neben einer Einweichschale ragt ein Drehauslauf aus dem moosigen Fels.">
        <COND (,FLOWING <TELL " Wasser zittert in der Schale.">)
              (T <TELL " Die Schale ist trocken. Der Hahn davor sitzt quer zum Rohr.">)>
        <TELL " Der Hof liegt im Süden, ein grünes Fliesenbrett im Westen; Steinstufen führen nach Osten zum Laden." CR>
        <TELL "Vom Weg hinauf zur Wärmhütte klingt Wasser herüber." CR>)>>
<ROUTINE LANDING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Wo der Absatz endet, beginnt der Nebel.">
        <COND (<FSET? ,SHUTTER ,OPENBIT>
               <TELL " Nebel zieht durch den offenen Frostladen.">)
              (T <TELL " Ein geschlossener Frostladen zeigt zur Senke.">)>
        <TELL " Steinstufen führen westwärts zum Quellweg hinunter." CR>)>>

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
        <TELL "Du schiebst den Schilfdocht in das Loch, und die Wurzel hält ihn fest. Ein Ende bleibt frei.">
        <COND (,WET-WICK <TELL " Am Rand der Wurzel zieht ein Tropfen aufwärts ins Holz.">)> <CRLF>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,BELL>>
        <TELL "Das Loch ist gerade so breit wie ein Schilfhalm. Du behältst es in der Hand." CR>)
       (<VERB? RING>
        <COND (<NOT <IN? ,WICK ,BELL>> <TELL "Tuk. Die Holzglocke gibt einen dumpfen Schlag von sich, der nicht einmal die Mauer erreicht. Eine blasse Wurzel krümmt sich wie ein trockener Finger. Festeres Läuten hilft nicht. Die Wurzeln sind bis ins Holz trocken." CR>)
              (<NOT ,WET-WICK> <TELL "Der trockene Schilfdocht klappert im Loch. Das Holz ist durstig, nicht locker, und ein trockener Docht hat ihm nichts zu geben." CR>)
              (<AND <NOT <FSET? ,SHUTTER ,OPENBIT>> ,LEAF-GROWN>
               <TELL "Das kleine Blatt hebt sich und fällt dann wieder an den Rand. Es braucht einen Luftzug bis zur Senke, kein weiteres Läuten." CR>)
              (<NOT <FSET? ,SHUTTER ,OPENBIT>>
               <SETG LEAF-GROWN T> <SCORE-UPD 10>
               <TELL "Wasser steigt durch den nassen Docht ins Holz, und mit leisem Rascheln entfaltet sich am Rand ein winziges blasses Blatt. Es neigt sich zur Senke, hält dann inne und sinkt herab. Etwas Eckiges hält den Nebel zurück, und das Blatt findet keinen Ausweg." CR>)
              (T <SCORE-UPD 10> <TELL "Die Glocke gibt keinen Laut von sich. ">
                 <COND (,LEAF-GROWN <TELL "Das hängende Blatt hebt sich in den Luftzug. Zwei weitere entfalten sich daneben.">)
                       (T <TELL "Wasser steigt durch den nassen Docht, und drei kleine Blätter entfalten sich am Rand.">)>
                 <TELL " Alle drei lösen sich und segeln durch den Laden. Das erste dreht seine weiße Seite nach oben, dann das zweite und das dritte. Du wartest, bis deine Finger kalt werden. Dann drehen sich weit draußen im Nebel drei weiße Blätter zur Antwort. Die ganze Zeit hat jemand mit dir in der Kälte gestanden." CR CR>
                 <COND (<IN? ,BL-LOAF-HEART ,BL-GRAN>
                        <TELL "Ein vierter Fleck kommt aus dem Nebel. Einen Augenblick lang hältst du ihn für ein weiteres Blatt. Dann landet der Spatz auf deinem Schuh." CR CR>)>
                 <COND (,BL-TAP-HEARD <TELL "Du denkst an das Lachen, das die Schale auffing, und daran, wie schnell es wieder verstummte. Du winkst, statt zu rufen." CR CR>)>
                 <TELL "ENDE – DREI BLÄTTER FÜR JA" CR>
                 <FINISH> <RTRUE>)>)
       (<AND <VERB? RUB> ,WET-WICK <IN? ,WICK ,BELL>>
        <TELL "Die Wurzel schwillt unter deinem Daumen an. Ein Tropfen läuft deinen Nagel hinauf. Für einen Tropfen ist das die falsche Richtung." CR>)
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
       (<AND <VERB? TAKE> <NOT <FSET? ,WICK ,TOUCHBIT>> <NOT <HELD? ,WICK>>>
        <COND (<EQUAL? <ITAKE> T> <TELL "Du nimmst den Schilfdocht. Der Halm ist innen hohl und an einem Ende so rund zugeschnitten wie das Loch in der Wurzelglocke." CR>)> <RTRUE>)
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
<ROUTINE V-SET-SPOUT-ON ()
 <COND (<NOT <EQUAL? ,PRSO ,SPOUT>> <TELL "Daran ist kein Wasserhahn." CR>)
       (,FLOWING <TELL "Das Wasser läuft bereits in die Schale." CR>)
       (T <PERFORM ,V?SPIN ,SPOUT> <RTRUE>)>>
<ROUTINE V-SET-SPOUT-OFF ()
 <COND (<NOT <EQUAL? ,PRSO ,SPOUT>> <TELL "Daran ist kein Wasserhahn." CR>)
       (<NOT ,FLOWING> <TELL "Die Schale ist bereits trocken." CR>)
       (T <PERFORM ,V?SPIN ,SPOUT> <RTRUE>)>>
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
              (T <TELL "Die Schale ist trocken. Der Hahn davor sitzt quer zum Rohr. Es gibt nichts darin zu trinken." CR>)>)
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
 <COND (<VERB? SHOW> <TELL "Im Nebel verschwindet sogar das Dach gegenüber. Die Nachbarn hören die Schilfrohre, aber was du hochhältst, können sie nicht sehen." CR>)
       (<VERB? TELL HELLO> <TELL "Der Nebel schluckt deine Worte. Von drüben kommen drei leise Schläge, so klar wie der Klang der Wurzelglocke." CR>)
       (<VERB? EXAMINE>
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

<ROUTINE BL-IRON-PEEL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-IRON-PEEL> <TELL "Ohne den Ziegel ist die Öffnung groß genug, um so viel Nebel hereinzulassen, dass die Flamme erlischt." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-IRON-PEEL>
        <TELL "Das Ende hebt sich; ein matter orangefarbener Streifen kehrt in den Ziegel zurück." CR> <RTRUE>)>>

<GLOBAL BL-GREEN-TILE-DONE <>>
<GLOBAL BL-FOLDED-TEST-LEAF-DONE <>>
<GLOBAL BL-KNIT-LANDING-NET-DONE <>>
<GLOBAL BL-NET-SCORED <>>
<GLOBAL BL-LEAF-CAUGHT <>>

<ROUTINE BL-GREEN-TILE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-GREEN-TILE> <TELL "Die Blattseiten sind mit Hell für Antwort und Grün für Warten markiert. Halte jede Kante in denselben Wind, bevor du ein Blatt in die eine oder andere Richtung bewegst." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-GREEN-TILE>
        <COND (,BL-GREEN-TILE-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-GREEN-TILE-DONE T> <SCORE-UPD 2>)>
        <TELL "Das alte Zeichen bedeutet: Antworte mit der weißen Unterseite zur Senke. So unterscheidet man es von einem Blatt, das von selbst fiel." CR> <RTRUE>)>>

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
        <SETG BL-KNIT-LANDING-NET-DONE T>
        <COND (,BL-NET-SCORED
               <TELL "Der weiße Faden spannt sich wieder. Diesmal finden deine Finger den richtigen Knoten von selbst." CR>
               <RTRUE>)>
        <SETG BL-NET-SCORED T> <SCORE-UPD 2>
        <TELL "Das Probeblatt schwebt flach auf den Faden. Eine echte Antwort ließe sich leicht festhalten, ohne sie zu zerreißen." CR> <RTRUE>)>>

<GLOBAL BL-BROWN-BINDING-DONE <>>

<ROUTINE BL-BOOT-SCRAPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BOOT-SCRAPER> <TELL "Die oberen Zähne bleiben sauber. Seit die Schösslinge nicht mehr zu tief eindringen, spült kein Schlamm über diese Stufe." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-BOOT-SCRAPER>
        <TELL "Dein Finger nimmt einen dünnen Streifen durchsichtigen Grüns mit." CR> <RTRUE>)>>

<ROUTINE BL-BROWN-BINDING-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BROWN-BINDING> <TELL "Eine weiche Hülse aus braunem Stoff, locker genug, um sie über einen nassen Halm zu schieben, ohne ihn einzuklemmen." CR> <RTRUE>)
       (<VERB? TAKE> <TELL "Die braune Bindung hängt mit einem Ende am Gestell. Du kannst sie verschieben, aber nicht mitnehmen." CR>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-BROWN-BINDING>
        <COND (,BL-BROWN-BINDING-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG BL-BROWN-BINDING-DONE T> <SCORE-UPD 2>)>
        <TELL "Du ziehst die Hülse über das angehobene Ende. Der Halm biegt sich und richtet sich ohne Knacken wieder auf." CR> <RTRUE>)>>

<ROUTINE BL-SMALL-THERMOMETER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SMALL-THERMOMETER> <TELL "Blau unter dem Stein bedeutet Frost. Rot im Wasser ist flaches Sonnenlicht, nicht genug Wärme, um einen Knoten im Rohr zu lösen." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-SMALL-THERMOMETER>
        <TELL "Der kleine rote Faden endet genau an der Trennlinie." CR> <RTRUE>)>>

<ROUTINE BL-ROUNDS-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,BL-ASH-BAKEHOUSE>
        <CHOICE "bl.1.2.inspect" "Brotschieber ansehen" "untersuche brotschieber" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.2.action" "Brotschieber anheben" "hebe brotschieber" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.2.west" "Zur Knetstube gehen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-GREEN-TILE-SHELF>
        <CHOICE "bl.2.2.inspect" "Fliese ansehen" "untersuche fliese" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.2.action" "Fliese lesen" "lies fliese" ,CHOICE-EXPERIMENT 86>)
       (<EQUAL? ,HERE ,BL-PRACTICE-LEAF-RAIL>
        <CHOICE "bl.2.6.inspect" "Probeblatt ansehen" "untersuche probeblatt" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.6.action" "Probeblatt drehen" "drehe probeblatt" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.6.east" "Zum Windschlitz gehen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-LEAF-CATCHER>
        <CHOICE "bl.2.9.inspect" "Fangnetz ansehen" "untersuche fangnetz" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.9.action" "Fangnetz anheben" "hebe fangnetz" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.9.down" "Zur Strickerstufe gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DAMP-STORE-FOOT>
        <CHOICE "bl.3.1.inspect" "Stiefelkratzer ansehen" "untersuche stiefelkratzer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.1.action" "Stiefelkratzer berühren" "berühre stiefelkratzer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.1.north" "Zum Hülsengestell gehen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.1.up" "Zum Schilflager gehen" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SLEEVE-RACK>
        <CHOICE "bl.3.6.inspect" "Bindung ansehen" "untersuche bindung" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.6.action" "Bindung ziehen" "zieh bindung" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.6.south" "Zum feuchten Lagerfuß gehen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WARMING-HUT>
        <CHOICE "bl.5.1.inspect" "Thermometer ansehen" "untersuche thermometer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.1.action" "Thermometer lesen" "lies thermometer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.1.down" "Zum Quellweg gehen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,STORE>
        <CHOICE "bl.anchor.bl-damp-store-foot" "Feuchten Lagerfuß erkunden" "unten" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,SPRING>
        <CHOICE "bl.anchor.bl-warming-hut" "Wärmhütte erkunden" "oben" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)>>

;"Book state."

<GLOBAL FLOWING <>>
<GLOBAL WET-WICK <>>
<GLOBAL PATTERN-KNOWN <>>
<GLOBAL SPOUT-SEEN <>>
<GLOBAL LEAF-GROWN <>>

;"Reader choices."

<ROUTINE C-MOVE (ID LABEL CMD)
 <CHOICE .ID .LABEL .CMD ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">>
<ROUTINE SUGGEST-ACTIONS ()
 <BL-ROUNDS-CHOICES>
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
        <COND (<NOT ,BL-LEAF-CAUGHT> <SETG BL-LEAF-CAUGHT T> <SCORE-UPD 10>)>
        <COND (<EQUAL? ,HERE ,BL-LEAF-CATCHER>
               <TELL CR "Plopp. Das rotbraune Blatt zuckt einmal und bleibt still auf dem weißen Faden liegen." CR> <RTRUE>)
              (<EQUAL? ,HERE ,BL-KNITTER-STEP>
               <TELL CR "Die weiße Schnur zuckt. Etwas Leichtes ist oben im Netz gelandet." CR> <RTRUE>)>)
       (T
        <MOVE ,BL-RUSSET-LEAF ,BL-KNITTER-STEP>
        <COND (<EQUAL? ,HERE ,BL-KNITTER-STEP>
               <TELL CR "Das rotbraune Blatt landet zwischen den Schnüren zu deinen Füßen. Du kannst es aufheben und es noch einmal versuchen." CR> <RTRUE>)>)>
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
              (T <TELL "Ein Zug bewegt die Schlaufen kaum. Die Leine ist festgebunden, um aufzufangen, was dem Netz entgeht." CR>)>
        <RTRUE>)>>

;"The tapping walk: sound is an answer in its own right, not another ending gate."

<GLOBAL BL-TAP-PENDING <>>
<GLOBAL BL-TAP-ANSWERED <>>
<GLOBAL BL-TAP-HEARD <>>

<ROUTINE BL-DRY-CUBBY-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BL-FELT-TONGUE ,HERE> <TELL "Unter dem niedrigen Dach hängt eine genähte Filzzunge an einem Pflock.">)
              (T <TELL "Ein trockener Streifen im Holz zeigt, wo der Filz hing.">)>
        <TELL " Im Norden liegt der Klopfbogen, im Westen die Wärmhütte." CR>)>>

<ROUTINE BL-FELT-TONGUE-F ()
 <COND (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,BL-DRY-CUBBY> <FSET ,BL-FELT-TONGUE ,NDESCBIT>)
              (T <FCLEAR ,BL-FELT-TONGUE ,NDESCBIT>)>
        <RFALSE>)
       (<VERB? EXAMINE RUB>
        <TELL "Der Filz wird am genähten Ende dünner. Ein wenig Birnbaumstaub hängt in der Naht, als hätte jemand ihn aus einer Holzfassung genommen und zum Trocknen aufgehängt." CR> <RTRUE>)
       (<VERB? SMELL>
        <TELL "Es riecht wie ein Mantel in dem Augenblick, in dem du ihn aus der Kälte hereinbringst." CR> <RTRUE>)>>

<ROUTINE BL-TAP-BLOCK-F ()
 <COND (<AND <EQUAL? ,PRSI ,BL-TAP-BLOCK> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,BL-FELT-TONGUE>
               <MOVE ,BL-FELT-TONGUE ,BL-TAP-BLOCK>
               <TELL "Das genähte Ende passt unter die Kante. Die tiefe Lücke wird dunkel; die kleinen Schilflöcher zeigen noch immer hinaus über die Senke." CR>)
              (T <TELL "Das würde die tiefe Lücke nicht ruhig halten, ohne die dünnen Schilllöcher zu verschließen. Du behältst es in der Hand." CR>)>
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
                 <TELL "Du klopfst einmal auf den Block. Durch die dünnen Löcher geben die Halme es als drei kleine Ticks weiter. Hinter dir klappert das Schläferfenster nicht." CR>)>
        <RTRUE>)>>

<ROUTINE I-BL-QUIET-TAPPING ()
 <COND (<NOT ,BL-TAP-PENDING> <RFALSE>)>
 <SETG BL-TAP-PENDING <>>
 <SETG BL-TAP-ANSWERED T>
 <COND (<EQUAL? ,HERE ,BL-KNOCKING-ARCH>
        <COND (<NOT ,BL-TAP-HEARD> <SETG BL-TAP-HEARD T> <SCORE-UPD 10>)>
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
       (<AND <VERB? TELL> <EQUAL? ,PRSI ,WICK ,BELL>>
        <TELL "„Deine Oma kennt den Klang der Glocke seit ihrer Kindheit. Am Speisekammerfenster kannst du ihr den Docht zeigen.“" CR>)
       (<AND <VERB? TELL> <EQUAL? ,PRSI ,BL-GRAN>>
        <TELL "„Die Kruste schafft sie kaum noch. Sieh mal, wo das Brot aufgesprungen ist.“" CR>)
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
        <TELL " Die Mehlschwelle liegt im Osten." CR>)>>

<ROUTINE BL-BAKE-SHARE ()
 <COND (<EQUAL? ,HERE ,BL-PANTRY-WINDOW>
        <TELL "Du legst die warme Mitte auf die Fensterbank und schiebst sie so weit, dass Omas Finger sie finden." CR>)>
 <COND (<NOT <FSET? ,BL-LOAF-HEART ,INVISIBLE>> <SCORE-UPD 10>)>
 <MOVE ,BL-LOAF-HEART ,BL-GRAN>
 <FSET ,BL-LOAF-HEART ,INVISIBLE>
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
       (<AND <VERB? TELL> <EQUAL? ,PRSI ,WICK ,BELL>>
        <COND (,WET-WICK <TELL "„Jetzt ist das Schilf dunkel bis zur Spitze. Genau die passt ins Loch der Wurzel.“" CR>)
              (T <TELL "„Ein trockener Halm ist nur ein Strohhalm. Wenn er aus der Rinne trinkt, wird er bis zur Spitze dunkel.“" CR>)>)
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
