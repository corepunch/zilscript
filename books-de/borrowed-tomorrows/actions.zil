<SYNTAX UNFOLD OBJECT = V-UNFOLD>
<SYNTAX UNFOLD OUT OBJECT = V-UNFOLD>
<SYNONYM UNFOLD SPREAD FLATTEN ENTFALTE ENTFALTEN>
<SYNTAX FOLD OBJECT = V-FOLD>
<SYNONYM FOLD FALTE>
<SYNTAX UNCLIP OBJECT = V-UNCLIP>
<SYNTAX CLIP OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX CLIP OBJECT (HELD HAVE) TO OBJECT = V-PUT PRE-PUT>
<SYNTAX ATTACK OBJECT = V-ATTACK>
<SYNTAX HINT = V-BOOK-HINT>
<SYNONYM HINT HINTS HELP HILFE TIPP>
<ROUTINE V-UNFOLD ()
 <COND (<NOT <EQUAL? ,PRSO ,LEAF>> <TELL "Das lässt sich nicht entfalten." CR>)
       (,WIDE-LOAN <TELL "Das Blatt ist schon so weit ausgebreitet wie deine Arme." CR>)
       (<NOT <HELD? ,LEAF>> <TELL "Dazu müsstest du das Blatt erst in der Hand halten." CR>)
       (<EQUAL? ,HERE ,FOLDING> <PERFORM ,V?PUT-ON ,LEAF ,BOARD> <RTRUE>)
       (T <TELL "Du ziehst an den Falten. Sie sind alt und steif und springen zu, sobald du loslässt. Du brauchst eine feste, ebene Fläche, um sie glatt zu streichen." CR>)>>

<ROUTINE V-FOLD ()
 <COND (<NOT <EQUAL? ,PRSO ,LEAF>> <TELL "Das lässt sich nicht falten." CR>)
       (,WIDE-LOAN <TELL "Klein zusammengefaltet hätte es wieder nur Platz für einen Namen. Du lässt es offen." CR>)
       (T <TELL "Kleiner lässt es sich nicht zusammenfalten." CR>)>>

<ROUTINE V-UNCLIP ()
 <COND (<AND <EQUAL? ,HERE ,TERRACE> <IN? ,LEAF ,FRAME> <EQUAL? ,PRSO ,LEAF ,FRAME>>
        <PERFORM ,V?TAKE ,LEAF> <RTRUE>)
       (T <TELL "Dort ist nichts eingeklemmt, was du herausnehmen könntest." CR>)>>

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
 <COND (<NOT <EQUAL? ,HERE ,LENDING ,FOLDING ,BASIN ,TERRACE>>
        <BT-ANNEX-HINT>)
       (<AND <IN? ,LEAF ,CASE> <NOT <FSET? ,CASE ,OPENBIT>>>
        <SHOW-HINT 1
           "In der Ausleihhalle liegt etwas für den Markt bereit."
           "Der Ausleihschrank hat ein kleines Türchen."
           "Öffne den Schrank. Darin liegt das Blatt für morgen."
           "ÖFFNE SCHRANK.">)
       (<IN? ,LEAF ,CASE>
        <SHOW-HINT 2
           "Das Blatt liegt schon bereit."
           "Im offenen Schrank kannst du es sehen."
           "Nimm das Morgenblatt mit in die Bibliothek."
           "NIMM MORGENBLATT.">)
       (<IN? ,LEAF ,FRAME>
        <SHOW-HINT 8
           "Das Blatt ist für den ganzen Markt aufgespannt."
           "Die Leseterrasse zeigt zum Marktplatz."
           "Lies das Blatt vom Leserahmen aus vor."
           "LIES RAHMEN.">)
       (<AND <NOT ,WIDE-LOAN> <NOT ,RECEIPT-READ>>
        <SHOW-HINT 3
           "Das Morgenblatt ist alt und steif."
           "Beim trockenen Becken findest du einen Hinweis darauf, was mit dem Blatt passiert ist."
           "Lies den Leihschein, um herauszufinden, was schiefging."
           "LIES LEIHSCHEIN im Becken.">)
       (<NOT <HELD? ,LEAF>>
        <SHOW-HINT 4
           "Du hast das Blatt irgendwo abgelegt."
           "Geh den Weg zurück, den du durch die Bibliothek gegangen bist."
           "Such das Morgenblatt und nimm es wieder mit."
           "NIMM MORGENBLATT.">)
       (<AND <NOT ,WIDE-LOAN> <NOT ,BOARD-READ>>
        <SHOW-HINT 5
           "Die Falten wollen sich nicht öffnen lassen."
           "Im Faltzimmer gibt es eine Unterlage für Papier."
           "Lies, was auf dem Faltbrett steht."
           "LIES FALTBRETT im Faltzimmer.">)
       (<NOT ,WIDE-LOAN>
        <SHOW-HINT 6
           "Das Papier braucht eine feste, ebene Fläche."
           "Dafür ist das Faltbrett gedacht."
           "Lege das Morgenblatt darauf, um die Falten zu öffnen."
           "LEGE MORGENBLATT AUF FALTBRETT.">)
       (T
        <SHOW-HINT 7
           "Das Blatt ist schon weit aufgefaltet."
           "Die Leseterrasse liegt über dem Markt."
           "Trage das breite Blatt zur Terrasse und spann es dort in den Leserahmen."
           "STECKE MORGENBLATT IN RAHMEN auf der Leseterrasse.">)>>

<ROUTINE GO ()
 <VOC-EXACT "Fensterscheibe" "SCHEIBE">
 <VOC-EXACT "Fensterschlitz" "SCHLITZ">
 <VOC-EXACT "Fensterrollo" "ROLLO">
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T>
 <SETG HERE ,LENDING> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "„Bis morgen“, sagte die Bäckerin, als sie heute früh den ersten Stuhl auf den Markt stellte. Du hast versprochen, das Morgen aus der Bibliothek zu holen, für alle. Damals war der Ofen noch warm und das Versprechen leicht. Jetzt rufst du nach der Bibliothekarin. Nicht einmal ein Echo antwortet." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE LENDING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Der Ausleihschrank steht vor dem großen Fenster. ">
        <COND (,ON-LOAN <TELL "Nur das Sonnenlicht von heute fällt noch auf die Dielen.">)
              (T <TELL "Neben dem heutigen Sonnenlicht liegt ein schmaler goldener Streifen. Das muss das Licht von morgen sein.">)>
        <TELL " Im Osten führt ein Bogen ins Faltzimmer, im Norden liegt das trockene Becken, und im Westen die Zeugenvorhalle. Nach unten geht es über die Mehltreppe." CR>)>>
<ROUTINE FOLDING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Das hölzerne Faltbrett füllt fast das ganze Faltzimmer. Der Bogen im Westen führt zurück zur Ausleihhalle. Im Norden geht eine Treppe zur Leseterrasse hinauf. Im Osten liegt das Obergeschoss, im Süden liegen die Papierstufen." CR>)>>
<ROUTINE BASIN-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Eine Steinrinne läuft durch eine Öffnung in der Wand hinunter zum Markt.">
        <COND (,ON-LOAN <TELL " Das Wasser hat sich aus der Rinne zurückgezogen.">)
              (T <TELL " Wasser plätschert hindurch.">)>
        <TELL " Ein alter Leihschein klebt an der Wand. Die Ausleihhalle liegt im Süden, die Leseterrasse im Osten. Im Norden steigt die Wassertreppe an." CR>)>>
<ROUTINE TERRACE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Ein Leserahmen aus Messing steht an der Brüstung und zeigt zum Markt.">
        <COND (<IN? ,LEAF ,FRAME> <TELL " Die Ecken des eingespannten Morgenblatts heben sich im Wind.">)
              (,ON-LOAN <TELL " Unten auf dem Markt werden die Schatten nicht mehr länger.">)
              (T <TELL " Unten auf dem Markt werden die Schatten länger.">)>
        <TELL " Im Süden geht es die Treppe hinunter ins Faltzimmer. Das Becken liegt im Westen und die Mondkehre im Osten." CR>)>>

<ROUTINE CASE-F ()
 <COND
       (<VERB? CLOSE>
        <COND (<FSET? ,CASE ,OPENBIT> <FCLEAR ,CASE ,OPENBIT>
               <TELL "Das Türchen schnappt mit einem Klicken zu, als würde ein Buch zuschlagen." CR>)
              (T <TELL "Das Türchen ist schon zu. Das Holz passt so genau, dass die Fuge kaum zu sehen ist." CR>)>)
       (<VERB? RUB>
        <TELL "Unter deinem Finger fühlt sich das Holz halbmondförmig glatt an. Viele Daumen haben hier geruht, ehe jemand die Tür aufzog." CR>)
       (<AND <VERB? OPEN SEARCH LOOK-INSIDE> <NOT <FSET? ,CASE ,OPENBIT>>>
        <FSET ,CASE ,OPENBIT>
        <COND (<IN? ,LEAF ,CASE> <TELL "Du öffnest das Türchen. Auf dem Regalbrett liegt ein einzelnes Morgenblatt." CR>)
              (T <TELL "Du öffnest den leeren Schrank." CR>)>)
       (<VERB? EXAMINE SEARCH>
        <COND (<FSET? ,CASE ,OPENBIT>
               <COND (<IN? ,LEAF ,CASE> <TELL "Im offenen Schrank liegt ein Morgenblatt. Es wäre Platz für viele Blätter, aber diesmal ist es nur eins." CR>)
                     (T <TELL "Im offenen Schrank ist nur ein helles Rechteck zu sehen. Dort hat ein Blatt Papier gelegen." CR>)>)
              (T <TELL "Der Schrank besteht aus dunklem Holz und hat ein kleines geschlossenes Türchen. Auf dem Messingschild steht: PRO PERSON EIN TAG." CR>)>)
       (<AND <VERB? PUT> <EQUAL? ,PRSI ,CASE> <EQUAL? ,PRSO ,LEAF>>
        <COND (<NOT <FSET? ,CASE ,OPENBIT>> <TELL "Öffne zuerst den Schrank." CR>)
              (T <MOVE ,LEAF ,CASE> <SETG ON-LOAN <>> <SETG WIDE-LOAN <>>
                 <TELL "Du gibst das Blatt zurück. Der Schrank faltet es wieder zu seinem kleinen Quadrat. Der zweite Sonnenstreifen kehrt auf die Dielen zurück." CR>)>)
       (<VERB? READ>
        <TELL "Auf dem Messingschild steht: PRO PERSON EIN TAG. Darunter hat jemand viel kleiner eingeritzt: für einen Menschen? Oder fürs ganze Dorf?" CR>)
       (<VERB? KNOCK>
        <COND (<AND <IN? ,LEAF ,CASE> <NOT <FSET? ,CASE ,OPENBIT>>>
               <TELL "Tock, tock. Auf dem Regalbrett bewegt sich etwas Leichtes. Es klingt, als legte sich ein Blatt Papier zurecht." CR>)
              (T <TELL "Tock, tock. Der Schrank klingt hohl." CR>)>)
       (<VERB? LISTEN>
        <COND (<IN? ,LEAF ,CASE> <TELL "Mit dem Ohr am Holz hörst du ein leises Rascheln. Fast wie jemand, der sich im Schlaf umdreht." CR>)
              (T <TELL "Nichts. Der leere Schrank ist so still wie ein geschlossenes Buch." CR>)>)
       (<VERB? SMELL>
        <TELL "Zedernholz und altes Papier. So riecht eine Schublade, die seit Jahren niemand geöffnet hat." CR>)
       (<VERB? ATTACK KICK>
        <TELL "Du lässt den Schrank in Ruhe. Er hat lange auf den letzten Rest von morgen aufgepasst." CR>)
       (<AND <VERB? MOVE PUSH TAKE> <EQUAL? ,PRSO ,CASE>>
        <TELL "Du stemmst dich mit deinem ganzen Gewicht gegen den Schrank. Er bewegt sich keinen Millimeter. Offenbar hat ihn jemand absichtlich ans Fenster geschoben." CR>)
       (<VERB? LOOK-BEHIND>
        <TELL "Du spähst in den Spalt. Ein Bleistiftstrich auf der Fensterbank zeigt, wo der Schrank stehen muss, um das Licht von morgen einzufangen." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Nur Staub und vier lange Kratzer im Boden. Die Füße des Schranks wurden bis zum Fenster geschoben." CR>)>>
<ROUTINE STRIPES-F ()
 <COND (<VERB? EXAMINE>
        <COND (,ON-LOAN <TELL "Das gewöhnliche gelbe Sonnenlicht von heute liegt auf dem Boden. Daneben, wo der schmale goldene Streifen lag, sehen die Dielen grau und kalt aus." CR>)
              (T <TELL "Ein breiter gelber Streifen ist das Sonnenlicht von heute. Aus demselben Fenster fällt gleich daneben ein schmaler Streifen aus dunklerem Gold. Da ist morgen ein bisschen zu früh aufgegangen." CR>)>)
       (<VERB? RUB>
        <COND (,ON-LOAN <TELL "Du legst die Hand dorthin, wo der zweite Lichtstreifen war. Der Boden ist kalt wie ein Stuhl, auf dem noch niemand saß." CR>)
              (T <TELL "Du hältst die Hand in den goldenen Streifen. Er wärmt mehr als das heutige Licht, wie ein Versprechen, das jemand wirklich halten will." CR>)>)
       (<VERB? TAKE>
        <TELL "Du versuchst, Sonnenlicht mit beiden Händen zu schöpfen. Es liegt einfach weiter auf deinen Handflächen. Licht lässt sich nicht in Stücke teilen." CR>)
       (<VERB? LOOK-INSIDE OPEN CLOSE>
        <TELL "Das große Fenster lässt sich nicht öffnen. Dahinter siehst du die Dächer des Dorfs. Auch sie scheinen zu warten." CR>)>>
<ROUTINE BOARD-F ()
 <COND
       (<AND <VERB? PUT-UNDER> <EQUAL? ,PRSI ,BOARD> <EQUAL? ,PRSO ,LEAF>>
        <TELL "Unter dem Brett wäre wenig Platz für einen Tag, der ausgebreitet werden soll. Du behältst das Blatt in der Hand." CR>)
       (<VERB? CLIMB-ON>
        <TELL "Das Brett wäre groß genug für ein Schläfchen, aber es ist für Leser gedacht. Die Schuhe bleiben auf dem Boden." CR>)
       (<VERB? EXAMINE READ>
        <COND (<NOT ,BOARD-READ> <SCORE-UPD 3>)>
        <SETG BOARD-READ T>
        <TELL "Die Kanten glänzen von all den Ellbogen, die hier gelegen haben. Im Holz steht: LEGE EIN BLATT MIT DER GOLDSEITE NACH OBEN AUF DAS BRETT. WENN DU DEINEN TAG TEILEN WILLST, ÖFFNE DIE ALTEN FALTEN. Verboten hat es niemand.">
        <COND (<HELD? ,LEAF> <TELL " Du hältst das Morgenblatt in der Hand.">)>
        <CRLF>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,BOARD> <EQUAL? ,PRSO ,LEAF>>
        <COND (,WIDE-LOAN <TELL "Du hast schon alle Falten geöffnet." CR>)
              (T <COND (<NOT ,BT-WIDE-SCORED> <SETG BT-WIDE-SCORED T> <SCORE-UPD 5>)> <SETG WIDE-LOAN T>
                 <TELL "Du legst das Morgenblatt mit der goldenen Seite nach oben aufs Brett und streichst die alten Falten mit der Hand glatt. Eine nach der anderen gibt nach, bis das kleine Quadrat so weit offen ist wie deine ausgebreiteten Arme. Dein Name steht noch in seiner Ecke, mit viel Platz daneben. Vorsichtig hebst du das Blatt wieder an." CR>)>)
       (<VERB? RUB>
        <TELL "Die Kanten sind von tausend Händen glatt gerieben. Die Mitte fühlt sich noch rau und neu an. Gefaltet hat man hier schon viele Dinge. Auseinandergefaltet wohl nur wenige." CR>)
       (<VERB? KNOCK>
        <TELL "Tonk. Gutes, festes Holz. Darauf würde ein ganzer Himmel aus Papier Platz finden." CR>)
       (<VERB? SMELL>
        <TELL "Bienenwachs und Sägemehl." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Das Brett steht auf vier kräftigen Beinen. Darunter liegt nur noch ein wenig Sägemehl." CR>)
       (<VERB? TAKE MOVE>
        <TELL "Das Brett ist so lang wie ein Bett und am Boden festgeschraubt. Es soll hier bleiben, wo alle es benutzen können." CR>)>>
<ROUTINE RECEIPT-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (<NOT ,RECEIPT-READ> <SCORE-UPD 3>)>
        <SETG RECEIPT-READ T>
        <TELL "In sorgfältigen Buchstaben steht auf dem Leihschein: EINZELN GELIEHENE SONNE SCHEINT NICHT FÜRS DORF. FÜR ALLE: DAS BLATT AUFFALTEN, IN DEN RAHMEN SPANNEN UND VON DORT VORLESEN. Darunter steht in krakeliger Schrift: Ich war zuerst da." CR>)
       (<VERB? TAKE MOVE>
        <TELL "Er sitzt fest. So lange klebt der Leihschein schon am Stein, dass er fast zur Wand gehört." CR>)
       (<VERB? RUB>
        <TELL "Das Papier ist dünn und kühl. Den letzten Satz hat jemand tief hineingedrückt. Dabei war die Person wohl ziemlich wütend." CR>)
       (<VERB? SMELL>
        <TELL "Feuchter Stein und alte Tinte." CR>)>>
<ROUTINE RILL-F ()
 <COND
       (<VERB? KNOCK KICK>
        <COND (,ON-LOAN <TELL "Dein Klopfen hallt in der trockenen Rinne bis zur Öffnung. Du wartest. Kein Wasser plätschert zurück." CR>)
              (T <TELL "Dein Klopfen zieht eine kleine Falte durchs Wasser. Sie glättet sich und treibt zum Dorf." CR>)>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,RILL>>
        <TELL "Papier und Wasser vertragen sich schlecht. Du hältst das Papier trocken." CR>)
       (<VERB? DRINK DRINK-FROM>
        <COND (,ON-LOAN <TELL "Es ist kein Tropfen mehr da." CR>)
              (T <TELL "Du schöpfst mit der Hand ein wenig Wasser. Es ist kühl und schmeckt ganz schwach nach Stein." CR>)>)
       (<VERB? TAKE>
        <COND (,ON-LOAN <TELL "Hier gibt es nichts zu nehmen. Die Rinne ist staubtrocken." CR>)
              (T <TELL "Das Wasser rinnt dir durch die Finger und eilt weiter zum Markt." CR>)>)
       (<VERB? EXAMINE>
        <COND (,ON-LOAN <TELL "Die Rinne ist völlig trocken. Es sieht aus, als hätte das Wasser angehalten, kehrtgemacht und wäre zurückgeflossen." CR>)
              (T <TELL "Eine lange Rinne aus Stein. Klares Wasser fließt durch die Öffnung in der Wand hinunter zum Markt." CR>)>)
       (<VERB? LISTEN>
        <COND (,ON-LOAN <TELL "Nichts. Der Stein klingt hohl wie eine leere Tasse." CR>)
              (T <TELL "Wasser fließt in der Rinne zum Markt hinunter. Es klingt wie das Umblättern von Seiten." CR>)>)
       (<VERB? RUB>
        <COND (,ON-LOAN <TELL "Der Stein ist staubtrocken und seltsam warm, als würde er auf etwas warten." CR>)
              (T <TELL "Kühles Wasser läuft über deine Finger und zieht sie sanft in Richtung des Markts." CR>)>)
       (<VERB? LOOK-INSIDE SEARCH>
        <COND (,ON-LOAN <TELL "Kein Tropfen. Nicht einmal ein feuchter Fleck." CR>)
              (T <TELL "Dein Spiegelbild kräuselt sich im Wasser und eilt mit ihm zum Markt." CR>)>)
       (<VERB? SMELL>
        <TELL "Kalter Stein und Wasserpflanzen." CR>)>>
<ROUTINE FRAME-F ()
 <COND
       (<VERB? LISTEN>
        <COND (<IN? ,LEAF ,FRAME> <TELL "Die Ecken rascheln zweimal. Es klingt beinahe, als holte jemand Luft, um etwas zu sagen." CR>)
              (T <TELL "Die leeren Klammern klappern im Wind, ein kleines Publikum, das auf eine Seite wartet." CR>)>)
       (<VERB? UNCLIP> <V-UNCLIP> <RTRUE>)
       (<VERB? LOOK-BEHIND>
        <TELL "Vom Markt aus sähe der Rahmen wie ein kleines Fenster aus. Jeder unten könnte das ganze Blatt auf einmal sehen." CR>)
       (<VERB? EXAMINE>
        <TELL "Der Messingständer hat zwei Klammern. Sie zeigen das Blatt dem ganzen Markt. Die Klammern stehen viel weiter auseinander, als ein kleines gefaltetes Blatt reicht.">
        <COND (<IN? ,LEAF ,FRAME> <TELL " Das Morgenblatt reicht von einer Klammer bis zur anderen.">)
              (<AND <HELD? ,LEAF> ,WIDE-LOAN> <TELL " Das aufgefaltete Morgenblatt könnte in beide Klammern passen.">)>
        <CRLF>)
       (<VERB? READ>
        <COND (<IN? ,LEAF ,FRAME> <PUBLISH-LOAN>)
              (T <TELL "Im Rahmen steckt noch kein Blatt." CR>)>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,LEAF> <EQUAL? ,PRSI ,FRAME>>
        <COND (,WIDE-LOAN <MOVE ,LEAF ,FRAME> <FSET ,LEAF ,NDESCBIT> <TELL "Du spannst das breite Blatt ein. Beide Klammern halten, und das Morgenblatt zeigt über die Dächer des Dorfs." CR>)
              (T <TELL "So gefaltet reicht das Blatt nicht bis zur zweiten Klammer. Du hältst es weiter fest." CR>)>)
       (<VERB? RUB>
        <TELL "Das Messing ist warm von der Sonne. Die Klammern schnappen vergnügt zu." CR>)
       (<VERB? MOVE PUSH>
        <TELL "Der Rahmen schwenkt ein wenig auf seinem Fuß und dreht sich zum Markt zurück. Er weiß, für wen er gemacht ist." CR>)
       (<VERB? KNOCK>
        <TELL "Ting! Der Messington klingt über die Brüstung. Weit unten schaut eine Taube hoch." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,FRAME>>
        <TELL "Der Rahmen ist an der Terrasse festgeschraubt. Er gehört hierher, wo ihn unten alle sehen können." CR>)>>
<ROUTINE MARKET-F ()
 <COND (<AND <VERB? EXAMINE> <NOT <EQUAL? ,HERE ,TERRACE>>>
        <TELL "Durch den Spalt siehst du weit unten ein Stück vom Markt: die Ecke eines gestreiften Stands und einen Streifen Pflaster. Von der Leseterrasse aus hättest du einen besseren Blick." CR>)
       (<VERB? EXAMINE>
        <COND (,ON-LOAN <TELL "Von hier oben überblickst du den ganzen Markt. Niemand packt ein, niemand stellt etwas Neues aus. Die Bäckerin hält in ihrer Tür einen Stuhl fest, als wüsste sie nicht, ob es ein Morgen gibt, an dem sie ihn aufstellen kann." CR>)
              (T <TELL "Von hier oben überblickst du den ganzen Markt. Gestreifte Stände, Apfelkörbe, die offene Tür der Bäckerei. Überall beeilen sich die Leute, ihre Arbeit vor dem Abend fertig zu bekommen." CR>)>)
       (<VERB? LISTEN>
        <COND (,ON-LOAN <TELL "Der Markt ist seltsam still geworden. Ganz leise hörst du die Leute einander fragen, welcher Tag wohl als Nächstes kommt." CR>)
              (T <TELL "Vom Markt steigen Rufe und Lachen herauf, das Knarren der Karren und jemand, der den Preis für Pflaumen ausruft." CR>)>)
       (<VERB? SMELL>
        <TELL "Der Duft von warmem Brot zieht aus der Bäckerei bis hier herauf. Dein Magen knurrt." CR>)
       (<VERB? TAKE>
        <TELL "Der Markt liegt weit unter dir und ist viel zu groß zum Mitnehmen. Er braucht etwas, das man lesen kann." CR>)>>
<ROUTINE HALL-ROOM-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Ausleihhalle ist hoch und still. Das Holz am Boden glänzt. Die Regale ragen so hoch hinauf, dass sie im Schatten verschwinden. Jedes Regalbrett ist leer. Alles, was die Bibliothek noch ausleihen kann, liegt im Schrank am Fenster." CR>)
       (<VERB? LISTEN>
        <TELL "Es ist so still, dass du den Staub fallen hören könntest. Irgendwo weit weg tickt eine Uhr und wartet ein wenig zu lange auf den nächsten Schlag." CR>)
       (<VERB? SMELL>
        <TELL "Bohnerwachs und altes Papier. So riechen Bibliotheken überall." CR>)>>
<ROUTINE FOLDING-ROOM-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Ein kleines, helles Zimmer mit kahlen weißen Wänden. In der Mitte steht das lange Faltbrett. Eine schmale Treppe steigt zur Terrasse hinauf. Durch den Bogen geht es zurück in die Halle." CR>)
       (<VERB? LISTEN>
        <COND (,ON-LOAN <TELL "Die Rufe vom Markt sind verstummt. Oben an der Treppe wiederholt jemand leise dieselbe Frage: Wird es am Morgen Brot geben?" CR>)
              (T <TELL "Von der Treppe her hörst du leise den Markt. Jemand ruft den Preis für Pflaumen aus und versucht es ein wenig leiser noch einmal." CR>)>)
       (<VERB? SMELL>
        <TELL "Bienenwachs und Sonne." CR>)>>
<ROUTINE BASIN-ROOM-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die kahlen Steinwände sind kühl und ein wenig feucht. Die Rinne führt durch eine tiefe Öffnung zum Markt hinab. Im Osten geht eine Tür auf die Terrasse." CR>)
       (<VERB? RUB>
        <TELL "Die Steinwand ist kühl und glatt. Das Wasser hat sie über viele Jahre poliert." CR>)
       (<VERB? LISTEN>
        <COND (,ON-LOAN <TELL "Im Raum ist es völlig still. Selbst dein Atem klingt laut." CR>)
              (T <TELL "Die Rinne plätschert. Durch den Spalt hörst du in der Ferne den Markt." CR>)>)>>
<ROUTINE TERRACE-ROOM-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Terrasse ist ein breiter Steinbalkon mit einem Messinggeländer, hoch über den Dächern. Unten siehst du die Marktstände auf dem Platz, dahinter die Hügel." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Du spähst übers Geländer. Der Markt liegt tief unter dir. Du hältst dich gut fest." CR>)
       (<VERB? RUB>
        <TELL "Das Messing ist warm von der Sonne und glatt von den vielen Händen." CR>)>>
<ROUTINE BT-IVO-HEARS-LEAF ()
 <COND (<NOT <HELD? ,LEAF>>
        <TELL "Ivo schaut auf deine leeren Hände. „Bring es her, dann kann ich zuhören“, sagt er." CR>)
       (,WIDE-LOAN
        <TELL "Ivo wartet, bis du das Wort aussprichst. Er legt eine Hand in die freie Stelle neben deinem Namen und zieht sie wieder fort, damit du den Platz siehst. „Sagst du es genauso langsam, wenn es alle hören können? Dann weiß ich, wann ich antworten soll.“" CR>)
       (T
        <TELL "Ivo legt den Kopf schief, bis du das Wort sagst. Er beugt sich vor, um das kleine Kästchen zu sehen, und richtet sich wieder auf. „Ich hab dich gehört“, sagt er. „Da ist aber nur Platz für deinen Namen. Wolltest du nur für dich lesen?“" CR>)>
 <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
 <RTRUE>>

<ROUTINE LEAF-F ()
 <COND
       (<AND <VERB? GIVE> <EQUAL? ,PRSO ,LEAF> <EQUAL? ,PRSI ,BT-EDDA>>
        <COND (<IN? ,BT-EDDA ,BT-AWL-TURN>
               <TELL "Edda schüttelt den Kopf. „Nein. Für den Heimweg ist es jetzt lange genug hell.“ Du behältst das Blatt." CR>)
              (T
               <TELL "Edda hebt die Finger, ohne nach dem Blatt zu greifen. „Ich habe um einen Nachmittag gebeten. Die anderen sollen dafür nicht ihr Abendessen verlieren. Kannst du die Bank festhalten?“ Du behältst das Blatt." CR>)>
        <RTRUE>)
       (<AND <VERB? GIVE> <EQUAL? ,PRSO ,LEAF> <EQUAL? ,PRSI ,BT-IVO>>
        <COND (,WIDE-LOAN
               <TELL "Ivo hält eine Ecke fest, als du das Blatt hinhältst. „Ich kann tragen helfen“, sagt er. „Schreib aber meinen Namen nicht über deinen.“ Er lässt die Ecke los. Du behältst das Blatt." CR>)
              (T
               <TELL "Ivo steckt beide Hände in die Taschen. „Dann wäre es nur für mich, oder?“ Seine Hände bleiben in den Taschen. Das Blatt bleibt bei dir." CR>)>
        <RTRUE>)
       (<VERB? LOOK-BEHIND>
        <COND (,WIDE-LOAN <TELL "Die Rückseite ist blassgolden. Ihre Falten sehen aus wie Straßen auf einem Stadtplan." CR>)
              (T <TELL "Die Falten liegen so dicht beieinander, dass der Daumen auf der Rückseite kaum eine glatte Stelle findet." CR>)>)
       (<VERB? KICK ATTACK>
        <TELL "Du hältst inne. Eine Delle am Schrank könnte man ausbessern. Bei morgen wäre das etwas anderes." CR>)
       (<AND <VERB? TAKE> <IN? ,LEAF ,FRAME>>
        <COND (<EQUAL? <ITAKE> T> <TELL "Du hebst die beiden Klammern an und fängst das Blatt auf, bevor der Wind es erwischt." CR>)>
        <RTRUE>)
       (<AND <VERB? TAKE> <IN? ,LEAF ,CASE>>
        <COND (<FSET? ,CASE ,OPENBIT>
               <MOVE ,LEAF ,WINNER> <COND (<NOT ,BT-LOAN-SCORED> <SETG BT-LOAN-SCORED T> <SCORE-UPD 6>)> <SETG ON-LOAN T>
               <TELL "Du hebst das Morgenblatt heraus. Im kleinen Kästchen erscheint dein Name in Gold. Im selben Augenblick erlischt der schmale Streifen Sonnenlicht so sanft, dass du glaubst, du hättest geblinzelt. Morgen ist jetzt ausgeliehen. Der Tag gehört dir allein." CR>)>)
       (<VERB? EXAMINE>
        <COND (,WIDE-LOAN <TELL "Das goldene Blatt ist so breit wie deine ausgebreiteten Arme. In einer Ecke steht dein Name. Der Rest des Blatts ist leer und wartet." CR>)
              (T <TELL "Goldenes Papier, wieder und wieder zu einem kleinen Quadrat gefaltet. Vorne ist ein einziges Feld, gerade groß genug für einen Namen." CR>)>)
       (<VERB? READ>
        <COND (<IN? ,LEAF ,FRAME> <PUBLISH-LOAN>)
              (<IN? ,LEAF ,CASE> <TELL "Durch die offene Tür erkennst du das Wort MORGEN und ein Kästchen für einen Namen." CR>)
              (<EQUAL? ,HERE ,BASIN>
               <TELL "Du liest das eine Wort leise vor. Deine Stimme dringt bis zur Öffnung in der Wand. Die Öffnung ist für das Wasser gedacht. Von dort unten könnte der Markt kein Blatt sehen." CR>)
              (<EQUAL? ,HERE ,TERRACE>
               <COND (,WIDE-LOAN
                      <TELL "Du liest zum Marktplatz hinunter. Das Wort bleibt auf dem Papier. Die Bäckerin schaut auf, den Stuhl noch in den Händen. Sie sieht dein Gesicht, aber das Blatt neigt sich zu dir. Der Leserahmen könnte es ihr zeigen." CR>)
                     (T
                      <TELL "Du rufst, doch das Wort bleibt auf dem Papier. Die Bäckerin schaut auf. Vom Platz aus ist das Blatt zu klein zum Lesen, selbst wenn du es zu ihr drehst. Sie hält den Stuhl noch immer in den Armen." CR>)>)
              (T <TELL "Unter deinem Namen steht in kleinen goldenen Buchstaben MORGEN. Du liest es leise vor. Das Wort bleibt bei dir. Es braucht einen Ort, an dem alle das Blatt sehen." CR>)>)
       (<VERB? SMELL>
        <TELL "Es riecht wie die Luft kurz vor Sonnenaufgang: kühl, klar und ein bisschen nach geröstetem Brot." CR>)
       (<VERB? LISTEN>
        <TELL "Am Ohr hörst du aus dem Blatt winzige Geräusche: einen Hahn, einen Kessel, ein Lachen. Die Geräusche von morgen, die warten, bis sie dran sind." CR>)
       (<VERB? RUB>
        <TELL "Das Papier ist warm, als hätte es in der Sonne von morgen gelegen." CR>)
       (<VERB? OPEN> <PERFORM ,V?UNFOLD ,LEAF> <RTRUE>)
       (<VERB? THROW THROW-OFF OVERBOARD>
        <TELL "Du hältst es fest. Morgen wirft man nicht einfach weg." CR>)
       (<VERB? SHAKE>
        <COND (,WIDE-LOAN <TELL "Das breite Blatt flattert wie eine kleine Fahne. Für einen Augenblick spürst du einen Wind, der nach Morgenluft riecht." CR>)
              (T <TELL "Das winzige Quadrat rührt sich nicht. Zum Flattern ist es zu fest gefaltet." CR>)>)>>
<ROUTINE PUBLISH-LOAN ()
 <SETG PUBLISHED-LOAN T>
 <SCORE-UPD 12>
 <BT-DISTRICT-CODA>
 <TELL "Am Leserahmen sprichst du das einzige Wort auf dem Blatt so deutlich aus, wie du kannst: MORGEN. Das breite Papier leuchtet. Unten auf dem Markt rufen hundert Stimmen ihre Namen zurück, eine nach der anderen, bis alle freie Fläche neben deinem Namen beschrieben ist. Ein Karrenrad beendet seine Drehung. Die Schatten werden länger. Die Bäckerin stellt ihren Stuhl zwischen die Stände. „Bis morgen“, ruft sie wieder. Diesmal antwortet ihr der ganze Platz." CR CR
       "ENDE – PLATZ FÜR ALLE NAMEN" CR>
 <FINISH> <RTRUE>>
<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punkte: " N ,SCORE " von " N ,SCORE-MAX " in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 10> 1>> "." CR>
    ,SCORE>

;"District actions."

;"Native Zork actions for the additional districts. All world declarations live in dungeon.zil."
<SYNTAX FIT OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX FIT OBJECT (HELD HAVE) ON OBJECT = V-PUT-ON PRE-PUT>
<SYNTAX TURN OBJECT = V-SPIN>

<SYNTAX SIT ON OBJECT = V-BT-SIT>
<SYNONYM WIND SPANNE SPANN>

<ROUTINE V-BT-SIT () <TELL "Dort kannst du dich nicht hinsetzen." CR>>

<GLOBAL SCORE-MAX 50>
<GLOBAL RANKINGS
    <LTABLE "Stöberer"
         "Stiller Leser"
         "Aufmerksamer Forscher"
         "Mitarbeiter der Ausleihe"
         "Bibliothekar"
         "Leitung der Bibliothek">>

<GLOBAL BT-WIDE-SCORED <>>
<GLOBAL BT-LOAN-SCORED <>>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<GLOBAL BT-CLOCK-DONE <>>

<GLOBAL BT-CLOCK-RETURN <>>

<GLOBAL BT-HEAT-DONE <>>

<GLOBAL BT-MEND-CLOTH <>>

<GLOBAL BT-MEND-DONE <>>

<GLOBAL BT-ROOF-DONE <>>

<GLOBAL BT-ROOF-GUARD <>>

<GLOBAL BT-ROOF-HEARD <>>

<GLOBAL BT-SEED-DONE <>>

<GLOBAL BT-SEED-OPEN <>>

<GLOBAL BT-WITNESS-DONE <>>

<GLOBAL BT-WITNESS-LIFT <>>

<ROUTINE BT-ANNEX-HINT ()
 <COND (<EQUAL? ,HERE ,BT-WITNESS-DESK>
        <TELL "Schau dir den Stempel an. Verfolge den Bügel bis in den Siegelgang." CR>)
       (<EQUAL? ,HERE ,BT-COMMON-OVEN>
        <TELL "Lies im Wärmebuch nach. In die quadratische Vertiefung passt eine Fliese aus dem Fliesenschrank." CR>)
       (<EQUAL? ,HERE ,BT-RAIN-SHELF>
        <TELL "Am Lamellenzug lässt sich das Wasser freigeben. Sorge im Ablaufkanal zuerst dafür, dass es abfließen kann." CR>)
       (<EQUAL? ,HERE ,BT-WIND-ROOM>
        <TELL "Drehe die Schattenkurbel an der Gewichtstreppe, bevor du die Rückholfeder spannst." CR>)
       (<EQUAL? ,HERE ,BT-LAST-SEAM>
        <TELL "Ein Band vom Lumpentisch kann eine Falte überbrücken. Lege es auf den Stopfkamm." THE ,BT-MENDING-COMB ,PERIOD>)
       (<EQUAL? ,HERE ,BT-WHOLE-SKY-COURT>
        <TELL "Klopfe erst an die Lamellenglocke. Senke dann den Glockenschutz, ehe du die Himmelsklappe öffnest." CR>)
       (T <TELL "Die Nebenräume laufen nicht weg. Untersuche, was du erreichen kannst, oder folge dem nächsten Gang. Du kannst jederzeit in die Bibliothek zurückkehren." CR>)>>

<ROUTINE BT-DISTRICT-CODA ()
 <COND (<OR ,BT-WITNESS-DONE ,BT-HEAT-DONE ,BT-SEED-DONE ,BT-CLOCK-DONE ,BT-MEND-DONE ,BT-ROOF-DONE>
        <TELL "Du hebst das breite Blatt. In seinen Falten reicht das Tageslicht weiter, als du gedacht hast." CR>
        <COND (,BT-WITNESS-DONE <TELL "Ein neuer Kreis erscheint auf dem Blatt, in dem noch kein Name steht." CR>)>
        <COND (,BT-HEAT-DONE <TELL "Die Wärme reicht jetzt bis zu denen, die auf beiden Bänken sitzen." CR>)>
        <COND (,BT-SEED-DONE <TELL "Unter der Terrasse hörst du, wie die beiden Rinnen für das Saatgut einander antworten." CR>)>
        <COND (,BT-CLOCK-DONE <TELL "Die Uhr an der Straße lässt jetzt eine Pause, in der auch die schüchternste Stimme zu hören ist." CR>)>
        <COND (,BT-MEND-DONE <TELL "Die breite Naht der Flicker fängt das Licht auf und lässt es durch." CR>)>
        <COND (,BT-ROOF-DONE <TELL "Aus der engsten Gasse antwortet ein helles Fenster mit einem eigenen Lichtquadrat." CR>)>)>
 <COND (,BT-WINDOW-ANSWERED
        <TELL "Ein Fenster lässt das Blatt offen, während jemand drüben in der Gasse die letzte Zeile zu Ende liest." CR>)>
 <COND (<IN? ,BT-OPEN-TAG ,BT-NAME-RACK>
        <TELL "Ivo lässt das Ahornschild so im niedrigen Gestell liegen, wie er es vorgefunden hat, für die nächste Hand." CR>)>
 <COND (<IN? ,BT-EDDA ,BT-AWL-TURN>
        <TELL "Ein Kind mit zwei verschiedenen Stiefeln nimmt je zwei Stufen auf einmal. Bei jedem zweiten Schritt bleibt das Klappen aus." CR>)>>

<ROUTINE BT-WITNESS-PORCH-F (R)
 <COND (<AND <EQUAL? .R ,M-END> <IN? ,BT-IVO ,HERE>
             <NOT <IN? ,BT-OPEN-TAG ,BT-NAME-RACK>>>
        <MOVE ,BT-IVO ,BT-SCRIBES-STEP>
        <TELL "Ivo steckt den Bleistift hinters Ohr. „Du kannst es zurückbringen, wenn du magst.“ Er geht zurück zu seinen Buchstaben." CR>
        <RFALSE>)
       (<EQUAL? .R ,M-LOOK>
        <TELL "Das Namensgestell ist so niedrig, dass auch kleine Besucher ohne Hilfe herankommen.">
        <COND (<IN? ,BT-IVO ,HERE>
               <TELL " Ivo versucht, das Schild so zart zu berühren, dass die Namen daneben nicht verwischen.">)>
        <TELL " Im Süden liegt die Abschreibnische, im Westen die Antragsnische und im Osten die Ausleihhalle." CR>
        <RTRUE>)>>

<ROUTINE BT-SCRIBES-STEP-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Auf dem Kinderhocker sind zwei kleine Schuhabdrücke.">
        <COND (<IN? ,BT-IVO ,HERE>
               <TELL " Ivo fährt mit dem Finger die Buchstaben seines Namens auf dem Ärmel nach. Der letzte hat sich in ein kleines Rad verwandelt.">)>
        <TELL " Im Norden liegt die Abschreibnische, im Süden die Registerbrücke und im Westen die Blattkehre." CR>
        <RTRUE>)>>

<ROUTINE BT-NAME-RACK-F ()
 <COND (<EQUAL? ,PRSI ,BT-NAME-RACK>
        <COND (<VERB? PUT PUT-ON>
               <COND (<IN? ,BT-OPEN-TAG ,BT-NAME-RACK>
                      <COND (<EQUAL? ,PRSO ,BT-OPEN-TAG> <TELL "Das Schild steckt schon im unteren Schlitz." CR>)
                            (T <TELL "Das ist kein Schild. Es würde die Namen verdecken." CR>)>)
                     (<NOT <EQUAL? ,PRSO ,BT-OPEN-TAG>>
                      <TELL "In die unteren Schlitze passen nur dünne Schilder. Dieses hier ist zu groß: " THE ,PRSO ,PERIOD>)
                     (T <MOVE ,BT-OPEN-TAG ,BT-NAME-RACK>
                        <TELL "Das Ahornschild rastet im unteren Schlitz ein. Seine leere Fläche liegt auf gleicher Höhe wie die Namen.">
                        <COND (<IN? ,BT-IVO ,BT-SCRIBES-STEP>
                               <MOVE ,BT-IVO ,BT-WITNESS-PORCH>
                               <TELL CR "„Das ist kein Name“, sagt Ivo hinter dir. Er ist aus der Abschreibnische heraufgekommen. Er holt den Bleistift hervor, betrachtet die Namen links und rechts vom Schild und steckt ihn wieder ein. „Lass es so. Ich finde es hier, und die nächste Person auch.“">)>
                        <CRLF>)> <RTRUE>)
              (T <RFALSE>)>)
       (<VERB? EXAMINE>
        <TELL "Überall stecken Namensschilder im Gestell. Ganz unten ist die Leiste blank gerieben.">
        <COND (<IN? ,BT-OPEN-TAG ,BT-NAME-RACK> <TELL " Ein Schild dort unten ist leer und bequem zu erreichen.">)>
        <CRLF>)
       (<VERB? SEARCH LOOK-INSIDE>
        <COND (<IN? ,BT-OPEN-TAG ,BT-NAME-RACK> <TELL "Das leere Schild steckt im untersten Schlitz. Du kannst es an beiden Ecken herausheben." CR>)
              (T <TELL "Drei Schlitze unten sind unbeschriftet. Es passen genauso große Schilder hinein wie in die anderen." CR>)>)
       (<VERB? OPEN CLOSE> <TELL "Das Gestell hat keine Tür. Die Schilder lassen sich an der Ecke herausziehen." CR> <RTRUE>)
       (<VERB? SPIN TURN> <TELL "Das Gestell ist an der Wand befestigt. Du kannst den Kopf schief legen, um die untersten Schilder zu lesen. Niemand muss dich dazu hochheben." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-NAME-RACK>> <TELL "Du lässt das Gestell stehen. Bis auf den blank geriebenen Streifen unten ist es voller Namensschilder." CR>)>>

<ROUTINE BT-CARBON-BOOK-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf dem Rücken steht: ABSCHRIFTEN DER AUSLEIHEN. Die Namen der Leser stehen nur im Original. Manche Seiten sind halb so breit wie die übrigen." CR>)
       (<VERB? READ> <TELL "Der Eintrag von gestern ist zweimal abgedruckt. Auf der dunklen Seite steht, dass ein Tag ausgeliehen wurde. Auf der hellen Abschrift ist das Namensfeld leer." CR>)
       (<VERB? LOOK-UNDER> <TELL "Darunter liegt die Ecke einer verworfenen Abschrift. Eine Linie vom unteren Rand rollt sich bis in die Spalte für den Namen hinein." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-CARBON-BOOK>> <TELL "Du lässt das Durchschreibebuch liegen. Ein paar Seiten sind halb so breit wie die übrigen." CR>)>>

<ROUTINE BT-SHORT-STOOL-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Beine wurden von Hand gekürzt und auf gleiche Höhe gebracht. Keines ist ganz so lang wie das andere. Eine lockere Verbindung lässt den Sitz ein wenig wackeln." CR>)
       (<VERB? RUB> <TELL "An einer rauen Kante hängt noch Rinde. Jemand hat einen großen Hocker kleiner gesägt, statt einem Kind zu sagen, es solle erst größer werden." CR>)
       (<VERB? LOOK-UNDER SEARCH LOOK-INSIDE>
        <COND (<IN? ,BT-OPEN-TAG ,BT-SHORT-STOOL>
               <FCLEAR ,BT-OPEN-TAG ,INVISIBLE>
               <TELL "Zwischen Sprosse und Sitzfläche steckt ein leeres Ahornschild. Wenn du druntergreifst, kannst du eine Ecke erreichen." CR>)
              (T <TELL "Die Verbindung schließt beinahe bündig. Ihre hellen Kanten zeigen, wo etwas eingeklemmt war." CR>)> <RTRUE>)
       (<VERB? OPEN CLOSE> <TELL "Du kannst unter den Sitz greifen. Aufklappen lässt er sich nicht." CR> <RTRUE>)
       (<VERB? BT-SIT CLIMB-ON>
        <COND (<IN? ,BT-OPEN-TAG ,BT-SHORT-STOOL>
               <FCLEAR ,BT-OPEN-TAG ,INVISIBLE> <MOVE ,BT-OPEN-TAG ,HERE>
               <TELL "Der Hocker wackelt unter dir. Ein leeres Ahornschild rutscht aus der Verbindung und fällt mit der Vorderseite nach oben auf die Stufe." CR>)
              (T <TELL "Beide Fersen erreichen den Boden. So viel hat richtig gemacht, wer die Beine gekürzt hat." CR>)> <RTRUE>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SHORT-STOOL>> <TELL "Du lässt den Kinderhocker stehen. Jemand hat seine Beine von Hand gekürzt. Keines ist ganz so lang wie das andere." CR>)>>

<ROUTINE BT-OPEN-TAG-F ()
 <COND (<NOT <EQUAL? ,PRSO ,BT-OPEN-TAG>> <RFALSE>)
       (<VERB? EXAMINE READ>
        <TELL "Das Ahornholz ist auf beiden Seiten glatt gerieben. Es steht kein Name darauf. Zwei helle Spuren am Rand verraten, dass man es oft aus einem Schlitz gehoben hat." CR>)
       (<AND <VERB? TAKE> <IN? ,BT-OPEN-TAG ,BT-NAME-RACK>>
        <COND (<ITAKE>
               <TELL "Du hebst das Schild heraus. Der kleine Schlitz ist wieder leer." CR>)>
        <RTRUE>)
       (<AND <VERB? GIVE> <EQUAL? ,PRSI ,BT-IVO>>
        <TELL "Ivo dreht die leeren Handflächen nach oben. „Wenn ich es behalte, muss die nächste Person mich darum bitten. Das Gestell kann es halten, wo wir beide drankommen.“" CR>
        <RTRUE>)>>

<ROUTINE BT-IVO-F ()
 <COND (<AND <VERB? TELL> <EQUAL? ,PRSI ,LEAF>> <BT-IVO-HEARS-LEAF>)
       (<VERB? TELL EXAMINE>
        <COND (<IN? ,BT-OPEN-TAG ,BT-NAME-RACK>
               <TELL "„Ich lerne schon noch, meinen Namen zu schreiben“, sagt Ivo. Er wendet sich wieder dem Rad auf seinem Ärmel zu. „Das Holz muss ihn ja nicht kennen.“" CR>)
              (<HELD? ,BT-OPEN-TAG>
               <TELL "Ivo betrachtet die beiden blanken Stellen am Rand. „Da greifst du hin, wenn du es aus dem Gestell ziehst. In den unteren Schlitzen steckt kein Papier von anderen Leuten.“" CR>)
              (,ON-LOAN <TELL "Ivo hält seinen Ärmel hoch. „Heute früh konnte ich ihn ganz schreiben. Jetzt bleibt der letzte Buchstabe nicht mehr an seiner Stelle.“" CR>)
              (T <TELL "Ivo hält den Ärmel hoch. „Das I und das v kann ich blind. Beim o freue ich mich immer zu früh.“ Langsam zeichnet er einen runden Buchstaben." CR>)>)
       (<VERB? HELLO>
        <TELL "„Hallo.“ Ivo hebt den Ärmel, damit du siehst, wo das Rad anfängt." CR>)
       (<VERB? LISTEN>
        <TELL "Leise sagt er immer wieder den letzten Buchstaben. Er klingt nicht wütend. So könnte man auch pfeifen üben." CR>)>>

<ROUTINE BT-SPLIT-INDEX-F ()
 <COND (<VERB? EXAMINE> <TELL "Die linke Hälfte führt Menschen nach Namen auf. Rechts sind Orte verzeichnet, danach, was dort geschieht, unabhängig davon, wem sie gehören." CR>)
       (<VERB? TURN SPIN> <TELL "Zusammen gedreht erscheint BÄCKERIN neben ERSTER OFEN. Auf der rechten Seite hätte ein zweiter Name Platz. Das Register war nie für nur einen Menschen gedacht." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SPLIT-INDEX>> <TELL "Du lässt das Doppelregister stehen. Links sind die Namen zu lesen und rechts die Orte, an denen die Dinge geschehen." CR>)>>

<ROUTINE BT-FOLDED-PETITION-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Papier wurde so oft gefaltet und wieder geöffnet, dass in einem Falz ein haardünner Riss sitzt." CR>)
       (<VERB? READ> <TELL "„Ich habe erst heute Nachmittag schreiben gelernt. Lassen Sie mir irgendwo Platz, damit ich morgen unterschreiben kann.“ Darunter steht statt eines Namens der Abdruck einer ganzen Hand." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-FOLDED-PETITION>> <TELL "Du lässt die Bittschrift liegen. An einem der oft gefalteten Knicke ist ein haardünner Riss." CR>)>>

<ROUTINE BT-COUNTING-BEADS-F ()
 <COND (<VERB? EXAMINE> <COND (,BT-WITNESS-DONE <TELL "Die Glasperle bewegt sich mit den Tonperlen. In die Leiste ist kein letzter Name geritzt." CR>) (T <TELL "Eine Perle ist aus Glas, alle anderen sind aus Ton. Die Glasperle markiert nur das Ende der Reihe." CR>)>)
       (<VERB? PUSH> <TELL "Die Perlen schieben die Glasperle mit. Rückt man das Ende weiter, ist immer Platz, um noch eine dazuzuzählen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-COUNTING-BEADS>> <TELL "Du lässt die Zählperlen, wo sie sind. Eine ist aus Glas, der Rest aus Ton." CR>)>>

<ROUTINE BT-HINGED-LEAFREST-F ()
 <COND (<VERB? EXAMINE> <TELL "Der schmale Anschlag ist blank poliert. Am breiten sind Bleistiftspuren. Dort könnten mehrere Hände eine Seite festhalten." CR>)
       (<VERB? LOWER> <TELL "Du senkst die Klappablage bis an den breiten Anschlag. Dort braucht sie keinen Riegel. Viele Ellbogen halten sie von selbst unten." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-HINGED-LEAFREST>> <TELL "Du lässt die Klappablage stehen. Der schmale Anschlag ist blank. Am breiten sind Bleistiftspuren von Leuten, die gemeinsam ein Blatt festhielten." CR>)>>

<ROUTINE BT-APPEALS-SEAT-F (R)
 <COND (<AND <EQUAL? .R ,M-END> <IN? ,BT-WAITING-CUSHION ,HERE>>
        <FSET ,BT-WAITING-CUSHION ,NDESCBIT> <RFALSE>)
       (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BT-WAITING-CUSHION ,HERE>
               <TELL "Aus Stücken verschiedener Mäntel wurde ein Sitzkissen zusammengenäht.">)
              (T <TELL "Ein sauberes Quadrat im Holz verrät, wo das Sitzkissen lag.">)>
        <TELL " Im Osten ist die Registerbrücke, im Norden die Blattkehre. Im Süden führt eine flache Stufe zur Anprobe." CR>
        <RTRUE>)>>

<ROUTINE BT-WAITING-CUSHION-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Stück hat einen Knieflicken. Ein anderes hat einen gestickten Buchstaben, der längst niemandes Anfangsbuchstabe mehr ist. Die gefalteten Mäntel darunter machen das Kissen fest genug, um es unter etwas zu klemmen." CR>)
       (<VERB? RUB> <TELL "Du klopfst das Kissen glatt. Was sich wie ein Knöchel anfühlt, ist bloß ein von innen verknoteter Faden." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WAITING-CUSHION>>
        <COND (<EQUAL? <ITAKE> T> <TELL "Du hebst das Sitzkissen auf. Auf keinem der Flicken ist ein Name aufgestickt." CR>)>
        <RTRUE>)>>

<ROUTINE BT-UNCUT-DIE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Jemand hat den Rohling für einen Namen vorbereitet und die Fläche sorgfältig leer gelassen. ">
        <COND (,BT-WITNESS-LIFT <TELL "Der Bügel ist angehoben. Der Rohling hängt frei im Gestell." CR>)
              (T <TELL "Der Bügel liegt auf einem Anschlag. Du könntest ihn anheben, ohne die Stempelfläche zu berühren." CR>)>)
       (<VERB? RAISE>
        <COND (,BT-WITNESS-LIFT <TELL "Der Bügel ist bereits oben. Der Rohling hängt frei." CR>)
              (T <SETG BT-WITNESS-LIFT T> <SCORE-UPD 3> <TELL "Du hebst den Bügel an. Darüber steigt der Siegelrohling aus der Führung, ohne dass du ihn herausziehen musst." CR>)>)
       (<VERB? LISTEN> <TELL "Unter ihm klappert es ganz leise. Der Bügel lässt sich anheben. Den Rohling selbst brauchst du nicht herauszunehmen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-UNCUT-DIE>> <TELL "Du lässt den Siegelrohling in seiner Führung. Jemand hat die Fläche sorgfältig leer gelassen." CR>)>>

<ROUTINE BT-BLANK-STAMP-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf der Stempelfläche stehen keine Buchstaben. Der Rohling hängt locker in der Führung und kommt nicht bis zum Papier." CR>)
       (<VERB? PUSH>
        <COND (<NOT ,BT-WITNESS-LIFT> <TELL "Der Stempel hält kurz vor dem Papier an. Der Rohling braucht mehr Zug von unten, wenn er es erreichen soll." CR>)
              (,BT-WITNESS-DONE <TELL "Der Stempel setzt einen Kreis ohne Namen. Jemand könnte darin unterschreiben oder ihn leer lassen. Beides ist möglich." CR>)
              (T <SETG BT-WITNESS-DONE T> <SCORE-UPD 3> <TELL "Der Stempel setzt einen Kreis ohne Namen. Jemand könnte darin unterschreiben oder ihn leer lassen. Beides ist möglich." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-BLANK-STAMP>> <TELL "Du lässt den Blindstempel hängen. Auf seiner Fläche steht kein Buchstabe. Der Rohling hängt locker und reicht nicht bis zum Papier." CR>)>>

<ROUTINE BT-RETURN-PLACARD-F ()
 <COND (<VERB? EXAMINE> <TELL "Der aufgemalte Pfeil wurde abgerieben und neu gezogen. Jetzt zeigt er wieder zur Halle." CR>)
       (<VERB? READ> <TELL "„Wer später kommt, zählt genauso.“ Die Tinte sieht jünger aus als der Pfeil." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-RETURN-PLACARD>> <TELL "Du lässt das Rückgabeschild hängen. Jemand hat den Pfeil neu gezogen, damit er wieder zur Halle zeigt." CR>)>>

<ROUTINE BT-FLOUR-RAIL-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Mehl hat sich auf der wärmeren Seite des Geländers gesammelt. Die Seite, an der man sich festhält, ist sauber." CR>)
       (<VERB? RUB> <TELL "Du reibst ein wenig Mehl zwischen den Fingern. Es ist so trocken, dass es staubt. Heute wurde schon vor Stunden zu Ende gebacken." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-FLOUR-RAIL>> <TELL "Du lässt das Geländer stehen. Auf der warmen Seite hat sich Mehl angesammelt." CR>)>>

<ROUTINE BT-RISING-BOWL-F ()
 <COND (<VERB? EXAMINE> <TELL "Drei Ringe verlaufen innen um die Schüssel. Jeder stammt von einem anderen Tag, an dem hier Teig ging." CR>)
       (<VERB? LOOK-INSIDE> <TELL "Der niedrigste Ring liegt fast am Boden. Was in eine Hand passt, kann der Anfang für einen ganzen Markt sein." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-RISING-BOWL>> <TELL "Du lässt die Teigschüssel stehen. Drei verschiedene Teige haben am Rand ihre Spuren hinterlassen." CR>)>>

<ROUTINE BT-EMBER-RAKE-F ()
 <COND (<VERB? EXAMINE> <TELL "Der flache Haken an der Spitze zieht Dinge heran, ohne sie umzuwerfen." CR>)
       (<VERB? MOVE> <TELL "Die Zinken kratzen über den Boden vor der Ablage. Hier hat jemand einmal die ganze brauchbare Glut zu einem kleinen Haufen gezogen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-EMBER-RAKE>> <TELL "Du lässt den Glutrechen liegen. Am Ende sitzt ein flacher Haken." CR>)>>

<ROUTINE BT-TILE-LOCKER-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BT-PROOF-TILE ,HERE> <TELL "Eine Gärfliese, kaum größer als ein belegtes Brot, steht auf ihrer schmalen Seite.">)
              (T <TELL "Die Nische für die Fliese ist leer. Ein heller Umriss zeigt, wo sie stand.">)>
        <TELL " Im Westen liegt die Teigkammer, im Süden der Gärabsatz." CR>)>>

<ROUTINE BT-PROOF-TILE-F ()
 <COND (<VERB? EXAMINE> <TELL "Zwei eingeritzte Striche am Rand unterscheiden die gemeinsame Ablage von der heißesten Stelle." CR>)
       (<VERB? KNOCK> <TELL "Die Fliese antwortet mit einem hohen, hellen Ton wie eine einzelne Tasse auf einem leeren Tisch. Du könntest sie mitnehmen." CR>)
       (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,BT-TILE-LOCKER> <FSET ,BT-PROOF-TILE ,NDESCBIT>)
              (T <FCLEAR ,BT-PROOF-TILE ,NDESCBIT>)>
        <RFALSE>)>>

<ROUTINE BT-LOAF-PADDLE-F ()
 <COND (<VERB? EXAMINE> <TELL "Der untere Rand ist versengt und zweimal zurückgeschnitten worden." CR>)
       (<VERB? RAISE> <TELL "Wenn du den Griff anhebst, stützt sich das andere Ende am Mauerwerk ab. Jemand hat den Schieber noch als Brücke benutzt, als er für den Ofen schon zu kurz war." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-LOAF-PADDLE>> <TELL "Du lässt den Brotschieber liegen. Der untere Rand ist versengt und zweimal zurückgeschnitten worden." CR>)>>

<ROUTINE BT-CHARRED-GRATE-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Rost hat sich in der Mitte durchgebogen, als wäre ein einziges Feuer einmal heiß genug gewesen, ihn weich zu machen." CR>)
       (<VERB? KNOCK> <TELL "In der Mitte klingt er dumpf, an den Ecken hell. Selbst das Eisen antwortet am Rand besser." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-CHARRED-GRATE>> <TELL "Du lässt den Ofenrost liegen. In der Mitte ist das Eisen durchgebogen." CR>)>>

<ROUTINE BT-HANGING-CLOTH-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Ecke hat einen quadratischen Flicken. An der anderen liegt ein ganzes zweites Tuch über einem großen Riss." CR>)
       (<VERB? SMELL> <TELL "Das Gärtuch riecht nach dem Sauerteig von gestern, erst säuerlich, dann ein wenig nach Äpfeln. Jemand hat ihn auch an Tagen gefüttert, an denen nicht gebacken wurde." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-HANGING-CLOTH>> <TELL "Du lässt das Gärtuch hängen. Eine Ecke ist gestopft. Über dem Riss an der anderen liegt ein zweites Tuch." CR>)>>

<ROUTINE BT-COMMUNAL-TRIVET-F ()
 <COND (<VERB? EXAMINE> <TELL "In das flache Quadrat passt eine Gärfliese. Abgeriebene Stellen am Rand zeigen, wo Nachbarn ihre Brote abgestellt haben." CR>)
       (<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,BT-COMMUNAL-TRIVET>>
        <COND (<NOT <EQUAL? ,PRSO ,BT-PROOF-TILE>> <TELL "In die quadratische Vertiefung passt nur eine Gärfliese: " THE ,BT-PROOF-TILE ,PERIOD>)
              (,BT-HEAT-DONE <TELL "Du legst die Gärfliese in den Topfuntersetzer. Der helle Rand erstreckt sich gleichmäßig über alle vier Seiten. Als du die Fliese wieder heraushebst, bleibt die Ablage auf beiden Seiten warm." CR>)
              (T <SETG BT-HEAT-DONE T> <SCORE-UPD 3> <TELL "Du legst die Gärfliese in den Topfuntersetzer. Der helle Rand erstreckt sich gleichmäßig über alle vier Seiten. Als du die Fliese wieder heraushebst, bleibt die Ablage auf beiden Seiten warm." CR>)>)
       (<VERB? RUB> <TELL "An beiden Rändern ist es fast so warm wie in der Mitte. Die Wärme war für alle gedacht, die den Ofen benutzen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-COMMUNAL-TRIVET>> <TELL "Du lässt den Topfuntersetzer an seinem Platz. In seine flache Vertiefung passt genau die Gärfliese." CR>)>>

<ROUTINE BT-HEAT-REGISTER-F ()
 <COND (<VERB? EXAMINE> <TELL "In der ältesten Spalte steht ein Name für jedes Feuer. Die späteren Zeilen halten fest, welche Seiten des Ofens warm blieben." CR>)
       (<VERB? READ> <TELL "„Lege die Gärfliese auf den Topfuntersetzer. Wenn der Rand rundherum hell wird, ruf den nächsten Bäcker herein.“" CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-HEAT-REGISTER>> <TELL "Du lässt das Wärmebuch hängen. Am Anfang steht darin nur ein Name zu jedem Feuer." CR>)>>

<ROUTINE BT-SIFT-SCREEN-F ()
 <COND (<VERB? EXAMINE> <TELL "Wo jemand Löcher wieder und wieder mit Faden geflickt hat, sind die Maschen enger. Ein neues Sieb hat es wohl nie gegeben." CR>)
       (<VERB? KNOCK> <TELL "Eine kleine Staubwolke fällt auf den Sims und bleibt dir aus dem Gesicht. Das Tuch kann noch besser sieben als den Blick versperren." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SIFT-SCREEN>> <TELL "Du lässt das Mehlsieb hängen. Die Stellen, die jemand mit Faden geflickt hat, sind feiner als der Rest." CR>)>>

<ROUTINE BT-BREAD-TRAY-F ()
 <COND (<VERB? EXAMINE> <COND (,BT-HEAT-DONE <TELL "Beide Bänke haben etwas von der Wärme abbekommen. Das Blech ist an beiden Enden gleich warm." CR>) (T <TELL "Eine Kerbe im Blech markiert jeden sechsten Laib. Keine Familie sollte beim Abmessen herausfallen." CR>)>)
       (<VERB? SEARCH> <TELL "Unter dem Blech ist ein schmaler Sims für Krümel. Selbst für die Spatzen war ein Platz vorgesehen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-BREAD-TRAY>> <TELL "Du lässt das Brotblech liegen. Kerben im Blech zeigen, wie die Laibe abgezählt wurden." CR>)>>

<ROUTINE BT-WASH-GAUGE-F ()
 <COND (<VERB? EXAMINE> <TELL "Die runden Pegelmarken sitzen hier tiefer als an der Sonnenseite der Bibliothek." CR>)
       (<VERB? READ> <TELL "„Wenn das Wasser die Saatgutküche verlässt, prüfe es am Dachauslauf. Zähl dasselbe Rinnsal nicht zweimal.“" CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WASH-GAUGE>> <TELL "Du lässt den Pegelstab stehen. Hier liegen seine Marken tiefer als an der Sonnenseite." CR>)>>

<ROUTINE BT-SEED-SIEVE-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Loch steckt voller Wachsfaden. Durch die anderen fallen kleine Hülsen hindurch." CR>)
       (<VERB? SEARCH> <TELL "Der Pfropfen ist von der Rückseite festgenäht. Wer das gemacht hat, wollte, dass dieses Saatkorn bleibt, wo es ist." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SEED-SIEVE>> <TELL "Das Saatgutsieb bleibt hängen. Ein Loch ist absichtlich mit Wachsfaden verschlossen." CR>)>>

<ROUTINE BT-FROST-BOARD-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein flacher Nagelstrich markiert, wie hoch das Wasser kurz vor dem Frost steigt." CR>)
       (<VERB? RUB> <TELL "Unter dem Daumen hebt sich die alte Linie ab. Bei diesem Stand kann es helfen, etwas Wasser abzuleiten. Ganz ohne Wasser sterben die Wurzeln." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-FROST-BOARD>> <TELL "Du lässt das Frostbrett stehen. Ein Nagelstrich hält den Wasserstand vor dem Frost fest." CR>)>>

<ROUTINE BT-SEED-DRAWER-F ()
 <COND (<VERB? EXAMINE> <TELL "Kleine Fächer trennen Bohnen, die sich so ähnlich sehen, dass jedes Fach einen Namen bekommen hat." CR>)
       (<VERB? LOOK-INSIDE> <TELL "Das hinterste Fach ist absichtlich leer. Nirgends steht, dass du es füllen sollst." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SEED-DRAWER>> <TELL "Du lässt die Saatgutschublade, wo sie ist. Die Fächer halten die fast gleichen Bohnen auseinander." CR>)>>

<ROUTINE BT-GRAIN-SCREW-F ()
 <COND (<VERB? EXAMINE> <TELL "Am Anschlag steht RÜCKLAUF. Daneben sitzt eine raue Stelle, wo jemand versucht hat, die Schraube weiterzudrehen." CR>)
       (<VERB? TURN SPIN> <TELL "Trockene Samen rollen hinab, prallen gegen den Anschlag und bleiben liegen, ohne ins Wasser zu fallen. Er erfüllt noch seinen Zweck." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-GRAIN-SCREW>> <TELL "Du lässt die Körnerschraube eingebaut. Am alten Anschlag steht RÜCKLAUF." CR>)>>

<ROUTINE BT-WAX-CORK-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Stück gewachste Schnur ragt hervor, gerade weit genug für kleine Finger. Zum Mauerwerk gehört es wohl nicht." CR>)
       (<VERB? MOVE>
        <COND (,BT-SEED-OPEN <TELL "Du ziehst den Wachspfropfen an seiner Schnur heraus. Das Wasser findet einen Weg wieder, den es lange nicht nehmen durfte." CR>)
              (T <SETG BT-SEED-OPEN T> <TELL "Du ziehst den Wachspfropfen an seiner Schnur heraus. Das Wasser findet einen Weg wieder, den es lange nicht nehmen durfte." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WAX-CORK>> <TELL "Du lässt den Wachspfropfen in der Rinne. Ein Stück gewachste Schnur ragt heraus." CR>)>>

<ROUTINE BT-STEEPING-JAR-F ()
 <COND (<VERB? EXAMINE> <TELL "Die aufgequollenen Bohnen füllen das halbe Glas. Der Raum ist warm genug, damit sie keimen, und kühl genug, damit sie nicht verderben." CR>)
       (<VERB? SMELL> <TELL "Du riechst frische Erde. Diesen Geruch muss sich die Bibliothek gewöhnlich von draußen ausborgen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-STEEPING-JAR>> <TELL "Du lässt das Quellglas stehen. Die aufgequollenen Bohnen gehen bis zur Hälfte." CR>)>>

<ROUTINE BT-STONE-SPLITTER-F ()
 <COND (<VERB? EXAMINE> <TELL "Die untere Ecke ist abgerundet. Du kannst den Verteiler ein wenig verschieben, ohne eine der Rinnen ganz zu sperren." CR>)
       (<VERB? PUSH> <TELL "Ein schmales Rinnsal löst sich vom größeren und erreicht das kleinere Beet, ohne dem größeren alles zu nehmen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-STONE-SPLITTER>> <TELL "Du lässt den Steinverteiler liegen. An der abgerundeten Ecke kann man ihn vorsichtig verstellen." CR>)>>

<ROUTINE BT-ROOT-COMB-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Zinken sind vom frischen Grün weggekrümmt. So lassen sich eingeklemmte Wurzeln lösen, ohne sie abzuschneiden." CR>)
       (<VERB? MOVE> <TELL "Der Kamm greift einen dürren Strang und lässt einen lebenden durch. Du spürst den Unterschied im Handgelenk." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-ROOT-COMB>> <TELL "Du lässt den Wurzelkamm stehen. Die gekrümmten Zinken schonen den frischen Austrieb." CR>)>>

<ROUTINE BT-LOUVER-CORD-F ()
 <COND (<VERB? EXAMINE> <TELL "Über eine Rolle verbindet der Zug die Dachlamellen mit der Saatrinne. Ist der Ablaufkanal verstopft, könnte man die Beete damit überschwemmen." CR>)
       (<VERB? MOVE>
        <COND (<NOT ,BT-SEED-OPEN> <TELL "Du hältst inne, bevor du fest ziehst. Ohne freien Ablauf würden die kleinen Beete volllaufen. Das Wasser hat noch keinen Weg hinaus." CR>)
              (,BT-SEED-DONE <TELL "Die Lamellen kippen und Wasser fließt durch beide Rinnen. Eine trockene Fuge an der gegenüberliegenden Wand wird von unten dunkel. Von oben tropft nichts." CR>)
              (T <SETG BT-SEED-DONE T> <SCORE-UPD 3> <TELL "Die Lamellen kippen und Wasser fließt durch beide Rinnen. Eine trockene Fuge an der gegenüberliegenden Wand wird von unten dunkel. Von oben tropft nichts." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-LOUVER-CORD>> <TELL "Du lässt den Lamellenzug hängen. Seine Rolle verbindet die Dachlamellen mit der Saatrinne. Bei verstopftem Ablauf würden die Beete volllaufen." CR>)>>

<ROUTINE BT-COPPER-SPOUT-F ()
 <COND (<VERB? EXAMINE> <COND (,BT-SEED-DONE <TELL "Die Tülle summt jetzt ohne Unterbrechung. Das kleinere Beet braucht sich keine Tropfen mehr vom größeren zu borgen." CR>) (T <TELL "Das Wasser hat einen dünnen Halbmond in die untere Lippe geschliffen. Er reicht von einem Rand zum anderen." CR>)>)
       (<VERB? LISTEN> <TELL "Aus der Wand kommt ein tiefes, gleichmäßiges Geräusch. Eine Flut würde viel lauter gegen den Stein schlagen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-COPPER-SPOUT>> <TELL "Du lässt die Kupfertülle stehen. Das Wasser hat in ihre untere Lippe einen flachen Halbmond geschliffen." CR>)>>

<ROUTINE BT-SECOND-PENDULUM-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Kreidebogen sieht aus, als hätte jemand erwartet, dass jeder Fuß seinem Takt folgt." CR>)
       (<VERB? PUSH> <TELL "Du hältst das Pendel einen Moment fest. Die Kreidelinie bleibt an der Wand, obwohl du einen Schlag ausgelassen hast." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SECOND-PENDULUM>> <TELL "Du lässt das Sekundenpendel hängen. Sein Kreidebogen gibt jedem Fuß denselben Takt vor." CR>)>>

<ROUTINE BT-HALF-MINUTE-GLASS-F ()
 <COND (<VERB? EXAMINE> <TELL "Jemand hat zwei unterschiedliche Halbzeitmarken aufgemalt und beide stehen lassen." CR>)
       (<VERB? TURN SPIN> <TELL "Der Sand fällt gleich schnell, auch wenn du das Glas zu früh umdrehst. Jemand kann neu beginnen, ohne einem anderen seinen Zug wegzunehmen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-HALF-MINUTE-GLASS>> <TELL "Du lässt das Halbminutenglas stehen. Beide Halbzeitmarken sind noch lesbar." CR>)>>

<ROUTINE BT-SHADOW-CRANK-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Griff lässt sich ganz herumdrehen. Das Zählwerk greift erst, wenn du rückwärts über Mittag hinauskurbelst." CR>)
       (<VERB? TURN SPIN>
        <COND (,BT-CLOCK-RETURN <TELL "Du drehst über Mittag zurück und hörst, wie sich hinter der Mauer ein Gewicht bewegt. Die Rücklaufmarke ist ein wenig heller geworden." CR>)
              (T <SETG BT-CLOCK-RETURN T> <TELL "Du drehst über Mittag zurück und hörst, wie sich hinter der Mauer ein Gewicht bewegt. Die Rücklaufmarke ist ein wenig heller geworden." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SHADOW-CRANK>> <TELL "Du lässt die Schattenkurbel in der Führung. Wenn du sie über Mittag zurückdrehst, greift das Zählwerk." CR>)>>

<ROUTINE BT-COUNTERWEIGHT-CHAIN-F ()
 <COND (<VERB? EXAMINE> <TELL "Manche Kettenglieder sind dunkel und glatt. Dasjenige, das das Gewicht trägt, ist auf beiden Seiten blank." CR>)
       (<VERB? LISTEN> <TELL "Ein Glied legt sich nach dem anderen zurecht. Die Uhrmacherin ließ die Bewegung ganz auslaufen, bevor sie eine Sekunde zählte." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-COUNTERWEIGHT-CHAIN>> <TELL "Du lässt die Kette in der Führung. Das Glied am Gewicht ist auf beiden Seiten besonders blank." CR>)>>

<ROUTINE BT-CLOCK-CHAIR-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Kind hat einen Streifen unter das kurze Bein geklebt, damit der Sessel auf den Dielen nicht kippelt." CR>)
       (<VERB? BT-SIT> <TELL "Du setzt dich. Zum ersten Mal verlangt das nächste Ticken nichts von dir." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-CLOCK-CHAIR>> <TELL "Du lässt den Sessel stehen. Ein kleiner Streifen unter dem kurzen Bein hält ihn gerade." CR>)>>

<ROUTINE BT-INSTRUCTION-COG-F ()
 <COND (<VERB? EXAMINE> <TELL "An einer Speiche steht: ERST NACH DEM RÜCKLAUF SPANNEN. Zwischen den Zähnen für den Vorlauf ist kein Platz für das langsamere Zählen eines Kindes." CR>)
       (<VERB? LOOK-UNDER> <TELL "Wenn du die Feder jetzt spannst, trägt das zurückgekehrte Gewicht den größeren Zahn." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-INSTRUCTION-COG>> <TELL "Du lässt das Merkzahnrad eingebaut. An einer Speiche steht: ERST NACH DEM RÜCKLAUF SPANNEN." CR>)>>

<ROUTINE BT-PRACTICE-HAND-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Zeiger bewegt sich unabhängig von jeder Uhr. Die niedrige Markierung am Rand ist keine Ziffer. Dort kann er einfach ausruhen." CR>)
       (<VERB? TURN SPIN> <TELL "An dieser Stelle zeigt der Zeiger auf den Ausgang. Er gibt dir keine neue Aufgabe vor." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-PRACTICE-HAND>> <TELL "Du lässt den Übungszeiger an der Uhr. Er ist mit keinem Uhrwerk verbunden." CR>)>>

<ROUTINE BT-PAUSE-LEVER-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Hebel hat etwas Spiel. So kommt die Mechanik nach einem einzigen ausgelassenen Schlag nicht gleich zum Stillstand." CR>)
       (<VERB? MOVE> <TELL "Als du ziehst, rücken die kleinen Zähne aus. Das schwere Gewicht hält. Das Uhrwerk kann warten." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-PAUSE-LEVER>> <TELL "Du lässt den Pausenhebel an seinem Platz. Ein wenig Spiel hält das Werk beim ersten fehlenden Schlag am Laufen." CR>)>>

<ROUTINE BT-WOODEN-DRUM-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Schlagfläche ist aus Stirnholz. An einer schmalen Stelle traf der Filzhammer immer ein wenig zu spät." CR>)
       (<VERB? KNOCK> <TELL "Der Ton ist weder schneller noch lauter als das Ticken von unten. Er bleibt nur lange genug in der Luft, dass noch jemand zuhören kann." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WOODEN-DRUM>> <TELL "Du lässt die Holztrommel stehen. Eine schmale Stelle zeigt, wo der Filzhammer verspätet auftraf." CR>)>>

<ROUTINE BT-RETURN-SPRING-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Feder spannt das Merkzahnrad, sobald die Schattenkurbel das Rücklaufgewicht angehoben hat." CR>)
       (<VERB? WIND>
        <COND (<NOT ,BT-CLOCK-RETURN> <TELL "Die Feder rutscht ab. Dreh an der Gewichtstreppe die Schattenkurbel über Mittag zurück, bevor du diese Feder spannst: " THE ,BT-RETURN-SPRING ,PERIOD>)
              (,BT-CLOCK-DONE <TELL "Du spannst die Feder, bis sich die beiden Uhren nach jedem Schlag auf eine Pause einigen. Ein verspäteter Zeiger hat jetzt Zeit aufzuholen." CR>)
              (T <SETG BT-CLOCK-DONE T> <SCORE-UPD 3> <TELL "Du spannst die Feder, bis sich die beiden Uhren nach jedem Schlag auf eine Pause einigen. Ein verspäteter Zeiger hat jetzt Zeit aufzuholen." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-RETURN-SPRING>> <TELL "Du lässt die Rückholfeder eingebaut. Sie zieht das Merkzahnrad erst an, wenn die Kurbel das Rücklaufgewicht gehoben hat." CR>)>>

<ROUTINE BT-DOUBLE-DIAL-F ()
 <COND (<VERB? EXAMINE> <COND (,BT-CLOCK-DONE <TELL "Der untere Zeiger wartet lange genug, dass der obere seine Bewegung zu Ende bringt." CR>) (T <TELL "Auf einem Blatt steht FÜR DEN LESER, auf dem anderen WARTE AUF DEN PLATZ." CR>)>)
       (<VERB? READ> <TELL "Der untere Zeiger wartet am äußeren Rand auf den oberen. Du kannst beide Zeiten lesen, ohne eine für falsch erklären zu müssen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-DOUBLE-DIAL>> <TELL "Du lässt das Doppelzifferblatt hängen. Auf einer Hälfte steht FÜR DEN LESER, auf der anderen WARTE AUF DEN PLATZ." CR>)>>

<ROUTINE BT-SCRAP-BUCKET-F ()
 <COND (<VERB? EXAMINE> <TELL "Feste Stoffstücke sind nach Breite sortiert. Die Farbe spielt dabei keine Rolle." CR>)
       (<VERB? SEARCH> <TELL "Ganz unten liegt das Stück, das niemand zerschneiden wollte. Es ist um kleinere Reste gewickelt, damit sie nicht verloren gehen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SCRAP-BUCKET>> <TELL "Du lässt den Resteimer stehen. Die festen Stoffstücke darin sind nach Breite sortiert." CR>)>>

<ROUTINE BT-RAG-TABLE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BT-LINEN-RIBBON ,HERE> <TELL "Ein Leinenband liegt flach auf dem Tisch. In einer Tasche würde es kaum Platz brauchen.">)
              (T <TELL "Ein kleiner dunkler Streifen zeigt, wo auf dem Lumpentisch ein Band lag.">)>
        <TELL " Westlich sind die Papierstufen, östlich der Fadenbogen und südlich die Flickbank." CR>)>>

<ROUTINE BT-LINEN-RIBBON-F ()
 <COND (<VERB? EXAMINE> <TELL "Unter die abgenutzten Kanten ist ein zweiter Stoffstreifen gearbeitet. So musste niemand die Kanten umsäumen." CR>)
       (<VERB? RUB> <TELL "In der Mitte ist der Stoff fester als am Rand. Er könnte eine Naht abdecken, ohne ihre Falte steif zu machen." CR>)
       (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,BT-RAG-TABLE> <FSET ,BT-LINEN-RIBBON ,NDESCBIT>)
              (T <FCLEAR ,BT-LINEN-RIBBON ,NDESCBIT>)>
        <RFALSE>)>>

<ROUTINE BT-THREAD-GUIDE-F ()
 <COND (<VERB? EXAMINE> <TELL "Jemand hat an den Biegungen Pfeile angezeichnet. So kann eine Person den Faden ohne Hilfe durch die ganze Führung ziehen." CR>)
       (<VERB? MOVE> <TELL "Ein kurzes Stück alten Fadens gleitet frei durch alle Kerben. Die Führung braucht man dafür nicht auseinanderzunehmen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-THREAD-GUIDE>> <TELL "Du lässt die Fadenführung stehen. An den Biegungen zeigen Bleistiftpfeile den Weg." CR>)>>

<ROUTINE BT-PASTE-STONE-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Kleister um den Handabdruck ist fast durchsichtig. Wer hier arbeitete, strich ihn ab, ehe er das Papier fleckig machen konnte." CR>)
       (<VERB? SMELL> <TELL "Du riechst Mehl, ganz leicht süß, und die Wand nach einem Regen. Was das Dorf ernährt, kann es auch zusammenhalten." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-PASTE-STONE>> <TELL "Du lässt den Kleisterstein liegen. Um den Handabdruck ist der Kleister fast durchsichtig." CR>)>>

<ROUTINE BT-REPAIR-PRESS-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Druckplatte ist in der Mitte ausgehöhlt. So drückt sie einen alten Falz nicht platt." CR>)
       (<VERB? RAISE> <TELL "Du hebst die Presse an deinem Ende des Griffs an. Am anderen hätte jemand mit anfassen können, ohne über dich hinwegzugreifen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-REPAIR-PRESS>> <TELL "Du lässt die Flickpresse stehen. Ihre Platte hat eine Mulde zum Schutz alter Falten." CR>)>>

<ROUTINE BT-MENDING-COMB-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Zinken halten Stoff, ohne das Papier darunter zu durchstechen. Lege ein Leinenband auf den Kamm, um die breite Falte zu überbrücken." CR>)
       (<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,BT-MENDING-COMB>>
        <COND (<NOT <EQUAL? ,PRSO ,BT-LINEN-RIBBON>> <TELL "Der Stopfkamm braucht einen Stoffstreifen über der Falte. Ein Leinenband würde passen." CR>)
              (,BT-MEND-CLOTH <TELL "Der Stopfkamm hält das Leinen fest. Der leere Einband braucht genau so viel Stoff. Du hebst das Band wieder heraus. Der richtige Falz ist jetzt markiert." CR>)
              (T <SETG BT-MEND-CLOTH T> <TELL "Der Stopfkamm hält das Leinen fest. Der leere Einband braucht genau so viel Stoff. Du hebst das Band wieder heraus. Der richtige Falz ist jetzt markiert." CR>)>)
       (<VERB? RUB> <TELL "Die Zinken biegen sich und gehen sanft zurück. Sie halten Stoff fest, ohne ihn zu zerreißen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-MENDING-COMB>> <TELL "Du lässt den Stopfkamm stehen. Seine Zinken greifen den Stoff, ohne das Papier darunter zu durchstechen." CR>)>>

<ROUTINE BT-STREET-SAMPLER-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Stiche sehen wie Straßen aus. Eine wurde ein Stück zur Seite gerückt, damit sie zwei andere erreichen kann." CR>)
       (<VERB? READ> <TELL "Der kurze Stich mit dem Vermerk UMKEHREN ist wohl für jemanden gedacht, der zu Fuß unterwegs ist." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-STREET-SAMPLER>> <TELL "Du lässt die Stickkarte hängen. Ein gestickter Weg wurde verlegt, damit er zwei andere erreicht." CR>)>>

<ROUTINE BT-LOOSE-BOBBIN-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf der Spule steckt ein bisschen mehr Faden, als man von oben sehen kann." CR>)
       (<VERB? KNOCK> <TELL "Sie klappert einmal und rollt dann gegen den Anschlag. Wer sie weggelegt hat, rechnete damit, sie wieder zu brauchen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-LOOSE-BOBBIN>> <TELL "Du lässt die Garnspule liegen. Unter dem sichtbaren Faden steckt noch ein kleiner Rest." CR>)>>

<ROUTINE BT-TWO-HAND-CUSHION-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein roter und ein blauer Faden kreuzen sich. Beide sind noch gut zu sehen." CR>)
       (<VERB? RUB> <TELL "Als du auf das Kissen klopfst, bleiben zwei leichte Dellen. Keine ist tief genug, um das Kissen allein unten zu halten." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-TWO-HAND-CUSHION>> <TELL "Du lässt das Nähkissen liegen. Der rote und der blaue Faden sind auch an ihrer Kreuzung zu erkennen." CR>)>>

<ROUTINE BT-EMPTY-BINDING-F ()
 <COND (<VERB? EXAMINE> <COND (,BT-MEND-DONE <TELL "Ein Stoffstreifen hält den losen Stich fest. Für ein weiteres Blatt ist noch Platz." CR>) (T <TELL "Der unterste Stich fehlt mit Absicht. In einem Einband wie diesem kann man noch ein Blatt ergänzen." CR>)>)
       (<VERB? OPEN>
        <COND (<NOT ,BT-MEND-CLOTH> <TELL "Die ungenähte Kante geht auf und rutscht weg. Der Stoff hat nichts, woran er halten könnte." CR>)
              (,BT-MEND-DONE <TELL "Ein Stoffstreifen hält den losen Stich fest. Für ein weiteres Blatt ist noch Platz." CR>)
              (T <SETG BT-MEND-DONE T> <SCORE-UPD 3> <TELL "Der leere Einband geht so weit auf wie deine Arme. An der Naht knittert nichts. Du kannst ihn auch wieder schließen." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-EMPTY-BINDING>> <TELL "Du lässt den Einband liegen. Der unterste Stich fehlt mit Absicht, damit noch ein Blatt hineinpasst." CR>)>>

<ROUTINE BT-REPAIR-TALLY-F ()
 <COND (<VERB? EXAMINE> <TELL "Wer zuletzt hier geflickt hat, machte einen Strich für die Arbeit. Das Namensfeld blieb leer." CR>)
       (<VERB? READ> <TELL "„Ein Blatt geflickt. Es gehört weiterhin allen.“ Unter der Zeile ist Platz für einen weiteren Strich." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-REPAIR-TALLY>> <TELL "Du lässt die Flickliste hängen. Der letzte Strich steht neben einem leeren Namensfeld." CR>)>>

<ROUTINE BT-MOON-HOOK-F ()
 <COND (<VERB? EXAMINE> <TELL "Hier hing einmal ein Schirm, damit die Leute unten heraufschauen konnten, ohne geblendet zu werden." CR>)
       (<VERB? RUB> <TELL "Der Haken klappert leise, sobald der Wind dreht. Man kann von beiden Seiten daran ziehen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-MOON-HOOK>> <TELL "Du lässt den Mondhaken in der Wand. Der Schirm daran hat einst die Augen der Leute unten geschützt." CR>)>>

<ROUTINE BT-LAMP-HOOD-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Haube hat unten einen Rand, damit das letzte Licht nicht auf ein Fenster fällt." CR>)
       (<VERB? OPEN> <TELL "Du öffnest sie gerade weit genug, um es zu sehen: Der Widerschein des Himmels reicht zum Lesen, sogar ohne Lampe." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-LAMP-HOOD>> <TELL "Du lässt die Lampenhaube stehen. Der Rand hält das letzte Licht vom Fenster fern." CR>)>>

<ROUTINE BT-SASH-WEIGHT-F ()
 <COND (<VERB? EXAMINE> <TELL "Hier stand eine Warnung. Jemand hat das Wort NIEMALS wegradiert. Jetzt klingt der Satz eher nach einem Vorschlag." CR>)
       (<VERB? LISTEN> <TELL "Auf dem Weg hinunter klopft es einmal, auf dem Weg hinauf zweimal. Das erste Klopfen warnt, dass sich die Himmelsklappe öffnen lässt." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SASH-WEIGHT>> <TELL "Du lässt das Fenstergewicht hängen. Jemand hat das Wort NIEMALS aus der Warnung gestrichen." CR>)>>

<ROUTINE BT-WATCHMANS-PAD-F ()
 <COND (<VERB? EXAMINE> <TELL "Statt Besucher zu zählen, hat jemand notiert, wie lange sie geblieben sind und an welchen Stellen sie innehielten." CR>)
       (<VERB? READ> <TELL "„Klopfe im Glockengang an die Lamellenglocke. Warte, bis beide Schläge verklungen sind, und senke den Filzschutz. Öffne dann die Himmelsklappe im Himmelshof, damit die Kinder auf der Straße etwas sehen.“" CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WATCHMANS-PAD>> <TELL "Du lässt den Wachblock offen liegen. Darin stehen Aufenthalte und Pausen, keine Besucherzahlen." CR>)>>

<ROUTINE BT-LOUVER-BELL-F ()
 <COND (<VERB? EXAMINE> <TELL "Wenn du an die Glocke klopfst, antwortet das Holzgestell mit zwei getrennten Schlägen." CR>)
       (<VERB? KNOCK RING>
        <COND (,BT-ROOF-HEARD <TELL "Zwei deutliche Schläge ziehen hinunter durchs Dorf. Nach dem zweiten hat jemand noch Zeit, sich umzudrehen und zuzuhören." CR>)
              (T <SETG BT-ROOF-HEARD T> <TELL "Zwei deutliche Schläge ziehen hinunter durchs Dorf. Nach dem zweiten hat jemand noch Zeit, sich umzudrehen und zuzuhören." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-LOUVER-BELL>> <TELL "Du lässt die Lamellenglocke hängen. Die hölzerne Halterung lässt nach dem Klopfen zwei Schläge mit Abstand hören." CR>)>>

<ROUTINE BT-BELL-GUARD-F ()
 <COND (<VERB? EXAMINE>
        <COND (,BT-ROOF-GUARD <TELL "Jetzt liegt der Filz am Rand an. Der Glockenton ist dadurch weicher." CR>)
              (T <TELL "Der Schutz steht hoch genug, um den Klang durchzulassen. Du kannst ihn senken, ohne die Glocke zu berühren." CR>)>)
       (<VERB? LOWER>
        <COND (<NOT ,BT-ROOF-HEARD> <TELL "Du könntest ihn senken. Die Leute unten müssen aber erst beide Schläge hören." CR>)
              (,BT-ROOF-GUARD <TELL "Der Filz liegt schon am Rand an." CR>)
              (T <SETG BT-ROOF-GUARD T> <TELL "Du senkst den Schutz, bis das Läuten leise wird. Es klingt die Straße entlang, ohne die Häuser zu wecken, in denen das Licht schon aus ist." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-BELL-GUARD>> <TELL "Der Schutz hängt an einem Scharnier neben der Glocke. Senken kannst du ihn, mitnehmen nicht." CR>)>>

<ROUTINE BT-NIGHT-RAIL-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Biegung ist älter als das gerade Bronzestück, das jemand daraufgesetzt hat." CR>)
       (<VERB? RUB> <TELL "Du ertastest zwei Reparaturen, die nicht ineinander übergehen. Die alte Biegung hat sich nie geradestrecken müssen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-NIGHT-RAIL>> <TELL "Du lässt das Nachtgeländer stehen. Die Biegung ist älter als das gerade Bronzestück." CR>)>>

<ROUTINE BT-SKY-SHUTTER-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <COND (<FSET? ,BT-SKY-SHUTTER ,OPENBIT>
               <TELL "Hinter der offenen Klappe zieht sich ein breiter Lichtstreifen die Wand hinab zum Markt." CR>)
              (<AND ,BT-ROOF-HEARD ,BT-ROOF-GUARD>
               <TELL "Die Klappe schwingt zum Markt hin auf. Die Glocke hat geklungen und der Schutz ist unten. Du kannst sie öffnen." CR>)
              (T <TELL "Die Klappe schwingt zum Markt hin. Warte auf die zwei Glockenschläge, damit das Licht unten niemanden überrascht." CR>)>)
       (<VERB? OPEN>
        <COND (<NOT <AND ,BT-ROOF-HEARD ,BT-ROOF-GUARD>> <TELL "Die Klappe lässt sich erst leise öffnen, wenn die Glocke geklungen hat und der Filzschutz unten ist." CR>)
              (<FSET? ,BT-SKY-SHUTTER ,OPENBIT>
               <TELL "Der breite Lichtfleck gleitet immer noch in die engen Gassen hinunter." CR>)
              (T <SETG BT-ROOF-DONE T> <SCORE-UPD 3> <FSET ,BT-SKY-SHUTTER ,OPENBIT>
                 <TELL "Du öffnest die Klappe. Ein breites Stück Licht gleitet an der Wand hinab. Auch wer in einer schmalen Gasse wartet, kann ihm folgen." CR>
                 <BT-UPDATE-WINDOW> <RTRUE>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,BT-SKY-SHUTTER ,OPENBIT>
               <FCLEAR ,BT-SKY-SHUTTER ,OPENBIT>
               <TELL "Die Klappe klappt nach innen. Ihr Schatten deckt das letzte Licht ab." CR>
               <BT-UPDATE-WINDOW> <RTRUE>)
              (T <TELL "Die Klappe ist schon geschlossen." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SKY-SHUTTER>>
        <TELL "Die Klappe hängt über dem Markt an einem Scharnier. Sie lässt sich schwenken und bleibt an der Wand." CR>)>>

<ROUTINE BT-CLEAR-SLATE-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Kratzer zeigen einen hellen Stern und alles, was rings um ihn zu sehen ist." CR>)
       (<VERB? RUB> <TELL "Du reibst die Spuren einer fremden Hand ab. Ein bisschen mehr Himmel wird sichtbar, ohne dass jemand einen weiteren Strich ritzen muss." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-CLEAR-SLATE>> <TELL "Du lässt die Schiefertafel stehen. Die Kratzer zeigen einen hellen Stern und seine Umgebung." CR>)>>

<ROUTINE BT-WALL-MIRROR-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,BT-SKY-SHUTTER ,OPENBIT> <TELL "Der Dachspiegel wirft das Licht jetzt beinahe waagerecht bis zu den Bewohnern der tiefsten Fenster." CR>)
              (T <TELL "Am Rahmen ist kein Name eingraviert. Im Lot ist ein tiefer Daumenabdruck, wo jemand den Spiegel festgehalten hat." CR>)>
        <COND (,BT-MIRROR-DOWN <TELL "Der blanke Fuß steht in einer Kerbe mit der Aufschrift NIEDRIGES LEIHFENSTER." CR>)
              (T <TELL "Unter der jetzigen Kerbe ist eine flachere." CR>)>)
       (<VERB? TURN SPIN>
        <COND (,BT-MIRROR-DOWN
               <SETG BT-MIRROR-DOWN <>>
               <TELL "Du drehst den Spiegel bis zur alten oberen Marke zurück. Das niedrige Fenster wird wieder dunkel." CR>)
              (T <SETG BT-MIRROR-DOWN T>
                 <TELL "Du stellst ihn flacher. Die entferntesten Fenster sehen immer noch klein aus, liegen jetzt aber im Licht vor dir." CR>
                 <TELL "Ein heller Strich zeigt die kleinen Stufen hinunter." CR>)>
        <BT-UPDATE-WINDOW>
        <RTRUE>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WALL-MIRROR>> <TELL "Du lässt den Wandspiegel hängen. Im Lot ist ein tiefer Daumenabdruck, aber auf dem Rahmen steht kein Name." CR>)>>

<ROUTINE BT-NIGHT-LIST-F ()
 <COND (<VERB? EXAMINE> <TELL "Zwei ganz verschiedene Hände haben den Titel geschrieben: WAS EIN FENSTER SEHEN KANN." CR>)
       (<VERB? READ> <TELL "„Behalte neues Licht nicht für dich, wenn ein Fenster noch danach sucht.“ Hinter dem Wort neues wechselt die Handschrift." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-NIGHT-LIST>> <TELL "Du lässt die Nachtliste liegen. WAS EIN FENSTER SEHEN KANN steht darauf, in zwei verschiedenen Handschriften." CR>)>>

<ROUTINE BT-DISTRICT-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,TERRACE>
        <CHOICE "bt.annex.entry.6" "Weiter: Mondkehre" "osten" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,FOLDING>
        <CHOICE "bt.annex.entry.4" "Weiter: Obergeschoss" "osten" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.entry.5" "Weiter: Papierstufen" "süden" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BASIN>
        <CHOICE "bt.annex.entry.3" "Weiter: Wassertreppe" "norden" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,LENDING>
        <CHOICE "bt.annex.entry.1" "Weiter: Zeugenvorhalle" "westen" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.entry.2" "Weiter: Mehltreppe" "hinab" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-WITNESS-PORCH>
        <CHOICE "bt.annex.1.1.inspect" "Namensgestell untersuchen" "untersuche Namensgestell" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.1.try" "Namensgestell durchsuchen" "durchsuche Namensgestell" ,CHOICE-INTERACT 73>
        <COND (<HELD? ,BT-OPEN-TAG>
               <CHOICE "bt.annex.ivo.rack" "Das Ahornschild ins Namensgestell stecken" "stecke Ahornschild in Namensgestell" ,CHOICE-INTERACT 75>)
              (<IN? ,BT-IVO ,HERE>
               <CHOICE "bt.annex.ivo.porch" "Mit Ivo sprechen" "rede mit Ivo" ,CHOICE-INTERACT 74>)>
        <CHOICE "bt.annex.1.1.south" "Weiter: Abschreibnische" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.1.west" "Weiter: Antragsnische" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.1.east" "Weiter: Ausleihhalle" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-COPYING-ALCOVE>
        <CHOICE "bt.annex.1.2.inspect" "Durchschreibebuch untersuchen" "untersuche Durchschreibebuch" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.2.try" "Unter das Durchschreibebuch schauen" "schau unter Durchschreibebuch" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.1.2.north" "Weiter: Zeugenvorhalle" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.2.south" "Weiter: Schreiberstufe" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.2.west" "Weiter: Zeugenleiste" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SCRIBES-STEP>
        <CHOICE "bt.annex.1.3.inspect" "Kinderhocker untersuchen" "untersuche Kinderhocker" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.3.try" "Kinderhocker berühren" "berühre Kinderhocker" ,CHOICE-INTERACT 73>
        <COND (<IN? ,BT-OPEN-TAG ,BT-SHORT-STOOL>
               <CHOICE "bt.annex.ivo.sit" "Auf den Kinderhocker setzen" "setz dich auf Kinderhocker" ,CHOICE-INTERACT 74>)>
        <COND (<IN? ,BT-IVO ,HERE>
               <CHOICE "bt.annex.ivo.step" "Mit Ivo sprechen" "rede mit Ivo" ,CHOICE-INTERACT 76>)>
        <CHOICE "bt.annex.1.3.north" "Weiter: Abschreibnische" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.3.south" "Weiter: Registerbrücke" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.3.west" "Weiter: Blattkehre" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-INDEX-BRIDGE>
        <CHOICE "bt.annex.1.4.inspect" "Doppelregister untersuchen" "untersuche Doppelregister" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.4.try" "Doppelregister drehen" "drehe Doppelregister" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.1.4.north" "Weiter: Schreiberstufe" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.4.west" "Weiter: Wartebank" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PETITION-NICHE>
        <CHOICE "bt.annex.1.5.inspect" "Bittschrift untersuchen" "untersuche Bittschrift" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.5.try" "Bittschrift lesen" "lies Bittschrift" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.1.5.east" "Weiter: Zeugenvorhalle" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.5.south" "Weiter: Zeugenleiste" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.5.west" "Weiter: Siegelgang" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-WITNESS-RAIL>
        <CHOICE "bt.annex.1.6.inspect" "Zählperlen untersuchen" "untersuche Zählperlen" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.6.try" "Zählperlen drücken" "drücke Zählperlen" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.1.6.east" "Weiter: Abschreibnische" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.6.north" "Weiter: Antragsnische" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.6.south" "Weiter: Blattkehre" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.6.west" "Weiter: Zeugentisch" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PAGE-TURN>
        <CHOICE "bt.annex.1.7.inspect" "Klappablage untersuchen" "untersuche Klappablage" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.7.try" "Klappablage senken" "senke Klappablage" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.1.7.east" "Weiter: Schreiberstufe" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.7.north" "Weiter: Zeugenleiste" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.7.south" "Weiter: Wartebank" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.7.west" "Weiter: Siegelabsatz" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-APPEALS-SEAT>
        <COND (<OR <IN? ,BT-WAITING-CUSHION ,HERE> <HELD? ,BT-WAITING-CUSHION>>
               <CHOICE "bt.annex.1.8.inspect" "Sitzkissen untersuchen" "untersuche Sitzkissen" ,CHOICE-INVESTIGATE 76>
               <CHOICE "bt.annex.1.8.try" "Sitzkissen abtasten" "berühre Sitzkissen" ,CHOICE-INTERACT 73>)>
        <CHOICE "bt.annex.1.8.east" "Weiter: Registerbrücke" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.8.north" "Weiter: Blattkehre" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SEAL-PASSAGE>
        <CHOICE "bt.annex.1.9.inspect" "Siegelrohling untersuchen" "untersuche Siegelrohling" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.9.try" "Am Siegelrohling lauschen" "höre Siegelrohling" ,CHOICE-INTERACT 73>
        <COND (<AND T <NOT ,BT-WITNESS-LIFT>> <CHOICE "bt.annex.1.9.witness-lift" "Siegelrohling anheben" "hebe Siegelrohling" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.1.9.east" "Weiter: Antragsnische" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.9.south" "Weiter: Zeugentisch" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-WITNESS-DESK>
        <CHOICE "bt.annex.1.10.inspect" "Blindstempel untersuchen" "untersuche Blindstempel" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,BT-WITNESS-LIFT <NOT ,BT-WITNESS-DONE>> <CHOICE "bt.annex.1.10.witness-done" "Blindstempel drücken" "drücke Blindstempel" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.1.10.east" "Weiter: Zeugenleiste" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.10.north" "Weiter: Siegelgang" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.10.south" "Weiter: Siegelabsatz" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SEAL-LANDING>
        <CHOICE "bt.annex.1.11.inspect" "Rückgabeschild untersuchen" "untersuche Rückgabeschild" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.11.try" "Rückgabeschild lesen" "lies Rückgabeschild" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.1.11.east" "Weiter: Blattkehre" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.11.north" "Weiter: Zeugentisch" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,BT-WITNESS-DONE <CHOICE "bt.annex.1.11.up" "Weiter: Tagestrommel" "hinauf" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-FLOUR-STAIR>
        <CHOICE "bt.annex.2.1.inspect" "Mehlgeländer untersuchen" "untersuche Mehlgeländer" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.1.try" "Mehlgeländer berühren" "berühre Mehlgeländer" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.1.east" "Weiter: Teigkammer" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.1.south" "Weiter: Glutablage" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.1.up" "Weiter: Ausleihhalle" "hinauf" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-DOUGH-ROOM>
        <CHOICE "bt.annex.2.2.inspect" "Teigschüssel untersuchen" "untersuche Teigschüssel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.2.try" "In die Teigschüssel schauen" "schau in Teigschüssel" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.2.west" "Weiter: Mehltreppe" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.2.east" "Weiter: Fliesenschrank" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.2.south" "Weiter: Brotgang" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-EMBER-SHELF>
        <CHOICE "bt.annex.2.3.inspect" "Glutrechen untersuchen" "untersuche Glutrechen" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.3.try" "Am Glutrechen ziehen" "ziehe an Glutrechen" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.3.north" "Weiter: Mehltreppe" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.3.east" "Weiter: Brotgang" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.3.south" "Weiter: Ausgebrannter Ofen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-TILE-LOCKER>
        <COND (<OR <HELD? ,BT-PROOF-TILE> <IN? ,BT-PROOF-TILE ,HERE>> <CHOICE "bt.annex.2.4.inspect" "Gärfliese untersuchen" "untersuche Gärfliese" ,CHOICE-INVESTIGATE 76> <CHOICE "bt.annex.2.4.try" "An die Gärfliese klopfen" "klopfe an Gärfliese" ,CHOICE-INTERACT 73> <COND (<IN? ,BT-PROOF-TILE ,HERE> <CHOICE "bt.annex.2.4.take" "Gärfliese mitnehmen" "nimm Gärfliese" ,CHOICE-PROGRESS 96>)>)>
        <CHOICE "bt.annex.2.4.west" "Weiter: Teigkammer" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.4.south" "Weiter: Gärabsatz" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-LOAF-WALK>
        <CHOICE "bt.annex.2.5.inspect" "Brotschieber untersuchen" "untersuche Brotschieber" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.5.try" "Brotschieber anheben" "hebe Brotschieber" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.5.north" "Weiter: Teigkammer" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.5.west" "Weiter: Glutablage" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.5.east" "Weiter: Gärabsatz" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.5.south" "Weiter: Gemeinschaftsofen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-OVERBURNT-OVEN>
        <CHOICE "bt.annex.2.6.inspect" "Ofenrost untersuchen" "untersuche Ofenrost" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.6.try" "An den Ofenrost klopfen" "klopfe an Ofenrost" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.6.north" "Weiter: Glutablage" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.6.east" "Weiter: Gemeinschaftsofen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PROOF-LANDING>
        <CHOICE "bt.annex.2.7.inspect" "Gärtuch untersuchen" "untersuche Gärtuch" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.7.try" "Am Gärtuch riechen" "rieche an Gärtuch" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.7.north" "Weiter: Fliesenschrank" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.7.west" "Weiter: Brotgang" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.7.south" "Weiter: Ofenbuch" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.7.east" "Weiter: Brothof" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-COMMON-OVEN>
        <CHOICE "bt.annex.2.8.inspect" "Topfuntersetzer untersuchen" "untersuche Topfuntersetzer" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.8.try" "Topfuntersetzer berühren" "berühre Topfuntersetzer" ,CHOICE-INTERACT 73>
        <COND (<AND <HELD? ,BT-PROOF-TILE> <NOT ,BT-HEAT-DONE>> <CHOICE "bt.annex.2.8.heat-done" "Die Gärfliese auf den Topfuntersetzer legen" "lege Gärfliese auf Topfuntersetzer" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.2.8.north" "Weiter: Brotgang" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.8.west" "Weiter: Ausgebrannter Ofen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.8.east" "Weiter: Ofenbuch" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-OVEN-LEDGER>
        <CHOICE "bt.annex.2.9.inspect" "Wärmebuch untersuchen" "untersuche Wärmebuch" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.9.try" "Wärmebuch lesen" "lies Wärmebuch" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.9.north" "Weiter: Gärabsatz" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.9.west" "Weiter: Gemeinschaftsofen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.9.east" "Weiter: Siebfenster" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PANNING-WINDOW>
        <CHOICE "bt.annex.2.10.inspect" "Mehlsieb untersuchen" "untersuche Mehlsieb" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.10.try" "An das Mehlsieb klopfen" "klopfe an Mehlsieb" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.10.west" "Weiter: Ofenbuch" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.10.north" "Weiter: Brothof" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-BREAD-COURT>
        <CHOICE "bt.annex.2.11.inspect" "Brotblech untersuchen" "untersuche Brotblech" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.11.try" "Brotblech durchsuchen" "durchsuche Brotblech" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.11.south" "Weiter: Siebfenster" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.11.west" "Weiter: Gärabsatz" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,BT-HEAT-DONE <CHOICE "bt.annex.2.11.up" "Weiter: Dachauslauf" "hinauf" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-WATER-STAIR>
        <CHOICE "bt.annex.3.1.inspect" "Pegelstab untersuchen" "untersuche Pegelstab" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.1.try" "Pegelstab lesen" "lies Pegelstab" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.1.east" "Weiter: Siebhof" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.1.south" "Weiter: Trockenes Becken" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-STRAINER-COURT>
        <CHOICE "bt.annex.3.2.inspect" "Saatgutsieb untersuchen" "untersuche Saatgutsieb" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.2.try" "Saatgutsieb durchsuchen" "durchsuche Saatgutsieb" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.2.west" "Weiter: Wassertreppe" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.2.east" "Weiter: Gewächshauswinkel" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.2.south" "Weiter: Saatgutküche" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-GREENHOUSE-FOLD>
        <CHOICE "bt.annex.3.3.inspect" "Frostbrett untersuchen" "untersuche Frostbrett" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.3.try" "Frostbrett berühren" "berühre Frostbrett" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.3.west" "Weiter: Siebhof" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.3.east" "Weiter: Erstes Beet" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-FIRST-PLOT>
        <CHOICE "bt.annex.3.4.inspect" "Saatgutschublade untersuchen" "untersuche Saatgutschublade" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.4.try" "In die Saatgutschublade schauen" "schau in Saatgutschublade" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.4.west" "Weiter: Gewächshauswinkel" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.4.south" "Weiter: Ventilstufe" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-VALVE-STEP>
        <CHOICE "bt.annex.3.5.inspect" "Körnerschraube untersuchen" "untersuche Körnerschraube" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.5.try" "Körnerschraube drehen" "drehe Körnerschraube" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.5.north" "Weiter: Erstes Beet" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.5.west" "Weiter: Ablaufkanal" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-TAILRACE>
        <CHOICE "bt.annex.3.6.inspect" "Wachspfropfen untersuchen" "untersuche Wachspfropfen" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,BT-SEED-OPEN>> <CHOICE "bt.annex.3.6.seed-open" "Am Wachspfropfen ziehen" "ziehe an Wachspfropfen" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.3.6.east" "Weiter: Ventilstufe" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.6.west" "Weiter: Saatgutküche" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SEED-KITCHEN>
        <CHOICE "bt.annex.3.7.inspect" "Quellglas untersuchen" "untersuche Quellglas" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.7.try" "Am Quellglas riechen" "rieche an Quellglas" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.7.east" "Weiter: Ablaufkanal" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.7.north" "Weiter: Siebhof" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.7.south" "Weiter: Doppelrinne" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PARALLEL-RILL>
        <CHOICE "bt.annex.3.8.inspect" "Steinverteiler untersuchen" "untersuche Steinverteiler" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.8.try" "Steinverteiler drücken" "drücke Steinverteiler" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.8.north" "Weiter: Saatgutküche" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.8.west" "Weiter: Nesselgang" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.8.south" "Weiter: Dachauslauf" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-NETTLE-WALK>
        <CHOICE "bt.annex.3.9.inspect" "Wurzelkamm untersuchen" "untersuche Wurzelkamm" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.9.try" "Am Wurzelkamm ziehen" "ziehe an Wurzelkamm" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.9.east" "Weiter: Doppelrinne" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.9.south" "Weiter: Regenablage" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-RAIN-SHELF>
        <CHOICE "bt.annex.3.10.inspect" "Lamellenzug untersuchen" "untersuche Lamellenzug" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,BT-SEED-OPEN <NOT ,BT-SEED-DONE>> <CHOICE "bt.annex.3.10.seed-done" "Am Lamellenzug ziehen" "ziehe an Lamellenzug" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.3.10.north" "Weiter: Nesselgang" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.10.east" "Weiter: Dachauslauf" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-ROOF-OUTLET>
        <CHOICE "bt.annex.3.11.inspect" "Kupfertülle untersuchen" "untersuche Kupfertülle" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.11.try" "An der Kupfertülle lauschen" "höre Kupfertülle" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.11.west" "Weiter: Regenablage" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.11.north" "Weiter: Doppelrinne" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,BT-HEAT-DONE <CHOICE "bt.annex.3.11.down" "Weiter: Brothof" "hinab" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-SECOND-FLOOR>
        <CHOICE "bt.annex.4.1.inspect" "Sekundenpendel untersuchen" "untersuche Sekundenpendel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.1.try" "Sekundenpendel drücken" "drücke Sekundenpendel" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.1.south" "Weiter: Zwischenabsatz" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.1.east" "Weiter: Gewichtstreppe" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.1.west" "Weiter: Faltzimmer" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-HALF-LANDING>
        <CHOICE "bt.annex.4.2.inspect" "Halbminutenglas untersuchen" "untersuche Halbminutenglas" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.2.try" "Halbminutenglas drehen" "drehe Halbminutenglas" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.2.north" "Weiter: Obergeschoss" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.2.south" "Weiter: Waagebalken" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.2.east" "Weiter: Warteplatz" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-WEIGHT-STAIR>
        <CHOICE "bt.annex.4.3.inspect" "Schattenkurbel untersuchen" "untersuche Schattenkurbel" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,BT-CLOCK-RETURN>> <CHOICE "bt.annex.4.3.clock-return" "Schattenkurbel drehen" "drehe Schattenkurbel" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.4.3.west" "Weiter: Obergeschoss" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.3.south" "Weiter: Warteplatz" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-WEIGH-BEAM>
        <CHOICE "bt.annex.4.4.inspect" "Gegengewichtskette untersuchen" "untersuche Gegengewichtskette" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.4.try" "An der Gegengewichtskette lauschen" "höre Gegengewichtskette" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.4.north" "Weiter: Zwischenabsatz" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.4.east" "Weiter: Schlüsselablage" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SLOW-SEAT>
        <CHOICE "bt.annex.4.5.inspect" "Uhrensessel untersuchen" "untersuche Uhrensessel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.5.try" "In den Uhrensessel setzen" "setz dich auf Uhrensessel" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.5.west" "Weiter: Zwischenabsatz" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.5.north" "Weiter: Gewichtstreppe" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.5.south" "Weiter: Schlüsselablage" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.5.east" "Weiter: Übungsuhr" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-KEY-SHELF>
        <CHOICE "bt.annex.4.6.inspect" "Merkzahnrad untersuchen" "untersuche Merkzahnrad" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.6.try" "Unter das Merkzahnrad schauen" "schau unter Merkzahnrad" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.6.west" "Weiter: Waagebalken" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.6.north" "Weiter: Warteplatz" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.6.south" "Weiter: Minutenrahmen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.6.east" "Weiter: Tagestrommel" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PRACTICE-FACE>
        <CHOICE "bt.annex.4.7.inspect" "Übungszeiger untersuchen" "untersuche Übungszeiger" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.7.try" "Übungszeiger drehen" "drehe Übungszeiger" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.7.west" "Weiter: Warteplatz" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.7.south" "Weiter: Tagestrommel" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-MINUTE-FRAME>
        <CHOICE "bt.annex.4.8.inspect" "Pausenhebel untersuchen" "untersuche Pausenhebel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.8.try" "Am Pausenhebel ziehen" "ziehe an Pausenhebel" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.8.north" "Weiter: Schlüsselablage" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.8.east" "Weiter: Aufziehkammer" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-DAY-DRUM>
        <CHOICE "bt.annex.4.9.inspect" "Holztrommel untersuchen" "untersuche Holztrommel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.9.try" "An die Holztrommel klopfen" "klopfe an Holztrommel" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.9.west" "Weiter: Schlüsselablage" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.9.north" "Weiter: Übungsuhr" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.9.south" "Weiter: Aufziehkammer" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,BT-WITNESS-DONE <CHOICE "bt.annex.4.9.down" "Weiter: Siegelabsatz" "hinab" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-WIND-ROOM>
        <CHOICE "bt.annex.4.10.inspect" "Rückholfeder untersuchen" "untersuche Rückholfeder" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,BT-CLOCK-RETURN <NOT ,BT-CLOCK-DONE>> <CHOICE "bt.annex.4.10.clock-done" "Rückholfeder spannen" "spanne Rückholfeder" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.4.10.west" "Weiter: Minutenrahmen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.10.north" "Weiter: Tagestrommel" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.10.east" "Weiter: Offene Zifferblätter" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-OPEN-DIALS>
        <CHOICE "bt.annex.4.11.inspect" "Doppelzifferblatt untersuchen" "untersuche Doppelzifferblatt" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.11.try" "Doppelzifferblatt lesen" "lies Doppelzifferblatt" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.11.west" "Weiter: Aufziehkammer" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SCRAP-STEPS>
        <CHOICE "bt.annex.5.1.inspect" "Resteimer untersuchen" "untersuche Resteimer" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.1.try" "Resteimer durchsuchen" "durchsuche Resteimer" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.1.east" "Weiter: Lumpentisch" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.1.north" "Weiter: Faltzimmer" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-RAG-TABLE>
        <COND (<OR <HELD? ,BT-LINEN-RIBBON> <IN? ,BT-LINEN-RIBBON ,HERE>> <CHOICE "bt.annex.5.2.inspect" "Leinenband untersuchen" "untersuche Leinenband" ,CHOICE-INVESTIGATE 76> <CHOICE "bt.annex.5.2.try" "Leinenband berühren" "berühre Leinenband" ,CHOICE-INTERACT 73> <COND (<IN? ,BT-LINEN-RIBBON ,HERE> <CHOICE "bt.annex.5.2.take" "Leinenband mitnehmen" "nimm Leinenband" ,CHOICE-PROGRESS 96>)>)>
        <CHOICE "bt.annex.5.2.west" "Weiter: Papierstufen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.2.east" "Weiter: Fadenbogen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.2.south" "Weiter: Flickbank" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-THREAD-ARCH>
        <CHOICE "bt.annex.5.3.inspect" "Fadenführung untersuchen" "untersuche Fadenführung" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.3.try" "An der Fadenführung ziehen" "ziehe an Fadenführung" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.3.west" "Weiter: Lumpentisch" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.3.south" "Weiter: Kleisterecke" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PASTE-CORNER>
        <CHOICE "bt.annex.5.4.inspect" "Kleisterstein untersuchen" "untersuche Kleisterstein" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.4.try" "Am Kleisterstein riechen" "rieche an Kleisterstein" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.4.north" "Weiter: Fadenbogen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.4.east" "Weiter: Schmale Presse" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.4.south" "Weiter: Kartenflickerei" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-NARROW-PRESS>
        <CHOICE "bt.annex.5.5.inspect" "Flickpresse untersuchen" "untersuche Flickpresse" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.5.try" "Flickpresse anheben" "hebe Flickpresse" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.5.west" "Weiter: Kleisterecke" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.5.south" "Weiter: Stopfnische" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-DARNING-BAY>
        <CHOICE "bt.annex.5.6.inspect" "Stopfkamm untersuchen" "untersuche Stopfkamm" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.6.try" "Stopfkamm berühren" "berühre Stopfkamm" ,CHOICE-INTERACT 73>
        <COND (<AND <HELD? ,BT-LINEN-RIBBON> <NOT ,BT-MEND-CLOTH>> <CHOICE "bt.annex.5.6.mend-cloth" "Das Leinenband auf den Stopfkamm legen" "lege Leinenband auf Stopfkamm" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.5.6.north" "Weiter: Schmale Presse" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.6.west" "Weiter: Kartenflickerei" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-MAP-DARN>
        <CHOICE "bt.annex.5.7.inspect" "Stickkarte untersuchen" "untersuche Stickkarte" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.7.try" "Stickkarte lesen" "lies Stickkarte" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.7.east" "Weiter: Stopfnische" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.7.north" "Weiter: Kleisterecke" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.7.west" "Weiter: Garnkehre" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-YARN-TURN>
        <CHOICE "bt.annex.5.8.inspect" "Garnspule untersuchen" "untersuche Garnspule" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.8.try" "An die Garnspule klopfen" "klopfe an Garnspule" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.8.east" "Weiter: Kartenflickerei" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.8.north" "Weiter: Flickbank" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.8.west" "Weiter: Schranksims" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-MENDERS-SEAT>
        <CHOICE "bt.annex.5.9.inspect" "Nähkissen untersuchen" "untersuche Nähkissen" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.9.try" "Nähkissen abtasten" "berühre Nähkissen" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.9.south" "Weiter: Garnkehre" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.9.west" "Weiter: Letzte Naht" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.9.north" "Weiter: Lumpentisch" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-LAST-SEAM>
        <CHOICE "bt.annex.5.10.inspect" "Bucheinband untersuchen" "untersuche Bucheinband" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,BT-MEND-CLOTH <NOT ,BT-MEND-DONE>> <CHOICE "bt.annex.5.10.mend-done" "Bucheinband öffnen" "öffne Bucheinband" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.5.10.east" "Weiter: Flickbank" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.10.south" "Weiter: Schranksims" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-CABINET-LEDGE>
        <CHOICE "bt.annex.5.11.inspect" "Flickliste untersuchen" "untersuche Flickliste" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.11.try" "Flickliste lesen" "lies Flickliste" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.11.north" "Weiter: Letzte Naht" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.11.east" "Weiter: Garnkehre" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,BT-MEND-DONE <CHOICE "bt.annex.5.11.up" "Weiter: Letzter Sims" "hinauf" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-MOON-TURN>
        <CHOICE "bt.annex.6.1.inspect" "Mondhaken untersuchen" "untersuche Mondhaken" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.1.try" "Mondhaken berühren" "berühre Mondhaken" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.1.south" "Weiter: Dachunterstand" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.1.west" "Weiter: Leseterrasse" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-ROOF-SHELTER>
        <CHOICE "bt.annex.6.2.inspect" "Lampenhaube untersuchen" "untersuche Lampenhaube" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.2.try" "Lampenhaube öffnen" "öffne Lampenhaube" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.2.north" "Weiter: Mondkehre" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.2.east" "Weiter: Dachlüftung" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.2.south" "Weiter: Brüstungsecke" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-HIGH-VENT>
        <CHOICE "bt.annex.6.3.inspect" "Fenstergewicht untersuchen" "untersuche Fenstergewicht" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.3.try" "Am Fenstergewicht lauschen" "höre Fenstergewicht" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.3.west" "Weiter: Dachunterstand" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.3.east" "Weiter: Abendwache" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-DUSK-WATCH>
        <CHOICE "bt.annex.6.4.inspect" "Wachblock untersuchen" "untersuche Wachblock" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.4.try" "Wachblock lesen" "lies Wachblock" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.4.west" "Weiter: Dachlüftung" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.4.south" "Weiter: Glockengang" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-BELL-WALK>
        <CHOICE "bt.annex.6.5.inspect" "Lamellenglocke untersuchen" "untersuche Lamellenglocke" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,BT-ROOF-HEARD>> <CHOICE "bt.annex.6.5.roof-heard" "An die Lamellenglocke klopfen" "klopfe an Lamellenglocke" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.6.5.north" "Weiter: Abendwache" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.5.west" "Weiter: Wachkoje" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.5.south" "Weiter: Geschichtenwand" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-GUARD-COT>
        <CHOICE "bt.annex.6.6.inspect" "Glockenschutz untersuchen" "untersuche Glockenschutz" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,BT-ROOF-HEARD <NOT ,BT-ROOF-GUARD>> <CHOICE "bt.annex.6.6.roof-guard" "Glockenschutz senken" "senke Glockenschutz" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.6.6.east" "Weiter: Glockengang" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.6.west" "Weiter: Brüstungsecke" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PARAPET-CORNER>
        <CHOICE "bt.annex.6.7.inspect" "Nachtgeländer untersuchen" "untersuche Nachtgeländer" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.7.try" "Nachtgeländer berühren" "berühre Nachtgeländer" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.7.east" "Weiter: Wachkoje" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.7.north" "Weiter: Dachunterstand" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.7.south" "Weiter: Himmelshof" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-WHOLE-SKY-COURT>
        <CHOICE "bt.annex.6.8.inspect" "Himmelsklappe untersuchen" "untersuche Himmelsklappe" ,CHOICE-INVESTIGATE 76>
        <COND (<AND <AND ,BT-ROOF-HEARD ,BT-ROOF-GUARD> <NOT ,BT-ROOF-DONE>> <CHOICE "bt.annex.6.8.roof-done" "Himmelsklappe öffnen" "öffne Himmelsklappe" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.6.8.north" "Weiter: Brüstungsecke" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.8.east" "Weiter: Sternenablage" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-STAR-SHELF>
        <CHOICE "bt.annex.6.9.inspect" "Schiefertafel untersuchen" "untersuche Schiefertafel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.9.try" "Schiefertafel berühren" "berühre Schiefertafel" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.9.west" "Weiter: Himmelshof" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.9.east" "Weiter: Geschichtenwand" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-STORY-WALL>
        <CHOICE "bt.annex.6.10.inspect" "Wandspiegel untersuchen" "untersuche Wandspiegel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.10.try" "Wandspiegel drehen" "drehe Wandspiegel" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.10.west" "Weiter: Sternenablage" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.10.north" "Weiter: Glockengang" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.10.south" "Weiter: Letzter Sims" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-LAST-LEDGE>
        <CHOICE "bt.annex.6.11.inspect" "Nachtliste untersuchen" "untersuche Nachtliste" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.11.try" "Nachtliste lesen" "lies Nachtliste" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.11.north" "Weiter: Geschichtenwand" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,BT-MEND-DONE <CHOICE "bt.annex.6.11.down" "Weiter: Schranksims" "hinab" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)>>

;"Book state."

<GLOBAL ON-LOAN <>>
<GLOBAL WIDE-LOAN <>>
<GLOBAL PUBLISHED-LOAN <>>
<GLOBAL RECEIPT-READ <>>
<GLOBAL BOARD-READ <>>

;"Reader choices."

<ROUTINE C-MOVE (ID LABEL CMD)
 <CHOICE .ID .LABEL .CMD ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">>
<ROUTINE SUGGEST-ACTIONS ()
 <BT-DISTRICT-CHOICES>
 <BT-SIDE-CHOICES>
 <COND (<EQUAL? ,HERE ,LENDING>
        <CHOICE "hall.inspect" "Den Ausleihschrank untersuchen" "untersuche den Schrank" ,CHOICE-INVESTIGATE 72>
        <COND (<NOT <FSET? ,CASE ,OPENBIT>>
               <CHOICE "hall.open" "Den Ausleihschrank öffnen" "öffne den Schrank" ,CHOICE-PROGRESS 95>)
              (<IN? ,LEAF ,CASE>
               <CHOICE "hall.borrow" "Das letzte Morgenblatt ausleihen" "nimm das Morgenblatt" ,CHOICE-PROGRESS 96>)
              (<HELD? ,LEAF>
               <CHOICE "hall.return" "Das Blatt in den Ausleihschrank zurücklegen" "stecke das Morgenblatt in den Schrank" ,CHOICE-EXPERIMENT 38>)>
        <C-MOVE "hall.basin" "Zum Steinbecken gehen" "norden">
        <C-MOVE "hall.folding" "Ins Faltzimmer gehen" "osten">)
       (<EQUAL? ,HERE ,BASIN>
        <CHOICE "basin.receipt" "Den alten Leihschein lesen" "lies den Leihschein" ,CHOICE-INVESTIGATE 95>
        <CHOICE "basin.listen" "An der Steinrinne lauschen" "höre die Steinrinne" ,CHOICE-INTERACT 43>
        <C-MOVE "basin.hall" "In die Ausleihhalle zurückgehen" "süden">
        <C-MOVE "basin.terrace" "Zur Leseterrasse gehen" "osten">)
       (<EQUAL? ,HERE ,FOLDING>
        <CHOICE "folding.guide" "Die Anleitung auf dem Faltbrett lesen" "lies das Faltbrett" ,CHOICE-INVESTIGATE 93>
        <COND (<AND ,BOARD-READ <HELD? ,LEAF> <NOT ,WIDE-LOAN>>
               <CHOICE "folding.widen" "Die alten Falten auf dem Brett öffnen" "lege das Morgenblatt auf das Faltbrett" ,CHOICE-PROGRESS 96>)>
        <C-MOVE "folding.hall" "In die Ausleihhalle zurückgehen" "westen">
        <C-MOVE "folding.terrace" "Zur Leseterrasse hinaufgehen" "norden">)
       (<EQUAL? ,HERE ,TERRACE>
        <CHOICE "terrace.inspect" "Den Leserahmen genauer ansehen" "untersuche den Rahmen" ,CHOICE-INVESTIGATE 73>
        <COND (<AND <HELD? ,LEAF> <OR ,WIDE-LOAN ,RECEIPT-READ>>
               <CHOICE "terrace.fit" "Das Blatt im Leserahmen ausprobieren" "stecke das Morgenblatt in den Rahmen" ,CHOICE-PROGRESS 96>)
              (<IN? ,LEAF ,FRAME>
               <CHOICE "terrace.read" "Dem Markt vom Leserahmen aus vorlesen" "lies den Rahmen" ,CHOICE-PROGRESS 97>
               <CHOICE "terrace.unfit" "Das Blatt aus dem Leserahmen nehmen" "nimm das Morgenblatt" ,CHOICE-EXPERIMENT 35>)>
        <C-MOVE "terrace.folding" "Ins Faltzimmer hinabgehen" "süden">
        <C-MOVE "terrace.basin" "Zum Steinbecken gehen" "westen">)>
 <COND (<IN? ,LEAF ,HERE>
        <CHOICE "recover.leaf" "Das Blatt wieder aufheben" "nimm das Morgenblatt" ,CHOICE-PROGRESS 91>)
       (<HELD? ,LEAF>
        <CHOICE "leaf.inspect" "Das Morgenblatt in deiner Hand ansehen" "untersuche das Morgenblatt" ,CHOICE-INVESTIGATE 44>)>>

<ROUTINE BT-SIDE-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,BT-STORY-WALL>
   <C-MOVE "bt.window.steps" "Weiter: Scherenschnittabsatz" "hinab">)
  (<EQUAL? ,HERE ,BT-LAST-LEDGE>
   <C-MOVE "bt.window.bridge" "Weiter: Kleine Bücherbrücke" "osten">)
  (<EQUAL? ,HERE ,BT-PAPER-CUT>
   <CHOICE "bt.window.pegs" "Unter die Trockenklammern schauen" "schau unter Trockenklammern" ,CHOICE-INVESTIGATE 80>
   <COND (<IN? ,BT-WAIT-MASK ,HERE>
          <CHOICE "bt.window.stencil" "Die Mondschablone mitnehmen" "nimm Mondschablone" ,CHOICE-INTERACT 85>)>
   <C-MOVE "bt.window.wall" "Weiter: Geschichtenwand" "hinauf">
   <C-MOVE "bt.window.opening" "Weiter: Niedriges Leihfenster" "osten">)
  (<EQUAL? ,HERE ,BT-LOAN-WINDOW>
   <CHOICE "bt.window.pane" "Durch die Fensterscheibe schauen" "schau durch Fensterscheibe" ,CHOICE-INVESTIGATE 80>
   <COND (<FSET? ,BT-LOW-BLIND ,OPENBIT>
          <CHOICE "bt.window.lower" "Das Rollo herunterlassen" "senke Fensterrollo" ,CHOICE-INTERACT 80>)
         (T <CHOICE "bt.window.raise" "Das Rollo hochziehen" "hebe Fensterrollo" ,CHOICE-INTERACT 85>)>
   <COND (<HELD? ,BT-WAIT-MASK>
          <CHOICE "bt.window.insert" "Die Mondschablone in den Fensterschlitz stecken" "stecke Mondschablone in Fensterschlitz" ,CHOICE-INTERACT 90>)
         (<IN? ,BT-WAIT-MASK ,BT-MASK-SLOT>
          <CHOICE "bt.window.remove" "Die Mondschablone herausziehen" "nimm Mondschablone" ,CHOICE-INTERACT 80>)>
   <C-MOVE "bt.window.steps" "Weiter: Scherenschnittabsatz" "westen">
   <C-MOVE "bt.window.bridge" "Weiter: Kleine Bücherbrücke" "süden">)
  (<EQUAL? ,HERE ,BT-BOOK-BRIDGE>
   <CHOICE "bt.window.basket" "Im Rückgabekorb nachschauen" "durchsuche Rückgabekorb" ,CHOICE-INVESTIGATE 80>
   <COND (<AND ,BT-WINDOW-ANSWERED
               <OR <IN? ,BT-LOW-REPLY ,BT-RETURN-BASKET> <IN? ,BT-LOW-REPLY ,HERE> <HELD? ,BT-LOW-REPLY>>>
          <CHOICE "bt.window.reply" "Den Antwortzettel lesen" "lies Antwortzettel" ,CHOICE-INVESTIGATE 90>)>
   <C-MOVE "bt.window.opening" "Weiter: Niedriges Leihfenster" "norden">
   <C-MOVE "bt.window.ledge" "Weiter: Letzter Sims" "westen">)
  (<EQUAL? ,HERE ,BT-EMBER-SHELF>
   <C-MOVE "bt.fitting.awl" "Weiter: Ahlenkehre" "westen">)
  (<EQUAL? ,HERE ,BT-APPEALS-SEAT>
   <COND (<IN? ,BT-WAITING-CUSHION ,HERE>
          <CHOICE "bt.fitting.cushion" "Das Sitzkissen mitnehmen" "nimm Sitzkissen" ,CHOICE-INTERACT 80>)>
   <C-MOVE "bt.fitting.steps" "Weiter: Terminstufe" "süden">)
  (<EQUAL? ,HERE ,BT-FITTING-DOOR>
   <CHOICE "bt.fitting.slate" "Die Termintafel lesen" "lies Termintafel" ,CHOICE-INVESTIGATE 85>
   <C-MOVE "bt.fitting.bench" "Weiter: Letzte Anprobe" "osten">
   <C-MOVE "bt.fitting.glue" "Weiter: Leimablage" "süden">
   <C-MOVE "bt.fitting.appeals" "Weiter: Wartebank" "norden">)
  (<EQUAL? ,HERE ,BT-LAST-FITTING>
   <CHOICE "bt.fitting.inspect" "Die Schusterbank untersuchen" "untersuche Schusterbank" ,CHOICE-INVESTIGATE 85>
   <COND (<IN? ,BT-EDDA ,HERE>
          <CHOICE "bt.fitting.edda" "Mit Edda sprechen" "rede mit Edda" ,CHOICE-INTERACT 80>
          <CHOICE "bt.fitting.sit" "Sich auf das kurze Ende der Bank setzen" "setz dich auf Schusterbank" ,CHOICE-INTERACT 90>)>
   <COND (<HELD? ,BT-WAITING-CUSHION>
          <CHOICE "bt.fitting.wedge" "Das Kissen unter das Bankbein klemmen" "klemme Sitzkissen unter Bankbein" ,CHOICE-INTERACT 90>)>
   <C-MOVE "bt.fitting.steps" "Weiter: Terminstufe" "westen">
   <C-MOVE "bt.fitting.awl" "Weiter: Ahlenkehre" "osten">
   <C-MOVE "bt.fitting.quiet" "Weiter: Stilles Ende" "süden">)>>

;"Two moons mean wait for the other reader, not hurry.
  The moving page and the reply have physical addresses; no scene menu."
<GLOBAL BT-MIRROR-DOWN <>>
<GLOBAL BT-LOW-WINDOW-PHASE 0>
<GLOBAL BT-WINDOW-ANSWERED <>>

<ROUTINE BT-DOWN-LIGHT? ()
 <AND ,BT-MIRROR-DOWN <FSET? ,BT-SKY-SHUTTER ,OPENBIT>
      <FSET? ,BT-LOW-BLIND ,OPENBIT>>>

<ROUTINE BT-SHARED-SIGNAL? ()
 <AND <BT-DOWN-LIGHT?> <IN? ,BT-WAIT-MASK ,BT-MASK-SLOT>>>

<ROUTINE BT-WINDOW-WITHIN-EARSHOT? ()
 <EQUAL? ,HERE ,BT-LOAN-WINDOW ,BT-BOOK-BRIDGE ,BT-PAPER-CUT>>

<ROUTINE BT-UPDATE-WINDOW ()
 <COND (,BT-WINDOW-ANSWERED <RFALSE>)
       (<BT-SHARED-SIGNAL?>
        <COND (<EQUAL? ,BT-LOW-WINDOW-PHASE 0>
               <SETG BT-LOW-WINDOW-PHASE 1>
               <ENABLE <QUEUE I-BT-LOW-WINDOW 3>>)>)
       (<NOT <EQUAL? ,BT-LOW-WINDOW-PHASE 0>>
        <SETG BT-LOW-WINDOW-PHASE 0>
        <DISABLE <INT I-BT-LOW-WINDOW>>)>
 <RFALSE>>

<ROUTINE I-BT-LOW-WINDOW ()
 <COND (<NOT <BT-SHARED-SIGNAL?>> <BT-UPDATE-WINDOW> <RFALSE>)
       (<EQUAL? ,BT-LOW-WINDOW-PHASE 1>
        <SETG BT-LOW-WINDOW-PHASE 2>
        <QUEUE I-BT-LOW-WINDOW 3>
        <COND (<BT-WINDOW-WITHIN-EARSHOT?>
               <TELL CR "Auf der anderen Seite der Gasse raschelt Papier. „Noch zwei Zeilen“, sagt jemand. Weiter hinten im Haus hört ein Erwachsener auf, die Uhr aufzuziehen." CR>
               <RTRUE>)>)
       (<EQUAL? ,BT-LOW-WINDOW-PHASE 2>
        <SETG BT-LOW-WINDOW-PHASE 0> <SETG BT-WINDOW-ANSWERED T>
        <FCLEAR ,BT-LOW-REPLY ,INVISIBLE>
        <DISABLE <INT I-BT-LOW-WINDOW>>
        <COND (<BT-WINDOW-WITHIN-EARSHOT?>
               <TELL CR "Zwei kleine Formen blinken vom Fenster gegenüber. Ein Antwortzettel saust am Draht hinunter in den Rückgabekorb." CR>
               <RTRUE>)>)>
 <RFALSE>>

<ROUTINE BT-LOAN-WINDOW-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Durch eine niedrige Scheibe blickst du direkt in ein anderes Zimmer. Dazwischen liegt eine Gasse, kaum breiter als ein Bett. Das grüne Rollo ist ">
        <COND (<FSET? ,BT-LOW-BLIND ,OPENBIT> <TELL "oben.">)
              (T <TELL "unten.">)>
        <TELL " In einen Schlitz am Fenster passt etwas Flaches.">
        <COND (<BT-SHARED-SIGNAL?> <TELL " Zwei blasse Monde reichen über die Gasse.">)
              (<BT-DOWN-LIGHT?> <TELL " Ein leeres Lichtrechteck fällt auf das Fensterbrett gegenüber.">)>
        <TELL " Westlich liegt der Scherenschnittabsatz, südlich die kleine Bücherbrücke." CR>
        <RTRUE>)>>

<ROUTINE BT-LOW-PANE-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <COND (<NOT <FSET? ,BT-LOW-BLIND ,OPENBIT>>
               <TELL "Das grüne Rollo verdeckt den Raum auf der anderen Seite der Gasse." CR>)
              (<BT-SHARED-SIGNAL?>
               <TELL "Zwei weiße Sicheln liegen auf der Scheibe gegenüber. Dazwischen zeichnet sich der Rand eines Blatts ab." CR>)
              (<BT-DOWN-LIGHT?>
               <TELL "Ein einfaches Lichtrechteck erreicht das Fensterbrett gegenüber. Im Schlitz könntest du dem Licht eine Form geben." CR>)
              (T <TELL "Das Fensterbrett gegenüber liegt im Dunkeln. Das Dach darüber ist noch hell." CR>)>
        <RTRUE>)>>

<ROUTINE BT-DRYING-PEGS-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Darunter liegen kleine Formen aus Pappe: ein Pferd ohne Nase und der erste Mond, den jemand auszuschneiden versucht hat." CR>)
       (<VERB? KNOCK>
        <TELL "Eine Klammer macht klack. Die andere besteht nur aus Zähnen und Ungeduld." CR>)
       (<VERB? RUB>
        <TELL "Die Zähne der Klammern ertasten sich wie kleine Treppen. Auf jeder Stufe steckt ein Rest von jemandes Arbeit." CR>)>>

<ROUTINE BT-WAIT-MASK-F ()
 <COND (<EQUAL? ,PRSI ,BT-WAIT-MASK> <RFALSE>)
       (<VERB? READ>
        <TELL "Um die zwei mondförmigen Löcher steht mit Bleistift: ZWEI MONDE. LASS DIE SEITE OFFEN. ES SIND NOCH NICHT ALLE FERTIG." CR>)
       (<VERB? EXAMINE>
        <TELL "Jemand hat zweimal denselben Daumennagel nachgezeichnet und die Sicheln ausgeschnitten. Die Pappe passt genau in den Schlitz am niedrigen Fenster." CR>)
       (<AND <VERB? TAKE> <IN? ,BT-WAIT-MASK ,BT-MASK-SLOT>>
        <COND (<ITAKE>
               <TELL "Du ziehst die Schablone wieder heraus. Drüben am Fensterbrett kommt jetzt nur noch das Licht an." CR>
               <BT-UPDATE-WINDOW>)>
        <RTRUE>)>>

<ROUTINE BT-LOW-BLIND-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Eine Stelle in der Spitze wurde von deiner Seite geflickt. An die andere kam nur, wer das Rollo aufzog." CR>)
       (<VERB? OPEN RAISE>
        <COND (<FSET? ,BT-LOW-BLIND ,OPENBIT> <TELL "Ein kleiner Bleiknoten hält das Rollo schon oben." CR>)
              (T <FSET ,BT-LOW-BLIND ,OPENBIT>
                 <TELL "Du ziehst das Rollo hoch.">
                 <COND (<BT-SHARED-SIGNAL?> <TELL " Zwei kleine Monde steigen die Scheibe gegenüber hinauf.">)
                       (<BT-DOWN-LIGHT?> <TELL " Im Licht siehst du jede Linie des Fensterbretts gegenüber.">)
                       (T <TELL " Vom Dach hat noch niemand Licht heruntergeschickt.">)>
                 <CRLF> <BT-UPDATE-WINDOW> <RTRUE>)>)
       (<VERB? CLOSE LOWER>
        <COND (<FSET? ,BT-LOW-BLIND ,OPENBIT>
               <FCLEAR ,BT-LOW-BLIND ,OPENBIT>
               <TELL "Du lässt das Rollo sanft herunter. Die Naht hält das Licht auf, ehe es die Gasse erreicht." CR>
               <BT-UPDATE-WINDOW> <RTRUE>)
              (T <TELL "Das Rollo ist schon unten." CR>)>)>>

<ROUTINE BT-MASK-SLOT-F ()
 <COND (<AND <EQUAL? ,PRSI ,BT-MASK-SLOT> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,BT-WAIT-MASK>>
               <TELL "Eine gelochte Karte kann Licht durch den Schlitz lassen. " CTHE ,PRSO " würde das Licht nur aufhalten." CR>)
              (<NOT <HELD? ,PRSO>> <TELL "Nimm die Mondschablone erst in die Hand, bevor du sie in den Schlitz steckst." CR>)
              (T <MOVE ,PRSO ,BT-MASK-SLOT>
                 <TELL "Du schiebst die Mondschablone in die Rillen.">
                 <COND (<BT-SHARED-SIGNAL?> <TELL " Zwei helle Sicheln erscheinen auf der Scheibe gegenüber, so weiß wie Fingernägel.">)
                       (T <TELL " Ohne Licht ist die Schablone nur ein Stück Pappe.">)>
                 <CRLF> <BT-UPDATE-WINDOW> <RTRUE>)>)
       (<EQUAL? ,PRSI ,BT-MASK-SLOT> <RFALSE>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,BT-WAIT-MASK ,BT-MASK-SLOT>
               <TELL "Nur die obere Kante der Mondschablone ragt heraus. Du kannst sie noch an einer Ecke herausziehen." CR>)
              (T <TELL "Zwei Rillen halten die Schablone gerade. So fallen die Lichtformen auf die Scheibe gegenüber und nicht auf den Boden." CR>)>)
       (<VERB? OPEN CLOSE> <TELL "Der Schlitz hat keinen Deckel. Er hält die Karte und lässt das Licht durch." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Verschüttete Tinte färbt den Stein darunter dunkel. Wer hier früher Lichtzeichen schrieb, ging wohl oft mit schwarzen Knien die Stufen hinunter." CR>)>>

<ROUTINE BT-RETURN-BASKET-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "Ein flacher Korb hängt am Draht.">
        <COND (<AND ,BT-WINDOW-ANSWERED <IN? ,BT-LOW-REPLY ,BT-RETURN-BASKET>>
               <TELL " Im Geflecht steckt ein kleiner Antwortzettel.">)
              (,BT-WINDOW-ANSWERED <TELL " Ein frischer Bleistiftstrich folgt der jüngsten Falte im Futter.">)
              (T <TELL " Das Futter ist an einer Ecke umgeklappt. Eine Antwort liegt noch nicht darin.">)>
        <CRLF>)
       (<VERB? OPEN CLOSE> <TELL "Der flache Korb hat keinen Deckel. Du ertastest die Falte im Futter." CR>)
       (<VERB? KNOCK LISTEN>
        <TELL "Der Draht klingt tief. Jemand hat Wolle unter den Haken gebunden, damit der Ton in keinem dunklen Haus mehr zu hören ist." CR>)>>

<ROUTINE BT-LOW-REPLY-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "Zwei Zeilen gehen über die Linien hinaus: „Seite fertig. Danke, dass du sie offen gelassen hast.“ Darunter steht kleiner: „Lesen wir die nächste morgen?“" CR>)
       (<VERB? RUB>
        <TELL "Das Papier ist nur auf einer Seite warm. Jemand hielt es noch fest, als der Korb schon losfuhr." CR>)>>

<ROUTINE BT-FITTING-SLATE-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "In Kreide steht: EIN NACHMITTAG FÜR EDDA. Darunter hat dieselbe Hand eingeritzt: ODER ZEIT GENUG, UM IHN NACH HAUSE ZU BEGLEITEN. Ein kleiner Pfeil zeigt nach Osten zur Schusterbank." CR>)
       (<VERB? RUB>
        <TELL "Du reibst ein wenig Kreide ab. Die kürzere Bitte ist zu tief eingeritzt, um sie am Ärmel abzuwischen." CR>)>>

<ROUTINE BT-LAST-FITTING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Das kurze Ende der Schusterbank ist glatt gerieben.">
        <COND (<NOT <IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>>
               <TELL " Die Bank wackelt.">)>
        <COND (<IN? ,BT-EDDA ,HERE>
               <TELL " Edda beugt sich über einen roten Stiefel.">)
              (T <TELL " Ein roter Faden hängt an der Bank fest.">)>
        <COND (<IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
               <TELL " Unter dem kurzen Bankbein steckt ein Sitzkissen.">)>
        <TELL " Im Westen liegt die Terminstufe, im Osten die Ahlenkehre und im Süden das stille Ende des Gangs." CR>
        <RTRUE>)>>

<ROUTINE BT-FIT-BENCH-F ()
 <COND (<EQUAL? ,PRSI ,BT-FIT-BENCH>
        <COND (<VERB? PUT-UNDER> <BT-CUSHION-UNDER> <RTRUE>)
              (<AND <VERB? PUT-ON PUT> <EQUAL? ,PRSO ,BT-WAITING-CUSHION>>
               <TELL "Der Sitz ist schon glatt. Oben auf der Bank kann das Kissen das Wackeln nicht abstellen. Versuch es unter dem kurzen Bein. Du hältst es weiter fest." CR>
               <RTRUE>)
              (T <RFALSE>)>)
       (<VERB? EXAMINE SEARCH LOOK-UNDER>
        <TELL "Am langen Ende liegt ein Stiefel beim Nähen ruhig, wenn jemand das kurze Ende unten hält.">
        <COND (<IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
               <TELL " Das Kissen hindert das kurze Bein daran, sich zu bewegen.">)
              (T <TELL " Setz dich aufs kurze Ende oder klemm etwas Festes unter das Bein. Dann wären zwei Hände mehr frei.">)>
        <CRLF> <RTRUE>)
       (<VERB? BT-SIT CLIMB-ON>
        <COND (<IN? ,BT-EDDA ,BT-LAST-FITTING>
               <TELL "Du setzt dich auf die Stelle, die viele Knie blank gerieben haben. Die Bank wackelt nicht mehr. Edda drückt den Daumen auf das andere Ende. Es hält." CR>
               <BT-EDDA-STITCH>)
              (T <TELL "Das kurze Ende senkt sich unter deinem Gewicht. Hier kannst du sitzen, ohne jemandem auf die Arbeit zu treten." CR>)>
        <RTRUE>)
       (<VERB? MOVE PUSH>
        <TELL "Das Arbeitsende wackelt, weil das Bein gegenüber zu kurz ist. Drückst du es herunter, kommt das andere Ende hoch." CR>)
       (<VERB? TAKE>
        <TELL "Damit würdest du den Leuten den Warteplatz nehmen und Edda ihren Arbeitsplatz." CR>)>>

<ROUTINE BT-CUSHION-UNDER ()
 <COND (<NOT <EQUAL? ,PRSO ,BT-WAITING-CUSHION>>
        <TELL "Am kurzen Bankbein steht ein Splitter ab. Das Sitzkissen aus alten Mänteln an der Wartebank würde daran nicht reißen. Versuch es damit oder setz dich aufs kurze Ende." CR>)
       (<IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
        <TELL "Das Kissen steckt schon unter dem kurzen Bein." CR>)
       (<NOT <HELD? ,BT-WAITING-CUSHION>>
        <TELL "Du brauchst das Kissen in der Hand, um es fest darunterzuschieben." CR>)
       (T <MOVE ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
          <TELL "Du schiebst das Sitzkissen unter das kurze Bein. Der alte Mantelstoff gibt ein wenig nach und hält dann. Auf der Bank braucht niemand sitzen zu bleiben." CR>
          <COND (<IN? ,BT-EDDA ,BT-LAST-FITTING> <BT-EDDA-STITCH>)>)>
 <RTRUE>>

<ROUTINE BT-FIT-FOOT-F ()
 <COND (<EQUAL? ,PRSI ,BT-FIT-FOOT>
        <COND (<VERB? PUT-UNDER PUT> <BT-CUSHION-UNDER> <RTRUE>)
              (T <RFALSE>)>)
       (<VERB? EXAMINE SEARCH LOOK-UNDER>
        <COND (<IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
               <TELL "Eine Ecke des Kissens schaut unter dem Bankbein hervor. An dieser Ecke kannst du es herausziehen." CR>)
              (T <TELL "Unter dem kürzesten Bein siehst du einen Streifen Licht. Ein Stück dicker Stoff würde in den Spalt passen." CR>)>)
       (<VERB? OPEN CLOSE> <TELL "Das ist ein Stück Holz. Es gibt keine Schublade, die du zuschieben könntest." CR>)>>

<ROUTINE BT-EDDA-STITCH ()
 <COND (<IN? ,BT-EDDA ,BT-LAST-FITTING>
        <MOVE ,BT-RED-BOOT ,BT-EDDA>
        <MOVE ,BT-EDDA ,BT-AWL-TURN>
        <TELL "Edda schiebt den Stiefel ans Arbeitsende und zieht zwei schnelle Stiche durch die Stelle, an die der Leim sollte. „Das hält bis zu seiner Haustür.“ Sie prüft die Sohle einmal. „Ich wollte mir den Nachmittag ausleihen. Eigentlich wollte ich ihn nur nach Hause begleiten, solange es noch hell ist.“ Mit dem Stiefel geht sie nach Osten um den Ahlenständer." CR>)>
 <RTRUE>>

<ROUTINE BT-EDDA-F ()
 <COND (<VERB? EXAMINE TELL>
        <COND (<IN? ,BT-EDDA ,BT-AWL-TURN>
               <TELL "Edda hält den Stiefel an ihren Mantel, als wolle sie sehen, wie viel Platz er auf dem Heimweg braucht. „Wenn er ihn hübscher haben will, kann er wiederkommen, sobald er zwei Schuhe trägt.“" CR>)
              (<AND <VERB? TELL> <EQUAL? ,PRSI ,LEAF>>
               <TELL "„Wenn ich deinen ganzen Nachmittag nehme, kann jemand anderes seinen nicht zu Ende bringen“, sagt Edda. Sie schiebt eine feuchte Locke von der Stiefelferse fort. „Kannst du mir stattdessen kurz zur Hand gehen?“" CR>)
              (T <TELL "„Ich habe mich für einen längeren Nachmittag eingetragen“, sagt Edda. Sie klemmt die rote Sohle in die Daumenbeuge. „Zum Nähen brauche ich beide Hände, und eine dritte für die Bank. Wenn du kurz Zeit hast, setz dich ans kurze Ende.“" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <RTRUE>)
       (<VERB? HELLO>
        <TELL "„Hallo“, sagt Edda, ohne den Stiefel aus der Hand zu legen." CR>)>>

<ROUTINE BT-RED-BOOT-F ()
 <COND (<VERB? EXAMINE>
        <COND (<IN? ,BT-RED-BOOT ,BT-EDDA>
               <TELL "Zwei Stiche halten die gerissene Seite zusammen. Einer ist ein wenig krumm. Von innen ist er weit genug von der Ferse entfernt." CR>)
              (T <TELL "Vorn löst sich die Sohle ab. Innen sind die Reibspuren eines kleinen Fußes, der es immer eilig hatte, vor die Tür zu kommen." CR>)>)
       (<VERB? RUB>
        <TELL "Das rote Leder wirft unter dem Daumen Falten. Über Jahre ist darin jemand in die Hocke gegangen, statt sich vorzubeugen." CR>)
       (<VERB? TAKE>
        <TELL "Der Stiefel wartet darauf, dass jemand ihn anzieht und damit nach Hause geht. Zur Ausleihe liegt er nicht hier." CR>)>>

<ROUTINE BT-FIT-GLUE-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "Vom Löffel hängt ein Leimfaden, der nicht abreißt. Bis zum Abend könnte er dort trocknen. Eine Naht müsste nicht so lange warten." CR>)
       (<VERB? SMELL>
        <TELL "Es riecht wie das kleine Papierboot, das du einmal gebaut und aus Versehen am Tisch festgeklebt hast." CR>)
       (<VERB? TAKE>
        <TELL "Der Topf sitzt so fest im Untersetzer, dass du beides mit beiden Händen tragen müsstest. Falls Edda Leim braucht, findet sie ihn hier am sichersten." CR>)>>

<ROUTINE BT-FIT-FELT-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Ein heller Streifen Fusseln liegt genau auf Schulterhöhe für jemanden, der hier auf eine Antwort wartet und nicht klopfen mag." CR>)
       (<VERB? RUB>
        <TELL "Der Filz bleibt an der trockenen Haut deines Handrückens hängen. Weich fühlt er sich nur an, wenn du ihn behutsam berührst." CR>)
       (<VERB? LISTEN>
        <COND (<IN? ,BT-EDDA ,BT-LAST-FITTING>
               <TELL "Du hörst, wie Edda gegen die Bank drückt und die Bank ihr antwortet." CR>)
              (T <TELL "Es ist so ruhig, dass du deinen Ärmel vom Filz abgleiten hörst. Die Bank gibt keine Antwort mehr." CR>)>)>>

<ROUTINE BT-FIT-BRUSH-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Borsten sind von der Bäckerei weggebogen. Kunden streifen hier die Stiefel ab, ehe sie hineingehen." CR>)
       (<VERB? RUB KICK>
        <TELL "Erst löst sich altes Mehl, dann ein Streifen ganz gewöhnlicher brauner Erde. Zwei Handwerke teilen sich dieselbe Bürste." CR>)>>

<ROUTINE BT-AWL-TURN-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "In drei kleinen Löchern kann die Ahle mit der Spitze nach unten stehen. Das kleinste Loch ist am tiefsten ausgeleiert.">
        <COND (<IN? ,BT-EDDA ,HERE> <TELL " Edda wartet mit dem roten Stiefel in der Hand. Sie hält nach seinem Besitzer Ausschau, ohne auf die Uhr zu sehen.">)>
        <TELL " Im Westen liegt die letzte Anprobe, im Süden die Bürstenleiste und im Osten die warme Glutablage." CR>
        <RTRUE>)>>

<ROUTINE BT-FIT-AWL-STAND-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Die großen Löcher sind für große Arbeiten. Im kleinen kann man eine Ahle schnell abstellen, ohne dass jemand drauftreten kann." CR>)
       (<VERB? TAKE>
        <TELL "Der Ständer ist festgenagelt, damit auch die kleine Ahle ihn nicht mit umreißt." CR>)>>

;"The short leg and the cushion already define this action. WEDGE is
  another natural spelling of placing one thing underneath another."
<SYNTAX WEDGE OBJECT (HELD CARRIED HAVE) UNDER OBJECT = V-PUT-UNDER>
<SYNONYM WEDGE KLEMME KLEMM>
