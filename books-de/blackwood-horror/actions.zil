;"Eskalierender Kälteschaden, inspiriert von The Lurking Horror's Schneesturm.
   Einmal pro Belichtungs-Tick aufrufen. Das Buch verwaltet den Uhrzeitplan und liefert
   eine LTABLE aus (Zug, Text)-Tabellen, einen tödlichen Schwellwert und Prosatext.
   Nur true zurückgeben bei spielersichtbaren Ereignissen, damit WAIT bei stillen Ticks weiterlaufen kann."
<GLOBAL COLD-EXPOSURE 0>

<ROUTINE HORROR-COLD-TURN (EXPOSED? WARNINGS FATAL-AT FATAL-TEXT
                         "OPTIONAL" (RECOVERY <>) "AUX" (INDEX 1) WARNING)
    <COND (<NOT .EXPOSED?>
           <COND (<AND .RECOVERY <G? ,COLD-EXPOSURE 0>>
                  <SETG COLD-EXPOSURE 0>
                  <TELL .RECOVERY CR>
                  <RTRUE>)>
           <SETG COLD-EXPOSURE 0>
           <RFALSE>)>
    <SETG COLD-EXPOSURE <+ ,COLD-EXPOSURE 1>>
    <COND (<NOT <L? ,COLD-EXPOSURE .FATAL-AT>>
           <JIGS-UP .FATAL-TEXT>
           <RTRUE>)>
    <REPEAT ()
        <COND (<G? .INDEX <GET .WARNINGS 0>> <RFALSE>)>
        <SET WARNING <GET .WARNINGS .INDEX>>
        <COND (<EQUAL? ,COLD-EXPOSURE <GET .WARNING 0>>
               <TELL <GET .WARNING 1> CR>
               <RTRUE>)>
        <SET INDEX <+ .INDEX 1>>>>

;"Kern-Spielaktionen."
; === PSEUDO-ROUTINEN (Szenerie-Wörter für RECEPTION-ROOM) ===

<ROUTINE NEST-PSEUDO ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein altes Vogelnest, in den Kaminrost geklemmt. Längst verlassen -- wie alles andere hier." CR>)
          (<VERB? LOOK-INSIDE SEARCH>
           <TELL "Nur ein paar graue Federn und die zerbrochene Schale eines Eies, das nie schlüpfte." CR>)
          (<VERB? TAKE>
           <TELL "Das Nest würde dir in der Hand auseinanderfallen." CR>)
          (<VERB? RUB>
           <TELL "Trockene Zweige und eine Auskleidung aus etwas Weichem und Grauem, das einmal Haar gewesen sein könnte." CR>)>>

<ROUTINE ASHES-PSEUDO ()
    <COND (<VERB? EXAMINE>
           <TELL "Kalte graue Asche. Nichts von Wert." CR>)
          (<VERB? SEARCH>
           <TELL "Du siebst die Asche durch. Nur Ruß und alte Kohle." CR>)
          (<VERB? RUB>
           <TELL "Die Asche ist bis auf den Grund kalt. Hier hat seit sehr langer Zeit niemand mehr Feuer gemacht." CR>)
          (<VERB? SMELL>
           <TELL "Alte Kohle, und darunter etwas schwach Süßliches, wie verbranntes Papier." CR>)>>

; === ENTDECKUNG ===

"Ein Blick erfasst einen Behälter, nicht was darin liegt. Regale, Wannen, Spinde und
Behälter behalten ihren Inhalt für sich, bis der Spieler sie untersucht oder durchsucht,
so wie Zork I den Inhalt des Briefkastens erst nach dem Öffnen auflistet. UNCOVER
öffnet einen solchen Behälter und gibt beim ersten Mal true zurück."

<ROUTINE UNCOVER (CONT)
    <COND (<FSET? .CONT ,OPENBIT> <RFALSE>)>
    <FSET .CONT ,OPENBIT>
    <FSET .CONT ,TOUCHBIT>
    <RTRUE>>

"Der Messingsschlüssel liegt unter den Empfangspapieren, INVISIBLE bis sie
durchsucht werden, so wie Zork I das Gitterrost unter den Blättern versteckt."

<ROUTINE RECEPTION-PAPERS-F ()
    <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE LOOK-UNDER MOVE READ>
           <COND (<AND <FSET? ,BRASS-KEY ,INVISIBLE> <IN? ,BRASS-KEY ,RECEPTION-ROOM>>
                  <FCLEAR ,BRASS-KEY ,INVISIBLE>
                  <THIS-IS-IT ,BRASS-KEY>
                  <TELL "Du siebst Aufnahmeformulare und von Feuchtigkeit zerfressene Rechnungen durch. Darunter liegt ein kleiner Messingsschlüssel, kalt beim Anfassen." CR>)
                 (T
                  <TELL "Aufnahmeformulare und Rechnungen, von Feuchtigkeit zu Brei geworden. Sonst verbirgt sich nichts darunter." CR>)>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Die Papiere zerfallen in deinen Händen, nass und grau." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Sie riechen nach nasser Pappe und Schimmel." CR>)
          (<VERB? RUB>
           <TELL "Das Papier ist kalt und glitschig, mehr Brei als Seite." CR>)>>

; === RAUMAKTIONS-ROUTINEN (Dynamische Beschreibungen) ===

<ROUTINE RECEPTION-ROOM-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Der Eichenschreibtisch riecht nach nassem Papier.">
           <COND (<FSET? ,BOTTOM-DRAWER ,OPENBIT>
                  <TELL " Die unterste Schreibtischschublade steht offen.">)
                 (<AND <FSET? ,BRASS-KEY ,INVISIBLE> <IN? ,BRASS-KEY ,RECEPTION-ROOM>>
                  <TELL " Etwas glänzt in den Papieren auf dem Boden.">)
                 (T
                  <TELL " Feuchte Papiere bedecken den Boden.">)>
           <TELL " Ein Nest sitzt im kalten Kamin. Das Aktenbüro liegt nördlich und die Eingangshalle östlich." CR>)>>

<ROUTINE PATIENT-WARD-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Zerbrochenes Glas knirscht zwischen verrosteten Bettgestellen.">
           <COND (<IN? ,CHILD-DRAWING ,PATIENT-WARD>
                  <TELL " Eine Kinderzeichnung in Wachsmalkreide ist am nächsten Rahmen angesteckt.">)>
           <COND (,CHAINS-CUT-FLAG
                  <TELL " Die schwere Tür nördlich steht offen auf Dunkelheit.">)
                 (T
                  <TELL " Ketten halten die Tür nördlich verschlossen.">)>
           <TELL " Die Eingangshalle liegt zurück westlich. Ein schmaler Besuchsgang öffnet sich östlich." CR>)>>

<ROUTINE BASEMENT-CORRIDOR-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Rostige Rohre führen den Kellerflur entlang, niedrig und düster.">
           <COND (<AND ,VALVE-TURNED-FLAG ,BOILER-LIT>
                  <TELL " Dampf zischt um ein Radventil.">)
                 (T <TELL " Kaltes Wasser tropft an einem Radventil vorbei.">)>
           <TELL " Treppen führen zur Halle hoch. Der Heizungskeller liegt östlich und der Lagerraum westlich. Wasser tropft den Hang nördlich hinunter." CR>)>>

<ROUTINE FLOODED-PASSAGE ()
    <COND (<CARRYING-LIGHT?> ,FLOODING-CHAMBER)
          (T
           <TELL "Jenseits des letzten Lichts schlägt Wasser gegen unsichtbare Stufen. Du hältst am Schwellenwert inne: Du brauchst ein brennendes Licht, bevor du die überflutete Kammer betrittst." CR>
           <RFALSE>)>>

"Im überfluteten Flügel gibt es kein eigenes Licht. Beide Zugänge verlangen eine brennende
Laterne in der Hand (eine hinter sich auf dem Boden brennende Laterne erleuchtet den Weg
nach vorne nicht), und die Laterne kann darin weder gelöscht noch abgestellt werden, sodass
der Spieler nie im Dunkeln steht."

<ROUTINE UNLIT-STAIRWAY ()
    <COND (<CARRYING-LIGHT?> ,ELECTROSHOCK-THEATER)
          (T
           <TELL "Der Treppenabgang stürzt in eine Schwärze, die das graue Licht des Decks nicht erreicht. Du brauchst ein brennendes Licht, bevor du hinuntergehst." CR>
           <RFALSE>)>>

<ROUTINE CARRYING-LIGHT? ()
    <AND ,LANTERN-LIT-FLAG <IN? ,OIL-LANTERN ,WINNER>>>

<ROUTINE UNLIT-WING? ()
    <NOT <FSET? ,HERE ,ONBIT>>>

<ROUTINE BOILER-ROOM-FCN (RARG)
    <COND (<AND <EQUAL? .RARG ,M-BEG> <VERB? BURN> <EQUAL? ,PRSO ,IRON-BOILER>>
           ;"Bevor die geerbte Flammenprüfung eine unbeleuchtete Laterne beantworten kann."
           <V-IGNITE>
           <RTRUE>)
          (<EQUAL? .RARG ,M-LOOK>
           <TELL "Ruß schwärzt den Raum.">
           <COND (,BOILER-LIT <TELL " Der Kessel ist jetzt wach, seine Feuerkammer glüht.">)
                 (<IN? ,LUMP-OF-COAL ,IRON-BOILER> <TELL " Kohle sitzt unangezündet im Kessel.">)
                 (T <TELL " Ein eiserner Kessel steht kalt.">)>
           <TELL " Ein Kohlebehälter und eine Werkbank flankieren ihn. Der Flur liegt zurück westlich." CR>)>>

<ROUTINE HYDROTHERAPY-ROOM-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Fleckige Wannen stehen unter gerissenen Schläuchen.">
           <COND (<FSET? ,MEDICINE-CABINET ,OPENBIT>
                  <TELL " Der Medizinschrank steht offen.">)
                 (,CABINET-THAWED
                  <TELL " Schmelzwasser läuft am Medizinschrank herunter.">)
                 (T
                  <TELL " Frost versiegelt den Medizinschrank.">)>
           <TELL " Der Wäschegangabsatz liegt östlich und die überflutete Kammer westlich." CR>)>>

<ROUTINE FLOODING-CHAMBER-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Jeder Schritt hallt in der weiten überfluteten Kammer.">
           <COND (,STEAM-DOOR-OPEN
                  <TELL " Dampf kräuselt sich aus der offenen Tür zum gekachelten Raum östlich.">)
                 (T
                  <TELL " Rost versiegelt die Metalltür östlich.">)>
           <TELL " Der Gang wird nördlich enger. Der Flur liegt südlich." CR>)>>

<ROUTINE OVERGROWN-GARDEN-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Eine tote Eiche überragt hüfthohe Wildkräuter.">
           <COND (<IN? ,PATIENT-189 ,OVERGROWN-GARDEN>
                  <TELL " Patient 189 steht unter den toten Rosen.">)>
           <TELL " Ein schwacher Pfad führt nördlich zur Kapelle.">
           <COND (,CHAPEL-UNLOCKED
                  <TELL " Ihre Eichentür steht offen.">)
                 (T
                  <TELL " Ihre Eichentür ist verschlossen.">)>
           <COND (<FSET? ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT>
                  <TELL " Ein offener Fensterladen führt östlich in den Zeugenraum.">)
                 (T <TELL " Ein Fensterladen versperrt den Weg östlich.">)>
           <TELL " Die Kantine liegt südlich, die Regenveranda westlich. Stufen neben einer Sonnenuhr führen hinunter." CR>)>>

<ROUTINE OAK-DESK-DESC-F (RARG)
    <COND (<EQUAL? .RARG ,M-OBJDESC>
           <COND (<AND <FSET? ,BOTTOM-DRAWER ,OPENBIT> <FIRST? ,BOTTOM-DRAWER>>
                  <PRINT-CONT ,BOTTOM-DRAWER>)>
           <RTRUE>)>>

<ROUTINE DIRECTORS-OFFICE-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Der Schreibtisch des Direktors ist noch immer poliert.">
           <COND (<FSET? ,WALL-SAFE ,INVISIBLE> <TELL " Dr. Mordecais Porträt hängt darüber.">)
                 (T <TELL " Darüber hängt das Porträt auf seinem Scharnier zur Seite geschwungen und zeigt ">
                    <COND (<FSET? ,WALL-SAFE ,OPENBIT> <TELL "einen offenen">) (T <TELL "einen">)>
                    <TELL " dahinter verborgenen Wandtresor.">)>
           <TELL " Eine filzgefütterte Tür führt westlich in den Verwaltungsflügel." CR>)>>

; === AKTIONSHANDLER ===

<SYNTAX SAY HELLO = V-SAY-HELLO>
<SYNTAX HINT = V-HINTS>
<SYNONYM HINT HINTS>
<SYNTAX PEEL OBJECT = V-MOVE PRE-MOVE>
<SYNTAX SCRAPE OBJECT = V-SCRAPE>
<SYNTAX SCRAPE OBJECT WITH OBJECT = V-SCRAPE>
<SYNTAX INJECT OBJECT WITH OBJECT = V-INJECT>
<SYNTAX SHOW OBJECT (HELD CARRIED HAVE) TO OBJECT = V-SHOW>
<SYNTAX KINDLE OBJECT WITH OBJECT = V-IGNITE>
<SYNTAX TURN OBJECT (FIND TURNBIT) (HELD CARRIED ON-GROUND IN-ROOM) = V-TURN-BARE>
<SYNTAX LISTEN = V-LISTEN-AROUND>
<SYNTAX SMELL = V-SMELL-AROUND>
<SYNTAX SITDOWN = V-SIT-DOWN>
<SYNTAX SITDOWN ON OBJECT = V-CLIMB-ON>
<SYNTAX SITDOWN IN OBJECT = V-CLIMB-ON>
<SYNTAX GREET = V-BARE-HELLO>
<SYNTAX GREET OBJECT = V-GREET-OBJECT>

<ROUTINE BRASS-PLAQUE-F ()
         <COND (<VERB? TAKE MOVE>
                <TELL "Die Tafel ist fest mit dem Eisentor verbolzt." CR>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Unter deinem Daumen sind die erhabenen Buchstaben scharf und kalt, und die Korrosion löst sich als grüner Staub." CR>)
          (<VERB? KNOCK KICK>
           <TELL "Die Tafel gibt einen dumpfen Klang zurück, und das ganze Tor zittert auf seinen Angeln." CR>)
          (<VERB? SMELL>
           <TELL "Es riecht nach alten Kupfermünzen." CR>)>>

<ROUTINE CHILD-DRAWING-F ()
         <COND (<VERB? EXAMINE READ>
                <TELL "Eine Kinderzeichnung in Wachsmalkreide ist am Bettrahmen angesteckt: eine gelbe Sonne über einer Strichfigur mit ausgestreckten Armen und das Wort »HEIM«, so fest ins Papier gedrückt, dass die Wachsmalkreide an einigen Stellen durchgerissen hat." CR>
                <COND (,BH-VISIT-HEARD
                       <TELL "Die Handflächen der Strichfigur sind flach. Du erkennst, wie sie auf dem Kiefernsims geruht haben müssten, während jemand auf der anderen Seite wartete." CR>)>
                <RTRUE>)
               (<VERB? TAKE MOVE>
                <TELL "Das spröde Papier würde zerbröseln, wenn du versuchtest, es von dem rostigen Stecknadel zu entfernen." CR>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Wachsmalkreide ist wachsig und dick, wo das Wort am härtesten gedrückt wurde." CR>)
          (<VERB? SMELL>
           <TELL "Es riecht schwach nach Wachs, dem einzigen sauberen Geruch auf der Station." CR>)>>

<ROUTINE FILING-CABINETS-F ()
         <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE OPEN>
                <COND (<EQUAL? ,HERE ,RECEPTION-ROOM>
                       <TELL "Die Empfangskarteiordner stehen offen und leer. Ihre Beschriftungen sind verblasst, und Feuchtigkeit hat die verbliebenen Papierfetzen zu grauem Brei zusammengeklebt." CR>)
                      (T
                       <TELL "Die umgestürzten Schränke wurden geleert. Verbogene Schubladen klaffen offen zwischen wassergetränkten Verwaltungsformularen." CR>)>
                <RTRUE>)
          (<VERB? KNOCK KICK>
           <TELL "Das Metall dröhnt hohl. Jede Schublade ist leer." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Die Schränke sind dort, wo sie stehen, verrostet. Sie rühren sich nicht." CR>)
          (<VERB? SMELL>
           <TELL "Nasse Pappe und Rost." CR>)>>

<ROUTINE DESK-F ()
         <COND (<VERB? EXAMINE LOOK-INSIDE OPEN>
                <TELL "Eine dicke Staubschicht bedeckt das Eichenholz. Der Schreibtisch hat drei Schubladen. Die oberen beiden sind zerbrochen und leer. Die unterste Schublade ist intakt">
                <COND (<FSET? ,BOTTOM-DRAWER ,OPENBIT> <TELL " und steht offen.">)
                      (T <TELL " aber abgeschlossen; eine Ziffer 3 ist neben ihrem Schlüsselloch eingraviert.">)>
                <CRLF>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Dein Finger hinterlässt eine saubere Spur im Staub. Das Eichenholz darunter ist noch immer dunkel und gut." CR>)
          (<VERB? KNOCK>
           <TELL "Der Schreibtisch klingt überall massiv, außer an der untersten Schublade, die hohl zurückhallt." CR>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter dem Schreibtisch ist nur Staub und ein toter Motte." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Der Schreibtisch ist zu schwer zum Verschieben. Seine Füße haben sich in die weichen Bodendielen eingesenkt." CR>)>>

<ROUTINE PATIENT-FILE-F ()
         <COND (<VERB? READ EXAMINE>
                <COND (<NOT ,PATIENT-FILE-LORE>
                       <SETG PATIENT-FILE-LORE T>
                       <SETG PATIENT-LORE <+ ,PATIENT-LORE 1>>)>
                <TELL "Ein Aktenordner mit der Aufschrift »Patient 189 - VERTRAULICH«. Darin Krankenakten und Notizen: »Proband zeigt außerordentliche Schmerzresistenz. Geisteszustand verschlechtert sich. Empfehle Verlegung in die Isolierstation. Dr. Mordecai hat persönliches Interesse an diesem Fall bekundet. Nachtrag: Patient für experimentelle Behandlung in die Kapelle verlegt. 1. Nov. 1952.« Darunter ein Aktenvermer, der den Verlegungsschein ins Aktenbüro schickt." CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Altes Papier und abgestandener Zigarettenrauch, als hätte jemand diese Akte viele Male, spät in der Nacht, gelesen." CR>)
          (<VERB? RUB>
           <TELL "Der Ordner ist an einer Ecke weich, abgenutzt von einem Daumen." CR>)>>

"Der Schrank behält seinen Inhalt für sich, bis der Spieler nachschaut: Seine Tür steht einen Spalt auf,
sodass das Untersuchen die Tür weit öffnet, wie das Öffnen es tut."

<ROUTINE OPERATING-THEATER-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Leere Ränge umgeben einen fleckigen Operationstisch.">
           <COND (<FSET? ,METAL-CABINET ,OPENBIT>
                  <TELL " Ein Metallschrank steht offen neben den Rängen.">)
                 (T
                  <TELL " Ein Metallschrank steht leicht angelehnt.">)>
           <TELL " Der Leseraum liegt nördlich. Eine durchhängende Tür im Süden führt zurück zur Halle." CR>)>>

<ROUTINE CABINET-DESC-F (RARG)
    <COND (<EQUAL? .RARG ,M-OBJDESC>
           <COND (<FSET? ,METAL-CABINET ,OPENBIT>
                  <COND (<FIRST? ,METAL-CABINET>
                         <PRINT-CONT ,METAL-CABINET>)>)>
           <RTRUE>)>>

<ROUTINE CABINET-F ()
         <COND (<AND <VERB? OPEN>
                     <FSET? ,METAL-CABINET ,OPENBIT>>
                <TELL "Die Schranktür hängt bereits weit offen." CR>
                <RTRUE>)
               (<VERB? EXAMINE LOOK-INSIDE OPEN SEARCH>
                <COND (<FSET? ,METAL-CABINET ,OPENBIT>
                       <TELL "Die Schranktür hängt weit offen auf steifen Angeln. Die Regale halten verrostete medizinische Instrumente">)
                      (T
                       <FSET ,METAL-CABINET ,OPENBIT>
                       <FSET ,METAL-CABINET ,TOUCHBIT>
                       <TELL "Du öffnest die Schranktür auf ihren steifen Angeln. Die Regale halten verrostete medizinische Instrumente">)>
                <COND (<OR <IN? ,SCALPEL ,METAL-CABINET> <IN? ,ETHER-BOTTLE ,METAL-CABINET>>
                       <TELL ", und darunter">
                       <COND (<IN? ,SCALPEL ,METAL-CABINET> <TELL " ein Skalpell">)>
                       <COND (<AND <IN? ,SCALPEL ,METAL-CABINET> <IN? ,ETHER-BOTTLE ,METAL-CABINET>> <TELL " und">)>
                       <COND (<IN? ,ETHER-BOTTLE ,METAL-CABINET> <TELL " eine Flasche">)>)>
                <TELL "." CR>
                <RTRUE>)
               (<AND <VERB? CLOSE>
                     <FSET? ,METAL-CABINET ,OPENBIT>>
                <FCLEAR ,METAL-CABINET ,OPENBIT>
                <TELL "Die Tür schwingt auf ihrem verzogenen Rahmen zurück und kommt leicht angelehnt zur Ruhe." CR>
                <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Das dünne Metall dröhnt, und etwas rasselt auf einem Regal innen." CR>)
          (<VERB? SMELL>
           <TELL "Rost und der Geist von Karbol." CR>)>>

<ROUTINE HEAVYDOOR-F ()
         <COND (<VERB? THROUGH> <DO-WALK ,P?NORTH> <RTRUE>)
          (<AND <VERB? EXAMINE>
                     <NOT ,CHAINS-CUT-FLAG>>
                <TELL "Eine Kette hängt locker um einen Griff. Ihr Vorhängeschloss ist durchgerostet; ein alter Lederriemen aus einer Zwangsjacke wurde um beide Griffe gebunden, um die Tür geschlossen zu halten. Tiefe Fingernagel-Kratzer furchen das Holz. Eine angelaufene Tafel liest: »LEICHENHALLE«." CR>
                <RTRUE>)
               (<AND <VERB? EXAMINE>
                     ,CHAINS-CUT-FLAG>
                <TELL "Die Tür steht offen, die Ketten liegen in einem Haufen auf dem Boden. Dahinter liegt Dunkelheit." CR>
                <RTRUE>)
               (<AND <VERB? OPEN>
                     <NOT ,CHAINS-CUT-FLAG>>
                <TELL "Die Kette ist locker, aber ein Lederriemen bindet die Griffe fest zusammen." CR>
                <RTRUE>)
               (<VERB? OPEN>
                <TELL "Die Tür steht bereits offen. Die Leichenhalle liegt nördlich." CR>
                <RTRUE>)
               (<VERB? CLOSE>
                <COND (,CHAINS-CUT-FLAG
                       <TELL "Die Tür ist auf ihren Angeln abgesunken und schwingt nicht mehr zurück." CR>)
                      (T
                       <TELL "Die Tür ist bereits zugebunden." CR>)>
                <RTRUE>)
               (<VERB? KNOCK>
                <TELL "Du klopfst an die Tür. Der Klang hallt hohl. Keine Antwort kommt von innen." CR>
                <RTRUE>)
               (<VERB? LISTEN>
                <TELL "Du drückst dein Ohr an die Tür. Von jenseits kommt eine unheimliche Stille -- zu vollständig, zu absolut." CR>
                <RTRUE>)
          (<VERB? PUSH>
           <COND (,CHAINS-CUT-FLAG <TELL "Die Tür ist auf ihren Angeln abgesunken und schwingt nicht weiter." CR>)
                 (T <TELL "Die Tür gibt einen Fingerbreit nach, und der Riemen knarzt straff." CR>)>)
          (<VERB? RUB>
           <TELL "Deine Fingerspitzen passen genau in die Kratzer im Holz. Du nimmst die Hand weg." CR>)
          (<VERB? KICK>
           <TELL "Die Tür dröhnt, und der Klang läuft die Länge der Station entlang und zurück." CR>)>>

<ROUTINE CHAINS-F ()
         <COND (<AND <VERB? ATTACK CUT> ,PRSI <NOT <EQUAL? ,PRSI ,SCALPEL>>>
                <TELL "Das hat keine scharfe Klinge, die fein genug ist, um die Lederbefestigung durchzuschneiden." CR>
                <RTRUE>)
               (<AND <VERB? EXAMINE>
                     <NOT ,CHAINS-CUT-FLAG>>
                <TELL "Die Eisenkette hängt locker: das Vorhängeschloss ist durchgerostet. Was die Griffe zusammenhält, ist ein Lederriemen aus einer Zwangsjacke, steif vor Alter und fest um sie gezogen. Eine schmale Klinge könnte darunter gleiten." CR>
                <RTRUE>)
               (<AND <VERB? ATTACK CUT>
                     <NOT ,CHAINS-CUT-FLAG>
                     <NOT <IN? ,SCALPEL ,WINNER>>>
                <TELL "Du kannst den Lederknoten nicht mit den Fingern lösen. Du brauchst ein scharfes Werkzeug, um den Riemen durchzuschneiden." CR>
                <RTRUE>)
               (<AND <VERB? ATTACK CUT>
                     <NOT ,CHAINS-CUT-FLAG>
                     <IN? ,SCALPEL ,WINNER>>
                <TELL "Du schiebst " D ,SCALPEL " unter den Lederriemen und schneidest ihn durch. Der Riemen bricht; die lockeren Ketten fallen mit einem Poltern herunter. Die schwere Tür knarzt auf, und dahinter liegt ein Gang nördlich in die Dunkelheit." CR>
                <SETG CHAINS-CUT-FLAG T>
                <SCORE-OBJ ,CHAINS>
                <REMOVE ,CHAINS>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Kette ist kalt; der Lederriemen ist steif wie Holz unter deinen Fingern." CR>)
          (<VERB? MOVE>
           <TELL "Die lockere Kette gleitet und klingelt gegen die Griffe, aber der Riemen hält die Tür geschlossen." CR>)
          (<VERB? KICK>
           <TELL "Die Kette klirrt und schwankt. Der Riemen kümmert das nicht." CR>)>>

<ROUTINE MORGUE-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Kälte beißt in deine Finger. Kühlschubladen flankieren einen Stahl-Seziertisch.">
           <COND (<AND <FSET? ,REFRIGERATED-DRAWERS ,OPENBIT> <IN? ,STRANGE-SERUM ,REFRIGERATED-DRAWERS>>
                  <TELL " Ein grünes Leuchten quillt aus der einen herausgezogenen Schublade.">)
                 (<FSET? ,REFRIGERATED-DRAWERS ,OPENBIT>
                  <TELL " Die geöffneten Schubladen sind dunkel.">)
                 (<IN? ,STRANGE-SERUM ,REFRIGERATED-DRAWERS>
                  <TELL " Ein schwaches Leuchten sickert am Rand einer Schublade heraus.">)
                 (T
                  <TELL " Die Schubladen sind dunkel.">)>
           <TELL " Der einzige Ausweg führt zurück südlich zur Station." CR>)>>

<ROUTINE DRAWERS-F ()
         <COND (<VERB? EXAMINE LOOK-INSIDE OPEN SEARCH>
                <UNCOVER ,REFRIGERATED-DRAWERS>
                <TELL "Die Kühlgeräte säumen beide Wände. Die meisten Schubladen sind leer oder enthalten nur Knochen.">
                <COND (<IN? ,STRANGE-SERUM ,REFRIGERATED-DRAWERS>
                       <TELL " Du ziehst die eine heraus, die angelehnt war: innen gibt eine Phiole mit leuchtendem Serum ein unheimliches Schimmern von sich.">)>
                <TELL CR>
                <RTRUE>)
               (<VERB? CLOSE>
                <TELL "Die Dichtungen der Schubladen sind seit langem verrottet; sie bleiben nicht geschlossen." CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Kaltes Metall und ein süßlicher Chemikaliengeruch." CR>)
          (<VERB? LISTEN>
           <TELL "Ein dünnes elektrisches Summen kommt von hinter den Schubladen, obwohl hier eigentlich nichts mehr Strom haben sollte." CR>)
          (<VERB? KNOCK>
           <TELL "Jede Schublade antwortet mit einem flachen, dumpfen Klopfen." CR>)>>

<ROUTINE DISTABLE-F ()
         <COND (<VERB? EXAMINE LOOK-INSIDE>
                <TELL "Der Seziertisch ist aus rostfreiem Stahl mit in die Oberfläche gemeißelten Ablaufrinnen. Dunkle Flecken sammeln sich in den Rillen.">
                <COND (<IN? ,CANVAS-BUNDLE ,DISSECTION-TABLE> <TELL " Ein menschenförmiges Bündel liegt unter fleckigem Segeltuch.">)>
                <COND (<AND <IN? ,MORDECAI-JOURNAL ,MORGUE> <NOT <FSET? ,MORDECAI-JOURNAL ,TOUCHBIT>>>
                       <TELL " Ein kleiner Schreibtisch am Fußende des Tisches hält ein Tagebuch.">)>
                <CRLF>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Der Stahl ist so kalt, dass er fast brennt." CR>)
          (<VERB? SMELL>
           <TELL "Bleichmittel, und unter dem Bleichmittel etwas, das Bleichmittel nicht entfernen konnte." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Der Tisch ist über dem Bodenabfluss festgeschraubt." CR>)>>

<ROUTINE JOURNAL-F ()
         <COND (<VERB? READ EXAMINE>
                <TELL "Dr. Mordecais persönliches Tagebuch. Der letzte Eintrag ist auf den 31. Oktober 1952 datiert. Die Handschrift wird zunehmend unregelmäßig: »Der Proband zeigte bemerkenswerte Widerstandskraft. Aber das Serum... es hat etwas Grundlegendes verändert. Patient 237 starb auf dem Tisch, doch ich schwöre, dass ich Stunden später Bewegung sah. Die Augen... die Augen öffneten sich. Ich habe einen schrecklichen Fehler gemacht. Gott vergib mir, ich muss diesen Ort versiegeln.«" CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Tinte, Feuchtigkeit und eine Spur Pfeifentabak." CR>)
          (<VERB? RUB>
           <TELL "Der Einband ist kalt davon, so lange in der Leichenhalle gelegen zu haben." CR>)>>

<ROUTINE PIPES-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Die Rohre sind alt und verrostet. Wasser tropft beständig aus Rissen im Metall. Ein Rohr hat ein Ventil." CR>
                <RTRUE>)
          (<VERB? RUB>
           <COND (,BOILER-LIT <TELL "Das Rohr ist jetzt warm und zittert unter deiner Hand." CR>)
                 (T <TELL "Das Rohr ist kalt und mit Rost überzogen." CR>)>)
          (<VERB? KNOCK KICK>
           <TELL "Das Rohr klingt, und die Note läuft die Decke entlang in Richtung Heizungskeller." CR>)
          (<VERB? LISTEN>
           <COND (<AND ,VALVE-TURNED-FLAG ,BOILER-LIT> <TELL "Dampf klopft und zischt durch die Rohre, von Ost nach West." CR>)
                 (T <TELL "Nur Wasser, das aus den Verbindungen tropft." CR>)>)>>

<ROUTINE VALVE-F ()
         <COND (<AND <VERB? TURN TURN-BARE>
                     <NOT ,VALVE-TURNED-FLAG>>
                <TELL "Du packst das Rad und drehst mit aller Kraft. Es widersteht, dann gibt es mit einem Kreischen von Metall nach.">
                <COND (,BOILER-LIT <TELL " Dampf zischt in die Rohre jenseits des Ventils.">)
                      (T <TELL " Dahinter gibt es noch keinen Dampf; die Rohre sind kalt.">)>
                <CRLF>
                <SETG VALVE-TURNED-FLAG T>
                <RTRUE>)
               (<AND <VERB? TURN TURN-BARE>
                     ,VALVE-TURNED-FLAG>
                <TELL "Das Ventil ist bereits geöffnet.">
                <COND (,BOILER-LIT <TELL " Dampf zischt durch die Rohre.">)
                      (T <TELL " Die Rohre bleiben kalt.">)>
                <CRLF>
                <RTRUE>)
               (<VERB? EXAMINE>
                <COND (,VALVE-TURNED-FLAG
                       <TELL "Der Zeiger steht auf OFFEN. ">
                       <COND (,BOILER-LIT <TELL "Das Rad zittert, während Dampf dahinter hindurchgeht." CR>)
                             (T <TELL "Das Rad ist kalt und still. Noch kein Dampf hat es erreicht." CR>)>)
                      (T <TELL "Ein sauberer Bogen schneidet durch den Rost unter dem Rad. Ein daneben eingravierter Pfeil zeigt, in welche Richtung man es drehen muss, um Dampf durchzulassen." CR>)>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Rost fällt auf deine Handfläche, orange und körnig. Darunter ist das Eisen kalt." CR>)
          (<VERB? KICK>
           <TELL "Das Rad lässt sich nicht herumtreten. Es will von Hand gedreht werden." CR>)>>

<ROUTINE V-TURN-BARE ()
    <TELL "Das Drehen " THE ,PRSO " hat keine Wirkung." CR>
    <RTRUE>>

<ROUTINE BOILER-F ()
         <COND (<NOT <EQUAL? ,PRSO ,IRON-BOILER>> <RFALSE>)
               (<VERB? IGNITE>
                <V-IGNITE>
                <RTRUE>)
               (<AND <VERB? LAMP-ON> <EQUAL? ,PRSI ,OIL-LANTERN>>
                <V-IGNITE>
                <RTRUE>)
               (<VERB? EXAMINE LOOK-INSIDE>
                <COND (,BOILER-LIT
                       <TELL "Der Kessel brüllt mit neuem Leben. Seine Drucknadel zittert im gelben Band, und Wärme pulsiert durch die Rohre zum überfluteten Flügel." CR>)
                      (<IN? ,LUMP-OF-COAL ,IRON-BOILER>
                       <TELL "Die offene Feuerkammer des Kessels enthält frische Kohle. Sie braucht eine gleichmäßige Flamme zum Brennen." CR>)
                      (T
                       <TELL "Der Kessel ist ein massiges Eisenbiest. Seine offene Feuerkammer ist schwarz vor Ruß und leer von brauchbarem Brennstoff.">
                       <COND (<IN? ,COAL-SHOVEL ,IRON-BOILER>
                              <TELL " Eine Kohleschaufel lehnt in seinem Mund.">)>
                       <CRLF>)>
                <RTRUE>)
               (<VERB? BURN>
                <V-IGNITE>
                <RTRUE>)
               (<VERB? LAMP-ON>
                <COND (,BOILER-LIT
                       <TELL "Der Kessel brennt bereits gleichmäßig." CR>)
                      (T
                       <TELL "Der Kessel hat keinen Schalter. Er muss befeuert und mit einer Flamme entzündet werden." CR>)>
                <RTRUE>)
          (<VERB? KNOCK KICK>
           <COND (,BOILER-LIT <TELL "Das Eisen ist jetzt viel zu heiß zum Anfassen. Selbst deine Knöchel in der Nähe spüren die Hitze." CR>)
                 (T <TELL "Der Kessel dröhnt wie eine leere Glocke, und die Rohre oben summen als Antwort." CR>)>)
          (<VERB? RUB>
           <COND (,BOILER-LIT <TELL "Du hältst die Hand nah ans Eisen, nicht drauf. Die Wärme ist wunderbar." CR>)
                 (T <TELL "Das Eisen ist kalt und körnig vor Ruß." CR>)>)
          (<VERB? LISTEN>
           <COND (,BOILER-LIT <TELL "Das Feuer brüllt sanft, und Wasser klopft durch die Rohre." CR>)
                 (T <TELL "Irgendwo innen tickt Wasser. Der Kessel wartet." CR>)>)>>

<ROUTINE COAL-BIN-F ()
         <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH OPEN>
                <UNCOVER ,COAL-BIN>
                <COND (<IN? ,LUMP-OF-COAL ,COAL-BIN>
                       <TELL "Das meiste Kohle ist zu nassem schwarzem Staub zusammengebrochen, aber ein festes Kohlestück könnte noch brennen. Eine Schaufel würde die schmutzige Feinkohe von deinen Händen fernhalten." CR>)
                      (T
                       <TELL "Im Kohlebehälter bleibt nur nasser Kohlestaub übrig. Das letzte Stück hinterließ ein Quadrat nackten Zinns am Boden." CR>)>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Nasse Kohle und Schwefel." CR>)
          (<VERB? KICK>
           <TELL "Der Behälter klirrt, und ein kleines Rutschen von schwarzem Staub legt sich innen ab." CR>)>>

<ROUTINE COAL-F ()
         <COND (<AND <VERB? TAKE> <IN? ,LUMP-OF-COAL ,IRON-BOILER> ,BOILER-LIT>
                <TELL "Die brennende Kohle gehört in die Feuerkammer. Du hältst die Hände frei." CR>
                <RTRUE>)
               (<AND <VERB? TAKE> <IN? ,LUMP-OF-COAL ,COAL-BIN>
                     <NOT <IN? ,COAL-SHOVEL ,WINNER>>>
                <TELL "Die Kohle liegt unter nassem, öligem Feinkohle. Du brauchst etwas Breites genug, um sie herauszuschaufeln." CR>
                <RTRUE>)
               (<AND <VERB? TAKE> <IN? ,LUMP-OF-COAL ,COAL-BIN>>
                <TELL "Mit der Schaufel hebelst du ein festes Stück aus der verdichteten Kohle und nimmst es." CR>
                <MOVE ,LUMP-OF-COAL ,WINNER>
                <RTRUE>)
               (<AND <VERB? PUT> <EQUAL? ,PRSI ,IRON-BOILER>>
                <COND (<IN? ,LUMP-OF-COAL ,IRON-BOILER>
                       <TELL "Die Feuerkammer hat bereits genug Kohle." CR>)
                      (T
                       <TELL "Du legst die Kohle in die Feuerkammer des Kessels." CR>
                       <MOVE ,LUMP-OF-COAL ,IRON-BOILER>)>
                <RTRUE>)
               (<VERB? EXAMINE>
                <TELL "Ein dichtes Stück alter Steinkohle, schmutzig, aber im Kern trocken." CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Teer und Schwefel." CR>)
          (<VERB? RUB>
           <TELL "Es lässt deine Fingerkuppen schwarz und glänzend zurück." CR>)>>

<ROUTINE WORKBENCH-F ()
         <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
                <UNCOVER ,WORKBENCH>
                <TELL "Die Werkbank ist mit alten Werkzeugen bedeckt: Hämmer, Schraubenschlüssel, Schraubenzieher. Die meisten sind fest verrostet.">
                <COND (<IN? ,FLASHLIGHT ,WORKBENCH>
                       <TELL " Eine Taschenlampe liegt unter ihnen.">)>
                <TELL CR>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Bank ist unter dem Staub fettig, zerkratzt von alten Sägeschnitten." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Die Werkbank ist am Backstein befestigt." CR>)
          (<VERB? LOOK-UNDER>
           <TELL "Nur Kohlestaub und eine Maus, die schon lange tot ist." CR>)>>

<ROUTINE STORAGE-ROOM-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Dies ist ein Lagerraum, klein und säuerlich riechend. Durchhängende Holzregale stehen auf jeder Seite">
           <COND (<FSET? ,SHELVES ,OPENBIT> <TELL ", und das feuchte Leinen hängt davon herunter, wo du es beiseitegeschoben hast.">)
                 (T <TELL ", bedeckt mit grauem, feuchtem Leinen.">)>
           <TELL " Wasser hat sich die untersten Regale hinaufgeschlichen und eine dunkle Flutlinie im Holz hinterlassen. Der Kellerflur liegt zurück östlich." CR>)>>

<ROUTINE SHELVES-F ()
         <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH OPEN>
                <UNCOVER ,SHELVES>
                <TELL "Du durchsuchst die Regale. Unter dem säuerlichen Leinen hat Rost die meiste Ausrüstung durchgefressen.">
                <COND (<OR <IN? ,OIL-LANTERN ,SHELVES> <IN? ,MEDICAL-BAG ,SHELVES> <IN? ,MEDICAL-RECORDS ,SHELVES>>
                       <TELL " Unter dem Schutt findest du">
                       <COND (<IN? ,OIL-LANTERN ,SHELVES> <TELL " eine Laterne">)>
                       <COND (<AND <IN? ,OIL-LANTERN ,SHELVES> <IN? ,MEDICAL-BAG ,SHELVES>> <TELL " und">)>
                       <COND (<IN? ,MEDICAL-BAG ,SHELVES> <TELL " eine Arzttasche">)>
                       <COND (<AND <OR <IN? ,OIL-LANTERN ,SHELVES> <IN? ,MEDICAL-BAG ,SHELVES>> <IN? ,MEDICAL-RECORDS ,SHELVES>> <TELL " und">)>
                       <COND (<IN? ,MEDICAL-RECORDS ,SHELVES> <TELL " einige alte Krankenakten">)>
                       <TELL ".">)>
                <TELL CR>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Das Holz ist geschwollen und weich. Dein Daumen sinkt hinein." CR>)
          (<VERB? SMELL>
           <TELL "Säuerliches Leinen und Schimmel." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Die Regale rucken und knarren, bleiben aber gerade noch stehen." CR>)>>

<ROUTINE MEDICAL-BAG-F ()
         <COND (<VERB? EXAMINE LOOK-INSIDE>
                <TELL "Die Arzttasche öffnet sich entlang eines Scharnier-Metallrahmens. Zwei Riemen innen haben genau die richtige Breite für kleine Flaschen.">
                <COND (<FSET? ,MEDICAL-BAG ,OPENBIT>
                       <TELL " Beim Hineinschauen siehst du">
                       <COND (<IN? ,BANDAGES ,MEDICAL-BAG>
                              <TELL " etwas Verbandsmaterial">)>
                       <COND (<AND <IN? ,MORPHINE-VIAL ,MEDICAL-BAG>
                                   <IN? ,BANDAGES ,MEDICAL-BAG>>
                              <TELL " und">)>
                       <COND (<IN? ,MORPHINE-VIAL ,MEDICAL-BAG>
                              <TELL " eine Ampulle">)>
                       <TELL ".">)>
                <CRLF>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Altes Leder und Jod." CR>)
          (<VERB? RUB>
           <TELL "Das Leder ist wie trockener Lehm rissig." CR>)>>

<ROUTINE BANDAGES-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Vergilbte Leinenverbände, für ihr Alter überraschend sauber. Sie könnten noch nützlich sein." CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Saubere Baumwolle und schwach Karbol." CR>)
          (<VERB? RUB>
           <TELL "Der Stoff ist weich und trocken." CR>)>>

<ROUTINE MORPHINE-VIAL-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Eine kleine Glasampulle mit der Aufschrift »Morphinsulfat - 10 mg«. Die Versiegelung ist intakt." CR>
                <RTRUE>)
               (<VERB? DRINK>
                <TELL "Du bist noch nicht verzweifelt genug, um zufällige Medikamente aus einem verlassenen Sanatorium einzunehmen." CR>
                <RTRUE>)
          (<VERB? SHAKE>
           <TELL "Die klare Flüssigkeit gleitet im Glas." CR>)>>

<ROUTINE STANDING-WATER-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Das Wasser ist kalt und trüb. Durch die Dunkelheit siehst du den Boden nicht." CR>
                <RTRUE>)
               (<VERB? DRINK>
                <TELL "Das Wasser riecht faul. Du entscheidest dich dagegen." CR>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "So kalt, dass es bis auf die Knochen schmerzt. Deine Hand kommt taub heraus." CR>)
          (<VERB? LISTEN>
           <TELL "Draußen im Dunkeln schlägt das Wasser gegen etwas. Eine Welle erreicht deine Knöchel und zieht weiter." CR>)
          (<VERB? SEARCH LOOK-INSIDE>
           <TELL "Du greifst durch Schlamm und Kälte. Nichts als Stein." CR>)>>

<ROUTINE SEALED-DOOR-F ()
         <COND (<VERB? THROUGH> <DO-WALK ,P?EAST> <RTRUE>)
          (<AND <VERB? EXAMINE>
                     <NOT ,STEAM-DOOR-OPEN>>
                <TELL "Korrosion hat die Metalltür in ihrem Rahmen versiegelt. Dampf könnte sie lösen." CR>
                <RTRUE>)
               (<AND <VERB? EXAMINE>
                     ,STEAM-DOOR-OPEN>
                <TELL "Die " D ,SEALED-DOOR " steht offen. Rost liegt in nassen Flocken, wo der Dampf den Rahmen gelöst hat." CR>
                <RTRUE>)
               (<AND <VERB? OPEN>
                     <NOT ,STEAM-DOOR-OPEN>
                     <NOT ,VALVE-TURNED-FLAG>>
                <TELL "Die " D ,SEALED-DOOR " rührt sich nicht. Sie ist durch Korrosion geschlossen." CR>
                <RTRUE>)
               (<AND <VERB? OPEN>
                     <NOT ,STEAM-DOOR-OPEN>
                     <OR <NOT ,BOILER-LIT> <L? ,BOILER-HEAT 2>>>
                <TELL "Das Metall ist noch kalt. Das Öffnen des Ventils reicht nicht; der Kessel muss Dampf durch die Rohre schicken." CR>
                <RTRUE>)
               (<AND <VERB? OPEN>
                     <NOT ,STEAM-DOOR-OPEN>
                     ,VALVE-TURNED-FLAG>
                <TELL "Der Dampf aus dem Ventil im Kellerflur hat die Korrosion gelöst. Mit Kraft reiß du die " D ,SEALED-DOOR " auf. Dahinter liegt östlich ein Hydrotherapieraum." CR>
                <SETG STEAM-DOOR-OPEN T>
                <RTRUE>)
          (<VERB? KNOCK KICK>
           <TELL "Das Metall gibt einen dumpfen Klang zurück, und Rostflocken fallen ins Wasser." CR>)
          (<VERB? RUB>
           <COND (,STEAM-DOOR-OPEN <TELL "Das Metall ist warm und nass vom Dampf." CR>)
                 (T <TELL "Die Tür ist eiskalt und an der Fuge rau vor Korrosion." CR>)>)
          (<VERB? LISTEN>
           <TELL "Hinter der Tür tropft etwas." CR>)>>

<ROUTINE TUBS-F ()
         <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH OPEN>
                <UNCOVER ,PORCELAIN-TUBS>
                <TELL "Die Wannen sind groß genug, um einen ausgewachsenen Menschen zu untertauchen. Lederriemen sind an den Seiten festgeschraubt. Dunkle Flecken ringeln sich um die Wasserlinie.">
                <COND (<IN? ,SOGGY-NOTEBOOK ,PORCELAIN-TUBS>
                       <TELL " In der letzten Wanne liegt ein aufgeweichtes Notizbuch in einem Zentimeter rostbraunem Wasser.">)>
                <TELL CR>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Das Porzellan ist glatt und kalt, wie das Innere einer Muschel." CR>)
          (<VERB? SMELL>
           <TELL "Stehendes Wasser und Rost." CR>)
          (<VERB? LISTEN>
           <TELL "Tropf... tropf... in die letzte Wanne." CR>)>>

<ROUTINE MEDICINE-CABINET-F ()
         <COND (<VERB? SCRAPE>
                <V-SCRAPE>
                <RTRUE>)
               (<AND <VERB? EXAMINE LOOK-INSIDE>
                     <NOT ,CABINET-THAWED>>
                <TELL "Frost hat den Medizinschrank zugeschweißt. Durch das trübe Glas kannst du gerade eine Spritze erkennen. Kratzen entfernt nur Pulver, bevor das Eis wieder hart wird; die Rohre hinter der Wand müssten sich erwärmen." CR>
                <RTRUE>)
               (<VERB? EXAMINE LOOK-INSIDE>
                <TELL "Schmelzwasser läuft an der Schranktür herunter.">
                <COND (<IN? ,SYRINGE ,MEDICINE-CABINET>
                       <COND (<FSET? ,MEDICINE-CABINET ,OPENBIT>
                              <TELL " Zwischen verdorbenen Verbänden ist eine Glasspritze noch verwendbar.">)
                             (T <TELL " Durch das Glas siehst du eine Spritze zwischen verdorbenen Verbänden. Die aufgetaute Tür kann jetzt geöffnet werden.">)>)
                      (T <TELL " Auf seinen Regalen liegen nur verdorbene Verbände.">)>
                <CRLF>
                <RTRUE>)
               (<AND <VERB? OPEN>
                     <NOT ,CABINET-THAWED>>
                <TELL "Der Frost hält die Tür fester als jedes Schloss." CR>
                <RTRUE>)
               (<AND <VERB? OPEN>
                     ,CABINET-THAWED
                     <NOT <FSET? ,MEDICINE-CABINET ,OPENBIT>>>
                <TELL "Du ziehst den aufgetauten Schrank auf. Schmelzwasser plätschert auf die Fliesen.">
                <COND (<IN? ,SYRINGE ,MEDICINE-CABINET> <TELL " Eine Glasspritze liegt auf dem Regal.">)>
                <CRLF>
                <FSET ,MEDICINE-CABINET ,OPENBIT>
                <RTRUE>)
          (<VERB? RUB>
           <COND (,CABINET-THAWED <TELL "Das Glas ist nass und kalt, aber deine Finger kleben nicht mehr daran." CR>)
                 (T <TELL "So kalt, dass deine Fingerspitzen einen Moment kleben. Du reißt sie los." CR>)>)
          (<VERB? KNOCK>
           <COND (,CABINET-THAWED <TELL "Der Schrank rasselt; etwas Gläsernes rollt auf einem Regal." CR>)
                 (T <TELL "Der Frost klingt wie Glas, und einige weiße Flocken fallen." CR>)>)>>

<ROUTINE CELL-DOORS-F ()
         <COND (<VERB? EXAMINE LOOK-INSIDE>
                <TELL "Jede Tür ist massives Metall mit einem kleinen vergitterten Fenster. Die Zellen dahinter sind leer bis auf Kratzer, die jede Oberfläche bedecken. Jemand hat hier Tag für Tag, einen qual nach dem anderen, die Zeit markiert." CR>
                <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Dein Klopfen läuft die Reihe der leeren Zellen entlang. Vom fernen Ende klopft etwas einmal zurück." CR>)
          (<VERB? LISTEN>
           <TELL "Du drückst dein Ohr an die Gitter. Innen ist die Stille vollständig." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Die Türen sind dort, wo sie stehen, verrostet." CR>)
          (<VERB? OPEN UNLOCK ENTER THROUGH PULL>
           <TELL "Du versuchst den nächsten Griff, dann den übernächsten. Jede Zelle ist abgeschlossen, und die Schlüssellöcher sind fest verrostet. Durch die Gitter siehst du, dass innen nichts außer den Kratzern ist." CR>)>>

<ROUTINE WALL-SCRATCHES-F ()
         <COND (<VERB? EXAMINE COUNT>
                <TELL "Die Kratzer sind zu zahlreich zum Zählen. Eine Reihe endet auf Schulterhöhe. Die nächste beginnt tiefer, als wäre die Hand die Zellenwand hinabgeglitten. Manche bilden Worte: »HILF MIR« »NICHT MEHR« »BITTE«. Eine Botschaft ist größer als der Rest: »PATIENT 189 NOCH AM LEBEN IN DER KAPELLE«." CR>
                <RTRUE>)
               (<VERB? RUB>
                <TELL "Du fährst mit den Fingern über die Kratzer. Sie sind tief -- jahrelang verzweifelt mit Fingernägeln gegraben." CR>
                <RTRUE>)
               (<VERB? READ>
                <TELL "Im Chaos der Kratzer kannst du Worte erkennen: »HILF MIR« »NICHT MEHR« »BITTE«. Die größte Botschaft lautet: »PATIENT 189 NOCH AM LEBEN IN DER KAPELLE«.">
                <TELL " Und dann, in einer Ecke, kleiner und jünger: das Datum »1947« und ein einzelnes Wort -- »erinnern« -- mit ungewöhnlicher Präzision eingraviert." CR>
                <SCORE-OBJ ,WALL-SCRATCHES>
                <COND (<NOT ,WALL-SCRATCHES-LORE>
                       <SETG WALL-SCRATCHES-LORE T>
                       <SETG PATIENT-LORE <+ ,PATIENT-LORE 1>>)>
                <RTRUE>)>>

<ROUTINE SHOCK-CHAIR-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Der Stuhl ist am Boden festgeschraubt. Lederriemen hängen von den Armlehnen und Beinen, poliert glatt, wo Handgelenke und Knöchel gegen sie ankämpften. Elektroden warten auf Schläfenhöhe; unter einer ist das Metall durchgebissen." CR>
                <RTRUE>)
               (<VERB? CLIMB-ON SIT>
                <TELL "Du hast keinen Wunsch, dich in diesen schrecklichen Stuhl zu setzen." CR>
                <RTRUE>)
               (<VERB? RUB>
                <TELL "Du berührst die kalte Metalllehne. Die Lederriemen fühlen sich beunruhigend abgenutzt an. Du nimmst die Hand schnell weg." CR>
                <RTRUE>)
               (<VERB? PUSH MOVE>
                <TELL "Der Stuhl ist fest am Boden verschraubt. Er rührt sich nicht." CR>
                <RTRUE>)
          (<VERB? LOOK-UNDER>
           <TELL "Ein schwarzer Fleck breitet sich über den Beton unter dem Sitz." CR>)
          (<VERB? SMELL>
           <TELL "Altes Leder und Schweiß." CR>)>>

<ROUTINE SHOCK-MACHINE-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Die Maschine hat verschiedene Drehknöpfe und Schalter. Beschriftungen zeigen Spannungsgrade bis zu gefährlichen Pegeln an. Die Elektroden sind dunkel gefärbt." CR>
                <RTRUE>)
               (<VERB? TURN TURN-BARE SWITCH-ON LAMP-ON>
                <TELL "Du betätigst den Schalter. Ein blauer Lichtbogen knackt zwischen den leeren Elektroden und füllt den Raum mit dem Geruch von verbranntem Staub. Du schaltest es aus, bevor die alte Verkabelung Schlimmeres anrichten kann." CR>
                <RTRUE>)
               (<VERB? RUB>
                <TELL "Du berührst eine der Elektroden. Sie ist kalt und von etwas Dunklem gefärbt. Du spürst ein schwaches Kribbeln und nimmst die Hand schnell weg." CR>
                <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Ein schwaches Summen kommt tief aus dem Gehäuse, obwohl kein Kabel angeschlossen ist." CR>)
          (<VERB? KICK>
           <TELL "Du hältst dich zurück. Was auch immer in der Verkabelung übrig ist -- du willst es nicht reizen." CR>)>>

<ROUTINE PADDING-F ()
         <COND (<VERB? EXAMINE READ>
                <TELL "Die Polsterung ist zerrissen und schimmelig. Auf einer Wand, offenbar in getrocknetem Blut geschrieben, stehen die Worte: »DIE KAPELLE JENSEITS DES GARTENS. ER WARTET DORT. PATIENT 189.«" CR>
                <RTRUE>)
               (<VERB? RUB>
                <TELL "Du berührst die verfaulte Polsterung. Sie ist feucht und schwammig, zerfällt beim geringsten Druck." CR>
                <RTRUE>)
               (<VERB? SMELL>
                <TELL "Die Polsterung stinkt nach Schimmel, Verfall und etwas anderem -- dem säuerlichen Geruch alter Angst." CR>
                <RTRUE>)
               (<VERB? MOVE>
                <TELL "Die Polsterung reißt in Stücken weg, wenn du daran ziehst, aber dahinter ist nur mehr Verfall." CR>
                <RTRUE>)
          (<VERB? KNOCK KICK>
           <TELL "Dein Schlag versinkt lautlos in der Polsterung. Das war ihr Sinn." CR>)>>

<ROUTINE STRAITJACKET-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Eine schwere Leinwand-Zwangsjacke mit mehreren Lederriemen und Schnallen. Dunkle Flecken bedecken den Stoff. Am Kragen -- ein Namensschild, die Tinte fast verblasst.">
                <COND (<NOT ,STRAITJACKET-LORE>
                       <SETG STRAITJACKET-LORE T>
                       <SETG PATIENT-LORE <+ ,PATIENT-LORE 1>>
                       <TELL " Du kannst ein paar Buchstaben und ein Datum erkennen. Die Handschrift scheint... bekannt.">)
                      (T
                       <TELL " Der Name auf dem Schild ist jetzt unleserlich, aber das Datum ist klar: 1947.">)>
                <TELL CR>
                <RTRUE>)
               (<VERB? READ>
                <TELL "Das Schild zeigt einen Namen -- die Tinte ist verschmiert, aber das Datum ist unverkennbar. 1947. Fünf Jahre vor der Schließung des Sanatoriums. Du starrst länger darauf als beabsichtigt." CR>
                <RTRUE>)
               (<VERB? WEAR>
                <TELL "Lieber nicht." CR>
                <RTRUE>)
               (<VERB? SMELL>
                <TELL "Die Zwangsjacke riecht nach Schweiß, Angst und etwas Metallischem -- vielleicht altem Blut." CR>
                <RTRUE>)
               (<VERB? RUB>
                <TELL "Die Leinwand ist rau und steif. Die Flecken fühlen sich unter deinen Fingern krustig an." CR>
                <RTRUE>)>>

<ROUTINE MIRROR-F ()
         <COND (<VERB? EXAMINE LOOK-INSIDE>
                <COND (<G? ,PATIENT-LORE 0>
                       <TELL "Durch den Spiegel kannst du das Elektroschocktheater unten sehen. Der Schockstuhl steht im Mittelpunkt.">
                       <TELL " Im Glas ist dein Spiegelbild kaum sichtbar -- eine dunkle Gestalt, die zu wackeln scheint, wenn du versuchst, dich darauf zu konzentrieren. Du schaust weg." CR>)
                      (T
                       <TELL "Durch den Spiegel kannst du das Elektroschocktheater unten sehen. Der Schockstuhl steht wie ein Thron des Leidens im Mittelpunkt." CR>)>
                <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Das Glas ist dick; dein Klopfen macht kaum ein Geräusch. Unten schaut nichts auf." CR>)
          (<VERB? RUB>
           <TELL "Das Glas ist kalt, und deine Finger hinterlassen einen Fleck, der langsam verblasst." CR>)>>

<ROUTINE OBSERVATION-LOGBOOK-F ()
         <COND (<VERB? READ EXAMINE>
                <TELL "Das Protokollbuch enthält klinische Beobachtungen von Behandlungen. Ein Eintrag sticht heraus: »Sitzung 47 - Patient 189. Proband benötigte maximale Spannung. Krampfanfall dauerte 4 Minuten. Totaler Gedächtnisverlust. Proband behauptet, jemand anderes zu sein. Dr. Mordecai zufrieden mit den Ergebnissen. Fahre mit nächster Phase fort.«" CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Bleistiftspäne und Feuchtigkeit." CR>)
          (<VERB? RUB>
           <TELL "Die Seiten sind in sauberen Spalten gedruckt, hart genug gedrückt, um Dellen zu hinterlassen." CR>)>>

<ROUTINE SCATTERED-PAPERS-F ()
         <COND (<VERB? EXAMINE READ SEARCH>
                <TELL "Du sortierst die Papiere durch. Die meisten sind alltäglich: Lieferaufträge, Personaldienstpläne, Gebäudewartung. Ein Memo erregt deine Aufmerksamkeit: »Alle Mitarbeiter werden erinnert -- Proband 189 darf unter keinen Umständen entlassen werden. Kapelle ist GESPERRT.«" CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Feuchtes Papier und alte Tinte." CR>)
          (<VERB? KICK>
           <TELL "Die Papiere heben sich und legen sich wieder mit einem nassen Klatschen hin." CR>)>>

<ROUTINE MASSIVE-DESK-F ()
         <COND (<VERB? EXAMINE LOOK-INSIDE>
                <TELL "Das dunkle Holz ist auf Hochglanz poliert. Leere Mappen und Stifte füllen die Schubladen.">
                <COND (<AND <IN? ,HOLLOW-BOOK ,DIRECTORS-OFFICE> <NOT <FSET? ,HOLLOW-BOOK ,TOUCHBIT>>>
                       <TELL " Eine Reihe medizinischer Nachschlagewerke steht am hinteren Teil des Schreibtisches. Einem roten Band fehlt der Titel.">)>
                <CRLF>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Politur ist glatt wie Glas. Jemand hat diesen Schreibtisch glänzend gehalten, während der Rest des Gebäudes verrottete." CR>)
          (<VERB? KNOCK>
           <TELL "Der Schreibtisch ist massiv; die Bücher an seinem Rücken rühren sich kaum." CR>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter dem Schreibtisch ist nur ein abgenutzter Teppich, zerkratzt, wo ein Stuhl sich drehte und drehte." CR>)
          (<VERB? OPEN SEARCH>
           <TELL "Du ziehst die Schubladen nacheinander heraus: leere Mappen, trockene Stifte, ein Löschblatt, auf dem nichts geschrieben ist. Mordecai bewahrte nichts in seinem Schreibtisch auf, was er aufbewahren wollte.">
           <COND (<AND <IN? ,HOLLOW-BOOK ,DIRECTORS-OFFICE> <NOT <FSET? ,HOLLOW-BOOK ,TOUCHBIT>>>
                  <TELL " Am Rücken, zwischen den beschrifteten medizinischen Bänden, hat ein roter Band keinen Titel.">)>
           <CRLF>
           <RTRUE>)
          (<VERB? CLOSE>
           <TELL "Du schließt die Schubladen. Sie gleiten lautlos hinein." CR>)
          (<VERB? SMELL>
           <TELL "Bienenwachs und abgestandener Pfeifentabak." CR>)>>

<ROUTINE HOLLOW-BOOK-F ()
         <COND (<AND <VERB? EXAMINE>
                     <NOT <FSET? ,HOLLOW-BOOK ,OPENBIT>>>
                <TELL "Ein roter Lederband mit einem leeren Rücken, wo alle anderen beschriftet sind. Er hat eine kleine Messingsriegel am Rand, keine normale Bindung." CR>
                <RTRUE>)
               (<AND <VERB? EXAMINE>
                     <FSET? ,HOLLOW-BOOK ,OPENBIT>>
                <TELL "Jemand hat die Seiten zusammengeklebt und dann eine Höhlung hindurch ausgeschnitten. ">
                <COND (<IN? ,SAFE-KEY ,HOLLOW-BOOK> <TELL "Der kleine Tresorschlüssel passt genau in die Höhlung." CR>)
                      (T <TELL "Ein rostiger Umriss zeigt, wo der Schlüssel lag." CR>)>
                <RTRUE>)
               (<AND <VERB? OPEN>
                     <NOT <FSET? ,HOLLOW-BOOK ,OPENBIT>>>
                <TELL "Du betätigst den Messingsriegel und öffnest das Buch. Die Seiten sind fest verklebt -- es ist gar kein Buch, sondern ein hohles Versteck. Darin findest du einen kleinen Schlüssel." CR>
                <FSET ,HOLLOW-BOOK ,OPENBIT>
                <RTRUE>)
               (<VERB? READ>
                <TELL "Die Seiten sind zusammengeklebt. Es ist ein hohles Versteck, kein echtes Buch." CR>
                <RTRUE>)
          (<VERB? SHAKE>
           <COND (<IN? ,SAFE-KEY ,HOLLOW-BOOK> <TELL "Etwas Kleines gleitet innen und klickt gegen den Einband." CR>)
                 (T <TELL "Nichts bewegt sich innen." CR>)>)
          (<VERB? RUB>
           <TELL "Das Leder ist glatt und warm, seltsam warm." CR>)>>

"Der Tresor ist INVISIBLE hinter dem Porträt, bis das Porträt untersucht oder
bewegt wird: Sein Rahmen steht hervor aus der Verkleidung, und er schwingt auf einem Scharnier."

<ROUTINE REVEAL-SAFE ()
    <FCLEAR ,WALL-SAFE ,INVISIBLE>
    <FSET ,MORDECAI-PORTRAIT ,TOUCHBIT>
    <THIS-IS-IT ,WALL-SAFE>>

<ROUTINE PORTRAIT-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Das Porträt zeigt Dr. Mordecai, einen hageren Mann mit stechenden Augen und einem grausamen Mund. Das Namensschild lautet: »Dr. Heinrich Mordecai - Direktor 1935-1952«. Seine Augen scheinen dir im Raum zu folgen.">
                <COND (<FSET? ,WALL-SAFE ,INVISIBLE>
                       <REVEAL-SAFE>
                       <TELL " Der Rahmen steht aus der Verkleidung hervor. Du ziehst an seiner Kante, und das Porträt schwingt auf einem Scharnier beiseite und enthüllt einen Wandtresor.">)>
                <CRLF>
                <RTRUE>)
               (<VERB? MOVE PUSH LOOK-BEHIND OPEN RAISE>
                <COND (<FSET? ,WALL-SAFE ,INVISIBLE>
                       <REVEAL-SAFE>
                       <TELL "Das Porträt schwingt auf einem versteckten Scharnier beiseite und enthüllt einen in die Verkleidung eingelassenen Wandtresor." CR>)
                      (T
                       <TELL "Das Porträt hängt bereits vom Tresor weggeklappt." CR>)>
                <RTRUE>)
               (<VERB? RUB>
                <TELL "Du streckst die Hand aus, um das Porträt zu berühren. Die Farbe fühlt sich seltsam warm an. Du könntest schwören, dass sich die Augen bewegt haben." CR>
                <RTRUE>)
               (<VERB? TAKE>
                <TELL "Das Porträt ist fest an der Wand befestigt. Außerdem hast du kein Verlangen, das Abbild dieses Mannes mit dir zu tragen." CR>
                <RTRUE>)
               (<VERB? ATTACK>
                <TELL "Du überlegst, das Porträt zu beschädigen, aber etwas hält dich davon ab. Diese gemalten Augen scheinen dich herauszufordern, es zu versuchen." CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Ölfarbe. Sie riecht viel zu frisch." CR>)>>

<ROUTINE WALL-SAFE-F ()
         <COND (<AND <VERB? OPEN UNLOCK> ,PRSI <NOT <EQUAL? ,PRSI ,SAFE-KEY>>>
                <TELL "Das passt nicht in das Schloss des Tresors." CR>
                <RTRUE>)
               (<AND <VERB? EXAMINE>
                     <FSET? ,WALL-SAFE ,OPENBIT>>
                <TELL "Der Tresor ist offen. Seine grüne Filzauskleidung ist rund um die Schlüsselhaken abgenutzt." CR>
                <RTRUE>)
               (<AND <VERB? EXAMINE> ,SAFE-UNLOCKED>
                <TELL "Der Tresor ist geschlossen, aber aufgeschlossen. Der Griff dreht sich ohne Schlüssel." CR>)
               (<VERB? EXAMINE>
                <TELL "Der Tresor ist verschlossen. Kratzer laufen vom Schlüsselloch herunter, als hätte jemand immer wieder versucht, es im Dunkeln zu finden." CR>
                <RTRUE>)
               (<AND <VERB? OPEN UNLOCK>
                     <FSET? ,WALL-SAFE ,OPENBIT>>
                <TELL "Der Tresor ist bereits offen." CR>
                <RTRUE>)
               (<VERB? CLOSE>
                <COND (<FSET? ,WALL-SAFE ,OPENBIT>
                       <FCLEAR ,WALL-SAFE ,OPENBIT>
                       <TELL "Du schließt den Tresor. Der Riegel ist noch zurückgezogen." CR>)
                      (T <TELL "Der Tresor ist bereits geschlossen." CR>)>)
               (<AND <VERB? OPEN UNLOCK> ,SAFE-UNLOCKED>
                <FSET ,WALL-SAFE ,OPENBIT>
                <TELL "Der Tresor schwingt wieder auf." CR>
                <COND (<FIRST? ,WALL-SAFE> <PRINT-CONT ,WALL-SAFE>)
                      (T <TELL "Er ist leer." CR>)>
                <RTRUE>)
               (<AND <VERB? OPEN UNLOCK>
                     <NOT <AND <HELD? ,SAFE-KEY> <ACCESSIBLE? ,SAFE-KEY>>>>
                <TELL "Der Tresor ist verschlossen. Du brauchst den Schlüssel." CR>
                <RTRUE>)
               (<AND <VERB? OPEN UNLOCK>
                     <NOT <FSET? ,WALL-SAFE ,OPENBIT>>
                     <AND <HELD? ,SAFE-KEY> <ACCESSIBLE? ,SAFE-KEY>>>
                <TELL "Du schließt " D ,WALL-SAFE " mit " D ,SAFE-KEY " auf. Darin befinden sich Dr. Mordecais private Notizen und ein Kapellenschlüssel." CR>
                <SETG SAFE-UNLOCKED T>
                <FSET ,WALL-SAFE ,OPENBIT>
                <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Dicker Stahl. Das Klopfen stirbt darin." CR>)
          (<VERB? RUB>
           <TELL "Der Stahl ist kalt und glatt, unter dem Schlüsselloch zerkratzt." CR>)>>

<ROUTINE SAFE-KEY-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Ein kleiner Messingsschlüssel mit einem nummerierten Anhänger, auf dem »S-001« steht. Er sieht wie ein Tresorschlüssel aus." CR>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Der Schlüssel ist klein und glatt, lange von einer Hand getragen." CR>)>>

<ROUTINE MORDECAI-NOTES-F ()
         <COND (<VERB? READ EXAMINE>
                <TELL "Die Notizen sind in zitternder Hand geschrieben: »30. Oktober 1952 - Patient 189 hat den Tod selbst überschritten. Das Schreien hört nie auf. Als ich das silberne Kreuz entdeckte, wurde er still genug, damit ich mich mit der Spritze nähern konnte. Eine zweite Dosis Verbindung 237 ließ das grüne Licht erlöschen. Ich zog die Nadel zurück. Nach allem, was ich getan habe, konnte ich mich nicht dazu bringen, es zu beenden. Die Kapelle muss verschlossen bleiben.« Darunter, fast durch das Papier gedrückt: »Was ich erschaffen habe, darf nie entkommen.«" CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Tinte und Pfeifentabak." CR>)>>

<ROUTINE CHAPEL-KEY-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Ein schwerer Eisenschlüssel mit einem in seinen Kopf gravierten Kreuz. Der Schlüssel fühlt sich unnatürlich kalt an." CR>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Wie lange du ihn auch hältst, er wird nicht warm." CR>)>>

<ROUTINE LOCKERS-F ()
         <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH OPEN>
                <UNCOVER ,LOCKERS>
                <TELL "Die meisten Spinde sind leer oder enthalten verrottete Kleidung. Einer enthält noch eine Schwesternuniform">
                <COND (<IN? ,PHOTOGRAPH ,LOCKERS>
                       <TELL ", und dahinter versteckt ein Foto">)>
                <TELL ".">
                <TELL CR>
                <RTRUE>)
          (<VERB? KNOCK KICK>
           <TELL "Die Spinde klirren einen nach dem anderen die Reihe hinunter, wie zuschlagende Türen." CR>)
          (<VERB? SMELL>
           <TELL "Mottenkugeln und alter Schweiß." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Die Spindreihe wackelt und fällt mit einem Stöhnen wieder zurück." CR>)>>

<ROUTINE STAFF-UNIFORM-F ()
    <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
           <TELL "Eine gestärkte Schwesternuniform, grau vor Schimmel. Das Namensband über der Tasche wurde herausgetrennt und hinterließ nur eine Reihe Nadellöcher." CR>)
          (<VERB? TAKE WEAR MOVE PULL>
           <TELL "Der Stoff reißt an der Schulternaht, sobald du ihn vom Haken nimmst. Du lässt ihn hängen, wo er war." CR>)
          (<VERB? SMELL>
           <TELL "Schimmel, und darunter der Geist von Stärke." CR>)
          (<VERB? RUB>
           <TELL "Der Stoff ist steif und feucht, wie Papier, das im Regen lag." CR>)>>

<ROUTINE PHOTOGRAPH-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Das Foto zeigt das Sanatoriumspersonal, posiert vor dem Gebäude. Dr. Mordecai steht in der Mitte, ohne zu lächeln. Auf der Rückseite geschrieben: »Personalfoto 1950. Zwei Jahre bevor sie uns schlossen. Zwei Jahre bevor alles schiefging.«" CR>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Oberfläche ist in winzige Quadrate gerissen. Jemand hat ein Gesicht in der hinteren Reihe fast weggewischt." CR>)>>

<ROUTINE COUNTER-F ()
         <COND (<VERB? EXAMINE LOOK-INSIDE READ>
                <TELL "Die Ausgabetheke ist dick mit Staub bedeckt. Alte Speisepläne hängen noch an der Wand: »Montag - Rätselfleisch«.">
                <COND (<IN? ,BELL ,SERVING-COUNTER> <TELL " Eine Klingel zum Herbeirufen des Küchenpersonals steht auf dem Tresen.">)>
                <CRLF>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Dein Finger hinterlässt eine Spur im Staub. Darunter ist der Tresen mit Messerschnitten gekerbt." CR>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter dem Tresen ein Stapel Zinnplatten und eine tote Ratte." CR>)
          (<VERB? SMELL>
           <TELL "Altes Fett und Staub." CR>)
          (<VERB? KNOCK>
           <TELL "Der Tresen dröhnt. In der leeren Küche dahinter rollt etwas ein kurzes Stück und hält an." CR>)>>

<ROUTINE BELL-F ()
         <COND (<VERB? RING PUSH>
                <TELL "Du läutest die Klingel. Der blecherne Klang trägt sich durch die leeren Räume. Niemand kommt." CR>
                <RTRUE>)
               (<VERB? EXAMINE>
                <TELL "Jahre von Daumen haben den kleinen Knopf blank poliert. Ein kleiner Hammer wartet unter " THE ,DETAIL-BRASS-DOME ,PERIOD>
                <RTRUE>)
               (<VERB? LISTEN>
                <TELL "Die Klingel macht ein klares Klingelgeräusch, wenn sie geschlagen wird." CR>
                <RTRUE>)
               (<VERB? SHAKE>
                <TELL "Du schüttelst die Klingel. Sie läutet mit einem fröhlichen Ton, der in diesem toten Gebäude fehl am Platz wirkt." CR>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Das Messing ist kalt und grünlich, außer dem Knopf, der blank abgenutzt ist." CR>)>>

<ROUTINE DEAD-GARDEN-F ()
         <COND (<VERB? EXAMINE SEARCH>
                <TELL "Die toten Rosen klammern sich noch an ihre Stiele. Abgefallene Blütenblätter hängen an den Dornen wie Fetzen braunen Papiers. Zwischen den Unkräutern erkennst du zerbrochene Steinbänke und einen bröckelnden Brunnen." CR>
                <RTRUE>)
               (<AND <VERB? DIG>
                     <IN? ,COAL-SHOVEL ,WINNER>>
                <TELL "Du gräbst mit der Schaufel in die tote Erde. Der Boden ist trocken und leblos. Nach einigen Momenten gibst du auf -- hier sind nur Steine und Wurzeln." CR>
                <RTRUE>)
               (<AND <VERB? DIG>
                     <NOT <IN? ,COAL-SHOVEL ,WINNER>>>
                <TELL "Du bräuchtest eine Schaufel oder ein ähnliches Werkzeug, um hier zu graben." CR>
                <RTRUE>)
               (<VERB? SMELL>
                <TELL "Der Garten riecht nach Verfall und Fäulnis, mit einem zugrunde liegenden Geruch nach etwas anderem -- etwas Chemischem und Falschem." CR>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Ein Dorn sticht deinen Daumen. Ein Blutstropfen, sehr rot vor all dem Grau." CR>)
          (<VERB? TAKE>
           <TELL "Die Rose zerfällt zu braunem Staub in deinen Fingern." CR>)>>

<ROUTINE CHAPEL-DOOR-F ()
         <COND (<VERB? THROUGH> <DO-WALK ,P?NORTH> <RTRUE>)
          (<VERB? READ> <TELL "WER EINTRITT, GIBT DIE HOFFNUNG AUF." CR>)
          (<AND <VERB? OPEN UNLOCK> ,PRSI <NOT <EQUAL? ,PRSI ,CHAPEL-KEY>>>
                <TELL "Das passt nicht in das Kapellenschloss." CR>
                <RTRUE>)
               (<AND <VERB? EXAMINE>
                     <NOT ,CHAPEL-UNLOCKED>>
                <TELL "Die Tür ist aus dickem Eichenholz, mit Eisenbändern gebunden. Ein großes Eisenschloss sichert sie. Über der Tür stehen eingravierte Worte: »WER EINTRITT, GIBT DIE HOFFNUNG AUF«." CR>
                <RTRUE>)
               (<AND <VERB? EXAMINE>
                     ,CHAPEL-UNLOCKED>
                <TELL "Die Tür steht offen. Grünes Kerzenwachs ist von innen über die Schwelle getropft." CR>
                <RTRUE>)
               (<AND <VERB? OPEN UNLOCK>
                     <NOT ,CHAPEL-UNLOCKED>
                     <NOT <IN? ,CHAPEL-KEY ,WINNER>>>
                <TELL "Die Tür ist abgeschlossen. Du brauchst " D ,CHAPEL-KEY "." CR>
                <RTRUE>)
               (<AND <VERB? OPEN UNLOCK>
                     <NOT ,CHAPEL-UNLOCKED>
                     <IN? ,CHAPEL-KEY ,WINNER>>
                <TELL "Du steckst " D ,CHAPEL-KEY " ins Schloss. Er dreht sich mit einem schweren Klonk. Die Tür schwingt langsam auf und enthüllt Dunkelheit dahinter. Ein übler Wind weht heraus, der den Geruch von Verfall trägt." CR>
                <SETG CHAPEL-UNLOCKED T>
                <RTRUE>)
               (<VERB? READ>
                <TELL "Die über der Tür eingravieren Worte lauten: »WER EINTRITT, GIBT DIE HOFFNUNG AUF«." CR>
                <RTRUE>)
               (<VERB? KNOCK>
                <TELL "Du klopfst an die schwere Eichentür. Der Klang hallt dumpf, und du glaubst, auf der anderen Seite etwas sich bewegen zu hören." CR>
                <RTRUE>)
               (<VERB? LISTEN>
                <TELL "Du drückst dein Ohr gegen die Tür. Von innen kommt ein schwaches Geräusch -- Atemzüge? Oder nur der Wind?" CR>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Das Eichenholz ist kalt, und die Eisenbänder sind noch kälter." CR>)>>

<ROUTINE BLACKWOOD-AT-HAND? (OBJ)
    <AND <HELD? .OBJ> <ACCESSIBLE? .OBJ>>>

<ROUTINE PATIENT-189-RESOLUTION-F ("AUX" (PROOF <AND ,BLACKWOOD-STATEMENT-SHOWN
                                                    <BLACKWOOD-AT-HAND? ,BLACKWOOD-WITNESS-STATEMENT>>))
    <COND (<NOT <IN? ,PATIENT-189 ,CHAPEL>>
           <TELL "Patient 189 weicht bei jedem deiner Schritte zurück, immer zur Kapellentür hin. Was auch immer zu tun ist, wird am Altar getan." CR>
           <RTRUE>)
          (<AND <BLACKWOOD-AT-HAND? ,ANCIENT-RELIC>
                <BLACKWOOD-AT-HAND? ,STRANGE-SERUM>
                <BLACKWOOD-AT-HAND? ,SYRINGE>>
           <TELL "Du hältst die Reliquie hervor. Patient 189 erstarrt vollständig. Du ziehst das Serum in die Spritze und trittst vor -- jeder Instinkt schreit -- und injizierst es." CR>
           <TELL "Das grüne Licht in seinen Augen flackert. Patient 189 erschauert, der Mund öffnet sich in einem lautlosen Schrei. Die grünen Flammen um die Kapelle flackern und erlöschen." CR>
           <TELL "Dann spricht es, mit einer Stimme wie jemand, der sich erinnert, wie es geht: »Ich erinnere mich... wer ich war.«" CR>
           <COND (.PROOF
                  <TELL "Es legt einen Finger auf die Zeile in Vales Aussage, wo du gebeten hast, nach Hause zu gehen. Ihr beiden erinnert euch gemeinsam: in diesem Raum auf einen Zeugen zu warten, der ausgesperrt wurde. Du nimmst seine Hand. Es faltet sich in deinen Schatten, und zum ersten Mal seit 1947 bist du ganz." CR>)
                 (<G? ,PATIENT-LORE 4>
                  <TELL "Es schaut in dich hinein, und die fehlenden Jahre kehren zurück -- nicht als Geschichte, die du gelernt hast, sondern als deine eigene Erinnerung: die Riemen, Mordecais Stimme, der Name Patient 189, der den deinen ersetzte. Die Gestalt ist nicht dein Ebenbild. Es ist der Schmerz, den man aus dir herausschnitt und hier einschloss. Als du seine Hand nimmst, faltet es sich in deinen Schatten, und zum ersten Mal seit 1947 bist du ganz." CR>)
                 (<G? ,PATIENT-LORE 2>
                  <TELL "Es schaut dich mit Wiedererkennung an -- nicht als Fremden, sondern als jemanden, der versteht, was es erduldet hat. Es zerfällt zu Asche." CR>)
                 (T
                  <TELL "Seine Augen gehen über dich hinweg ohne Wiedererkennung. Du hast es befreit, aber es hat dich nie gekannt. Es zerfällt zu Asche." CR>)>
           <TELL "Die Kerzen gehen aus. In der Stille hörst du deinen eigenen Atem, wo die Stimme war. Die Luft riecht plötzlich nach Regen und Gras -- gewöhnliche, lebendige Luft. Du bist frei." CR>
           <COND (.PROOF
                  <TELL "An den Toren faltest du Vales Aussage auseinander. Unter ihrer Unterschrift schreibst du den Namen, an den du dich erinnerst, und darunter, was sie danach taten, als du nein gesagt hast. Dieses Mal wird es eine Kopie außerhalb von Blackwood geben." CR>)>
           <COND (,BH-PUBLIC
                  <TELL "Du lässt die Kopie im Nachtasyl, neben den anderen Namen, wo die erste Person auf der Straße sie sehen wird. Das Ausreisedokument und der Film widersprechen Mordecai auf eine Weise, die er nicht erklären kann. Jemand muss für die anderen Menschen neben dir Rechenschaft ablegen." CR>)>
           <COND (,BH-VISIT-HEARD
                  <TELL "Auf dem Weg hinaus legst du eine Handfläche auf den Sims, flach wie das Kind sie gezeichnet hat. Keine Antwort. Du hältst sie für die Länge einer gehaltenen Tür dort." CR>)>
           <SETG GAME-WON T>
           <SETG PATIENT-STATE 3>
           <SCORE-UPD 5> ;"Räume 43 + Dinge 20 + das = SCORE-MAX"
           <REMOVE ,PATIENT-189>
           <FINISH>)
          (<AND <BLACKWOOD-AT-HAND? ,ANCIENT-RELIC> <BLACKWOOD-AT-HAND? ,STRANGE-SERUM>>
           <TELL "Die Reliquie glüht warm und Patient 189 erstarrt, die Augen auf das Serumfläschchen gerichtet. Aber du hast nichts, um die Dosis zu verabreichen." CR>
           <RTRUE>)
          (<BLACKWOOD-AT-HAND? ,ANCIENT-RELIC>
           <TELL "Die Reliquie glüht warm. Patient 189 erschauert, die Augen flackern. Aber etwas bindet es noch. Das Serum -- wenn es zu seiner Quelle zurückgebracht wird..." CR>
           <RTRUE>)
          (<G? ,PATIENT-STATE 1>
           <TELL "Patient 189 bestätigt dich -- eine leichte Neigung des Kopfes. Aber Worte allein werden das hier nicht beenden. Etwas hält es noch hier." CR>
           <RTRUE>)
          (T
           <TELL "Patient 189 neigt den Kopf. Grünes Licht lodert in seinen Augen auf. Etwas Kaltes greift in deine Brust. Du bist nicht bereit." CR>
           <RTRUE>)>>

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
    <COND (<AND <NOT ,BLACKWOOD-STATEMENT-SHOWN>
                <EQUAL? ,HERE ,RECORDS-ANNEX ,INTAKE-OFFICE ,INDEX-ROOM ,READING-ROOM
                    ,LINEN-LANDING ,SERVICE-SWITCHROOM ,CABLE-GALLERY ,LISTENING-ROOM
                    ,NIGHT-OFFICE ,TESTIMONY-ROOM>>
           <BLACKWOOD-INVESTIGATION-HINT>)
          (<NOT ,CHAINS-CUT-FLAG>
           <SHOW-HINT 1
              "Die gekettetete Leichenhallentür soll geöffnet werden."
              "Das Operationstheater enthält ein Schneidinstrument."
              "Nimm das Skalpell und benutze es an den Ketten."
              "GREIFE KETTEN MIT SKALPELL AN">)
          (<NOT ,VALVE-TURNED-FLAG>
           <SHOW-HINT 2
              "Die versiegelte Osttür braucht mehr als Muskelkraft."
              "Folge den Kellerrohren zurück zu ihrem Ventil."
              "Öffne das Ventil im Kellerflur, um Dampf freizusetzen."
              "DREHE VENTIL">)
          (<NOT ,CABINET-THAWED>
           <SHOW-HINT 3
              "Die Spritze ist sichtbar, aber der gefrorene Schrank öffnet sich nicht."
              "Die Heizungskellerrohre führen zum Hydrotherapieraum."
              "Benutze die Schaufel, um Kohle zu holen, leg sie in den Kessel, dann entzünde ihn mit der beleuchteten Laterne."
              "NIMM SCHAUFEL; NIMM KOHLE; LEGE KOHLE IN KESSEL; LICHTE LATERNE; ENTFACHE KESSEL MIT LATERNE; WARTE">)
          (<NOT ,CHAPEL-UNLOCKED>
           <SHOW-HINT 4
              "Den Kapellenschlüssel bewahrte jemand auf, den nur Mordecai erreichen konnte."
              "Durchsuche das Direktionsbüro sorgfältig."
              "Ein auffälliges Buch verbirgt den Tresorschlüssel; der Tresor enthält den Kapellenschlüssel."
              "ÖFFNE BUCH; NIMM TRESORSCHLÜSSEL; SCHLIESSE TRESOR MIT TRESORSCHLÜSSEL AUF; NIMM KAPELLENSCHLÜSSEL">)
          (<NOT <FSET? ,WOODEN-BOX ,OPENBIT>>
           <SHOW-HINT 5
              "Patient 189 schaut immer wieder zum Altar hin."
              "Untersuche die Holzschatulle darunter."
              "Das Skalpell kann den verrosteten Verschluss aufhebeln."
              "ÖFFNE SCHATULLE">)
          (<AND ,BLACKWOOD-TRANSFER-READ <NOT ,BLACKWOOD-STATEMENT-SHOWN>>
           <BLACKWOOD-INVESTIGATION-HINT>)
          (<NOT ,GAME-WON>
           <SHOW-HINT 6
              "Drei Gegenstände verbinden Mordecais Experiment mit Patient 189."
              "Du brauchst die Reliquie, das Serum und die Spritze."
              "Trage alle drei zu Patient 189 und benutze die Spritze."
              "INJIZIERE PATIENT MIT SPRITZE">)
          (T
           <TELL "Die gewöhnliche Nachtluft ist Antwort genug." CR>)>>

<ROUTINE V-SCRAPE ()
    <COND (<EQUAL? ,PRSO ,MEDICINE-CABINET>
           <COND (,CABINET-THAWED
                  <TELL "Der verbleibende Frost wischt sich unter deinen Fingern weg." CR>)
                 (T
                  <TELL "Du kratzt einen Frostfleck ab, aber neue Kristalle kriechen fast sofort über das freigelegte Metall. Der Schrank braucht anhaltende Wärme." CR>)>)
          (T
           <TELL "Das Kratzen bewirkt nichts." CR>)>
    <RTRUE>>

<ROUTINE V-SHOW ()
    <TELL "Niemand hier ist in der Lage, " THE ,PRSO " anzuschauen." CR>
    <RTRUE>>

<ROUTINE V-INJECT ()
    <COND (<NOT <EQUAL? ,PRSI ,SYRINGE>>
           <TELL "Das ist für eine Injektion nicht geeignet." CR>)
          (<NOT <EQUAL? ,PRSO ,WINNER ,ME ,PATIENT-189>>
           <TELL "Du hast keinen Grund, " THE ,PRSO " zu injizieren." CR>)
          (<NOT <BLACKWOOD-AT-HAND? ,SYRINGE>>
           <TELL "Du musst " THE ,SYRINGE " in der Hand halten." ,PERIOD>)
          (<EQUAL? ,PRSO ,WINNER ,ME>
           <COND (<BLACKWOOD-AT-HAND? ,STRANGE-SERUM>
                  <TELL "Du ziehst eine Dosis aus der Phiole in die leere Spritze und drückst den Kolben." CR>
                  <JIGS-UP "Das Serum tritt in deine Vene wie Eis. Für einen lichten Augenblick erinnerst du dich an die Kapelle von innen ihrer verschlossenen Tür; dann öffnet sich ein grünes Licht hinter deinen Augen und schließt sich nie wieder.">)
                 (T <TELL "Die Spritze ist leer. Du senkst sie, ohne sie zu benutzen." CR>)>)
          (<NOT <IN? ,PATIENT-189 ,CHAPEL>>
           <PATIENT-189-RESOLUTION-F>)
          (<NOT <BLACKWOOD-AT-HAND? ,STRANGE-SERUM>>
           <TELL "Die Glaskammer der Spritze ist leer. Du hast nichts, womit du sie füllen könntest." CR>)
          (<NOT <BLACKWOOD-AT-HAND? ,ANCIENT-RELIC>>
           <TELL "Du hebst die Nadel. Grünes Licht lodert in Patient 189s Augen auf und die Kälte treibt dich zurück, bevor du in Reichweite bist. Etwas muss es zuerst ruhigstellen." CR>)
          (T
           <PATIENT-189-RESOLUTION-F>)>
    <RTRUE>>

<ROUTINE V-IGNITE ()
    <COND (<NOT <EQUAL? ,PRSO ,IRON-BOILER>>
           <TELL "Du kannst " THE ,PRSO " nicht sicher entzünden." CR>)
          (<NOT <EQUAL? ,PRSI ,OIL-LANTERN>>
           <TELL "Das liefert keine gleichmäßige Flamme." CR>)
          (<NOT <IN? ,LUMP-OF-COAL ,IRON-BOILER>>
           <TELL "Die Feuerkammer des Kessels braucht zuerst Kohle." CR>)
          (<NOT ,LANTERN-LIT-FLAG>
           <TELL "Die Laterne muss zuerst angezündet werden." CR>)
          (,BOILER-LIT
           <TELL "Der Kessel brennt bereits gleichmäßig." CR>)
          (T
           <TELL "Du hältst die Laternenflamme an die Kohle. Rauch rollt aus der Feuerkammer; dann greift orangefarbenes Licht darunter. Der Kessel antwortet mit einem tiefen metallischen Dröhnen, als Wasser durch seit langem tote Rohre zu fließen beginnt." CR>
           <SETG BOILER-LIT T>
           <FSET ,LUMP-OF-COAL ,NDESCBIT>
           <SETG BOILER-HEAT 0>)>
    <RTRUE>>

<ROUTINE V-SAY-HELLO ()
    <COND (<AND <EQUAL? ,HERE ,CHAPEL>
                <IN? ,PATIENT-189 ,CHAPEL>>
           <PATIENT-189-RESOLUTION-F>)
          (T
           <TELL "Dein Gruß bekommt keine Antwort, aber wenigstens verwechselt das Gebäude ihn nicht mit einem Abschied." CR>)>>

<ROUTINE V-HELLO ()
    <V-SAY-HELLO>>

<ROUTINE V-BARE-HELLO ()
    <TELL "Dein Gruß bekommt keine Antwort, aber wenigstens verwechselt das Gebäude ihn nicht mit einem Abschied. Wenn du jemanden ansprechen möchtest, versuche SAGER HALLO." CR>
    <RTRUE>>

<ROUTINE V-GREET-OBJECT ()
    <COND (<FSET? ,PRSO ,ACTORBIT>
           <TELL THE ,PRSO " neigt dir zum Gruß den Kopf." CR>)
          (T
           <TELL "Dein Gruß ist an " THE ,PRSO " verschwendet." CR>)>
    <RTRUE>>

<ROUTINE V-LISTEN-AROUND ()
    <COND (,GAME-WON
           <TELL "Zum ersten Mal ist das Gebäude still: kein Flüstern, keine Schritte, nur der Wind, der durch zerbrochenes Glas weht." CR>)
          (<EQUAL? ,HERE ,BH-BOUNDARY-BELL>
           <PERFORM ,V?LISTEN ,BH-BOUNDARY-BELL-PROP>)
          (<EQUAL? ,HERE ,BH-VISIT-SILL>
           <PERFORM ,V?LISTEN ,BH-VISIT-PINE>)
          (<EQUAL? ,HERE ,BH-VISIT-BENCH>
           <PERFORM ,V?LISTEN ,BH-VISIT-SEAT>)
          (<EQUAL? ,HERE ,BH-VISIT-HINGE>
           <PERFORM ,V?LISTEN ,BH-VISIT-LEAF>)
          (<EQUAL? ,HERE ,BOILER-ROOM>
           <TELL "Wasser tickt in den Rohren und Kohle verschiebt sich sanft im Behälter." CR>)
          (<EQUAL? ,HERE ,OVERGROWN-GARDEN ,SANITARIUM-GATE>
           <TELL "Die Krähen machen keinen Laut. Weit entfernt kratzen Äste an Stein." CR>)
          (T
           <TELL "Jenseits deines Atems antwortet das Sanatorium mit einem fernen Knarren und etwas, das vielleicht ein Schritt ist." CR>)>
    <RTRUE>>

<ROUTINE V-SMELL-AROUND ()
    <COND (,GAME-WON
           <TELL "Regen, nasser Stein und Gras -- die gewöhnlichen Gerüche einer Nacht draußen." CR>)
          (<EQUAL? ,HERE ,SANITARIUM-ENTRANCE>
           <TELL "Schimmel, nasser Putz und die mineralische Kälte eines lang versiegelten Gebäudes." CR>)
          (<EQUAL? ,HERE ,STORAGE-ROOM>
           <TELL "Schimmeliges Leinen und ein säuerlicher medizinischer Rückstand kratzen im Hals." CR>)
          (<EQUAL? ,HERE ,PADDED-CELL>
           <TELL "Nasse Polsterung, Rost und die Kupferspur alten Blutes." CR>)
          (T
           <TELL "Die Luft riecht nach feuchtem Stein, Staub und etwas Antiseptischem, das Jahrzehnte nicht ausgelöscht haben." CR>)>
    <RTRUE>>

<ROUTINE V-SIT-DOWN ()
    <COND (<EQUAL? ,HERE ,CHAPEL>
           <TELL "Du setzt dich kurz auf eine Bank; das geschnitzte Holz ist kalt genug, um dich wieder auf die Beine zu treiben." CR>)
          (T
           <TELL "Du setzt dich einen Moment, beschließt dann aber, dass dies kein Ort ist, um sich zu setzen." CR>)>
    <RTRUE>>

<ROUTINE CHAPEL-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <COND (,GAME-WON
                  <TELL "Die Kerzen sind dunkel und der Altar leer. Graues Licht fällt über die Bänke. Der Garten liegt südlich." CR>)
                 (<AND <IN? ,WOODEN-BOX ,CHAPEL> <FSET? ,WOODEN-BOX ,OPENBIT> <FSET? ,WOODEN-BOX ,NDESCBIT>>
                  <TELL "Grüne Kerzen brennen um den Altar. Eine offene Schatulle steht an seinem Fuß">
                  <COND (<IN? ,PATIENT-189 ,CHAPEL>
                         <SETG PATIENT-STATE 1>
                         <TELL ", unter einer regungslosen Gestalt.">)
                        (T <TELL ", und der Platz davor steht leer.">)>
                  <TELL " Der Garten liegt draußen zurück südlich." CR>)
                 (T
                  <TELL "Grünes Kerzenlicht lässt deine Hände tot aussehen. Faule Bänke stehen einem Steinaltar gegenüber." CR>
                  <COND (<NOT <IN? ,PATIENT-189 ,CHAPEL>>
                         <TELL "Der Platz vor dem Altar steht leer.">)
                        (<NOT ,PATIENT-STATE>
                         <SETG PATIENT-STATE 1>
                         <TELL "Etwas steht vollkommen still am Altar.">)
                        (T
                         <TELL "Eine Gestalt steht regungslos am Altar, ihre Augen leuchten schwach, während sie dir folgen.">)>
                  <TELL " Der Garten liegt draußen zurück südlich." CR>)>
           <RTRUE>)>>

<ROUTINE TOPIC-CHAPEL-F ()
    <COND (<AND <VERB? LOOK-UNDER> <EQUAL? ,HERE ,CHAPEL>>
           <COND (<AND <IN? ,WOODEN-BOX ,CHAPEL> <FSET? ,WOODEN-BOX ,NDESCBIT>>
                  <TELL "Eine Holzschatulle sitzt in der Vertiefung unter dem Altar." CR>)
                 (T <TELL "Ein sauberes Rechteck unterbricht den Staub in der Vertiefung unter dem Altar." CR>)>
           <RTRUE>)>>

<ROUTINE PEWS-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Die Bänke sind alt und verrottend. Seltsame Symbole sind ins Holz gekerbt -- Symbole, die wehtun anzuschauen.">
                <COND (<AND <IN? ,WOODEN-BOX ,CHAPEL> <NOT <FSET? ,WOODEN-BOX ,TOUCHBIT>>>
                       <TELL " Von der vorderen Bank aus kannst du gerade eine Holzschatulle erspähen, die unter dem Altar steht.">)>
                <CRLF>
                <RTRUE>)
               (<VERB? CLIMB-ON SIT>
                <TELL "Du setzt dich auf eine der Bänke. Das Holz ist kalt und unbequem. Die eingeschnitzten Symbole scheinen unter deinen Händen zu pulsieren, und du stehst schnell wieder auf." CR>
                <RTRUE>)
               (<VERB? PRAY>
                <TELL "Du neigst den Kopf und versuchst zu beten, aber die Worte sterben in deiner Kehle. Dieser Ort verspottet den Glauben." CR>
                <RTRUE>)
               (<VERB? RUB>
                <TELL "Du fährst mit den Fingern über die eingeschnitzten Symbole. Sie sind merkwürdig warm zu berühren, und du nimmst die Hand schnell weg." CR>
                <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Die Bank antwortet mit einem hohlen Klopfen, das die Kapelle einen Moment zu spät wiederholt." CR>)
          (<VERB? SMELL>
           <TELL "Verrottendes Holz und kaltes Wachs." CR>)>>

<ROUTINE GREEN-CANDLES-F ()
         <COND (,GAME-WON
                <COND (<VERB? EXAMINE>
                       <TELL "Die Kerzen sind kalt und dunkel, ihr grünes Leuchten für immer erloschen. Gewöhnliches Wachs, nichts weiter." CR>
                       <RTRUE>)
                      (<VERB? LAMP-OFF BLOW>
                       <TELL "Die Kerzen sind bereits dunkel. Es gibt nichts auszublaschen." CR>
                       <RTRUE>)
                      (<VERB? LAMP-ON>
                       <TELL "Die Kerzen werden nie wieder brennen." CR>
                       <RTRUE>)>)
               (<VERB? EXAMINE>
                <TELL "Die Kerzen brennen mit grünen Flammen, die keine Wärme abgeben. Das Licht lässt alles krank aussehen." CR>
                <RTRUE>)
               (<VERB? LAMP-OFF>
                <TELL "Du versuchst, die Kerzen auszupusten, aber die grünen Flammen widerstehen. Kein Blasen kann sie löschen. Sie brennen mit unnatürlicher Beharrlichkeit." CR>
                <RTRUE>)
               (<VERB? BLOW>
                <TELL "Du versuchst, die Kerzen auszublasen, aber die grünen Flammen lassen sich nicht löschen." CR>
                <RTRUE>)
               (<VERB? RUB>
                <TELL "Du streckst die Hand nach der Flamme aus und erwartest Wärme. Stattdessen spürst du nur Kälte -- eine tiefe, knochenmarkskalte Kälte, die dich zurückschrecken lässt." CR>
                <RTRUE>)
               (<VERB? TAKE>
                <TELL "Die Kerzen scheinen an ihren Haltern festgewachsen, als wären sie angeschweißt. Sie lassen sich nicht bewegen." CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Kein Rauch, kein Wachs. Nur der Geruch des Inneren eines kalten Raumes." CR>)
          (<VERB? LISTEN>
           <TELL "Die Flammen machen überhaupt kein Geräusch, nicht einmal das winzige Zischen eines brennenden Dochts." CR>)>>

<ROUTINE WOODEN-BOX-F ()
         <COND (<AND <VERB? OPEN> ,PRSI <NOT <EQUAL? ,PRSI ,SCALPEL>>>
                <TELL "Das ist zu breit, um unter den Verschluss zu gleiten. Du brauchst eine dünne, starre Klinge." CR>
                <RTRUE>)
               (<AND <VERB? EXAMINE>
                     <NOT <FSET? ,WOODEN-BOX ,OPENBIT>>>
                <TELL "Eine kleine Holzschatulle sitzt unter dem Altar. Sie ist mit einem eisernen Verschluss fest verschlossen." CR>
                <RTRUE>)
               (<AND <VERB? EXAMINE>
                     <FSET? ,WOODEN-BOX ,OPENBIT>>
                <TELL "Der Verschluss hat einen rostigen Abdruck auf dem Deckel hinterlassen. ">
                <COND (<IN? ,ANCIENT-RELIC ,WOODEN-BOX> <TELL "Darin liegt eine antike Reliquie, ein silbernes Kreuz, das in die Auskleidung eingepasst ist." CR>)
                      (T <TELL "Eine kreuzförmige Vertiefung bleibt in der Auskleidung." CR>)>
                <RTRUE>)
               (<AND <VERB? OPEN>
                     <NOT <FSET? ,WOODEN-BOX ,OPENBIT>>
                     <NOT <IN? ,SCALPEL ,WINNER>>>
                <TELL "Das Schloss ist verrostet, aber hält fest. Du brauchst etwas, um es aufzuhebeln." CR>
                <RTRUE>)
               (<AND <VERB? OPEN>
                     <NOT <FSET? ,WOODEN-BOX ,OPENBIT>>
                     <IN? ,SCALPEL ,WINNER>>
                <TELL "Du benutzt das Skalpell, um den verrosteten Verschluss aufzuhebeln. Die Schatulle öffnet sich mit einem Knarren und enthüllt eine antike Reliquie." CR>
                <FSET ,WOODEN-BOX ,OPENBIT>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Die eingeschnitzten Symbole sind glatt poliert, als hätten Finger sie jahrelang nachgefahren." CR>)
          (<VERB? KNOCK>
           <TELL "Etwas innen antwortet mit einer schwachen metallischen Note." CR>)
          (<VERB? SMELL>
           <TELL "Alte Zeder und Patina." CR>)>>

<ROUTINE ANCIENT-RELIC-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Ein antikes silbernes Kreuz, mit dem Alter schwarz angelaufen. Eine silberne Gravur läuft seine Oberfläche entlang. Die Linien scheinen zu winden, wenn du direkt auf sie schaust. Trotz seines Alters strahlt es eine seltsame Wärme aus." CR>
                <RTRUE>)
               (<VERB? RUB>
                <TELL "Das Kreuz fühlt sich unnatürlich warm in deiner Hand an. Die Symbole scheinen unter deiner Berührung zu pulsieren." CR>
                <RTRUE>)
               (<VERB? PRAY>
                <TELL "Du umfasst das Kreuz und versuchst zu beten. Die Symbole werden wärmer, fast heiß, als würden sie auf deinen Glauben reagieren -- oder ihn verspotten." CR>
                <RTRUE>)
               (<VERB? THROW>
                <TELL "Das Kreuz scheint zu wichtig, um es wegzuwerfen." CR>
                <RTRUE>)
               (<VERB? GIVE>
                <COND (<EQUAL? ,PRSI ,PATIENT-189>
                       <RFALSE>)
                      (T
                       <TELL "Das Kreuz scheint zu wichtig, um es herzugeben." CR>
                       <RTRUE>)>)
          (<VERB? LISTEN>
           <TELL "Nah an dein Ohr gehalten, summt das Kreuz, schwach und hoch, wie ein feuchter Finger am Rand eines Glases." CR>)
          (<VERB? SMELL>
           <TELL "Patina und, seltsamerweise, warmes Brot, wie eine Küche von vor langer Zeit." CR>)>>

"Ein Leser, der kein Thema eintippen kann, benennt es, indem er zeigt, was es aufzeichnet: das
Tagebuch für Mordecai, das Protokollbuch für die Behandlung, die Zwangsjacke für einen
verlorenen Namen."

<ROUTINE PATIENT-TOPIC (OBJ)
    <COND (<EQUAL? .OBJ ,TOPIC-MORDECAI ,MORDECAI-JOURNAL ,PHOTOGRAPH> ,TOPIC-MORDECAI)
          (<EQUAL? .OBJ ,TOPIC-TREATMENT ,STRANGE-SERUM ,OBSERVATION-LOGBOOK> ,TOPIC-TREATMENT)
          (<EQUAL? .OBJ ,TOPIC-IDENTITY ,STRAITJACKET ,PATIENT-FILE> ,TOPIC-IDENTITY)
          (<EQUAL? .OBJ ,TOPIC-SANITARIUM ,PATIENT-LEDGER ,MEDICAL-RECORDS ,SOGGY-NOTEBOOK> ,TOPIC-SANITARIUM)
          (<EQUAL? .OBJ ,TOPIC-CHAPEL ,CHAPEL-KEY ,WOODEN-BOX> ,TOPIC-CHAPEL)>>

<ROUTINE PATIENT-189-F ("AUX" TOPIC)
         <COND (<VERB? TELL> <SET TOPIC <PATIENT-TOPIC ,PRSI>>)>
         <COND (<VERB? INJECT>
                <V-INJECT>
                <RTRUE>)
               (<VERB? GREET-OBJECT>
                <COND (,BH-VISIT-HEARD
                       <TELL "Du zeigst deine offene Hand. Patient 189 hält seine Handfläche auf der gleichen Höhe. Keiner von euch schließt die Distanz." CR>)
                      (T <TELL "Du hebst eine Hand. Patient 189 neigt den Kopf und wartet auf Worte, die du noch nicht hast." CR>)>
                <RTRUE>)
               (<VERB? EXAMINE>
                <TELL "PATIENT 189 steht unmöglich still. Seine Haut ist bleich wie der Tod, seine Augen leuchten schwach grün.">
                <COND (<G? ,PATIENT-STATE 1>
                       <TELL " Sein Blick folgt dir jetzt und verfolgt deine Bewegungen mit einer schrecklichen Geduld.">)
                      (T
                       <TELL " Es beobachtet dich mit einer Intelligenz, die deutlich nicht menschlich ist.">)>
                <TELL CR>
                <RTRUE>)
               (<AND <VERB? TELL>
                     <EQUAL? .TOPIC ,TOPIC-MORDECAI>>
                <COND (<NOT <FSET? ,TOPIC-MORDECAI ,TOUCHBIT>>
                       <FSET ,TOPIC-MORDECAI ,TOUCHBIT>
                       <TELL "Du nennst Mordecais Namen. Patient 189s Augen lodert auf, das Grün intensiviert sich. Sein Kiefer arbeitet lautlos, als würde er versuchen, lange vergessene Worte zu formen." CR>
                       <SETG PATIENT-LORE <+ ,PATIENT-LORE 1>>)
                      (T
                       <TELL "Patient 189 reagiert erneut auf den Namen -- ein Krampf, schnell unterdrückt, als wäre selbst das Erinnern schmerzhaft." CR>)>
                <SETG PATIENT-STATE 2>
                <RTRUE>)
               (<AND <VERB? TELL>
                     <EQUAL? .TOPIC ,TOPIC-TREATMENT>>
                <COND (<NOT <FSET? ,TOPIC-TREATMENT ,TOUCHBIT>>
                       <FSET ,TOPIC-TREATMENT ,TOUCHBIT>
                       <TELL "Bei der Erwähnung der Behandlung erschauert Patient 189. Seine Hände -- klauenartig, durchscheinend -- heben sich zu den Schläfen. Du erkennst, dass es die Platzierung der Elektroden nachahmt. Eine Erinnerung. Eine sehr schlechte." CR>
                       <SETG PATIENT-LORE <+ ,PATIENT-LORE 1>>)
                      (T
                       <TELL "Patient 189 senkt langsam die Hände. Sein Ausdruck ändert sich nie, aber etwas in der Neigung seines Kopfes vermittelt eine bodenlose Müdigkeit." CR>)>
                <SETG PATIENT-STATE 2>
                <RTRUE>)
               (<AND <VERB? TELL>
                     <EQUAL? .TOPIC ,TOPIC-IDENTITY>>
                <COND (<NOT <FSET? ,TOPIC-IDENTITY ,TOUCHBIT>>
                       <FSET ,TOPIC-IDENTITY ,TOUCHBIT>
                       <TELL "Du fragst, welchen Namen es hatte, bevor die Nummer kam. Patient 189 erstarrt vollständig. Seine Lippen öffnen sich. Ein Laut entweicht -- kein Wort, aber ein Ton, eine einzelne unmöglich lang gehaltene Note wie eine Stimmgabel. Er verblasst. Dann, kaum hörbar: »...erinnern...«" CR>
                       <SETG PATIENT-LORE <+ ,PATIENT-LORE 1>>)
                      (T
                       <TELL "Patient 189 beobachtet dich schweigend. Was es gesagt haben könnte, ist jetzt verloren, in Jahren der Isolation verloren." CR>)>
                <SETG PATIENT-STATE 2>
                <RTRUE>)
               (<AND <VERB? TELL>
                     <EQUAL? .TOPIC ,TOPIC-SANITARIUM>>
                <COND (<NOT <FSET? ,TOPIC-SANITARIUM ,TOUCHBIT>>
                       <FSET ,TOPIC-SANITARIUM ,TOUCHBIT>
                       <TELL "Du sprichst vom Sanatorium und was darin getan wurde. Patient 189 wendet den Kopf zu den Sanitariumsstationen hin. Als es sich wieder zu dir umwendet, liegt etwas Neues in diesen grünen Augen -- vielleicht ein Flehen. Oder eine Anklage." CR>
                       <SETG PATIENT-LORE <+ ,PATIENT-LORE 1>>)
                      (T
                       <TELL "Patient 189s Blick wandert nach oben, dann kehrt er zu dir zurück. Der stumme Austausch ist vollständig: Ihr beide wisst, was dieser Ort ist." CR>)>
                <SETG PATIENT-STATE 2>
                <RTRUE>)
               (<AND <VERB? TELL>
                     <EQUAL? .TOPIC ,TOPIC-CHAPEL>>
                <COND (<NOT <FSET? ,TOPIC-CHAPEL ,TOUCHBIT>>
                       <FSET ,TOPIC-CHAPEL ,TOUCHBIT>
                       <TELL "Du sprichst von der Kapelle und ihrer verschlossenen Tür. Patient 189 macht eine kleine Geste und zeichnet die Form der Schatulle nach, die unter dem Kapellaltar gehört. Die Bedeutung ist klar: Was diese Schatulle enthielt, ist wichtig." CR>
                       <SETG PATIENT-LORE <+ ,PATIENT-LORE 1>>)
                      (T
                       <TELL "Patient 189s Blick geht in die Ferne. Was auch immer in der Kapelle wartet, hat sehr lange gewartet." CR>)>
                <SETG PATIENT-STATE 2>
                <RTRUE>)
               (<AND <VERB? TELL>
                     <EQUAL? ,PRSI ,MORDECAI-NOTES>>
                <TELL "Du wiederholst Mordecais Worte. Patient 189 faltet die Arme über die Brust, wie ein Patient, der einen Krankenhausmantel zuhalten würde. Als du aufhörst zu lesen, wartet es noch immer." CR>
                <RTRUE>)
               (<VERB? TELL>
                <TELL "Patient 189 lauscht schweigend. Seine Finger krümmen sich, während du sprichst, und strecken sich dann langsam wieder aus." CR>
                <RTRUE>)
               (<AND <VERB? ATTACK KILL MUNG KICK>
                     <NOT ,GAME-WON>>
                <TELL "Du kannst dich nicht dazu bringen, es anzugehen. Ein primitiver Instinkt hält dich zurück." CR>
                <RTRUE>)
               (<VERB? RUB>
                <TELL "Du streckst die Hand zu Patient 189 hin, hältst dich aber davon ab. Die Luft um es herum fühlt sich falsch an -- kalt und elektrisch." CR>
                <RTRUE>)
               (<VERB? GIVE SHOW>
                <COND (<AND <VERB? SHOW> <EQUAL? ,PRSO ,BLACKWOOD-WITNESS-STATEMENT>>
                       <BLACKWOOD-SHOW-STATEMENT>)
                      (<EQUAL? ,PRSO ,ANCIENT-RELIC>
                       <PATIENT-189-RESOLUTION-F>)
                      (T
                       <TELL "Patient 189 zeigt kein Interesse daran. Es beobachtet dich einfach mit diesen leuchtenden Augen." CR>
                       <RTRUE>)>)
          (<VERB? LISTEN>
           <TELL "Es atmet nicht. In der Stille um es herum hörst du deinen eigenen Herzschlag, leicht aus dem Takt." CR>)
          (<VERB? SMELL>
           <TELL "Kalte Erde und Antiseptikum, der Geruch des ganzen Gebäudes an einem Ort versammelt." CR>)>>

<ROUTINE DRAWER-F ()
         <COND (<AND <VERB? OPEN UNLOCK> ,PRSI <NOT <EQUAL? ,PRSI ,BRASS-KEY>>>
                <TELL "Das passt nicht in das nummerierte Schubladenschloss." CR>
                <RTRUE>)
               (<AND <VERB? EXAMINE>
                     <NOT <FSET? ,BOTTOM-DRAWER ,OPENBIT>>>
                <COND (,DRAWER-UNLOCKED
                       <TELL "Die unterste Schublade ist geschlossen, aber ihr Schloss ist offen." CR>)
                      (T <TELL "Die unterste Schreibtischschublade ist abgeschlossen. Am Schlüsselloch ist die Ziffer »3« eingraviert." CR>)>
                <RTRUE>)
               (<AND <VERB? EXAMINE>
                     <FSET? ,BOTTOM-DRAWER ,OPENBIT>>
                <TELL "Die Schublade steht offen.">
                <COND (<FIRST? ,BOTTOM-DRAWER> <CRLF> <PRINT-CONT ,BOTTOM-DRAWER>)
                      (T <TELL " Sie ist leer." CR>)>
                <RTRUE>)
               (<AND <VERB? OPEN UNLOCK>
                     <FSET? ,BOTTOM-DRAWER ,OPENBIT>>
                <TELL "Die Schublade ist bereits aufgeschlossen und offen." CR>
                <RTRUE>)
               (<AND <VERB? OPEN UNLOCK> ,DRAWER-UNLOCKED>
                <FSET ,BOTTOM-DRAWER ,OPENBIT>
                <TELL "Die Schublade gleitet wieder auf." CR>
                <COND (<FIRST? ,BOTTOM-DRAWER> <PRINT-CONT ,BOTTOM-DRAWER>)
                      (T <TELL "Sie ist leer." CR>)>
                <RTRUE>)
               (<AND <VERB? OPEN UNLOCK>
                     <NOT <IN? ,BRASS-KEY ,WINNER>>>
                <TELL "Die Schublade ist abgeschlossen. Du brauchst einen Schlüssel." CR>
                <RTRUE>)
               (<AND <VERB? OPEN UNLOCK>
                     <NOT <FSET? ,BOTTOM-DRAWER ,OPENBIT>>
                     <IN? ,BRASS-KEY ,WINNER>>
                <TELL "Du steckst den Messingsschlüssel ins Schloss. Er dreht sich reibungslos. Die Schublade gleitet auf und enthüllt ein ledergebundenes Kassenbuch und eine Patientenakte darin." CR>
                <SETG DRAWER-UNLOCKED T>
                <FSET ,BOTTOM-DRAWER ,OPENBIT>
                <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Die Schublade antwortet mit einem gedämpften Klopfen. Etwas innen verschiebt sich." CR>)
          (<VERB? RUB>
           <TELL "Das Messing um das Schlüsselloch ist von Fingern blank abgenutzt." CR>)>>

<ROUTINE LEDGER-F ()
         <COND (<VERB? READ EXAMINE>
                <TELL "Das Kassenbuch enthält Patientenakten über Jahrzehnte. Die Einträge werden gegen Ende beunruhigender. Der letzte Eintrag lautet: »Patient 237 - Behandlung abgebrochen. Proband während des Eingriffs gestorben. Dr. Mordecai. Gott sei uns allen gnädig.«" CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Feuchtes Leder und Schimmel." CR>)
          (<VERB? RUB>
           <TELL "Das geschwollene Leder gibt unter deinen Fingern nach wie etwas Lebendes." CR>)>>

<ROUTINE SCALPEL-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Die Klinge des Skalpells ist rostig, aber an einer Kante noch rasiermesserscharf. Der Griff ist mit etwas Dunklem gefärbt." CR>
                <RTRUE>)
               (<VERB? RUB>
                <TELL "Du berührst die Klinge vorsichtig. Sie ist noch sehr scharf -- scharf genug zum Schneiden." CR>
                <RTRUE>)
               (<VERB? THROW>
                <TELL "Du wirst kein möglicherweise nützliches Werkzeug wegwerfen." CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Rost und altes Eisen." CR>)>>

<ROUTINE ETHER-F ()
         <COND (<NOT <EQUAL? ,PRSO ,ETHER-BOTTLE>> <RFALSE>)
               (<VERB? EXAMINE>
                <TELL "Eine Glasflasche mit einem verblassten Etikett mit der Aufschrift »Äther - Vorsichtig handhaben«. Etwa ein Viertel der Flüssigkeit ist noch vorhanden." CR>
                <RTRUE>)
               (<VERB? DRINK>
                <TELL "Das wäre eine äußerst schlechte Idee." CR>
                <RTRUE>)
               (<VERB? SMELL>
                <TELL "Du schnupperst vorsichtig an der Flasche. Der süße, widerliche Geruch von Äther lässt deinen Kopf drehen. Du verschließt sie schnell wieder." CR>
                <RTRUE>)
               (<VERB? OPEN>
                <TELL "Du öffnest die Flasche vorsichtig. Der Geruch von Äther strömt heraus." CR>
                <RTRUE>)
          (<VERB? SHAKE>
           <TELL "Die Flüssigkeit schwappt, dünn und schnell. Der Verschluss hält." CR>)>>

<ROUTINE BUNDLE-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Ein menschenförmiges Bündel in fleckiges Segeltuch gewickelt. Das Gewebe ist verrottet und verfärbt. Du hättest lieber nicht genauer nachgeschaut, obwohl du dich fragst, ob das Patient 237 ist." CR>
                <RTRUE>)
               (<VERB? OPEN>
                <TELL "Du hast keinen Wunsch zu sehen, was darin liegt. Manche Geheimnisse lässt man besser in Ruhe." CR>
                <RTRUE>)
               (<VERB? TAKE>
                <TELL "Du kannst dich nicht dazu bringen, es anzufassen." CR>
                <RTRUE>)
               (<VERB? SMELL>
                <TELL "Selbst von hier aus ist der Vergeruchsgeruch überwältigend. Du trittst zurück und kämpfst gegen Übelkeit." CR>
                <RTRUE>)
               (<VERB? RUB>
                <TELL "Deine Hand hält Zentimeter vor dem Bündel inne. Jeder Instinkt schreit dir zu, es nicht anzufassen." CR>
                <RTRUE>)
               (<VERB? PUSH>
                <TELL "Du kannst dich nicht dazu bringen, das Bündel zu verschieben. Der Gedanke daran, es zu berühren, erfüllt dich mit Schrecken." CR>
                <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Du hältst den Atem an und lauschst. Nichts. Du bist fast sicher, dass es nichts ist." CR>)>>

<ROUTINE SERUM-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Eine Glasphiole mit einer schwach leuchtenden Flüssigkeit. Das Etikett lautet »Verbindung 237 - NICHT VERWENDEN«. Das Serum pulsiert mit einem unnatürlichen Licht." CR>
                <RTRUE>)
               (<VERB? DRINK>
                <TELL "Du bringst die Phiole an die Lippen, aber dein Überlebensinstinkt hält dich auf. Diese Substanz tötete Patient 237. Du senkst die Phiole, die Hände zitternd." CR>
                <RTRUE>)
          (<VERB? SHAKE>
           <TELL "Das Leuchten wirbelt und setzt sich ab, langsamer als jede Flüssigkeit sollte." CR>)
          (<VERB? SMELL>
           <TELL "Selbst versiegelt gibt die Phiole einen schwachen Mandelgeruch ab." CR>)
          (<VERB? RUB>
           <TELL "Das Glas ist kalt wie Eis, und das Licht innen scheint sich zu deiner Fingerkuppe hinzuneigen." CR>)>>

<ROUTINE SHOVEL-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Eine schwere Kohleschaufel mit einem Holzgriff. Das Blatt ist mit altem Kohlestaub verkrustet." CR>
                <RTRUE>)
               (<VERB? SWING>
                <TELL "Du schwingst die Schaufel probierend. Sie ist schwer, aber gut ausgewogen -- könnte als Waffe dienen, wenn nötig." CR>
                <RTRUE>)
               (<AND <VERB? DIG> <EQUAL? ,PRSO ,COAL-SHOVEL>>
                <TELL "Du müsstest angeben, was du graben möchtest. Die Schaufel ist bereit." CR>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Der Griff ist von Jahren der Hände glatt gescheuert." CR>)>>

<ROUTINE FLASHLIGHT-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Eine schwere Metalltaschenlampe. Der Schalter klickt, aber produziert kein Licht. Die Batterien sind schon längst leer." CR>
                <RTRUE>)
               (<VERB? LAMP-ON>
                <TELL "Die Batterien sind leer. Die Taschenlampe funktioniert nicht." CR>
                <RTRUE>)
          (<VERB? SHAKE>
           <TELL "Etwas rasselt innen: korrodierte Batterien. Noch immer kein Licht." CR>)
          (<VERB? RUB>
           <TELL "Das Metall ist kalt und eingedellt, und der Schalter ist von Rost steif." CR>)>>

<ROUTINE LANTERN-F ()
         <COND (<NOT <EQUAL? ,PRSO ,OIL-LANTERN>> <RFALSE>)
               (<AND <VERB? LAMP-ON>
                     <NOT ,LANTERN-LIT-FLAG>>
                <TELL "Du betätigst den eingebauten Zünder der Laterne. Der Docht fängt; ein warmer Schein drängt die Dunkelheit zurück." CR>
                <SETG LANTERN-LIT-FLAG T>
                <FSET ,OIL-LANTERN ,ONBIT>
                <RTRUE>)
               (<AND <VERB? LAMP-ON>
                     ,LANTERN-LIT-FLAG>
                <TELL "Die " D ,OIL-LANTERN " brennt bereits." CR>
                <RTRUE>)
               (<VERB? PUT>
                <TELL "Die Laterne wird besser an ihrem Griff getragen als weggepackt." CR>
                <RTRUE>)
               (<AND <VERB? LAMP-OFF DROP THROW GIVE>
                     ,LANTERN-LIT-FLAG
                     <UNLIT-WING?>>
                <TELL "Nicht hier. Die Laterne ist das einzige Licht in diesem Flügel, und du hast vor, sie brennend in der Hand zu halten." CR>
                <RTRUE>)
               (<AND <VERB? LAMP-OFF>
                     ,LANTERN-LIT-FLAG>
                <TELL "Du löschst " D ,OIL-LANTERN "." CR>
                <SETG LANTERN-LIT-FLAG <>>
                <FCLEAR ,OIL-LANTERN ,ONBIT>
                <RTRUE>)
               (<VERB? EXAMINE>
                <TELL "Eine Messingöllaterne mit einem Glaszylinder und einem Zünder neben ihrem Docht. Sie enthält noch Brennstoff.">
                <COND (,LANTERN-LIT-FLAG <TELL " Ihre gleichmäßige Flamme könnte ein größeres Feuer entzünden.">)
                      (T <TELL " Einmal entzündet, könnte ihre gleichmäßige Flamme ein größeres Feuer entzünden.">)>
                <CRLF>
                <RTRUE>)
               (<VERB? SHAKE>
                <TELL "Du schüttelst die Laterne sanft. Du hörst Öl innen schwappen." CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Lampenöl, dick und süß." CR>)
          (<VERB? RUB>
           <COND (,LANTERN-LIT-FLAG <TELL "Der Zylinder ist zum Anfassen zu heiß; der Messingsgriff ist nur warm." CR>)
                 (T <TELL "Du wischt den Staub mit dem Ärmel vom Glaszylinder." CR>)>)>>

<ROUTINE RECORDS-F ()
         <COND (<VERB? READ EXAMINE>
                <TELL "Du blätterst durch die wassergeschädigten Akten. Ein Dosierblatt ist noch lesbar: »Patient 189 - ungewöhnliche Resistenz gegen Sedierung. Morphin unterdrückt die Bewegung, nicht das Bewusstsein.« Eine Lagerungsanweisung ist zweimal unterstrichen: »Verbindung 237 in den Kühlschubladen der Leichenhalle aufbewahren. Die wiederverwendbare Spritze nach jeder Sitzung in den Medizinschrank im Hydrotherapieraum zurücklegen.«" CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Schimmel und alte Tinte." CR>)>>

<ROUTINE SOGGY-NOTEBOOK-F ()
         <COND (<VERB? READ EXAMINE>
                <TELL "Das Notizbuch ist stark wassergeschädigt. Du kannst Fragmente erkennen: »...Wasserbehandlung...Patienten stundenlang untergetaucht...Schreien endlich aufgehört...Dr. M. genehmigte verlängerte Sitzungen...«" CR>
                <RTRUE>)
          (<VERB? SMELL>
           <TELL "Rostwasser und Fäulnis." CR>)
          (<VERB? RUB>
           <TELL "Die Seiten sind Brei. Tinte kommt an deinen Fingern ab." CR>)>>

<ROUTINE SYRINGE-F ()
         <COND (<VERB? EXAMINE>
                <TELL "Eine Medizinspritze mit einer scharfen Stahlnadel. Die Glaskammer ist leer.">
                <COND (<BLACKWOOD-AT-HAND? ,STRANGE-SERUM>
                       <TELL " Du kannst eine Dosis direkt aus der Phiole ziehen, wenn du sie benutzt.">)>
                <CRLF>
                <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Nadel ist noch sehr scharf. Du hältst deine Finger von ihrer Spitze fern." CR>)>>

; === NEUE TÜR-AKTIONSHANDLER ===

<ROUTINE THEATER-DOOR-F ()
         <COND (<VERB? THROUGH> <DO-WALK ,P?NORTH> <RTRUE>)
          (<VERB? EXAMINE>
                <TELL "Die Tür zum Operationstheater ist auf ihren Angeln abgesunken und halb offen eingeklemmt. Der Spalt ist breit genug, um hindurchzugelangen." CR>
                <RTRUE>)
               (<VERB? OPEN>
                <TELL "Die Tür ist halb offen eingeklemmt. Du kannst dich nördlich hindurchzwängen." CR>
                <RTRUE>)
               (<VERB? CLOSE>
                <TELL "Du versuchst sie zu verschieben, aber die absackende Tür ist fest gegen den Boden verkeilt. Sie bleibt halb offen." CR>
                <RTRUE>)
          (<VERB? PUSH MOVE>
           <TELL "Du drückst dich dagegen. Die Tür rührt sich keinen Zentimeter; sie ist für immer halb offen verkeilt." CR>)
          (<VERB? KNOCK>
           <TELL "Dein Klopfen hallt durch das Theater dahinter und die leeren Ränge, als ob ein Publikum zurückklopfte." CR>)
          (<VERB? LISTEN>
           <TELL "Jenseits des Spalts: ein langsames Tropfen und das Tick von altem Holz, das sich setzt." CR>)>>

<ROUTINE PADCELL-DOOR-F ()
         <COND (<VERB? THROUGH> <DO-WALK ,P?WEST> <RTRUE>)
          (<VERB? EXAMINE>
                <TELL "Eine schwere Stahltür, ihr Rahmen verstärkt. Sie steht angelehnt, und dahinter erkennst du eine Polsterzelle." CR>
                <RTRUE>)
               (<VERB? OPEN>
                <TELL "Die Tür steht bereits offen. Die Polsterzelle liegt westlich." CR>
                <RTRUE>)
               (<VERB? CLOSE>
                <TELL "Die verzogene Tür passt nicht in ihren Rahmen. Sie bleibt offen." CR>
                <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Der Stahl gibt eine flache, schwere Note zurück." CR>)
          (<VERB? LISTEN>
           <TELL "Aus der Polsterzelle nichts. Sie war dafür gebaut, dass nichts herauskommt." CR>)>>

<ROUTINE CORRIDOR-DOOR-F ()
         <COND (<VERB? THROUGH> <DO-WALK ,P?NORTH> <RTRUE>)
          (<VERB? EXAMINE>
                <TELL "Eine schwere Holztür, die zum Verwaltungsflügel führt. Sie hängt offen, als hätte jemand in Eile das Gebäude verlassen." CR>
                <RTRUE>)
               (<VERB? OPEN>
                <TELL "Die Tür steht bereits offen. Der Verwaltungsflügel liegt nördlich." CR>
                <RTRUE>)
               (<VERB? CLOSE>
                <TELL "Die verzogene Tür passt nicht in ihren Rahmen. Sie bleibt offen." CR>
                <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Dein Klopfen hallt den Flur dahinter entlang." CR>)>>

<ROUTINE OFFICE-DOOR-F ()
         <COND (<VERB? THROUGH> <DO-WALK ,P?WEST> <RTRUE>)
          (<VERB? EXAMINE>
                <TELL "Jemand hat Filz in den Spalt um die Bürotür gesteckt. Vom Flur aus könnte ein Besucher anklopfen, ohne ein Wort des Gesprächs innen zu hören." CR>
                <RTRUE>)
               (<VERB? OPEN>
                <TELL "Die Tür steht bereits offen. Der Flur liegt westlich." CR>
                <RTRUE>)
               (<VERB? CLOSE>
                <TELL "Die verzogene Tür passt nicht in ihren Rahmen. Sie bleibt offen." CR>
                <RTRUE>)>>

<ROUTINE GARDEN-DOOR-F ()
         <COND (<VERB? THROUGH> <DO-WALK ,P?NORTH> <RTRUE>)
          (<VERB? EXAMINE>
                <TELL "Eine Holztür mit einer zerbrochenen Fensterscheibe. Durch sie siehst du den verwilderten Garten dahinter." CR>
                <RTRUE>)
               (<VERB? OPEN>
                <TELL "Die Tür schwingt auf. Der Garten liegt nördlich." CR>
                <RTRUE>)
               (<VERB? CLOSE>
                <TELL "Die verzogene Tür passt nicht in ihren Rahmen. Sie bleibt offen." CR>
                <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Die zerbrochene Scheibe summt in ihrem Rahmen." CR>)
          (<VERB? LOOK-INSIDE>
           <TELL "Durch die zerbrochene Scheibe liegt der tote Garten grau im Dunkeln." CR>)>>

<ROUTINE ESCAPE-DOOR-F ()
         <COND (<VERB? THROUGH> <DO-WALK ,P?EAST> <RTRUE>)
          (<VERB? EXAMINE>
                <TELL "Eine schwere Tür, massiv und imposant von dieser Seite. Es ist der einzige Ausweg aus dieser Zelle." CR>
                <RTRUE>)
               (<VERB? OPEN>
                <TELL "Die Tür steht bereits offen. Das Elektroschocktheater liegt östlich." CR>
                <RTRUE>)
               (<VERB? CLOSE>
                <TELL "Du möchtest dich lieber nicht hier einsperren." CR>
                <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Dein Klopfen ist dumpf und flach. Von der anderen Seite klopft niemand zurück." CR>)
          (<VERB? LISTEN>
           <TELL "Draußen im Theater ein schwaches elektrisches Summen." CR>)>>

<ROUTINE INSTRUMENTS-PSEUDO ()
    <COND (<VERB? EXAMINE>
           <TELL "Rostige Zangen und Klemmen liegen verstreut auf Tabletts. Längst verlassen, wie alles andere hier." CR>)
          (<VERB? TAKE>
           <TELL "Sie sind mit den Tabletts zu einem Klumpen verrostet." CR>)
          (<VERB? COUNT>
           <TELL "Du zählst elf Klemmen und vier Zangen, dann hörst du auf zu zählen." CR>)
          (<VERB? RUB>
           <TELL "Der Stahl ist vernarbt und kalt. Etwas Dunkles ist in den Scharnieren eingetrocknet." CR>)>>

<ROUTINE TRAYS-PSEUDO ()
    <COND (<VERB? EXAMINE>
           <TELL "Kalte Metallinstrumententabletts stehen auf Wagen, ihr Inhalt verrostet und nutzlos." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Der Tablettwagen quietscht auf einem schlechten Rad und bleibt stehen. Das Quietschen geht noch einen Moment länger in den Rängen weiter." CR>)
          (<VERB? RUB>
           <TELL "Deine Finger kommen orange von Rost zurück." CR>)>>

<ROUTINE BENCHES-PSEUDO ()
    <COND (<VERB? EXAMINE SIT>
           <TELL "Reihen von Holzbänken umgeben das Operationstheater, wo Studenten einst Eingriffe beobachteten. Das Holz ist dunkel vor Alter und Feuchtigkeit." CR>)
          (<VERB? LISTEN>
           <TELL "Für einen Moment könntest du schwören, ein Publikum zu hören, das in die Ränge schlurft. Dann ist der Raum still." CR>)
          (<VERB? RUB>
           <TELL "Das Holz ist weich vor Feuchtigkeit. Jemand hat vor langer Zeit ein Paar Initialen in das Geländer geritzt." CR>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter dem untersten Rang ist nur Staub und Dunkelheit." CR>)>>

<ROUTINE GARDEN-BENCHES-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Zerbrochene Steinbänke, halb von Efeu und Moos verschluckt, stehen um einen bröckelnden Brunnen, der mit toten Blättern verstopft ist. Welche Erholung dieser Garten einst bot, endete vor Jahrzehnten." CR>)
          (<VERB? CLIMB-ON>
           <TELL "Du hockst auf der am wenigsten zerbrochenen Bank. Die Kälte des Steins dringt geradewegs durch deine Kleidung, und du stehst wieder auf." CR>)
          (<VERB? RUB>
           <TELL "Der Stein ist kalt und mit Moos bewachsen." CR>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter der nächsten Bank hat Efeu über einer zerbrochenen Teetasse gewachsen." CR>)>>

; === LOKALE-GLOBALS-AKTIONSHANDLER ===

<ROUTINE SANITARIUM-BUILDING-F ()
    <COND (<VERB? EXAMINE>
           <COND (,CHAPEL-UNLOCKED
                  <TELL "Das Sanatorium ragt gegen den verdunkelten Himmel auf. Jetzt wo du tief darin warst -- gesehen hast, was in der Kapelle lauert -- fühlt sich das Gebäude anders an. Weniger verlassen. Wachsamer." CR>)
                 (T
                  <TELL "Die viktorianische Fassade des Sanatoriums bröckelt, ist aber noch immer imposant. Reihen zerbrochener Fenster starren herunter wie hohle Augenhöhlen. Was auch immer hier geschah, das Gebäude scheint es nicht vergessen zu wollen." CR>)>
           <RTRUE>)
          (<VERB? THROUGH>
           <COND (<EQUAL? ,HERE ,SANITARIUM-GATE> <DO-WALK ,P?NORTH>)
                 (<EQUAL? ,HERE ,SANITARIUM-ENTRANCE> <TELL "Du bist bereits drinnen. Das Operationstheater liegt nördlich durch die absackende Tür." CR>)
                 (T <TELL "Auf dieser Seite gibt es keinen Eingang. Die Kantine liegt zurück südlich." CR>)>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Hinter den Fenstern bewegt sich nichts. Dann, sehr schwach, irgendwo tief innen, schließt sich eine Tür." CR>)
          (<VERB? KNOCK>
           <TELL "Du klopfst auf den Stein. Etwas kratzt einmal hinter der nächsten Scheibe, viel zu hoch, um eine Antwort auf deine Hand zu sein." CR>)
          (<VERB? SMELL>
           <TELL "Selbst von hier aus atmet das Gebäude feuchten Putz und etwas wie alte Medizin aus." CR>)
          (<VERB? COUNT>
           <TELL "Du zählst die Fenster zweimal und bekommst jedes Mal eine andere Zahl." CR>)>>

<ROUTINE DEAD-OAK-TREE-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Die Eiche ist bis zur Krone tot. Wo ein Ast abbrach, ist das freigelegte Holz zur Farbe von Kreide getrocknet. Die Krähen lassen die kahlen Äste sich neigen. Keine ruft." CR>
           <RTRUE>)
          (<VERB? CLIMB CLIMB-FOO CLIMB-UP>
           <TELL "Die unteren Äste sind zu hoch, um sie zu erreichen, und du hast keinen Wunsch, auf einen toten Baum auf dem Gelände eines verlassenen Sanatoriums zu klettern." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Die Krähen in den oberen Ästen sind völlig still. Sie beobachten dich." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Wo die Rinde abgeblättert ist, ist das Holz glatt und kalt wie Knochen." CR>)
          (<VERB? KICK PUSH>
           <TELL "Ein trockener Riss läuft den Stamm hoch. Die Krähen verschieben sich auf ihren Ästen und setzen sich wieder, beobachtend." CR>)
          (<VERB? LOOK-UNDER SEARCH>
           <TELL "Zwischen den Wurzeln liegen ein paar schwarze Federn, vom Regen hingelegt. Eine ist an der Spitze weiß. Die Krähen darüber sind alle schwarz." CR>)
          (<VERB? SMELL>
           <TELL "Der Spalt im Stamm riecht nach nassen Blättern, obwohl seit Jahren kein Blatt mehr daran ist." CR>)
          (<VERB? KNOCK>
           <TELL "Dein Knöchel trifft hohles Holz. Irgendwo über deiner Hand faltet eine Krähe sehr langsam einen Flügel." CR>)>>

<ROUTINE IRON-GATES-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Die rostigen Eisentore stehen offen. Flocken alter schwarzer Farbe klammern sich an von Jahren des Wetters verbogene Stäbe." CR>)
          (<VERB? THROUGH>
           <DO-WALK ,P?NORTH>
           <RTRUE>)
          (<VERB? CLIMB-ON CLIMB-FOO CLIMB-UP>
           <TELL "Du setzt einen Stiefel auf den ersten Stab. Das ganze Tor erschauert. Es gibt eine Lücke, die breit genug ist, um hindurchzugehen." CR>)
          (<VERB? OPEN>
           <TELL "Die Tore stehen bereits offen." CR>)
          (<VERB? CLOSE>
           <TELL "Die Angeln widerstehen deinem Gewicht. Du lässt die Tore, wie du sie gefunden hast." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Das Tor schwingt ein paar Zentimeter und stoppt mit einem Stöhnen, das den ganzen Weg bis zu den dunklen Fenstern trägt." CR>)
          (<VERB? RUB>
           <TELL "Rost fällt auf deine Handfläche, orange und körnig." CR>)
          (<VERB? LISTEN>
           <TELL "Der Wind bewegt sich durch die Stäbe mit einer dünnen, pfeifenden Note, wie jemand, der durch die Zähne atmet." CR>)
          (<VERB? KICK KNOCK>
           <TELL "Die Stäbe klingen dumpf. In der toten Eiche wendet jede Krähe den Kopf zu dir hin, und keine fliegt." CR>)>>

<ROUTINE GRAND-STAIRCASE-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Die große Treppe klettert zu einem eingestürzten Absatz. Die sicheren Routen durch das Sanatorium liegen östlich, westlich, nördlich und hinunter." CR>)
          (<VERB? CLIMB-FOO CLIMB-UP>
           <TELL "Du kletterst so weit hoch, wie die Stufen halten. Darüber hängen nur der eingestürzte Absatz und seine gesplitterten Balken; es gibt keinen Weg nach oben." CR>)
          (<VERB? LOOK-UNDER LOOK-BEHIND>
           <TELL "Unter der Treppe ist das Dunkel voll mit gefallener Putz. Etwas Kleines hat dort genistet und ist längst weggegangen." CR>)
          (<VERB? LISTEN>
           <TELL "Auf dem zerbrochenen Absatz knarrt ein Brett, wie wenn sich Gewicht von einem Fuß auf den anderen verlagert. Dann nichts." CR>)
          (<VERB? RUB>
           <TELL "Das Geländer ist klebrig vor Feuchtigkeit, und deine Hand kommt grau zurück." CR>)
          (<VERB? KICK>
           <TELL "Eine Stufe gibt unter deinem Schuh nach, und Putz rieselt vom Absatz oben herunter. Besser nicht." CR>)>>

<ROUTINE WALLPAPER-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Das viktorianische Muster wiederholt sich alle paar Fuß: ein Hirte, drei Schafe, ein Baum. Wo immer das Muster abblättert, hat der Schimmel den Hirten zuerst gefressen." CR>)
          (<VERB? READ>
           <TELL "Keine Worte, nur dieselben drei Schafe immer wieder. In dem Streifen nächst der Tür hat jemand mit Bleistift ein viertes eingezeichnet." CR>)
          (<VERB? RUB>
           <TELL "Das Papier ist weich wie nasse Haut und gleitet unter deinen Fingern." CR>)
          (<VERB? SMELL>
           <TELL "Süßer, verfaulter Schimmel. Er kratzt hinten im Hals." CR>)
          (<VERB? MOVE LOOK-BEHIND>
           <TELL "Du hebst einen losen Papierstreifen hoch. Wasser perlt auf dem Putz darunter. Der Streifen legt sich wieder zurück, wenn du loslässt." CR>)>>

<ROUTINE COAL-DUST-F ()
    <COND (<VERB? EXAMINE RUB>
           <TELL "Feiner Kohlestaub bedeckt den Backstein und hinterlässt einen schwarzen Halbmond auf deiner Fingerkuppe." CR>)
          (<VERB? TAKE>
           <TELL "Der feuchte Staub ist als Brennstoff nutzlos; der Kohlebehälter könnte etwas Besseres enthalten." CR>)
          (<VERB? SMELL>
           <TELL "Feuchter Ruß. Er macht das Husten möchte." CR>)>>

; === UHRANGETRIEBENE ATMOSPHÄRISCHE ROUTINEN ===

;"CLOCKER stoppt ein mehrzügiges WAIT beim ersten gemeldeten Ereignis. Stille
   Neuplanung oder eine Änderung, die der Spieler nicht wahrnehmen kann, ist kein Ereignis."

<ROUTINE I-WHISPER ()
	<QUEUE I-WHISPER 8>
	<COND (<AND <NOT ,GAME-WON>
	            <EQUAL? ,HERE ,SANITARIUM-ENTRANCE ,PATIENT-WARD ,MORGUE ,CHAPEL>>
	       <TELL <PICK-ONE ,WHISPER-TABLE> CR> <RTRUE>)>
    <RFALSE>>

<ROUTINE I-FOOTSTEPS ()
	<QUEUE I-FOOTSTEPS 12>
	<COND (<AND <NOT ,GAME-WON>
	            <EQUAL? ,HERE ,SANITARIUM-ENTRANCE ,RECEPTION-ROOM ,OPERATING-THEATER>>
	       <TELL "Ferne Schritte hallen irgendwo über dir." CR> <RTRUE>)>
    <RFALSE>>

<ROUTINE I-FLICKERING ()
	<QUEUE I-FLICKERING 10>
	<COND (<AND <NOT ,GAME-WON>
	            ,LIT
	            <EQUAL? ,HERE ,BASEMENT-STAIRS ,BOILER-ROOM ,MORGUE>>
	       <TELL "Die Schatten scheinen wie von selbst zu flackern und sich zu bewegen." CR> <RTRUE>)>
    <RFALSE>>

<ROUTINE I-COLD-DRAFT ()
	<QUEUE I-COLD-DRAFT 15>
	<COND (<AND <NOT ,GAME-WON>
	            <EQUAL? ,HERE ,MORGUE ,CHAPEL ,PATIENT-WARD>>
	       <TELL "Ein kalter Luftzug lässt dich erschauern, obwohl keine Fenster offen sind." CR> <RTRUE>)>
    <RFALSE>>

<ROUTINE I-CREAKING ()
    <QUEUE I-CREAKING 9>
    <COND (<AND <NOT ,GAME-WON>
                <EQUAL? ,HERE ,OPERATING-THEATER ,PATIENT-WARD ,ELECTROSHOCK-THEATER>>
           <TELL "Das Gebäude setzt sich mit einem tiefen strukturellen Stöhnen, als würde es ausatmen." CR> <RTRUE>)>
    <RFALSE>>

<ROUTINE I-BOILER-HEAT ()
    <QUEUE I-BOILER-HEAT 1>
    <COND (<AND ,BOILER-LIT <L? ,BOILER-HEAT 3>>
           <SETG BOILER-HEAT <+ ,BOILER-HEAT 1>>
           <COND (<EQUAL? ,BOILER-HEAT 1>
                  <COND (<EQUAL? ,HERE ,BOILER-ROOM>
                         <TELL "Der Kessel gibt ein rollendes Husten ab. Eines nach dem anderen beginnen die Rohre zu ticken." CR> <RTRUE>)>)
                 (<EQUAL? ,BOILER-HEAT 2>
                  <COND (<EQUAL? ,HERE ,BASEMENT-CORRIDOR ,FLOODING-CHAMBER>
                         <TELL "Ein Zittern geht durch die Rohre. Rostflocken fallen, während Wärme ostwärts zieht." CR> <RTRUE>)>)
                 (<EQUAL? ,BOILER-HEAT 3>
                  <SETG CABINET-THAWED T>
                  <COND (<EQUAL? ,HERE ,HYDROTHERAPY-ROOM>
                         <TELL "Hinter der Wand klappert ein Rohr. Frost gleitet vom Medizinschrank in durchsichtigen Platten." CR> <RTRUE>)
                        (<EQUAL? ,HERE ,BOILER-ROOM ,BASEMENT-CORRIDOR ,FLOODING-CHAMBER>
                         <TELL "Weiter entlang der Rohre bricht Eis mit einem spröden Krachen los." CR> <RTRUE>)>)>)>
    <RFALSE>>

<GLOBAL BLACKWOOD-COLD-WARNINGS
    <LTABLE <TABLE 8 "Die Kälte hat sich durch deine Kleidung gearbeitet. Deine Finger beginnen zu versteifen.">
            <TABLE 16 "Deine Zähne klappern stark genug, um wehzutun. Viel länger hier zu bleiben wäre gefährlich.">>>

<ROUTINE I-COLD-EXPOSURE ()
    <QUEUE I-COLD-EXPOSURE 1>
    <HORROR-COLD-TURN
        <OR <EQUAL? ,HERE ,MORGUE>
            <AND <EQUAL? ,HERE ,FLOODING-CHAMBER ,HYDROTHERAPY-ROOM>
                 <NOT ,CABINET-THAWED>>>
        ,BLACKWOOD-COLD-WARNINGS 25
        "Das Zittern hört auf. Die Fliesen gegen deine Wange fühlen sich fast warm an; daran erkennst du, dass die Kälte gewonnen hat."
        <COND (<AND <EQUAL? ,HERE ,BOILER-ROOM> ,BOILER-LIT>
               "Die Wärme des Kessels vertreibt die Taubheit aus deinen Händen.")
              (<NOT <L? ,COLD-EXPOSURE 8>>
               "Aus der schlimmsten Kälte heraus kehrt das Gefühl langsam in deine Finger zurück.")>>>

<ROUTINE I-PATIENT-AUTONOMY ("AUX" (SPOKE <>))
    <QUEUE I-PATIENT-AUTONOMY 4>
    <COND (<AND <NOT ,GAME-WON>
                <G? ,PATIENT-STATE 0>
                <LOC ,PATIENT-189>>
           <COND (<AND <EQUAL? ,PATIENT-STATE 1>
                       <G? ,PATIENT-LORE 2>>
                  <SETG PATIENT-STATE 2>
                  <COND (<IN? ,PATIENT-189 ,HERE>
                         <TELL "Patient 189s Blick schärft sich. Etwas, das du anderswo aufgedeckt hast, hat es erreicht; Wiedererkennung flackert hinter dem grünen Licht." CR>
                         <SET SPOKE T>)>)>
           <COND (<AND <IN? ,PATIENT-189 ,CHAPEL>
                       <EQUAL? ,HERE ,OVERGROWN-GARDEN>>
                  <MOVE ,PATIENT-189 ,OVERGROWN-GARDEN>
                  <TELL "Bloße Füße flüstern über Stein hinter dir. Patient 189 ist dir in den Garten gefolgt." CR>
                  <SET SPOKE T>)
                 (<AND <IN? ,PATIENT-189 ,OVERGROWN-GARDEN>
                       <EQUAL? ,HERE ,CHAPEL>>
                  <MOVE ,PATIENT-189 ,CHAPEL>
                  <TELL "Patient 189 gleitet an dir vorbei und nimmt wieder seinen Platz vor dem Altar ein." CR>
                  <SET SPOKE T>)
                 (<AND <IN? ,PATIENT-189 ,OVERGROWN-GARDEN>
                       <NOT <EQUAL? ,HERE ,OVERGROWN-GARDEN ,CHAPEL>>>
                  <MOVE ,PATIENT-189 ,CHAPEL>)>)>
    .SPOKE>

; === PUNKTESTAND ===

"Ein Ding hat seinen WERT einmal: Es zu nehmen gibt Punkte, und so auch die Handlung,
die anstelle des Tragens steht (der geschnittene Riemen, die Nachricht von der Wand
gelesen). TAKE setzt TOUCHBIT, bevor es punktet, also ist das Bit kein Test, ob die Punkte
vergeben wurden; der WERT, der auf Null gesetzt wird, ist es."

<ROUTINE SCORE-OBJ (OBJ "AUX" TEMP)
     <COND (<G? <SET TEMP <GETP .OBJ ,P?VALUE>> 0>
            <SCORE-UPD .TEMP>
            <PUTP .OBJ ,P?VALUE 0>)>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punktestand: " N ,SCORE " von " N ,SCORE-MAX " Punkten, in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 20> 1>> "." CR>
    ,SCORE>

; === EINSTIEGSPUNKT ===

<ROUTINE GO ()
	<V-VERSION> <CRLF>
	<TELL "Drei Wochen lang hast du von diesen Toren geträumt und einer Stimme, die dich bat, dich zu erinnern." CR CR>
	<SETG COMPACT-ROOM-LISTS T>
	<SETG HERE ,SANITARIUM-GATE>
	<SETG VERBOSE T>
	;"Ermittlung belohnt das Sammeln von Akten; Zorks zufälliges Handlimit ist hier kein Rätsel."
	<SETG FUMBLE-PROB 0>
	<THIS-IS-IT ,BRASS-PLAQUE>
	<SETG LIT T>
	<SETG WINNER ,ADVENTURER>
	<SETG PLAYER ,WINNER>
	<VOC-EXACT-FIRST "SIT" "SITDOWN">
	<VOC-EXACT-FIRST "HELLO" "GREET">
	<VOC-EXACT "SCALPELS" "INSTRUMENTS">
	<MOVE ,WINNER ,HERE>
	<ENABLE <QUEUE I-WHISPER 8>>
	<ENABLE <QUEUE I-FOOTSTEPS 12>>
	<ENABLE <QUEUE I-FLICKERING 10>>
	<ENABLE <QUEUE I-COLD-DRAFT 15>>
	<ENABLE <QUEUE I-CREAKING 9>>
	<ENABLE <QUEUE I-BOILER-HEAT 1>>
	<ENABLE <QUEUE I-COLD-EXPOSURE 1>>
	<ENABLE <QUEUE I-PATIENT-AUTONOMY 4>>
      <TELL D ,HERE CR>
      <V-LOOK>
      <MAIN-LOOP>
	<AGAIN>>

<ROUTINE BOOK-HOLLOW-F ()
    <COND (<VERB? EXAMINE>
           <COND (<IN? ,SAFE-KEY ,HOLLOW-BOOK> <TELL "Die Schnittkanten schmiegen sich an die Zähne des Schlüssels. Ein kleiner Halbmond neben dem runden Ende lässt Platz für eine Fingerkuppe." CR>) (T <TELL "Der Fleck hat drei kleine Stufen entlang einer Kante. Du könntest die Zähne des fehlenden Schlüssels aus dieser Markierung ableiten." CR>)>)>>

<ROUTINE CROSS-LINING-F ()
    <COND (<VERB? EXAMINE>
           <COND (<IN? ,ANCIENT-RELIC ,WOODEN-BOX> <TELL "Ein Saum grünen Samts kräuselt sich über die Spitzen des Kreuzes. Es hat genau in dieser Position lange gelegen." CR>) (T <TELL "Tief in der Vertiefung ist der Samt noch grün. Ringsherum ist das freiliegende Tuch zu Grau verblasst." CR>)>)>>

<ROUTINE DETAIL-MEMO-F ()
    <COND (<VERB? READ> <TELL "Alle Mitarbeiter werden erinnert -- Proband 189 darf unter keinen Umständen entlassen werden. Kapelle ist GESPERRT." CR>)>>

<ROUTINE DETAIL-NAMEPLATE-F ()
    <COND (<VERB? READ> <TELL "Dr. Heinrich Mordecai - Direktor 1935-1952." CR>)>>

<ROUTINE KEY-TAG-F ()
    <COND (<VERB? READ> <TELL "S-001." CR>)
          (<VERB? RUB> <TELL "Dein Daumen hängt an zwei erhabenen Nullen und dem geraden Rücken der Eins." CR>)>>

<ROUTINE DETAIL-CARVED-SYMBOLS-F ()
    <COND (<VERB? READ> <TELL "Jede Reihe beginnt mit demselben Haken. Du kannst die Reihen verfolgen, obwohl du sie nicht in Worte fassen kannst." CR>)
          (<VERB? RUB> <TELL "Deine Fingerkuppe hängt im ersten tiefen Schnitt und gleitet über die abgenutzten Enden." CR>)>>

<ROUTINE CROSS-ETCHING-F ()
    <COND (<VERB? READ> <TELL "Beginnend am Fuß des Kreuzes kannst du eine einzelne gravierte Linie den ganzen Weg bis zu ihrem Anfang verfolgen." CR>)
          (<VERB? RUB> <TELL "Die Linie fühlt sich wie eine feine Rille an, selbst dort, wo das Silber sie erhaben erscheinen lässt." CR>)>>

<ROUTINE DETAIL-BRASS-DOME-F ()
    <COND (<VERB? RING> <PERFORM ,V?RING ,BELL>)>>

<ROUTINE CORRIDOR-STEPS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-UP> <DO-WALK ,P?UP>)>>

<ROUTINE THEATER-STEPS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-UP> <DO-WALK ,P?EAST>)>>

<ROUTINE DECK-STEPS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-DOWN> <DO-WALK ,P?WEST>)>>

<ROUTINE GRAVEL-PATH-F ()
    <COND
          (<VERB? LISTEN>
           <TELL "Der Kies knirscht unter deinen Schuhen. Wenn du anhältst, schließt sich die Stille sofort wieder." CR>)
          (<VERB? SEARCH LOOK-UNDER>
           <TELL "Nur Steine und Unkraut. Keine Spuren außer deinen und den alten Furchen." CR>)>>

<ROUTINE BROKEN-GLASS-F ()
    <COND
          (<VERB? RUB TAKE>
           <TELL "Du nimmst eine Scherbe, überlegst es dir anders und lässt sie fallen. Die Kanten sind noch scharf." CR>)
          (<VERB? KICK>
           <TELL "Das Glas scheppert unter den Betten davon mit einem Klang wie kleine Zähne." CR>)>>

<ROUTINE STONE-STEPS-F ()
    <COND
          (<VERB? RUB>
           <TELL "Der Stein ist glitschig und kalt vor Nässe." CR>)
          (<VERB? LISTEN>
           <TELL "Von unten kommt das langsame Tropfen von Wasser und einmal ein sanftes Plätschern." CR>)>>

<ROUTINE BASEMENT-SMOKE-F ()
    <COND
          (<VERB? SMELL>
           <TELL "Alter Kohlerauch, abgestanden und säuerlich, driftet von Osten." CR>)>>

<ROUTINE PIPE-DRIP-F ()
    <COND
          (<VERB? LISTEN>
           <TELL "Tropf... tropf... Jeder Tropfen landet in tieferem Wasser irgendwo nördlich." CR>)
          (<VERB? RUB DRINK>
           <TELL "Das Wasser ist eiskalt und schmeckt nach Rost." CR>)>>

<ROUTINE RUBBER-HOSES-F ()
    <COND
          (<VERB? MOVE>
           <TELL "Der Schlauch dehnt sich und knarrt, springt dann zurück. Nichts kommt heraus." CR>)
          (<VERB? RUB>
           <TELL "Das Gummi ist steif und reißt unter deinem Daumen." CR>)
          (<VERB? SMELL>
           <TELL "Verwittertes Gummi und stehendes Wasser." CR>)>>

<ROUTINE SCORCHED-CONCRETE-F ()
    <COND
          (<VERB? RUB>
           <TELL "Ruß kommt an deinen Fingern ab, fettig und schwarz." CR>)
          (<VERB? SMELL>
           <TELL "Verbrannter Staub und etwas wie angesengtes Haar." CR>)>>

<ROUTINE OBSERVATION-DESK-F ()
    <COND
          (<VERB? RUB>
           <TELL "Die Kante ist glatt gescheuert von den Unterarmen eines Beobachters." CR>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter dem Schreibtisch ein Bleistiftstummel und eine zerknüllte Zigarettenschachtel." CR>)>>

<ROUTINE STAFF-BEDS-F ()
    <COND
          (<VERB? RUB>
           <TELL "Die Federn sind kalt und geben ein wenig nach, halten noch die Form von jemandem Müden." CR>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter den Betten ist nur Staub und eine einzige verlorene Haarnadel." CR>)
          (<VERB? CLIMB-ON>
           <TELL "Du setzt dich auf die Kante des nächsten Bettes. Die Federn beschweren sich laut, und irgendwo den Flur entlang antwortet etwas mit einem eigenen Knarren. Du stehst auf." CR>)>>

<ROUTINE DEAD-LAMP-F ()
    <COND
          (<VERB? PUSH MOVE>
           <TELL "Die Lampe schwingt auf ihrem Arm. Ihr Schatten schwenkt über den Tisch und schwingt zurück." CR>)>>

<ROUTINE BRASS-KEY-F ()
    <COND
          (<VERB? RUB>
           <TELL "Wie lange du ihn auch hältst, der Schlüssel bleibt kalt." CR>)>>

<ROUTINE OPERATING-TABLE-F ()
    <COND
          (<VERB? RUB>
           <TELL "Das Metall ist kalt und vernarbt. Deine Finger finden die Rillen und halten inne." CR>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter dem Tisch ist ein Bodenabfluss, braun verkrustet." CR>)
          (<VERB? SMELL>
           <TELL "Rost und Karbol, und darunter etwas Älteres." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Der Tisch ist am Boden festgeschraubt." CR>)>>

<ROUTINE BED-FRAMES-F ()
    <COND
          (<VERB? LOOK-UNDER>
           <TELL "Unter dem nächsten Bett liegt eine ganze Scheibe aus Drahtgitterglas, wo sie gefallen ist." CR>)
          (<VERB? RUB>
           <TELL "Die Federn sind kalt und geben ein wenig nach unter deiner Hand." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Das Gestell quietscht über den Boden. Der Klang läuft die Länge der Station entlang und kommt zurück." CR>)>>

; === KULISSEN AUS DEN RAUMBESCHREIBUNGEN ===

<ROUTINE HALL-DUST-F ()
    <COND (<VERB? EXAMINE SEARCH>
           <TELL "Herabgefallener Putz bedeckt den Boden wie Mehl. Die einzigen Fußabdrücke darin sind deine, die von den Toren hereinkommen." CR>)
          (<VERB? RUB>
           <TELL "Er ist fein und kalt und klebt an deinen Fingerkuppen wie Kreide." CR>)
          (<VERB? KICK>
           <TELL "Eine weiße Wolke pufft auf und setzt sich langsam. Als sie sich klärt, sind deine Fußabdrücke verschwommen, als hätte jemand nach dir hineingetreten." CR>)>>

<ROUTINE RECEPTION-FIREPLACE-F ()
    <COND (<VERB? EXAMINE LOOK-INSIDE>
           <TELL "Ein kleiner eiserner Kamin, schwarz von altem Ruß. Ein Vogelnest sitzt auf dem Rost über kalter Asche." CR>)
          (<VERB? LISTEN>
           <TELL "Wind stöhnt schwach den Schornstein herunter, steigt und fällt wie langsames Atmen." CR>)
          (<VERB? RUB>
           <TELL "Das Eisen ist kalt und körnig vor Ruß." CR>)
          (<VERB? BOARD CLIMB-ON CLIMB-FOO CLIMB-UP THROUGH>
           <TELL "Du hockst am Rost und schaust hoch. Der Rauchfang verengt sich zu einem Schlitz nicht breiter als deine Hand, pelzig von Ruß, und der Wind atmet ihn dir ins Gesicht herunter." CR>)>>

<ROUTINE THEATER-EXIT-F ()
    <COND (<VERB? THROUGH> <DO-WALK ,P?SOUTH> <RTRUE>)
          (<VERB? EXAMINE>
           <TELL "Die Tür zur Eingangshalle ist auf ihren Angeln abgesunken und halb offen eingeklemmt. Kratzer auf dem Boden zeigen, wie weit sie einst schwang." CR>)
          (<VERB? OPEN>
           <TELL "Sie ist halb offen eingeklemmt, breit genug, um südlich hindurchzugehen." CR>)
          (<VERB? CLOSE PUSH MOVE>
           <TELL "Die Tür ist fest gegen den Boden verkeilt. Sie lässt sich nicht bewegen." CR>)
          (<VERB? KNOCK>
           <TELL "Dein Klopfen rollt durch die leeren Ränge und stirbt weg." CR>)>>

<ROUTINE WARD-CURTAINS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Graues Tuch hängt in Streifen von Schienen zwischen den Betten. Einst gaben sie jedem Patienten ein wenig Privatsphäre. Jetzt bewegen sie sich nur, wenn du vorbeigehst." CR>)
          (<VERB? MOVE LOOK-BEHIND SEARCH OPEN>
           <TELL "Du ziehst einen Vorhang beiseite. Dahinter ist nur ein weiteres leeres Bettgestell und der nächste Vorhang, der ein wenig schwingt." CR>)
          (<VERB? RUB SMELL>
           <TELL "Das Tuch ist feucht und riecht nach Schimmel. Es reißt bei einer Berührung." CR>)>>

<ROUTINE HYDRO-TILES-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Weiße Fliesen bedecken die Wände bis Schulterhöhe. Rost läuft sie in langen braunen Streifen von jedem Hahn und Bolzen herunter." CR>)
          (<VERB? RUB KNOCK>
           <TELL "Die Fliesen sind kalt und glitschig. Eine klingt hohl; der Putz dahinter ist längst verrottet." CR>)>>

<ROUTINE OFFICE-RUG-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein guter Teppich, rot und blau, auf dem Weg zwischen Tür und Schreibtisch bis auf die Fäden abgetreten." CR>)
          (<VERB? LOOK-UNDER MOVE RAISE>
           <TELL "Du hebst eine Ecke. Darunter ist nur sauberer, trockener Dielenboden. Jemand hat selbst diese Stelle saubergehalten." CR>)
          (<VERB? RUB>
           <TELL "Die Wolle ist trocken und weich, das einzige Trockene, das du in diesem Gebäude berührt hast." CR>)>>

<ROUTINE CAFETERIA-FURNITURE-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Holzstühle stehen umgekehrt auf den langen Tischen, Beine in der Luft, und warten darauf, dass ein Boden gewischt wird." CR>)
          (<VERB? TAKE MOVE PUSH>
           <TELL "Du stellst einen Stuhl herunter. Danach ist es so still, dass du ihn genau so wieder hinstellst, wie er war." CR>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter den Tischen ist nur Staub und eine einzelne Glasmurmel, die du liegenlässt." CR>)>>

<ROUTINE GARDEN-PATH-F ()
    <COND (<VERB? EXAMINE FOLLOW>
           <TELL "Flache Steine, größtenteils von Unkraut verschluckt, verlaufen in einer krummen Linie auf die Kapelle nördlich zu. Das Unkraut entlang ist niedergetreten, als würde jemand oft hier laufen." CR>)
          (<VERB? SEARCH LOOK-UNDER>
           <TELL "Zwischen den Steinen findest du nur Unkraut und nasse Erde, und einen Abdruck eines nackten Fußes, schmal und lang." CR>)>>

<ROUTINE CHAPEL-EXTERIOR-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Eine kleine Kapelle aus grauem Stein, mit einem Schieferdach und einem schmalen Fenster. Das Fenster leuchtet schwach grün von innen.">
           <COND (,CHAPEL-UNLOCKED <TELL " Ihre Tür steht offen." CR>)
                 (T <TELL " Ihre Eichentür ist verschlossen." CR>)>)
          (<VERB? LISTEN>
           <TELL "Aus der Kapelle kommt gar nichts. Selbst der Wind scheint um sie herumzugehen." CR>)
          (<VERB? THROUGH>
           <DO-WALK ,P?NORTH>)>>

;"Ermittlungs- und Zeugenaktionen."
<GLOBAL BLACKWOOD-TRANSFER-READ <>>
<GLOBAL BLACKWOOD-ASH-IDENTIFIED <>>
<GLOBAL BLACKWOOD-RETURN-KNOWN <>>
<GLOBAL BLACKWOOD-ORDER-READ <>>
<GLOBAL BLACKWOOD-RETURN-SET <>>
<GLOBAL BLACKWOOD-MONITOR-SET <>>
<GLOBAL BLACKWOOD-REEL-HEARD <>>
<GLOBAL BLACKWOOD-VALE-IDENTIFIED <>>
<GLOBAL BLACKWOOD-STATEMENT-SHOWN <>>

<ROUTINE BLACKWOOD-TRANSFER-F ()
	<COND (<VERB? READ EXAMINE>
		<SETG BLACKWOOD-TRANSFER-READ T>
		<TELL "Verlegungsschein, 1. November 1952. Patient 189 beantragte Entlassung. Die Anfrage ging zur Aufnahme für eine zweite Unterschrift. Unter »Aufnahmereferenz« hat jemand ein schwarzes Dreieck eingetuscht, dann die Nummer daneben übertuscht." CR>)>>

<ROUTINE BLACKWOOD-ROUTING-F ()
	<COND (<VERB? READ EXAMINE>
		<TELL "Das Brett gibt die Reihenfolge an, in der Mitarbeiter ablegen: Aufnahmereferenz im Hauptbuch, Stationsquittung im Index. Jedes Papier, das der Direktor anzweifelte, ging ins Lesezimmer. Jemand hat »eine Kopie aufbewahren« unterstrichen." CR>)>>

<ROUTINE BLACKWOOD-ADMISSION-F ()
	<COND (<VERB? READ EXAMINE>
		<COND (,BLACKWOOD-TRANSFER-READ
			<SETG BLACKWOOD-ASH-IDENTIFIED T>
			<TELL "Das schwarze Dreieck auf dem Verlegungsschein stimmt mit dem Randeintrag vom 1. November überein. Patient 189 wurde nach dem Entlassungsantrag als ASH eingetragen. In kleinerer Schrift: »Stationsquittung unter Alias. Die Quittung aus der Akte heraushalten.«" CR>)
		      (T <TELL "Das Hauptbuch listet Hunderte von Daten. Einige Einträge haben Dreiecke statt Namen daneben. Du brauchst eine Verlegungsreferenz, um zu wissen, welchem du folgen sollst." CR>)>)>>

<ROUTINE BLACKWOOD-INDEX-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Der Index läuft von ACRE bis YEW. Die Karten bedecken dasselbe Jahr immer wieder. Das Verteilungsbrett im Annex könnte erklären, wonach zu suchen ist." CR>)
	      (<VERB? SEARCH LOOK-INSIDE OPEN>
		<COND (<NOT ,BLACKWOOD-ASH-IDENTIFIED>
			<TELL "Du versuchst Patientennummern und Daten. Keines ist eine Überschrift. Eine Stationsquittung wäre unter dem Alias in " THE ,BLACKWOOD-ADMISSION-LEDGER ,PERIOD " eingetragen worden.">)
		      (<FSET? ,BLACKWOOD-WARD-RECEIPT ,INVISIBLE>
			<FCLEAR ,BLACKWOOD-WARD-RECEIPT ,INVISIBLE>
			<THIS-IS-IT ,BLACKWOOD-WARD-RECEIPT>
			<TELL "Unter ASH ist der Teiler leer bis auf eine Stationsquittung, die in seinen Boden gefaltet ist. Du löst das Papier, damit du es erreichen kannst." CR>)
		      (T <TELL "Der ASH-Teiler ist jetzt leer. Es gab nur eine Quittung." CR>)>)>>

<ROUTINE BLACKWOOD-RECEIPT-F ()
	<COND (<VERB? READ EXAMINE>
		<SETG BLACKWOOD-RETURN-KNOWN T>
		<TELL "ASH wurde mit dem Zeugenrückführer auf WARTEN in die Kapelle geschickt. Vale hat eine Anweisung auf die Rückseite geritzt: »Schalterzimmer hinter Hydrotherapie. Den Rückführerselektor eine Raste vor WARTEN zurückdrehen, dann die Serviceöffnung aufmachen. Die Rückführleitung entlanggehen.« Das Siegel auf der Quittung nennt Mordecai als die Person, die den Patienten empfangen hat." CR>)>>

<ROUTINE BLACKWOOD-BLOTTER-F ()
	<COND (<VERB? EXAMINE SEARCH LOOK-UNDER MOVE>
		<COND (<FSET? ,BLACKWOOD-CARBON-ORDER ,INVISIBLE>
			<FCLEAR ,BLACKWOOD-CARBON-ORDER ,INVISIBLE>
			<THIS-IS-IT ,BLACKWOOD-CARBON-ORDER>
			<TELL "Der Saum hebt sich. Ein Blatt Kohlepapier wurde unter das Löschpapier gesteckt. Es ist eine Kopie einer Anordnung." CR>)
		      (T <TELL "Du hebst den Saum wieder. Es ist Platz für ein einziges Blatt." CR>)>)>>

<ROUTINE BLACKWOOD-ORDER-F ()
	<COND (<VERB? READ EXAMINE>
		<SETG BLACKWOOD-ORDER-READ T>
		<TELL "Mordecais Anordnung nennt die Verlegung freiwillig. Eine zweite Hand hat die Kohle korrigiert: »Ich habe die Ablehnung gehört. Der Patient bat zweimal zu gehen. Ich habe eine separate Aussage aufbewahrt.« Unterzeichnet A. Vale, Nachtdienst. Das Datum stimmt mit der Verlegung überein." CR>)>>

<ROUTINE BLACKWOOD-SERVICE-TAG-F ()
	<COND (<VERB? READ EXAMINE>
		<TELL "Das Schild teilt Wäschereimitarbeitern mit, das nördliche Schalterzimmer zu meiden. Die Serviceöffnung dort ist mit dem Rückführselektor verbunden. Nur die Stationsquittung des Flügels teilt Mitarbeitern mit, welche Einstellung sie freigibt." CR>)>>

<ROUTINE BLACKWOOD-SWITCHROOM-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Dies ist das Service-Schalterzimmer. Der Rückführselektor klickt leicht, wenn die Rohre erschaudern.">
		<COND (<FSET? ,BLACKWOOD-SERVICE-HATCH ,OPENBIT> <TELL " Die offene Serviceöffnung führt östlich in die Kabelgalerie.">)
		      (T <TELL " Eine Serviceöffnung ist in der östlichen Wand geschlossen.">)>
		<TELL " Der Wäschelandeplatz liegt zurück südlich." CR>)>>

<ROUTINE BLACKWOOD-SELECTOR-F ()
	<COND (<VERB? EXAMINE>
		<COND (,BLACKWOOD-RETURN-SET <TELL "Der Selektor steht auf RÜCKFÜHREN. Du kannst " THE ,BLACKWOOD-SERVICE-HATCH " öffnen.">)
		      (T <TELL "Der Zeiger steht auf WARTEN. Die Positionen rundherum sind blank abgenutzt. Die Stationsquittung würde dir sagen, wohin du ihn drehen sollst." CR>)>)
	      (<VERB? TURN TURN-BARE MOVE PUSH>
		<COND (,BLACKWOOD-RETURN-SET <TELL "Der Selektor steht bereits auf RÜCKFÜHREN." CR>)
		      (<NOT ,BLACKWOOD-RETURN-KNOWN>
			<TELL "Er könnte von WARTEN in beide Richtungen gehen. Du hörst auf, bevor du ihn bewegst. Auf " THE ,BLACKWOOD-WARD-RECEIPT " sollte ein Eintrag über die Einstellung sein.">)
		      (T
			<SETG BLACKWOOD-RETURN-SET T>
			<TELL "Du drehst ihn eine Raste vor WARTEN zurück, wie Vale geschrieben hat. Der Zeiger rastet über dem Geist des Wortes RÜCKFÜHREN ein. Die Verriegelung in der Serviceöffnung hebt sich." CR>)>)>>

<ROUTINE BLACKWOOD-HATCH-F ()
	<COND (<VERB? EXAMINE>
		<COND (<EQUAL? ,HERE ,CABLE-GALLERY> <TELL "Die Öffnung liegt flach in einer Aussparung. Das Service-Schalterzimmer liegt westlich." CR>)
		      (<FSET? ,BLACKWOOD-SERVICE-HATCH ,OPENBIT> <TELL "Die Öffnung liegt flach in einer Aussparung. Die Kabelgalerie liegt östlich." CR>)
		      (,BLACKWOOD-RETURN-SET <TELL "Die Verriegelung ist oben. Die Öffnung lässt sich jetzt öffnen." CR>)
		      (T <TELL "Eine Verbindung vom Rückführselektor hält die Öffnung geschlossen." CR>)>)
	      (<VERB? OPEN MOVE PUSH>
		<COND (<FSET? ,BLACKWOOD-SERVICE-HATCH ,OPENBIT> <TELL CTHE ,BLACKWOOD-SERVICE-HATCH " ist bereits offen" ,PERIOD>)
		      (<NOT ,BLACKWOOD-RETURN-SET> <TELL "Die Öffnung lässt sich nicht bewegen. Stelle zuerst den Rückführselektor ein." CR>)
		      (T
			<FSET ,BLACKWOOD-SERVICE-HATCH ,OPENBIT>
			<TELL "Du faltest die Öffnung in ihre Aussparung. Die Kabelgalerie ist östlich offen." CR>)>)
	      (<VERB? CLOSE>
		<COND (<FSET? ,BLACKWOOD-SERVICE-HATCH ,OPENBIT> <TELL "Ein Anschlag hält die gefaltete Öffnung in ihrer Aussparung." CR>)
		      (T <TELL "Die Öffnung ist bereits geschlossen." CR>)>)>>

<ROUTINE BLACKWOOD-JUNCTION-F ()
	<COND (<VERB? READ EXAMINE>
		<TELL "Eine Warnung auf dem Verbindungsetikett besagt: »Rückführleitung speist standardmäßig die Kapelle. Für Zeugenwiedergabe den Monitorhebel ziehen und die Spule im Abhörraum drehen.« Jemand hat das Wort »Kapelle« mit einem Daumennagel fast weggewetzt." CR>)>>

<ROUTINE BLACKWOOD-MONITOR-F ()
	<COND (<VERB? EXAMINE>
		<COND (,BLACKWOOD-MONITOR-SET <TELL "Der Hebel zeigt auf ABHÖRRAUM." CR>)
		      (T <TELL "Der Hebel zeigt auf KAPELLE. Er hat einen Zuggriff. Das Verbindungsetikett gibt das Wiedergabeverfahren an." CR>)>)
	      (<VERB? MOVE PUSH TURN TURN-BARE>
		<COND (,BLACKWOOD-MONITOR-SET <TELL "Die Rückführleitung speist bereits den Abhörraum." CR>)
		      (T
			<SETG BLACKWOOD-MONITOR-SET T>
			<TELL "Der Hebel rastet in seinen Fang. Ein schwaches Klicken kommt aus dem Abhörraum nördlich." CR>)>)>>

<ROUTINE BLACKWOOD-REEL-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Die Zeugenspule ist eingefädelt. Es gibt eine Kurbel, um sie von Hand zu drehen." CR>)
	      (<VERB? LISTEN TURN TURN-BARE MOVE>
		<COND (<NOT ,BLACKWOOD-MONITOR-SET>
			<TELL "Du hörst die Kapellenrückführleitung, ein tiefes und gleichmäßiges Summen. Der Monitorhebel in der Kabelgalerie muss für die Wiedergabe eingestellt werden." CR>)
		      (T
			<SETG BLACKWOOD-REEL-HEARD T>
			<TELL "Eine Frauenstimme: »A. Vale, Nachtdienst. Ich habe euch gebeten, auf zwei Schrittfolgen zu lauschen. Eine Folge bedeutete, es war nur er. Ihr habt zwei in jener Nacht gehört. Ich war die zweite.« Eine Pause. »Wenn er diese Spule nimmt, sucht meine Zeugenaussage unter ZWEI FOLGEN im Register des Nachtpersonals.«" CR>)>)>>

<ROUTINE BLACKWOOD-ROSTER-F ()
	<COND (<VERB? READ EXAMINE>
		<SETG BLACKWOOD-VALE-IDENTIFIED T>
		<TELL "Ada Vale hatte am 1. November Nachtdienst. Auf dem Dienstplan der folgenden Nacht ist ihr Name durchgestrichen. Kein anderes Mitglied des Personals ist als Zeuge einer Kapellenverlegung aufgeführt." CR>)>>

<ROUTINE BLACKWOOD-DUTY-F ()
	<COND (<VERB? READ EXAMINE>
		<TELL "Vale schrieb: »Falls ich aus dem Dienstplan verschwinde, habe ich die Aussage dennoch unterzeichnet. Vergleiche meine Korrektur auf der Kohleordnung mit der Stimme auf der Spule. Das Register im nächsten Raum hat eine Zeile für jeden Satz. Ich habe die Sätze hier nicht aufgeschrieben.«" CR>)>>

<ROUTINE BLACKWOOD-TESTIMONY-ROOM-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Du bist im Aussagezimmer. Das Zeugenregister liegt offen, seine äußeren Seiten von der Feuchtigkeit gewellt.">
		<COND (<FSET? ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT> <TELL " Ein offener Laden führt westlich in den Garten.">)
		      (T <TELL " Ein verriegelter Laden verschließt den Garten westlich.">)>
		<TELL " Das Nachtbüro liegt südlich." CR>)>>

;"Der Garten ist im ursprünglichen Kellergewölbe vor dem Ladenobjekt deklariert."
<ROUTINE BLACKWOOD-GARDEN-PASSAGE ()
	<COND (<FSET? ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT> ,TESTIMONY-ROOM)
	      (T
		<TELL "Der Laden auf der östlichen Seite des Gartens öffnet sich nur von innen." CR>
		<RFALSE>)>>

<ROUTINE BLACKWOOD-REGISTER-F ()
	<COND (<VERB? READ EXAMINE>
		<TELL "Jede Zeile ist unter dem Satz eines Zeugen abgelegt. Die Einträge listen Namen und Daten, aber keine Patientennummern. Vales Nachtbuch erklärt, wie die richtige Aussage zu identifizieren ist." CR>)
	      (<VERB? SEARCH LOOK-INSIDE OPEN>
		<COND (<NOT ,BLACKWOOD-REEL-HEARD>
			<TELL "Keiner der Sätze bedeutet dir noch etwas. Eine Zeugenaufnahme könnte dir sagen, wonach du suchen sollst." CR>)
		      (<NOT ,BLACKWOOD-VALE-IDENTIFIED>
			<TELL "Es gibt zwei ZWEI-FOLGEN-Einträge. Der Schichtplan im Nachtbüro würde erkennen, welche Vale Dienst hatte." CR>)
		      (<NOT ,BLACKWOOD-ORDER-READ>
			<TELL "Du findest Vales Namen, aber das Register listet mehrere Kapellenbesuche. Die Kohleordnung im Lesezimmer würde dir das Datum desjenigen geben, das sie anfocht." CR>)
		      (<FSET? ,BLACKWOOD-WITNESS-STATEMENT ,INVISIBLE>
			<FCLEAR ,BLACKWOOD-WITNESS-STATEMENT ,INVISIBLE>
			<THIS-IS-IT ,BLACKWOOD-WITNESS-STATEMENT>
			<TELL "Du findest ZWEI FOLGEN, Ada Vale, 1. November. Der Schlitz sieht leer aus, bis du ganz nach hinten greifst. Du ziehst eine gefaltete Zeugenaussage heraus." CR>)
		      (T <TELL "Der Schlitz für Vales Aussage ist jetzt leer." CR>)>)>>

<ROUTINE BLACKWOOD-STATEMENT-F ()
	<COND (<VERB? READ EXAMINE>
		<TELL "Vale schrieb die Worte des Patienten auf: »Ich sagte, ich wolle nach Hause. Ich hörte, wie du zurückkamst für mich.« Darunter, in Vales Handschrift: »Falls der Patient je herauskommt, soll er seinen eigenen Namen unterzeichnen. Soll er das hier zuerst sehen.« Ihre Unterschrift ist noch lesbar." CR>)>>

<ROUTINE BLACKWOOD-SHOW-STATEMENT ()
	<COND (<NOT <EQUAL? ,HERE ,CHAPEL>>
		<TELL "Patient 189 schaut an der Aussage vorbei in Richtung Kapelle. Versuche, sie am Altar zu zeigen, wo Vale den Patienten sah." CR>)
	      (,BLACKWOOD-STATEMENT-SHOWN
		<TELL "Patient 189 hält einen Finger unter den Worten »nach Hause gehen«." CR>)
	      (T
		<SETG BLACKWOOD-STATEMENT-SHOWN T>
		<TELL "Du zeigst Patient 189 die Zeugenaussage. Sein Finger schwebt über der Zeile »Ich hörte, wie du zurückkamst für mich.« Zum ersten Mal sieht es dich direkt an. »Zwei Folgen«, sagt es. Dann faltet es das Papier zurück in deine Hand." CR>)>>

<ROUTINE BLACKWOOD-SHUTTER-F ()
	<COND (<VERB? EXAMINE>
		<COND (<EQUAL? ,HERE ,OVERGROWN-GARDEN>
			<COND (<FSET? ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT> <TELL "Der offene Laden führt östlich ins Aussagezimmer." CR>)
			      (T <TELL "Der Laden hat auf der Gartenseite keinen Riegel." CR>)>)
		      (<FSET? ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT> <TELL "Der Laden ist in den Garten westlich aufgeklappt." CR>)
		      (T <TELL "Die untere Kante ist niedrig genug, um hindurchzusteigen, sobald du den Riegel von dieser Seite hebst." CR>)>)
	      (<VERB? OPEN MOVE PUSH>
		<COND (<FSET? ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT> <TELL "Der Gartenladen ist bereits offen." CR>)
		      (<EQUAL? ,HERE ,OVERGROWN-GARDEN> <TELL "Der Laden öffnet sich nur von innen." CR>)
		      (T
			<FSET ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT>
			<TELL "Du hebst den Riegel und klappst den Laden auf. Du kannst westlich in den Garten treten." CR>)>)
	      (<VERB? CLOSE>
		<COND (<FSET? ,BLACKWOOD-GARDEN-SHUTTER ,OPENBIT> <TELL "Den schiefen Rahmen zu verriegeln wäre schwierig. Du lässt ihn aufgeklappt." CR>)
		      (T <TELL "Der Laden ist bereits geschlossen." CR>)>)>>

<ROUTINE BLACKWOOD-INVESTIGATION-HINT ()
	<COND (<NOT ,BLACKWOOD-TRANSFER-READ>
		<SHOW-HINT 13 "Die Verlegung hat eine Spur außerhalb der Patientenakte."
			"Der Aktenannex liegt nördlich der Aufnahme."
			"Beginne mit dem Verlegungsschein." "LIES VERLEGUNGSSCHEIN">)
	      (<NOT ,BLACKWOOD-ASH-IDENTIFIED>
		<SHOW-HINT 7 "Der Schein trägt ein Zeichen, das für einen Namen stand."
			"Verfolge den Verlegungseintrag zur Aufnahme im Annex."
			"Lies das Hauptbuch mit dem Datum des Scheins im Sinn." "LIES AUFNAHMEBUCH">)
	      (<NOT ,BLACKWOOD-RETURN-KNOWN>
		<SHOW-HINT 8 "Die Station hielt eine Quittung unter einem Alias."
			"Schau im Indexraum östlich der Aufnahme nach."
			"Durchsuche die Karten, dann lies die Quittung." "DURCHSUCHE KARTEIKARTEN; LIES STATIONSQUITTUNG">)
	      (<NOT ,BLACKWOOD-REEL-HEARD>
		<SHOW-HINT 9 "Die Quittung sagt dir, wie der Zeugenrückführer zu verfolgen ist."
			"Geh östlich von der Hydrotherapie und nördlich ins Service-Schalterzimmer."
			"Stelle die Rückführleitung ein, öffne die Öffnung und leite die Wiedergabe zum Abhörraum."
			"DREHE RÜCKFÜHRSELEKTOR; ÖFFNE SERVICEÖFFNUNG; OST; ZIEHE MONITORHEBEL; NORD; DREHE ZEUGENSPULE">)
	      (<NOT ,BLACKWOOD-ORDER-READ>
		<SHOW-HINT 10 "Vale sagte, die Aufnahme mit einer angefochtenen Anordnung zu vergleichen."
			"Geh ins Lesezimmer nördlich des Operationstheaters."
			"Hebe das Löschpapier und lies die Kohle darunter." "DURCHSUCHE LÖSCHPAPIER; LIES KOHLEORDNUNG">)
	      (<NOT ,BLACKWOOD-VALE-IDENTIFIED>
		<SHOW-HINT 11 "Der Name in der Aufnahme war abgekürzt."
			"Geh ins Nachtbüro östlich der Personalunterkünfte."
			"Die Namen für jene Nacht stehen im Dienstplan." "LIES SCHICHTPLAN">)
	      (T
		<SHOW-HINT 12 "Die Zeugin meinte, dass der Patient ihre Darstellung sehen sollte."
			"Durchsuche das Register nördlich des Nachtbüros."
			"Bring Vales Aussage zum Altar, bevor du die Dosis gibst."
			"DURCHSUCHE ZEUGENREGISTER; NIMM ZEUGENAUSSAGE; ZEIGE ZEUGENAUSSAGE DEM PATIENTEN">)>>

;"Bezirksmechanismen und Auswahlmöglichkeiten."
<GLOBAL BH-COPY <>>
<GLOBAL BH-CORROBORATED <>>
<GLOBAL BH-DISPATCH <>>
<GLOBAL BH-NEGATIVE <>>
<GLOBAL BH-PUBLIC <>>

<ROUTINE BH-TICKET-LODGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Schiene ist poliert, wo Hunderte von Münzen darüber gegangen wären. Ein Buchstabe bleibt dunkel." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Unter dem Schmutz erkennst du AUSGANG, nicht EINGANG. Hier warteten Menschen darauf, zu gehen." CR> <RTRUE>)>>

<ROUTINE BH-VEHICLE-WASH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die abfallende Basis der Wanne endet in einer Naht, die sich heben lässt." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Du hebelst die Naht mit einem Daumen auf. Darunter verzeichnet ein gestanztes Metalletikett den Transportwagen als in genau jener Nacht entladen, in der seine Fahrakte geladen sagt." CR> <RTRUE>)>>

<ROUTINE BH-COVERED-WALK-PROP-F ()
 <COND (<EQUAL? ,PRSO ,BH-COVERED-WALK-PROP>
        <COND (<VERB? EXAMINE>
               <TELL "Die Kapuze schwang nach vorne, um den Kartenkontrolleur vor Regen zu schützen. Sie lässt sich zur Seite ziehen. Das rote Futter ist dick genug, um eine Glocke zu dämpfen." CR>)
              (<VERB? LOOK-INSIDE LOOK-UNDER SEARCH>
               <TELL "Nells Name ist innen zwischen zwei kleinen roten Knoten eingenäht" ,PERIOD>)
              (<VERB? MOVE TAKE>
               <COND (<HELD? ,BH-COVERED-WALK-PROP>
                      <TELL "Du hast die Kapuze bereits." CR>)
                     (<IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
                      <COND (<ITAKE>
                             <TELL "Du ziehst die Kapuze frei. Der Ast tippt wieder an den Klöppel, schwach wie ein Löffel gegen eine Tasse." CR>)>)
                     (<IN? ,BH-COVERED-WALK-PROP ,BH-VISIT-LEAF>
                      <COND (<ITAKE> <TELL "Du ziehst die Kapuze zur Seite. Der Holzabsatz fällt direkt zurück auf das Eisen." CR>)>)
                     (<ITAKE>
                      <TELL "Der Stoff kommt in einem Stück weg. Er ist knallrot gefüttert und trägt einen eingenähten Namen: Nell. Jemand hat für einen Ort, den niemand mochte, etwas Fröhliches gemacht." CR>)>
               <RTRUE>)>)>>

<ROUTINE BH-WAITING-SHELTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Ende der Vorderbank ist mit einer flachen Mulde genau groß genug für einen Spazierstock beschnitzt." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Die Kante ist gerundet und sorgfältig geschmirgelt. Dieselbe Mulde wurde in der anderen Bank gemacht. Die Sitze wurden von jemandem angepasst, der erwartete, dass ein Patient sie wieder benutzt." CR> <RTRUE>)>>

<ROUTINE BH-LAMP-NICHE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Laterne hat einen Daumenverschluss, durch den frischer Docht geführt werden konnte." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Ein gelochtes Ticket ist um den Daumenverschluss gebogen. Seine Nummer ist 189. Jemand hat die Rückfahrticketseite aufbewahrt statt sie zu verbrennen." CR> <RTRUE>)>>

<ROUTINE BH-STILE-YARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Zähler verzeichnet Verlegungen, keine Aufnahmen. Drei Ziffern wurden von Hand gestanzt." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Die letzten drei Markierungen zeigen zwei Ankünfte und keine Entlassung. Ein anderer Leser hat einen Pfeil zum Versandbuch des Pförtners geritzt." CR> <RTRUE>)>>

<ROUTINE BH-PORTER-S-BOOTH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die linken Spalten sind Zeiten. Daneben hat jemand skizziert, wo die Wagen warteten." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <SETG BH-DISPATCH T> <TELL "Der Pförtner verzeichnete den Patienten bis Mitternacht an der Waschanlage. Die Direktorkopie sagt, der Wagen war um elf schon eine Meile weg." CR>)> <RTRUE>)>>

<ROUTINE BH-STABLE-STORE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Dieses Schild sagt WARTEN FÜR SCHWESTER. Eine Ecke trägt ein Dreieck, das von einer Verfolgungspresse aufgedrückt wurde." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,BH-STABLE-STORE-PROP ,WINNER>>>
        <TELL "Das Schild verschiebt sich im Licht. Diese Seite wurde an einer Jacke getragen, nicht an die Pforte genagelt." CR> <RFALSE>)>>

<ROUTINE BH-BOUNDARY-BELL-DESC (CTX)
 <COND (<EQUAL? .CTX ,M-OBJDESC>
        <TELL "Sommerflieder ist in die Öffnung von " THE ,BH-BOUNDARY-BELL-PROP " gewachsen. ">
        <COND (<IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
               <TELL "Ein Streifen rotes Futter zeigt, wo die Leinwandkapuze den Klöppel polstert" ,PERIOD>)
              (T <TELL "Ihr längster Ast streift den Klöppel im Wind" ,PERIOD>)>)
       (T <RFALSE>)>>

;"Unser Dispatcher ruft den Container von PRSO ohne ein M-CONT-Argument auf.
  Die Kapuze ist noch sichtbar und abnehmbar; ihr gefaltetes Futter ist nicht
  als Tasche inspizierbar, bis der Spieler sie befreit."
<ROUTINE BH-BOUNDARY-BELL-CONT ()
 <COND (<AND <EQUAL? ,PRSO ,BH-COVERED-WALK-PROP>
             <IN? ,PRSO ,BH-BOUNDARY-BELL-PROP>
             <VERB? LOOK-INSIDE LOOK-UNDER SEARCH>>
        <TELL "Die Kapuze ist eng um den Klöppel gefaltet. Ziehe sie frei, wenn du darunter schauen möchtest" ,PERIOD>)
       (T <RFALSE>)>>

<ROUTINE BH-BOUNDARY-BELL-PROP-F ()
 <COND (<AND <EQUAL? ,PRSI ,BH-BOUNDARY-BELL-PROP> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,BH-COVERED-WALK-PROP>>
               <TELL "Du brauchst etwas Weiches genug, um es um den Klöppel zu wickeln." CR>)
              (<IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
               <TELL "Die Kapuze ist bereits um den Klöppel gewickelt." CR>)
              (<NOT <HELD? ,BH-COVERED-WALK-PROP>>
               <TELL "Du musst zuerst die Kapuze aufnehmen." CR>)
              (T <MOVE ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
                 <TELL "Du faltest die Kapuze um den Klöppel. Der Ast bewegt sich noch, aber die Glocke kann nicht mehr läuten." CR>)>
        <RTRUE>)
       (<EQUAL? ,PRSO ,BH-BOUNDARY-BELL-PROP>
        <COND (<VERB? EXAMINE>
               <TELL "Die Glocke hängt über dem letzten Wandstück. Die Zunge hat kaum Abstand vom knospenden Ast. ">
               <COND (<IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
                      <TELL "Die Kapuze ist zwischen Zunge und Rand gesteckt." CR>)
                     (T <TELL "Ein Stück dicken Tuchs zwischen Zunge und Rand würde sie am Berühren hindern." CR>)>)
              (<VERB? LISTEN>
               <COND (<IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
                      <TELL "Mit der gedämpften Glocke hörst du drei leise Klopfzeichen von unterhalb der Mauer. Dann eine Kinderstimme, zu leise, um sie zu verstehen. Die Pause danach ist lang genug, um zu antworten." CR>)
                     (T <TELL "Zwei sanfte Glockentöne tragen nach innen. Du hörst nichts zurück. Vielleicht ruft der Baum seit Jahren mit dieser Glocke." CR>)>)>)>>

<ROUTINE BH-WOOD-PILE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der unterste Block wurde aus dem alten Torpfosten geschnitten; an einer Kante erscheint eine andere Maserung." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Du verschiebst den Block. Auf dem Schnittende ist ein Häkchen und dasselbe Dreieck, das auf dem Aufnahmeschein gedruckt ist. Es war ein Musterungszeichen, kein Nachname." CR> <RTRUE>)>>

<ROUTINE BH-LAUNDRY-PORCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Haken ist zum Gang zur Nähstube hin gebogen." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Er kommt zwischen deinen Fingern weg und hinterlässt ein Komma aus sauberem Messing. Die kaputt aussehende Spitze ist eine Kehle für ein abnehmbares Arbeitsschild." CR> <RTRUE>)>>

<ROUTINE BH-DYE-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der grüne Absatz hat sich um einen trockenen Blütenfleck gebildet, nicht den Ring, den Farbe gemacht hätte." CR> <RTRUE>)
       (<VERB? SMELL>
        <TELL "Es riecht nach zerquetschten Stielen. Jemand benutzte einen Farbbottich, um einen Topf zu verstecken, den er züchtete." CR> <RTRUE>)>>

<ROUTINE BH-SEWING-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Holzrahmen hält einen Streifen Patientenschilder, jedes lang genug für einen Namen." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Unter der leeren Lasche liegen zwei Nadellöcher und die Schablone für ein neues Schild. Für Patient 189 wurde hier ein Streifen genäht, während ein anderer Name noch darunter stand." CR> <RTRUE>)>>

<ROUTINE BH-PRESS-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Presse nimmt ein abnehmbares Abgangstoken gegen eine gekerbte Ecke. Du könntest eine Kopie markieren, ohne das Originalhauptbuch zu benutzen." CR> <RTRUE>)
       (<VERB? PUSH>
        <COND (,BH-COPY <TELL "Deine Kopie ist bereits markiert: WARTEN BIS ZWEITE UNTERSCHRIFT." CR>) (<NOT <AND ,BH-DISPATCH <IN? ,BH-STABLE-STORE-PROP ,WINNER>>> <TELL "Der Stempel könnte mehreres bedeuten. Finde den Eintrag des Pförtners und bring das Abgangstoken aus dem Stall." CR>) (T <SETG BH-COPY T> <TELL "Das Schild passt in die Kerbe der Presse. Ein sauberer Abdruck kommt heraus. Das Dreieck stand für Warten bis zweite Unterschrift, nicht Entlassen." CR>)> <RTRUE>)>>

<ROUTINE BH-IRONING-BAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Wollseite war nach außen gedreht, obwohl das bei einer Presse nicht helfen würde." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Eine Fettmarkierung wird beim Reiben zu Buchstaben: FRAGE VALE. Eine Arbeiterin hat Anweisungen einen Buchstaben nach dem anderen hinterlassen und das Tuch auf die Station geschickt." CR> <RTRUE>)>>

<ROUTINE BH-REPAIR-ALCOVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine kleine Tasche wurde auf die Rückseite des Kissens genäht, damit sie aufgetrennt werden konnte, ohne den Sitz zu beschädigen." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Du hebst die Naht gerade weit genug, um die Ecke eines Krankenhausbesucherpasses zu sehen. Ein zweiter Name wurde in anderer Handschrift darauf geschrieben." CR> <RTRUE>)>>

<ROUTINE BH-SOAP-VAULT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Form besteht aus schwerem Eisen. Ihr Rautensiegel fehlt eine Spitze." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Sie hebt sich einen halben Zoll und das Wasser läuft. Auf ihrer Unterseite reihen sich kleine Initialen mit den zwei Markierungen im Besucherpass auf." CR> <RTRUE>)>>

<ROUTINE BH-BUTTON-SHOP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Knopf wurde flachgedrückt, um unter einen engen Ärmel zu passen. Er hat zwei eingeschnittene Linien, wie ein geteiltes V." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,BH-BUTTON-SHOP-PROP ,WINNER>>>
        <TELL "Die flache Seite hält noch einen Fetzen von Vales blauem Faden." CR> <RFALSE>)>>

<ROUTINE BH-DRYING-RIG-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Es ist eine Kopie der Entlassungsabrechnung, gemacht bevor das Original abgelegt wurde." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Das Original nennt die vollständige Zahl der Menschen, die hätten nach Hause gehen sollen. Das spätere Hauptbuch fehlt vier Namen." CR> <RTRUE>)>>

<ROUTINE BH-LOCKERS-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Ecke ist zum Aufhebeln gebogen. Ein Faden aus der Rille führt in die Falte." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Das flache Blech, das verhinderte, dass sich die Platte schloss, hat seine Notiz trocken gehalten: Verbrenne die Namen nicht, auch wenn er es verlangt." CR> <RTRUE>)>>

<ROUTINE BH-EXAMINATION-ANNEX-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Lampenhaube hat eine Skala, aber keine Glühbirne. Die Zahlen markieren den Abstand von einem Gesicht." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Eine Raste erleuchtet eine blinde Platte. Dahinter trägt das Brett gewöhnliche Sehtest-Buchstaben, nicht die Namen, die auf den Behandlungsprotokollen zu hören sind." CR> <RTRUE>)>>

<ROUTINE BH-HEARING-CORRIDOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Rohr verzweigt sich kurz vor einer Schallglocke, die in die Treppenwand eingebaut ist." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "Der gerade Ast trägt Regen. Im Echast tippt jemand die drei gemessenen Takte einer Nachtwachronde." CR> <RTRUE>)>>

<ROUTINE BH-LENS-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Linse hat zwei kleine Blenden. Ein Zug an der angepassten Haube freilegt eine Pfeillinie." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Die fokussierte Linie ist ein Pfeil, und seine Spitze liegt unterhalb des gezeichneten Auges. Der Apparat war eingestellt, die Tür zu beobachten, nicht die Person im Stuhl." CR> <RTRUE>)>>

<ROUTINE BH-PROOF-CHAMBER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Kopfstütze wurde mit einer sanften Lage Filz gepolstert, um jemanden kleineren als die Klemme aufzunehmen." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Du hebst sie. Der frische Filzstreifen bedeckt ein eingestempeltes Versiegelungszeichen. Das Gerät wurde nach seiner Inspektion modifiziert." CR> <RTRUE>)>>

<ROUTINE BH-NEGATIVE-STORE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine breite Verriegelung soll eine Schublade offen lassen und die anderen geschlossen halten." CR> <RTRUE>)
       (<VERB? OPEN>
        <COND (T <SETG BH-NEGATIVE T> <TELL "Ein kleiner Rahmen ist am Läufer festgeklebt: Er zeigt einen Mann, der nach dem Ende der Aufnahmen durch den Rückführdurchgang lehnt." CR>)> <RTRUE>)>>

<ROUTINE BH-FILM-BATH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der kleine Rührer reicht nur auf eine Seite der Schale. Mehrere Kratzer enden kurz vor dem Ende." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Ein einzelner Strich faltet sich zu einem V. Diese Schale trennte Tests nach dem Mitarbeiter, der tatsächlich anwesend war." CR> <RTRUE>)>>

<ROUTINE BH-TRACE-ALCOVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Brett ist zwischen dem gegossenen Boden und der älteren Wand angelenkt. Die kleine Bleistiftkurve überlebt dort, wo das Papier eingesteckt war." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Es öffnet sich in einen blinden Raum, gerade breit genug für eine Zeugenhand und einen Bleistift. Jemand, der daran gewöhnt war, nicht gesehen zu werden, hat das gebaut." CR> <RTRUE>)>>

<ROUTINE BH-STILL-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Skala ist zweimal markiert, einmal in Grad und noch einmal in abgelaufenen Atemzügen." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Die letzte warme Messung wurde aufgeschrieben, nachdem die Patientenakte sagt, dass sie aufgehört haben zu atmen. Die neue Zahl ist von derselben Hand geschrieben." CR> <RTRUE>)>>

<ROUTINE BH-TANG-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Spule ist gerade straff genug gespannt, um auf ein leichtes Klopfen zu reagieren." CR> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "Ein Schlag macht den tiefen Ton auf Vales Aufnahme. Der zweite steigt, wenn die Luft entweicht. Das Zeugensignal war außerhalb des Behandlungsraums hörbar." CR> <RTRUE>)>>

<ROUTINE BH-SEALED-RECORDS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Abzug ist ohne seinen Träger lose abgelegt. Der schräge Riss würde zu einem alten Foto passen." CR> <RTRUE>)
       (<VERB? SEARCH>
        <COND (,BH-CORROBORATED <TELL "Film und Pergament stimmen überein. Du hast einen zweiten Nachweis des Rückführdurchgangs." CR>) (<NOT ,BH-NEGATIVE> <TELL "Die zerrissene Kante ist nur ein halbes Bild. Die andere Hälfte befindet sich irgendwo in diesem Gebäude." CR>) (T <SETG BH-CORROBORATED T> <TELL "Du hältst den Filmabzug in die Öffnung. Der Schatten im Rückführdurchgang gehört dem Mann, der behauptete, im Entlassungswagen zu sein." CR>)> <RTRUE>)>>

<ROUTINE BH-SUNDIAL-WALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Zifferblattplatte dreht sich auf einem kleinen Messingzapfen. Es gibt keine eingeteilten Stunden." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "In Richtung der zerbrochenen Wandseite gedreht, zeigt er den Weg zum Nachtunterschlupf. Dies war ein Richtungszeiger, keine Uhr." CR> <RTRUE>)>>

<ROUTINE BH-CLOISTER-SEAT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die meiste Kreide würde direkt weggewischt. Diese Linie ist unterhalb der gerundeten Kante geschützt." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Eine lesbare Zeile sagt: Gib mir noch zehn Minuten. Jemand hat noch einen weiteren Strich nach dem Satzende hinzugefügt." CR> <RTRUE>)>>

<ROUTINE BH-SEED-HOUSE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der halbe Deckel bedeckt das trockene Ende der Schale. Ein gefalteter Ärmel fängt sich in seiner Schließlippe." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Im Ärmel stecken Anweisungen zum Starten von Duftwicken außerhalb der Gartenmauer. Das Papier lässt Platz für eine neue Adresse." CR> <RTRUE>)>>

<ROUTINE BH-RAIN-COURT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Kette ist auf einer Höhe verknotet, die mit einem kurzen Arm erreichbar ist." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Das untere Brunnenrohr klingt einmal. Die Glocke dort antwortet so leicht, dass der letzte Tropfen hörbar ist." CR> <RTRUE>)>>

<ROUTINE BH-LETTER-BENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Zimmernummer erscheint dort, wo die Absenderadresse sein sollte. Nur die Initialen eines Patienten waren auf der Außenseite erlaubt." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,BH-LETTER-BENCH-PROP ,WINNER>>>
        <TELL "Der obere Rand des Umschlags ist bereits aufgeschlitzt. Eine kleine Skizze der Sonnenuhr war als Karte zum Unterschlupf gedacht." CR> <RFALSE>)>>

<ROUTINE BH-EVENING-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der kleine Keramikhalter hat zwei Griffe, damit er ohne Berühren des heißen Metalls weitergegeben werden kann." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Die Griffe sind kalt. Du siehst, wo beide Seiten des Halters von verschiedenen Händen repariert und geglättet wurden." CR> <RTRUE>)>>

<ROUTINE BH-NIGHT-SHELTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die meisten Einträge sind nur Vornamen. Die Löcher am unteren Rand sind für eine Entlassungskopie gedacht." CR> <RTRUE>)
       (<VERB? READ>
        <COND (,BH-PUBLIC <TELL "Deine Kopie ist dort abgelegt, wo ein Besucher sie sehen wird, bevor er unterschreibt." CR>) (<NOT <AND ,BH-COPY ,BH-CORROBORATED>> <TELL "Vale wollte zwei unabhängige Nachweise zusammen aufbewahren. Die Einträge hören dort auf, wo die Bestätigung beginnen sollte." CR>) (T <SETG BH-PUBLIC T> <TELL "Nach dem letzten Datum hören die anderen Namen auf, aber jemand hat zwei leere Seiten eingefügt. Du legst die markierte Kopie dorthin, wo Menschen sie sehen werden, nicht hinter einer verschlossenen Tür." CR>)> <RTRUE>)>>

<ROUTINE BH-CHAPEL-PATH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Knoten ist gespalten, damit eine Seite geöffnet werden kann, ohne die andere zu stören." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Der dunkle Flügel ist jenseits der gehobenen Linie sichtbar. Genug Menschen haben Dinge auf diesem Weg herausgetragen, dass das Gras nach dem Verschwinden der Wege abgetreten bleibt." CR> <RTRUE>)>>

<ROUTINE BH-TIN-SHED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein schwerer kleiner Stift hat den Riegel schief gehalten. Er würde sich heben, wenn er zum äußeren Rand gezogen wird." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Der Stift kommt mit einer Schnurschlaufe weg. Die Person, die ihn zuletzt eingerichtet hat, machte es leicht, ihn mit Handschuhen zu bedienen." CR> <RTRUE>)>>

<ROUTINE BH-BACK-WALL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Fingerabdrücke auf dem Halter bedecken nur den mittleren Streifen, nicht die Nägel." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Jemand hat auf der Außenseite ein Handloch geschnitten. Jeder, der die Mauer klettern konnte, sollte der nächsten Person hinüberhelfen können." CR> <RTRUE>)>>

<ROUTINE BH-DISTRICT-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,BH-TICKET-LODGE>
   <CHOICE "bh-ticket-lodge.observe" "Messingstange untersuchen" "untersuche messingstange" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-ticket-lodge.act" "Messingstange reiben" "reibe messingstange" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-ticket-lodge.east" "Nach Osten zur Fahrzeugwaschanlage gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-ticket-lodge.south" "Nach Süden zum Wartehäuschen gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-ticket-lodge.north" "Nach Norden zum Sanatoriumstor gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-VEHICLE-WASH>
   <CHOICE "bh-vehicle-wash.observe" "Metalltrog untersuchen" "untersuche metalltrog" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-vehicle-wash.act" "Metalltrog durchsuchen" "durchsuche metalltrog" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-vehicle-wash.west" "Nach Westen zur Pfortenloge gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-vehicle-wash.east" "Nach Osten zum Überdachten Gang gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-vehicle-wash.south" "Nach Süden zur Laternnische gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-COVERED-WALK>
   <COND (<IN? ,BH-COVERED-WALK-PROP ,BH-COVERED-WALK>
          <CHOICE "bh-covered-walk.observe" "Leinwandkapuze untersuchen" "untersuche leinwandkapuze" ,CHOICE-INVESTIGATE 72>
          <CHOICE "bh-covered-walk.act" "Leinwandkapuze vom Haken nehmen" "nimm leinwandkapuze" ,CHOICE-PROGRESS 85>)>
   <CHOICE "bh-covered-walk.west" "Nach Westen zur Fahrzeugwaschanlage gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-covered-walk.south" "Nach Süden zum Drehhof gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-WAITING-SHELTER>
   <CHOICE "bh-waiting-shelter.observe" "Eichenbank untersuchen" "untersuche eichenbank" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-waiting-shelter.act" "Eichenbank befühlen" "berühre eichenbank" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-waiting-shelter.east" "Nach Osten zur Laternnische gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-waiting-shelter.north" "Nach Norden zur Pfortenloge gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-waiting-shelter.south" "Nach Süden zur Pförtnerloge gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-LAMP-NICHE>
   <CHOICE "bh-lamp-niche.observe" "Glaslaterne untersuchen" "untersuche glaslaterne" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-lamp-niche.act" "Glaslaterne öffnen" "öffne glaslaterne" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-lamp-niche.west" "Nach Westen zum Wartehäuschen gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-lamp-niche.east" "Nach Osten zum Drehhof gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-lamp-niche.north" "Nach Norden zur Fahrzeugwaschanlage gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-STILE-YARD>
   <CHOICE "bh-stile-yard.observe" "Eisenzähler untersuchen" "untersuche eisenzähler" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-stile-yard.act" "Eisenzähler lesen" "lies eisenzähler" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-stile-yard.west" "Nach Westen zur Laternnische gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-stile-yard.north" "Nach Norden zum Überdachten Gang gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-stile-yard.south" "Nach Süden zur Grenzglocke gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-PORTER-S-BOOTH>
   <CHOICE "bh-porter-s-booth.observe" "Kleines Buch untersuchen" "untersuche kleines buch" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-porter-s-booth.act" "Kleines Buch lesen" "lies kleines buch" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-porter-s-booth.east" "Nach Osten zum Stall gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-porter-s-booth.north" "Nach Norden zum Wartehäuschen gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-porter-s-booth.south" "Nach Süden zum Holzstoß gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-STABLE-STORE>
   <COND (<IN? ,BH-STABLE-STORE-PROP ,HERE>
   <CHOICE "bh-stable-store.observe" "Eisenschild untersuchen" "untersuche eisenschild" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,BH-STABLE-STORE-PROP ,HERE>
   <CHOICE "bh-stable-store.act" "Eisenschild nehmen" "nimm eisenschild" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "bh-stable-store.west" "Nach Westen zur Pförtnerloge gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-stable-store.east" "Nach Osten zur Grenzglocke gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-stable-store.down" "Nach Unten zur Nähstube gehen" "runter" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-BOUNDARY-BELL>
   <CHOICE "bh-boundary-bell.observe" "Grenzglocke untersuchen" "untersuche grenzglocke" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-boundary-bell.act" "Grenzglocke belauschen" "lausche grenzglocke" ,CHOICE-PROGRESS 85>
   <COND (<IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
          <CHOICE "bh-boundary-bell.unmuffle" "Kapuze von der Glocke nehmen" "nimm leinwandkapuze" ,CHOICE-INTERACT 71>)
         (<HELD? ,BH-COVERED-WALK-PROP>
          <CHOICE "bh-boundary-bell.muffle" "Glocke mit Leinwandkapuze dämpfen" "lege leinwandkapuze auf grenzglocke" ,CHOICE-INTERACT 71>)>
   <CHOICE "bh-boundary-bell.west" "Nach Westen zum Stall gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-boundary-bell.north" "Nach Norden zum Drehhof gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-boundary-bell.ne" "Nach Nordosten zum Holzstoß gehen" "nordost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-WOOD-PILE>
   <CHOICE "bh-wood-pile.observe" "Holzblock untersuchen" "untersuche holzblock" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-wood-pile.act" "Holzblock bewegen" "bewege holzblock" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-wood-pile.north" "Nach Norden zur Pförtnerloge gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-wood-pile.sw" "Nach Südwesten zur Grenzglocke gehen" "südwest" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-wood-pile.down" "Nach Unten zur Hintermauer gehen" "runter" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-LAUNDRY-PORCH>
   <CHOICE "bh-laundry-porch.observe" "Gebogenen Haken untersuchen" "untersuche gebogenen haken" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-laundry-porch.act" "Gebogenen Haken befühlen" "berühre gebogenen haken" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-laundry-porch.east" "Nach Osten zur Färberei gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-laundry-porch.south" "Nach Süden zur Pressenstube gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-laundry-porch.down" "Nach Unten zu den Personalunterkünften gehen" "runter" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-DYE-ROOM>
   <CHOICE "bh-dye-room.observe" "Grünen Bottich untersuchen" "untersuche grünen bottich" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-dye-room.act" "Grünen Bottich riechen" "rieche grünen bottich" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-dye-room.west" "Nach Westen zur Wäscheveranda gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-dye-room.east" "Nach Osten zur Nähstube gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-SEWING-ROOM>
   <CHOICE "bh-sewing-room.observe" "Holzrahmen untersuchen" "untersuche holzrahmen" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-sewing-room.act" "Holzrahmen durchsuchen" "durchsuche holzrahmen" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-sewing-room.west" "Nach Westen zur Färberei gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-sewing-room.south" "Nach Süden zur Reparaturalkov gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-sewing-room.up" "Nach Oben zum Stall gehen" "hoch" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-PRESS-ROOM>
   <CHOICE "bh-press-room.observe" "Schmale Presse untersuchen" "untersuche schmale presse" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-press-room.act" "Schmale Presse drücken" "drücke schmale presse" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-press-room.east" "Nach Osten zur Bügelstube gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-press-room.north" "Nach Norden zur Wäscheveranda gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-press-room.south" "Nach Süden zur Seifenkammer gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-IRONING-BAY>
   <CHOICE "bh-ironing-bay.observe" "Weißes Tuch untersuchen" "untersuche weißes tuch" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-ironing-bay.act" "Weißes Tuch reiben" "reibe weißes tuch" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-ironing-bay.west" "Nach Westen zur Pressenstube gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-ironing-bay.east" "Nach Osten zur Reparaturalkov gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-ironing-bay.south" "Nach Süden zur Knopfwerkstatt gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-REPAIR-ALCOVE>
   <CHOICE "bh-repair-alcove.observe" "Rotes Kissen untersuchen" "untersuche rotes kissen" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-repair-alcove.act" "Rotes Kissen durchsuchen" "durchsuche rotes kissen" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-repair-alcove.west" "Nach Westen zur Bügelstube gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-repair-alcove.north" "Nach Norden zur Nähstube gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-repair-alcove.south" "Nach Süden zur Trockenanlage gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-SOAP-VAULT>
   <CHOICE "bh-soap-vault.observe" "Eisenform untersuchen" "untersuche eisenform" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-soap-vault.act" "Eisenform ziehen" "ziehe eisenform" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-soap-vault.east" "Nach Osten zur Knopfwerkstatt gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-soap-vault.north" "Nach Norden zur Pressenstube gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-soap-vault.south" "Nach Süden zum Schließfachflur gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-BUTTON-SHOP>
   <COND (<IN? ,BH-BUTTON-SHOP-PROP ,HERE>
   <CHOICE "bh-button-shop.observe" "Messingknopf untersuchen" "untersuche messingknopf" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,BH-BUTTON-SHOP-PROP ,HERE>
   <CHOICE "bh-button-shop.act" "Messingknopf nehmen" "nimm messingknopf" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "bh-button-shop.west" "Nach Westen zur Seifenkammer gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-button-shop.east" "Nach Osten zur Trockenanlage gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-button-shop.north" "Nach Norden zur Bügelstube gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-DRYING-RIG>
   <CHOICE "bh-drying-rig.observe" "Leinwandabzug untersuchen" "untersuche leinwandabzug" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-drying-rig.act" "Leinwandabzug lesen" "lies leinwandabzug" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-drying-rig.west" "Nach Westen zur Knopfwerkstatt gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-drying-rig.north" "Nach Norden zur Reparaturalkov gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-drying-rig.ne" "Nach Nordosten zum Schließfachflur gehen" "nordost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-LOCKERS-LANDING>
   <CHOICE "bh-lockers-landing.observe" "Gebogene Platte untersuchen" "untersuche gebogene platte" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-lockers-landing.act" "Gebogene Platte öffnen" "öffne gebogene platte" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-lockers-landing.north" "Nach Norden zur Seifenkammer gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-lockers-landing.sw" "Nach Südwesten zur Trockenanlage gehen" "südwest" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-lockers-landing.up" "Nach Oben zum Abhörflur gehen" "hoch" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-EXAMINATION-ANNEX>
   <CHOICE "bh-examination-annex.observe" "Metallhaube untersuchen" "untersuche metallhaube" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-examination-annex.act" "Metallhaube drehen" "drehe metallhaube" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-examination-annex.east" "Nach Osten zum Abhörflur gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-examination-annex.south" "Nach Süden zur Prüfkammer gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-examination-annex.down" "Nach Unten zum Beobachtungsdeck gehen" "runter" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-HEARING-CORRIDOR>
   <CHOICE "bh-hearing-corridor.observe" "Sprachrohr untersuchen" "untersuche sprachrohr" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-hearing-corridor.act" "Sprachrohr belauschen" "lausche sprachrohr" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-hearing-corridor.west" "Nach Westen zum Untersuchungsannex gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-hearing-corridor.east" "Nach Osten zum Linsenzimmer gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-hearing-corridor.down" "Nach Unten zum Schließfachflur gehen" "runter" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-LENS-ROOM>
   <CHOICE "bh-lens-room.observe" "Glaslinse untersuchen" "untersuche glaslinse" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-lens-room.act" "Glaslinse drehen" "drehe glaslinse" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-lens-room.west" "Nach Westen zum Abhörflur gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-lens-room.south" "Nach Süden zum Filmbad gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-PROOF-CHAMBER>
   <CHOICE "bh-proof-chamber.observe" "Lederauflage untersuchen" "untersuche lederauflage" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-proof-chamber.act" "Lederauflage ziehen" "ziehe lederauflage" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-proof-chamber.east" "Nach Osten zum Negativlager gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-proof-chamber.north" "Nach Norden zum Untersuchungsannex gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-proof-chamber.south" "Nach Süden zur Nachzeichnungsalkov gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-NEGATIVE-STORE>
   <CHOICE "bh-negative-store.observe" "Schwarze Schublade untersuchen" "untersuche schwarze schublade" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-negative-store.act" "Schwarze Schublade öffnen" "öffne schwarze schublade" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-negative-store.west" "Nach Westen zur Prüfkammer gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-negative-store.east" "Nach Osten zum Filmbad gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-FILM-BATH>
   <CHOICE "bh-film-bath.observe" "Schmale Schale untersuchen" "untersuche schmale schale" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-film-bath.act" "Schmale Schale durchsuchen" "durchsuche schmale schale" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-film-bath.west" "Nach Westen zum Negativlager gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-film-bath.north" "Nach Norden zum Linsenzimmer gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-film-bath.south" "Nach Süden zur Tangklappe gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-TRACE-ALCOVE>
   <CHOICE "bh-trace-alcove.observe" "Grünes Brett untersuchen" "untersuche grünes brett" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-trace-alcove.act" "Grünes Brett bewegen" "bewege grünes brett" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-trace-alcove.east" "Nach Osten zum Destillierraum gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-trace-alcove.north" "Nach Norden zur Prüfkammer gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-trace-alcove.south" "Nach Süden zum Versiegelten Archiv gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-STILL-ROOM>
   <CHOICE "bh-still-room.observe" "Warme Karte untersuchen" "untersuche warme karte" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-still-room.act" "Warme Karte lesen" "lies warme karte" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-still-room.west" "Nach Westen zur Nachzeichnungsalkov gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-still-room.east" "Nach Osten zur Tangklappe gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-TANG-LANDING>
   <CHOICE "bh-tang-landing.observe" "Eisendraht untersuchen" "untersuche eisendraht" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-tang-landing.act" "Eisendraht beklopfen" "klopfe eisendraht" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-tang-landing.west" "Nach Westen zum Destillierraum gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-tang-landing.north" "Nach Norden zum Filmbad gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-tang-landing.ne" "Nach Nordosten zum Versiegelten Archiv gehen" "nordost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-SEALED-RECORDS>
   <CHOICE "bh-sealed-records.observe" "Zerrissenen Ärmel untersuchen" "untersuche zerrissenen ärmel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-sealed-records.act" "Zerrissenen Ärmel durchsuchen" "durchsuche zerrissenen ärmel" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-sealed-records.north" "Nach Norden zur Nachzeichnungsalkov gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-sealed-records.sw" "Nach Südwesten zur Tangklappe gehen" "südwest" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-sealed-records.up" "Nach Oben zum Abendzimmer gehen" "hoch" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-SUNDIAL-WALK>
   <CHOICE "bh-sundial-walk.observe" "Gemeißelte Sonnenuhr untersuchen" "untersuche gemeißelte sonnenuhr" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-sundial-walk.act" "Gemeißelte Sonnenuhr drehen" "drehe gemeißelte sonnenuhr" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-sundial-walk.east" "Nach Osten zum Kreuzgangsitz gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-sundial-walk.south" "Nach Süden zum Regenhof gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-sundial-walk.up" "Nach Oben zum Verwilderten Garten gehen" "hoch" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-CLOISTER-SEAT>
   <CHOICE "bh-cloister-seat.observe" "Holzsitz untersuchen" "untersuche holzsitz" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-cloister-seat.act" "Holzsitz reiben" "reibe holzsitz" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-cloister-seat.west" "Nach Westen zum Sonnenuhrenweg gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-cloister-seat.east" "Nach Osten zum Samenhaus gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-SEED-HOUSE>
   <CHOICE "bh-seed-house.observe" "Grüne Schale untersuchen" "untersuche grüne schale" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-seed-house.act" "Grüne Schale öffnen" "öffne grüne schale" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-seed-house.west" "Nach Westen zum Kreuzgangsitz gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-seed-house.south" "Nach Süden zum Abendzimmer gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-RAIN-COURT>
   <CHOICE "bh-rain-court.observe" "Eisenkette untersuchen" "untersuche eisenkette" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-rain-court.act" "Eisenkette ziehen" "ziehe eisenkette" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-rain-court.east" "Nach Osten zur Briefbank gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-rain-court.north" "Nach Norden zum Sonnenuhrenweg gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-rain-court.south" "Nach Süden zum Nachtunterschlupf gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-LETTER-BENCH>
   <COND (<IN? ,BH-LETTER-BENCH-PROP ,HERE>
   <CHOICE "bh-letter-bench.observe" "Gelben Umschlag untersuchen" "untersuche gelben umschlag" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,BH-LETTER-BENCH-PROP ,HERE>
   <CHOICE "bh-letter-bench.act" "Gelben Umschlag nehmen" "nimm gelben umschlag" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "bh-letter-bench.west" "Nach Westen zum Regenhof gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-letter-bench.east" "Nach Osten zum Abendzimmer gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-EVENING-ROOM>
   <CHOICE "bh-evening-room.observe" "Weißen Halter untersuchen" "untersuche weißen halter" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-evening-room.act" "Weißen Halter befühlen" "berühre weißen halter" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-evening-room.west" "Nach Westen zur Briefbank gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-evening-room.north" "Nach Norden zum Samenhaus gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-evening-room.south" "Nach Süden zum Blechschuppen gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-evening-room.down" "Nach Unten zum Versiegelten Archiv gehen" "runter" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-NIGHT-SHELTER>
   <CHOICE "bh-night-shelter.observe" "Holzbrett untersuchen" "untersuche holzbrett" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-night-shelter.act" "Holzbrett lesen" "lies holzbrett" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-night-shelter.east" "Nach Osten zum Kapellenweg gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-night-shelter.north" "Nach Norden zum Regenhof gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-night-shelter.south" "Nach Süden zur Hintermauer gehen" "süd" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-CHAPEL-PATH>
   <CHOICE "bh-chapel-path.observe" "Gartenknüpfung untersuchen" "untersuche gartenknüpfung" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-chapel-path.act" "Gartenknüpfung ziehen" "ziehe gartenknüpfung" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-chapel-path.west" "Nach Westen zum Nachtunterschlupf gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-chapel-path.east" "Nach Osten zum Blechschuppen gehen" "ost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-TIN-SHED>
   <CHOICE "bh-tin-shed.observe" "Rostigen Riegel untersuchen" "untersuche rostigen riegel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-tin-shed.act" "Rostigen Riegel öffnen" "öffne rostigen riegel" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-tin-shed.west" "Nach Westen zum Kapellenweg gehen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-tin-shed.north" "Nach Norden zum Abendzimmer gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-tin-shed.ne" "Nach Nordosten zur Hintermauer gehen" "nordost" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-BACK-WALL>
   <CHOICE "bh-back-wall.observe" "Holzhalter untersuchen" "untersuche holzhalter" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-back-wall.act" "Holzhalter durchsuchen" "durchsuche holzhalter" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-back-wall.north" "Nach Norden zum Nachtunterschlupf gehen" "nord" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-back-wall.sw" "Nach Südwesten zum Blechschuppen gehen" "südwest" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-back-wall.up" "Nach Oben zum Holzstoß gehen" "hoch" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)>>

;"Lesungsauswahlmöglichkeiten."
<ROUTINE SUGGEST-ACTIONS ()
 <COND (<EQUAL? ,HERE ,SANITARIUM-GATE>
        <CHOICE "sanitarium.enter" "Das Sanatorium betreten" "nord" ,CHOICE-PROGRESS 100>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "sanitarium.road" "Der Servicestraße zur Pfortenloge folgen" "süd" ,CHOICE-INVESTIGATE 78>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "sanitarium.plaque" "Das lose Messingschilder lesen" "lies messingschilder" ,CHOICE-INVESTIGATE 75>)
       (<EQUAL? ,HERE ,STAFF-QUARTERS>
        <CHOICE "staff.laundry" "Zur Wäscheveranda hinaufsteigen" "hoch" ,CHOICE-INVESTIGATE 77>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "staff.cafeteria" "Zur Kantine gehen" "west" ,CHOICE-PROGRESS 85>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "staff.night" "Das Nachtbüro besuchen" "ost" ,CHOICE-INVESTIGATE 80>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "staff.admin" "Zurück zur Verwaltung" "süd" ,CHOICE-RETURN 70>
        <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,OBSERVATION-DECK>
        <CHOICE "deck.ladder" "Zum Untersuchungsannex hinaufsteigen" "hoch" ,CHOICE-INVESTIGATE 75>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "deck.office" "Den Verwaltungsflügel betreten" "nord" ,CHOICE-PROGRESS 90>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "deck.stairs" "Die Treppen zurück zum Theater versuchen" "west" ,CHOICE-RETURN 70>
        <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,OVERGROWN-GARDEN>
        <CHOICE "garden.lower" "Den Stufen zur Sonnenuhr folgen" "runter" ,CHOICE-INVESTIGATE 75>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "garden.chapel" "Die Kapelle nördlich versuchen" "nord" ,CHOICE-PROGRESS 88>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "garden.shutter" "Den Laden in der Ostwand versuchen" "ost" ,CHOICE-INVESTIGATE 80>
        <CHOICE-DETAILS "group" "move">
        <CHOICE "garden.cafe" "Zurück zur Kantine" "süd" ,CHOICE-RETURN 70>
        <CHOICE-DETAILS "group" "move">
        <COND (<NOT ,CHAPEL-UNLOCKED>
               <CHOICE "garden.latch" "Das Schloss der Kapellentür testen" "öffne kapellentür" ,CHOICE-PROGRESS 98>)>)
       (T <BH-DISTRICT-CHOICES>)>>

;"Das gewichtete Blatt lässt immer einen Weg drumherum. Ein Materialisolator verändert,
  was durch das Gebäude wandert, nicht wohin der Spieler gehen darf."
<GLOBAL BH-VISIT-HEARD <>>

<ROUTINE BH-VISIT-QUIET? ()
 <OR <IN? ,BH-VISIT-CLOG ,BH-VISIT-LEAF>
     <IN? ,BH-COVERED-WALK-PROP ,BH-VISIT-LEAF>>>

<ROUTINE BH-VISIT-NAILS-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Die Köpfe sind auf der Stationsseite flach. Auf der Besucherseite ist jeder nach unten gebogen, damit eine Hand, die hier entlangfährt, nie hängen bleibt." CR>)
       (<VERB? LISTEN>
        <TELL "Es gibt ein feines, kurzes Antworten jedes Mal, wenn sich das lose Blatt setzt, zu regelmäßig, um ein Schritt zu sein." CR>)>>

<ROUTINE BH-VISIT-OAK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Eiche ist neben dem Kopfsteinpflaster abgenutzt, nicht darüber. Jemand Sitzendes konnte sich festhalten, während jemand Schwankender den nächsten Schritt nahm." CR>)
       (<VERB? TOUCH RUB TAKE>
        <TELL "Du schließt eine Hand darüber. Aus dieser Höhe kannst du ein Geräusch unter dem üblichen Klappern hören: zwei gemächliche Schläge." CR>)>>

<ROUTINE BH-VISIT-SHELF-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-UNDER>
        <TELL "Der Hersteller ließ eine Reichweite für ein Kind zwischen ihnen. Unter dem untersten sind zwei kleine unbemalte Fußabdrücke, dicht genug für eine wartende Person." CR>)
       (<VERB? RUB>
        <TELL "Die zwei abgenutzten Kanten sind in entgegengesetzten Richtungen gerundet, als hätte jemand einen Schuh ausgezogen und jemand anderes ihn aufgehoben." CR>)>>

<ROUTINE BH-VISIT-CLOG-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Sohle ist am Zeh hart, aber der Rücken ist nur Filz. Du könntest das gepolsterte Ende zwischen Dinge stecken, die aneinanderstoßen, ohne sie zusammenzwingen." CR>)
       (<AND <VERB? TAKE MOVE> <IN? ,BH-VISIT-CLOG ,BH-VISIT-LEAF>>
        <COND (<ITAKE> <TELL "Der Filz zieht sich ein Stück nach dem anderen heraus. Der Holzabsatz fällt scharf auf den Anschlag." CR>)>
        <RTRUE>)
       (<VERB? RUB SMELL LOOK-INSIDE>
        <TELL "Das Innere riecht nach Paste und nach Haut, die nach dem Regen getrocknet ist. Eine kleine Naht wurde mit einem dünneren Faden als die anderen repariert." CR>)>>

<ROUTINE BH-VISIT-SEAT-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Unter der Bank hat jemand das alte Fußbrett weggeschnitten. Zwei Röcke oder zwei Hosenpaare könnten hier hängen, ohne sich zu berühren." CR>)
       (<VERB? SIT SIT-ON CLIMB-ON>
        <TELL "Du sitzt an der Verbindung. Die Bank trägt dein Gewicht auf beiden Seiten der Wand, auch wenn dich die Wand nie beide Sitze gleichzeitig sehen lässt." CR>)
       (<VERB? LISTEN>
        <COND (<BH-VISIT-QUIET?> <TELL "Die Wand erschüttert die Bank nicht mehr. Das kleinere Geräusch ist östlich, wo die Kiefernschwelle auf das Scharnier trifft." CR>)
              (T <TELL "Jedes Mal, wenn das Blatt gegen seinen Absatz geht, antwortet die Bank mit einem lauteren Geräusch. Höre näher auf die Schwelle, oder polstere den Absatz." CR>)>)>>

<ROUTINE BH-VISIT-LEAF-DESC (CTX)
 <COND (<NOT <EQUAL? .CTX ,M-OBJDESC>> <RFALSE>)
       (<BH-VISIT-QUIET?>
        <TELL "Der Absatz der hölzernen Trennwand fällt jetzt auf "
              THE <FIRST? ,BH-VISIT-LEAF> " statt auf den Eisenanschlag." CR>)
       (T <TELL "Der Absatz der hölzernen Trennwand ruht direkt auf einem blanken Eisenanschlag." CR>)>
 <RTRUE>>

<ROUTINE BH-VISIT-LEAF-F ()
 <COND (<EQUAL? ,PRSI ,BH-VISIT-LEAF>
        <COND (<VERB? PUT PUT-ON PUT-UNDER>
               <COND (<BH-VISIT-QUIET?>
                      <TELL "Etwas nimmt bereits das Gewicht des Absatzes. Ziehe es heraus, bevor du ein anderes Polster versuchst." CR>)
                     (<NOT <EQUAL? ,PRSO ,BH-VISIT-CLOG ,BH-COVERED-WALK-PROP>>
                      <TELL "Etwas Hartes würde denselben Lärm machen. Du brauchst Filz oder dicken Stoff zwischen Absatz und Anschlag." CR>)
                     (<NOT <HELD? ,PRSO>>
                      <TELL "Bring das Material in der Hand zum Anschlag." CR>)
                     (T <MOVE ,PRSO ,BH-VISIT-LEAF>
                        <TELL "Du führst den Absatz auf " THE ,PRSO " herunter. Das Eisen hört auf, für den ganzen Gang zu sprechen." CR>)>)>)
       (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Ein umgewendeter Eisenfuß zieht dieses Blatt zurück, sobald du loslässt. Der Absatz und sein Anschlag sind beide freiliegend; du könntest etwas Weiches zwischen sie schieben." CR>)
       (<VERB? OPEN CLOSE PUSH MOVE>
        <TELL "Das Gewicht bringt es zurück, sobald du loslässt. Die Schwelle ist um es herum erreichbar, nicht durch es hindurch." CR>)
       (<VERB? LISTEN KNOCK>
        <COND (<BH-VISIT-QUIET?> <TELL "Der Absatz trifft das Tuch ohne mehr Geräusch als eine Hand in einer Tasche." CR>)
              (T <TELL "Das federklare Knacken füllt den Raum. Für eine Sekunde gibt es kein kleineres Geräusch überhaupt." CR>)>)>>

<ROUTINE BH-VISIT-PINE-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Zwei Paare Vertiefungen stehen einander gegenüber, wo der Lack durchgerieben wurde. Ein Paar ist so klein, dass ein Erwachsener beide Hände in dieselbe Vertiefung legen müsste." CR>)
       (<VERB? LISTEN TOUCH RUB>
        <COND (<NOT <BH-VISIT-QUIET?>>
               <TELL "Der Eisenanschlag nimmt die Bewegung zuerst auf und trägt sie in die Schwelle. Etwas viel Kleineres folgt, aber das Holz vibriert zu stark, um es zu trennen." CR>)
              (,BH-VISIT-HEARD
               <TELL "Zwei gemächliche Schläge. Eine Pause lang genug, damit jemand wählen kann, ob er antworten will. Das ist alles." CR>)
              (T <SETG BH-VISIT-HEARD T>
                 <TELL "Mit dem ruhigen Eisen kommen die zwei Schläge klar durch die Kiefer. Der zweite ist etwas leiser. Du wusstest, wie man darauf wartet, bevor du wusstest warum. Jemand konnte eine Hand hier anlegen, ohne anzuklopfen, um herausgelassen zu werden. Du kannst dich nicht erinnern, auf welcher Seite der Schwelle deine Hand war." CR>)>)
       (<VERB? KNOCK>
        <TELL "Dein Klopfen bleibt auf deiner Seite. Das tiefe Geräusch, das du willst, wird von der Maserung getragen, nicht davon, härter zu schlagen." CR>)>>

<ROUTINE BH-VISIT-MAT-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-UNDER>
        <TELL "Eine Ecke des Rechtecks ist abgerundet. Jede der kleinen Markierungen dort würde jemandem ohne viel Reichweite helfen, den Stein jenseits der Matte zu finden." CR>)
       (<VERB? RUB>
        <TELL "Ein Korn rollt unter deinem Daumen, bis es in der Mulde zur Ruhe kommt, die von vielen Füßen geformt wurde." CR>)>>
