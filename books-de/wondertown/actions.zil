<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX PLAY WITH OBJECT = V-PLAY>
<SYNTAX FIT OBJECT (HELD HAVE) ON OBJECT = V-PUT-ON PRE-PUT>
<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) = V-SHOW>

; === CUSTOM SYNTAX ===

<SYNTAX WIND OBJECT = V-WIND>
<SYNTAX WIND OBJECT WITH OBJECT (HELD CARRIED) = V-WIND>
<SYNTAX LUBRICATE OBJECT = V-OIL>
<SYNTAX LUBRICATE OBJECT WITH OBJECT (HELD CARRIED) = V-OIL>
<SYNTAX BENUTZ OBJECT (HELD HAVE) FÜR OBJECT = V-USE-ON>
<SYNONYM BENUTZ BENUTZE>
<SYNONYM FÜR FUER>
<SYNTAX HINT = V-HINTS>
<SYNTAX EASY = V-EASY-TOGGLE>
<SYNTAX FINISH REWIND = V-FINISH-REWIND>
<SYNTAX VOLLENDE = V-FINISH-REWIND>
<SYNONYM WIND KURBLE>
<SYNONYM LUBRICATE ÖLE OELE SCHMIERE SCHMIER>
<SYNONYM CLIMB KLETTERE>
<SYNONYM HINT HINTS>
<SYNONYM SQUEEZE HUG CUDDLE>

<ROUTINE STORAGE-LOFT-LOOK (RARG)
	<COND (<AND <EQUAL? .RARG ,M-LOOK> <FSET? ,TOY-BOX ,OPENBIT>>
		<TELL "Eine Kuckucksuhr über dem offenen Karton ">
		<COND (,OLD-TICK-HEARD <TELL "tickt gleichmäßig">) (T <TELL "steht still">)>
		<TELL ". Die Leiter steigt zur Werkstatt hinab. Ein Vorhangfetzen markiert den Weg hinauf zum Spielzeugtheater." CR>)>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punktzahl: " N ,SCORE " von " N ,SCORE-MAX " Punkten in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 25> 1>> "." CR>
    <TELL "Gefährten, die Kraft spenden: " N ,COMPANION-COUNT "." CR>
    ,SCORE>

<ROUTINE SCORE-OBJ (OBJ "AUX" TEMP)
     <COND (<NOT <FSET? .OBJ ,TOUCHBIT>>
           <COND (<G? <SET TEMP <GETP .OBJ ,P?VALUE>> 0>
                 <SCORE-UPD .TEMP>
                 <PUTP .OBJ ,P?VALUE 0>
                 <FSET .OBJ ,TOUCHBIT>)>)>>

; === ENTRY POINT ===

<ROUTINE GO ()
	<VOC-EXACT "puppenarm" "arm">
	<VOC-EXACT "puppenkopf" "kopf">
	<V-VERSION> <CRLF>
	<SETG COMPACT-ROOM-LISTS T>
    <SETG HERE ,WORKSHOP-FLOOR>
    <SETG VERBOSE T>
    ;"Pip's pockets hold every toy-sized thing in the book: the base game's
      random “holding too many things” fumble would strand a
      player who cannot guess that dropping something helps."
    <SETG FUMBLE-NUMBER 100>
    <THIS-IS-IT ,KEY-HOOK>
    <SETG LIT T>
    <SETG WINNER ,ADVENTURER>
    <SETG PLAYER ,WINNER>
    <MOVE ,WINNER ,HERE>
    ;"A book read with children has no countdown unless the reader asks
      for one: EASY switches the dawn clock on and off."
    <COND (,TIMER-ACTIVE
           <ENABLE <QUEUE I-TICK 1>>
           <ENABLE <QUEUE I-DAWN-WARNING 25>>)>
    <ENABLE <QUEUE I-NUTMEG-AUTONOMY 8>>
    <TELL "Du bist Pip, Tollivers Lehrling. Die Spielzeuge werden still. Finde den Schlüssel und ziehe das Herz der Werkstatt vor Sonnenaufgang auf." CR CR>
    <COND (<NOT ,TIMER-ACTIVE>
           <TELL "Gib EASY ein, um den optionalen Wettlauf gegen die Morgendämmerung zu starten." CR CR>)>
    <TELL D ,HERE CR>
    <V-LOOK>
    <MAIN-LOOP>
    <AGAIN>>

; === CLOCK DAEMONS ===

<ROUTINE I-TICK ()
    <QUEUE I-TICK 1>
    <COND (,GAME-WON <RTRUE>)>
    <COND (<L? ,TICK-COUNT 1>
           <COND (,KEY-WOUND <TELL "Die Sonne geht über Wrenfold auf. Einige Gänge drehen sich immer noch zu langsam, als dass sie ticken könnten, um sie über die Werkstatt hinauszutragen.">)
                 (T <TELL "Die Sonne geht über Wrenfold auf, bevor das Herz verwundet wird.">)>
           <TELL " Überall in der Stadt gähnen die Spielzeuge und schlafen fest ein, immer noch lächelnd. Sie werden ruhig schlafen, bis das Herz wieder stark schlägt." CR>
           <SETG TICK-COUNT 0>
           <JIGS-UP "Morning has come, and the toys are sleeping.">)
          (T
           <SETG TICK-COUNT <- ,TICK-COUNT 1>>)>
    <RTRUE>>

<ROUTINE I-DAWN-WARNING ()
    ;"As dawn approaches, the original 25-turn interval could skip every
      urgent warning and carry the reader straight from grey sky to sunrise."
    <COND (<L? ,TICK-COUNT 31> <QUEUE I-DAWN-WARNING 5>)
          (T <QUEUE I-DAWN-WARNING 25>)>
    <COND (,GAME-WON <RTRUE>)>
    <COND (<L? ,TICK-COUNT 6>
           <TELL "Das Sonnenlicht berührt die Dächer von Wrenfold. Pip hat Minuten, nicht Stunden. Beeilen Sie sich!" CR>)
          (<L? ,TICK-COUNT 11>
           <TELL "Überall in Wrenfold wachsen die Spielzeuge noch weiter - ihre Magie schwindet. Beeilen Sie sich!" CR>)
          (<L? ,TICK-COUNT 21>
           <TELL "Goldenes Licht kriecht über den östlichen Horizont. Die Morgendämmerung ist nahe." CR>)
          (<L? ,TICK-COUNT 31>
           <TELL "Der Himmel über Wrenfold zeigt den ersten grauen Hinweis auf die nahende Morgendämmerung." CR>)
          (<L? ,TICK-COUNT 51>
           <TELL "Irgendwo läutet eine Uhr eindringlicher. Die halbe Nacht ist vorbei." CR>)
          (<L? ,TICK-COUNT 101>
           <TELL "Irgendwo klingelt eine Uhr leise. Es bleibt noch viel Nacht - aber die Stunden vergehen." CR>)>
    <RTRUE>>

<ROUTINE I-NUTMEG-AUTONOMY ()
    <QUEUE I-NUTMEG-AUTONOMY 8>
    <COND (,GAME-WON <RTRUE>)
          (<AND <IN? ,NUTMEG ,FOX-DEN>
                <EQUAL? ,NUTMEG-TRUST 0>>
           <COND (<EQUAL? ,HERE ,FOX-DEN>
                  <TELL "Die Spielzeugfüchsin bewegt sich in ihrem Nest und beobachtet Pip vorsichtig." CR>)>)
          (<AND <IN? ,NUTMEG ,FOX-DEN>
                <EQUAL? ,NUTMEG-TRUST 1>>
           <COND (<EQUAL? ,HERE ,FOX-DEN>
                  <TELL "Nutmegs Ohren zucken. Sie scheint darauf zu warten, dass Pip etwas sagt." CR>)>)
          (<AND <IN? ,NUTMEG ,FOX-DEN>
                <EQUAL? ,NUTMEG-TRUST 2>>
           <COND (<EQUAL? ,HERE ,FOX-DEN>
                  <TELL "Nutmeg sieht Pip mit etwas fast wie Hoffnung in ihren Knopfaugen an." CR>)>)
          (<AND <EQUAL? ,NUTMEG-TRUST -1>
                <L? ,NUTMEG-KEY-METHOD 2>>
           <COND (<EQUAL? ,HERE ,FOX-DEN>
                  <TELL "In der Ecke hat Nutmeg die Atmung verlangsamt. Sie schläft ein." CR>)>)>
    <RTRUE>>

; === ROOM ACTION ROUTINES ===

<ROUTINE WORKSHOP-FLOOR-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Zedernspäne bedecken Großvaters Werkstatt. Der Messingschlüsselhaken ist leer, und ">
           <COND (,STUDY-ACCESS
                  <TELL "die Kuckucksuhr über der Leiter steht offen.">)
                 (T <TELL "die Kuckucksuhr über der Leiter tickt.">)>
           <TELL " Die Werkbank ragt hoch über Pip auf">
           <COND (<AND <FSET? ,OIL-CAN ,INVISIBLE> <IN? ,OIL-CAN ,WORKSHOP-FLOOR>>
                  <TELL ". Etwas glitzert im Schatten darunter.">)
                 (<AND <IN? ,OIL-CAN ,WORKSHOP-FLOOR> <NOT <FSET? ,OIL-CAN ,TOUCHBIT>>>
                  <TELL ", und im Schatten darunter steht ein Ölkännchen aus Kupfer.">)
                 (T <TELL ".">)>
           <TELL " Die kleine Tierklappe führt nach Norden in die Gasse. Im Osten steht die Werkzeugbank.">
           <COND (,LADDER-OILED <TELL " Die geölte Leiter reicht bis zum Dachboden.">)>
           <COND (,STUDY-ACCESS <TELL " Hinter der offenen Uhr führt eine schmale Treppe ins Arbeitszimmer.">)>
           <CRLF>)>>

<ROUTINE WORKBENCH-TOP-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Eine unvollendete Ente wirft einen Schatten mit beiden Rädern.">
           <COND (,REPAIR-BOOK-OPEN
                  <TELL " Tollivers Reparaturbuch liegt offen, und eine Papierwerkstatt erhebt sich von seinen Seiten.">)
                 (T
                  <TELL " Tollivers großes grünes Reparaturbuch ruht geschlossen neben der Arbeitslampe.">)>
           <TELL " Die Werkstatt ist weit unten." CR>
        <TELL "Lampenlicht führt zu Regalen von unfertigem Spielzeug." CR>)>>

<ROUTINE WORKBENCH-DOWN-EXIT ()
    <COND (,REPAIR-BOOK-OPEN
           <TELL "Die Papierwerkstatt zittert im offenen Buch. Pip kann es nicht so ausbalancieren lassen; die schwere Hülle muss zuerst geschlossen werden." CR>
           <RFALSE>)
          (T
           <RETURN ,WORKSHOP-FLOOR>)>>

<ROUTINE SCRAP-YARD-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <COND (<AND <FSET? ,DOLL-HEAD ,INVISIBLE> <IN? ,DOLL-HEAD ,SCRAP-YARD>>
                  <TELL "Zwischen schneebedecktem Schrott scheint etwas Helles hervor.">)
                 (<AND <IN? ,DOLL-HEAD ,SCRAP-YARD> <FSET? ,DOLL-HEAD ,NDESCBIT>>
                  <TELL "Ein Porzellanpuppenkopf ruht auf dem verschneiten Schrott.">)
                 (T <TELL "Schnee bedeckt die Haufen zerbrochener Spielzeuge.">)>
           <TELL " Im Norden liegt der Uhrenplatz.">
           <COND (,CART-MOVED <TELL " Das eiserne Tor im Osten steht jetzt offen." CR>)
                 (T <TELL " Ein eisernes Tor führt nach Osten, doch der Weg ist versperrt." CR>)>
        <TELL "Eine Treppe mit einer kleinen Stufe führt nach Westen. Ein trockener Durchgang führt hinunter." CR>)>>

"The doll head lies INVISIBLE in the scrap piles until Pip searches them."

<ROUTINE SCRAP-PILES-F ()
    <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE DIG MOVE LOOK-UNDER>
           <COND (<AND <IN? ,TOY-HORSE ,SCRAP-YARD> <NOT <FSET? ,TOY-HORSE ,TOUCHBIT>>> <TELL "Ein dreibeiniges Pferd liegt auf der Seite. ">)>
           <COND (<AND <FSET? ,DOLL-HEAD ,INVISIBLE> <IN? ,DOLL-HEAD ,SCRAP-YARD>>
                  <FCLEAR ,DOLL-HEAD ,INVISIBLE>
                  <THIS-IS-IT ,DOLL-HEAD>
                  <TELL "Pip wischt den Schnee vom nächsten Haufen. Unter einem Gewirr aus Zinn und Bändern liegt ein Porzellanpuppenkopf mit aufgemalten Augen." CR>)
                 (T
                  <TELL "Nur zerbrochene Dinge, die der Wagen noch nicht erreicht hat: Blechräder, ein aufgeschnappter Trommelstock, ein Kite ohne Schnur." CR>)>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Die Pfähle sind viel zu groß für Pip zu tragen, und gefroren zusammen außerdem." CR>
           <RTRUE>)
          (<VERB? KICK ATTACK>
           <TELL "Pip wird sie nicht treten. Jedes dieser zerbrochenen Dinger war einst jemandes Lieblingsspielzeug." CR>)
          (<VERB? LISTEN>
           <TELL "Wenn der Wind weht, klingeln die Pfähle und klingeln - kleine Glocken, Blechräder, eine Musikbox ohne Melodie." CR>)
          (<VERB? SMELL>
           <TELL "Die Pfähle riechen nach Rost, nassem Holz und alter Farbe." CR>)>>

; === DYNAMIC OBJECT DESCRIPTIONS ===

<ROUTINE BERTRAND-DESC-F (RARG)
    <COND (<EQUAL? .RARG ,M-OBJDESC>
           <COND (,BERTRAND-WOUND
                  <TELL "Kapitän Bertrand salutiert neben dem nun freien Weg nach oben." CR>)
                 (<NOT <IN? ,BERTRAND-KEY ,TOOL-BENCH>>
                  <TELL "Ein bemalter Nussknacker steht eingefroren auf dem Stuhlsitz, genau in der Mitte der Stufen." CR>)
                 (T
                  <TELL "Ein bemalter Nussknacker versperrt die Stufen; in seinem Rücken steckt ein kleiner Schlüssel." CR>)>
           <RTRUE>)>>

<ROUTINE MARZIPAN-DESC-F (RARG)
    <COND (<EQUAL? .RARG ,M-OBJDESC>
           <COND (,MARZIPAN-BUTTON
                  <TELL "Marzipan summt, ihre beiden unpassenden knopfaugen leuchten." CR>)
                 (T
                  <TELL "Eine Lappenpuppe mit nur einem Knopfauge sitzt gegen das Fenster und summt sanft zu sich selbst." CR>)>
           <RTRUE>)>>

<ROUTINE OLD-TICK-DESC-F (RARG)
    <COND (<EQUAL? .RARG ,M-OBJDESC>
           <COND (<FSET? ,TOY-BOX ,OPENBIT> <RTRUE>)>
           <COND (,OLD-TICK-HEARD
                  <TELL "Die alte Kuckucksuhr an der Wand tickt stetig." CR>)
                 (T
                  <TELL "Eine alte Kuckucksuhr hängt an der Wand, still und grau vor Staub." CR>)>
           <RTRUE>)>>

<ROUTINE SCRAP-CART-DESC-F (RARG)
    <COND (<EQUAL? .RARG ,M-OBJDESC>
           <COND (,CART-MOVED
                  <TELL "Der Schrottwagen ruht neben dem Gleis." CR>)
                 (T
                  <TELL "Ein Schrottwagen knarrt entlang einer verrosteten Strecke." CR>)>
           <RTRUE>)>>

<ROUTINE NUTMEG-DESC-F (RARG)
    <COND (<EQUAL? .RARG ,M-OBJDESC>
           <COND (<EQUAL? ,NUTMEG-TRUST -1>
                  <TELL "Nutmeg lockt sich in der entferntesten Ecke mit dem Rücken zu Pip." CR>)
                 (,KEY-FOUND
                  <TELL "Nutmeg Uhren Pip mit weichen Knopf Augen." CR>)
                 (T
                  <TELL "Eine geflickte Spielzeugfüchsin liegt zusammengerollt im Bett und beobachtet Pip mit Knopfaugen. Der fehlende Werkstattschlüssel tickt leise an ihrem Hals." CR>)>
           <RTRUE>)>>

; === V-WIND HANDLER ===

<ROUTINE V-WIND ()
    <COND (<EQUAL? ,PRSO ,BERTRAND>
           <COND (,BERTRAND-WOUND
                  <TELL "Bertrand ist bereits verwundet - und deswegen ziemlich voll von sich selbst." CR>)
                 (<OR <IN? ,BERTRAND-KEY ,WINNER>
                      <IN? ,BERTRAND-KEY ,TOOL-BENCH>>
                  <COND (<IN? ,BERTRAND-KEY ,WINNER>
                         <TELL "Pip steckt den winzigen Messingschlüssel in den Rücken des Nussknackers und windet sich.">)
                        (T
                         <TELL "Pip fasst die kleinen Flügel des Messingschlüssels im Rücken des Nussknackers und dreht. Als die Feder greift, löst sich der Schlüssel und bleibt in Pips Hand.">)>
                  <TELL " Bertrands Kiefer schnappt mit einem scharfen KLACK zu und öffnet sich dann weit. „Endlich! Ordentlich aufgezogen! Ich habe stundenlang in dieser lächerlichen Pose festgesteckt. Kapitän Bertrand von der Nussknackerbrigade, zu Diensten!“ Er schlägt die Hacken zusammen und tritt mit einem zackigen Gruß zur Seite. Der Weg nach oben ist frei." CR>
                  <SETG BERTRAND-WOUND T>
                  <MOVE ,BERTRAND-KEY ,WINNER>
                  <FCLEAR ,BERTRAND-KEY ,NDESCBIT>)
                 (T
                  <TELL "Bertrand braucht seinen winzigen Messingschlüssel, und Pip trägt ihn nicht." CR>)>
           <RTRUE>)
          (<EQUAL? ,PRSO ,CLOCK-WINDING>
           <COND (,TOWER-WOUND
                  <TELL "Der Glockenturm ist bereits aufgewickelt. Die Zeit fließt so langsam wie möglich." CR>)
                 (<IN? ,TIN-SOLDIER ,WINNER>
                  <TELL "Pip klettert auf die Schultern des Zinnsoldaten und erreicht den Aufziehmechanismus. Mit aller Kraft dreht Pip das Messingrad. Das Ticken des Uhrenturms verlangsamt sich zu einem tiefen, bedächtigen Schlag. Die Zeit selbst dehnt sich und schenkt euch wertvolle Stunden." CR>
                  <SETG CLOCK-SLOWED T>
                  <SETG TICK-COUNT <+ ,TICK-COUNT 100>>
                  <SETG TOWER-WOUND T>)
                 (T
                  <TELL "Der Wickelmechanismus ist einfach unerreichbar. Pip braucht etwas Großes und Robustes zum Stehen. Vielleicht könnte eines der größeren Spielzeuge helfen." CR>)>
           <RTRUE>)
          (<EQUAL? ,PRSO ,OLD-TICK>
           <COND (<NOT ,OLD-TICK-HEARD>
                  <TELL "Pip streckt sich und zieht die alte Kuckucksuhr auf. Ihre Zeiger zittern und setzen sich in Bewegung. Ein winziger Holzvogel erscheint in seiner Tür und ruft: „Die Stunde der Entscheidung naht. Mein Bruder an der Werkstattwand bewacht den Weg, doch nur die Füchsin weiß, wie er sich öffnen lässt.“" CR>
                  <SETG OLD-TICK-HEARD T>
                  <SETG OLD-TICK-RIDDLES <+ ,OLD-TICK-RIDDLES 1>>)
                 (T
                  <TELL "Old Tick schlägt erneut, und sein Holzvogel späht Pip an. „Du hast mich zweimal aufgezogen, Kleiner. Nur wenige zeigen so viel Geduld. Der Riegel hinter mir öffnet meinen Bruder unten – aber nur eine kleine Pfote kann ihn erreichen. Hast du dich mit einer Füchsin angefreundet?“" CR>
                  <SETG OLD-TICK-RIDDLES <+ ,OLD-TICK-RIDDLES 1>>)>
           <RELEASE-STUDY-LATCH>
           <RTRUE>)
          (<AND <EQUAL? ,PRSO ,MUSIC-BOX>
                <IN? ,MUSIC-BOX ,DISPLAY-CASE>
                <NOT <FSET? ,DISPLAY-CASE ,OPENBIT>>>
           <TELL "Die Musikbox sitzt hinter dem Glas. Das Rohr kann seine Kurbel nicht erreichen, bis das Gehäuse geöffnet ist." CR>
           <RTRUE>)
          (<EQUAL? ,PRSO ,MUSIC-BOX>
           <TELL "Pip dreht die kleine Kurbel an der Musikbox. Eine sanfte Melodie füllt die Luft - ein Wiegenlied Großvater Tolliver pflegte zu summen, während er arbeitete. Der Klang ist süß und traurig. Für einen kurzen Moment fühlt es sich an, als ob er neben Pip steht." CR>
           <SETG MUSIC-BOX-PLAYED T>
           <RTRUE>)
          (<EQUAL? ,PRSO ,HEART-MECH>
           <COND (<NOT ,KEY-FOUND>
                  <TELL "Der Herzmechanismus ist still. Sein Schlüsselloch ist dunkel und leer. Der Werkstattschlüssel wird benötigt, um ihn wieder zum Leben zu erwecken." CR>)
                 (,KEY-WOUND
                  <TELL "Das Herz dreht sich bereits. Seine Zahnräder bewegen sich - aber zu langsam. Platzieren Sie Gefährten neben dem Herzen. Versuchen Sie PLATZIERE SOLDAT mit einem Spielzeug, das Pip trägt." CR>)
                 (<NOT <IN? ,WORKSHOP-KEY ,WINNER>>
                  <TELL "Pip muss den Werkstattschlüssel in der Hand halten, um das Herz aufzuziehen." CR>)
                 (T
                  <TELL "Pip steckt den Werkstattschlüssel in das Messingschlüsselloch. Er passt genau. Ein Klicken, dann läuft ein tiefes Beben durch die Kammer. Zahnräder beginnen sich zu drehen, erst langsam, dann schneller. Das Herz schlägt." CR>
                   <TELL "Aber etwas fehlt noch. Das Herz dreht sich, doch es braucht mehr als mechanische Kraft, um wirklich zu schlagen. Es braucht die Liebe der Spielzeuge – der Gefährten, die Pip unterwegs gefunden hat. Jeder Freund, dem Pip geholfen hat, kann Kraft spenden. Stelle die mitgebrachten Spielzeuge neben das Herz, zum Beispiel mit PLATZIERE SOLDAT.">
                   ;"Name what Pip carries that can stand by the heart, so the
                     next step is in the prose and not only in the inventory."
                   <COND (<IN? ,TIN-SOLDIER ,WINNER>
                          <TELL " In Pips Armen richtet sich der Zinnsoldat auf, als hätte er einen Befehl gehört.">)>
                   <COND (<IN? ,MUSIC-BOX ,WINNER>
                          <TELL " Die silberne Spieldose spielt einen leisen, hoffnungsvollen Ton.">)>
                   <COND (<IN? ,DOLL-ARM ,WINNER>
                          <TELL " Der Porzellanpuppenarm fühlt sich in Pips Tasche warm an.">)>
                   <COND (<IN? ,BUTTON ,WINNER>
                          <TELL " Der Ersatzknopf wird auch warm.">)>
                   <CRLF>
                   <SETG KEY-WOUND T>
                   <MOVE ,WORKSHOP-KEY ,WORKSHOP-HEART>
                   <FCLEAR ,WORKSHOP-KEY ,TAKEBIT>
                   <FSET ,WORKSHOP-KEY ,NDESCBIT>
                   <SCORE-UPD 5>
                   <THIS-IS-IT ,HEART-MECH>)>
           <RTRUE>)
           (T
            <TELL "Dort gibt es nichts zu winden." CR>)>>

; === V-OIL HANDLER ===

<ROUTINE V-USE-ON ()
    <COND (<EQUAL? ,PRSO ,OIL-CAN>
           <PERFORM ,V?OIL ,PRSI>)
          (T <TELL "Sag genauer, was du tun willst. Versuche zum Beispiel GIB, LEG oder DREH." CR>)>>

<ROUTINE V-OIL ()
    <COND (<EQUAL? ,PRSO ,LADDER-MECH>
           <COND (,LADDER-OILED
                  <TELL "Der Mechanismus ist bereits gut geölt und funktioniert reibungslos." CR>)
                 (<IN? ,OIL-CAN ,WINNER>
                  <TELL "Pip träufelt Öl aus dem winzigen Kupferkännchen auf die rostigen Gelenke. Mit einem zufriedenstellenden Knarren löst sich der Mechanismus. Jetzt lässt sich die Klappleiter ausfahren." CR>
                  <SETG LADDER-OILED T>
                  <SCORE-UPD 5>)
                 (T
                  <TELL "Der Mechanismus braucht Öl. Eine Öldose wartet vielleicht irgendwo in der Werkstatt." CR>)>
           <RTRUE>)
          (<EQUAL? ,PRSO ,LOFT-LADDER>
           <COND (,LADDER-OILED
                  <TELL "Die klappbare Loftleiter arbeitet bereits reibungslos." CR>)
                 (<IN? ,OIL-CAN ,WINNER>
                  <TELL "Pip ölt das Gelenk der Klappleiter. Es knarrt kurz und lässt sich wieder bewegen." CR>
                  <SETG LADDER-OILED T>
                  <SCORE-UPD 5>)
                 (T
                  <TELL "Das Eisen braucht Öl. Die Werkbank versteckt vielleicht eine Dose." CR>)>
           <RTRUE>)
           (T
            <TELL "Das muss nicht geölt werden." CR>)>>

; === V-HINTS HANDLER ===

<ROUTINE V-HINTS ("AUX" STAGE)
    ;"Each stage starts again at its gentlest hint, so a reader who
      needed the full answer once is not handed every later answer."
    <SET STAGE
         <COND (<AND <EQUAL? ,HERE ,FOX-DEN> <NOT ,KEY-FOUND> <EQUAL? ,NUTMEG-TRUST -1>> 1)
               (<AND <EQUAL? ,HERE ,FOX-DEN> <NOT ,KEY-FOUND>> 2)
               (<AND <EQUAL? ,HERE ,SCRAP-YARD> <NOT ,CART-MOVED>> 3)
               (,KEY-WOUND 4)
               (<AND ,KEY-FOUND ,STUDY-ACCESS> 5)
               (<AND ,KEY-FOUND ,LADDER-OILED> 6)
               (<NOT ,BERTRAND-WOUND> 7)
               (<NOT ,LADDER-OILED> 8)
               (<NOT ,KEY-FOUND> 9)
               (T 10)>>
    <COND (<NOT <EQUAL? .STAGE ,HINT-KEY>>
           <SETG HINT-KEY .STAGE>
           <SETG HINT-LEVEL 0>)>
    <COND (<L? ,HINT-LEVEL 4>
           <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>
    <COND (<EQUAL? .STAGE 1>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Nutmeg ist verängstigt. Verängstigte Freunde brauchen ein sanftes Wort." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Pip kann sich entschuldigen. Mit ihr zu sprechen ist der Weg, es zu tun." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Sprich mit Nutmeg. Tut mir leid, bringt das Vertrauen zurück, das Pips Geschenke verdient hatten." CR>)
                 (T <TELL "Sagen Sie Fox über TOLLIVER. Dann geben Sie ihr ein Geschenk, wenn sie noch eines braucht." CR>)>)
          (<EQUAL? .STAGE 2>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Der Fuchs ist schon sehr lange allein. Sie braucht Freundlichkeit, keine Forderungen." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Versuchen Sie, ihr etwas zu geben - den roten Schal aus der Briefkastenecke oder den Garnballen in ihrer Höhle." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Geschenke und freundliche Worte schaffen Vertrauen. Sie muss wissen, dass sich jemand kümmert." CR>)
                 (T <TELL "FÜR FOX SCHAFFEN, FOX ÜBER TOLLIVER ERZEUGEN, WENN SIE WIRKSCHAFTSSCHLÜSSELN" CR>)>)
          (<EQUAL? .STAGE 3>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Der Wagen ist nicht unfreundlich. Schauen Sie es sich genauer an." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Der Wagen trägt zerbrochenes Spielzeug. Einer Puppe fehlt der Kopf." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Geben Sie die Puppe Kopf auf den Wagen. Freundlichkeit bewegt ihn, nicht drücken." CR>)
                 (T <TELL "SEARCH PILES. NEHMEN SIE DEN KOPF, GEBEN SIE DEN KOPF ZUR KARTE." CR>)>)
          (<EQUAL? .STAGE 4>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Das Herz dreht sich, aber es braucht mehr als mechanische Kraft." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Die Spielzeuge, denen Sie geholfen haben, können ihre Stärke verleihen." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Jeder fügt seine Liebe zur Magie hinzu. Der Zinnsoldat, die Musikbox und der Puppenarm aus Porzellan können alle helfen." CR>)
                 (T <TELL "POSITION TIN SOLDIER. POSITION MUSIC BOX. POSITION ARM. Nutmeg wird mitmachen, wenn Sie freundlich zu ihr waren." CR>)>)
          (<EQUAL? .STAGE 5>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Die Studie hinter der offenen Uhr hält Großvaters Pläne." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Lesen Sie das Diagramm in der Studie und folgen Sie dann dem Ticken bis zum Herzen." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "In der Herzkammer winden Sie das Herz mit dem Workshop-Schlüssel." CR>)
                 (T <TELL "Von der Werkstatt Etage gehen, dann nach unten, dann WIND HEART." CR>)>)
          (<EQUAL? .STAGE 6>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Jetzt, wo Sie den Schlüssel haben, scheint die Kuckucksuhr anders zu sein. Der Weg zum Herzen ist dahinter." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Der alte Tick, die Uhr im Lagerboden, sprach von einem Riegel hinter ihm." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Wind Old Tick in der Lagerhalle. Nutmeg kann den versteckten Riegel erreichen, oder der Zinnsoldat kann, wenn sie nicht helfen will." CR>)
                 (T <TELL "Klettern Sie auf das Lager Loft und WIND CLOCK." CR>)>)
          (<EQUAL? .STAGE 7>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Der Nussknacker auf der Werkzeugbank blockiert die Stufen. Er sieht... stecken." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Untersuchen Sie den Nussknacker genau. Er hat etwas im Rücken." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Drehe ihm den kleinen Schlüssel in den Rücken, um ihn aufzuwickeln." CR>)
                 (T <TELL "Gehen Sie EAST zur Werkzeugbank und WIND NUTCRACKER." CR>)>)
          (<EQUAL? .STAGE 8>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Die klappbare Loftleiter wird nicht steigen, etwas ist verrostet." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Der Hebemechanismus braucht Öl. Schauen Sie unter die Werkbank." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Nehmen Sie die Öldose unter der Werkbank und ölen Sie dann den Mechanismus." CR>)
                 (T <TELL "UNTER WORKBENCH EIGENE ÖLKÖNNEN, MECHANISMUS GEMÄSS ARTIKELN" CR>)>)
          (<EQUAL? .STAGE 9>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Jemand kleiner nahm den Schlüssel. Schauen Sie sich den leeren Haken an, dann folgen Sie dem Pfad draußen." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Winzige Fußabdrücke in der verschneiten Gasse führten zum Clock Square. Der Briefkasten an der Ecke sah, wohin sie gingen." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Der Fuchs versteckt sich hinter dem Schrottplatz, südlich des Clock Square, und dem Schrottwagen muss zuerst geholfen werden." CR>)
                 (T <TELL "Geht NORTH, EAST und SOUTH zum Schrottplatz. SEARCH PILES, GIVE HEAD TO CART, dann geht EAST zum Fuchs." CR>)>)
          (T
           <TELL "Das Diagramm des Großvaters ist jetzt die beste Anleitung. Jedes Spielzeug, das Pip geholfen hat, kann am Herzen stehen." CR>)>
    <RTRUE>>

; === V-EASY-TOGGLE HANDLER ===

<ROUTINE V-EASY-TOGGLE ()
    <COND (,TIMER-ACTIVE
           <SETG TIMER-ACTIVE <>>
           <DISABLE <QUEUE I-TICK>>
           <DISABLE <QUEUE I-DAWN-WARNING>>
           <TELL "Der Countdown der Morgendämmerung ist ausgeschaltet. Erkunde Wrenfold in deinem eigenen Tempo. Geben Sie EASY wieder ein, um die Morgendämmerung zu fahren." CR>)
          (T
           <SETG TIMER-ACTIVE T>
           <ENABLE <QUEUE I-TICK 1>>
           <ENABLE <QUEUE I-DAWN-WARNING 25>>
           <TELL "Jede Bewegung bringt den Morgen näher, also winde das Herz, bevor die Sonne aufgeht. Gib EASY wieder ein, um den Countdown auszuschalten." CR>)>>

; === WORKSHOP-FLOOR OBJECT HANDLERS ===

<ROUTINE KEY-HOOK-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Der Messingschlüsselhaken an der Wand hält keinen Schlüssel.">
           <COND (<AND <IN? ,KEY-STRING ,WORKSHOP-FLOOR> <NOT <FSET? ,KEY-STRING ,TOUCHBIT>>>
                  <TELL " Nur eine ausgefranste Schnur baumelt davon.">)>
           <TELL " Der Haken selbst ist kalt - überhaupt keine Magie mehr." CR>)
           (<VERB? TAKE>
            <TELL "Der Haken ist fest an der Wand befestigt.">
            <COND (<AND <IN? ,KEY-STRING ,WORKSHOP-FLOOR> <NOT <FSET? ,KEY-STRING ,TOUCHBIT>>>
                   <TELL " Aber die Schnur, die von ihr baumelt, sieht aus, als ob sie frei kommen könnte.">)>
            <CRLF>)
           (<VERB? RUB>
            <TELL "Pip berührt den Haken. Es ist kalt wie eine Winterpfütze. Letzte Nacht summte es warm unter Pips Fingern, so wie es immer war, wenn der Schlüssel dort hing." CR>)
           (<VERB? SMELL>
            <TELL "Pip schnuppert am Haken. Messing, altes Öl - und, sehr schwach, etwas wildes und pelziges, wie ein Fuchs." CR>)
           (<VERB? KNOCK>
            <TELL "Das Rohr klopft an den Haken. Es gibt einen dünnen, einsamen Stich, der in die stille Werkstatt verblasst." CR>)
           (<VERB? LISTEN>
            <TELL "Pip wartet auf das vertraute Summen des Schlüssels. Der Haken ist so leise, dass Pip die Werkstatt hören kann, die sich um ihn herum niederlässt." CR>)>>

<ROUTINE WORKBENCH-F ()
    <COND (<VERB? EXAMINE LOOK-INSIDE LOOK-UNDER SEARCH>
           <COND (<VERB? LOOK-UNDER>
                  <TELL "Pip Peers unter der Workbench.">)
                 (T
                  <TELL "Winzige Werkzeuge und halbfertiges Spielzeug bedecken die Werkbank.">)>
           <COND (<AND <EQUAL? ,HERE ,WORKSHOP-FLOOR> <IN? ,SWEEP-BROOM ,WORKSHOP-FLOOR> <NOT <FSET? ,SWEEP-BROOM ,TOUCHBIT>>>
                  <TELL " Pips Besen lehnt im Sägemehl an einem Tischbein.">)>
           <COND (<AND <EQUAL? ,HERE ,WORKSHOP-FLOOR> <IN? ,OIL-CAN ,WORKSHOP-FLOOR> <NOT <FSET? ,OIL-CAN ,TOUCHBIT>>>
                  <FCLEAR ,OIL-CAN ,INVISIBLE>
                  <THIS-IS-IT ,OIL-CAN>
                  <TELL " Darunter steht im Schatten ein winziges Ölkännchen aus Kupfer.">)
                 (<VERB? LOOK-UNDER>
                  <TELL " Es gibt nichts anderes darunter.">)>
           <CRLF>
           <RTRUE>)
          (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,WORKBENCH>>
           <TELL "Die Oberseite der Werkbank ist weit über dem Kopf von Pip. Nichts kann von hier unten darauf gesetzt werden." CR>
           <RTRUE>)
          (<VERB? CLIMB CLIMB-FOO CLIMB-UP>
           <TELL "Pip krabbelt das geschnitzte Bein der Werkbank hoch, benutzt Schubladengriffe und Holzgelenke als Halter. Endlich fängt eine Hand die Tischplatte. Pip schwingt über den Rand und landet zwischen Locken von Zedernspäne." CR>
           <GOTO ,WORKBENCH-TOP>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Klopfen, Klopfen. Niemand antwortet, aber eine Locke der Zeder rasiert von oben nach unten und landet auf Pips Hut." CR>)
          (<VERB? SMELL>
           <TELL "Die Werkbank riecht nach Zeder, Leim und Großvaters Pfefferminzen. Es riecht nach jedem guten Abend, an den sich Pip erinnern kann." CR>)
          (<VERB? RUB>
           <TELL "Die geschnitzten Beine sind glatt getragen, mit kleinen Dellen genau richtig für Pips Hände und Stiefel. Großvater sagte immer, Pip kletterte besser als ein Eichhörnchen." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Pip drückt mit all seiner Macht. Die Werkbank ist so groß wie ein Haus zu Pip, und es bewegt nicht ein Haar." CR>)>>

<ROUTINE OIL-CAN-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Eine winzige Kupferdose, nicht größer als Pips Daumen. Sie ist etwa halb voll. Auf dem Etikett steht: \"Tolliver's Finest - For Squeaks and Stiff Joints.\"" CR>)
          (<VERB? SHAKE>
           <TELL "Die Pfeife schüttelt die Dose sanft. Öl schwappt drinnen - genug für ein paar Anwendungen." CR>)
          (<VERB? SMELL>
           <TELL "Das Öl riecht warm und nussig, wie geröstete Samen. Es ist der Geruch von quietschenden Dingen, die wieder ruhig gemacht werden." CR>)
          (<VERB? RUB>
           <TELL "Pip poliert das Kupfer mit einer Hülle, bis es wie ein neuer Penny glänzt. Pip kann eine winzige, gestreckte Reflexion seines eigenen Gesichts sehen." CR>)
          (<VERB? OPEN>
           <TELL "Pip dreht die kleine Kappe. Ein goldener Tropfen leuchtet am Ausguss. Pip schraubt die Kappe wieder auf - besser für etwas Steifes und Rostiges aufbewahren." CR>)>>

<ROUTINE SAWDUST-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Weiches goldenes Sägemehl bedeckt die Dielen. Es riecht nach Zeder und altem Holz. Pfeife würde es an jedem anderen Abend fegen, aber heute Abend gibt es wichtigere Dinge." CR>)
          (<VERB? TAKE>
           <TELL "Das Sägemehl rutscht durch Pips Finger. Es gibt nicht genug zu tragen." CR>)
          (<VERB? SMELL>
           <TELL "Pfeife atmet ein. Zeder, süß und scharf. Pfeife niest - achoo! - und eine kleine goldene Wolke bläst auf." CR>)
          (<VERB? KICK PLAY>
           <TELL "Pip wirft das Sägemehl hoch und es regnet im Lampenlicht glitzernd herunter. Für einen Moment fühlt es sich an wie eine gewöhnliche Nacht." CR>)
          (<VERB? RUB SEARCH>
           <TELL "Das Sägemehl ist weich und warm unter den Händen von Pip. Pip findet einen gebogenen Heftkleber und eine Bleistiftrasur und nichts weiter." CR>)>>

<ROUTINE PET-DOOR-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Eine kleine Haustiertür wird in den Boden der Haupttür der Werkstatt geschnitten. Es ist genau die richtige Größe für einen Werkstattzwerg - oder ein Fuchsspielzeug. Mondlicht und kalte Luft sickern durch die Klappe." CR>)
          (<VERB? OPEN>
           <TELL "Die Haustiertürklappe schwingt frei. Sie ist gerade so breit, dass Pip in die verschneite Nacht schlüpfen kann." CR>)
          (<VERB? PUSH>
           <TELL "Die Klappe schwingt mit einem weichen Klack aus. Ein Hauch eisiger Luft und drei Schneeflocken wehen um Pips Stiefel herum." CR>)
          (<VERB? KNOCK>
           <TELL "Tock, tock. Die Klappe klappert. Niemand klopft zurück - nur der Wind." CR>)
          (<VERB? LISTEN>
           <TELL "Durch die Klappe hört Pip den Wind die Gasse hinunter seufzen und, weit weg, die langsame Zecke des Glockenturms." CR>)>>

<ROUTINE SWEEP-BROOM-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Pips winziger Besen hat Borsten getragen und einen Griff glatt vom Gebrauch. Es war eines der ersten Dinge, die Tolliver jemals für seinen Lehrling gemacht hat." CR>)
          (<VERB? SMELL>
           <TELL "Der Besen riecht nach Sägemehl und Stroh und ein wenig nach Großvaters Pfeife." CR>)
          (<VERB? RUB>
           <TELL "Der Griff wird an zwei Stellen glatt getragen, genau dort, wo Pips Hände ihn immer halten." CR>)
          (<VERB? SHAKE>
           <TELL "Die Pfeife schüttelt den Besen. Ein Hauch goldenen Sägemehls fällt von den Borsten wie Schnee." CR>)>>

<ROUTINE CLOCK-FACE-F ()
    <COND (<VERB? THROUGH CLIMB-FOO CLIMB-UP>
           <COND (,STUDY-ACCESS
                  <TELL "Pip schlüpft hinter die offene Uhr und steigt die schmale Treppe hinauf." CR>
                  <GOTO ,TOLLIVER-STUDY>)
                 (T
                  <TELL "Die Uhr steht bündig an der Wand. Es gibt noch keinen Weg dahinter." CR>)>
           <RTRUE>)
          (<VERB? EXAMINE>
           <TELL "Eine alte Kuckucksuhr hängt an der Werkstattwand. Sie tickt sanft - ein ruhiges, beruhigendes Geräusch. Die Zeiger zeigen, dass es fast Mitternacht ist.">
           <COND (<AND ,KEY-FOUND <NOT ,STUDY-ACCESS>>
                  <TELL " Jetzt, da Pip den Schlüssel hat, scheint die Uhr mit größerer Dringlichkeit zu ticken. Sein Zwilling im Dachboden weiß vielleicht, wie man ihn freigibt.">)>
           <COND (,STUDY-ACCESS
                  <TELL " Die Uhr ist aufgeschwenkt und zeigt eine schmale Treppe, die in das Arbeitszimmer führt.">)>
           <TELL CR>)
          (<VERB? LISTEN>
           <TELL "Pip drückt ein Ohr an die Uhr. Tick, tick, tick -- stetig wie ein Herzschlag. Unterhalb kommt ein weiterer Rhythmus, tiefer und weiter weg, wie ein zweites Herz unter der Werkstatt." CR>)
          (<VERB? KNOCK>
           <COND (,STUDY-ACCESS
                  <TELL "Pip klopft an das Gehäuse der offenen Uhr. Das Geräusch spiegelt die schmale Treppe dahinter wider." CR>)
                 (T
                  <TELL "Tock, tock. Das Gehäuse klingt seltsam hohl, als ob hinter der Wand ein leerer Raum wäre. Die kleine Kuckuckstür bleibt geschlossen." CR>)>)
          (<VERB? PUSH MOVE OPEN>
           <COND (,STUDY-ACCESS
                  <TELL "Die Uhr ist schon aufgeschwenkt. Schmale Treppen führen ins Arbeitszimmer." CR>)
                 (T
                  <TELL "Pip drückt und zieht, aber die Uhr wird an der Wand festgehalten. Irgendetwas muss sie irgendwo geschlossen halten." CR>)>)
          (<VERB? RUB>
           <TELL "Das Holz ist mit winzigen Eichenblättern geschnitzt. Pips Finger finden eine kleine Ausrüstung zwischen ihnen geschnitzt - Großvaters Markierung." CR>)
          (<VERB? WIND SPIN>
           <TELL "Diese Uhr tickt von selbst und hat kein Wickelloch, das Pip finden kann. Ihre Zwillinge im Lagerboden sind die mit einem Wickelloch." CR>)>>

<ROUTINE KEY-STRING-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein ausgefranstes Stück Schnur, das einmal benutzt wurde, um den Werkstattschlüssel aufzuhängen. Die Enden werden gekaut - durch kleine scharfe Zähne, so wie es aussieht." CR>)
          (<VERB? SMELL>
           <TELL "Pip schnuppert an der Schnur. Es riecht nach Schnee und etwas Wildem und Pelzigem. Ein Fuchs, sicher." CR>)
          (<VERB? RUB>
           <TELL "Pip läuft die Saite zwischen zwei Fingern. Das gekaute Ende ist noch ein wenig feucht." CR>)>>

<ROUTINE LOFT-LADDER-F ()
    <COND (<VERB? CLIMB CLIMB-FOO CLIMB-UP>
           <COND (,LADDER-OILED
                  <TELL "Pip stellt die Klappleiter auf und klettert ihre breiten Holzsprossen zum Dachboden hinauf." CR>
                  <GOTO ,STORAGE-LOFT>)
                 (T
                  <TELL "Die Leiter wird nicht steigen. Sein rostiger Hebemechanismus braucht zuerst Öl." CR>)>
           <RTRUE>)
          (<VERB? OIL> <V-OIL>)
          (<VERB? EXAMINE>
           <COND (,LADDER-OILED
                  <TELL "Eine faltbare Holzleiter mit breiten, rohrgroßen Sprossen. Mit ihrem geölten Mechanismus steigt sie glatt an der Kuckucksuhr vorbei zum Lagerboden." CR>)
                  (T
                   <TELL "Die Leiter klappt gegen die Wand unter der Kuckucksuhr. Ihr Hebemechanismus ist massiv verrostet. Ein Tropfen Öl könnte sie befreien." CR>)>)
          (<VERB? PUSH MOVE>
           <COND (,LADDER-OILED
                  <TELL "Die Leiter schwingt so leicht auf und ab wie eine Tür. Sie ist bereit zu klettern." CR>)
                 (T
                  <TELL "Die Leiter schaudert und knarrt, aber der rostige Mechanismus hält sie fest an der Wand." CR>)>)
          (<VERB? KNOCK RUB>
           <TELL "Die breiten Sprossen bestehen aus guter Eiche, warm und glatt. Großvater baute sie breit genug, damit ein Gnom mit beiden Stiefeln aufstehen konnte." CR>)>>

<ROUTINE LADDER-MECH-F ()
    <COND (<VERB? OIL> <V-OIL>)
          (<VERB? EXAMINE>
           <COND (,LADDER-OILED
                  <TELL "Der Eisenhebemechanismus ist jetzt gut geölt. Er bewegt sich frei, so dass die Loftleiter steigen kann." CR>)
                 (T
                  <TELL "Der rostige Eisenhebemechanismus ist mit Rost eingefroren. Er braucht Öl - dringend." CR>)>
           <RTRUE>)
          (<VERB? TURN>
           <COND (,LADDER-OILED
                  <TELL "Der Mechanismus dreht sich glatt unter den Händen von Pip. Die Klappleiter steigt zum Dachboden hin an." CR>)
                 (T
                  <TELL "Das Rohr spannt sich gegen den Mechanismus, aber es ist fest verrostet. Das Eisen braucht zuerst Öl." CR>)>
           <RTRUE>)
          (<VERB? RUB>
           <COND (,LADDER-OILED <TELL "Das Eisen ist jetzt glatt und glänzend mit Öl. Pip wischt sich die Finger an seiner Schürze ab." CR>)
                 (T <TELL "Rostflocken kommen an Pips Fingern weg, orange wie Karottenschale." CR>)>)
          (<VERB? KICK KNOCK>
           <COND (,LADDER-OILED <TELL "Der Mechanismus klingelt wie eine kleine Glocke und funktioniert reibungslos weiter." CR>)
                 (T <TELL "Ein Rostschauer fällt, aber der Mechanismus bleibt stecken. Er braucht Öl, nicht Tritte." CR>)>)>>

; === TOOL-BENCH OBJECT HANDLERS ===

"What Pip can show a toy to ask about Grandfather Tolliver: his name, his
coat, and the pages in his handwriting."

<ROUTINE TOLLIVER-TOPIC? (OBJ)
    <OR <EQUAL? .OBJ ,TOPIC-TOLLIVER ,TOLLIVER-COAT ,LETTER>
        <EQUAL? .OBJ ,TOLLIVER-JOURNAL ,STUDY-JOURNAL>>>

<ROUTINE BERTRAND-F ()
    <COND (<VERB? PLAY>
           <COND (,BERTRAND-WOUND
                  <TELL "\"Spielen Sie? Ein Kapitän ist im Dienst!\" sagt Bertrand. Dann marschiert er sowieso drei kluge Schritte auf und ab der Bank, nur um Pip zu zeigen, wie es gemacht wird." CR>)
                 (T <TELL "Pip versucht ein Spiel mit Soldaten, aber der gefrorene Kapitän kann nicht einmal blinzeln. Er muss sich zuerst winden." CR>)>)
          (<VERB? WIND> <V-WIND>)
          (<VERB? EXAMINE>
           <COND (,BERTRAND-WOUND
                  <TELL "Hauptmann Bertrand von der Nussknackerbrigade steht aufmerksam und strahlt positiv Selbstwert aus. Sein Kiefer, der jetzt voll funktionsfähig ist, ist in etwas eingeklemmt, was er wahrscheinlich als würdevollen Ausdruck betrachtet. Der Weg zur Arbeitsplatte ist frei." CR>)
                 (T
                  <TELL "Ein gemalter hölzerner Nussknacker steht gefroren, einen Fuß hoch. Sein Kiefer ist festgeklemmt - ob in einer Grimasse oder einem Lächeln, das ist schwer zu sagen.">
                  <COND (<IN? ,BERTRAND-KEY ,TOOL-BENCH>
                         <TELL " Es gibt einen winzigen Messing-Windungsschlüssel in seinem Rücken.">)
                        (T
                         <TELL " Die Wickelbuchse in seinem Rücken ist leer.">)>
                  <CRLF>)>)
          (<VERB? PUSH>
           <COND (,BERTRAND-WOUND
                  <TELL "Kapitän Bertrand weiß es nicht zu schätzen, gedrängt zu werden, er starrt Pip an, tritt aber trotzdem zur Seite." CR>)
                 (T
                  <TELL "Bertrand ist viel zu schwer zum Drücken. Außerdem möchte Pip niemals unhöflich zu einem Nussknacker sein." CR>)>)
          (<VERB? TALK-TO ASK TELL>
           <COND (,BERTRAND-WOUND
                  <COND (<OR <EQUAL? ,PRSI ,WORKSHOP-KEY ,TOPIC-KEY> <EQUAL? ,PRSI ,KEY-HOOK ,KEY-STRING>>
                         <TELL "„Der Schlüssel des Meisters? Aus dem Haken gegangen, bemerkte ich. Sehr unregelmäßig. Ich hätte mich selbst untersucht, aber...“ Er gestikuliert an seinen Holzbeinen. „Begrenzte Beweglichkeit, fürchte ich.“" CR>)
                        (<EQUAL? ,PRSI ,BERTRAND-KEY>
                         <TELL "\"Mein Schlüssel zum Aufwickeln! Bewahren Sie ihn auf, kleiner Lehrling. Ein Kapitän ist nur so gut wie sein Frühling, und der Großvater ist nicht hier, um mich um sechs zu wickeln.\"" CR>)
                        (<EQUAL? ,PRSI ,HEART-MECH>
                         <TELL "\"Das Herz braucht Gesellschaft, wenn es schlägt\", sagt Bertrand. \"Großvater hat immer ein Spielzeug daneben gelegt, nachdem er es aufgewickelt hat.\"" CR>)
                        (<TOLLIVER-TOPIC? ,PRSI>
                         <TELL "„Der Großvater? Feinster Spielzeugmacher in drei Landkreisen. Er verletzte mich selbst, jeden Abend um sechs. Seine Stimme wird weicher. „Er ist heute Abend nicht heruntergekommen. Ich bin ... besorgt." CR>)
                        (T
                         <TELL "„Ich bin Kapitän Bertrand von der Nussknackerbrigade. Geben Sie Ihr Geschäft an, kleiner Lehrling.“ Er grüßt und kippt dann seinen bemalten Hut in Richtung der gestapelten Bücher. „Die Arbeitsplatte ist offen für Inspektionen.“" CR>)>)
                  (T
                   <TELL "Sein gemalter Mund bleibt festgeklemmt. Er sieht aus, als hätte er viel zu sagen, wenn nur jemand ihn aufziehen würde." CR>)>)
          (<VERB? KNOCK>
           <COND (,BERTRAND-WOUND
                  <TELL "Pip klopft höflich an Bertrands Holzkiste. „Gehen Sie ein!“ bellt er, dann sieht er verwirrt aus. „Nein, warte. So funktionieren Brustkorbs nicht.“" CR>)
                 (T
                  <TELL "Pip klopft an die Brust des Nussknackers. Tock, tock - Massivholz. Seine gemalten Augen blinzeln nicht einmal." CR>)>)
          (<VERB? RUB>
           <COND (,BERTRAND-WOUND
                  <TELL "Pip glättet Bertrands bemalten Mantel. „Danke, Lehrling“, sagt er steif. „Ein Kapitän muss im Dienst sein Bestes geben.“" CR>)
                 (T
                  <TELL "Bertrands Farbe ist kühl und glänzend. Sein hölzerner Arm steckt fest in einem Gruß, der nie ganz fertig ist." CR>)>)
          (<VERB? KISS>
           <COND (,BERTRAND-WOUND
                  <TELL "Pip küsst Bertrands gemalte Wange. Sein Gesicht dreht sich, wenn möglich, noch röter. \"Am unregelmäßigsten\", murmelt er, aber sein Schnurrbart zuckt vor Vergnügen." CR>)
                 (T
                  <TELL "Pip gibt dem gefrorenen Nussknacker einen Kuss auf seine gemalte Wange. Nichts passiert. Küsse funktionieren in Geschichten, aber Nussknacker müssen aufgewickelt werden." CR>)>)
          (<VERB? KICK ATTACK>
           <TELL "Pip würde niemals ein Spielzeug treten, nicht einmal ein pompöses. Großvater sagt immer, Spielzeug sei zum Lieben, nicht zum Schlagen." CR>)>>

<ROUTINE BERTRAND-KEY-F ()
    <COND (<VERB? SPIN>
           <COND (<AND <EQUAL? ,HERE ,TOOL-BENCH> <IN? ,BERTRAND ,TOOL-BENCH>> <PERFORM ,V?WIND ,BERTRAND>)
                 (T <TELL "Pip rollt den Schlüssel zwischen zwei Fingern. Seine quadratische Spitze passt in die Steckdose in Bertrands Rücken." CR>)>)
          (<VERB? EXAMINE>
           <COND (<IN? ,BERTRAND-KEY ,TOOL-BENCH>
                  <TELL "Ein winziger Messingschlüssel ragt aus dem Rücken des Nussknackers. Seine kleinen Flügel sind für Pips Finger gemacht; eine gute Windung würde den Kapitän wecken." CR>)
                  (T
                   <TELL "Ein winziger Messingschlüssel. Es ist die genaue Größe, um einen Nussknacker aufzuwickeln - oder irgendein anderes Uhrwerkspielzeug." CR>)>)
          (<VERB? RUB>
           <TELL "Die kleinen Messingflügel sind glatt und warm, poliert von jahrelangen Fingern des Großvaters, die Bertrand jeden Abend um sechs Uhr umwickeln." CR>)>>

<ROUTINE VARNISH-POT-F ()
    <COND (<VERB? EXAMINE LOOK-INSIDE>
           <TELL "Ein Topf mit Lack, offen gelassen. Der Inhalt ist dick und klebrig geworden - nutzlos für gute Arbeit jetzt. Der Geruch ist schwach süß und chemisch." CR>)
          (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,VARNISH-POT>>
           <TELL "Alles, was in diesen klebrigen Lack fällt, würde nie sauber herauskommen. Pip denkt besser darüber nach." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Pfeife schnüffelt, und seine Nase faltet ganz von selbst. Der Lack riecht süß und scharf auf einmal, wie verbrannter Zucker und Kiefern." CR>)
          (<VERB? RUB>
           <TELL "Pip tupft einen Finger auf die Oberfläche. Es kommt mit einer langen, klebrigen Schnur davon. Yuck! Pip wischt es auf der Bank ab." CR>)>>

<ROUTINE TOOL-RACK-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Großvater schnitt eine Kerbe für jedes Werkzeug.">
           <COND (<AND <IN? ,TOY-CHISELS ,TOOL-BENCH> <FSET? ,TOY-CHISELS ,NDESCBIT>> <TELL " Winzige Meißel hängen in einer Reihe.">)>
           <COND (<AND <IN? ,TOY-FILES ,TOOL-BENCH> <FSET? ,TOY-FILES ,NDESCBIT>> <TELL " Die Nadelfiles teilen sich eine Kerbe.">)>
           <COND (<AND <IN? ,DETAIL-HAMMER ,TOOL-BENCH> <FSET? ,DETAIL-HAMMER ,NDESCBIT>> <TELL " Der Hammer eines Juweliers hängt an seinem Kopf.">)>
           <TELL " Ein offener Lacktopf steht unter dem Rack." CR>)
          (<VERB? KNOCK MOVE>
           <TELL "Das Rohr klopft an das Gestell. Die winzigen Werkzeuge schwingen und jingeln gegeneinander wie kleine silberne Glocken." CR>)
          (<VERB? RUB>
           <TELL "Jede Kerbe ist in der winzigen Bleistiftschrift des Großvaters gekennzeichnet, so dass jedes Werkzeug immer an den gleichen Ort nach Hause geht." CR>)>>

<ROUTINE MAKESHIFT-STEPS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Von dort aus kann Pip den Sitz eines alten Stuhls erreichen, dann drei breite Reparaturbücher klettern, die flach gegen den Rücken gestapelt sind. Der letzte Schritt erreicht die Arbeitsplatte, ohne zu wackeln oder zu überhängen.">
           <COND (<NOT ,BERTRAND-WOUND>
                  <TELL " Der gefrorene Nussknacker steht direkt in der Mitte des Stuhlsitzes.">)>
           <CRLF>
           <RTRUE>)
          (<VERB? CLIMB CLIMB-FOO CLIMB-UP>
           <COND (,BERTRAND-WOUND
                  <TELL "Pip klettert von der Kiste auf den Stuhl, steigt vorsichtig die breiten Bücher hinauf und zieht sich auf die Arbeitsplatte." CR>
                  <GOTO ,COUNTERTOP>)
                 (T
                  <TELL "Kapitän Bertrands gefrorene Holzstiefel versperren den Stuhlsitz. Das Rohr kann die Bücher nicht erreichen, bis es sich bewegt." CR>)>
           <RTRUE>)
          (<VERB? PUSH MOVE>
           <TELL "Die Pfeife lehnt sich an die Kiste. Sie wackelt überhaupt nicht. Großvater baute diese Stufen bis zum Ende." CR>)
          (<VERB? SMELL>
           <TELL "Die alten Reparaturbücher riechen nach Leder und Staub, und die Kiste riecht nach den Äpfeln, die sie einst hielten." CR>)>>
; === WORKBENCH TOP OBJECT HANDLERS ===

<ROUTINE REPAIR-BOOK-F ()
    <COND (<VERB? EXAMINE>
           <COND (,REPAIR-BOOK-OPEN
                  <TELL "Das offene Buch ist eine Miniaturwerkstatt aus Papier: Zahnräder, Treppen, Bänke und Türen, die alle ineinander gefaltet sind. Eine Maus mit einer Öldose steht neben einem mit Bleistift versehenen Weg, der sich zu einem zweiten Herzen unter dem Boden windet." CR>)
                 (T
                  <TELL "Ein riesiges grünes Lederbuch mit zerschlagenen Messingecken. Großvater Tolliver stempelte eine winzige Ausrüstung und Pinsel in das Cover. Pip hat ihn gesehen, wie er Reparaturen darin skizzierte, aber es nie alleine öffnete." CR>)>
           <RTRUE>)
          (<AND <VERB? READ LOOK-INSIDE> ,REPAIR-BOOK-OPEN>
           <TELL "Pip liest den Rand noch einmal. Neben der Maus mit der Ölkanne hat Großvater geschrieben: \"Wenn die Werkstatt ihren Weg verliert, folge dem Ticken unter dem Ticken.\"" CR>
           <RTRUE>)
          (<VERB? OPEN READ LOOK-INSIDE>
           <COND (,REPAIR-BOOK-OPEN
                  <TELL "Das Reparaturbuch ist bereits für Tollivers Papierwerkstatt geöffnet." CR>)
                 (T
                  <TELL "Pip pflanzt beide Stiefel gegen das Buch und hebt. Der Holzdeckel öffnet sich mit einem Hauch von Zedernstaub. Seiten springen aufrecht in kleinen Papierzahnrädern und Treppen. Am Rand hat Großvater eine Maus gezeichnet, die nicht größer als Pip ist und eine Öldose hoch hält wie eine Laterne. Darunter hat er geschrieben: \"Wenn die Werkstatt ihren Weg verliert, folge dem Ticken unter dem Ticken.\"" CR>
                  <SETG REPAIR-BOOK-OPEN T>
                  <FSET ,REPAIR-BOOK ,OPENBIT>
                  <SCORE-UPD 2>)>
           <RTRUE>)
          (<VERB? CLOSE>
           <COND (,REPAIR-BOOK-OPEN
                  <TELL "Die Pfeife senkt die schwere Abdeckung. Die Papierwerkstatt faltet sich ruhig zwischen den Seiten." CR>
                  <SETG REPAIR-BOOK-OPEN <>>
                  <FCLEAR ,REPAIR-BOOK ,OPENBIT>)
                 (T
                  <TELL "Das Reparaturbuch ist bereits geschlossen." CR>)>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Das Buch riecht nach altem Leder, Zedernstaub und Bleistiftspäne, genau wie Großvaters Ärmel." CR>)
          (<VERB? RUB>
           <TELL "Pip zeichnet das winzige Getriebe und den Pinsel auf, der in den Deckel eingeprägt ist. Das Leder ist weich und warm, wie ein beliebter Stiefel." CR>)
          (<VERB? KNOCK>
           <TELL "Daumen, Daumen. Das schwere Cover dröhnt wie eine Trommel. Es ist eine sehr ernste Art von Buch." CR>)>>

<ROUTINE HALF-FINISHED-TOYS-F ()
    <COND (<VERB? EXAMINE LOOK-INSIDE>
           <TELL "Pip läuft zwischen den unvollendeten Erfindungen des Großvaters: ein Segelboot, das auf seinen Mast wartet, ein Zug mit vorsichtigen roten Rädern und eine Holzente, deren fehlendes Rad es geneigt lässt, als ob es zuhören würde. Nichts hier wird weggeworfen. Alles wartet darauf, dass Tolliver zurückkehrt." CR>
           <RTRUE>)
          (<VERB? PLAY>
           <TELL "Pip rollt den Zug in einer kleinen Schleife und lässt die Ente danach watscheln. „Choo-choo! Quack! Die Spielzeuge wachen nicht auf, aber Pip fühlt sich ein bisschen mutiger an." CR>)
          (<VERB? RUB>
           <TELL "Das unfertige Holz ist immer noch rau und wartet auf Großvaters Sandpapier." CR>)>>
; === COUNTERTOP OBJECT HANDLERS ===

<ROUTINE MARZIPAN-F ()
    <COND (<VERB? PLAY>
           <TELL "Marzipan klatscht mit ihren weichen Händen und spielt mit Pip einen Kuchen. Sie hält den Takt perfekt und kichert jedes Mal, wenn Pip verfehlt." CR>)
          (<VERB? EXAMINE>
           <COND (,MARZIPAN-BUTTON
                  <TELL "Die Lumpenpuppe - Marzipan - hat jetzt beide Knopfaugen. Sie sind unpassend, aber irgendwie macht ihr Ausdruck wärmer. Sie summt leise, eine Melodie voller Geheimnisse." CR>)
                 (T
                  <TELL "Eine Lumpenpuppe mit einem Knopfauge und einem genähten Lächeln. Ihr Stoff ist an einigen Stellen geflickt, aber sie wird sorgfältig repariert - Tollivers Handwerk. Sie summt eine weiche, mäandernde Melodie.">
                  <COND (<AND <IN? ,BUTTON ,COUNTERTOP> <NOT <FSET? ,BUTTON ,TOUCHBIT>>> <TELL " Ein Ersatzknopf liegt an ihrem Fuß.">)>
                  <CRLF>)>)
          (<VERB? ASK TELL>
           <COND (,MARZIPAN-BUTTON
                  <COND (<EQUAL? ,PRSI ,NUTMEG ,TOPIC-FOX ,FOOTPRINTS>
                         <TELL "Marzipan singt: \"Foxy, foxy, ganz allein / Kalter als ein Sprungbrett / Gib ihr etwas Warmes und Rotes / Und sie könnte einem Wort vertrauen, das du gesagt hast.\"" CR>)
                        (<OR <EQUAL? ,PRSI ,WORKSHOP-KEY ,TOPIC-KEY> <EQUAL? ,PRSI ,KEY-HOOK ,KEY-STRING>>
                         <TELL "Sie neigt den Kopf und singt: \"Der Schlüssel, der tickt, der Schlüssel, der streichelt / Mit dem Fuchs durch verschneite Blöcke gegangen / Durch die Tür, wo kalte Winde wehen / Das ist, wo Sie gehen müssen.\"" CR>)
                        (T
                         <TELL "Marzipan schaut dich jetzt mit beiden Augen an. Sie singt: \"Hinter der tickenden, tickenden Uhr / Eine Tür, die keinen Schlüssel oder Schloss braucht / Aber kleine Pfoten passen nur zum Riss / Um den versteckten Riegel zurück zu schieben.\"" CR>)>)
                  (T
                   <TELL "Marzipan neigt den Kopf und singt: \"Fuchsfüße, Fuchsfüße, verließen den Laden / Durch die Tür mit einem Hopfen und einem Hopfen / Schlüssel runder Hals und Herz so wund / Finde sie, wo das zerbrochene Spielzeug schnarcht.\"" CR>)>)
          (<VERB? LISTEN>
           <TELL "Die Pip lehnt sich an. Marzipans Brummen hat keine Worte, aber es geht auf und ab wie Schnee, der an einem Fenster vorbei fällt." CR>)
          (<VERB? RUB SQUEEZE>
           <TELL "Pip gibt Marzipan eine Umarmung. Sie ist weich und schlaff und riecht nach Lavendel. Ihr Brummen wird etwas wärmer." CR>)
          (<VERB? KISS>
           <TELL "Pip küsst Marzipans geflickte Wange. Sie kichert - ein winziges Geräusch wie ein Fingerhutrollen - und verbirgt ihr genähtes Lächeln hinter einer Hand." CR>)
          (<VERB? KICK ATTACK>
           <TELL "Pip würde Marzipan nie wehtun. Sie ist eines der beliebtesten Spielzeuge des Großvaters." CR>)>>

<ROUTINE DISPLAY-CASE-F ()
    <COND (<AND <VERB? LOOK-INSIDE SEARCH>
                <FSET? ,DISPLAY-CASE ,OPENBIT>
                <OR <IN? ,TIN-SOLDIER ,DISPLAY-CASE> <IN? ,MUSIC-BOX ,DISPLAY-CASE>>>
           <PERFORM ,V?EXAMINE ,DISPLAY-CASE>
           <RTRUE>)
          (<VERB? EXAMINE>
           <COND (<FSET? ,DISPLAY-CASE ,OPENBIT>
                  <TELL "Die Glasvitrine ist geöffnet.">
                  <COND (<OR <IN? ,TIN-SOLDIER ,DISPLAY-CASE> <IN? ,MUSIC-BOX ,DISPLAY-CASE>>
                         <TELL " Darin siehst du">
                         <COND (<IN? ,TIN-SOLDIER ,DISPLAY-CASE> <TELL " einen tapferen Zinnsoldaten">)>
                         <COND (<AND <IN? ,TIN-SOLDIER ,DISPLAY-CASE> <IN? ,MUSIC-BOX ,DISPLAY-CASE>> <TELL " und">)>
                         <COND (<IN? ,MUSIC-BOX ,DISPLAY-CASE> <TELL " eine silberne Musikbox">)>
                         <TELL ".">)
                        (T
                         <TELL " Sie ist leer.">)>
                  <TELL CR>)
                 (T
                  <TELL "Eine staubige Glasvitrine.">
                  <COND (<OR <IN? ,TIN-SOLDIER ,DISPLAY-CASE> <IN? ,MUSIC-BOX ,DISPLAY-CASE>>
                         <TELL " Durch das Glas können Sie sehen">
                         <COND (<IN? ,TIN-SOLDIER ,DISPLAY-CASE> <TELL " Ein Zinnsoldat">)>
                         <COND (<AND <IN? ,TIN-SOLDIER ,DISPLAY-CASE> <IN? ,MUSIC-BOX ,DISPLAY-CASE>> <TELL " und">)>
                         <COND (<IN? ,MUSIC-BOX ,DISPLAY-CASE> <TELL " eine silberne Musikbox">)>
                         <TELL ".">)>
                  <TELL " Das Gehäuse hat einen kleinen Messingverschluss." CR>)>)
          (<AND <VERB? OPEN>
                <NOT <FSET? ,DISPLAY-CASE ,OPENBIT>>>
           <FSET ,DISPLAY-CASE ,OPENBIT>
           <TELL "Pip öffnet die Vitrine.">
           <COND (<IN? ,TIN-SOLDIER ,DISPLAY-CASE> <TELL " Der Zinnsoldat steht auf der Hut.">)>
           <COND (<IN? ,MUSIC-BOX ,DISPLAY-CASE> <TELL " Die silberne Musikbox ist in Reichweite.">)>
           <CRLF>
           <RTRUE>)
           (<AND <VERB? OPEN>
                 <FSET? ,DISPLAY-CASE ,OPENBIT>>
           <TELL "Die Vitrine ist bereits geöffnet." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Tink, tink. Das Glas klingelt weich">
           <COND (<IN? ,TIN-SOLDIER ,DISPLAY-CASE> <TELL ", und der Zinnsoldat im Inneren scheint etwas gerader zu stehen">)>
           <TELL "." CR>)
          (<VERB? RUB>
           <TELL "Pip wischt einen sauberen Streifen durch den Staub mit einer Hülle. Jetzt ist er staubig und das Glas leuchtet." CR>)>>

<ROUTINE TIN-SOLDIER-F ()
    <COND (<VERB? PLACE-HEART> <V-PLACE-HEART>)
          (<VERB? EXAMINE>
           <TELL "Ein tapferer Zinnsoldat, in leuchtend rot und blau gemalt. Auf seinem Bajonett ist ein Rostfleck, aber seine gemalten Augen sind ruhig. Er steht aufmerksam da, als ob er auf Befehle warten würde." CR>)
          (<AND <VERB? PLAY RUB KNOCK> <IN? ,TIN-SOLDIER ,DISPLAY-CASE> <NOT <FSET? ,DISPLAY-CASE ,OPENBIT>>>
           <TELL "Der Zinnsoldat steht hinter dem Glas. Pips Finger quietschen nur an der Vorderseite der Vitrine." CR>)
          (<VERB? PLAY>
           <TELL "„Links, rechts, links, rechts! Pip marschiert den Zinnsoldat über die Arbeitsplatte. Er ist schwerer als er aussieht und sehr ruhig auf den Füßen." CR>)
          (<VERB? RUB>
           <TELL "Die Pfeife reibt die Roststelle am Bajonett, sie kommt nicht ab, aber die Dose erwärmt sich schnell in Pips Händen." CR>)
          (<VERB? KNOCK>
           <TELL "Die Pfeife klopft an den Zinnhut des Soldaten. Ting! Es klingt hell und mutig, wie ein winziges Horn." CR>)>>

<ROUTINE MUSIC-BOX-F ()
    <COND (<VERB? SPIN> <V-WIND>)
          (<VERB? WIND> <V-WIND>)
          (<VERB? PLACE-HEART> <V-PLACE-HEART>)
          (<VERB? EXAMINE>
           <COND (<AND <IN? ,MUSIC-BOX ,WORKSHOP-HEART> <NOT <FSET? ,MUSIC-BOX ,TAKEBIT>>>
                  <TELL "Pip beobachtet, wie sich die Kurbel von selbst dreht. Jedes Mal, wenn das Herz tickt, zupft ein kleiner Messingzahn die nächste Note." CR>)
                 (,MUSIC-BOX-PLAYED
                  <TELL "Eine silberne Musikbox. Ihre Kurbel wurde kürzlich gedreht, und das Echo ihrer Melodie scheint noch zu verweilen." CR>)
                  (T
                   <TELL "Eine kleine silberne Musikbox mit einer winzigen Kurbel an der Seite. Es sieht so aus, als würde sie eine Melodie spielen, wenn sie verletzt wäre." CR>)>)
          (<AND <VERB? LISTEN RUB> <IN? ,MUSIC-BOX ,DISPLAY-CASE> <NOT <FSET? ,DISPLAY-CASE ,OPENBIT>>>
           <TELL "Die Musikbox sitzt still hinter dem Glas. Pip drückt seine Nase auf den Koffer, kann ihn aber nicht berühren." CR>)
          (<VERB? LISTEN>
           <COND (<AND <IN? ,MUSIC-BOX ,WORKSHOP-HEART> <NOT <FSET? ,MUSIC-BOX ,TAKEBIT>>>
                  <TELL "Das Schlaflied spielt weiter und weiter und hält Zeit mit dem großen Herzen." CR>)
                 (,MUSIC-BOX-PLAYED
                  <TELL "Die Melodie hat aufgehört, aber Pip kann es immer noch summen. Großvaters Schlaflied ist schwer zu vergessen." CR>)
                 (T
                  <TELL "Pip hält den Kasten an ein Ohr. Stille -- aber irgendwo drinnen wartet eine kleine Feder darauf zu singen." CR>)>)
          (<VERB? RUB>
           <TELL "Die Pfeife poliert den silbernen Deckel. Unter dem Staub erscheinen winzige eingravierte Schneeflocken." CR>)>>

<ROUTINE SHOP-WINDOW-F ()
    <COND (<VERB? EXAMINE LOOK-THROUGH>
           <TELL "Durch das frostige Schaufenster kann Pip die schneebedeckte Straße draußen sehen. Das Gesicht des Uhrturms ist blass im Mondlicht und der Schnee ist tiefer als Pip hoch.">
           <COND (<L? ,TICK-COUNT 31>
                  <TELL " Der Himmel ist jetzt merklich heller. Die Morgendämmerung nähert sich.">)>
           <TELL CR>)
          (<VERB? RUB>
           <TELL "Pip reibt mit seinem Ärmel ein rundes Guckloch in den Frost. Draußen driften die Schneeflocken so langsam an den Straßenlaternen vorbei wie Federn." CR>)
          (<VERB? KNOCK>
           <TELL "Klopfen, Klopfen, Klopfen. Das kalte Glas klappert ein wenig in seinem Rahmen. Auf der Straße schaut niemand nach oben." CR>)
          (<VERB? OPEN>
           <TELL "Das Fenster ist zugemalt und viel zu groß für Pip. Der Weg nach draußen ist die Haustiertür auf dem Werkstattboden." CR>)>>

<ROUTINE TOY-BUTTON-F ()
    <COND (<VERB? GIVE-TO> <V-GIVE-TO>)
          (<VERB? PLACE-HEART> <V-PLACE-HEART>)
          (<VERB? EXAMINE>
           <TELL "Ein Ersatz-Schwarzknopf, genau die richtige Größe für das fehlende Auge einer Puppe. Es ist glatt und leicht warm, als ob jemand es gehalten hätte." CR>)
          (<VERB? RUB>
           <TELL "Pip reibt den Knopf, bis er scheint. In ihm sieht Pip eine winzige runde Reflexion - und hinter ihm sieht die Lumpenpuppe ein Auge, das hoffentlich zuschaut." CR>)
          (<VERB? SPIN>
           <TELL "Pip dreht den Knopf auf der Arbeitsplatte. Es wirbelt wie eine winzige Oberseite, wackelt und fällt mit einem Klick flach." CR>)>>

; === STORAGE-LOFT OBJECT HANDLERS ===

<ROUTINE RELEASE-STUDY-LATCH ()
    <COND (,STUDY-ACCESS <RFALSE>)
          (<G? ,NUTMEG-TRUST 0>
           <TELL "Plötzlich tritt Nutmeg aus dem Schatten. „Ich kann ihn erreichen“, sagt sie leise. „Ich kenne den Weg. Ich bin dem alten Mann einmal gefolgt, als er nach oben ging.“ Sie schlüpft hinter Old Tick und greift nach einem versteckten Riegel. Von unten antwortet ein leises Klicken. „Die andere Uhr“, flüstert sie. „Auf dem Werkstattboden. Sie ist aufgeschwungen. Dahinter liegt die Treppe zum Arbeitszimmer. Dort ist er hingegangen.“" CR>
           <SETG STUDY-ACCESS T>
           <SCORE-UPD 5> <RTRUE>)
          (<AND <EQUAL? ,NUTMEG-TRUST -1>
                <IN? ,TIN-SOLDIER ,WINNER>>
           <TELL "Ohne Nutmegs Hilfe improvisiert Pip. Das Bajonett des Zinnsoldats greift den Riegel hinter Old Tick. Ein Klick antwortet aus der Werkstatt unten: Die andere Uhr ist aufgeschwenkt und enthüllt die Studientreppe." CR>
           <SETG STUDY-ACCESS T>
           <SCORE-UPD 5> <RTRUE>)>>

<ROUTINE OLD-TICK-F ()
    <COND (<VERB? PLAY>
           <COND (,OLD-TICK-HEARD
                  <TELL "Pip spielt Peekaboo mit dem kleinen Holzvogel. Er taucht heraus, sagt \"Kuckuck!\", und taucht wieder ein, sehr zufrieden mit sich selbst." CR>)
                 (T <TELL "Pip kitzelt die gemeißelten Blätter der Uhr, aber nichts passiert. Die alte Uhr braucht Windung, bevor sie spielen kann." CR>)>)
          (<VERB? OPEN PUSH>
           <COND (,STUDY-ACCESS <TELL "Der Riegel ist oben. Die Studientreppen sind hinter der anderen Uhr unten offen." CR>)
                 (<AND ,OLD-TICK-HEARD <RELEASE-STUDY-LATCH>> <RTRUE>)
                 (<NOT ,OLD-TICK-HEARD> <TELL "Der Vogel schläft hinter seiner Tür. Wind Old Tick, um ihn zu wecken." CR>)
                 (T <TELL "Das Rohr rutscht mit einer Hand hinter die Uhr. Die Lücke ist zu schmal, um den Riegel zu erreichen. Eine kleine Fuchspfote könnte passen." CR>)>)
          (<VERB? WIND SPIN> <V-WIND>)
          (<VERB? EXAMINE>
           <COND (,OLD-TICK-HEARD
                  <TELL "Die alte Kuckucksuhr ist jetzt wach. Ihre Hände bewegen sich stetig, und der kleine Holzvogel schaut mit leuchtend lackierten Augen aus seiner Tür. Er hat die Luft von etwas sehr Altem und sehr Geduldigem." CR>)
                 (T
                  <TELL "Eine alte Kuckucksuhr, der Zwilling des einen unten. Sie ist staubig und still, ihre Hände sind um fünf vor Mitternacht eingefroren. Seltsam - sie scheint darauf zu warten, dass Pip etwas tut." CR>)>)
           (<VERB? ASK TELL>
            <COND (<AND ,OLD-TICK-HEARD
                        <TOLLIVER-TOPIC? ,PRSI>>
                   <TELL "Der Holzvogel des alten Tick neigt den Kopf. „Der Spielzeugmacher? Ah. Er besuchte mich jede Nacht um Mitternacht. Verwundete mich vorsichtig, immer mit diesem kleinen Lächeln. Er sagte, ich sei sein ältester Freund. In der Nacht, in der er verschwand, kam er früher als gewöhnlich hierher. Er war besorgt - er sagte, der Schlüssel sei, die Macht zu verlieren, dass er das Herz selbst reparieren müsse. Er nahm nichts mit. Nicht sein Mantel. Nicht sein Tee. Seitdem habe ich ihn nicht mehr gesehen." CR>)
                  (<AND ,OLD-TICK-HEARD <NOT ,STUDY-ACCESS>>
                   <TELL "Old Ticks Vogel lehnt sich heraus. „Ein bisschen mehr Windung, Pip. Mein Riegel ist steif, und meine Fuchsfreundin muss mich anrufen hören. Winde mich wieder, wenn du ihr Vertrauen verdient hast." CR>)
                  (,OLD-TICK-HEARD
                   <TELL "Old Ticks Holzvogel taucht auf. „Die Antworten, die Sie suchen, sind bereits in Ihren Taschen, klein. Der Schlüssel, die Freunde, das Herz – Sie haben alles, was Sie brauchen. Jetzt benutzen Sie es." CR>)
                  (T
                   <TELL "Die Uhr bleibt still. Sie scheint auf eine mechanischere Form der Aufmerksamkeit zu warten." CR>)>)
          (<VERB? LISTEN>
           <COND (,OLD-TICK-HEARD
                  <TELL "Pip hört zu. Die Uhr tickt mit einem tiefen, resonanten Ton - fast wie ein Herzschlag. Unterhalb kommt das entfernte Echo eines anderen Mechanismus, irgendwo darunter." CR>)
                 (T
                  <TELL "Pip drückt ein Ohr auf die alte Uhr. Stille. Aber dann - war das eine schwache Zecke? Es ist schwer zu sagen. Die Uhr scheint gewunden zu werden, bevor sie spricht." CR>)>)
          (<VERB? KNOCK>
           <COND (,OLD-TICK-HEARD
                  <TELL "Die Pfeife klopft. Die kleine Tür öffnet sich und der Holzvogel schaut hinaus. \"Wer ist da?\", fragt sie. \"Oh, du bist es. Komm rein - oder besser gesagt, nicht. Hier ist kein Platz.\"" CR>)
                 (T
                  <TELL "Tock, tock. Die kleine Tür des Vogels klappert, bleibt aber geschlossen. Der Vogel drinnen muss fest schlafen." CR>)>)
          (<VERB? RUB>
           <TELL "Die Pip wischt den Staub vom Gesicht der Uhr ab. Unterhalb sind die Zahlen Gold gemalt, und neben den Zwölfen ist ein winziger Fuchs geschnitzt." CR>)>>

<ROUTINE TOY-BOX-F ()
    <COND (<VERB? EXAMINE>
           <COND (<AND <IN? ,TOLLIVER-JOURNAL ,STORAGE-LOFT> <NOT <FSET? ,TOLLIVER-JOURNAL ,TOUCHBIT>>> <TELL "Ein Lederjoch liegt neben der Box. ">)>
           <COND (<FSET? ,TOY-BOX ,OPENBIT>
                  <TELL "Ein staubiger Karton mit der Aufschrift „Broken – For Repair.">
                  <COND (<IN? ,DOLL-ARM ,TOY-BOX>
                         <TELL " Im Inneren liegt ein Porzellanpuppenarm unter anderen zerbrochenen Stücken.">)>
                  <TELL CR>)
                 (T
                  <TELL "Ein staubiger Karton mit der Aufschrift \"Broken -- For Repair\". Die Klappen sind zugeklappt." CR>)>)
           (<AND <VERB? OPEN>
                 <NOT <FSET? ,TOY-BOX ,OPENBIT>>>
            <TELL "Pip öffnet den Karton. Darin liegen kaputte Spielzeugteile: ein Puppenarm aus Porzellan, ein Holzrad und einige Federn. Tolliver wollte sie immer reparieren." CR>
            <FSET ,TOY-BOX ,OPENBIT>
            <RTRUE>)
           (<AND <VERB? OPEN>
                 <FSET? ,TOY-BOX ,OPENBIT>>
            <TELL "Die Box ist bereits geöffnet." CR>
            <RTRUE>)
           (<VERB? SMELL>
            <TELL "Die Schachtel riecht nach altem Karton und Staub, mit einem kleinen Hauch von Klebstoff." CR>)
           (<VERB? RUB>
            <TELL "Pip bläst den Staub vom Etikett. Großvaters Handschrift ist rund und vorsichtig, so wie er auf Pips Geburtstagskarten schreibt." CR>)
           (<VERB? PUSH MOVE>
            <TELL "Das Rohr schiebt den Kasten. Es kratzt über die Bretter und etwas in Rasseln - Federn vielleicht, oder Räder." CR>)>>

<ROUTINE DOLL-ARM-F ()
    <COND (<VERB? PLACE-HEART> <V-PLACE-HEART>)
          (<VERB? EXAMINE>
           <TELL "Ein zarter Porzellanpuppenarm aus Tollivers Reparaturbox. Die Finger sind sanft gerollt, als ob er nach etwas greifen würde. Er behielt sogar dieses kleine zerbrochene Stück; es war es immer noch wert, gerettet zu werden." CR>)
          (<VERB? RUB>
           <TELL "Das Porzellan ist kühl und glatt wie eine Eierschale. Pip hält es sehr vorsichtig." CR>)
          (<VERB? SHAKE>
           <TELL "Pip gibt dem Arm ein kleines Zittern. Die kleine Hand scheint Hallo zu winken." CR>)>>

<ROUTINE TOLLIVER-JOURNAL-F ()
    <COND (<VERB? READ EXAMINE>
           <COND (<NOT ,JOURNAL-READ>
                  <SETG JOURNAL-READ T>
                  <SCORE-UPD 3>)>
           <TELL "Pip öffnet das Lederjournal. Tollivers Handschrift ist ordentlich, wird aber mit jedem Eintrag zitternder. 14. Oktober - \"Der Werkstattschlüssel wird schwächer. Ich muss ihn jetzt öfter aufziehen. Die Magie in dieser Stadt hängt davon ab.\" 20. Oktober - \"Old Tick sagt mir, dass das Herz Aufmerksamkeit braucht. Ich werde heute Abend dafür sorgen.\" 21. Oktober - \"Ich konnte das Herz nicht allein erreichen. Etwas blockiert den Weg. Ich muss einen anderen Weg finden. Das Spielzeug braucht mich. Pip braucht mich.\" Die restlichen Seiten sind leer." CR>)>>

<ROUTINE COBWEBS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Dusty Spinnweben drapieren die Dachsparren wie graue Vorhänge. Sie sind schon lange hier - nichts stört den Staub hier oben. Oder fast nichts." CR>)
          (<VERB? RUB MOVE>
           <TELL "Pip bürstet die Spinnweben beiseite. Sie kleben an seinen Fingern, zeckig und grau, und eine kleine Spinne starrt Pip vom Sparren an, bevor sie Zehenspitzen weggeht." CR>)
          (<VERB? SMELL>
           <TELL "Staub kitzelt Pips Nase. Ah -- ah -- achoo! Die Spinnweben schwanken." CR>)>>

; === SNOWY-ALLEY OBJECT HANDLERS ===

<ROUTINE FOOTPRINTS-F ()
    <COND (<VERB? FOLLOW>
           <COND (<EQUAL? ,HERE ,MAILBOX-CORNER> <DO-WALK ,P?WEST>)
                 (T <DO-WALK ,P?EAST>)>)
          (<VERB? EXAMINE>
           <COND (<EQUAL? ,HERE ,MAILBOX-CORNER>
                  <TELL "Zwei Spuren überlappen sich hier. Der kleine Fuchs kam zum Pfosten, drehte sich um und legte eine Pfote fast genau in ihren eigenen Druck zurück nach Westen. Von dort führen sie nach Süden zum Schrottplatz." CR>)
                 (T
                  <TELL "Winzige Fuchs-Fußabdrücke im Schnee - unverkennbar spielzeuggroß. Sie führen nach Osten durch die Gasse, in Richtung des Uhrenquadrats. Jemand kleiner und schneller kam in diese Richtung, und vor nicht allzu langer Zeit." CR>)>)
          (<VERB? RUB>
           <TELL "Pip kniet und steckt eine Hand in einen Druck. Die Pfote, die es machte, war kaum größer als Pips eigene Handfläche mit vier ordentlichen Zehen." CR>)
          (<VERB? SMELL>
           <TELL "Die Pfeife schnupft den Schnee. Kalt und darunter ein schwacher Geruch von Zedernspäne. Wer auch immer diese Spuren gemacht hat, war irgendwo in der Nähe einer Werkstatt." CR>)>>

<ROUTINE STREETLAMP-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Eine Straßenlaterne -- eigentlich eine Spielzeuglaterne, die an einer Stange montiert ist. Ihre Flamme flackert schwach, aber sie wirft immer noch einen warmen Lichtkreis auf den Schnee. Jemand kümmerte sich genug, um sie leuchten zu lassen." CR>)
          (<VERB? LAMP-ON>
           <TELL "Die Straßenlaterne leuchtet bereits, ihre Flamme brennt schon seit langem." CR>)
          (<VERB? LISTEN>
           <TELL "Die kleine Flamme zischt und knallt, wie jemand, der ein Geheimnis zu schnell flüstert, um es zu verstehen." CR>)
          (<VERB? KNOCK KICK>
           <TELL "Die Flamme springt, flimmert und setzt sich wieder ein." CR>)
          (<VERB? RUB>
           <TELL "Pip wärmt seine kalten Hände auf dem Posten. Es ist nur ein wenig warm, aber es ist besser als nichts in einer Nacht wie dieser." CR>)>>

<ROUTINE SNOW-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Frischer Schnee bedeckt die Kopfsteinpflaster. Er funkelt um die Fuchsabdrücke herum und seine Kälte reicht sogar durch Pips Wollkleidung." CR>)
          (<VERB? TAKE>
           <TELL "Der Schnee schmilzt in Pips winzigen Händen. Es gibt keinen sinnvollen Weg, ihn zu tragen." CR>)
          (<VERB? PLAY>
           <TELL "Die Pfeife rollt einen Schneeball, der nicht größer als eine Erbse ist, und setzt ihn auf einen etwas größeren. Ein sehr kleiner Schneemann für einen sehr kleinen Gnom." CR>)
          (<VERB? KICK>
           <TELL "Pfeife tritt in den Schnee. Es sprüht in einen glitzernden Ventilator - und ein Teil davon geht durch seinen Kragen. Brrr!" CR>)
          (<VERB? RUB>
           <TELL "Der Schnee ist oben weich und unten knusprig. Pips Finger werden rosa vor Kälte." CR>)>>

; === CLOCK-SQUARE OBJECT HANDLERS ===

<ROUTINE CLOCK-TOWER-F ()
    <COND (<VERB? EXAMINE>
           <COND (,TOWER-WOUND
                  <TELL "Der Uhrenturm steht über dem Platz, sein großartiges Gesicht tickt jetzt mit einem langsamen, stetigen Takt. Die Zeit fühlt sich gedehnt an - Pip hat wertvolle zusätzliche Stunden gekauft." CR>)
                  (T
                   <TELL "Der riesige Glockenturm dominiert den Platz. Sein Gesicht zeigt die Stunden bis zum Morgengrauen - jede Zecke seiner großen Hand erinnert daran, dass die Zeit knapp wird. Ein Messingaufwickelmechanismus sitzt an der Basis, zu hoch, als dass Pip alleine reicht." CR>)>)
          (<VERB? LISTEN>
           <COND (,TOWER-WOUND
                  <TELL "TOCK ... ... TOCK. Der Turm tickt jetzt langsam, tief und geduldig, als ob die Zeit selbst beschlossen hat, auf Pip zu warten." CR>)
                 (T
                  <TELL "TOCK. TOCK. TOCK. Die Zecke des Turms ist so tief, dass Pip es in seinen Stiefeln spürt. Es klingt, als ob es in Eile ist." CR>)>)
          (<VERB? WIND SPIN>
           <PERFORM ,V?WIND ,CLOCK-WINDING>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Die Pfeife klopft an den kalten Stein. Der Turm ist viel zu groß, um ihn zu bemerken." CR>)
          (<VERB? RUB>
           <TELL "Die Steine sind rau und eisig. Vor langer Zeit hat jemand ein winziges Herz in der Nähe des Bodens geschnitzt, nur auf Pips Höhe." CR>)>>

<ROUTINE CLOCK-WINDING-DESC-F (RARG)
    <COND (<EQUAL? .RARG ,M-OBJDESC>
           <COND (,TOWER-WOUND
                  <TELL "Der Messingaufwickelmechanismus an der Basis des Uhrturms dreht sich mit einem langsamen, bewussten Rhythmus." CR>)
                 (T
                  <TELL "Am Fuße des Turms ist ein Messingaufwickelmechanismus gerade außer Reichweite." CR>)>
           <RTRUE>)>>

<ROUTINE CLOCK-WINDING-F ()
    <COND (<VERB? SPIN> <V-WIND>)
          (<VERB? WIND> <V-WIND>)
          (<VERB? EXAMINE>
           <COND (,TOWER-WOUND
                  <TELL "Ein kleines Rad fängt einen Zahn, hebt ihn an und lässt ihn fallen. Dieser kleine Tropfen lässt die Zecke vom Quadrat hören." CR>)
                  (T
                   <TELL "Ein Messing-Wickelmechanismus an der Basis des Turms. Er ist einfach unerreichbar - Pip braucht etwas zum Stehen." CR>)>)
          (<VERB? LISTEN>
           <TELL "Innerhalb des Messinggehäuses klicken und wirbeln Gänge, so beschäftigt wie Bienen in einem Bienenstock." CR>)>>

<ROUTINE BAKER-TOY-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein hölzernes Bäckerspielzeug steht im Bäckereifenster, eingefroren im Akt des Knetens von Teig. Sein gemaltes Lächeln ist fröhlich, aber seine Augen sind immer noch - keine Magie mehr in ihm." CR>)
          (<VERB? KNOCK>
           <TELL "Die Pfeife klopft an das Bäckereifenster. Klopfen, Klopfen. Der Bäcker schaut nicht nach oben. Seine Hände bleiben im Holzteig versenkt." CR>)
          (<VERB? SMELL>
           <TELL "Pip drückt seine Nase an das Glas. Sehr schwach riecht das Fenster immer noch nach Zimtbrötchen." CR>)
          (<VERB? RUB>
           <TELL "Das Rohr kann nur das kalte Fenster vor dem Bäcker berühren. Es hinterlässt einen kleinen, nebligen Handabdruck." CR>)>>

<ROUTINE TOY-LAMPS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Blechspielzeuglampen punktieren die Kopfsteinpflaster, ihr Licht schwach und flackernd. Wie alles andere in Wrenfold geht ihnen die Magie aus. Bald werden sie auch dunkel werden." CR>)
          (<VERB? RUB>
           <TELL "Die nächste Lampe ist kaum warm. Ihre winzige Flamme zittert, als wäre sie auch kalt." CR>)
          (<VERB? LISTEN>
           <TELL "Die Lampen fluten leise, wie ein Wasserkocher, der fast aufgegeben hat zu kochen." CR>)
          (<VERB? KICK ATTACK>
           <TELL "Die schlechten Lampen haben schon genug zu kämpfen. Pip lässt sie stehen." CR>)>>

; === MAILBOX-CORNER OBJECT HANDLERS ===

<ROUTINE MAILBOX-F ()
    <COND (<VERB? PLAY>
           <TELL "Pip gibt einen Scheinbrief durch die Klappe. Der Briefkasten klappert glücklich und gibt vor, ihn zu lesen." CR>)
          (<VERB? EXAMINE>
           <TELL "Ein roter Zinnbriefkasten, bemalt mit verblassenden Blumen. Seine Klappe hängt offen wie ein Mund, und hin und wieder zittert er, als ob er versuchen würde zu sprechen.">
           <COND (<AND <IN? ,LETTER ,MAILBOX-CORNER> <NOT <FSET? ,LETTER ,TOUCHBIT>>> <TELL " Ein zerknitterter Umschlag sticht durch den Schnee.">)>
           <COND (<AND <IN? ,SCARF ,MAILBOX-CORNER> <NOT <FSET? ,SCARF ,TOUCHBIT>>> <TELL " Zu seinen Füßen liegt ein Wollschal.">)>
           <CRLF>)
          (<VERB? LOOK-INSIDE>
           <TELL "Im Briefkasten wartet ein Bündel nicht gesendeter Briefe. Sie sind an Spielzeug gerichtet - Einladungen zu Teepartys, Dankesschreiben, eine Buntstiftzeichnung eines Kindes." CR>)
          (<VERB? OPEN>
           <TELL "Die Briefkastenklappe ist bereits geöffnet. Sie hängt lose, wie ein Mund, der zum Sprechen bereit ist." CR>
           <RTRUE>)
          (<VERB? CLOSE>
           <TELL "Pip versucht, die Klappe zu schließen, aber sie schwingt sofort wieder auf - als hätte die Mailbox etwas zu sagen." CR>
           <RTRUE>)
          (<VERB? ASK TELL>
           <COND (<EQUAL? ,PRSI ,NUTMEG ,TOPIC-FOX>
                  <TELL "Der Briefkasten zittert. Seine Klappe bewegt sich: \"F-f-fuchs? Ja. Passierte so. Auf dem Weg zum Schrottplatz, südlich des Platzes. Sie sah ... kalt aus. Kalt und einsam.\"" CR>)
                 (<EQUAL? ,PRSI ,FOOTPRINTS>
                  <TELL "Der Briefkasten zittert. „Spuren im Schnee. Fuchsspuren. Zurück nach Westen zum Platz, dann nach Süden zum Schrottplatz. Armer Schatz. Niemand schreibt ihre Briefe." CR>)
                 (<EQUAL? ,PRSI ,SCARF>
                  <TELL "Die Klappe flattert. \"R-rot. Warm. Es hat die ganze Nacht in meinem Schnee gelegen, und niemand kam dafür zurück. Jemand kalt wäre froh darüber.\"" CR>)
                 (<EQUAL? ,PRSI ,LETTER>
                  <TELL "Die Klappe klappert leise. „Die Hand des alten Spielzeugmachers. Er wollte sie dir schicken, Kleiner. Er hatte es so eilig. Es erreichte nie meinen Platz." CR>)
                 (T
                  <TELL "Der Briefkasten zittert, kann aber keine Worte bilden. Er scheint nur über die Dinge Bescheid zu wissen, die er aus seiner Ecke gesehen hat." CR>)>)
          (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,MAILBOX>>
           <TELL "Der Briefkasten ist vollgestopft mit nicht gesendeten Briefen. Mehr ist nicht möglich." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Pfeife klopft an die rote Dose. „Oh!“, sagt der Briefkasten. „Wer ist da? Oh. Ein Gnom. Hallo, Gnom.“" CR>)
          (<VERB? RUB>
           <TELL "Die Pfeife klopft auf die kalte rote Seite des Briefkastens. Für einen Moment hört sie auf zu zittern, und ihre Klappe gibt ein fröhliches kleines Flattern." CR>)
          (<VERB? KISS>
           <TELL "Pip küsst den Briefkasten auf seine Blechwange. Die Klappe klappert schüchtern. \"Niemand hat mir jemals einen davon gepostet.\"" CR>)>>

<ROUTINE LETTER-F ()
    <COND (<VERB? READ EXAMINE>
           <COND (<NOT ,LETTER-READ>
                  <SETG LETTER-READ T>
                  <SCORE-UPD 3>)>
           <TELL "Ein zerknitterter Umschlag. Darin ist ein Brief in Tollivers Handschrift: „Mein lieber Pfeife – Das Herz versagt. Ich muss es selbst reparieren. Mach dir keine Sorgen. Kümmere dich um die Spielsachen, während ich weg bin. Schalte um Mitternacht den Schlüssel, wenn ich nicht zurückkehre. Ich bin stolz auf dich, kleiner Lehrling. – Großvater Tolliver. Der Brief ist vor drei Tagen datiert." CR>)
          (<VERB? SMELL>
           <TELL "Das Papier riecht nach Pfefferminze und Lampenöl. Es riecht genau wie Großvater." CR>)
          (<VERB? OPEN LOOK-INSIDE> <PERFORM ,V?READ ,LETTER> <RTRUE>)
          (<VERB? RUB> <TELL "Pip glättet den Umschlag. Eine Ecke bleibt gebogen, wo Großvater es flach mit dem Daumen drückte." CR>)>>

<ROUTINE SCARF-F ()
    <COND (<VERB? GIVE-TO> <V-GIVE-TO>)
          (<VERB? EXAMINE>
           <TELL "Ein rotes Wolltuch, das in den Schnee gefallen ist. Es ist gut gemacht und immer noch warm - wer es verloren hat, kann nicht weit gegangen sein. Es sieht so aus, als würde es perfekt zu einem kleinen Spielzeug passen." CR>)
          (<VERB? RUB SQUEEZE>
           <TELL "Die Wolle ist dick und weich, die Art, die den kältesten Wind fernhält." CR>)
          (<VERB? WEAR>
           <TELL "Pip wickelt den Schal um und um seinen Hals. Er ist so lang, dass er am Ende stolpert. Jemand, der kälter ist, braucht ihn mehr - Pip wickelt ihn wieder ab." CR>)
          (<VERB? SMELL>
           <TELL "Der Schal riecht nach Schnee und Wolle und ein wenig nach einem warmen Kamin in der Ferne." CR>)>>

<ROUTINE MAILBOX-LETTERS-F ()
    <COND (<VERB? EXAMINE READ>
           <TELL "Ein Bündel nicht gesendeter Briefe im Briefkasten. Sie sind an Spielzeug gerichtet - Einladungen zu Teepartys, Dankeschön-Notizen, eine Buntstiftzeichnung eines Kindes. In einem Umschlag steht einfach \"Für Nutmeg\" in wackeligen Briefen. Es wurde nie geöffnet." CR>)>>

; === SCRAP-YARD OBJECT HANDLERS ===

<ROUTINE SCRAP-CART-F ()
    <COND (<VERB? EXAMINE>
           <COND (,CART-MOVED
                  <TELL "Der Schrottwagen ist zur Seite gerollt, sein Bett ist immer noch voll mit gerettetem Spielzeug, es ruht jetzt friedlich, seine Arbeit für die Nacht." CR>)
                 (T
                   <TELL "Ein Schrottwagen auf rostigen Rädern, sein offenes Bett mit niedrigen Eisenschienen. Er knarrt entlang einer Spur, sammelt zerbrochenes Spielzeug. Aber schauen Sie genauer hin: jemand hat die Räder des Wagens sorgfältig repariert, seine Achsen geölt. Dieser Wagen zerstört nicht Spielzeug. Er rettet sie. Eine kopflose Porzellanpuppe liegt in seinem Bett, ihre Hände in ihrem Schoß gefaltet." CR>)>)
          (<VERB? OPEN CLOSE>
           <TELL "Der Wagen hat Schienen, aber keinen Deckel. Ein zerbrochenes Spielzeug kann auf dem Heimweg immer den Himmel sehen." CR>)
          (<VERB? PUSH>
           <COND (,CART-MOVED
                  <TELL "Der Wagen ist schon aus dem Weg." CR>)
                 (T
                  <TELL "Der Wagen ist viel zu schwer für Pip, um ihn zu schieben. Er rumpelt leise, fast wie ein Knurren - aber er bewegt sich nicht." CR>)>)
          (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,SCRAP-CART>>
           <COND (<EQUAL? ,PRSO ,DOLL-HEAD>
                  <V-GIVE-TO>)
                 (<EQUAL? ,PRSO ,TOY-HORSE>
                  <TELL "Die Pfeife hebt das dreibeinige Pferd zum Wagen. Ein sanfter mechanischer Arm nimmt es und setzt es im Bett unter den anderen geretteten Spielzeugen ab." CR>
                  <MOVE ,TOY-HORSE ,SCRAP-CART>
                  <FCLEAR ,TOY-HORSE ,TAKEBIT>)
                 (T
                  <TELL "Der mechanische Arm des Wagens schwebt, zieht sich dann zurück. Er sammelt nur zerbrochenes Spielzeug, das repariert werden muss." CR>)>
           <RTRUE>)
          (<VERB? ATTACK>
           <COND (,CART-MOVED
                  <TELL "Der Wagen hat nichts mit Pip gemacht. Lassen Sie es sein." CR>)
                  (T
                   <TELL "Der Wagen wehrt sich nicht zurück, sondern setzt einfach seine Arbeit fort, knarrt auf seiner Strecke und ignoriert Pip völlig." CR>)>)
          (<VERB? LISTEN>
           <COND (,CART-MOVED <TELL "Der Wagen rumpelt sanft zu sich selbst, ein leises, zufriedenes Geräusch, wie eine Katze am Feuer." CR>)
                 (T <TELL "Unter dem Lärm scheint der Wagen eine langsame, traurige Melodie zu den zerbrochenen Spielzeugen in seinem Bett zu summen." CR>)>)
          (<VERB? RUB>
           <TELL "Die Pfeife klopft an der kalten Eisenschiene. Das Knarren des Wagens wird für einen Moment weich, als ob es gerne bemerkt wird." CR>)
          (<VERB? KNOCK KICK>
           <TELL "Bong! Die Seite des Wagens klingelt wie eine Glocke. Sein mechanischer Arm hebt sich, winkt Pip auf eine verwirrte Weise an und macht sich wieder an die Arbeit." CR>)>>

<ROUTINE HEADLESS-DOLL-F ()
    <COND (<VERB? EXAMINE>
           <COND (<IN? ,DOLL-HEAD ,SCRAP-CART>
                  <TELL "Die Porzellanpuppe liegt im Bett des Wagens in ihrem zerrissenen Kleid, die Hände gefaltet, ihr bemalter Kopf ruht endlich neben ihr. Sie ist bereit, repariert zu werden." CR>)
                 (T
                  <TELL "Eine kopflose Porzellanpuppe in einem zerrissenen Kleid. Trotz ihres Zustands hat jemand ihre Hände ordentlich in ihrem Schoß gefaltet. Sie sieht irgendwie friedlich aus - als ob sie darauf wartet, wieder gesund zu werden." CR>)>)
          (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,DOLL-HEAD> <EQUAL? ,PRSI ,HEADLESS-DOLL>>
           <V-GIVE-TO>)
          (<VERB? LISTEN>
           <TELL "Pip hört keine Stimme, nur das stetige Klacken des Wagens unter den gefalteten Händen der Puppe." CR>)
          (<VERB? TAKE>
           <TELL "Der Wagen hat sie so vorsichtig gelegt. Pip lässt sie in ihrer Aufbewahrung." CR>)
          (<VERB? RUB>
           <TELL "Pip glättet das zerrissene Kleid der Puppe und steckt die lose Spitze wieder an ihren Platz. Ihre gefalteten Hände sind kalt wie Schnee." CR>)>>

<ROUTINE DOLL-HEAD-F ()
    <COND (<VERB? GIVE-TO> <V-GIVE-TO>)
          (<AND <VERB? TAKE> <IN? ,DOLL-HEAD ,SCRAP-CART>>
           <TELL "Der Kopf ruht jetzt neben seiner Puppe im Wagen. Pip lässt sie zusammen." CR>)
          (<VERB? EXAMINE>
           <TELL "Ein Porzellanpuppenkopf mit lackierten blauen Augen und Rosebud-Lippen. Er passt zu der kopflosen Puppe im Wagen. Sie waren eindeutig einmal Teil desselben Spielzeugs." CR>)
          (<VERB? RUB>
           <TELL "Pip wischt sanft den Schnee von den Wangen der Puppe. Ihre gemalten Augen sehen etwas weniger einsam aus." CR>)>>

<ROUTINE TOY-HORSE-F ()
    <COND (<AND <VERB? TAKE> <IN? ,TOY-HORSE ,SCRAP-CART>>
           <TELL "Das Pferd ist sicher im Bett des Wagens und wartet darauf, repariert zu werden. Pip lässt es dort stehen." CR>)
          (<VERB? EXAMINE>
           <TELL "Ein hölzernes Spielzeugpferd, dessen Farbe abgeplatzt ist und dessen Bein fehlt. Es schaukelt sanft bei Pips Berührung, als ob es vom Galoppieren träumen würde." CR>)
          (<VERB? PLAY>
           <TELL "„Clip-Clop, Clip-Clop! Pip schaukelt das Pferd hin und her. Es wackelt auf seinen drei Beinen, aber es scheint es zu genießen." CR>)
          (<VERB? RUB>
           <TELL "Die Pfeife streichelt die gemalte Mähne des Pferdes. Unter den Chips war die Farbe einst ein leuchtendes Kirschrot." CR>)>>

<ROUTINE YARD-GATE-F ()
    <COND (<VERB? EXAMINE>
           <COND (,CART-MOVED
                  <TELL "Angekratzte Farbe am Tor zeigt, wie eng der Wagen verkeilt war. Jetzt kann Pip durchgehen, ohne sich seitlich zu drehen." CR>)
                  (T
                   <TELL "Ein Rad des Schrottwagens ist gegen den Torpfosten verkeilt, ein Schieben des Tores selbst würde nur gegen das Rad drücken." CR>)>)
          (<VERB? OPEN PUSH>
           <COND (,CART-MOVED <TELL "Das Tor steht bereits offen. Der Weg nach Osten ist klar." CR>)
                 (T <TELL "Das Rohr drückt das Tor. Es klirrt gegen das Rad des Wagens und öffnet sich nicht, während der Wagen im Weg ist." CR>)>)
          (<VERB? KNOCK>
           <TELL "Klang, Klang. Das eiserne Tor klingelt in der kalten Luft. Irgendwo drüben geht etwas Kleines sehr leise." CR>)>>

; === FOX-DEN OBJECT HANDLERS ===

<ROUTINE NUTMEG-F ()
    <COND (<VERB? PLAY>
           <COND (<EQUAL? ,NUTMEG-TRUST -1>
                  <TELL "Nutmeg hält sie zurück zu Pip. Sie ist nicht bereit zu spielen." CR>)
                 (<OR ,KEY-FOUND <G? ,NUTMEG-TRUST 0>>
                  <TELL "Pip und Nutmeg spielen Jagd rund um die kleine Höhle. Sie lässt Pip ihren Schwanz fangen, stiehlt dann Pips Hut und gibt ihn mit einem Schwung zurück." CR>)
                 (T <TELL "Pip wackelt mit den Fingern wie eine Maus. Nutmeg Ohren schlängeln auf sie zu, aber sie bleibt zusammengerollt und beobachtet. Sie vertraut Pip noch nicht." CR>)>)
          (<VERB? EXAMINE>
           <COND (<NOT <IN? ,NUTMEG ,FOX-DEN>>
                  <TELL "Nutmeg ist nicht hier. Ihre Höhle fühlt sich leer an - nur Lumpen und eine kleine Kerze." CR>)
                 (<EQUAL? ,NUTMEG-TRUST -1>
                  <TELL "Nutmeg ist in der äußersten Ecke ihrer Höhle gerollt, ihr Rücken zu Pip. Ihre Schultern zittern leicht.">
                  <COND (<NOT ,KEY-FOUND> <TELL " Der Schlüssel ist immer noch um ihren Hals, aber sie wird Pip nicht in der Nähe lassen.">)>
                  <TELL CR>)
                 (,KEY-FOUND
                  <TELL "Nutmeg, das Fuchsspielzeug. Ihr fleckiges orangefarbenes Fell und ihre unpassenden Knopfaugen verleihen ihr ein schiefes, verletzliches Aussehen. Sie beobachtet Pip mit etwas, dem man jetzt vertrauen kann. Der Workshop-Schlüssel ist nicht mehr um ihren Hals herum." CR>)
                 (<G? ,NUTMEG-TRUST 0>
                  <TELL "Nutmeg, das Fuchsspielzeug, mit fleckigem orangefarbenem Fell und unpassenden Knopfaugen. Sie schrumpft nicht mehr vor Pip. Der Werkstattschlüssel - der aus dem leeren Haken - hängt immer noch an einer Schnur um ihren Hals und tickt schwach." CR>)
                 (T
                  <TELL "Ein fuchsförmiges Spielzeug mit fleckigem orangefarbenem Fell. Ihre Knopfaugen beobachten Pip vorsichtig. Der Werkstattschlüssel - der aus dem leeren Haken - hängt an einer Schnur um ihren Hals. Es tickt schwach, seine Magie wird schwächer." CR>)>)
          (<VERB? ATTACK>
           <COND (<EQUAL? ,NUTMEG-TRUST -1>
                  <TELL "Pip hat ihr schon genug wehgetan. Sie schimpft vor Pips Bewegung, kämpft aber nicht zurück." CR>)
                 (T
                  <TELL "Nutmeg-Flinches. \"Ich wusste es\", flüstert sie. \"Du bist genau wie die anderen.\" Sie zieht sich in die tiefste Ecke der Höhle zurück">
                  <COND (<NOT ,KEY-FOUND> <TELL ", Schlüssel fest an ihre Brust geklammert">)>
                  <TELL "Sie wird Pip nicht mehr anschauen." CR>
                  <SETG NUTMEG-TRUST -1>)>
           <RTRUE>)
          (<VERB? ASK TELL>
           <COND (<EQUAL? ,NUTMEG-TRUST -1>
                  ;"A frightened fox must not strand the story: saying sorry
                    gives back whatever trust Pip's gifts had earned."
                  <TELL "Pip kniet am Rand des Nestes. „Es tut mir leid, Nutmeg. Ich hätte dich nie erschrecken sollen. Lange Zeit sagt sie nichts. Dann dreht sich ein Ohr zu Pip. „Niemand hat sich jemals zuvor bei mir entschuldigt, flüstert sie. Sie lockt sich ein wenig auf und schaut Pip wieder an." CR>
                  <SETG NUTMEG-TRUST ,NUTMEG-GIFTS>
                  <RTRUE>)
                 (<OR <EQUAL? ,PRSI ,WORKSHOP-KEY>
                      <EQUAL? ,PRSI ,TOPIC-KEY>>
                  <COND (,KEY-FOUND
                         <TELL "Nutmeg schaut auf den Schlüssel in Pips Aufbewahrung. „Es gehört zu den anderen. Ich... ich lag falsch, es zu nehmen. Sie scheint jetzt leichter zu sein, nachdem sie es gesagt hat." CR>)
                        (<G? ,NUTMEG-TRUST 0>
                         <TELL "Nutmeg umarmt den Schlüssel näher. „Ich weiß, dass es nicht meins ist. Aber es ist das einzige, was jemals für mich tickt. Weißt du, wie das ist? Ein Spielzeug zu sein, das niemand wollte?" CR>)
                        (T
                         <TELL "\"Warum sollte ich es zurückgeben?\" Ihre Stimme ist scharf. \"Niemand hat mir jemals etwas gegeben. Warum sollte ich das Einzige aufgeben, das jemals mein war?\"" CR>)>)
                  (<TOLLIVER-TOPIC? ,PRSI>
                   <COND (<G? ,NUTMEG-TRUST 1>
                          <TELL "Nutmeg Ohren hängen. „Der alte Mann ... er hat mich einmal repariert. Als meine Nähte losgingen. Er musste nicht - niemand fragte ihn. Er tat es einfach. Und dann hörte er auf zu kommen. Ich dachte, er hätte mich vergessen. Wie alle anderen auch. Eine Träne - eine winzige Perle aus Kondenswasser - rollt ihre Stoffwange herunter." CR>)
                         (T
                          <TELL "\"Der Spielzeugmacher?\" Sie schaut weg. \"Er war freundlich. Zu freundlich. Er versuchte, alles zu reparieren. Und schauen Sie, was passiert ist.\" Sie wird nicht mehr sagen - noch nicht." CR>)>)
                 (<AND ,KEY-FOUND <NOT ,STUDY-ACCESS>>
                  <TELL "Nutmeg berührt Pips Ärmel. „Die alte Uhr auf dem Dachboden – ziehen Sie ihn wieder auf. Sein Vogel kann mich zum Riegel rufen. Ich werde Sie dort treffen." CR>)
                 (,KEY-FOUND
                  <TELL "\"Sie haben Ihr Versprechen gehalten\", sagt Nutmeg. \"Ich komme mit Ihnen. Warten Sie nicht mehr allein.\"" CR>)
                 (<G? ,NUTMEG-TRUST 0>
                  <TELL "Nutmeg kräuselt sich ein wenig. \"Sie können mich jetzt nach dem Schlüssel fragen\", sagt sie. \"Oder zeigen Sie mir etwas von dem Spielzeughersteller. Ich denke, ich kann über ihn sprechen.\"" CR>)
                 (T
                  <TELL "\"Nutmeg\", sagt sie endlich. \"Das ist mein Name. Bitte nimm das Ticken nicht weg. Hier ist es schon kalt genug.\"" CR>)>)
          (<VERB? RUB>
           <COND (<EQUAL? ,NUTMEG-TRUST -1>
                  <TELL "Pip greift hinaus, aber Nutmeg zittert und wendet sich weiter weg. Sie muss hören, dass Pip zuerst leid tut." CR>)
                 (<OR ,KEY-FOUND <G? ,NUTMEG-TRUST 0>>
                  <TELL "Nutmeg lehnt sich in Pips Hand. Ihr fleckiges Fell ist weich wie ein alter Fäustling, und sie gibt einen kleinen, überraschten Seufzer." CR>)
                 (T
                  <TELL "Nutmeg schleicht sich von Pips Hand weg - dann streckt sie sehr langsam ihre Nase nach vorne und schnuppert an den Fingern." CR>)>)
          (<VERB? KISS>
           <COND (<EQUAL? ,NUTMEG-TRUST -1>
                  <TELL "Nutmeg versteckt ihr Gesicht in ihren Pfoten. Noch nicht." CR>)
                 (T
                  <TELL "Pip küsst die Spitze von Nutmeg Kopf. Ihre Ohren gehen flach vor Verlegenheit, aber ihr Schwanz gibt einen kleinen Schwung." CR>)>)
          (<VERB? LISTEN>
           <COND (,KEY-FOUND
                  <TELL "Nutmeg summt. Es ist das erste Mal, dass Pip sie glücklich klingen hört." CR>)
                 (T
                  <TELL "Unter Nutmegs ruhigem Atmen zeckt der Werkstattschlüssel schwach gegen ihre Brust - ticken ... ticken ... langsamer als es sollte." CR>)>)
          (<VERB? KICK>
           <TELL "Pip würde Nutmeg nie treten. Sie wurde schon genug verletzt." CR>)>>

<ROUTINE WORKSHOP-KEY-F ()
    <COND (<VERB? SPIN>
           <COND (<EQUAL? ,HERE ,WORKSHOP-HEART> <PERFORM ,V?WIND ,HEART-MECH>)
                 (T <TELL "Der Schlüssel dreht sich zwischen Pips Fingern. Er braucht das Wickelloch in " THE ,HEART-MECH ,PERIOD>)>)
          (<AND <VERB? TAKE> ,KEY-WOUND>
           <TELL "Die gewundenen Zähne halten es fest. Pip lässt den Schlüssel mit dem Herzen drehen." CR>)
          (<VERB? LISTEN>
           <COND (,KEY-WOUND <TELL "Der Schlüssel tickt in der Zeit mit dem großen Herzen jetzt, laut und sicher." CR>)
                 (T <TELL "Tick ... tick ... tick. Das Ticken des Schlüssels ist schwach und langsam, wie ein verschlafener Herzschlag." CR>)>)
          (<VERB? RUB>
           <TELL "Das Messing ist warm, wärmer als Metall sein sollte. Unter Pips Daumen fühlt sich das geschnitzte Muster an wie winzige Zahnräder." CR>)
          (<VERB? EXAMINE>
           <COND (,KEY-WOUND <TELL "Die kleinen Rillen in der Messingtaste verzahnen sich mit den Zähnen des Herzens. Jede Zecke dreht die Taste um eine Kerbe." CR>)
                 (,KEY-FOUND
                  <TELL "Der Werkstattschlüssel. Messing, warm im Griff, mit einem komplizierten Wickelmuster auf dem Kopf. Es tickt schwach -- ein winziger Herzschlag. Das hält Wrenfolds Spielzeug am Leben." CR>)
                 (T
                  <TELL "Der Werkstattschlüssel hängt an einer Schnur um den Hals des Fuchses. Er ist aus Messing, aufwändig geschnitzt, und er tickt – schwach, aber stetig. Er ist die Quelle all der Magie in Wrenfold." CR>)>)
           (<AND <VERB? TAKE>
                 <NOT ,KEY-FOUND>
                 <EQUAL? ,NUTMEG-TRUST -1>>
            <TELL "Nutmeg knurrt leise. Der Schlüssel ist um ihren Hals, und sie lässt Pip nicht in der Nähe. Nicht nach dem, was Pip getan hat." CR>)
           (<AND <VERB? TAKE>
                 <NOT ,KEY-FOUND>
                 <L? ,NUTMEG-TRUST 1>>
           <TELL "Nutmeg schnappt sich den Schlüssel zurück. \"Nein!\" Ihre Stimme ist scharf, aber da ist noch etwas anderes darunter - Angst vielleicht. \"Ich kann nicht ... ich kann es auch nicht verlieren.\"" CR>)
          (<AND <VERB? TAKE>
                <NOT ,KEY-FOUND>
                <G? ,NUTMEG-TRUST 0>>
           <TELL "Nutmeg schweigt lange. Dann streift sie langsam den Schlüssel mit der Pfote vom Hals und legt ihn vor Pip. „Nimm ihn“, sagt sie mit brüchiger Stimme. „Es tut mir leid, dass ich ihn genommen habe. Ich wollte nur nicht allein sein, wenn das Ticken aufhört. Aber du bist den ganzen Weg gekommen. Ich bin dir wirklich wichtig, nicht wahr?“ Sie blickt Pip mit ihren ungleichen Knopfaugen an. „Versprich, dass du zurückkommst. Bitte.“" CR>
           <SETG KEY-FOUND T>
           <SETG NUTMEG-KEY-METHOD 1>
           <MOVE ,WORKSHOP-KEY ,WINNER>
           <FCLEAR ,WORKSHOP-KEY ,NDESCBIT>
            <THIS-IS-IT ,WORKSHOP-KEY>
            <RTRUE>)>>

<ROUTINE RAG-BED-F ()
    <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
           <COND (<AND <IN? ,STRING-BALL ,FOX-DEN> <NOT <FSET? ,STRING-BALL ,TOUCHBIT>>> <TELL "Ein rotes Wollknäuel liegt zwischen den Lumpen. ">)>
           <TELL "Ein gemütliches Nest aus Lumpen und Zweigen. Es riecht schwach nach Zedernspänen, genau wie Tollivers Werkstatt. Jemand hat sich hier ein Zuhause geschaffen." CR>)
          (<VERB? RUB>
           <TELL "Die Lumpen sind weich und immer noch ein wenig warm. Einer von ihnen ist ein Stück Großvaters altem Flanellhemd." CR>)
          (<VERB? SMELL>
           <TELL "Zedernspäne und warmer Fuchs. Es riecht wie jemand, der sich sehr bemüht, sich zu Hause zu fühlen." CR>)>>

<ROUTINE TOY-CANDLE-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Eine winzige Spielzeugkerze, nicht größer als Pips Finger. Seine Flamme ist stetig und warm - echtes Feuer, echtes Licht. Es muss schon lange gebrannt haben." CR>)
          ;"Not LAMP-OFF: its TURN OFF grammar wants the candle in hand, so a
            reader's menu would offer an action that can only be refused."
          (<VERB? BLOW>
           <TELL "Pip erwägt, es auszublasen, aber stoppt. Es ist die einzige Wärme in dieser kalten kleinen Höhle." CR>)
          (<VERB? SMELL>
           <TELL "Die Kerze riecht nach Honig und Bienenwachs, süß wie ein Sommernachmittag." CR>)
          (<VERB? RUB>
           <TELL "Pip hält seine kalten Hände in der Nähe der kleinen Flamme - nicht zu nahe. Wärme kriecht zurück in seine Finger." CR>)>>

<ROUTINE STRING-BALL-F ()
    <COND (<VERB? GIVE-TO> <V-GIVE-TO>)
          (<VERB? EXAMINE>
           <TELL "Ein roter Garnballen. Er ist leicht ausgefranst, als ob jemand damit gespielt hätte. Ein Fuchs vielleicht." CR>)
          (<VERB? PLAY>
           <TELL "Pip rollt das Garn über den Boden. Es wickelt eine kleine rote Spur ab, und Pip wickelt es wieder auf, rund und rund." CR>)
          (<VERB? RUB SQUEEZE>
           <TELL "Das Garn ist weich und zerknittert, mit Zahnspuren hier und da." CR>)>>

; === TOLLIVER-STUDY OBJECT HANDLERS ===

<ROUTINE TOLLIVER-COAT-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Großvater Tollivers abgenutztes Tweed-Mantel. Es riecht immer noch nach ihm - Holzspäne, Lampenöl und etwas schwach nach Pfefferminze. Die Taschen sind leer." CR>)
          (<VERB? WEAR>
           <TELL "Der Mantel ist viel zu groß für Pip; er würde ihn ganz verschlingen. Trotzdem wickelt Pip eine Ecke um seine Schultern. Es ist warm. Es fühlt sich immer noch an wie Tolliver." CR>)
          (<VERB? SMELL>
           <TELL "Pip vergräbt sein Gesicht im Tweed. Holzspäne, Lampenöl, Pfefferminze. Für einen Moment stechen Pips Augen." CR>)
          (<VERB? SQUEEZE>
           <TELL "Pip umarmt den großen Mantel, so hart er kann. Es ist fast so, als würde er den Großvater umarmen." CR>)
          (<VERB? SEARCH LOOK-INSIDE>
           <TELL "Die Pfeife klettert auf halbem Weg in eine Tasche. Sie hält nur eine Pfefferminzhülle und eine kleine Locke aus Messingdraht." CR>)>>

<ROUTINE TEA-CUP-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Eine Tasse Tee, lange kalt. Eine Haut aus Staub schwimmt auf der Oberfläche. Tolliver hat es nie fertiggebracht." CR>)
          (<VERB? DRINK>
           <TELL "Pip taucht einen Finger in den kalten Tee. Es ist bitter mit dem Alter, also lässt er den Rest." CR>)
          (<VERB? SMELL>
           <TELL "Kalter Pfefferminztee. Großvater trank immer Pfefferminztee während er spät arbeitete." CR>)
          (<VERB? RUB>
           <TELL "Der Becher ist steinkalt. Niemand hat ihn lange berührt." CR>)>>

<ROUTINE STUDY-DESK-F ()
    <COND (<VERB? EXAMINE LOOK-INSIDE>
           <TELL "Eine halbfertige Skizze des Werkstattherzs bedeckt den Schreibtisch.">
           <COND (<AND <IN? ,TEA-CUP ,TOLLIVER-STUDY> <NOT <FSET? ,TEA-CUP ,TOUCHBIT>>> <TELL " Eine Tasse Tee steht in der Nähe.">)>
           <COND (<IN? ,STUDY-JOURNAL ,STUDY-DESK> <TELL " Tollivers Tagebuch liegt offen.">)>
           <COND (<IN? ,DIAGRAM ,STUDY-DESK>
                  <TELL " Neben der Skizze liegt eine handgezeichnete Anleitung zum Aufziehen.">)>
           <CRLF>)
          (<VERB? LOOK-UNDER>
           <TELL "Die Pfeife kriecht unter dem Schreibtisch. Hier ist das Ticken von unten am lautesten und kommt durch die Bretter." CR>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an den Schreibtisch. Etwas tief unter dem Boden scheint sich zu erholen." CR>)
          (<VERB? RUB>
           <TELL "Das Holz ist blass getragen, wo die Ellbogen des Großvaters Nacht für Nacht ruhten." CR>)>>

<ROUTINE DIAGRAM-F ()
    <COND (<VERB? READ EXAMINE>
           <COND (<NOT ,DIAGRAM-READ>
                  <SETG DIAGRAM-READ T>
                  <SCORE-UPD 3>)>
           <TELL "Eine handgezeichnete Skizze des Innenlebens der Werkstatt. Tolliver hat die Herzkammer sorgfältig eingezeichnet. Darunter steht: „Kurble das Herz mit dem Werkstattschlüssel. Das Herz mit Gefährten umgeben – je mehr Liebe, desto stärker die Magie. Jedes Spielzeug trägt Erinnerungen an die Kinder, die es geliebt haben. Diese Erinnerungen sind Kraft.“" CR>)>>

<ROUTINE STUDY-JOURNAL-F ()
    <COND (<VERB? READ EXAMINE>
           <COND (<NOT ,STUDY-JOURNAL-READ>
                  <SETG STUDY-JOURNAL-READ T>
                  <SCORE-UPD 3>)>
           <TELL "Tollivers Tagebuch, offen für den letzten Eintrag. Die Handschrift ist wackelig, aber entschlossen: „Ich kann das Herz nicht alleine aufziehen. Die Magie ist schwach geworden und ich bin alt. Aber Pip - liebe Pip - ist immer noch klein genug, um die Herzkammer zu erreichen. Wenn der Schlüssel gefunden wird und Pip Freunde gefunden hat, dann kann das Herz vielleicht wieder schlagen. Ich habe den Schlüssel in der Werkstatt gelassen. Ich hoffe nur, dass es genug ist. Pip, wenn Sie das lesen - ich bin stolz auf Sie. Sie waren immer mehr als nur ein Lehrling. - G.T." CR>)>>

<ROUTINE STUDY-CHR-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Der Stuhl wird zurückgeschoben, als ob Großvater nur einen Schritt zurückgetreten wäre.">
           <COND (<AND <IN? ,TOLLIVER-COAT ,TOLLIVER-STUDY> <NOT <FSET? ,TOLLIVER-COAT ,TOUCHBIT>>> <TELL " Sein Mantel hängt immer noch über dem Rücken.">)>
           <CRLF>)
          (<VERB? RUB>
           <TELL "Der Sitz wird in eine weiche Mulde getragen. Es ist jetzt kalt - niemand hat seit Tagen hier gesessen." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Pip schiebt den Stuhl ordentlich unter den Schreibtisch, so wie es Großvater gefällt. Er wird fertig sein, wenn er nach Hause kommt." CR>)>>

; === WORKSHOP-HEART OBJECT HANDLERS ===

<ROUTINE HEART-DESC-F (RARG "AUX" TOY (COUNT 0))
    <COND (<EQUAL? .RARG ,M-OBJDESC>
           <COND (,KEY-WOUND <TELL "Das Messingherz schlägt mit dem Werkstattschlüssel in seinem Schlüsselloch">
                  <SET TOY <FIRST? ,WORKSHOP-HEART>>
                  <REPEAT ()
                      <COND (<NOT .TOY> <RETURN>)>
                      <COND (<AND <OR <EQUAL? .TOY ,TIN-SOLDIER ,MUSIC-BOX>
                                      <EQUAL? .TOY ,DOLL-ARM ,BUTTON>>
                                  <NOT <FSET? .TOY ,TAKEBIT>>>
                             <COND (<0? .COUNT> <TELL " während ">) (T <TELL " und ">)>
                             <TELL THE .TOY>
                             <COND (<EQUAL? .TOY ,MUSIC-BOX> <TELL " Spielt mit">)
                                   (<EQUAL? .TOY ,TIN-SOLDIER> <TELL " Ständerwächter">)
                                   (T <TELL " ruht an seiner Basis">)>
                             <SET COUNT <+ .COUNT 1>>)>
                      <SET TOY <NEXT? .TOY>>>
                  <TELL "." CR>)
                 (T <TELL "In der Mitte des Messingherzens wartet ein Schlüsselloch." CR>)>
           <RTRUE>)>>

<ROUTINE HEART-MECH-F ()
    <COND (<VERB? WIND SPIN> <V-WIND>)
          (<VERB? EXAMINE>
           <COND (,KEY-WOUND
                  <TELL "Das Werkstattherz dreht sich jetzt - langsam, aber stetig. Seine Messingzahnräder fangen das Kerzenlicht. Ein tiefes, resonantes Ticken füllt die Kammer. Es klingt wie Hoffnung.">
                  <COND (<G? ,COMPANION-COUNT 0>
           <TELL " Die Anwesenheit von Pips Gefährten hat das Licht heller gemacht, das Ticken stärker.">)>
                  <COND (<G? ,COMPANION-COUNT 0>
                         <TELL " Pip kann jetzt mehr Begleiter mitbringen oder VOLLENDE und einige Spielzeuge schlafen lassen.">)>
                  <TELL " Ein Messingschlüsselloch leuchtet in seiner Mitte - der Werkstattschlüssel ist vorhanden." CR>)
                 (T
                  <TELL "Das Herz der Werkstatt - ein riesiger Messingmechanismus aus ineinandergreifenden Zahnrädern - steht still und still. In seiner Mitte wartet ein Schlüsselloch, dunkel und leer. Um die Wände herum stehen Dutzende von Spielzeugen, die im Schatten eingefroren sind, als ob sie hierher kommen und hoffen, wieder aufgewickelt zu werden." CR>)>)
          (<VERB? LISTEN>
           <COND (,KEY-WOUND
                  <TELL "Pip drückt eine Hand auf den Mechanismus. Tick, tick, tick -- ein Herzschlag, der stärker wird." CR>)
                  (T
                   <TELL "Stille. Das Herz ist völlig still. Nicht einmal ein Echo." CR>)>)
          (<VERB? RUB>
           <COND (,KEY-WOUND <TELL "Das Messing wird unter Pips Hand warm, wie ein Laib frisch aus dem Ofen." CR>)
                 (T <TELL "Das Messing ist kalt wie Eis. Pip zieht die Hand zurück und bläst an den Fingern." CR>)>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an das große Messinggehäuse. BONGGG. Der Ton rollt um und um die Kammer, und die stillen Spielzeuge scheinen zu hören." CR>)
          (<VERB? PUSH MOVE KICK>
           <TELL "Pip lehnt sich auf das Herz mit all seinem Gewicht. Es ist größer als ein Haus zu Pip und rührt sich nicht. Nur sein Schlüssel kann es drehen." CR>)>>

<ROUTINE KEY-SLOT-F ()
    <COND (<VERB? EXAMINE>
           <COND (,KEY-WOUND
                  <TELL "Der Werkstattschlüssel befindet sich im Schlüsselloch und dreht sich stetig. Das Messing leuchtet mit neuer Wärme." CR>)
                  (T
                   <TELL "In der Mitte des Herzens befindet sich ein leeres Messingschlüsselloch. Vier quadratische Ecken warten auf einen Wickelschlüssel." CR>)>)
          (<VERB? LOOK-INSIDE>
           <TELL "Pip späht in das Schlüsselloch. Tief im Inneren warten Reihen von Messingzähnen im Dunkeln, bereit, einen Schlüssel zu fangen." CR>)
          (<VERB? RUB>
           <TELL "Die Ränder des Schlüssellochs sind glatt und glänzend, getragen von Jahren der sorgfältigen Wicklung des Großvaters." CR>)>>

<ROUTINE SILENT-TOYS-F ()
    <COND (<VERB? EXAMINE>
           <COND (,KEY-WOUND
                  <COND (,GAME-WON
                         <TELL "Die Spielzeuge um das Herz herum bewegen sich. Die Farbe erhellt sich. Die Gelenke lockern sich. Sie wachen auf." CR>)
                        (T
                         <TELL "Die stillen Spielzeuge um die Kammerwände herum. Ihre gemalten Augen scheinen Pip zu folgen. Sie warten - in der Hoffnung - dass die Magie zurückkehren wird." CR>)>)
                  (T
                   <TELL "Dutzende Spielzeugfiguren stehen um die Herzkammer herum. Soldaten, Puppen, hölzerne Tiere - alle bewegungslos. Ihre Farbe ist stumpf. Ihre Gelenke sind steif. Sie warten darauf, dass das Herz wieder schlägt." CR>)>)
          (<VERB? RUB>
           <TELL "Pip klopft einen Holzbären auf die Nase. Seine Farbe ist kalt, aber Pip ist sicher, dass er ein Ohr zuckte." CR>)
          (<VERB? LISTEN>
           <COND (,KEY-WOUND <TELL "Hier und da knarrt ein Frühling und ein gemeinsames Klicken. Die Spielsachen beginnen sich zu rühren." CR>)
                 (T <TELL "Die Spielzeuge machen überhaupt keinen Ton. Es ist die leiseste Menge, die Pip je gesehen hat." CR>)>)>>

; === LOCAL-GLOBALS ACTION HANDLERS ===

<ROUTINE WORKSHOP-BUILDING-F ()
    <COND (<VERB? EXAMINE>
           <COND (,GAME-WON
                  <TELL "Die Werkstatt sieht jetzt anders aus. Warmes Licht leuchtet in jedem Fenster. Die Magie ist zurückgekehrt, ein stetiges, sanftes Summen aus dem tiefen Inneren des Gebäudes." CR>)
                  (T
                   <TELL "Großvater Tollivers Werkstatt - ein gemütliches altes Gebäude mit gefrorenen Fenstern und einem schiefen Schornstein. Von außen würde niemand die Magie erahnen, die es in sich birgt." CR>)>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an die Wand der Werkstatt. Niemand antwortet. Großvater hätte inzwischen \"Komm rein, Kleiner!\" gerufen." CR>)
          (<VERB? LISTEN>
           <TELL "Von innen kommt die weiche Zecke der Kuckucksuhr. Es klingt einsam, ohne dass Großvater mitsummt." CR>)>>

<ROUTINE MOON-F ()
    <COND (<VERB? EXAMINE>
           <COND (<L? ,TICK-COUNT 31>
                  <TELL "Der Wintermond verblasst jetzt, verblasst vor dem heller werdenden Himmel." CR>)
                  (T
                   <TELL "Ein heller Wintermond hängt über uns und wirft lange blaue Schatten über den Schnee. Es ist eine wunderschöne Nacht - aber eine kalte." CR>)>)
          (<VERB? LISTEN>
           <TELL "Der Mond macht überhaupt keinen Ton, aber der Schnee darunter scheint sehr leise zu summen." CR>)>>

<ROUTINE BAKERY-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein verlassener Bäckereiladen. Durch das staubige Fenster steht ein hölzernes Bäckerspielzeug gefroren mitten in der Knete. Das Glas ist mit zunehmendem Alter gefroren und die Tür hängt leicht angelehnt." CR>)
          (<VERB? SMELL>
           <TELL "Sogar jetzt treiben ein Geist aus Zimt und warmem Brot von der Bäckereitür. Pips Bauch rumpelt." CR>)
          (<VERB? KNOCK>
           <TELL "Die Pfeife klopft an die Bäckereitür. Sie knarrt etwas breiter, aber niemand kommt. Innen ist alles dunkel und still." CR>)
          (<VERB? ENTER THROUGH OPEN>
           <TELL "Die Tür der Bäckerei ist mit Frost geklebt, öffne nur einen Riss. Pips Geschäft heute Abend ist mit dem Schlüssel, nicht mit den Brötchen." CR>)>>

<ROUTINE COBBLER-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein alter Schusterladen, dessen Schild im Wind knarrt. Durch das staubige Fenster sammeln sich winzige Schuhe: puppengroße Stiefel und spielzeuggroße Hausschuhe. Seit langer Zeit hat hier niemand mehr gearbeitet." CR>)>>

; === GIVE HANDLER OVERRIDES ===

<SYNTAX GIVE OBJECT TO OBJECT = V-GIVE-TO>

<ROUTINE V-GIVE-TO ()
    <COND (<AND <OR <AND <EQUAL? ,PRSO ,BUTTON> <EQUAL? ,PRSI ,MARZIPAN>>
                    <AND <EQUAL? ,PRSO ,SCARF ,STRING-BALL> <EQUAL? ,PRSI ,NUTMEG>>
                    <AND <EQUAL? ,PRSO ,DOLL-HEAD> <EQUAL? ,PRSI ,SCRAP-CART ,HEADLESS-DOLL>>>
                <NOT <HELD? ,PRSO>>>
           <TELL "Pip muss abholen " THE ,PRSO " Bevor Sie es anbieten." CR>)
          (<AND <EQUAL? ,PRSO ,BUTTON>
                <EQUAL? ,PRSI ,MARZIPAN>>
           <COND (,MARZIPAN-BUTTON
                  <TELL "Marzipan hat bereits ihr zweites Auge. Sie berührt es mit einem genähten Finger und lächelt." CR>)
                 (T
                  <TELL "Marzipan nimmt den Knopf in ihre Stoffhand. „Für mich?“ Sie sieht ihn an und dann dich. Ihr gesticktes Lächeln scheint noch breiter zu werden. Sie näht den Knopf neben ihrem anderen Auge fest. Nun sehen dich beide Augen warm an. „Danke, kleiner Lehrling. Jetzt kann ich doppelt so viel sehen. Ich singe dir ein Geheimnis.“ Sie beugt sich vor und flüstert: „Hinter der tickenden Uhr liegt eine Tür ohne Schloss und Schlüssel. Nur kleine Pfoten passen in den Spalt – die Füchsin kann den verborgenen Riegel zurückschieben.“" CR>
                   <SETG MARZIPAN-BUTTON T>
                   <SCORE-UPD 3>
                   <MOVE ,BUTTON ,MARZIPAN>)>
           <RTRUE>)
          (<AND <EQUAL? ,PRSO ,SCARF>
                <EQUAL? ,PRSI ,NUTMEG>>
           <COND (<NOT <IN? ,NUTMEG ,HERE>>
                  <TELL "Nutmeg ist nicht hier." CR>)
                 (<EQUAL? ,NUTMEG-TRUST -1>
                  <TELL "Nutmeg weicht von deiner ausgestreckten Hand. Sie will jetzt nichts von dir." CR>)
                 (T
                  <TELL "Nutmeg starrt auf den roten Schal in deiner Hand. „Für … für mich?“ Mit zitternder Pfote berührt sie die Wolle. „Er ist warm. Niemand hat mir jemals etwas Warmes geschenkt.“ Ihre Stimme bricht beim letzten Wort. Sie wickelt den Schal um ihren Hals">
                  <COND (<NOT ,KEY-FOUND> <TELL ", neben dem kleinen tickenden Schlüssel">)>
                  <TELL ". „Danke“, flüstert sie." CR>
                  <COND (<EQUAL? ,NUTMEG-TRUST 0>
                         <SETG NUTMEG-TRUST 1>)
                        (T
                         <SETG NUTMEG-TRUST 2>)>
                  <SETG NUTMEG-GIFTS <+ ,NUTMEG-GIFTS 1>>
                  <MOVE ,SCARF ,NUTMEG>)>
           <RTRUE>)
          (<AND <EQUAL? ,PRSO ,STRING-BALL>
                <EQUAL? ,PRSI ,NUTMEG>>
           <COND (<NOT <IN? ,NUTMEG ,HERE>>
                  <TELL "Nutmeg ist nicht hier." CR>)
                 (<EQUAL? ,NUTMEG-TRUST -1>
                  <TELL "Nutmeg ignoriert den Ball. Sie will nicht mehr spielen." CR>)
                 (T
                  <TELL "Nutmeg schaut auf das Wollknäuel. Unwillkürlich zuckt ihre Pfote. Sie stupst es einmal an, dann noch einmal, und hält verlegen inne. „Das habe ich immer getan“, sagt sie leise. „Im Schaufenster. Bevor ich wusste, dass niemand kommen würde, um mich abzuholen.“ Sie rollt sich zusammen und schiebt das Knäuel unter ihr Kinn." CR>
                  <SETG NUTMEG-TRUST 2>
                  <SETG NUTMEG-GIFTS <+ ,NUTMEG-GIFTS 1>>
                  <MOVE ,STRING-BALL ,NUTMEG>)>
           <RTRUE>)
          (<AND <EQUAL? ,PRSO ,DOLL-HEAD>
                <OR <EQUAL? ,PRSI ,SCRAP-CART>
                    <EQUAL? ,PRSI ,HEADLESS-DOLL>>>
           <COND (<NOT <EQUAL? ,HERE ,SCRAP-YARD>>
                  <TELL "Der Schrottwagen ist nicht hier." CR>)
                 (,CART-MOVED
                  <TELL "Der Wagen hat sich bereits zur Seite bewegt. Seine Arbeit hier ist erledigt." CR>)
                 (T
           <TELL "Pip hält den Kopf der Porzellanpuppe hoch. Der Wagen hält inne. Ein mechanischer Arm - überraschend sanft - streckt sich aus und nimmt den Kopf von Pips Händen. Er legt den Kopf neben die kopflose Puppe in sein Bett. Für einen Moment ist der Wagen vollkommen still. Dann rumpelt er - ein leises, sanftes Geräusch, wie ein Schnurren - und rollt zur Seite, wodurch das eiserne Tor nach Osten sichtbar wird." CR>
                  <MOVE ,DOLL-HEAD ,SCRAP-CART>
                  <SETG CART-MOVED T>
                  <SETG CART-HELPED T>
                  <SCORE-UPD 5>)>
           <RTRUE>)
          (<AND <EQUAL? ,PRSI ,NUTMEG>
                <NOT <IN? ,NUTMEG ,HERE>>>
           <TELL "Nutmeg ist nicht hier." CR>)
          (T
           <TELL "Pip hält es aus, aber nichts kommt aus dem Angebot." CR>)>>

; === PLACE HANDLER FOR FINAL REWIND ===

<SYNTAX POSITION OBJECT = V-PLACE-HEART>
<SYNONYM POSITION PLATZIERE>
<SYNTAX PUT OBJECT (HELD HAVE) BESIDE OBJECT (IN-ROOM) = V-PLACE-HEART>

<ROUTINE V-PLACE-HEART ()
    <COND (<OR <NOT <EQUAL? ,HERE ,WORKSHOP-HEART>>
               <AND ,PRSI <NOT <EQUAL? ,PRSI ,HEART-MECH>>>>
           <TELL "Es gibt keinen Grund, das hier zu platzieren." CR>)
          (,GAME-WON
           <TELL "Das Herz schlägt bereits stark, es gibt nichts mehr zu tun." CR>)
          (<NOT ,KEY-WOUND>
           <TELL "Das Herz ist noch nicht gewunden. Pip muss es zuerst mit dem Schlüssel aufwickeln." CR>)
          (<NOT <IN? ,PRSO ,WINNER>>
           <COND (<AND <IN? ,PRSO ,WORKSHOP-HEART> <NOT <FSET? ,PRSO ,TAKEBIT>>>
                  <TELL "Dieser Begleiter verleiht dem Herzen bereits seine Kraft." CR>)
                 (T
                  <TELL "Pip muss diesen Begleiter zuerst zum Herzen tragen." CR>)>)
          (<EQUAL? ,PRSO ,TIN-SOLDIER>
           <TELL "Pip stellt den Zinnsoldaten neben den Herzmechanismus. Er steht stramm, und das Herz tickt lauter und kräftiger. Seine gemalten Augen scheinen heller zu werden. „Ich halte Wache“, scheint er zu sagen, obwohl sich sein Blechmund nicht bewegt." CR>
           <SETG COMPANION-COUNT <+ ,COMPANION-COUNT 1>>
           <SCORE-UPD 10>
           <MOVE ,TIN-SOLDIER ,WORKSHOP-HEART>
           <FCLEAR ,TIN-SOLDIER ,TAKEBIT>
           <FSET ,TIN-SOLDIER ,NDESCBIT>
           <CHECK-ENDING>)
          (<EQUAL? ,PRSO ,MUSIC-BOX>
           <TELL "Pip stellt die silberne Spieldose neben das Herz. Ihre Kurbel dreht sich von selbst, und das Wiegenlied erfüllt die Kammer. Die Zahnräder antworten und passen ihren Rhythmus der Melodie an." CR>
           <SETG COMPANION-COUNT <+ ,COMPANION-COUNT 1>>
           <SCORE-UPD 10>
           <MOVE ,MUSIC-BOX ,WORKSHOP-HEART>
           <MOVE ,MUSIC-TOOTH ,WORKSHOP-HEART>
           <FCLEAR ,MUSIC-BOX ,TAKEBIT>
           <FSET ,MUSIC-BOX ,NDESCBIT>
           <CHECK-ENDING>)
          (<EQUAL? ,PRSO ,DOLL-ARM>
           <TELL "Pip legt den Puppenarm sanft neben das Herz. Es ist eine kleine Geste, aber das Herz weiß - jedes reparierte Spielzeug, jede freundliche Handlung füttert die Magie." CR>
           <SETG COMPANION-COUNT <+ ,COMPANION-COUNT 1>>
           <SCORE-UPD 10>
           <MOVE ,DOLL-ARM ,WORKSHOP-HEART>
           <FCLEAR ,DOLL-ARM ,TAKEBIT>
           <FSET ,DOLL-ARM ,NDESCBIT>
           <CHECK-ENDING>)
          (<EQUAL? ,PRSO ,BUTTON>
           <TELL "Das Rohr legt den Ersatzknopf an die Basis des Herzens. Ein winziges Opfer - aber das Herz erinnert sich an alles." CR>
           <SETG COMPANION-COUNT <+ ,COMPANION-COUNT 1>>
           <SCORE-UPD 10>
           <MOVE ,BUTTON ,WORKSHOP-HEART>
           <FCLEAR ,BUTTON ,TAKEBIT>
           <FSET ,BUTTON ,NDESCBIT>
           <CHECK-ENDING>)
          (T
           <TELL "Das hier zu platzieren, würde dem Herzen nicht helfen." CR>)>>

<ROUTINE CHECK-ENDING ()
     <COND (<AND <G? ,NUTMEG-TRUST 0>
                <NOT ,NUTMEG-SAVED>
                <NOT <EQUAL? ,NUTMEG-TRUST -1>>>
           <TELL "Nutmeg tritt aus dem Schatten. „Lass mich helfen“, sagt sie leise. „Ich bin lange genug allein gewesen. Ich möchte dazugehören.“ Sie rollt sich am Fuß des Herzmechanismus zusammen; ihr geflicktes Fell leuchtet schwach in seinem Licht." CR>
           <SETG NUTMEG-SAVED T>
           <SETG COMPANION-COUNT <+ ,COMPANION-COUNT 1>>
           <SCORE-UPD 10>)>
    <COND (<G? ,COMPANION-COUNT 2>
           <REWIND-ENDING>)
          (T <TELL "Pip kann weitere Gefährten herbringen oder mit VOLLENDE das Aufziehen jetzt beenden und einige Spielzeuge schlafen lassen." CR>)>
    <RTRUE>>

<ROUTINE V-FINISH-REWIND ()
    <COND (<NOT <EQUAL? ,HERE ,WORKSHOP-HEART>>
           <TELL "Pip muss neben dem Werkstattherz stehen, um das Aufziehen zu beenden." CR>)
          (<NOT ,KEY-WOUND> <TELL "Das Herz steht still. Ziehe es zuerst auf." CR>)
          (<0? ,COMPANION-COUNT>
           <TELL "Das Herz braucht noch einen Gefährten. Stelle eines der Spielzeuge, die Pip trägt, daneben." CR>)
          (T <REWIND-ENDING>)>
    <RTRUE>>

<ROUTINE REWIND-ENDING ()
    <COND (,GAME-WON <RTRUE>)>
    <SETG GAME-WON T>
    <COND (<G? ,COMPANION-COUNT 2>
           <SETG ENDING-TIER 3>
           <TELL CR>
           <TELL "Das Werkstattherz schlägt - ein tiefer, stetiger Rhythmus, der durch jede Ecke von Wrenfold widerhallt. Der Glockenturm läutet. Spielzeug rührt sich in Schaufenstern auf dem ganzen Platz. Straßenlampen flackern bis zur vollen Helligkeit. Die Magie ist zurück." CR CR>
           <COND (<IN? ,MUSIC-BOX ,WORKSHOP-HEART>
                  <TELL "Die Spieldose trägt ihr Wiegenlied in das Ticken. Auf der anderen Seite der Kammer hebt ein Holzbär eine Pfote, als würde er den Takt schlagen." CR>)>
           <COND (<IN? ,TIN-SOLDIER ,WORKSHOP-HEART>
                  <TELL "Der Zinnsoldat hält seinen Posten neben dem Herzen; die erwachenden Spielzeuge erwidern seinen stillen Gruß." CR>)>
           <COND (<IN? ,DOLL-ARM ,WORKSHOP-HEART>
                  <TELL "Der Porzellanarm fängt das Licht ein, und eine Wachpuppe greift mit ihrer eigenen kleinen Hand darauf zu." CR>)>
           <COND (<IN? ,BUTTON ,WORKSHOP-HEART>
                  <TELL "Der kleine Knopf leuchtet an der Basis des Herzens wie ein Versprechen, dass auch kleine Geschenke wichtig sind." CR>)>
           <TELL CR>
           <TELL "Weit oben fliegt die Ladentür auf, und Stiefel stampfen den Schnee ab. „Pip?“, ruft Großvater Tolliver. Außer Atem hat er die ganze Stadt nach einem anderen Weg zum Herzen durchsucht. Er eilt die Treppe vom Arbeitszimmer hinunter, sieht die drehenden Zahnräder und lacht. „Du hast den Weg selbst gefunden. Gut gemacht, Lehrling. Gut gemacht.“" CR CR>
           <COND (,NUTMEG-SAVED
                  <TELL "Nutmeg rollt sich zu Pips Füßen zusammen. Ihr geflicktes Fell ist warm">
                  <COND (<IN? ,SCARF ,NUTMEG>
                         <TELL " und ihr neuer roter Schal leuchtet im Kerzenlicht">)>
                  <TELL ". „Du hast dein Versprechen gehalten“, sagt sie. „Noch nie hat jemand sein Versprechen mir gegenüber gehalten.“" CR CR>)
                 (T
                  ;"A reader who frightened Nutmeg still ends on a way back."
                  <TELL "Weit weg in ihrer Höhle hinter dem Schrottplatz hebt Nutmeg beim Klang der Glockenspiele den Kopf. Morgen, so beschließt Pip, wird er sie als erstes besuchen und sich richtig entschuldigen." CR CR>)>
           <TELL "Die Sonne geht über Wrenfold auf, und jedes Spielzeug in der Stadt ist wach, um es zu sehen." CR>
           <TELL "Die letzte Kälte der Nacht weicht aus Pips Knochen. Endlich ist Pip zu Hause." CR CR>
           <WT-ROUNDS-EPILOGUE>
           <TELL "*** Pip hat das Herz von Wrenfold wiederhergestellt ***" CR>)
          (T
           <SETG ENDING-TIER 1>
           <TELL CR>
           <TELL "Das Werkstattherz bebt und setzt sich in Bewegung – schwach und unruhig, aber es dreht sich. Einige Spielzeuge in den nächsten Schaufenstern rühren sich und blinzeln. Die Straßenlaternen flackern, doch sie bleiben nicht an." CR CR>
           <TELL "Weit oben fliegt die Ladentür auf, und Großvater Tolliver eilt die Treppe vom Arbeitszimmer hinunter. Die Suche durch die Stadt hat ihn außer Atem gebracht. Er lauscht dem Herzen und lächelt. „Gut gemacht, Lehrling. Wir werden die anderen gemeinsam wecken.“" CR CR>
           <TELL "Das Herz schlägt, aber leise – zu leise, um alle Spielzeuge zu wecken. Einige schlafen an diesem Morgen noch. Doch die Magie ist nicht verschwunden. Sie wartet darauf, dass jemand mehr Liebe in diese Welt bringt." CR CR>
           <TELL "Die Sonne geht auf, blass und kalt. Pip hat getan, was möglich war." CR CR>
           <WT-ROUNDS-EPILOGUE>
           <TELL "*** Pip hat gerettet, was von Wrenfold zu retten war ***" CR>)>
    <FINISH>>

<ROUTINE LATCH-F ()
    <COND (<AND <VERB? EXAMINE> <FSET? ,DISPLAY-CASE ,OPENBIT>>
           <TELL "Die Messingzunge ist vom Glas frei und wird sich wieder über den Rand einhaken, wenn Pip das Gehäuse schließt." CR>)
          (<VERB? MOVE RAISE> <PERFORM ,V?OPEN ,DISPLAY-CASE>)
          (<VERB? OPEN CLOSE> <PERFORM ,PRSA ,DISPLAY-CASE>)>>

<ROUTINE CART-WHEELS-F ()
    <COND (<VERB? PUSH> <PERFORM ,V?PUSH ,SCRAP-CART>)
          (<VERB? SPIN>
           <COND (,CART-MOVED <TELL "Das Vorderrad schwingt auf seiner Achse. Der Wagen ist frei von der Pforte." CR>)
                 (T <TELL "Der vordere Rand schleifet gegen den Torpfosten. Der ganze Wagen braucht einen Stoß." CR>)>)
          (<VERB? EXAMINE>
           <COND (,CART-MOVED <TELL "Vier rostige Linien enden gleich hinter dem Tor. Die Ränder stehen jetzt frei von dem Pfosten." CR>) (T <TELL "Die Vorderfelge hat einen hellen Streifen auf dem Torpfosten gerieben, die Hinterräder sitzen noch direkt auf den Schienen." CR>)>)>>

<ROUTINE DETAIL-SAILBOAT-F ()
    <COND (<VERB? PUSH> <TELL "Der Rumpf rockt zweimal und setzt sich auf seinem Kiel." CR>)
          (<VERB? PLAY> <TELL "Die Pfeife bläst in das kleine Segel. „Whoosh! Das Segelboot bobt auf einem imaginären Meer aus Sägemehl." CR>)
          (<VERB? RUB> <TELL "Das Rohr gleitet mit dem Finger am Rumpf entlang. Am spitzen Ende ist das Holz glatt genug, um keine einzige Welle zu fangen." CR>)>>

<ROUTINE DETAIL-WOODEN-TRAIN-F ()
    <COND (<VERB? PUSH> <TELL "Der Zug rollt einen Finger lang. Sein letztes Rad zieht einen roten Streifen über die Bank." CR>)
          (<VERB? PLAY MOVE> <TELL "\"Choo-choo!\" Pip zieht den Zug entlang eines Risses in der Bank, als wäre es eine Eisenbahnlinie." CR>)
          (<VERB? LISTEN> <TELL "Der kleine Motor ist leise. Pip macht eine Pfeife klein genug für seinen Schornstein." CR>)>>

<ROUTINE DETAIL-WOODEN-DUCK-F ()
    <COND (<VERB? PUSH> <TELL "Die Ente rollt sich im Kreis auf ihrem einen guten Rad und stößt Pips Daumen." CR>)
          (<VERB? PLAY> <TELL "\"Quack, quack\", sagt Pip für die Ente, die es noch nicht sagen kann. Die Ente kippt, als ob sie einverstanden wäre." CR>)
          (<VERB? KNOCK> <TELL "Die Pfeife klopft den hohlen Bauch der Ente an. Sie antwortet mit einem kleinen hölzernen Kluck, der nahe genug ist." CR>)>>

<ROUTINE MUSIC-TOOTH-F ()
    <COND (<VERB? RUB> <TELL "Ein winziges Summen kitzelt Pips Fingerspitze, während die Note abstirbt." CR>)>>

<ROUTINE DISTANT-TICK-F ()
    <COND (<VERB? LISTEN> <TELL "Tick ... tick. Es ist am lautesten unter dem Schreibtisch, wo die Bretter nach unten führen." CR>)>>

<ROUTINE DETAIL-PAINT-MARK-F ()
    <COND (<VERB? READ> <TELL "Der rote Pfeil zeigt nach Osten, in Richtung Mailbox." CR>)
          (<VERB? FOLLOW> <DO-WALK ,P?EAST>)
          (<VERB? RUB> <TELL "Die Farbe ist trocken und etwas schuppig. Wer auch immer den Pfeil gemalt hat, hat es in Eile getan." CR>)>>

<ROUTINE COUNTER-STEPS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-DOWN> <DO-WALK ,P?DOWN>)>>

<ROUTINE LOFT-RUNGS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-DOWN> <DO-WALK ,P?DOWN>)>>

<ROUTINE STUDY-STAIRS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-DOWN> <DO-WALK ,P?OUT>)>>

<ROUTINE RACK-TOOL-F ()
    <COND (<VERB? TAKE>
           <V-TAKE>
           <COND (<IN? ,PRSO ,WINNER> <FCLEAR ,PRSO ,NDESCBIT>)>
           <RTRUE>)>>

<ROUTINE SQUARE-PATHS-F ()
    <COND (<VERB? RUB>
           <TELL "Die Holzpflastersteine werden glatt und rund von Jahren von kleinen Füßen getragen - Spielzeugfüße, Gnomfüße, Kinderstiefel." CR>)
          (<VERB? FOLLOW>
           <TELL "Der rote Pfeil auf den Kopfsteinpflastern zeigt nach Osten in Richtung Briefkasten." CR>)
          (<VERB? KNOCK>
           <TELL "Pfeifenstempel auf den Kopfsteinpflastern. Tock, tock - es sind hohlen kleine Holzblöcke, wie ein Riesenxylophon." CR>)>>

<ROUTINE MAILBOX-SNOW-F ()
    <COND (<VERB? PLAY>
           <TELL "Pip schaufelt eine kleine Höhle in der Drift, gerade groß genug, um hineinzusitzen. Es ist überraschend gemütlich aus dem Wind." CR>)
          (<VERB? KICK RUB>
           <TELL "Die Drift ist oben hart verkrustet. Pips Stiefel knirscht unten in pulverförmigen Schnee." CR>)>>

<ROUTINE TOWN-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Wrenfold ist eine kleine Stadt mit schiefen Dächern und verschneiten Schornsteinen. Jedes Fenster ist heute Nacht dunkel. In jedem Haus, Pip weiß, liegen Spielzeuge sehr still." CR>)
          (<VERB? LISTEN>
           <TELL "Die ganze Stadt ist gedämpft. Keine Musikboxen, keine Blechtrommeln, keine Spielzeugzüge, die unter Betten rasseln. Nur der Glockenturm, tickt." CR>)>>

<ROUTINE DEN-ENTRANCE-F ()
    <COND (<VERB? RUB>
           <TELL "Ein paar orangefarbene Haare sind auf dem Draht gefangen. Jemand kommt und geht oft auf diese Weise." CR>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an eine Kiste neben der Öffnung. Vom Bett kommt ein kleines, erschrockenes Schnuppern." CR>)>>

<ROUTINE BENCH-SHAVINGS-F ()
    <COND (<VERB? SMELL>
           <TELL "Die Locken riechen nach frischer Zeder, süß und sauber, wie das Innere eines neuen Bleistifts." CR>)
          (<VERB? PLAY KICK>
           <TELL "Pip wirft eine Locke in die Luft und fängt sie auf seinem Kopf wie ein Hut. Es sieht sehr gut aus." CR>)
          (<VERB? TAKE>
           <TELL "Pip nimmt eine Locke, legt sie dann zurück. Es gibt wichtigere Dinge, die man heute Abend tragen kann." CR>)>>

<ROUTINE WORK-LAMP-F ()
    <COND (<VERB? RUB>
           <TELL "Der Messington ist warm. Pip hält seine Hände dicht daneben und spürt, wie die Kälte aus seinen Fingern geht." CR>)
          (<VERB? SMELL>
           <TELL "Die Lampe riecht nach warmem Messing und ein wenig Lampenöl. Es ist der Geruch von Großvater, der spät gearbeitet hat." CR>)
          (<VERB? MOVE PUSH>
           <TELL "Der gelenkige Arm schwingt ein wenig, und der goldene Lichtkreis gleitet über " THE ,HALF-FINISHED-TOYS ,PERIOD>)>>

<ROUTINE HEART-CHAMBER-F ()
    <COND (<VERB? RUB>
           <TELL "Pip legt eine Hand auf das nächste Rohr. ">
           <COND (,KEY-WOUND <TELL "Es pocht sanft, warm wie eine Katze, mit jedem Schlag des Herzens." CR>)
                 (T <TELL "Es ist kalt und still." CR>)>)
          (<VERB? KNOCK LISTEN>
           <TELL "Die Pfeife klopft an eine Pfeife. Ting - der Ton läuft bis in die Decke und kommt von weit her zurück, als ob die ganze Werkstatt zuhörte." CR>)>>

<ROUTINE BENCH-SHELF-F ()
    <COND (<VERB? RUB>
           <TELL "Pfeife läuft mit einer Hand am Holz entlang. Es ist rauh mit kleinen Einschnitten, und einer von ihnen hat fast genau die Form eines Sterns." CR>)
          (<VERB? KNOCK>
           <TELL "Tock, tock. Die Werkzeuge auf dem Rack jingle als Antwort." CR>)>>

<ROUTINE COUNTER-TOP-F ()
    <COND (<VERB? RUB>
           <TELL "Pip rutscht mit einem Finger über das polierte Holz. Es quietscht und Pips Finger kommt ein wenig staubig weg." CR>)
          (<VERB? KNOCK>
           <TELL "Pfeife klopft an die Arbeitsplatte. Hinter dem Glas geben die ausgestellten Spielzeuge ein kleines Rasseln ab." CR>)>>

<ROUTINE WORKSHOP-HEART-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Spielzeuge stehen im Kreis um die große Messingmaschine.">
           <COND (,KEY-WOUND
                  <TELL " Die Pfeifen summen. Ein Spielzeug zuckt.">)
                 (T
                  <TELL " Die Messingrohre sind still und kalt.">)>
           <TELL " Der enge Gang führt zurück ins Arbeitszimmer." CR>)>>

;"Optional field routes."

;"Adventure-specific optional routes. Each repair is monotone and cannot make the original route unwinnable."
<GLOBAL WT-DOUBLE-MOULD-DONE <>>
<GLOBAL WT-PEG-GAUGE-DONE <>>
<GLOBAL WT-ADJUSTABLE-RAMP-DONE <>>
<GLOBAL WT-SPRING-CATCH-DONE <>>

<ROUTINE WT-SCARRED-CLAMP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SCARRED-CLAMP> <TELL "Tolliver hat eine Seite der Klemme so tief gesägt, dass sie von einem Lehrling erreicht werden konnte." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-SCARRED-CLAMP>
        <TELL "Das Rohr stößt es um eine halbe Drehung. Der Draht hört auf, an seiner Narbe zu reiben." CR> <RTRUE>)>>

<ROUTINE WT-PAINT-STIRRER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PAINT-STIRRER> <TELL "Ein Ende ist genau wie die Fenster des alten Ladens gefärbt. Das andere ist überhaupt keine Farbe, um das Holz zu retten, wo die Hände gehen." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-PAINT-STIRRER>
        <TELL "Pip zieht es an den Rand und drückt die Späne mit dem unlackierten Ende zurück." CR> <RTRUE>)>>

<ROUTINE WT-DOUBLE-MOULD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-DOUBLE-MOULD> <TELL "Die Zinntestente kopiert die Holzente auf der Werkbank, aber das linke Rad braucht die flachere Bohrung. Das Rohr kann an der mit einem einzigen Kratzer markierten Seite erkennen." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE LOOK-UNDER> <THIS-IS-IT ,WT-DOUBLE-MOULD>
        <COND (,WT-DOUBLE-MOULD-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-DOUBLE-MOULD-DONE T>)>
        <TELL "Das Rohr bürstet den Raum sauber. Der flachere Druck hat DUCK LEFT in den Boden gekratzt." CR> <RTRUE>)>>

<ROUTINE WT-LEATHER-GUARD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-LEATHER-GUARD> <TELL "Der Wärter hat die gleichen drei Stiche wie Pips Schürze. Tolliver machte es absichtlich fingerklein." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-LEATHER-GUARD>
        <TELL "Pip glättet das Leder nach unten. Es bedeckt den Splitter mit einer Locke, die wie ein Lächeln aussieht." CR> <RTRUE>)>>

<ROUTINE WT-BENT-CALIPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BENT-CALIPER> <TELL "Kaliber messen den Radsitz; die linke Vertiefung ist flacher als die rechte." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-BENT-CALIPER>
        <TELL "Das Rohr lässt den Bremssattel links eine Kerbe kurz. Die Ente zieht jetzt nicht eine Seite." CR> <RTRUE>)>>

<ROUTINE WT-PEG-GAUGE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PEG-GAUGE> <TELL "Das Messgerät stoppt bei der neuen Messung. Wenn man das linke Rad wieder falsch macht, würde es seine Felge gegen den Rahmen klemmen." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-PEG-GAUGE>
        <COND (<NOT ,WT-DOUBLE-MOULD-DONE> <TELL "Untersuchen Sie die Abdrücke für das linke Rad und stellen Sie dann den Bremssattel auf das Rahmenbrett." CR> <RTRUE>)>
        <COND (,WT-PEG-GAUGE-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-PEG-GAUGE-DONE T>)>
        <TELL "Pip drückt das Messgerät auf die flache Markierung und lässt einen kleinen Streifen Waldgrün darüber." CR> <RTRUE>)>>

<ROUTINE WT-PAPER-PATTERN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PAPER-PATTERN> <TELL "Tolliver machte seine Schürze aus der gleichen Form, nur breit genug für den Mittelfinger seiner Hand." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-PAPER-PATTERN>
        <TELL "Die kurze Seite hat eine kleine Notiz im Bleistift: LEAVE ROOM FOR ANOTHER PAIR OF HANDS." CR> <RTRUE>)>>

<ROUTINE WT-BLUE-COUNTERWEIGHT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BLUE-COUNTERWEIGHT> <TELL "Das Gegengewicht ist schwerer als es aussieht. Heben Sie es nur so weit an, dass die kleinste Lücke in den Trocknungslinien entsteht." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,WT-BLUE-COUNTERWEIGHT>
        <TELL "Der erste Faden steigt an, ohne einen Tropfen Farbe zu schütteln." CR> <RTRUE>)>>

<ROUTINE WT-ADJUSTABLE-RAMP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-ADJUSTABLE-RAMP> <TELL "Das Gleis benötigt die Radtiefe aus dem Achsschlitz, bei leerem Maß driftet die Ente zur Kante hin." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-ADJUSTABLE-RAMP>
        <COND (<NOT ,WT-PEG-GAUGE-DONE> <TELL "Markieren Sie die Tiefe im Achsschlitz, bevor Sie eine Rampe für zwei Räder bauen, die nicht zusammenpassen." CR> <RTRUE>)>
        <COND (,WT-ADJUSTABLE-RAMP-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-ADJUSTABLE-RAMP-DONE T>)>
        <TELL "Die Ente geht geradeaus den ersten Ein-Zoll-Abhang hinunter. Die Höhe der Rampe wird sie nicht aus dem Regal werfen." CR> <RTRUE>)>>

<ROUTINE WT-DIVIDERS-COMB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-DIVIDERS-COMB> <TELL "Die Zähne sind weiter voneinander entfernt, als sie sein müssen. Jemand hat Raum für Muster gelassen, die noch nicht gezeichnet wurden." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-DIVIDERS-COMB>
        <TELL "Pip zieht den Kamm gerade und gibt ihn zurück, so dass sich die nächste Schublade sanft schließt." CR> <RTRUE>)>>

<ROUTINE WT-SPRING-CATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SPRING-CATCH> <TELL "Der blasse Zahn hält die Ente zwischen den Prüfungen sicher auf dem Regal, eine fertige Rampe und die Ablesung des Rades sind die beiden Prüfungen." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-SPRING-CATCH>
        <COND (<NOT ,WT-ADJUSTABLE-RAMP-DONE> <TELL "Stellen Sie die einstellbare Rampe mit der Achstiefe ein, bevor Sie die Ente loslassen." CR> <RTRUE>)>
        <COND (,WT-SPRING-CATCH-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-SPRING-CATCH-DONE T> <MOVE ,WT-TIN-DUCK ,WT-DUCK-TEST-TRACK> <FSET ,WT-TIN-DUCK ,TOUCHBIT>)>
        <TELL "Pip zieht den Fang und die Zinnente rollt sechs Zoll, ohne zu kippen. Sechs Zoll ist anscheinend ein ziemlich langer Weg für einen ersten Ausflug." CR> <RTRUE>)>>

<ROUTINE WT-FELT-BRUSH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-FELT-BRUSH> <TELL "In der Mitte gehen die Borsten in zwei Richtungen. Pfeife bürstete gegen das Korn, wenn niemand zusah." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-FELT-BRUSH>
        <TELL "Rohr glättet es mit dem Korn. Die Bürste passt besser so." CR> <RTRUE>)>>
<GLOBAL WT-KEEPER-LOG-DONE <>>
<GLOBAL WT-TILTED-MIRROR-DONE <>>
<GLOBAL WT-STRANDED-CHAIN-DONE <>>
<GLOBAL WT-DOUBLE-CATCH-DONE <>>

<ROUTINE WT-LACED-RUNG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-LACED-RUNG> <TELL "Ein alter Draht näht die rissige Sprosse zum steifsten Balken und hält, wenn Pip das Gewicht in der Nähe seiner Mitte hält." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-LACED-RUNG>
        <TELL "Pip zieht sein loses Ende durch den Stich und macht den Zehenraum groß genug." CR> <RTRUE>)>>

<ROUTINE WT-YELLOW-LENS-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-YELLOW-LENS> <TELL "Das frostierte Gesicht weicht das Licht. Legen Sie dieses Gesicht in Richtung der Schläfer, nicht in Richtung des kalten Spiegels." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-YELLOW-LENS>
        <TELL "Das Rohr dreht die vernebelte Fläche zum Quadrat hin. Zwei harte Punkte werden zu einem weichen Kreis." CR> <RTRUE>)>>

<ROUTINE WT-SEED-TRAY-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SEED-TRAY> <TELL "Das Tablett hat einen langen Rücken; es fängt die Samen, die sonst herunterrollen und den Lampenmechanismus verklemmen würden." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-SEED-TRAY>
        <TELL "Pip schiebt das Tablett den letzten Nagelkopf hinauf und lauscht den Samen, die zusammen bergauf rutschen." CR> <RTRUE>)>>

<ROUTINE WT-KEEPER-LOG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-KEEPER-LOG> <TELL "Heute Abend zwinkern die Lampen von unten nach oben; der Spiegel zeigt nur geradeaus, wenn sie stehen bleiben. Eine Stiftmarke hat die Form eines Pfeils zurück zum Quadrat." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-KEEPER-LOG>
        <COND (,WT-KEEPER-LOG-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-KEEPER-LOG-DONE T>)>
        <TELL "Tollivers letzte Schicht beginnt \"KEIN FLOTTLICH. ICH MÖCHTE NICHT JEDEN EINMAL WACHEN.\"" CR> <RTRUE>)>>

<ROUTINE WT-MILKY-PANE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-MILKY-PANE> <TELL "Die Lippe der Scheibe ist trocken, ihr milchiges Finish sollte der hellen Seite zugewandt sein, so dass die Außenseite trüb bleibt." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-MILKY-PANE>
        <TELL "Pip reibt einen Nagel Breite von Frost von der Lippe und lässt das gute Gesicht in Ruhe." CR> <RTRUE>)>>

<ROUTINE WT-TILTED-MIRROR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-TILTED-MIRROR> <TELL "Nachdem Sie das Halterprotokoll gelesen haben, stellen Sie den Spiegel über die erste niedrige Lampe. Das Quadrat sollte nicht wie eine Morgendämmerung bis zur Morgendämmerung aussehen." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-TILTED-MIRROR>
        <COND (<NOT ,WT-KEEPER-LOG-DONE> <TELL "Lesen Sie zuerst das Halterprotokoll. Es erklärt, welche Lampe zu signalisieren ist und warum die hohen Häuser dunkel bleiben sollten." CR> <RTRUE>)>
        <COND (,WT-TILTED-MIRROR-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-TILTED-MIRROR-DONE T>)>
        <TELL "Die niedrige Lampe bekommt ein Lichtdreieck. Die hohen Fenster bleiben dunkel." CR> <RTRUE>)>>

<ROUTINE WT-WICK-DRUM-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WICK-DRUM> <TELL "Es gibt genug Kerzenwick, um die ganze Nacht zu laufen, wenn keiner in die falsche Maschine eingespeist wird." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-WICK-DRUM>
        <TELL "Pip lockert sich ab. Der neue Teil kräuselt sich freundlich, anstatt zu schnappen." CR> <RTRUE>)>>

<ROUTINE WT-SPRUNG-SHUTTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SPRUNG-SHUTTER> <TELL "Wenn man es von Hand schließt, wird die alte Papierlippe gekneift. Wenn man den Fang zuerst anhebt, wird das nicht der Fall sein." CR> <RTRUE>)
       (<VERB? CLOSE> <THIS-IS-IT ,WT-SPRUNG-SHUTTER>
        <TELL "Eine Feder zittert zweimal. Man hält das alte Papier mit dem Finger klar, bis der Entwurf aufhört." CR> <RTRUE>)>>

<ROUTINE WT-STRANDED-CHAIN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-STRANDED-CHAIN> <TELL "Senken Sie diese Lampe nur, wenn der Spiegel den Fuß des Platzes erleuchtet. Er hält die erste Stufe sichtbar, ohne die Räume im Obergeschoss zu überfluten." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-STRANDED-CHAIN>
        <COND (<NOT ,WT-TILTED-MIRROR-DONE> <TELL "Richten Sie den Signalspiegel auf die niedrige Lampe, bevor Sie sie von ihrer Kette nehmen." CR> <RTRUE>)>
        <COND (,WT-STRANDED-CHAIN-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-STRANDED-CHAIN-DONE T>)>
        <TELL "Pip senkt es einen vorsichtigen Zoll. Ein dünner Lichtkreis schließt sich um den Marker in den Pflastern." CR> <RTRUE>)>>

<ROUTINE WT-CEDAR-PLUG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CEDAR-PLUG> <TELL "Die Stege des Stopfens entsprechen der Form eines gebogenen Schwalbenflügels. Die Herde versuchte hier durchzukommen, als die Kälte aufkam." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-CEDAR-PLUG>
        <TELL "Pip fegt ein wenig Wurmstaub aus und lässt den Stecker an seinem Platz." CR> <RTRUE>)>>

<ROUTINE WT-DOUBLE-CATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-DOUBLE-CATCH> <TELL "Sobald die niedrige Lampe ihren Marker leuchtet, übergibt dieser Fang das Glühen von Lampe zu Lampe, ohne die hohen Fenster zu sprengen." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-DOUBLE-CATCH>
        <COND (<NOT ,WT-STRANDED-CHAIN-DONE> <TELL "Senken Sie die Kette bei Low Lamp Platform zuerst." CR> <RTRUE>)>
        <COND (,WT-DOUBLE-CATCH-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-DOUBLE-CATCH-DONE T>)>
        <TELL "Der Fang klickt zweimal. Eine Lampe nach der anderen blinkt an, als würde sie ein zögerndes Auge öffnen." CR> <RTRUE>)>>

<ROUTINE WT-CHINA-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CHINA-CUP> <TELL "Die ersten Tropfen bilden separate Ringe. Der letzte landet zu langsam, um einen neuen Ring zu beginnen." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,WT-CHINA-CUP>
        <TELL "Pip legt einen Finger auf den Rand und spürt den dritten Hahn durch das Porzellan." CR> <RTRUE>)>>
<GLOBAL WT-CHALK-ROUTE-DONE <>>
<GLOBAL WT-BLUE-LEDGER-DONE <>>
<GLOBAL WT-RED-LEVER-DONE <>>
<GLOBAL WT-WOODEN-MOUTH-DONE <>>

<ROUTINE WT-HINGED-SLOT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-HINGED-SLOT> <TELL "Schrottdraht hat die Feder repariert, ohne die abgebrochene Farbe zu bedecken, die RETURN liest." CR> <RTRUE>)
       (<VERB? OPEN> <THIS-IS-IT ,WT-HINGED-SLOT>
        <TELL "Der Schlitz knarrt auf und setzt sich dann in der Breite eines Fingers nieder." CR> <RTRUE>)>>

<ROUTINE WT-CHALK-ROUTE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CHALK-ROUTE> <TELL "Ein dicker Pfeil bedeutet, zum Quadrat zu tragen. Ein dünner Pfeil bedeutet, zurück zum Spielzeug zu tragen, das es geschrieben hat, unabhängig davon, ob sie an derselben Adresse leben oder nicht." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-CHALK-ROUTE>
        <COND (,WT-CHALK-ROUTE-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-CHALK-ROUTE-DONE T>)>
        <TELL "Pip findet einen dünnen Pfeil unter einem Abrieb und verfolgt ihn mit einer sauberen Fingerspitze." CR> <RTRUE>)>>

<ROUTINE WT-RED-SPOOL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-RED-SPOOL> <TELL "Der Faden verläuft über die gesamte Länge des Zählers, bevor er einen Umschlag erreicht, und man kann nicht erwarten, dass ein geteilter Rand eine Richtung für ihn wählt." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-RED-SPOOL>
        <TELL "Pip nimmt eine einzige Drehung aus dem Split und ruht das gute Ende unter dem Rand." CR> <RTRUE>)>>

<ROUTINE WT-BLUE-LEDGER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BLUE-LEDGER> <TELL "Ein Hauptbuch mit Weiterleitungsadressen, einige durchgestrichen. Ein Spielzeug, das ausgezogen ist, verlangte nicht unbedingt keine Post mehr." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-BLUE-LEDGER>
        <COND (<NOT ,WT-CHALK-ROUTE-DONE> <TELL "Ohne zu wissen, welche Markierungen eine Rückfahrt bedeuten, ist das Hauptbuch nur eine Liste von Namen." CR> <RTRUE>)>
        <COND (,WT-BLUE-LEDGER-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-BLUE-LEDGER-DONE T>)>
        <TELL "Pip liest: RED FOX, KEINE NEUE ADDRESS. RETURN TO SENDER? Das Fragezeichen sieht viel später aus als der Rest." CR> <RTRUE>)>>

<ROUTINE WT-THIN-FLAP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-THIN-FLAP> <TELL "Unter der Klappe befindet sich eine Gelenkreparatur in einem anderen Rotton, so wie jemand sie nach der ersten Adresse repariert hat." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,WT-THIN-FLAP>
        <TELL "Pip dreht es gerade genug, um die alte Adresse in all seinen verblassten, sorgfältigen Briefen zu sehen." CR> <RTRUE>)>>

<ROUTINE WT-BLANK-SLIDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BLANK-SLIDER> <TELL "Der Name eines Gastwirts wurde ausgekratzt, aber die Form eines Buchstabens ist immer noch neben dem Schlitz sichtbar." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-BLANK-SLIDER>
        <TELL "Pip drückt den Rohling über die abgenutzte Markierung. Für einen Moment sieht der fehlende Buchstabe aus, als wäre er zurückgelegt worden." CR> <RTRUE>)>>

<ROUTINE WT-STAMP-PAD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-STAMP-PAD> <TELL "Nur die rechte Ecke nimmt Tinte auf. Die Stempel in der Mitte sind zu trocken, um eine Adresse zu erkennen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-STAMP-PAD>
        <TELL "Die Pip drückt leicht. Die Ferse einer Hand kommt mit einem blauen Halbmond davon." CR> <RTRUE>)>>

<ROUTINE WT-BRASS-GUIDE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BRASS-GUIDE> <TELL "Es hat drei Slots und einen glatten Platz. Irgendwann könnte es ein Paket geben, das nicht in einen Slot passt." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-BRASS-GUIDE>
        <TELL "Pip dreht den Guide um zu sehen, wie viel größer seine leere Seite ist." CR> <RTRUE>)>>

<ROUTINE WT-RED-LEVER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-RED-LEVER> <TELL "Ziehen Sie es nur, wenn das tote Briefregister den Absender identifiziert: Red Fox ist eine Rückkehr, die noch irgendwo hin muss." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-RED-LEVER>
        <COND (<NOT ,WT-BLUE-LEDGER-DONE> <TELL "Überprüfen Sie den dünnen Pfeil auf der Schneetreppe und lesen Sie das blaue Hauptbuch, um herauszufinden, wo die Antwort gesendet wurde." CR> <RTRUE>)>
        <COND (,WT-RED-LEVER-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-RED-LEVER-DONE T>)>
        <TELL "Die Pip zieht an der Pause. Ein Messingbuchstabe F ersetzt R am Rad, und der Fuchsbrief bleibt auf der Route." CR> <RTRUE>)>>

<ROUTINE WT-COOL-GLUEPOT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-COOL-GLUEPOT> <TELL "Kochmehlkleber ist nicht gut, wenn es nach Essig riecht. Dieser riecht immer noch nach Weizen." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,WT-COOL-GLUEPOT>
        <TELL "Der frische Geruch lässt Pip sich an das Mittagessen erinnern, das schon sehr lange her ist." CR> <RTRUE>)>>

<ROUTINE WT-WOODEN-MOUTH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOODEN-MOUTH> <TELL "Die Rückseite des Schlitzes öffnet sich nur dann zur Route des Fuchses hin, wenn die Weiterleitungsuhr sie wirklich verändert hat." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-WOODEN-MOUTH>
        <COND (<NOT ,WT-RED-LEVER-DONE> <TELL "Stellen Sie den roten Hebel so ein, dass der Brief des Fuchses weitergeleitet wird, bevor Sie den Versandschlitz verwenden." CR> <RTRUE>)>
        <COND (,WT-WOODEN-MOUTH-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-WOODEN-MOUTH-DONE T>)>
        <TELL "Der Brief läuft zu weit, um ihn zu erreichen, und fällt in den engen Kasten. Irgendwo weit unter einem Holzklapper heißt es geliefert." CR> <RTRUE>)>>

<ROUTINE WT-ROLLER-FRAME-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-ROLLER-FRAME> <TELL "Der Rahmen hat auf einer Seite eine zusätzliche Kerbe, so dass ein Papier, das für die alte Form zu breit ist, noch getrocknet werden kann." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-ROLLER-FRAME>
        <TELL "Pip versucht die breite Kerbe und legt kein Papier hinein. Die leere Lücke sieht wichtig aus." CR> <RTRUE>)>>
<GLOBAL WT-CHECKED-LEDGER-DONE <>>
<GLOBAL WT-CAST-SOCKET-DONE <>>
<GLOBAL WT-SHORT-JACK-DONE <>>
<GLOBAL WT-SIDE-BOLT-DONE <>>

<ROUTINE WT-RUNG-CRADLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-RUNG-CRADLE> <TELL "Eine hinter der Wiege versteckte stumpfe Stufe hält die Hufe von den Metalllocken fern, der untere Trum ist mit losen Fugen gekennzeichnet." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-RUNG-CRADLE>
        <TELL "Pip drückt die Wiege flach gegen die Wand, so dass die am wenigsten scharfe Kante in einen Fuß zu halten." CR> <RTRUE>)>>

<ROUTINE WT-WHISKER-BRUSH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WHISKER-BRUSH> <TELL "Jemand benutzte diesen Pinsel, um Wolle aus einem Beingelenk zu necken, anstatt die Wolle wegzukratzen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-WHISKER-BRUSH>
        <TELL "Pip befreit ein wenig graue Locke von der Bürste und lässt es auf dem Nagel gefangen." CR> <RTRUE>)>>

<ROUTINE WT-CHECKED-LEDGER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CHECKED-LEDGER> <TELL "Ein Kasten um den Namen des Zinnmaultiers bedeutet, die anderen Beine zu halten. Der Ersatz braucht nur Gewicht zu tragen, nicht zu passen." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-CHECKED-LEDGER>
        <COND (,WT-CHECKED-LEDGER-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-CHECKED-LEDGER-DONE T>)>
        <TELL "Zwei Beine tragen das Vordergewicht, die Halterung hinten muss seitlich sitzen. Die handschriftliche Bemerkung lautet: \"Lasst es sich nicht umdrehen, wenn es laufen wird.\"" CR> <RTRUE>)>>

<ROUTINE WT-WOBBLE-FRAME-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOBBLE-FRAME> <TELL "Das Gewicht des dritten Beins bewegt sich seitwärts. Sehen Sie, wie weit der Rahmen gibt, bevor die andere Seite es fangen muss." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-WOBBLE-FRAME>
        <TELL "Das Rohr drückt das lose Ende. Es setzt sich erst ab, nachdem beide unteren Schuhe unten sind." CR> <RTRUE>)>>

<ROUTINE WT-CAST-SOCKET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CAST-SOCKET> <TELL "Drehen Sie den Schlitz für das Maultier vom Hauptbuch seitwärts. Sein neues Bein wird Gewicht tragen, ohne die alten Beine zu verdrängen." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-CAST-SOCKET>
        <COND (<NOT ,WT-CHECKED-LEDGER-DONE> <TELL "Lesen Sie das geprüfte Hauptbuch. Die Messungen sind in Bleistift neben der Box, nicht auf die Steckdose gestempelt." CR> <RTRUE>)>
        <COND (,WT-CAST-SOCKET-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-CAST-SOCKET-DONE T>)>
        <TELL "Die Buchse dreht sich nur, bis sie einen seitlichen Schlitz hat, der hell genug ist, um durchzusehen." CR> <RTRUE>)>>

<ROUTINE WT-PIVOT-PIN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PIVOT-PIN> <TELL "Ein gebrochenes Ende ist so glatt wie Knochen. Der Chip sieht neu aus, aber er ist seit mehr als einem Winter da." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-PIVOT-PIN>
        <TELL "Man setzt den Stift zur Hälfte zurück. Er hält das Scharnier davon ab, an seiner äußersten Kante zu wackeln." CR> <RTRUE>)>>

<ROUTINE WT-FELT-FILTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-FELT-FILTER> <TELL "Wenn man den Filter gerade nach oben hebt, hebt man den Metallstaub mit. Lässt man ihn locker, bobt er und schickt den Staub weiter hinein." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,WT-FELT-FILTER>
        <TELL "Die Pfeife hebt sie an, bis die ersten Tropfen klar werden. Der Rest braucht Zeit." CR> <RTRUE>)>>

<ROUTINE WT-WOOL-PAD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOOL-PAD> <TELL "Das runde Pflaster ist weicher als der Rest. Es wurde geschnitten, um Platz für einen Joint zu lassen, nicht um einen Fleck zu verbergen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-WOOL-PAD>
        <TELL "Pip fühlt eine dicke Naht und läuft mit einem Daumen um den freien Scharnierraum." CR> <RTRUE>)>>

<ROUTINE WT-SHORT-JACK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SHORT-JACK> <TELL "Ein Stummelheber mit flachem Sitz. Der Huf würde das Gewicht nehmen, wenn der Winkel richtig wäre." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-SHORT-JACK>
        <COND (<NOT ,WT-CAST-SOCKET-DONE> <TELL "Der Wagenheber wackelt im falschen Winkel. Das Gewicht würde gleich abrutschen." CR> <RTRUE>)>
        <COND (,WT-SHORT-JACK-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-SHORT-JACK-DONE T>)>
        <TELL "Rohr erleichtert das Gewicht auf den Ersatz. Der kurze Huf berührt sich, bevor die Rückseite der Buchse die Bretter berührt." CR> <RTRUE>)>>

<ROUTINE WT-COUNTER-MAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-COUNTER-MAT> <TELL "Die Lippe wird durch Rollen getragen, nicht durch Laufen. Kleine Räder benutzten diesen Platz, bevor die neuen Schuhe hier ausprobiert wurden." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-COUNTER-MAT>
        <TELL "Pip zieht die Matte, um die schmalste Ecke zu bedecken. Es bleibt an Ort und Stelle unter dem flachen kleinen Messer." CR> <RTRUE>)>>

<ROUTINE WT-SIDE-BOLT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SIDE-BOLT> <TELL "Wenn die erste Stufe Gewicht trägt, öffnen Sie die untere Seite. Ein gutes repariertes Maultier kann das hohe Tor verweigern." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-SIDE-BOLT>
        <COND (<NOT ,WT-SHORT-JACK-DONE> <TELL "Senken Sie den Bube im Mule Trial Pen, bevor Sie das Trainingstor öffnen." CR> <RTRUE>)>
        <COND (,WT-SIDE-BOLT-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-SIDE-BOLT-DONE T> <MOVE ,WT-TIN-MULE ,WT-KNEE-HIGH-GATE> <FSET ,WT-TIN-MULE ,TOUCHBIT>)>
        <TELL "Die Pfeife zieht sie auf. Das geflickte Maultier geht mit einem absichtlich breiten Schritt durch." CR> <RTRUE>)>>

<ROUTINE WT-PASTE-JAR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PASTE-JAR> <TELL "Feuchte Paste ist sauer am Rand und milder direkt darunter. Heute kann die Arbeit warten, bis die Paste abbindet." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,WT-PASTE-JAR>
        <TELL "Pip schnüffelt und setzt das Glas zurück und lässt sein Wasser ruhig genug, um sich niederzulassen." CR> <RTRUE>)>>
<GLOBAL WT-NOTCHED-CAST-LIST-DONE <>>
<GLOBAL WT-HIDDEN-PULLEY-DONE <>>
<GLOBAL WT-DIMMER-TONGUE-DONE <>>
<GLOBAL WT-PADDED-CLEAT-DONE <>>

<ROUTINE WT-WOVEN-HASP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOVEN-HASP> <TELL "Die Zunge ist aus Wolle statt aus Eisen. Wer den Kasten schließen wollte, erwartete ein wenig nachgeben in den Deckel." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,WT-WOVEN-HASP>
        <TELL "Pfeife hebt die Zunge. Der Deckel öffnet einen Atemzug und riecht nach Zimt." CR> <RTRUE>)>>

<ROUTINE WT-WOODEN-SLIPPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOODEN-SLIPPER> <TELL "Markierungen auf dem Rist zeigen, dass dieser Schuh von innen gesohlt wurde. Jemand tanzte direkt durch die erste Sohle." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-WOODEN-SLIPPER>
        <TELL "Das Holz ist kalt; das Seidenfutter verwendet weiterhin die Form des fehlenden Fußes." CR> <RTRUE>)>>

<ROUTINE WT-NOTCHED-CAST-LIST-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-NOTCHED-CAST-LIST> <TELL "Die fehlende Rolle ist The Fox. Das letzte Mal stieg der Vorhang von der Seite, so dass niemand in vollem Licht eintreten musste." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-NOTCHED-CAST-LIST>
        <COND (,WT-NOTCHED-CAST-LIST-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-NOTCHED-CAST-LIST-DONE T>)>
        <TELL "Die Linie des Fuchses, fast weggerieben: WENN SIE MICH EINEN KLEINEN DUNKEL LAUFEN, KANN ICH STARTEN." CR> <RTRUE>)>>

<ROUTINE WT-PAPER-CONE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PAPER-CONE> <TELL "Ein gutes Flüstern sollte entlang der Vorhänge laufen, nicht durch die Dachsparren." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,WT-PAPER-CONE>
        <TELL "Pip hört ein winziges knarren, wo eine nadel hineingeht und aus altem holz kommt." CR> <RTRUE>)>>

<ROUTINE WT-IRON-COSTUME-HOOK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-IRON-COSTUME-HOOK> <TELL "Das Fuchskostüm hing hier lange genug, um einen Fleck am Haken zu polieren. Es musste nicht neu aussehen, um es wert zu sein, zurückgelegt zu werden." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-IRON-COSTUME-HOOK>
        <TELL "Pip reibt das Quadrat glatt genug, dass ein loser Strang auf seinem Ärmel abgeht." CR> <RTRUE>)>>

<ROUTINE WT-HIDDEN-PULLEY-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-HIDDEN-PULLEY> <TELL "Eine kleine Riemenscheibe hinter der Vorhangstange, das Seil ist noch für einen schnellen Lichtwechsel eingerichtet." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-HIDDEN-PULLEY>
        <COND (<NOT ,WT-NOTCHED-CAST-LIST-DONE> <TELL "Der Vorhang schwingt, aber man kann nicht sagen, wo das Licht fallen soll. Etwas hinter der Bühne muss sagen, wie dieser Stichwort funktionieren sollte." CR> <RTRUE>)>
        <COND (,WT-HIDDEN-PULLEY-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-HIDDEN-PULLEY-DONE T>)>
        <TELL "Das rote Tuch läuft über, lässt aber hinter der Bühne ein wenig Dunkelheit." CR> <RTRUE>)>>

<ROUTINE WT-EMBROIDERED-TAIL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-EMBROIDERED-TAIL> <TELL "Ein Ende der Stickerei hat drei Reparaturknoten. Wo der Faden brach, verließ der Fuchs die Bühne anders." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-EMBROIDERED-TAIL>
        <TELL "Pip setzt beide Füße über den Schwanz, als ob es für seinen Besitzer warm zu halten." CR> <RTRUE>)>>

<ROUTINE WT-BACKED-CUE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BACKED-CUE> <TELL "Die nächste Zeile sollte außerhalb der Bühne gesprochen werden, nützlich, wenn der Zuhörer nicht bereit ist, gesehen zu werden." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-BACKED-CUE>
        <TELL "Im Bleistift steht geschrieben: „KEEP ONE FOOT WHERE THE SHADOW IS." CR> <RTRUE>)>>

<ROUTINE WT-DIMMER-TONGUE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-DIMMER-TONGUE> <TELL "Stellen Sie dies nur ein, nachdem die Flügel dort sind, wo die Besetzungsliste steht. Der Fuchs braucht genug Licht, um zu sehen, nicht genug, um gesehen zu werden." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-DIMMER-TONGUE>
        <COND (<NOT ,WT-HIDDEN-PULLEY-DONE> <TELL "Stellen Sie die Flügelrolle so ein, dass sie zuerst einen dunklen Eingang hinterlässt." CR> <RTRUE>)>
        <COND (,WT-DIMMER-TONGUE-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-DIMMER-TONGUE-DONE T>)>
        <TELL "Pip drückt es in die linke Kerbe. Der Boden leuchtet leise aus den Augen des Publikums." CR> <RTRUE>)>>

<ROUTINE WT-SOFT-STOPPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SOFT-STOPPER> <TELL "Dieser Stopper lässt Applaus gedämpft zurückkommen. Es ist kein Trick: Backstage-Applaus muss nicht den Raum durchqueren, um zu zählen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-SOFT-STOPPER>
        <TELL "Pip stopft die Wolle nach unten und die Knöchelhähne verschwinden." CR> <RTRUE>)>>

<ROUTINE WT-PADDED-CLEAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PADDED-CLEAT> <TELL "Wenn das Rig fertig ist, machen Sie den Vorhang von morgen für eine kleinere Hand einfach." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-PADDED-CLEAT>
        <COND (<NOT ,WT-DIMMER-TONGUE-DONE> <TELL "Legen Sie die dunklere Zunge auf die Halblichtbühne, der Vorhang allein kann das Licht nicht sanfter machen." CR> <RTRUE>)>
        <COND (,WT-PADDED-CLEAT-DONE <TELL "Es ist bereits festgelegt. ">) (T <SETG WT-PADDED-CLEAT-DONE T>)>
        <TELL "Die Schnur hebt sich glatt und trägt den alten Vorhang an seinen Platz. Am Bühnenrand ist nur noch Platz für einen Holzfuchs." CR> <RTRUE>)>>

<ROUTINE WT-VELVET-SCRAP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-VELVET-SCRAP> <TELL "Der Samt ist noch tiefgrün darunter. Die abgenutzte Seite hat die Form von Jahren, in denen sich Kinder nach vorne beugen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-VELVET-SCRAP>
        <TELL "Pip faltet die grüne Seite wieder in ihre eigene Dunkelheit und lässt einen Platz zum Sitzen." CR> <RTRUE>)>>

<ROUTINE WT-BENCH-ROUNDS ()
 <COND (,REPAIR-BOOK-OPEN <TELL "Schließen Sie das Reparaturbuch, bevor Sie die Werkbank verlassen." CR> <RFALSE>)
       (T <RETURN ,WT-LAMP-PLATFORM>)>>

<ROUTINE WT-ROUNDS-EPILOGUE ()
 <COND (,WT-SPRING-CATCH-DONE <TELL "Über die Werkbank rollt die Zinntestente ihre neu ausbalancierten Räder. Sie hält an der Kante an, baut ihren Mut auf und dreht sich für eine zweite Runde." CR>)>
 <COND (,WT-DOUBLE-CATCH-DONE <TELL "Die Lampen wachen in Ordnung, niedrig von den Pflastern und dann hoch über den Platz. Der Bäcker an der Ecke hebt einen Holzlaib zu Pip in Relief und Gruß." CR>)>
 <COND (,WT-WOODEN-MOUTH-DONE <TELL "Der Nachtpost liefert einen Brief vor Sonnenaufgang. Nutmeg kann die Nachricht riechen, bevor sie sie erreicht, Zeder und den kleinen, holzigen Duft eines Papierumschlags." CR>)>
 <COND (,WT-SIDE-BOLT-DONE <TELL "Die Schrott-Gard-Lampe zeigt ein schiefes Zinnmaultier, das aus eigener Kraft weggeht. Es geht nicht geradeaus. Es winkt einmal mit dem schiefen Kopf und geht weiter." CR>)>
 <COND (,WT-PADDED-CLEAT-DONE <TELL "Tolliver erkennt den roten Vorhang, bevor er Pip sieht. \"Ich erinnere mich, wo wir das aufgehängt haben\", sagt er. Das alte Theater bekommt einen weiteren Abend." CR>)>>

<ROUTINE WT-ROUNDS-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,WT-LAMP-PLATFORM>
        <CHOICE "wt.1.1.inspect" "verkratzte Klemme untersuchen" "untersuche klemme" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.1.action" "verkratzte Klemme drehen" "drehe klemme" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.1.north" "Weiter: Spanegasse" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.1.east" "Weiter: Entengerüst" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.1.south" "Weiter: Farbtrockenbucht" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.1.west" "Weiter: Entenfreigabe" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.1.down" "Weiter: Werkbankoberfläche" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-TAPER-ALLEY>
        <CHOICE "wt.1.2.inspect" "Farbrührer untersuchen" "untersuche farbrührer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.2.action" "Farbrührer ziehen" "ziehe farbrührer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.2.south" "Weiter: Lampenplattform" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.2.north" "Weiter: Wachsabdrücke" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.2.west" "Weiter: Schleifnische" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-WAX-IMPRESSIONS>
        <CHOICE "wt.1.3.inspect" "Doppelform untersuchen" "untersuche doppelform" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.3.action" "Doppelform durchsuchen" "durchsuche doppelform" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.3.south" "Weiter: Spanegasse" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.3.east" "Weiter: Fingerspitzenlauf" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-FINGERTIP-RAIL>
        <CHOICE "wt.1.4.inspect" "Lederschutz untersuchen" "untersuche lederschutz" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.4.action" "Lederschutz berühren" "berühre lederschutz" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.4.west" "Weiter: Wachsabdrücke" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.4.south" "Weiter: Entengerüst" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-DUCK-FRAMING-BOARD>
        <CHOICE "wt.1.5.inspect" "gebogener Messzirkel untersuchen" "untersuche messzirkel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.5.action" "gebogener Messzirkel drehen" "drehe messzirkel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.5.north" "Weiter: Fingerspitzenlauf" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.5.west" "Weiter: Lampenplattform" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.5.east" "Weiter: Achsschlitz" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-AXLE-SLOT>
        <CHOICE "wt.1.6.inspect" "Stiftlehre untersuchen" "untersuche stiftlehre" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.6.action" "Stiftlehre drücken" "drücke stiftlehre" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.6.west" "Weiter: Entengerüst" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.6.south" "Weiter: Schürzenbiegung" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-APRON-TURN>
        <CHOICE "wt.1.7.inspect" "Papierschnittmuster untersuchen" "untersuche papierschnittmuster" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.7.action" "Papierschnittmuster lesen" "lies papierschnittmuster" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.7.north" "Weiter: Achsschlitz" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.7.west" "Weiter: Farbtrockenbucht" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-PAINT-DRYING-BAY>
        <CHOICE "wt.1.8.inspect" "blaues Gegengewicht untersuchen" "untersuche gegengewicht" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.8.action" "blaues Gegengewicht anheben" "hebe gegengewicht" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.8.east" "Weiter: Schürzenbiegung" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.8.north" "Weiter: Lampenplattform" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.8.south" "Weiter: Ententeststrecke" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-DUCK-TEST-TRACK>
        <CHOICE "wt.1.9.inspect" "verstellbare Rampe untersuchen" "untersuche rampe" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.9.action" "verstellbare Rampe drehen" "drehe rampe" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.9.north" "Weiter: Farbtrockenbucht" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.9.west" "Weiter: Musterschrank" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-PATTERN-CUPBOARD>
        <CHOICE "wt.1.10.inspect" "Trennkamm untersuchen" "untersuche trennkamm" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.10.action" "Trennkamm ziehen" "ziehe trennkamm" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.10.east" "Weiter: Ententeststrecke" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.10.north" "Weiter: Entenfreigabe" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-DUCK-RELEASE-BAY>
        <CHOICE "wt.1.11.inspect" "Federklinke untersuchen" "untersuche federklinke" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.11.action" "Federklinke ziehen" "ziehe federklinke" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.11.south" "Weiter: Musterschrank" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.11.east" "Weiter: Lampenplattform" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.11.north" "Weiter: Schleifnische" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SANDING-POCKET>
        <CHOICE "wt.1.12.inspect" "Filzpinsel untersuchen" "untersuche filzpinsel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.12.action" "Filzpinsel berühren" "berühre filzpinsel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.12.south" "Weiter: Entenfreigabe" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.1.12.east" "Weiter: Spanegasse" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-LADDER-OF-AMBER>
        <CHOICE "wt.2.1.inspect" "umschnürte Sprosse untersuchen" "untersuche sprosse" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.1.action" "umschnürte Sprosse ziehen" "ziehe sprosse" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.1.north" "Weiter: Bemalte Laternenstufe" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.1.east" "Weiter: Blaue Dochtkiste" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.1.nw" "Weiter: Laternensegen" "nordwesten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.1.down" "Weiter: Uhrenplatz" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-PAINTED-LANTERN-STEP>
        <CHOICE "wt.2.2.inspect" "gelbe Linse untersuchen" "untersuche linse" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.2.action" "gelbe Linse drehen" "drehe linse" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.2.south" "Weiter: Bernsteinleiter" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.2.up" "Weiter: Spatzensims" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SPARROW-LEDGE>
        <CHOICE "wt.2.3.inspect" "Samentablett untersuchen" "untersuche samentablett" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.3.action" "Samentablett drücken" "drücke samentablett" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.3.down" "Weiter: Bemalte Laternenstufe" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.3.east" "Weiter: Ruhe des Wärters" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-KEEPER-S-REST>
        <CHOICE "wt.2.4.inspect" "Wärterprotokoll untersuchen" "untersuche wärterprotokoll" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.4.action" "Wärterprotokoll lesen" "lies wärterprotokoll" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.4.west" "Weiter: Spatzensims" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.4.down" "Weiter: Buntglasgalerie" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-STAINED-PANE-GALLERY>
        <CHOICE "wt.2.5.inspect" "milchige Scheibe untersuchen" "untersuche scheibe" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.5.action" "milchige Scheibe berühren" "berühre scheibe" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.5.up" "Weiter: Ruhe des Wärters" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.5.east" "Weiter: Signalspiegel" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SIGNAL-MIRROR>
        <CHOICE "wt.2.6.inspect" "geneigter Spiegel untersuchen" "untersuche spiegel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.6.action" "geneigter Spiegel drehen" "drehe spiegel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.6.west" "Weiter: Buntglasgalerie" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.6.south" "Weiter: Blaue Dochtkiste" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-BLUE-WICK-BOX>
        <CHOICE "wt.2.7.inspect" "Dochttrommel untersuchen" "untersuche dochttrommel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.7.action" "Dochttrommel drehen" "drehe dochttrommel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.7.north" "Weiter: Signalspiegel" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.7.south" "Weiter: Querzugplatz" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.7.west" "Weiter: Bernsteinleiter" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-CROSS-DRAFT-STOP>
        <CHOICE "wt.2.8.inspect" "gefedertes Fenster untersuchen" "untersuche fenster" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.8.action" "gefedertes Fenster schließen" "schließe fenster" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.8.north" "Weiter: Blaue Dochtkiste" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.8.west" "Weiter: Niedrige Lampenplattform" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-LOW-LAMP-PLATFORM>
        <CHOICE "wt.2.9.inspect" "geflochtene Kette untersuchen" "untersuche kette" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.9.action" "geflochtene Kette ziehen" "ziehe kette" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.9.east" "Weiter: Querzugplatz" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.9.north" "Weiter: Schwalbenglas" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SWALLOW-GLASS>
        <CHOICE "wt.2.10.inspect" "Zedernpfropfen untersuchen" "untersuche zedernpfropfen" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.10.action" "Zedernpfropfen berühren" "berühre zedernpfropfen" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.10.south" "Weiter: Niedrige Lampenplattform" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.10.west" "Weiter: Laternensegen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-LANTERN-BLESSING>
        <CHOICE "wt.2.11.inspect" "Doppelverschluss untersuchen" "untersuche doppelverschluss" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.11.action" "Doppelverschluss ziehen" "ziehe doppelverschluss" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.11.east" "Weiter: Schwalbenglas" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.11.south" "Weiter: Giebelbecher" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.11.se" "Weiter: Bernsteinleiter" "südosten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-GABLE-CUP>
        <CHOICE "wt.2.12.inspect" "Porzellanbecher untersuchen" "untersuche porzellanbecher" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.12.action" "Porzellanbecher anhören" "höre porzellanbecher" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.12.north" "Weiter: Laternensegen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-WARM-POST-STEP>
        <CHOICE "wt.3.1.inspect" "Klappschlitz untersuchen" "untersuche klappschlitz" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.1.action" "Klappschlitz öffnen" "öffne klappschlitz" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.1.west" "Weiter: Schneetreppe" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.1.north" "Weiter: Leere Namenstafel" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.1.east" "Weiter: Weiterleitungsuhr" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.1.up" "Weiter: Briefkastenecke" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SNOW-STAIRS>
        <CHOICE "wt.3.2.inspect" "Kreideweg untersuchen" "untersuche kreideweg" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.2.action" "Kreideweg lesen" "lies kreideweg" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.2.east" "Weiter: Warme Poststufe" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.2.west" "Weiter: Schnurtresen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-TWINE-COUNTER>
        <CHOICE "wt.3.3.inspect" "rote Spule untersuchen" "untersuche spule" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.3.action" "rote Spule drehen" "drehe spule" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.3.east" "Weiter: Schneetreppe" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.3.north" "Weiter: Regal unzustellbarer Briefe" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-DEAD-LETTER-SHELF>
        <CHOICE "wt.3.4.inspect" "blaues Verzeichnis untersuchen" "untersuche verzeichnis" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.4.action" "blaues Verzeichnis lesen" "lies verzeichnis" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.4.south" "Weiter: Schnurtresen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.4.north" "Weiter: Sortierbank" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SORTING-BENCH>
        <CHOICE "wt.3.5.inspect" "dünne Lasche untersuchen" "untersuche lasche" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.5.action" "dünne Lasche anheben" "hebe lasche" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.5.south" "Weiter: Regal unzustellbarer Briefe" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.5.east" "Weiter: Leere Namenstafel" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-EMPTY-NAMEBOARD>
        <CHOICE "wt.3.6.inspect" "unbeschrifteter Schieber untersuchen" "untersuche schieber" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.6.action" "unbeschrifteter Schieber drücken" "drücke schieber" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.6.west" "Weiter: Sortierbank" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.6.east" "Weiter: Antworttreppe" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.6.north" "Weiter: Papiermühlenschwelle" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.6.south" "Weiter: Warme Poststufe" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-REPLY-STAIR>
        <CHOICE "wt.3.7.inspect" "Stempelkissen untersuchen" "untersuche stempelkissen" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.7.action" "Stempelkissen berühren" "berühre stempelkissen" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.7.west" "Weiter: Leere Namenstafel" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.7.south" "Weiter: Paketbiegung" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-PARCEL-BEND>
        <CHOICE "wt.3.8.inspect" "Messingführung untersuchen" "untersuche messingführung" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.8.action" "Messingführung drehen" "drehe messingführung" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.8.north" "Weiter: Antworttreppe" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.8.south" "Weiter: Weiterleitungsuhr" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-FORWARDING-CLOCK>
        <CHOICE "wt.3.9.inspect" "roter Hebel untersuchen" "untersuche hebel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.9.action" "roter Hebel ziehen" "ziehe hebel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.9.north" "Weiter: Paketbiegung" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.9.east" "Weiter: Leimküche" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.9.west" "Weiter: Warme Poststufe" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-GLUE-KITCHEN>
        <CHOICE "wt.3.10.inspect" "kühler Leimtopf untersuchen" "untersuche leimtopf" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.10.action" "kühler Leimtopf riechen" "rieche leimtopf" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.10.west" "Weiter: Weiterleitungsuhr" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.10.north" "Weiter: Nachtversand" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-NIGHT-DISPATCH>
        <CHOICE "wt.3.11.inspect" "hölzerner Mund untersuchen" "untersuche mund" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.11.action" "hölzerner Mund drücken" "drücke mund" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.11.south" "Weiter: Leimküche" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.11.nw" "Weiter: Papiermühlenschwelle" "nordwesten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-PAPER-MILL-SILL>
        <CHOICE "wt.3.12.inspect" "Walzenrahmen untersuchen" "untersuche walzenrahmen" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.12.action" "Walzenrahmen drehen" "drehe walzenrahmen" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.12.se" "Weiter: Nachtversand" "südosten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.3.12.south" "Weiter: Leere Namenstafel" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SWARF-STOOP>
        <CHOICE "wt.4.1.inspect" "Sprossenwiege untersuchen" "untersuche sprossenwiege" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.1.action" "Sprossenwiege drücken" "drücke sprossenwiege" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.1.east" "Weiter: Haken für Einzelteile" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.1.nw" "Weiter: Wollkiste" "nordwesten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.1.south" "Weiter: Erste Schrittbiegung" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.1.sw" "Weiter: Pinselspüle" "südwesten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.1.up" "Weiter: Schrottplatz" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-ODD-PARTS-HOOK>
        <CHOICE "wt.4.2.inspect" "Schnurrhaarbürste untersuchen" "untersuche schnurrhaarbürste" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.2.action" "Schnurrhaarbürste berühren" "berühre schnurrhaarbürste" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.2.west" "Weiter: Spänestufe" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.2.north" "Weiter: Rollenbuch" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-BROKEN-TROT-LEDGER>
        <CHOICE "wt.4.3.inspect" "geprüftes Verzeichnis untersuchen" "untersuche verzeichnis" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.3.action" "geprüftes Verzeichnis lesen" "lies verzeichnis" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.3.south" "Weiter: Haken für Einzelteile" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.3.east" "Weiter: Reifengasse" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-CROOKED-HOOP-ALLEY>
        <CHOICE "wt.4.4.inspect" "Wackelrahmen untersuchen" "untersuche wackelrahmen" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.4.action" "Wackelrahmen drücken" "drücke wackelrahmen" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.4.west" "Weiter: Rollenbuch" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.4.up" "Weiter: Achsenzelt" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-BENT-AXLE-TENT>
        <CHOICE "wt.4.5.inspect" "gegossene Fassung untersuchen" "untersuche fassung" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.5.action" "gegossene Fassung drehen" "drehe fassung" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.5.down" "Weiter: Reifengasse" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.5.west" "Weiter: Drehregal" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-PIVOTING-RACK>
        <CHOICE "wt.4.6.inspect" "Drehstift untersuchen" "untersuche drehstift" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.6.action" "Drehstift ziehen" "ziehe drehstift" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.6.east" "Weiter: Achsenzelt" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.6.west" "Weiter: Lampenölabfluss" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-LAMP-OIL-DRAIN>
        <CHOICE "wt.4.7.inspect" "Filzfilter untersuchen" "untersuche filzfilter" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.7.action" "Filzfilter anheben" "hebe filzfilter" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.7.east" "Weiter: Drehregal" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.7.down" "Weiter: Wollkiste" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-WOOL-CRATE>
        <CHOICE "wt.4.8.inspect" "Wollpolster untersuchen" "untersuche wollpolster" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.8.action" "Wollpolster berühren" "berühre wollpolster" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.8.up" "Weiter: Lampenölabfluss" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.8.south" "Weiter: Maultierübungsplatz" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.8.se" "Weiter: Spänestufe" "südosten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-MULE-TRIAL-PEN>
        <CHOICE "wt.4.9.inspect" "kurzer Wagenheber untersuchen" "untersuche wagenheber" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.9.action" "kurzer Wagenheber drehen" "drehe wagenheber" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.9.north" "Weiter: Wollkiste" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.9.west" "Weiter: Erste Schrittbiegung" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-FIRST-STEP-BEND>
        <CHOICE "wt.4.10.inspect" "Abdeckmatte untersuchen" "untersuche abdeckmatte" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.10.action" "Abdeckmatte ziehen" "ziehe abdeckmatte" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.10.east" "Weiter: Maultierübungsplatz" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.10.up" "Weiter: Kniehohes Tor" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.10.north" "Weiter: Spänestufe" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-KNEE-HIGH-GATE>
        <CHOICE "wt.4.11.inspect" "Seitenriegel untersuchen" "untersuche seitenriegel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.11.action" "Seitenriegel ziehen" "ziehe seitenriegel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.11.down" "Weiter: Erste Schrittbiegung" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.11.west" "Weiter: Pinselspüle" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-BRUSH-RINSE>
        <CHOICE "wt.4.12.inspect" "Pastenglas untersuchen" "untersuche pastenglas" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.12.action" "Pastenglas riechen" "rieche pastenglas" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.12.east" "Weiter: Kniehohes Tor" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.4.12.ne" "Weiter: Spänestufe" "nordosten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-RAFTER-NOOK>
        <CHOICE "wt.5.1.inspect" "geflochtene Schließe untersuchen" "untersuche schliesse" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.1.action" "geflochtene Schließe anheben" "hebe schliesse" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.1.south" "Weiter: Kostümschwelle" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.1.north" "Weiter: Beifallsrolle" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.1.east" "Weiter: Soufflierplatz" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.1.west" "Weiter: Sitzkissen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.1.down" "Weiter: Lagerboden" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-COSTUME-SILL>
        <CHOICE "wt.5.2.inspect" "Holzschuh untersuchen" "untersuche holzschuh" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.2.action" "Holzschuh berühren" "berühre holzschuh" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.2.north" "Weiter: Sparrennische" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.2.east" "Weiter: Namen am Balken" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-NAMES-ON-THE-BEAM>
        <CHOICE "wt.5.3.inspect" "eingekerbte Besetzungsliste untersuchen" "untersuche besetzungsliste" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.3.action" "eingekerbte Besetzungsliste lesen" "lies besetzungsliste" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.3.west" "Weiter: Kostümschwelle" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.3.up" "Weiter: Klangschwelle" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SOUNDING-SILL>
        <CHOICE "wt.5.4.inspect" "Papierkegel untersuchen" "untersuche papierkegel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.4.action" "Papierkegel anhören" "höre papierkegel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.4.down" "Weiter: Namen am Balken" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.4.west" "Weiter: Tänzerhaken" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-DANCER-S-HOOK>
        <CHOICE "wt.5.5.inspect" "eiserner Kostümhaken untersuchen" "untersuche kostümhaken" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.5.action" "eiserner Kostümhaken berühren" "berühre kostümhaken" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.5.east" "Weiter: Klangschwelle" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.5.north" "Weiter: Kulissenzug" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-WING-PULLEY>
        <CHOICE "wt.5.6.inspect" "versteckte Rolle untersuchen" "untersuche rolle" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.6.action" "versteckte Rolle drehen" "drehe rolle" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.6.south" "Weiter: Tänzerhaken" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.6.east" "Weiter: Fuchsschwanzmatte" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-FOXTAIL-MAT>
        <CHOICE "wt.5.7.inspect" "bestickter Schwanz untersuchen" "untersuche schwanz" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.7.action" "bestickter Schwanz berühren" "berühre schwanz" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.7.west" "Weiter: Kulissenzug" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.7.down" "Weiter: Soufflierplatz" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-CORNER-PROMPT>
        <CHOICE "wt.5.8.inspect" "Hinweis mit Stoffrücken untersuchen" "untersuche hinweis" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.8.action" "Hinweis mit Stoffrücken lesen" "lies hinweis" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.8.up" "Weiter: Fuchsschwanzmatte" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.8.north" "Weiter: Halblichtbühne" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.8.west" "Weiter: Sparrennische" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-HALF-LIGHT-STAGE>
        <CHOICE "wt.5.9.inspect" "Verdunkelungszunge untersuchen" "untersuche verdunkelungszunge" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.9.action" "Verdunkelungszunge drücken" "drücke verdunkelungszunge" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.9.south" "Weiter: Soufflierplatz" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.9.west" "Weiter: Beifallsrolle" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-ROLL-OF-APPLAUSE>
        <CHOICE "wt.5.10.inspect" "weicher Stopfen untersuchen" "untersuche stopfen" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.10.action" "weicher Stopfen berühren" "berühre stopfen" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.10.east" "Weiter: Halblichtbühne" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.10.west" "Weiter: Vorhangrücklauf" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.10.south" "Weiter: Sparrennische" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-CURTAIN-RETURN>
        <CHOICE "wt.5.11.inspect" "gepolsterte Klampe untersuchen" "untersuche klampe" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.11.action" "gepolsterte Klampe ziehen" "ziehe klampe" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.11.east" "Weiter: Beifallsrolle" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.11.south" "Weiter: Sitzkissen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SEAT-CUSHION>
        <CHOICE "wt.5.12.inspect" "Samtstück untersuchen" "untersuche samtstück" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.12.action" "Samtstück berühren" "berühre samtstück" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.12.north" "Weiter: Vorhangrücklauf" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.5.12.east" "Weiter: Sparrennische" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WORKBENCH-TOP>
        <COND (<NOT ,REPAIR-BOOK-OPEN> <CHOICE "wt.anchor.wt-lamp-platform" "Weiter: Lampenplattform" "oben" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,CLOCK-SQUARE>
        <CHOICE "wt.anchor.wt-ladder-of-amber" "Weiter: Bernsteinleiter" "oben" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,MAILBOX-CORNER>
        <CHOICE "wt.anchor.wt-warm-post-step" "Weiter: Warme Poststufe" "unten" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,SCRAP-YARD>
        <CHOICE "wt.anchor.wt-swarf-stoop" "Weiter: Spänestufe" "unten" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,STORAGE-LOFT>
        <CHOICE "wt.anchor.wt-rafter-nook" "Weiter: Sparrennische" "oben" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)>>

<ROUTINE WT-TIN-DUCK-F ()
 <COND (<VERB? EXAMINE>
        <COND (,WT-SPRING-CATCH-DONE <TELL "Das Zinnmodell ruht eben auf zwei Rädern. Das rechte Rad hat mehr Achse zum Sitzen; das neue linke hat genau genug." CR>)
              (T <TELL "Das Testmodell besteht aus ganzer Zinnmasse, nicht aus der geneigten Holzente auf der Bank, sondern aus einem einzigen Kratzer auf der linken Seite, der auf die Form für das fehlende Rad zeigt." CR>)>
        <RTRUE>)
       (<VERB? PUSH>
        <COND (,WT-SPRING-CATCH-DONE <TELL "Pip gibt der Zinnente einen Fingerspitzendruck. Es folgt der Spur und kommt von selbst zurück, immer noch aufrecht." CR>)
              (T <TELL "Der geschlossene Fang gibt ihm einen sicheren Ort zum Warten. Verwenden Sie die Radform, bevor Sie die Strecke ausprobieren." CR>)>
        <RTRUE>)
       (<VERB? KNOCK> <TELL "Ein kleiner hohler Klonk. Eine Holzente würde leiser antworten." CR> <RTRUE>)>>

<ROUTINE WT-TIN-MULE-F ()
 <COND (<VERB? EXAMINE>
        <COND (,WT-SIDE-BOLT-DONE <TELL "Sein vierter Huf zeigt immer noch nach außen, aber dieser seltsame Winkel ist genau dort, wo er ein wenig Gewicht nehmen kann." CR>)
              (T <TELL "Das Zinnmaultier bleibt ruhig, während die Buchse es trägt. Seine zerkratzte Seite trägt das gleiche Kastenzeichen wie der Name im gebrochenen Hauptbuch." CR>)>
        <RTRUE>)
       (<VERB? RUB> <TELL "Die Pfeife reibt sich zwischen den Ohren, wo nichts zu schleifen oder zu glätten ist. Der Maultierkopf kippt in den Kratzer." CR> <RTRUE>)
       (<VERB? LISTEN> <TELL "Es gibt drei schwere Hähne und einen dünnen vierten. Der dünne Klang gehört einem anderen Metall, nicht einem anderen Tier." CR> <RTRUE>)>>

;"Book state."

; === GLOBAL FLAGS ===

<GLOBAL TICK-COUNT 200>
<GLOBAL CLOCK-SLOWED <>>
<GLOBAL MUSIC-BOX-PLAYED <>>
<GLOBAL KEY-FOUND <>>
<GLOBAL KEY-WOUND <>>
<GLOBAL BERTRAND-WOUND <>>
<GLOBAL MARZIPAN-BUTTON <>>
<GLOBAL OLD-TICK-HEARD <>>
<GLOBAL OLD-TICK-RIDDLES 0>
<GLOBAL NUTMEG-TRUST 0>
<GLOBAL NUTMEG-GIFTS 0>
<GLOBAL LADDER-OILED <>>
<GLOBAL CART-MOVED <>>
<GLOBAL CART-HELPED <>>
<GLOBAL TOWER-WOUND <>>
<GLOBAL STUDY-ACCESS <>>
<GLOBAL HEART-ACCESS <>>
<GLOBAL JOURNAL-READ <>>
<GLOBAL LETTER-READ <>>
<GLOBAL DIAGRAM-READ <>>
<GLOBAL STUDY-JOURNAL-READ <>>
<GLOBAL REPAIR-BOOK-OPEN <>>
<GLOBAL GAME-WON <>>
<GLOBAL ENDING-TIER 0>
<GLOBAL COMPANION-COUNT 0>
<GLOBAL NUTMEG-SAVED <>>
<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>
<GLOBAL NUTMEG-KEY-METHOD 0>
<GLOBAL PUZZLES-SOLVED 0>
<GLOBAL LORE-DISCOVERED 0>
<GLOBAL SCORE-MAX 100>
<GLOBAL TIMER-ACTIVE <>>
<GLOBAL RANKINGS
    <LTABLE "Auszubildender des Spielzeugherstellers"
         "Journeyman-Spielzeughersteller"
         "Meisterspielzeughersteller"
         "Großartifikator"
         "Der letzte Toymaker">>

; === ROOMS ===

;"Reader choices."

;"State-aware intent cards for The Last Toymaker's Apprentice.

  This presentation section is independent of parser actions.
  Labels describe narrative intentions; commands are ordinary parser input.
  The runtime evaluates SUGGEST-ACTIONS only while the game is waiting at READ."

;"=== Helper: Movement choice ==="

<ROUTINE MOVE-CHOICE (ID LABEL COMMAND KIND PRIORITY)
  <CHOICE .ID .LABEL .COMMAND .KIND .PRIORITY>
  <CHOICE-DETAILS "group" "move">>

;"=== Main dispatch ==="

<ROUTINE SUGGEST-ACTIONS ()
 <WT-ROUNDS-CHOICES>
  <COND
    (<EQUAL? ,HERE ,WORKSHOP-FLOOR>
     <SUGGEST-WORKSHOP-FLOOR>)
    (<EQUAL? ,HERE ,WORKBENCH-TOP>
     <SUGGEST-WORKBENCH-TOP>)
    (<EQUAL? ,HERE ,TOOL-BENCH>
     <SUGGEST-TOOL-BENCH>)
    (<EQUAL? ,HERE ,COUNTERTOP>
     <SUGGEST-COUNTERTOP>)
    (<EQUAL? ,HERE ,STORAGE-LOFT>
     <SUGGEST-STORAGE-LOFT>)
    (<EQUAL? ,HERE ,SNOWY-ALLEY>
     <SUGGEST-SNOWY-ALLEY>)
    (<EQUAL? ,HERE ,CLOCK-SQUARE>
     <SUGGEST-CLOCK-SQUARE>)
    (<EQUAL? ,HERE ,MAILBOX-CORNER>
     <SUGGEST-MAILBOX-CORNER>)
    (<EQUAL? ,HERE ,SCRAP-YARD>
     <SUGGEST-SCRAP-YARD>)
    (<EQUAL? ,HERE ,FOX-DEN>
     <SUGGEST-FOX-DEN>)
    (<EQUAL? ,HERE ,TOLLIVER-STUDY>
     <SUGGEST-TOLLIVER-STUDY>)
    (<EQUAL? ,HERE ,WORKSHOP-HEART>
     <SUGGEST-WORKSHOP-HEART>)
    (T
     <SUGGEST-GENERIC>)>>

;"=== WORKSHOP-FLOOR ==="

<ROUTINE SUGGEST-WORKSHOP-FLOOR ()
  <COND
    ;"State: Key wound — endgame"
    (,KEY-WOUND
     <CHOICE "workshop-floor.return-study"
             "Return to Tolliver's study"
             "in"
             ,CHOICE-RETURN
             80>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Key found, study accessed"
    (<AND ,KEY-FOUND ,STUDY-ACCESS>
     <CHOICE "workshop-floor.enter-study"
             "Enter Tolliver's study through the clock"
             "in"
             ,CHOICE-PROGRESS
             100>
     <CHOICE-DETAILS "group" "move">
     <CHOICE "workshop-floor.go-outside"
             "Slip through the pet door into the snowy alley"
             "north"
             ,CHOICE-PROGRESS
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Key found, study not accessed"
    (<AND ,KEY-FOUND <NOT ,STUDY-ACCESS>>
     <CHOICE "workshop-floor.wind-clock"
             "Wind the cuckoo clock on the wall"
             "wind clock"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "workshop-floor.climb-loft"
             "Raise the folding ladder and climb to the storage loft"
             "up"
             ,CHOICE-PROGRESS
             85>
     <CHOICE-DETAILS "group" "move">
     <CHOICE "workshop-floor.go-outside"
             "Slip through the pet door into the snowy alley"
             "north"
             ,CHOICE-PROGRESS
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Ladder oiled, can reach loft"
    (<AND ,LADDER-OILED <NOT ,KEY-FOUND>>
     <CHOICE "workshop-floor.climb-loft"
             "Climb the folding ladder to the storage loft"
             "up"
             ,CHOICE-PROGRESS
             90>
     <CHOICE-DETAILS "group" "move">
     <CHOICE "workshop-floor.go-outside"
             "Slip through the pet door into the snowy alley"
             "north"
             ,CHOICE-PROGRESS
             70>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Have oil can, ladder not oiled"
    (<AND <IN? ,OIL-CAN ,WINNER> <NOT ,LADDER-OILED> <NOT ,KEY-FOUND>>
     <CHOICE "workshop-floor.oil-ladder"
             "Oil the rusty lifting mechanism"
             "lubricate mechanism with oil can"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "workshop-floor.examine-workbench"
             "Examine the enormous workbench"
             "examine workbench"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "workshop-floor.climb-workbench"
             "Climb the workbench for a better view"
             "climb workbench"
             ,CHOICE-INVESTIGATE
             70>)

    ;"State: Initial"
    (<NOT ,KEY-FOUND>
     <CHOICE "workshop-floor.examine-workbench"
             "Examine the enormous workbench"
             "examine workbench"
             ,CHOICE-INVESTIGATE
             90>
     <CHOICE "workshop-floor.examine-hook"
             "Look at the empty key hook"
             "examine hook"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "workshop-floor.climb-workbench"
             "Climb the giant workbench"
             "climb workbench"
             ,CHOICE-INVESTIGATE
             88>
     <COND (<FSET? ,OIL-CAN ,INVISIBLE>
            <CHOICE "workshop-floor.look-under-workbench"
                    "Peer at the copper glint under the workbench"
                    "look under workbench"
                    ,CHOICE-INVESTIGATE
                    85>)
           (<IN? ,OIL-CAN ,WORKSHOP-FLOOR>
            <CHOICE "workshop-floor.take-oil-can"
                    "Pull the tiny copper oil can from under the workbench"
                    "take oil can"
                    ,CHOICE-PROGRESS
                    85>)>)>
   <COND
     (<FSET? ,TOOL-BENCH ,TOUCHBIT>
      <CHOICE "workshop-floor.go-toolbench"
              "Walk back to the tool bench"
              "east"
              ,CHOICE-RETURN
              75>
      <CHOICE-DETAILS "group" "move">)
     (T
      <CHOICE "workshop-floor.go-toolbench"
              "Walk to the tool bench"
              "east"
              ,CHOICE-PROGRESS
              75>
      <CHOICE-DETAILS "group" "move">)>>

;"=== WORKBENCH TOP ==="

<ROUTINE SUGGEST-WORKBENCH-TOP ()
  <COND
    (,REPAIR-BOOK-OPEN
     <CHOICE "workbench-top.read-repair-book"
             "Study Grandfather's paper workshop"
             "read illustrated book"
             ,CHOICE-INVESTIGATE
             90>
     <CHOICE "workbench-top.close-repair-book"
             "Close the illustrated repair book"
             "close illustrated book"
             ,CHOICE-PROGRESS
             110>)
    (T
     <CHOICE "workbench-top.open-repair-book"
             "Open Grandfather's illustrated repair book"
             "open illustrated book"
             ,CHOICE-PROGRESS
             110>
     <CHOICE "workbench-top.examine-toys"
             "Look over Grandfather's half-finished toys"
             "examine toys"
             ,CHOICE-INVESTIGATE
             70>
     <CHOICE "workbench-top.go-down"
             "Climb back down to the workshop floor"
             "down"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)>>

;"=== TOOL-BENCH ==="

<ROUTINE SUGGEST-TOOL-BENCH ()
  <COND
    ;"State: Bertrand wound"
    (,BERTRAND-WOUND
     <CHOICE "tool-bench.climb-countertop"
             "Climb the crate, chair, and stacked books to the countertop"
             "up"
             ,CHOICE-PROGRESS
             90>
     <CHOICE-DETAILS "group" "move">
     <CHOICE "tool-bench.ask-bertrand"
             "Ask Bertrand about Grandfather Tolliver"
             "ask nutcracker about tolliver"
             ,CHOICE-INTERACT
             70>
     <CHOICE "tool-bench.go-workshop"
             "Return to the workshop floor"
             "west"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Bertrand not wound, have key"
    (<AND <NOT ,BERTRAND-WOUND> <IN? ,BERTRAND-KEY ,WINNER>>
     <CHOICE "tool-bench.wind-bertrand"
             "Wind the nutcracker with his key"
             "wind nutcracker"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "tool-bench.examine-bertrand"
             "Examine Bertrand closely"
             "examine nutcracker"
             ,CHOICE-INVESTIGATE
             70>
     <CHOICE "tool-bench.go-workshop"
             "Return to the workshop floor"
             "west"
             ,CHOICE-RETURN
             55>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Bertrand not wound, no key"
    (<NOT ,BERTRAND-WOUND>
     <CHOICE "tool-bench.take-key"
             "Take the winding key from Bertrand's back"
             "take key"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "tool-bench.examine-bertrand"
             "Examine Bertrand closely"
             "examine nutcracker"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "tool-bench.go-workshop"
             "Return to the workshop floor"
             "west"
             ,CHOICE-RETURN
             55>
     <CHOICE-DETAILS "group" "move">)>>

;"=== COUNTERTOP ==="

<ROUTINE SUGGEST-COUNTERTOP ()
  <COND
    ;"State: Marzipan has button"
    (,MARZIPAN-BUTTON
     <CHOICE "countertop.ask-fox"
             "Ask Marzipan about the fox"
             "ask doll about fox"
             ,CHOICE-INVESTIGATE
             90>
     <CHOICE "countertop.ask-key"
             "Ask Marzipan about the workshop key"
             "ask doll about key"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "countertop.go-down"
             "Climb back down to the tool bench"
             "down"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Case open, items remaining"
    (<AND <FSET? ,DISPLAY-CASE ,OPENBIT>
          <OR <IN? ,TIN-SOLDIER ,DISPLAY-CASE>
              <IN? ,MUSIC-BOX ,DISPLAY-CASE>>>
     <CHOICE "countertop.take-soldier"
             "Take the tin soldier from the display case"
             "take soldier"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "countertop.take-music-box"
             "Take the silver music box"
             "take music box"
             ,CHOICE-PROGRESS
             85>
     <CHOICE "countertop.take-button"
             "Take the spare button near the doll"
             "take button"
             ,CHOICE-INVESTIGATE
             75>
     <CHOICE "countertop.give-button"
             "Give the button to the rag doll"
             "give button to doll"
             ,CHOICE-INTERACT
             80>
     <CHOICE "countertop.go-down"
             "Climb back down to the tool bench"
             "down"
             ,CHOICE-RETURN
             55>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Case open, empty — button still on surface"
    (<AND <FSET? ,DISPLAY-CASE ,OPENBIT>
          <NOT <IN? ,TIN-SOLDIER ,DISPLAY-CASE>>
          <NOT <IN? ,MUSIC-BOX ,DISPLAY-CASE>>>
     <CHOICE "countertop.take-button"
             "Take the spare button near the doll"
             "take button"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "countertop.give-button"
             "Give the button to the rag doll"
             "give button to doll"
             ,CHOICE-INTERACT
             85>
     <CHOICE "countertop.ask-fox"
             "Ask Marzipan about the fox"
             "ask doll about fox"
             ,CHOICE-INVESTIGATE
             75>
     <CHOICE "countertop.go-down"
             "Climb back down to the tool bench"
             "down"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Case closed"
    (<NOT <FSET? ,DISPLAY-CASE ,OPENBIT>>
     <CHOICE "countertop.open-case"
             "Open the dusty glass display case"
             "open case"
             ,CHOICE-INVESTIGATE
             90>
     <CHOICE "countertop.ask-marzipan"
             "Ask Marzipan about Grandfather Tolliver"
             "ask doll about tolliver"
             ,CHOICE-INTERACT
             75>
     <CHOICE "countertop.go-down"
             "Climb back down to the tool bench"
             "down"
             ,CHOICE-RETURN
             55>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Default"
    (T
     <CHOICE "countertop.ask-fox"
             "Ask Marzipan about the fox"
             "ask doll about fox"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "countertop.ask-key"
             "Ask Marzipan about the workshop key"
             "ask doll about key"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "countertop.give-button"
             "Give the button to the rag doll"
             "give button to doll"
             ,CHOICE-INTERACT
             75>
     <CHOICE "countertop.go-down"
             "Climb back down to the tool bench"
             "down"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)>>

;"=== STORAGE-LOFT ==="

<ROUTINE SUGGEST-STORAGE-LOFT ()
  <COND
    ;"State: Toy box open, doll arm inside"
    (<AND <FSET? ,TOY-BOX ,OPENBIT> <IN? ,DOLL-ARM ,TOY-BOX>>
     <CHOICE "loft.take-doll-arm"
             "Take the porcelain doll arm from the box"
             "take arm"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "loft.read-journal"
             "Read Tolliver's leather journal"
             "read journal"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "loft.wind-old-tick"
             "Wind the old cuckoo clock"
             "wind clock"
             ,CHOICE-INVESTIGATE
             75>
     <CHOICE "loft.go-down"
             "Climb back down to the workshop"
             "down"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Toy box closed"
    (<NOT <FSET? ,TOY-BOX ,OPENBIT>>
     <CHOICE "loft.open-box"
             "Open the dusty cardboard box"
             "open cardboard box"
             ,CHOICE-INVESTIGATE
             90>
     <CHOICE "loft.wind-old-tick"
             "Wind the old cuckoo clock"
             "wind clock"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "loft.read-journal"
             "Read Tolliver's leather journal"
             "read journal"
             ,CHOICE-INVESTIGATE
             75>
     <CHOICE "loft.go-down"
             "Climb back down to the workshop"
             "down"
             ,CHOICE-RETURN
             55>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Old Tick heard"
    (,OLD-TICK-HEARD
     <CHOICE "loft.ask-tick-tolliver"
             "Ask Old Tick about Grandfather Tolliver"
             "ask clock about tolliver"
             ,CHOICE-INTERACT
             85>
     <CHOICE "loft.read-journal"
             "Read Tolliver's leather journal"
             "read journal"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "loft.wind-old-tick"
             "Wind Old Tick again"
             "wind clock"
             ,CHOICE-INVESTIGATE
             70>
     <CHOICE "loft.go-down"
             "Climb back down to the workshop"
             "down"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Default"
    (T
     <CHOICE "loft.wind-old-tick"
             "Wind the old cuckoo clock"
             "wind clock"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "loft.read-journal"
             "Read Tolliver's leather journal"
             "read journal"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "loft.open-box"
             "Open the dusty cardboard box"
             "open cardboard box"
             ,CHOICE-INVESTIGATE
             70>
     <CHOICE "loft.go-down"
             "Climb back down to the workshop"
             "down"
             ,CHOICE-RETURN
             55>
     <CHOICE-DETAILS "group" "move">)>>

;"=== SNOWY-ALLEY ==="

<ROUTINE SUGGEST-SNOWY-ALLEY ()
  <CHOICE "alley.examine-footprints"
          "Examine the tiny fox footprints"
          "examine footprints"
          ,CHOICE-INVESTIGATE
          90>
  <CHOICE "alley.examine-snow"
          "Look at the fresh snow"
          "examine snow"
          ,CHOICE-INVESTIGATE
          60>
  <MOVE-CHOICE "alley.go-clock-square"
               "Follow the footprints east to the clock square"
               "east"
               ,CHOICE-PROGRESS
               85>
  <MOVE-CHOICE "alley.go-workshop"
               "Return to the workshop through the pet door"
               "south"
               ,CHOICE-RETURN
               55>>

;"=== CLOCK-SQUARE ==="

<ROUTINE SUGGEST-CLOCK-SQUARE ()
  <COND
    ;"State: Tower wound"
    (,TOWER-WOUND
     <CHOICE "square.examine-tower"
             "Examine the clock tower"
             "examine tower"
             ,CHOICE-INVESTIGATE
             75>
     <MOVE-CHOICE "square.go-alley"
                  "Return to the snowy alley"
                  "west"
                  ,CHOICE-RETURN
                  65>
     <MOVE-CHOICE "square.go-mailbox"
                  "Walk east to the mailbox corner"
                  "east"
                  ,CHOICE-PROGRESS
                  70>
     <MOVE-CHOICE "square.go-scrap-yard"
                  "Head south to the scrap-yard"
                  "south"
                  ,CHOICE-PROGRESS
                  70>)

    ;"State: Tower not wound, have soldier"
    (<AND <NOT ,TOWER-WOUND> <IN? ,TIN-SOLDIER ,WINNER>>
     <CHOICE "square.wind-tower"
             "Wind the clock tower's mechanism"
             "wind mechanism"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "square.examine-tower"
             "Examine the clock tower"
             "examine tower"
             ,CHOICE-INVESTIGATE
             70>
     <MOVE-CHOICE "square.go-alley"
                  "Return to the snowy alley"
                  "west"
                  ,CHOICE-RETURN
                  55>
     <MOVE-CHOICE "square.go-mailbox"
                  "Walk east to the mailbox corner"
                  "east"
                  ,CHOICE-PROGRESS
                  65>
     <MOVE-CHOICE "square.go-scrap-yard"
                  "Head south to the scrap-yard"
                  "south"
                  ,CHOICE-PROGRESS
                  65>)

    ;"State: Tower not wound"
    (T
     <CHOICE "square.examine-tower"
             "Examine the clock tower"
             "examine tower"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "square.examine-winding"
             "Look at the winding mechanism at the base"
             "examine mechanism"
             ,CHOICE-INVESTIGATE
             75>
     <MOVE-CHOICE "square.go-alley"
                  "Return to the snowy alley"
                  "west"
                  ,CHOICE-RETURN
                  60>
     <MOVE-CHOICE "square.go-mailbox"
                  "Walk east to the mailbox corner"
                  "east"
                  ,CHOICE-PROGRESS
                  70>
     <MOVE-CHOICE "square.go-scrap-yard"
                  "Head south to the scrap-yard"
                  "south"
                  ,CHOICE-PROGRESS
                  70>)>>

;"=== MAILBOX-CORNER ==="

<ROUTINE SUGGEST-MAILBOX-CORNER ()
  <COND
    ;"State: Scarf not taken"
    (<NOT <IN? ,SCARF ,WINNER>>
     <CHOICE "mailbox.take-scarf"
             "Pick up the red wool scarf from the snow"
             "take scarf"
             ,CHOICE-PROGRESS
             95>
     <CHOICE "mailbox.ask-fox"
             "Ask the mailbox about the fox"
             "ask mailbox about fox"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "mailbox.read-letter"
             "Read the crumpled letter in the snow"
             "read letter"
             ,CHOICE-INVESTIGATE
             80>
     <MOVE-CHOICE "mailbox.go-square"
                  "Return to the clock square"
                  "west"
                  ,CHOICE-RETURN
                  60>)

    ;"State: Scarf taken"
    (T
     <CHOICE "mailbox.ask-fox"
             "Ask the mailbox about the fox"
             "ask mailbox about fox"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "mailbox.read-letter"
             "Read the crumpled letter"
             "read letter"
             ,CHOICE-INVESTIGATE
             75>
     <CHOICE "mailbox.examine-letters"
             "Look at the letters inside the mailbox"
             "examine letters"
             ,CHOICE-INVESTIGATE
             65>
     <MOVE-CHOICE "mailbox.go-square"
                  "Return to the clock square"
                  "west"
                  ,CHOICE-RETURN
                  60>)>>

;"=== SCRAP-YARD ==="

<ROUTINE SUGGEST-SCRAP-YARD ()
  <COND
    ;"State: Cart moved"
    (,CART-MOVED
     <MOVE-CHOICE "yard.go-fox-den"
                  "Follow the path east to the fox den"
                  "east"
                  ,CHOICE-PROGRESS
                  90>
     <CHOICE "yard.examine-cart"
             "Examine the scrap cart"
             "examine cart"
             ,CHOICE-INVESTIGATE
             65>
     <MOVE-CHOICE "yard.go-square"
                  "Return to the clock square"
                  "north"
                  ,CHOICE-RETURN
                  60>)

    ;"State: Cart blocking, have doll head"
    (<AND <NOT ,CART-MOVED> <IN? ,DOLL-HEAD ,WINNER>>
     <CHOICE "yard.give-head"
             "Give the doll head to the scrap cart"
             "give head to cart"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "yard.examine-cart"
             "Examine the scrap cart more closely"
             "examine cart"
             ,CHOICE-INVESTIGATE
             70>
     <MOVE-CHOICE "yard.go-square"
                  "Return to the clock square"
                  "north"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Cart blocking"
    (<NOT ,CART-MOVED>
     <CHOICE "yard.examine-cart"
             "Examine the scrap cart"
             "examine cart"
             ,CHOICE-INVESTIGATE
             90>
     <COND (<FSET? ,DOLL-HEAD ,INVISIBLE>
            <CHOICE "yard.search-piles"
                    "Brush the snow from the piles of broken toys"
                    "search piles"
                    ,CHOICE-INVESTIGATE
                    85>)
           (<IN? ,DOLL-HEAD ,SCRAP-YARD>
            <CHOICE "yard.take-head"
                    "Take the porcelain doll head from the scrap"
                    "take head"
                    ,CHOICE-PROGRESS
                    85>)>
     <CHOICE "yard.examine-doll"
             "Look at the headless doll in the cart"
             "examine doll"
             ,CHOICE-INVESTIGATE
             70>
     <MOVE-CHOICE "yard.go-square"
                  "Return to the clock square"
                  "north"
                  ,CHOICE-RETURN
                  55>)>>

;"=== FOX-DEN ==="

<ROUTINE SUGGEST-FOX-DEN ()
  <COND
    ;"State: Trust -1 (hostile)"
    (<EQUAL? ,NUTMEG-TRUST -1>
     <CHOICE "den.say-sorry"
             "Tell Nutmeg that Pip is sorry"
             "tell fox"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "den.examine-nutmeg"
             "Look at Nutmeg from a distance"
             "examine fox"
             ,CHOICE-INVESTIGATE
             70>
     <CHOICE "den.examine-candle"
             "Watch the toy candle flicker"
             "examine candle"
             ,CHOICE-INVESTIGATE
             55>
     <MOVE-CHOICE "den.go-scrap-yard"
                  "Leave the den and return to the scrap-yard"
                  "west"
                  ,CHOICE-RETURN
                  65>)

    ;"State: Trust 3+ (trusting) — key available"
    (<G? ,NUTMEG-TRUST 2>
     <CHOICE "den.take-key"
             "Take the workshop key from Nutmeg"
             "take key"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "den.ask-key"
             "Ask Nutmeg about the workshop key"
             "ask fox about key"
             ,CHOICE-INTERACT
             80>
     <CHOICE "den.tell-tolliver"
             "Tell Nutmeg about Grandfather Tolliver"
             "tell fox about tolliver"
             ,CHOICE-INTERACT
             75>
     <MOVE-CHOICE "den.go-scrap-yard"
                  "Leave the den and return to the scrap-yard"
                  "west"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Trust 2 (softening) — key available"
    (<EQUAL? ,NUTMEG-TRUST 2>
     <CHOICE "den.take-key"
             "Take the workshop key from Nutmeg"
             "take key"
             ,CHOICE-PROGRESS
             95>
     <CHOICE "den.tell-tolliver"
             "Tell Nutmeg about Grandfather Tolliver"
             "tell fox about tolliver"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "den.ask-key"
             "Ask Nutmeg about the workshop key"
             "ask fox about key"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "den.give-string"
             "Offer Nutmeg the ball of yarn"
             "give ball to fox"
             ,CHOICE-INTERACT
             75>
     <MOVE-CHOICE "den.go-scrap-yard"
                  "Leave the den and return to the scrap-yard"
                  "west"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Trust 1 (wary) — key available"
    (<EQUAL? ,NUTMEG-TRUST 1>
     <CHOICE "den.take-key"
             "Take the workshop key from Nutmeg"
             "take key"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "den.give-string"
             "Offer Nutmeg the ball of yarn"
             "give ball to fox"
             ,CHOICE-PROGRESS
             85>
     <CHOICE "den.tell-tolliver"
             "Tell Nutmeg about Grandfather Tolliver"
             "tell fox about tolliver"
             ,CHOICE-PROGRESS
             80>
     <CHOICE "den.ask-key"
             "Ask Nutmeg about the workshop key"
             "ask fox about key"
             ,CHOICE-INVESTIGATE
             70>
     <MOVE-CHOICE "den.go-scrap-yard"
                  "Leave the den and return to the scrap-yard"
                  "west"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Trust 0 (initial)"
    (T
     <CHOICE "den.examine-nutmeg"
             "Look at the fox toy in the corner"
             "examine fox"
             ,CHOICE-INVESTIGATE
             90>
     <CHOICE "den.give-scarf"
             "Give Nutmeg the red wool scarf"
             "give scarf to fox"
             ,CHOICE-PROGRESS
             85>
     <CHOICE "den.tell-tolliver"
             "Tell Nutmeg about Grandfather Tolliver"
             "tell fox about tolliver"
             ,CHOICE-INTERACT
             75>
     <MOVE-CHOICE "den.go-scrap-yard"
                  "Leave the den and return to the scrap-yard"
                  "west"
                  ,CHOICE-RETURN
                  60>)>>

;"=== TOLLIVER-STUDY ==="

<ROUTINE SUGGEST-TOLLIVER-STUDY ()
  <COND
    ;"State: Both read"
    (<AND ,STUDY-JOURNAL-READ ,DIAGRAM-READ>
     <CHOICE "study.examine-desk"
             "Look at the cluttered desk"
             "examine desk"
             ,CHOICE-INVESTIGATE
             65>
     <CHOICE "study.examine-coat"
             "Examine Tolliver's worn coat"
             "examine coat"
             ,CHOICE-INVESTIGATE
             55>
     <MOVE-CHOICE "study.go-heart"
                  "Descend to the workshop heart"
                  "down"
                  ,CHOICE-PROGRESS
                  95>
     <MOVE-CHOICE "study.go-workshop"
                  "Return to the workshop floor"
                  "out"
                  ,CHOICE-RETURN
                  60>)

    ;"State: Diagram not read"
    (<NOT ,DIAGRAM-READ>
     <CHOICE "study.read-diagram"
             "Read the hand-drawn winding diagram"
             "read diagram"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "study.read-journal"
             "Read Tolliver's final journal entry"
             "read journal"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "study.examine-desk"
             "Examine the cluttered desk"
             "examine desk"
             ,CHOICE-INVESTIGATE
             65>
     <MOVE-CHOICE "study.go-workshop"
                  "Return to the workshop floor"
                  "out"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Journal not read"
    (<NOT ,STUDY-JOURNAL-READ>
     <CHOICE "study.read-journal"
             "Read Tolliver's final journal entry"
             "read journal"
             ,CHOICE-PROGRESS
             95>
     <CHOICE "study.read-diagram"
             "Read the hand-drawn winding diagram"
             "read diagram"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "study.examine-desk"
             "Examine the cluttered desk"
             "examine desk"
             ,CHOICE-INVESTIGATE
             65>
     <MOVE-CHOICE "study.go-heart"
                  "Descend to the workshop heart"
                  "down"
                  ,CHOICE-PROGRESS
                  80>
     <MOVE-CHOICE "study.go-workshop"
                  "Return to the workshop floor"
                  "out"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Default"
    (T
     <CHOICE "study.read-diagram"
             "Read the winding diagram"
             "read diagram"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "study.read-journal"
             "Read the journal"
             "read journal"
             ,CHOICE-INVESTIGATE
             85>
     <MOVE-CHOICE "study.go-heart"
                  "Descend to the workshop heart"
                  "down"
                  ,CHOICE-PROGRESS
                  80>
     <MOVE-CHOICE "study.go-workshop"
                  "Return to the workshop floor"
                  "out"
                  ,CHOICE-RETURN
                  55>)>>

;"=== WORKSHOP-HEART ==="

<ROUTINE SUGGEST-WORKSHOP-HEART ()
  <COND
    ;"State: Game won"
    (,GAME-WON
     <CHOICE "heart.examine-toys"
             "Watch the toys stirring to life"
             "examine toys"
             ,CHOICE-INTERACT
             70>
     <CHOICE "heart.listen"
             "Listen to the heart beating"
             "listen to mechanism"
             ,CHOICE-INTERACT
             65>)

    ;"State: Key wound"
    (<AND ,KEY-WOUND <NOT ,GAME-WON>>
     <COND (<AND <IN? ,TIN-SOLDIER ,WINNER>
                  <NOT <IN? ,TIN-SOLDIER ,WORKSHOP-HEART>>>
            <CHOICE "heart.place-soldier"
                    "Place the tin soldier beside the heart"
                    "position tin soldier"
                    ,CHOICE-PROGRESS
                    95>)>
     <COND (<AND <IN? ,MUSIC-BOX ,WINNER>
                  <NOT <IN? ,MUSIC-BOX ,WORKSHOP-HEART>>>
            <CHOICE "heart.place-music-box"
                    "Place the music box near the heart"
                    "position music box"
                    ,CHOICE-PROGRESS
                    90>)>
     <COND (<AND <IN? ,DOLL-ARM ,WINNER>
                  <NOT <IN? ,DOLL-ARM ,WORKSHOP-HEART>>>
            <CHOICE "heart.place-doll-arm"
                    "Place the doll arm beside the heart"
                    "position arm"
                    ,CHOICE-PROGRESS
                    80>)>
     <COND (<AND <IN? ,BUTTON ,WINNER>
                  <NOT <IN? ,BUTTON ,WORKSHOP-HEART>>>
            <CHOICE "heart.place-button"
                    "Place the spare button at the heart's base"
                    "position button"
                    ,CHOICE-PROGRESS
                    75>)>
     <CHOICE "heart.examine-heart"
             "Examine the workshop heart"
             "examine mechanism"
             ,CHOICE-INVESTIGATE
             70>
     <CHOICE "heart.listen"
             "Listen to the heart's ticking"
             "listen to mechanism"
             ,CHOICE-INVESTIGATE
             60>
     <MOVE-CHOICE "heart.go-study"
                  "Return to Tolliver's study"
                  "up"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Key not wound"
    (<NOT ,KEY-WOUND>
     <COND (<IN? ,WORKSHOP-KEY ,WINNER>
            <CHOICE "heart.wind-heart"
                    "Insert the workshop key and wind the heart"
                    "wind heart"
                    ,CHOICE-PROGRESS
                    100>)>
     <CHOICE "heart.examine-heart"
             "Examine the silent heart mechanism"
             "examine mechanism"
             ,CHOICE-INVESTIGATE
             75>
     <CHOICE "heart.examine-slot"
             "Look at the brass keyhole at the heart's centre"
             "examine keyhole"
             ,CHOICE-INVESTIGATE
             70>
     <MOVE-CHOICE "heart.go-study"
                  "Return to Tolliver's study"
                  "up"
                  ,CHOICE-RETURN
                  60>)>>

;"=== GENERIC FALLBACK ==="

<ROUTINE SUGGEST-GENERIC ()
  <CHOICE "generic.look"
          "Look around"
          "look"
          ,CHOICE-INVESTIGATE
          80>
  <CHOICE "generic.inventory"
          "Check what you are carrying"
          "inventory"
          ,CHOICE-INVESTIGATE
          60>>

;"=== SCENE ROUTINE ==="

<ROUTINE SUGGEST-SCENE ()
  <COND
    (<EQUAL? ,HERE ,WORKSHOP-FLOOR>
     <COND (,KEY-WOUND
            <SCENE "workshop.floor-endgame"
                   "The workshop floor, warm with returning magic.">)
           (,STUDY-ACCESS
            <SCENE "workshop.floor-study-open"
                   "The workshop with the clock swung open.">)
           (,LADDER-OILED
            <SCENE "workshop.floor-oiled"
                   "The workshop with the folding loft ladder raised.">)
           (T
            <SCENE "workshop.floor-initial"
                   "Grandfather Tolliver's workshop, sawdust on the floorboards.">)>)

    (<EQUAL? ,HERE ,WORKBENCH-TOP>
     <COND (,REPAIR-BOOK-OPEN
            <SCENE "workbench.top-open"
                   "The workbench top with Tolliver's paper workshop rising from the open repair book.">)
           (T
            <SCENE "workbench.top-closed"
                   "The workbench top with Tolliver's closed illustrated repair book among half-finished toys.">)>)

    (<EQUAL? ,HERE ,TOOL-BENCH>
     <COND (,BERTRAND-WOUND
            <SCENE "toolbench.bertrand-wound"
                   "The tool bench with Bertrand standing proudly aside.">)
           (T
            <SCENE "toolbench.bertrand-frozen"
                   "The tool bench with a frozen nutcracker blocking the way up.">)>)

    (<EQUAL? ,HERE ,COUNTERTOP>
     <COND (,MARZIPAN-BUTTON
            <SCENE "countertop.marzipan-happy"
                   "The countertop display with Marzipan humming warmly.">)
           (T
            <SCENE "countertop.initial"
                   "The dusty countertop display, Marzipan singing softly.">)>)

    (<EQUAL? ,HERE ,STORAGE-LOFT>
     <SCENE "storage-loft.dusty"
            "A dusty loft with cobwebs and old toy parts.">)

    (<EQUAL? ,HERE ,SNOWY-ALLEY>
     <SCENE "snowy-alley.night"
            "A snowy alley with tiny fox footprints in the moonlight.">)

    (<EQUAL? ,HERE ,CLOCK-SQUARE>
     <SCENE "clock-square.dominant"
            "The clock tower dominating a quiet square of toy shopfronts.">)

    (<EQUAL? ,HERE ,MAILBOX-CORNER>
     <SCENE "mailbox-corner.snowy"
            "A quiet corner with a red tin mailbox tilted in the snow.">)

    (<EQUAL? ,HERE ,SCRAP-YARD>
     <COND (,CART-MOVED
            <SCENE "scrap-yard.open"
                   "The scrap-yard with the iron gate standing open.">)
           (T
            <SCENE "scrap-yard.blocked"
                   "The scrap-yard with broken toys and a cart blocking the way.">)>)

    (<EQUAL? ,HERE ,FOX-DEN>
     <COND (<G? ,NUTMEG-TRUST 2>
            <SCENE "fox-den.trusting"
                   "A cosy den with Nutmeg watching you with soft, trusting eyes.">)
           (<EQUAL? ,NUTMEG-TRUST -1>
            <SCENE "fox-den.hostile"
                   "A dim den with Nutmeg turned away in the corner.">)
           (T
            <SCENE "fox-den.initial"
                   "A cosy den of rags with a fox toy watching warily.">)>)

    (<EQUAL? ,HERE ,TOLLIVER-STUDY>
     <SCENE "study.cluttered"
            "Grandfather Tolliver's private study, smelling of wood shavings.">)

    (<EQUAL? ,HERE ,WORKSHOP-HEART>
     <COND (,KEY-WOUND
            <SCENE "heart.beating"
                   "The workshop heart, gears turning with renewed life.">)
           (T
            <SCENE "heart.silent"
                   "The vast silent heart chamber, toys waiting in the shadows.">)>)>>

;"The tray changes thresholds with the weight itself. It gives Purl a choice."
<ROUTINE WT-BENCH-RAISED? () <IN? ,WT-BRASS-REEL ,WT-COUNTER-CUP>>

<ROUTINE WT-BENCH-TO-WINDOW ()
 <COND (<WT-BENCH-RAISED?> <RETURN ,WT-PORTER-WINDOW>)
       (T <TELL "Der Austragsschweller befindet sich über der Bank, der Gegengewichtsbecher kann ihn anheben." CR> <RFALSE>)>>

<ROUTINE WT-WINDOW-TO-BENCH ()
 <COND (<WT-BENCH-RAISED?> <RETURN ,WT-PORTER-BENCH>)
       (T <TELL "Der nahe Rand der Bank befindet sich deutlich unter dem Schweller. Verwenden Sie die Ersatzschürze und die Seitentür." CR> <RFALSE>)>>

<ROUTINE WT-BENCH-TO-REST ()
 <COND (<NOT <WT-BENCH-RAISED?>> <RETURN ,WT-GROUND-REST>)
       (T <TELL "Pfeife kann den Teppich sehen, aber er ist zu weit unter der erhöhten Bank, um nach unten zu treten." CR> <RFALSE>)>>

<ROUTINE WT-REST-TO-BENCH ()
 <COND (<NOT <WT-BENCH-RAISED?>> <RETURN ,WT-PORTER-BENCH>)
       (T <TELL "Die Bank befindet sich über der Reichweite von Pip. Der niedrige Pfotendurchgang bleibt offen." CR> <RFALSE>)>>

<ROUTINE WT-PORTER-BENCH-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "An der Schwenkbank hängt ein Gegengewichtsbecher, die Treppe ist nach Süden und die Pfotenpassage nach Westen.">
        <COND (<WT-BENCH-RAISED?> <TELL " Die Bank erreicht die hohe Lieferschwelle im Nordosten, der Teppich im Osten ist zu weit unten.">)
              (T <TELL " Die Bank erreicht den Rest nach Osten. Die Lieferschwelle ist zu hoch nach Nordosten.">)>
        <CRLF>)>>

<ROUTINE WT-PORTER-TRAY-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Lamellen und die Schale befinden sich auf gegenüberliegenden Seiten des Stiftes, wobei das Gewicht in der Schale ein Ende nach unten drückt und die Lamellen an die Schwelle hebt." CR> <RTRUE>)
       (<VERB? LOOK-UNDER>
        <TELL "Zwei hölzerne Anschläge begrenzen seine Schwingung. Die Bank kann nicht in die Lücke fallen oder höher steigen als die Lieferschwelle." CR> <RTRUE>)
       (<VERB? PUSH MOVE>
        <TELL "Das Tablett kippt unter Pips Hand und setzt sich, wenn er loslässt. Es braucht ein Gewicht, das in der Tasse bleiben kann." CR> <RTRUE>)>>

<ROUTINE WT-COUNTER-CUP-F ()
 <COND (<AND <EQUAL? ,PRSI ,WT-COUNTER-CUP> <VERB? PUT PUT-ON>>
        <COND (<AND <EQUAL? ,PRSO ,WT-BRASS-REEL> <HELD? ,PRSO>>
               <MOVE ,WT-BRASS-REEL ,WT-COUNTER-CUP>
               <TELL "Die Messingrolle sitzt in der Schale, die nahe Kante steigt sanft an, bis die Lamellen auf die hohe Schwelle treffen." CR>
               <COND (<IN? ,WT-PURL ,WT-PORTER-BENCH>
                      <TELL "Purl spreizt beide Pfoten flach. \"Ich kann Dinge hier oben abliefern. Das heißt nicht, dass ich hier oben bleiben will.\"" CR>)>)
              (T <TELL "Das wird nicht in der runden Tasse sitzen. Es wäre allzu leicht, es in der Lücke zu verlieren." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <COND (<WT-BENCH-RAISED?> <TELL "Die Rolle sitzt direkt an der Innenwand. Der Becher hält das andere Ende nach unten." CR>)
              (T <TELL "Die runde Basis ist die Breite einer Rolle. Ein quadratisches Ding müsste auf seiner Kante sitzen." CR>)>
        <RTRUE>)>>

<ROUTINE WT-BRASS-REEL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Sie ist schwerer als eine leere Spule, und der flache Rand würde in einem runden Becher flach sitzen, anstatt sich abzurollen." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Die Schnur liegt in ihrer eigenen abgenutzten Nut; es gibt keine lose Schleife, um eine Pfote zu fangen." CR> <RTRUE>)
       (<AND <VERB? TAKE> <IN? ,WT-BRASS-REEL ,WT-COUNTER-CUP>>
        <MOVE ,WT-BRASS-REEL ,WINNER>
        <TELL "Das Rohr hebt die Haspel heraus, die Bank sinkt, bis die nahe Kante wieder auf den Teppich trifft." CR> <RTRUE>)>>

<ROUTINE WT-PURL-DESC (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,WT-PURL ,WT-GROUND-REST>
               <TELL "Purl hat eine Papierpfote unter den Teppich gesteckt, die andere ist immer noch draußen, als ob er noch nicht ganz entschieden hätte, mit der Arbeit aufzuhören." CR>)
              (<WT-BENCH-RAISED?>
               <TELL "Purl hält die hohe Kante mit einer flachen Pfote und schaut auf den Teppich, ohne sich zu beugen." CR>)
              (T <TELL "Purl rockt auf seinen fersen am ende der latten." CR>)>
        <RTRUE>)>>

<ROUTINE WT-PURL-F ()
 <COND (<AND <VERB? SHOW> <EQUAL? ,PRSI ,WT-PURL> <EQUAL? ,PRSO ,WT-BRASS-REEL>>
        <TELL "Purl klopft mit einem Zeigefinger auf die runde Unterlage. „Das ist ein feines Gewicht. Nur ein Teil dieser Bank muss niedriger werden, wenn man sie ablegt." CR> <RTRUE>)
       (<AND <VERB? GIVE GIVE-TO> <EQUAL? ,PRSI ,WT-PURL> <EQUAL? ,PRSO ,WT-BRASS-REEL>>
        <TELL "Purl hält beide Pfoten hoch. \"Ich habe heute genug getragen. Wenn Sie wollen, dass es die Bank bewegt, legen Sie es selbst in die Tasse.\"" CR> <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "Purl ist von einer alten Lieferliste gefaltet. Ein halbes Dutzend Namen laufen über seinen weißen Rücken, und es gibt eine Falte durch seine eigene." CR> <RTRUE>)
       (<VERB? TAKE RUB>
        <TELL "Purl geht einen halben Schritt zurück. \"Ich kann ein Paket tragen. Ich möchte nicht das Paket sein.\"" CR> <RTRUE>)
       (<VERB? TELL>
        <COND (<IN? ,WT-PURL ,WT-GROUND-REST>
               <TELL "Purl blickt zum Fenster, dann steckt er seine zweite Pfote unter den Teppich. \"Es kann bis zum Morgen warten. Es wird immer noch Buchstaben geben.\"" CR>)
              (<WT-BENCH-RAISED?>
               <TELL "Purl spricht, ohne die Lamellen loszulassen. „Die Schwelle ist gut für die Briefe. Was ich möchte, ist ein Boden mit nichts darunter." CR>)
              (T <MOVE ,WT-PURL ,WT-GROUND-REST>
                 <TELL "Purl setzt einen Fuß auf den Teppich, dann den anderen. „Ich kann hier aufhören, ohne zu kurz zu kommen. Er geht aus eigener Kraft zum Pflock." CR>)>
        <RTRUE>)>>

<ROUTINE WT-PAW-SILL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Schwelle hat einen breiten Platz für ein Paket und einen schmalen Platz für die Zehen von jemandem, der es passiert." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Ein kalter Halbmond wird getragen, wo eine Papierpfote früher ruht, während sie auf eine Antwort wartet." CR> <RTRUE>)>>

<ROUTINE WT-COAT-PEG-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Der Haken ist stark genug für einen Papiermantel, und das Ende ist weich, wo jemand ihn umgefaltet hat, um zu verhindern, dass er reißt." CR> <RTRUE>)>>

<ROUTINE WT-AIRY-APRON-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Unter der Schürze wird das Licht honigfarben. Es gibt Platz für ein Kind oder einen Papierhasen, aber nichts versteckt auf dem Boden." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Die neueren Stiche sind schwer zu finden, bis Pip den Saum von unten reibt." CR> <RTRUE>)>>

<ROUTINE WT-PAW-RIDGES-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Markierungen folgen dem Boden um den Drehpunkt. Jemand trug sie, indem er Platz für die größeren Füße ließ." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Die Kämme fühlen sich an wie das Innere des abgenutzten gelben Bleistifts zu Hause." CR> <RTRUE>)>>

<ROUTINE WT-SHORT-STEP-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Jemand schnitt einen kleineren Schritt in den großen, ohne den Platz wegzunehmen, den ein großer Fuß braucht." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Die kleinere Stufe ist von innen bis ganz nach oben poliert." CR> <RTRUE>)>>

<ROUTINE V-SHOW ()
 <TELL "Rohrhalter " THE ,PRSO " bis zu " THE ,PRSI "Es wechselt nicht den Besitzer." CR>
 <RTRUE>>
