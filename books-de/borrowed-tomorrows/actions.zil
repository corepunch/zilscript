;"Showing a possession brings it into the conversation. Only GIVE offers it."
<SYNTAX TELL OBJECT (FIND ACTORBIT) (IN-ROOM) FROM OBJECT = V-TELL>
<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-SHOW>
<SYNTAX SHOW OBJECT (HAVE) ZU OBJECT (FIND ACTORBIT) (IN-ROOM) = V-SHOW>
<ROUTINE V-SHOW ()
 <COND (<AND <EQUAL? ,PRSI ,BT-IVO> <EQUAL? ,PRSO ,LEAF>>
        <COND (,WIDE-LOAN <TELL "Ivo zeigt auf den Platz neben deinem Namen. „Und wer darf da noch hin?“" CR>)
              (T <TELL "Ivo sieht sich das kleine Kästchen an. „Da passt ja nur dein Name rein. Und wo soll meiner hin?“" CR>)>)
       (<AND <EQUAL? ,PRSI ,BT-EDDA> <EQUAL? ,PRSO ,LEAF ,BT-RED-BOOT>>
        <PERFORM ,V?TELL ,PRSI ,PRSO>)
       (<FSET? ,PRSI ,ACTORBIT> <TELL "Das weckt kein besonderes Interesse." CR>)
       (T <TELL "Wem möchtest du das zeigen?" CR>)>
 <RTRUE>>
<SYNTAX SHOW OBJECT (FIND ACTORBIT) (IN-ROOM) OBJECT (HAVE) = V-SHOW-TO>
<ROUTINE V-SHOW-TO () <PERFORM ,V?SHOW ,PRSI ,PRSO> <RTRUE>>

<SYNTAX WINKE OBJECT = V-WAVE>
<SYNTAX WINKE ZU OBJECT = V-WAVE>
<SYNONYM WINKE WINK WINKEN>
<SYNTAX UNFOLD OBJECT = V-UNFOLD>
<SYNTAX UNFOLD OUT OBJECT = V-UNFOLD>
<SYNONYM UNFOLD SPREAD FLATTEN ENTFALTE ENTFALTEN>
<SYNTAX FOLD OBJECT = V-FOLD>
<SYNTAX FOLD ON OBJECT = V-UNFOLD>
<SYNTAX FOLD AUSEINANDER OBJECT = V-UNFOLD>
<SYNTAX READ VOR OBJECT (FIND READBIT) (HELD CARRIED ON-GROUND IN-ROOM) = V-READ>
<SYNONYM FOLD FALTE>
<SYNTAX UNCLIP OBJECT = V-UNCLIP>
<SYNTAX CLIP OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX CLIP OBJECT (HELD HAVE) TO OBJECT = V-PUT PRE-PUT>
<SYNTAX BENUTZE OBJECT WITH OBJECT = V-BT-USE>
<SYNONYM BENUTZE BENUTZ VERWENDE>
<ROUTINE V-BT-USE ()
 <COND (<AND <EQUAL? ,PRSO ,LEAF> <EQUAL? ,PRSI ,BOARD>>
        <PERFORM ,V?UNFOLD ,LEAF>)
       (<AND <EQUAL? ,PRSO ,LEAF> <EQUAL? ,PRSI ,FRAME>>
        <PERFORM ,V?PUT ,LEAF ,FRAME>)
       (T <TELL "Wie sollen die beiden zusammenpassen?" CR>)>>
<SYNTAX OFFER OBJECT TO OBJECT = V-BT-GIVE-TAG>
<SYNTAX ATTACK OBJECT = V-ATTACK>
<SYNTAX HINT = V-BOOK-HINT>
<SYNONYM HINT HINTS HELP HILFE TIPP HINWEIS>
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
 <COND (<NOT <EQUAL? ,HERE ,LENDING ,FOLDING ,BASIN ,TERRACE>>
        <BT-ANNEX-HINT>)
       (<AND <IN? ,LEAF ,CASE> <NOT <FSET? ,CASE ,OPENBIT>>>
        <SHOW-HINT 1
           "In der Ausleihhalle liegt etwas für den Markt bereit."
           "Der Ausleihschrank hat ein kleines Türchen."
           "Die kleine Tür hat einen Griff, aber kein Schlüsselloch."
           "Das goldene Licht fällt durch die Fuge am Türchen des Ausleihschranks.">)
       (<IN? ,LEAF ,CASE>
        <SHOW-HINT 2
           "Das Morgenblatt liegt noch im offenen Ausleihschrank in der Ausleihhalle."
           "Auf dem Regalbrett im offenen Schrank kannst du es sehen und herausnehmen."
           "Das Papier sieht gefaltet aus."
           "Das Morgenblatt ist das einzige, was im Schrank liegt. Es hat dieselbe Farbe wie das goldene Licht.">)
       (<IN? ,LEAF ,FRAME>
        <SHOW-HINT 8
           "Das Blatt ist für den ganzen Markt aufgespannt."
           "Die Leseterrasse zeigt zum Marktplatz."
           "Der Rahmen hält das Blatt genau auf Augenhöhe für jemanden, der vor Publikum steht."
           "Vom eingespannten Blatt aus trägt deine Stimme bis auf den Markt.">)
       (<AND <NOT ,WIDE-LOAN> <NOT ,RECEIPT-READ>>
        <SHOW-HINT 3
           "Das Morgenblatt ist alt und steif."
           "Beim trockenen Becken findest du einen Hinweis darauf, was mit dem Blatt passiert ist."
           "Auf dem Leihschein steht, wem das Tageslicht zuletzt gehörte."
           "Auf dem Leihschein am Becken steht, wem ein einzeln ausgeliehener Tag gehört.">)
       (<NOT <HELD? ,LEAF>>
        <SHOW-HINT 4
           "Du hast das Blatt irgendwo abgelegt."
           "Geh den Weg zurück, den du durch die Bibliothek gegangen bist."
           "Sein Licht ist heller als das der umliegenden Dinge."
           "Ohne das Blatt in der Hand gibt es in der Bibliothek keinen anderen Vorrat an Morgenlicht.">)
       (<AND <NOT ,WIDE-LOAN> <NOT ,BOARD-READ>>
        <SHOW-HINT 5
           "Die Falten wollen sich nicht öffnen lassen."
           "Im Faltzimmer gibt es eine Unterlage für Papier."
           "Am Rand des Faltbretts verlaufen winzige Buchstaben."
           "Im Holz des Faltbretts steht, wie die alten Falten nachgeben.">)
       (<NOT ,WIDE-LOAN>
        <SHOW-HINT 6
           "Das Papier braucht eine feste, ebene Fläche."
           "Dafür ist das Faltbrett gedacht."
           "Das Brett ist breiter als das gefaltete Blatt. Die Ecken hätten Platz, sich auszubreiten."
           "Auf dem Brett wäre Platz für alle vier Ecken des Blatts zugleich.">)
       (T
        <SHOW-HINT 7
           "Das Blatt ist schon weit aufgefaltet."
           "Die Leseterrasse liegt über dem Markt."
           "Am Leserahmen auf der Terrasse sitzt links und rechts je eine Klammer."
           "Die beiden Klammern am Rahmen sind so weit auseinander wie die Ränder des entfalteten Blatts.">)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T>
 <SETG HERE ,LENDING> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "Du hast der Bäckerin versprochen, das Morgenblatt aus der Bibliothek zu holen. Der ganze Markt soll sich den Tag teilen. Auf deinen Ruf antwortet niemand." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE BT-STEP-FROM-HALL ()
 <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <TELL "Im Westen siehst du einen kleinen Hocker auf der Schreiberstufe." CR>)
       (<VERB? WALK-TO THROUGH> <DO-WALK ,P?WEST>)>>

<ROUTINE LENDING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Der Ausleihschrank steht vor dem großen Fenster. ">
        <COND (,ON-LOAN <TELL "Nur das Sonnenlicht von heute fällt noch auf die Dielen.">)
              (T <TELL "Neben dem heutigen Sonnenlicht liegt ein schmaler goldener Streifen. Das goldene Licht fällt durch die Fuge im Schranktürchen.">)>
        <TELL " Im Osten führt ein Bogen ins Faltzimmer, im Norden liegt das Becken und im Westen die Schreiberstufe." CR>)>>
<ROUTINE FOLDING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Das hölzerne Faltbrett füllt fast das ganze Faltzimmer. Der Bogen im Westen führt zurück zur Ausleihhalle. Im Norden geht eine Treppe zur Leseterrasse hinauf, der Fliesenschrank liegt im Süden und das Obergeschoss im Osten." CR>)>>
<ROUTINE BASIN-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Eine Steinrinne läuft durch eine Öffnung in der Wand hinunter zum Markt.">
        <COND (,ON-LOAN <TELL " Das Wasser hat sich aus der Rinne zurückgezogen.">)
              (T <TELL " Wasser plätschert hindurch.">)>
        <TELL " Ein alter Leihschein klebt an der Wand. Die Ausleihhalle liegt im Süden, die Leseterrasse im Osten und die Wartebank im Westen." CR>)>>
<ROUTINE TERRACE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Ein Leserahmen aus Messing steht an der Brüstung und zeigt zum Markt.">
        <COND (<IN? ,LEAF ,FRAME> <TELL " Die Ecken des eingespannten Morgenblatts heben sich im Wind.">)
              (,ON-LOAN <TELL " Unten auf dem Markt werden die Schatten nicht mehr länger.">)
              (T <TELL " Unten auf dem Markt werden die Schatten länger.">)>
        <TELL " Im Süden geht es die Treppe hinunter ins Faltzimmer. Das Becken liegt im Westen und die Mondkehre im Osten." CR>)>>

<ROUTINE BT-CASE-HANDLE-F ()
 <COND (<VERB? EXAMINE> <TELL "Der kleine Holzgriff sitzt außen am Schranktürchen. Ein Schlüsselloch gibt es nicht." CR>)
       (<VERB? MOVE OPEN> <PERFORM ,V?OPEN ,CASE> <RTRUE>)
       (<VERB? PUSH CLOSE> <PERFORM ,V?CLOSE ,CASE> <RTRUE>)
       (<VERB? TAKE> <TELL "Der Griff ist fest am Türchen verschraubt." CR>)>>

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
        <COND (<IN? ,LEAF ,CASE> <TELL "Du öffnest das Türchen. Auf dem Regalbrett liegt ein einzelnes Morgenblatt, das du herausnehmen kannst." CR>)
              (T <TELL "Du öffnest den leeren Schrank." CR>)>)
       (<VERB? OPEN> <TELL "Das Türchen ist schon offen." CR>)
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
              (T <TELL "Das Fenster wirft das breite gelbe Sonnenlicht von heute auf die Dielen. Der schmale Streifen daneben ist dunkler und kommt aus dem Schrank. Das muss das Licht von morgen sein." CR>)>)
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
        <TELL "Die Kanten glänzen von all den Ellbogen, die hier gelegen haben. Ein goldenes Blatt ist ins Holz geschnitzt. Darunter steht NUR DAS GEWICHT EINES GANZEN TAGES ÖFFNET DIE ALTEN FALTEN. Verboten hat es niemand.">
        <COND (<HELD? ,LEAF> <TELL " Du hältst das Morgenblatt in der Hand.">)>
        <CRLF>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,BOARD> <EQUAL? ,PRSO ,LEAF>>
        <COND (,WIDE-LOAN <TELL "Du hast schon alle Falten geöffnet." CR>)
              (T <COND (<NOT ,BT-WIDE-SCORED> <SETG BT-WIDE-SCORED T> <SCORE-UPD 5>)> <SETG WIDE-LOAN T>
                 <TELL "Du legst das Morgenblatt mit der goldenen Seite nach oben aufs Brett und streichst die alten Falten mit der Hand glatt. Eine nach der anderen gibt nach, bis das kleine Quadrat so weit offen ist wie deine ausgebreiteten Arme. Dein Name steht noch in seiner Ecke, mit viel Platz daneben. Vorsichtig hebst du das Blatt wieder an. Durch das Treppenfenster nach Norden siehst du die Brüstung der Leseterrasse über dem Markt." CR>)>)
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
        <TELL "In sorgfältigen Buchstaben steht auf dem Leihschein: EINZELN GELIEHENE SONNE SCHEINT NICHT FÜRS DORF. DER TAG GEHÖRT ALLEN, DIE SEINE GESCHICHTE VON DER TERRASSE HÖREN. Darunter steht in krakeliger Schrift: Ich war zuerst da." CR>)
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
;"The baker can see a wave only from the terrace. She answers what is
in the frame when she looks up, not what the player was carrying earlier."
<GLOBAL BT-BAKER-LOOKING <>>
<GLOBAL BT-BAKER-READY <>>

<ROUTINE BT-MARKET-CHAIR-F ()
 <COND (<NOT <VERB? EXAMINE>> <TELL "Der Stuhl ist weit unten auf dem Markt." CR>)
       (,BT-BAKER-READY <TELL "Die Bäckerin hält ihn jetzt mit einer Hand. Die andere hält sie ans Ohr." CR>)
       (,ON-LOAN <TELL "Zwei Beine draußen, zwei drinnen. Vor der Tür liegt kein Schatten." CR>)
       (T <TELL "Auf der dunklen Lehne zählst du fünf weiße Finger." CR>)>>

<ROUTINE BT-BAKER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,BT-BAKER>> <RFALSE>)
       (<NOT <EQUAL? ,HERE ,TERRACE>>
        <TELL "Die Öffnung in der Beckenwand gibt nur den Blick auf die halbe Bäckerei frei. Von der Terrasse aus könntet ihr einander sehen." CR>)
       (<VERB? EXAMINE LISTEN>
        <COND (,BT-BAKER-READY <TELL "Sie stützt den Stuhl an der Hüfte ab. Die freie Hand hält sie ans Ohr." CR>)
              (,ON-LOAN <TELL "Die Bäckerin hält einen Stuhl halb aus der Tür. Ihr Blick wandert von den Stuhlbeinen zu der Stelle, wo ihr Schatten sein müsste." CR>)
              (T <TELL "Mit der Schürze wischt sie das Mehl vom Stuhl. Nach drei Versuchen bleibt ein weißer Handabdruck." CR>)>)
       (<VERB? WAVE HELLO TELL>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (,BT-BAKER-LOOKING <TELL "Sie dreht sich schon um." CR>)
              (,BT-BAKER-READY <TELL "Sie nickt. Sie sieht die Seite. Jetzt wartet sie auf deine Stimme." CR>)
              (T <SETG BT-BAKER-LOOKING T>
                 <ENABLE <QUEUE I-BT-BAKER-ANSWER 2>>
                 <TELL "Du winkst mit beiden Armen. Ein Kind zupft an ihrer Schürze und zeigt nach oben." CR>)>
        <RTRUE>)
       (T <TELL "Sie steht drüben auf der anderen Seite des Platzes, außer Reichweite." CR>)>>

<ROUTINE I-BT-BAKER-ANSWER ()
 <SETG BT-BAKER-LOOKING <>>
 <COND (<NOT <EQUAL? ,HERE ,TERRACE>> <RFALSE>)
       (<IN? ,LEAF ,FRAME>
        <SETG BT-BAKER-READY T>
        <COND (<NOT <FSET? ,BT-BAKER ,TOUCHBIT>> <FSET ,BT-BAKER ,TOUCHBIT> <SCORE-UPD 3>)>
        <TELL "Die Bäckerin beschattet die Augen. Mit einem Finger zeichnet sie die breite Seite in die Luft. Dann legt sie die Hand ans Ohr." CR>)
       (,ON-LOAN <TELL "Sie zeigt auf den leeren Rahmen. Mit Daumen und Zeigefingern formt sie ein Rechteck. Du siehst es über den ganzen Platz hinweg." CR>)
       (T <TELL "Sie winkt mit der mehligen Hand. Eine kleine weiße Wolke schwebt über der Tür." CR>)>>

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
        <TELL "Edda hebt die Finger, ohne nach dem Blatt zu greifen. „Ich habe um einen Nachmittag gebeten. Die anderen sollen dafür nicht ihr Abendessen verlieren. Kannst du die Bank festhalten?“ Du behältst das Blatt." CR>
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
        <COND (<EQUAL? <ITAKE> T> <SETG BT-BAKER-READY <>> <TELL "Du hebst die beiden Klammern an und fängst das Blatt auf, bevor der Wind es erwischt." CR>)>
        <RTRUE>)
       (<AND <VERB? TAKE> <IN? ,LEAF ,CASE>>
        <COND (<FSET? ,CASE ,OPENBIT>
               <MOVE ,LEAF ,WINNER> <COND (<NOT ,BT-LOAN-SCORED> <SETG BT-LOAN-SCORED T> <SCORE-UPD 6>)> <SETG ON-LOAN T>
               <TELL "Du hebst das Morgenblatt heraus. Im kleinen Kästchen erscheint dein Name in Gold. Im selben Augenblick erlischt der schmale Streifen Sonnenlicht so sanft, dass du glaubst, du hättest geblinzelt. Morgen ist jetzt ausgeliehen. Der Tag gehört dir allein. Im Kästchen ist nur Platz für diesen einen Namen, doch unter deinem Daumen spürst du die übrigen Falten." CR>)>)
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
 <COND (,BT-BAKER-READY
        <TELL "Du lässt dir Zeit mit dem Wort, wie sie es dir beim Herausgeben des Wechselgelds beigebracht hat. Eine Silbe für jede Münze." CR>)>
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
<SYNONYM SIT SITZ>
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
 <COND (<EQUAL? ,HERE ,BT-COMMON-OVEN>
        <TELL "Lies im Wärmebuch nach. In die quadratische Vertiefung passt eine Fliese aus dem Fliesenschrank." CR>)
       (T <TELL "Die Nebenräume laufen nicht weg. Untersuche, was du erreichen kannst, oder folge dem nächsten Gang. Du kannst jederzeit in die Bibliothek zurückkehren." CR>)>>

<ROUTINE BT-DISTRICT-CODA ()
 <COND (<IN? ,BT-RED-BOOT ,BT-EDDA>
        <TELL "Neben Edda hüpft ein kleiner roter Stiefel die Straße hinunter." CR>)>
 <COND (,BT-WINDOW-ANSWERED
        <TELL "Sogar im untersten Fenster hebt sich die Hand." CR>)>
 <COND (<OR ,BT-WITNESS-DONE ,BT-HEAT-DONE ,BT-SEED-DONE ,BT-CLOCK-DONE ,BT-MEND-DONE ,BT-ROOF-DONE>
        <TELL "Du hebst das breite Blatt. In seinen Falten reicht das Tageslicht weiter, als du gedacht hast." CR>
        <COND (,BT-WITNESS-DONE <TELL "Ein neuer Kreis erscheint auf dem Blatt, in dem noch kein Name steht." CR>)>
        <COND (,BT-HEAT-DONE <TELL "Die Wärme reicht jetzt bis zu denen, die auf beiden Bänken sitzen." CR>)>
        <COND (,BT-SEED-DONE <TELL "Unter der Terrasse hörst du, wie die beiden Rinnen für das Saatgut einander antworten." CR>)>
        <COND (,BT-CLOCK-DONE <TELL "Die Uhr an der Straße lässt jetzt eine Pause, in der auch die schüchternste Stimme zu hören ist." CR>)>
        <COND (,BT-MEND-DONE <TELL "Die breite Naht der Flicker fängt das Licht auf und lässt es durch." CR>)>
        <COND (,BT-ROOF-DONE <TELL "Aus der engsten Gasse antwortet ein helles Fenster mit einem eigenen Lichtquadrat." CR>)>)>>

<ROUTINE BT-SCRIBES-STEP-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Auf dem Kinderhocker sind zwei kleine Schuhabdrücke.">
        <COND (<IN? ,BT-IVO ,HERE>
               <TELL " Ivo fährt mit dem Finger die Buchstaben seines Namens auf dem Ärmel nach. Der letzte hat sich in ein kleines Rad verwandelt.">)>
        <TELL " Im Osten liegt die Ausleihhalle." CR>
        <RTRUE>)>>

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

<ROUTINE BT-SHARE-TAG ()
 <COND (<NOT <OR <HELD? ,BT-OPEN-TAG> <IN? ,BT-OPEN-TAG ,HERE>
                 <AND <IN? ,BT-OPEN-TAG ,BT-SHORT-STOOL> <NOT <FSET? ,BT-OPEN-TAG ,INVISIBLE>>>>>
        <TELL "Zum Anbieten musst du das Schild in der Hand halten." CR>)
       (T <COND (<NOT ,BT-WITNESS-DONE> <SETG BT-WITNESS-DONE T> <SCORE-UPD 5>)>
        <MOVE ,BT-OPEN-TAG ,BT-SCRIBES-STEP>
        <FCLEAR ,BT-OPEN-TAG ,INVISIBLE>
        <TELL "Ivo dreht die leeren Handflächen nach oben und legt dann das Schildchen zwischen euch auf die Stufe. „Wenn ich es behalte, muss die nächste Person mich darum bitten. So kommen wir beide heran.“" CR>)>>

<ROUTINE BT-OPEN-TAG-F ()
 <COND (<NOT <EQUAL? ,PRSO ,BT-OPEN-TAG>> <RFALSE>)
       (<VERB? EXAMINE READ>
        <TELL "Das Ahornholz ist auf beiden Seiten glatt gerieben. Es steht kein Name darauf. Zwei helle Spuren am Rand verraten, dass man es oft aus einem Schlitz gehoben hat." CR>)
       (<AND <VERB? GIVE> <EQUAL? ,PRSI ,BT-IVO>>
        <BT-SHARE-TAG> <RTRUE>)>>

<ROUTINE V-BT-GIVE-TAG ()
 <COND (<AND <EQUAL? ,PRSO ,BT-OPEN-TAG> <EQUAL? ,PRSI ,BT-IVO>>
        <BT-SHARE-TAG> <RTRUE>)
       (<HELD? ,PRSO> <PERFORM ,V?GIVE ,PRSO ,PRSI> <RTRUE>)
       (T <TELL "Nimm es erst in die Hand." CR>)>>

<ROUTINE BT-IVO-F ()
 <COND (<AND <VERB? TELL> <EQUAL? ,PRSI ,LEAF>> <BT-IVO-HEARS-LEAF>)
       (<VERB? TELL EXAMINE>
        <COND (<HELD? ,BT-OPEN-TAG>
               <TELL "Ivo betrachtet die beiden blanken Stellen am Rand. „Da greifst du hin, wenn du es aus dem Gestell ziehst. In den unteren Schlitzen steckt kein Papier von anderen Leuten.“" CR>)
              (,ON-LOAN <TELL "Ivo hält seinen Ärmel hoch. „Heute früh konnte ich ihn ganz schreiben. Jetzt bleibt der letzte Buchstabe nicht mehr an seiner Stelle.“" CR>)
              (T <TELL "Ivo hält den Ärmel hoch. „Das I und das v kann ich blind. Beim o freue ich mich immer zu früh.“ Langsam zeichnet er einen runden Buchstaben." CR>)>)
       (<VERB? HELLO>
        <TELL "„Hallo.“ Ivo hebt den Ärmel, damit du siehst, wo das Rad anfängt." CR>)
       (<VERB? LISTEN>
        <TELL "Leise sagt er immer wieder den letzten Buchstaben. Er klingt nicht wütend. So könnte man auch pfeifen üben." CR>)>>

<ROUTINE BT-APPEALS-SEAT-F (R)
 <COND (<AND <EQUAL? .R ,M-END> <IN? ,BT-WAITING-CUSHION ,HERE>>
        <FSET ,BT-WAITING-CUSHION ,NDESCBIT> <RFALSE>)
       (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BT-WAITING-CUSHION ,HERE>
               <TELL "Aus Stücken verschiedener Mäntel wurde ein Sitzkissen zusammengenäht.">)
              (T <TELL "Ein sauberes Quadrat im Holz verrät, wo das Sitzkissen lag.">)>
        <TELL " Im Osten liegt das trockene Becken. Im Süden arbeitet eine Schuhmacherin." CR>
        <RTRUE>)>>

<ROUTINE BT-WAITING-CUSHION-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Stück hat einen Knieflicken. Ein anderes hat einen gestickten Buchstaben, der längst niemandes Anfangsbuchstabe mehr ist. Die gefalteten Mäntel darunter machen das Kissen fest genug, um es unter etwas zu klemmen." CR>)
       (<VERB? RUB> <TELL "Du klopfst das Kissen glatt. Was sich wie ein Knöchel anfühlt, ist bloß ein von innen verknoteter Faden." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WAITING-CUSHION>>
        <COND (<EQUAL? <ITAKE> T> <TELL "Du hebst das Sitzkissen auf. Auf keinem der Flicken ist ein Name aufgestickt." CR>)>
        <RTRUE>)>>

<ROUTINE BT-TILE-LOCKER-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BT-PROOF-TILE ,HERE> <TELL "Eine Gärfliese, kaum größer als ein belegtes Brot, steht auf ihrer schmalen Seite.">)
              (T <TELL "Die Nische für die Fliese ist leer. Ein heller Umriss zeigt, wo sie stand.">)>
        <TELL " Im Osten liegt der Ofen, im Norden das Faltzimmer." CR>)>>

<ROUTINE BT-PROOF-TILE-F ()
 <COND (<VERB? EXAMINE> <TELL "Zwei eingeritzte Striche am Rand unterscheiden die gemeinsame Ablage von der heißesten Stelle." CR>)
       (<VERB? KNOCK> <TELL "Die Fliese antwortet mit einem hohen, hellen Ton wie eine einzelne Tasse auf einem leeren Tisch. Du könntest sie mitnehmen." CR>)
       (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,BT-TILE-LOCKER> <FSET ,BT-PROOF-TILE ,NDESCBIT>)
              (T <FCLEAR ,BT-PROOF-TILE ,NDESCBIT>)>
        <RFALSE>)>>

<ROUTINE BT-COMMUNAL-TRIVET-F ()
 <COND (<VERB? EXAMINE> <TELL "In das flache Quadrat passt eine Gärfliese. Abgeriebene Stellen am Rand zeigen, wo Nachbarn ihre Brote abgestellt haben." CR>)
       (<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,BT-COMMUNAL-TRIVET>>
        <COND (<NOT <EQUAL? ,PRSO ,BT-PROOF-TILE>> <TELL "In die quadratische Vertiefung passt nur eine Gärfliese: " THE ,BT-PROOF-TILE ,PERIOD>)
              (,BT-HEAT-DONE <TELL "Du legst die Gärfliese in den Topfuntersetzer. Der helle Rand erstreckt sich gleichmäßig über alle vier Seiten. Als du die Fliese wieder heraushebst, bleibt die Ablage auf beiden Seiten warm." CR>)
              (T <SETG BT-HEAT-DONE T> <SCORE-UPD 3> <TELL "Du legst die Gärfliese in den Topfuntersetzer. Der helle Rand erstreckt sich gleichmäßig über alle vier Seiten. Als du die Fliese wieder heraushebst, bleibt die Ablage auf beiden Seiten warm." CR>)>)
       (<VERB? RUB> <TELL "An beiden Rändern ist es fast so warm wie in der Mitte. Die Wärme war für alle gedacht, die den Ofen benutzen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-COMMUNAL-TRIVET>> <TELL "Du lässt den Topfuntersetzer an seinem Platz. In seine flache Vertiefung passt genau die Gärfliese." CR>)>>

<ROUTINE BT-BREAD-COURT-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (,BT-HEAT-DONE <TELL "Das Brotblech steht zwischen den Bänken. Darüber flimmert die Luft. Die Treppe zum Dach ist frei.">)
              (T <TELL "Ein Ende des Brotblechs ist kalt. Die Treppe hinauf ist versperrt.">)>
        <TELL " Der Ofen liegt im Norden." CR>)>>

<ROUTINE BT-STORY-WALL-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (,BT-MIRROR-DOWN <TELL "Der Wandspiegel fängt das unterste Fenster der Gasse ein.">)
              (T <TELL "Der Wandspiegel wirft ein helles Viereck an die Decke.">)>
        <TELL " Im Norden liegt die Mondkehre, im Süden der letzte Sims. Drei Stufen führen zum Scherenschnittabsatz hinunter." CR>)>>

<ROUTINE BT-LAST-LEDGE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (,BT-MEND-DONE <TELL "Ein Leinenband hält die Luke offen. Die Leiter führt zum Schranksims hinab.">)
              (T <TELL "Die Luke nach unten ist zu. Ein gerissener Faden ragt aus dem Spalt.">)>
        <TELL " Die Nachtliste hängt am Weg nach Norden zur Geschichtenwand." CR>)>>

<ROUTINE BT-BREAD-TRAY-F ()
 <COND (<VERB? EXAMINE> <COND (,BT-HEAT-DONE <TELL "Beide Bänke haben etwas von der Wärme abbekommen. Das Blech ist an beiden Enden gleich warm." CR>) (T <TELL "Eine Kerbe im Blech markiert jeden sechsten Laib. Keine Familie sollte beim Abmessen herausfallen." CR>)>)
       (<VERB? SEARCH> <TELL "Unter dem Blech ist ein schmaler Sims für Krümel. Selbst für die Spatzen war ein Platz vorgesehen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-BREAD-TRAY>> <TELL "Du lässt das Brotblech liegen. Kerben im Blech zeigen, wie die Laibe abgezählt wurden." CR>)>>

<ROUTINE BT-COPPER-SPOUT-F ()
 <COND (<VERB? TURN SPIN MOVE>
        <SETG BT-SEED-DONE T>
        <TELL "Du drehst die gebogene Tülle, bis auf jede Seite ein Tropfen fällt. Unten in den Saatbeeten färben sich zwei Reihen Erde dunkel." CR>)
       (<VERB? EXAMINE> <COND (,BT-SEED-DONE <TELL "Die Tülle summt jetzt ohne Unterbrechung. Das kleinere Beet braucht sich keine Tropfen mehr vom größeren zu borgen." CR>) (T <TELL "Das Wasser hat einen dünnen Halbmond in die untere Lippe geschliffen. Er reicht von einem Rand zum anderen." CR>)>)
       (<VERB? LISTEN> <TELL "Aus der Wand kommt ein tiefes, gleichmäßiges Geräusch. Eine Flut würde viel lauter gegen den Stein schlagen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-COPPER-SPOUT>> <TELL "Du lässt die Kupfertülle stehen. Das Wasser hat in ihre untere Lippe einen flachen Halbmond geschliffen." CR>)>>

<ROUTINE BT-SECOND-PENDULUM-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Kreidebogen sieht aus, als hätte jemand erwartet, dass jeder Fuß seinem Takt folgt." CR>)
       (<VERB? PUSH>
        <COND (,BT-CLOCK-DONE <TELL "Der langsamere Takt lässt schon Zeit zum Atmen." CR>)
              (T <SETG BT-CLOCK-RETURN T>
                 <TELL "Du hältst das Gewicht einen Schlag lang fest. Die Kreidelinie bleibt an der Wand. Im Süden verfehlt der Hammer die Trommel. Zwischen den Schlägen ist Platz zum Klopfen." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SECOND-PENDULUM>> <TELL "Du lässt das Sekundenpendel hängen. Sein Kreidebogen gibt jedem Fuß denselben Takt vor." CR>)>>

<ROUTINE BT-WOODEN-DRUM-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Schlagfläche ist aus Stirnholz. An einer schmalen Stelle traf der Filzhammer immer ein wenig zu spät." CR>)
       (<AND <VERB? KNOCK> ,BT-CLOCK-RETURN>
        <SETG BT-CLOCK-DONE T>
        <TELL "Du schlägst in die Pause, die das Pendel gelassen hat. Der Ton bleibt lange genug in der Luft, bis ein Kind draußen in Ruhe bis zehn gezählt hat." CR>)
       (<VERB? KNOCK> <TELL "Der Ton ist weder schneller noch lauter als das Ticken von unten. Er bleibt nur lange genug in der Luft, dass noch jemand zuhören kann." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WOODEN-DRUM>> <TELL "Du lässt die Holztrommel stehen. Eine schmale Stelle zeigt, wo der Filzhammer verspätet auftraf." CR>)>>

<ROUTINE BT-RAG-TABLE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BT-LINEN-RIBBON ,HERE> <TELL "Ein Leinenband liegt flach auf dem Tisch. In einer Tasche würde es kaum Platz brauchen.">)
              (T <TELL "Ein kleiner dunkler Streifen zeigt, wo auf dem Lumpentisch ein Band lag.">)>
        <TELL " Im Westen tickt das Pendel. Im Osten liegt eine Luke." CR>)>>

<ROUTINE BT-LINEN-RIBBON-F ()
 <COND (<VERB? EXAMINE> <TELL "Unter die abgenutzten Kanten ist ein zweiter Stoffstreifen gearbeitet. So musste niemand die Kanten umsäumen." CR>)
       (<VERB? RUB> <TELL "In der Mitte ist der Stoff fester als am Rand. Er könnte eine Naht abdecken, ohne ihre Falte steif zu machen." CR>)
       (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,BT-RAG-TABLE> <FSET ,BT-LINEN-RIBBON ,NDESCBIT>)
              (T <FCLEAR ,BT-LINEN-RIBBON ,NDESCBIT>)>
        <RFALSE>)>>

<ROUTINE BT-BINDING-SEAM-F ()
 <COND (<AND <VERB? PUT-ON PUT> <EQUAL? ,PRSI ,BT-BINDING-SEAM>>
        <COND (<NOT <EQUAL? ,PRSO ,BT-LINEN-RIBBON>>
               <TELL "Zu steif. Die Naht muss sich beim Umblättern biegen können." CR>)
              (,BT-MEND-DONE <TELL "Die Naht hält. Die Luke lässt sich wieder bewegen." CR>)
              (<NOT <HELD? ,BT-LINEN-RIBBON>> <TELL "Nimm erst das Band." CR>)
              (T <SETG BT-MEND-DONE T> <SCORE-UPD 3> <REMOVE ,BT-LINEN-RIBBON>
                 <TELL "Du ziehst das Leinenband durch jedes Lochpaar. Kaum ziehst du die letzte Schlaufe glatt, schwingt die Luke nach oben, ohne die Seite einzureißen." CR>)>
        <RTRUE>)
       (<VERB? THROUGH CLIMB-FOO CLIMB-UP> <DO-WALK ,P?UP> <RTRUE>)
       (<VERB? EXAMINE OPEN RUB>
        <COND (,BT-MEND-DONE <TELL "Beim Anheben der Luke legt sich das Leinen in eine kleine Falte. Der Weg nach oben ist frei." CR>)
              (T <TELL "Beiderseits des Risses verläuft eine Reihe Löcher. Ein letzter Leinenfaden hält die Seiten zusammen. Ein ganzes Band würde reichen." CR>)>)>>

<ROUTINE BT-REPAIR-TALLY-F ()
 <COND (<VERB? EXAMINE> <TELL "Wer zuletzt hier geflickt hat, machte einen Strich für die Arbeit. Das Namensfeld blieb leer." CR>)
       (<VERB? READ> <TELL "„Ein Blatt geflickt. Es gehört weiterhin allen.“ Unter der Zeile ist Platz für einen weiteren Strich." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-REPAIR-TALLY>> <TELL "Du lässt die Flickliste hängen. Der letzte Strich steht neben einem leeren Namensfeld." CR>)>>

<ROUTINE BT-MOON-HOOK-F ()
 <COND (<VERB? EXAMINE> <TELL "Hier hing einmal ein Schirm, damit die Leute unten heraufschauen konnten, ohne geblendet zu werden." CR>)
       (<VERB? RUB> <TELL "Der Haken klappert leise, sobald der Wind dreht. Man kann von beiden Seiten daran ziehen." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-MOON-HOOK>> <TELL "Du lässt den Mondhaken in der Wand. Der Schirm daran hat einst die Augen der Leute unten geschützt." CR>)>>

<ROUTINE BT-WALL-MIRROR-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,BT-WALL-MIRROR> <EQUAL? ,PRSO ,BT-WAIT-MASK>>
        <COND (,BT-MIRROR-DOWN
               <SETG BT-ROOF-DONE T>
               <TELL "Du hältst die Schablone an den geneigten Spiegel. Zwei kleine Monde wandern über die Gasse. Am untersten Fenster hebt ein Kind zwei Finger. Du steckst die Karte wieder ein." CR>)
              (T <TELL "Beide Monde landen an der Decke. Der Spiegel steht zu steil." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "Am Rahmen ist kein Name eingraviert. Im Lot ist ein tiefer Daumenabdruck, wo jemand den Spiegel festgehalten hat." CR>
        <COND (,BT-MIRROR-DOWN <TELL "Der blanke Fuß steht in einer Kerbe mit der Aufschrift NIEDRIGES LEIHFENSTER." CR>)
              (T <TELL "Unter der jetzigen Kerbe ist eine flachere." CR>)>)
       (<VERB? TURN SPIN>
        <COND (,BT-MIRROR-DOWN
               <SETG BT-MIRROR-DOWN <>>
               <TELL "Du drehst den Spiegel bis zur alten oberen Marke zurück." CR>)
              (T <SETG BT-MIRROR-DOWN T>
                 <COND (<NOT ,BT-WINDOW-ANSWERED>
                        <SETG BT-WINDOW-ANSWERED T> <SCORE-UPD 2>
                        <TELL "Im untersten Fenster schiebt sich eine Hand ins Licht. Fünf kleine Schatten winken zurück." CR>)>
                 <TELL "Du stellst ihn flacher. Die entferntesten Fenster sehen immer noch klein aus, liegen jetzt aber im Licht vor dir." CR>
                 <TELL "Ein heller Strich zeigt die kleinen Stufen hinunter." CR>)>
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
        <CHOICE "bt.annex.entry.4" "Weiter: Obergeschoss" "osten" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SCRIBES-STEP>
        <CHOICE "bt.annex.1.3.inspect" "Kinderhocker untersuchen" "untersuche Kinderhocker" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.3.try" "Kinderhocker berühren" "berühre Kinderhocker" ,CHOICE-INTERACT 73>
        <COND (<IN? ,BT-OPEN-TAG ,BT-SHORT-STOOL>
               <CHOICE "bt.annex.ivo.sit" "Auf den Kinderhocker setzen" "setz dich auf Kinderhocker" ,CHOICE-INTERACT 74>)>
        <COND (<IN? ,BT-IVO ,HERE>
               <CHOICE "bt.annex.ivo.step" "Mit Ivo sprechen" "rede mit Ivo" ,CHOICE-INTERACT 76>)>)
       (<EQUAL? ,HERE ,BT-APPEALS-SEAT>
        <COND (<OR <IN? ,BT-WAITING-CUSHION ,HERE> <HELD? ,BT-WAITING-CUSHION>>
               <CHOICE "bt.annex.1.8.inspect" "Sitzkissen untersuchen" "untersuche Sitzkissen" ,CHOICE-INVESTIGATE 76>
               <CHOICE "bt.annex.1.8.try" "Sitzkissen abklopfen" "klopfe Sitzkissen" ,CHOICE-INTERACT 73>)>)
       (<EQUAL? ,HERE ,BT-TILE-LOCKER>
        <COND (<OR <HELD? ,BT-PROOF-TILE> <IN? ,BT-PROOF-TILE ,HERE>> <CHOICE "bt.annex.2.4.inspect" "Gärfliese untersuchen" "untersuche Gärfliese" ,CHOICE-INVESTIGATE 76> <CHOICE "bt.annex.2.4.try" "An Gärfliese klopfen" "klopfe Gärfliese" ,CHOICE-INTERACT 73> <COND (<IN? ,BT-PROOF-TILE ,HERE> <CHOICE "bt.annex.2.4.take" "Gärfliese mitnehmen" "nimm Gärfliese" ,CHOICE-PROGRESS 96>)>)>)
       (<EQUAL? ,HERE ,BT-COMMON-OVEN>
        <CHOICE "bt.annex.2.8.inspect" "Topfuntersetzer untersuchen" "untersuche Topfuntersetzer" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.8.try" "Topfuntersetzer berühren" "berühre Topfuntersetzer" ,CHOICE-INTERACT 73>
        <COND (<AND <HELD? ,BT-PROOF-TILE> <NOT ,BT-HEAT-DONE>> <CHOICE "bt.annex.2.8.heat-done" "Gärfliese auf Topfuntersetzer legen" "lege Gärfliese auf Topfuntersetzer" ,CHOICE-PROGRESS 94>)>)
       (<EQUAL? ,HERE ,BT-BREAD-COURT>
        <CHOICE "bt.annex.2.11.inspect" "Brotblech untersuchen" "untersuche Brotblech" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.11.try" "Unter das Brotblech schauen" "schau unter Brotblech" ,CHOICE-INTERACT 73>
        <COND (,BT-HEAT-DONE <CHOICE "bt.annex.2.11.up" "Hinauf: Dachauslauf" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-ROOF-OUTLET>
        <CHOICE "bt.annex.3.11.inspect" "Kupfertülle untersuchen" "untersuche Kupfertülle" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.11.try" "Kupfertülle anhören" "höre Kupfertülle" ,CHOICE-INTERACT 73>
        <COND (,BT-HEAT-DONE <CHOICE "bt.annex.3.11.down" "Hinunter: Brothof" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-SECOND-FLOOR>
        <CHOICE "bt.annex.4.1.inspect" "Sekundenpendel untersuchen" "untersuche Sekundenpendel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.1.try" "Sekundenpendel anstoßen" "stoße Sekundenpendel an" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.1.west" "Weiter: Faltzimmer" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-DAY-DRUM>
        <CHOICE "bt.annex.4.9.inspect" "Holztrommel untersuchen" "untersuche Holztrommel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.9.try" "Auf die Holztrommel klopfen" "klopfe Holztrommel" ,CHOICE-INTERACT 73>)
       (<EQUAL? ,HERE ,BT-RAG-TABLE>
        <COND (<OR <HELD? ,BT-LINEN-RIBBON> <IN? ,BT-LINEN-RIBBON ,HERE>> <CHOICE "bt.annex.5.2.inspect" "Leinenband untersuchen" "untersuche Leinenband" ,CHOICE-INVESTIGATE 76> <CHOICE "bt.annex.5.2.try" "Leinenband befühlen" "befühle Leinenband" ,CHOICE-INTERACT 73> <COND (<IN? ,BT-LINEN-RIBBON ,HERE> <CHOICE "bt.annex.5.2.take" "Leinenband mitnehmen" "nimm Leinenband" ,CHOICE-PROGRESS 96>)>)>)
       (<EQUAL? ,HERE ,BT-CABINET-LEDGE>
        <COND (<AND <NOT ,BT-MEND-DONE> <HELD? ,BT-LINEN-RIBBON>>
               <CHOICE "ledge.seam" "Die gerissene Naht flicken" "lege band auf naht" ,CHOICE-INTERACT 85>)>
        <CHOICE "bt.annex.5.11.inspect" "Flickliste untersuchen" "untersuche Flickliste" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.11.try" "Flickliste lesen" "lies Flickliste" ,CHOICE-INTERACT 73>
        <COND (,BT-MEND-DONE <CHOICE "bt.annex.5.11.up" "Hinauf: Letzter Sims" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-MOON-TURN>
        <CHOICE "bt.annex.6.1.inspect" "Mondhaken untersuchen" "untersuche Mondhaken" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.1.try" "Mondhaken berühren" "berühre Mondhaken" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.1.west" "Weiter: Leseterrasse" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-STORY-WALL>
        <CHOICE "bt.annex.6.10.inspect" "Wandspiegel untersuchen" "untersuche Wandspiegel" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.10.try" "Wandspiegel drehen" "drehe Wandspiegel" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.10.south" "Weiter: Letzter Sims" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.10.down" "Hinunter: Scherenschnittabsatz" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-LAST-LEDGE>
        <CHOICE "bt.annex.6.11.inspect" "Nachtliste untersuchen" "untersuche Nachtliste" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.11.try" "Nachtliste lesen" "lies Nachtliste" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.11.north" "Weiter: Geschichtenwand" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,BT-MEND-DONE <CHOICE "bt.annex.6.11.down" "Hinunter: Schranksims" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)>>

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
 <COND (<EQUAL? ,HERE ,LENDING>
        <CHOICE "hall.inspect" "Den Ausleihschrank untersuchen" "untersuche Ausleihschrank" ,CHOICE-INVESTIGATE 72>
        <COND (<NOT <FSET? ,CASE ,OPENBIT>>
               <CHOICE "hall.open" "Den Ausleihschrank öffnen" "öffne Ausleihschrank" ,CHOICE-PROGRESS 95>)
              (<IN? ,LEAF ,CASE>
               <CHOICE "hall.borrow" "Das letzte Morgenblatt ausleihen" "nimm Morgenblatt" ,CHOICE-PROGRESS 96>)
              (<HELD? ,LEAF>
               <CHOICE "hall.return" "Das Blatt in den Schrank zurücklegen" "lege Morgenblatt in Ausleihschrank" ,CHOICE-EXPERIMENT 38>)>
        <C-MOVE "hall.basin" "Zum Becken gehen" "norden">
        <C-MOVE "hall.folding" "Ins Faltzimmer gehen" "osten">)
       (<EQUAL? ,HERE ,BASIN>
        <CHOICE "basin.receipt" "Den alten Leihschein lesen" "lies Leihschein" ,CHOICE-INVESTIGATE 95>
        <CHOICE "basin.listen" "Der Steinrinne lauschen" "höre Steinrinne" ,CHOICE-INTERACT 43>
        <C-MOVE "basin.hall" "Zurück zur Ausleihhalle" "süden">
        <C-MOVE "basin.terrace" "Zur Leseterrasse gehen" "osten">)
       (<EQUAL? ,HERE ,FOLDING>
        <CHOICE "folding.guide" "Das Faltbrett lesen" "lies Faltbrett" ,CHOICE-INVESTIGATE 93>
        <COND (<AND ,BOARD-READ <HELD? ,LEAF> <NOT ,WIDE-LOAN>>
               <CHOICE "folding.widen" "Die alten Falten auf dem Brett öffnen" "lege Morgenblatt auf Faltbrett" ,CHOICE-PROGRESS 96>)>
        <C-MOVE "folding.hall" "Zurück zur Ausleihhalle" "westen">
        <C-MOVE "folding.terrace" "Zur Leseterrasse hinaufgehen" "norden">)
       (<EQUAL? ,HERE ,TERRACE>
        <COND (<AND <NOT ,BT-BAKER-READY> <NOT ,BT-BAKER-LOOKING>>
               <CHOICE "terrace.wave" "Der Bäckerin winken" "winke der bäckerin" ,CHOICE-INTERACT 66>)>
        <CHOICE "terrace.inspect" "Den Leserahmen genau betrachten" "untersuche Leserahmen" ,CHOICE-INVESTIGATE 73>
        <COND (<AND <HELD? ,LEAF> <OR ,WIDE-LOAN ,RECEIPT-READ>>
               <CHOICE "terrace.fit" "Das Blatt in den Rahmen einspannen" "stecke Morgenblatt in Leserahmen" ,CHOICE-PROGRESS 96>)
              (<IN? ,LEAF ,FRAME>
               <CHOICE "terrace.read" "Vom Rahmen dem Markt vorlesen" "lies Leserahmen" ,CHOICE-PROGRESS 97>
               <CHOICE "terrace.unfit" "Das Blatt aus dem Rahmen nehmen" "nimm Morgenblatt" ,CHOICE-EXPERIMENT 35>)>
        <C-MOVE "terrace.folding" "Ins Faltzimmer hinuntergehen" "süden">
        <C-MOVE "terrace.basin" "Zum Becken gehen" "westen">)>
 <COND (<IN? ,LEAF ,HERE>
        <CHOICE "recover.leaf" "Das Blatt aufheben" "nimm Morgenblatt" ,CHOICE-PROGRESS 91>)
       (<HELD? ,LEAF>
        <CHOICE "leaf.inspect" "Das mitgeführte Blatt betrachten" "untersuche Morgenblatt" ,CHOICE-INVESTIGATE 44>)>>

<GLOBAL BT-MIRROR-DOWN <>>
<GLOBAL BT-WINDOW-ANSWERED <>>

<ROUTINE BT-DRYING-PEGS-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Darunter haben sich kleine Figuren aus Karton angesammelt: ein Pferd ohne Nase und jemandes erster Versuch mit einem Mond." CR>)
       (<VERB? KNOCK>
        <TELL "Eine Klammer sagt klack. Die andere hat lauter Zähne und keine Geduld." CR>)
       (<VERB? RUB>
        <TELL "Die Klemmen fühlen sich an wie winzige Treppen, jede Stufe hält ein Stückchen von jemandes Arbeit." CR>)>>

<ROUTINE BT-WAIT-MASK-F ()
 <COND (<EQUAL? ,PRSI ,BT-WAIT-MASK> <RFALSE>)
       (<VERB? READ>
        <TELL "Um die beiden halbmondförmigen Löcher steht ein Bleistiftvermerk: ZWEI MONDE. LASS DIE SEITE OFFEN. NOCH HAT NICHT JEDER FERTIG GELESEN." CR>)
       (<VERB? EXAMINE>
        <TELL "Die beiden Löcher sind ausgeschnitten, wo jemand zweimal seinen Daumennagel aufgezeichnet hat. Genau so breit ist der Schlitz am Leihfenster." CR>)>>

<ROUTINE BT-LAST-FITTING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Das kurze Ende der Schusterbank ist glatt gerieben.">
        <COND (<NOT <IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>>
               <TELL " Die Bank wackelt.">)>
        <COND (<IN? ,BT-RED-BOOT ,BT-EDDA> <TELL " Edda hält den geflickten Stiefel im Schoß.">)
              (<IN? ,BT-EDDA ,HERE>
               <TELL " Edda beugt sich über einen roten Stiefel.">)
              (T <TELL " Roter Faden hängt an der Bank.">)>
        <COND (<IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
               <TELL " Ein Kissen steckt unter dem kurzen Bein.">)>
        <TELL " Die Stufen führen nach Norden zur Wartebank." CR>
        <RTRUE>)>>

<ROUTINE BT-FIT-BENCH-F ()
 <COND (<EQUAL? ,PRSI ,BT-FIT-BENCH>
        <COND (<VERB? PUT-UNDER> <BT-CUSHION-UNDER> <RTRUE>)
              (<AND <VERB? PUT-ON PUT> <EQUAL? ,PRSO ,BT-WAITING-CUSHION>>
               <TELL "Die Sitzfläche ist glatt. Obenauf hält das Kissen die Bank nicht ruhig. Probiere es unter dem kurzen Bein. Du behältst es in der Hand." CR>
               <RTRUE>)
              (T <RFALSE>)>)
       (<VERB? EXAMINE SEARCH LOOK-UNDER>
        <TELL "Am langen Ende kann man einen Stiefel festhalten, wenn man das kurze Ende unten hält.">
        <COND (<IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
               <TELL " Das Kissen hält das kurze Bein fest.">)
              (T <TELL " Setz dich aufs kurze Ende oder klemme etwas Festes unter das Bein, dann wäre eine Hand frei.">)>
        <CRLF> <RTRUE>)
       (<VERB? BT-SIT CLIMB-ON>
        <COND (<IN? ,BT-EDDA ,BT-LAST-FITTING>
               <TELL "Du setzt dich auf das von Knien glatt polierte Ende. Die Bank hört auf zu wackeln. Edda drückt am anderen Ende mit dem Daumen nach. Sie hält." CR>
               <BT-EDDA-STITCH>)
              (T <TELL "Das kurze Ende federt unter deinem Gewicht ein. Man kann sich hier hinsetzen, ohne auf jemandes Arbeit zu treten." CR>)>
        <RTRUE>)
       (<VERB? MOVE PUSH>
        <TELL "Das Arbeitsende wackelt, weil das gegenüberliegende Bein kürzer ist. Am kurzen Ende drücken hebt nur das andere wieder hoch." CR>)
       (<VERB? TAKE>
        <TELL "Das würde gleichzeitig den Warteplatz und Eddas Arbeitsstelle wegnehmen." CR>)>>

<ROUTINE BT-CUSHION-UNDER ()
 <COND (<NOT <EQUAL? ,PRSO ,BT-WAITING-CUSHION>>
        <TELL "Am kurzen Bein sitzt ein Splitter. Das alte Manteltuch vom Sitzkissen bei der Wartebank würde nachgeben, ohne zu reißen. Probiere das, oder setz dich ans kurze Ende." CR>)
       (<IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
        <TELL "Das Kissen steckt schon unter dem kurzen Bein." CR>)
       (<NOT <HELD? ,BT-WAITING-CUSHION>>
        <TELL "Dazu müsstest du das Kissen in der Hand halten." CR>)
       (T <MOVE ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
          <TELL "Du schiebst das Kissen unter das kurze Bein. Der alte Mantelstoff gibt ein wenig nach und hält dann. Man muss nicht auf dem Sitz bleiben." CR>
          <COND (<IN? ,BT-EDDA ,BT-LAST-FITTING> <BT-EDDA-STITCH>)>)>
 <RTRUE>>

<ROUTINE BT-FIT-FOOT-F ()
 <COND (<EQUAL? ,PRSI ,BT-FIT-FOOT>
        <COND (<VERB? PUT-UNDER PUT> <BT-CUSHION-UNDER> <RTRUE>)
              (T <RFALSE>)>)
       (<VERB? EXAMINE SEARCH LOOK-UNDER>
        <COND (<IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
               <TELL "Eine Ecke des Kissens ragt noch heraus. Daran kann man es wieder herausziehen." CR>)
              (T <TELL "Unter dem kürzesten Bein fällt Tageslicht durch. Ein Stück festes Tuch würde in den Spalt passen." CR>)>)
       (<VERB? OPEN CLOSE> <TELL "Das ist ein Stück Holz, keine Schublade." CR>)>>

<ROUTINE BT-EDDA-STITCH ()
 <COND (<IN? ,BT-EDDA ,BT-LAST-FITTING>
        <COND (<IN? ,BT-RED-BOOT ,BT-EDDA>
               <TELL "Edda prüft die beiden Stiche. „Halten noch“, sagt sie. „Alle beide.“" CR>
               <RTRUE>)>
        <SCORE-UPD 5>
        <MOVE ,BT-RED-BOOT ,BT-EDDA>
        <TELL "Edda schiebt den Stiefel ans Arbeitsende und zieht zwei schnelle Stiche durch die Stelle, wo der Kleber halten sollte. „Das hält bis zu seiner Tür.“ Sie prüft die Sohle einmal. „Ich wollte eigentlich den Nachmittag ausleihen. Was ich wollte, war, mit ihm noch bei Tageslicht nach Hause zu gehen.“ Sie legt den Stiefel in den Schoß." CR>)>
 <RTRUE>>

<ROUTINE BT-EDDA-F ()
 <COND (<AND <VERB? EXAMINE TELL HELLO> <IN? ,BT-RED-BOOT ,BT-EDDA>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <TELL "Edda fährt mit dem Daumen über die Stiche. „Sieh mal. Es ist sogar noch ein bisschen Nachmittag übrig.“" CR>)
       (<VERB? EXAMINE TELL>
        <COND (<AND <VERB? TELL> <EQUAL? ,PRSI ,LEAF>>
               <TELL "„Wenn ich deinen ganzen Nachmittag nehme, kann jemand anderes seinen nicht beenden“, sagt Edda. Sie streicht eine nasse Locke aus dem Gesicht. „Hast du eine Hand frei? Die Bank wackelt beim Nähen.“" CR>)
              (T <TELL "„Ich habe meinen Namen für mehr Nachmittag eingetragen“, sagt Edda. Sie klemmt die rote Sohle mit dem Daumen fest. „Dazu braucht man beim Nähen zwei Hände und noch eine dritte, damit die Bank ruhig bleibt. Wenn du Zeit hast, am kurzen Ende zu sitzen, würde das reichen.“" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <RTRUE>)
       (<VERB? HELLO>
        <TELL "„Hallo“, sagt Edda. Den Stiefel legt sie dabei nicht ab." CR>)>>

<ROUTINE BT-RED-BOOT-F ()
 <COND (<VERB? EXAMINE>
        <COND (<IN? ,BT-RED-BOOT ,BT-EDDA>
               <TELL "Zwei Stiche kreuzen den Riss. Einer ist ein wenig krumm, aber von innen kommt der Absatz an die Stelle nicht heran." CR>)
              (T <TELL "Die Sohle löst sich an der Spitze. Rund um die Innenseite sind die Abdrücke eines kleinen Fußes, der es immer eilig hatte, die Tür aufzumachen." CR>)>)
       (<VERB? RUB>
        <TELL "Das rote Leder faltet sich unter dem Daumen, von Jahren, in denen sich jemand lieber hinkniete als bückte." CR>)
       (<VERB? TAKE>
        <TELL "Der Stiefel wartet nicht auf einen Ausleiher. Jemand möchte ihn nach Hause tragen." CR>)>>

;"Das kurze Bein und das Kissen bestimmen diese Handlung. KLEMME ist
  eine weitere natürliche Schreibweise für das Schieben von etwas unter ein Objekt."
<SYNTAX WEDGE OBJECT (HELD CARRIED HAVE) UNDER OBJECT = V-PUT-UNDER>
<SYNTAX WEDGE OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNONYM WEDGE KEILE KLEMME>
