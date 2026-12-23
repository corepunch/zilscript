<SYNTAX TELL OBJECT (FIND ACTORBIT) (IN-ROOM) FROM OBJECT = V-TELL>
<SYNTAX ATTACK OBJECT (FIND ACTORBIT) = V-ATTACK>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX PLAY WITH OBJECT = V-PLAY>
<SYNTAX FIT OBJECT (HELD HAVE) ON OBJECT = V-PUT-ON PRE-PUT>
<SYNONYM FIT SETZE>
<SYNTAX WALK OUT = V-EXIT>
<SYNTAX CLIMB IN OBJECT = V-THROUGH>
<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX SHOW OBJECT (HAVE) AN OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX SHOW OBJECT (FIND ACTORBIT) (IN-ROOM) OBJECT (HAVE) = V-WT-SHOW-TO>
<ROUTINE V-WT-SHOW-TO () <PERFORM ,V?SHOW ,PRSI ,PRSO> <RTRUE>>
<SYNTAX WIND OBJECT = V-WIND>
<SYNTAX PULL ON OBJECT = V-WIND>
<SYNTAX PULL ON OBJECT WITH OBJECT (HELD CARRIED) = V-WIND>
<SYNTAX CLIMB UP OBJECT (FIND CLIMBBIT) (ON-GROUND IN-ROOM) = V-CLIMB-UP>
<SYNTAX WIND OBJECT WITH OBJECT (HELD CARRIED) = V-WIND>
<SYNTAX LUBRICATE OBJECT = V-OIL>
<SYNTAX LUBRICATE OBJECT WITH OBJECT (HELD CARRIED) = V-OIL>
<SYNTAX LOOK AN OBJECT (HELD CARRIED ON-GROUND IN-ROOM MANY) = V-EXAMINE>
<SYNTAX BENUTZ OBJECT (HELD HAVE) = V-USE-ON>
<SYNTAX BENUTZ OBJECT (HELD HAVE) FÜR OBJECT = V-USE-ON>
<SYNTAX BENUTZ OBJECT (HELD HAVE) TO OBJECT = V-USE-ON>
<SYNTAX BENUTZ OBJECT (HELD HAVE) AN OBJECT = V-USE-ON>
<SYNTAX BENUTZ OBJECT (HELD HAVE) AM OBJECT = V-USE-ON>
<SYNTAX BENUTZ OBJECT (HELD HAVE) BEI OBJECT = V-USE-ON>
<SYNTAX BENUTZ OBJECT (HELD HAVE) WITH OBJECT = V-USE-ON>
<SYNONYM BENUTZ BENUTZE>
<SYNONYM FÜR FUER>
<SYNTAX HINT = V-HINTS>
<SYNTAX EASY = V-EASY-TOGGLE>
<SYNONYM EASY EINFACH>
<SYNTAX FINISH REWIND = V-FINISH-REWIND>
<SYNTAX VOLLENDE = V-FINISH-REWIND>
<SYNONYM WIND KURBLE>
<SYNONYM LUBRICATE ÖLE OELE ÖL OEL SCHMIERE SCHMIER>
<SYNONYM HINT HINTS HINWEIS HINWEISE TIPP HILFE>
<SYNONYM PUSH SCHIEBE DRÜCKE DRUECKE>
<SYNONYM SCORE PUNKTZAHL PUNKTE>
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
	<VOC-EXACT "ölkännchen" "ölkanne">
	<VOC-EXACT "oelkaennchen" "ölkanne">
	<VOC-EXACT "wollschal" "schal">
	<VOC-EXACT "porzellanpuppenarm" "arm">
	<VOC-EXACT "porzellanpuppenkopf" "kopf">
	<VOC-EXACT "straßenlampe" "strassenlampe">
	<VOC-EXACT "schlüsselloch" "loch">
	<VOC-EXACT "schluesselloch" "loch">
	<VOC-EXACT "leitermechanismus" "mechanismus">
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
    <TELL "Du bist Pip, Tollivers Lehrling. Das Werkstattherz schlägt langsamer. Der Messingschlüssel zum Aufziehen ist verschwunden. Bleibt das Herz stehen, verstummen alle Spielzeuge." CR CR>
    <COND (<NOT ,TIMER-ACTIVE>
           <TELL "EINFACH schaltet den optionalen Countdown ein." CR CR>)>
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
                 (T <TELL "Die Sonne geht über Wrenfold auf, bevor das Herz aufgezogen ist.">)>
           <TELL " Überall in der Stadt gähnen die Spielzeuge und schlafen fest ein, immer noch lächelnd. Sie werden ruhig schlafen, bis das Herz wieder stark schlägt." CR>
           <SETG TICK-COUNT 0>
           <JIGS-UP "Der Morgen ist gekommen, und die Spielzeuge schlafen.">)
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
           <TELL "Das Sonnenlicht berührt die Dächer von Wrenfold. Pip hat Minuten, nicht Stunden. Beeil dich!" CR>)
          (<L? ,TICK-COUNT 11>
           <TELL "Überall in Wrenfold werden die Spielzeuge still: Ihre Magie schwindet. Beeil dich!" CR>)
          (<L? ,TICK-COUNT 21>
           <TELL "Goldenes Licht kriecht über den östlichen Horizont. Die Morgendämmerung ist nahe." CR>)
          (<L? ,TICK-COUNT 31>
           <TELL "Über Wrenfold zeigt das erste Grau am Himmel, dass die Morgendämmerung naht." CR>)
          (<L? ,TICK-COUNT 51>
           <TELL "Irgendwo läutet eine Uhr eindringlicher. Die halbe Nacht ist vorbei." CR>)
          (<L? ,TICK-COUNT 101>
           <TELL "Irgendwo schlägt eine Uhr leise. Es bleibt noch viel Zeit bis zum Morgen, aber die Stunden vergehen." CR>)>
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
                  <TELL "Nutmeg sieht Pip an. In ihren Knopfaugen liegt etwas, das beinahe wie Hoffnung aussieht." CR>)>)
          (<AND <EQUAL? ,NUTMEG-TRUST -1>
                <L? ,NUTMEG-KEY-METHOD 2>>
           <COND (<EQUAL? ,HERE ,FOX-DEN>
                  <TELL "In der Ecke wird Nutmegs Atem langsamer. Sie schläft ein." CR>)>)>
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
           <TELL "Die Papierwerkstatt zittert im offenen Buch. Pip kann sie nicht so stehen lassen; der schwere Buchdeckel muss zuerst geschlossen werden." CR>
           <RFALSE>)
          (T
           <RETURN ,WORKSHOP-FLOOR>)>>

<ROUTINE SCRAP-YARD-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <COND (<AND <FSET? ,DOLL-HEAD ,INVISIBLE> <IN? ,DOLL-HEAD ,SCRAP-YARD>>
                  <TELL "Zwischen den verschneiten Haufen aus Spielzeugschrott scheint etwas Helles hervor.">)
                 (<AND <IN? ,DOLL-HEAD ,SCRAP-YARD> <FSET? ,DOLL-HEAD ,NDESCBIT>>
                  <TELL "Ein Porzellanpuppenkopf ruht auf dem verschneiten Schrott.">)
                 (T <TELL "Schnee bedeckt die Haufen zerbrochener Spielzeuge.">)>
           <TELL " Im Norden liegt der Uhrenplatz.">
           <COND (,CART-MOVED <TELL " Das eiserne Tor im Osten steht jetzt offen." CR>)
                 (T <TELL " Ein eisernes Tor führt nach Osten, doch der Weg ist versperrt." CR>)>
        <TELL "Ein trockener Durchgang führt hinunter zur Spänestufe." CR>)>>

"The doll head lies INVISIBLE in the scrap piles until Pip searches them."

<ROUTINE SCRAP-PILES-F ()
    <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE DIG MOVE LOOK-UNDER>
           <COND (<AND <IN? ,TOY-HORSE ,SCRAP-YARD> <NOT <FSET? ,TOY-HORSE ,TOUCHBIT>>> <TELL "Ein dreibeiniges Pferd liegt auf der Seite. ">)>
           <COND (<AND <FSET? ,DOLL-HEAD ,INVISIBLE> <IN? ,DOLL-HEAD ,SCRAP-YARD>>
                  <FCLEAR ,DOLL-HEAD ,INVISIBLE>
                  <THIS-IS-IT ,DOLL-HEAD>
                  <TELL "Pip wischt den Schnee vom nächsten Haufen. Unter einem Gewirr aus Zinn und Bändern liegt ein Porzellanpuppenkopf mit aufgemalten Augen." CR>)
                 (T
                  <TELL "Nur zerbrochene Dinge, die der Wagen noch nicht erreicht hat: Zinnräder, ein abgebrochener Trommelstock und ein Drachen ohne Schnur." CR>)>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Die Haufen sind viel zu groß für Pip und außerdem zusammengefroren." CR>
           <RTRUE>)
          (<VERB? KICK ATTACK>
           <TELL "Pip wird sie nicht treten. Jedes dieser zerbrochenen Dinger war einst jemandes Lieblingsspielzeug." CR>)
          (<VERB? LISTEN>
           <TELL "Wenn der Wind weht, klimpern und klirren die Haufen: kleine Glocken, Zinnräder und eine Spieldose ohne Melodie." CR>)
          (<VERB? SMELL>
           <TELL "Die Haufen riechen nach Rost, nassem Holz und alter Farbe." CR>)>>

; === DYNAMIC OBJECT DESCRIPTIONS ===

<ROUTINE BERTRAND-DESC-F (RARG)
    <COND (<EQUAL? .RARG ,M-OBJDESC>
           <COND (,BERTRAND-WOUND
                  <TELL "Kapitän Bertrand salutiert neben dem nun freien Weg nach oben." CR>)
                 (<NOT <IN? ,BERTRAND-KEY ,TOOL-BENCH>>
                  <TELL "Ein bemalter Nussknacker steht erstarrt auf dem Stuhlsitz, genau in der Mitte der Stufen." CR>)
                 (T
                  <TELL "Ein bemalter Nussknacker versperrt die Stufen; in seinem Rücken steckt ein kleiner Schlüssel." CR>)>
           <RTRUE>)>>

<ROUTINE MARZIPAN-DESC-F (RARG)
    <COND (<EQUAL? .RARG ,M-OBJDESC>
           <COND (,MARZIPAN-BUTTON
                  <TELL "Marzipan summt; ihre beiden ungleichen Knopfaugen leuchten." CR>)
                 (T
                  <TELL "Eine Stoffpuppe mit nur einem Knopfauge lehnt am Fenster und summt leise vor sich hin." CR>)>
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
                  <TELL "Nutmeg liegt in der hintersten Ecke zusammengerollt und kehrt Pip den Rücken zu." CR>)
                 (,KEY-FOUND
                  <TELL "Nutmeg beobachtet Pip mit sanftem Blick aus ihren Knopfaugen." CR>)
                 (T
                  <TELL "Eine geflickte Spielzeugfüchsin liegt zusammengerollt im Bett und beobachtet Pip mit Knopfaugen. Der fehlende Werkstattschlüssel tickt leise an ihrem Hals." CR>)>
           <RTRUE>)>>

; === V-WIND HANDLER ===

<ROUTINE V-WIND ()
    <COND (<EQUAL? ,PRSO ,BERTRAND>
           <COND (,BERTRAND-WOUND
                  <TELL "Bertrand ist bereits aufgezogen – und deswegen ziemlich von sich selbst überzeugt." CR>)
                 (<OR <IN? ,BERTRAND-KEY ,WINNER>
                      <IN? ,BERTRAND-KEY ,TOOL-BENCH>>
                  <COND (<IN? ,BERTRAND-KEY ,WINNER>
                         <TELL "Pip steckt den winzigen Messingschlüssel in den Rücken des Nussknackers und zieht ihn auf.">)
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
                  <TELL "Der Uhrturm ist bereits aufgezogen. Die Zeit fließt so langsam wie möglich." CR>)
                 (<IN? ,TIN-SOLDIER ,WINNER>
                  <TELL "Pip klettert auf die Schultern des Zinnsoldaten und erreicht den Aufziehmechanismus. Mit aller Kraft dreht Pip das Messingrad. Das Ticken des Uhrenturms verlangsamt sich zu einem tiefen, bedächtigen Schlag. Die Zeit selbst dehnt sich und schenkt euch wertvolle Stunden." CR>
                  <SETG CLOCK-SLOWED T>
                  <SETG TICK-COUNT <+ ,TICK-COUNT 100>>
                  <SETG TOWER-WOUND T>)
                 (T
                  <TELL "Der Aufziehmechanismus ist knapp außer Reichweite. Pip braucht etwas Großes und Stabiles zum Daraufstehen. Vielleicht kann eines der größeren Spielzeuge helfen." CR>)>
           <RTRUE>)
          (<EQUAL? ,PRSO ,OLD-TICK>
           <COND (<NOT ,OLD-TICK-HEARD>
                  <TELL "Pip streckt sich und zieht die alte Kuckucksuhr auf. Ihre Zeiger zittern und setzen sich in Bewegung. Ein winziger Holzvogel erscheint in seiner Tür und ruft: „Die Stunde der Entscheidung naht. Mein Bruder an der Werkstattwand bewacht den Weg, doch nur die Füchsin weiß, wie er sich öffnen lässt.“" CR>
                  <SETG OLD-TICK-HEARD T>
                  <ENABLE <QUEUE I-WT-TWIN 2>>
                  <SETG OLD-TICK-RIDDLES <+ ,OLD-TICK-RIDDLES 1>>)
                 (T
                  <TELL "Old Tick schlägt erneut, und sein Holzvogel späht Pip an. „Du hast mich zweimal aufgezogen, Kleiner. Nur wenige zeigen so viel Geduld. Der Riegel hinter mir öffnet meinen Bruder unten – aber nur eine kleine Pfote kann ihn erreichen. Hast du dich mit einer Füchsin angefreundet?“" CR>
                  <SETG OLD-TICK-RIDDLES <+ ,OLD-TICK-RIDDLES 1>>)>
           <RELEASE-STUDY-LATCH>
           <RTRUE>)
          (<AND <EQUAL? ,PRSO ,MUSIC-BOX>
                <IN? ,MUSIC-BOX ,DISPLAY-CASE>
                <NOT <FSET? ,DISPLAY-CASE ,OPENBIT>>>
           <TELL "Die Spieldose steht hinter dem Glas. Pip erreicht ihre Kurbel erst, wenn die Vitrine geöffnet ist." CR>
           <RTRUE>)
          (<EQUAL? ,PRSO ,MUSIC-BOX>
           <TELL "Pip dreht die kleine Kurbel an der Musikbox. Eine sanfte Melodie füllt die Luft - ein Wiegenlied Großvater Tolliver pflegte zu summen, während er arbeitete. Der Klang ist süß und traurig. Für einen kurzen Moment fühlt es sich an, als ob er neben Pip steht." CR>
           <SETG MUSIC-BOX-PLAYED T>
           <RTRUE>)
          (<EQUAL? ,PRSO ,HEART-MECH>
           <COND (<NOT ,KEY-FOUND>
                  <TELL "Der Herzmechanismus ist still. Sein Schlüsselloch ist dunkel und leer. Nur der Werkstattschlüssel kann ihn wieder zum Leben erwecken." CR>)
                 (,KEY-WOUND
                  <TELL "Das Herz dreht sich bereits. Die leeren Stellen im Kreis auf dem Boden leuchten bei jedem Schlag kurz auf. Hier neben dem Herzen können die mitgebrachten Spielsachen stehen." CR>)
                 (<NOT <IN? ,WORKSHOP-KEY ,WINNER>>
                  <TELL "Pip muss den Werkstattschlüssel in der Hand halten, um das Herz aufzuziehen." CR>)
                 (T
                  <TELL "Pip steckt den Werkstattschlüssel in das Messingschlüsselloch. Er passt genau. Ein Klicken, dann läuft ein tiefes Beben durch die Kammer. Zahnräder beginnen sich zu drehen, erst langsam, dann schneller. Das Herz schlägt." CR>
                   <TELL "Auf dem Boden neben dem Werkstattherz schimmern kleine Fußspuren. Sie bilden einen Kreis mit Lücken für die Spielsachen, die Pip bei sich trägt.">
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
            <TELL "Dort gibt es nichts aufzuziehen." CR>)>>

; === V-OIL HANDLER ===

<ROUTINE V-USE-ON ()
    <COND (<AND <EQUAL? ,PRSO ,OIL-CAN> ,PRSI>
           <PERFORM ,V?OIL ,PRSI> <RTRUE>)
          (<AND <EQUAL? ,PRSO ,BERTRAND-KEY> <EQUAL? ,PRSI ,BERTRAND>>
           <PERFORM ,V?WIND ,BERTRAND ,BERTRAND-KEY> <RTRUE>)
          (<AND <EQUAL? ,PRSO ,SWEEP-BROOM> <EQUAL? ,HERE ,WORKSHOP-FLOOR>
                <OR <NOT ,PRSI> <EQUAL? ,PRSI ,SAWDUST>>>
           <TELL "Pip fegt ein Häufchen Sägemehl zusammen. Ein paar Späne hängen noch in den Borsten." CR>)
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
                  <TELL "Der Mechanismus braucht Öl. Ein Ölkännchen steht vielleicht irgendwo in der Werkstatt." CR>)>
           <RTRUE>)
          (<EQUAL? ,PRSO ,LOFT-LADDER>
           <COND (,LADDER-OILED
                  <TELL "Die Klappleiter zum Dachboden funktioniert bereits reibungslos." CR>)
                 (<IN? ,OIL-CAN ,WINNER>
                  <TELL "Pip ölt das Gelenk der Klappleiter. Es knarrt kurz und lässt sich wieder bewegen." CR>
                  <SETG LADDER-OILED T>
                  <SCORE-UPD 5>)
                 (T
                  <TELL "Das Eisen braucht Öl. Vielleicht steht ein Kännchen unter der Werkbank." CR>)>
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
               (<AND <EQUAL? ,HERE ,TOOL-BENCH> <NOT ,BERTRAND-WOUND>> 7)
               (<AND <EQUAL? ,HERE ,WORKSHOP-FLOOR> <NOT ,LADDER-OILED>> 8)
               (<NOT ,KEY-FOUND> 9)
               (T 10)>>
    <COND (<NOT <EQUAL? .STAGE ,HINT-KEY>>
           <SETG HINT-KEY .STAGE>
           <SETG HINT-LEVEL 0>)>
    <COND (<L? ,HINT-LEVEL 4>
           <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>
    <COND (<EQUAL? .STAGE 1>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Nutmeg hat Angst. Ein verängstigter Freund braucht ein sanftes Wort." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Nutmeg hört noch zu, obwohl sie vor Pip zurückweicht." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Eine Entschuldigung kann das Vertrauen zurückbringen, das Pip mit Geschenken gewonnen hatte." CR>)
                 (T <TELL "Nutmeg kann erst wieder zuhören, wenn sie hört, dass Pip ihr nicht wehtun will. Etwas Vertrautes könnte sie danach beruhigen." CR>)>)
          (<EQUAL? .STAGE 2>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Die Füchsin ist schon sehr lange allein. Sie braucht Freundlichkeit statt Forderungen." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Der rote Schal aus der Briefkastenecke würde Nutmeg wärmen. In ihrem Bau liegt auch ein Wollknäuel." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Geschenke und freundliche Worte schaffen Vertrauen. Sie muss wissen, dass sich jemand um sie kümmert." CR>)
                 (T <TELL "Der Schlüssel ist für Nutmeg Gesellschaft. Sobald sie Pip vertraut, darf er nach dem Schlüssel greifen." CR>)>)
          (<EQUAL? .STAGE 3>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Der Wagen hält neben dem zerbrochenen Spielzeug seine Räder still." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Der Wagen trägt zerbrochenes Spielzeug. Einer Puppe fehlt der Kopf." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Der Wagen wartet auf das fehlende Stück der Puppe." CR>)
                 (T <TELL "Der Puppenkopf liegt in einem der Haufen. Der Wagen sammelt verlorene Spielzeuge und gibt ihnen einen Platz." CR>)>)
          (<EQUAL? .STAGE 4>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Das Herz dreht sich, aber es braucht mehr als mechanische Kraft." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Die Spielzeuge, denen du geholfen hast, können ihm ihre Kraft leihen." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Der Schlag stockt, bis ein anderes Spielzeug seine Kraft dazugibt. Pips Gefährten tragen die Magie, die er ihnen zurückgegeben hat." CR>)
                 (T <TELL "Die Spielzeuge spenden ihre Kraft vom Boden neben dem Herzen.">
                    <COND (<OR <IN? ,TIN-SOLDIER ,WINNER> <IN? ,MUSIC-BOX ,WINNER>
                               <IN? ,DOLL-ARM ,WINNER> <IN? ,BUTTON ,WINNER>>
                           <TELL " Pip hat schon etwas Passendes dabei.">)
                          (T
                           <COND (<OR <IN? ,TIN-SOLDIER ,DISPLAY-CASE> <IN? ,MUSIC-BOX ,DISPLAY-CASE>>
                                  <TELL " Die Vitrine auf der Arbeitsplatte über der Werkzeugbank enthält Spielzeug.">)>
                           <COND (<IN? ,DOLL-ARM ,TOY-BOX>
                                  <TELL " Im Karton auf dem Dachboden liegt ein Puppenarm.">)>)>
                    <TELL CR>)>)
          (<EQUAL? .STAGE 5>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Im Arbeitszimmer hinter der offenen Uhr liegen Großvaters Pläne." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Die Zeichnung im Arbeitszimmer zeigt eine Kammer darunter. Von dort kommt das Ticken." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Das Werkstattherz ist ein riesiges Uhrwerk mit einer kleinen Aufziehöffnung aus Messing." CR>)
                 (T <TELL "Durch die offene Wanduhr auf dem Werkstattboden gelangt Pip ins Arbeitszimmer. Von dort führt eine Treppe hinunter zum Herzen, das sich mit dem Werkstattschlüssel aufziehen lässt." CR>)>)
          (<EQUAL? .STAGE 6>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Jetzt, da du den Schlüssel hast, scheint die Kuckucksuhr anders zu sein. Der Weg zum Herzen liegt dahinter." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Old Tick, die Uhr auf dem Dachboden, sprach von einem Riegel hinter sich." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Old Ticks Feder ist entspannt. Nur eine Füchsin oder ein Zinnsoldat kommt an den Riegel dahinter heran." CR>)
                 (T <TELL "Die Kuckucksuhr und Old Tick auf dem Dachboden sind verbunden. Old Tick kennt den verborgenen Riegel." CR>)>)
          (<EQUAL? .STAGE 7>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Der Nussknacker versperrt die Stufen zur Arbeitsplatte. Seine Beine stehen reglos auf der untersten Stufe." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Die Werkzeugbank im Osten ist der Weg zu Marzipans Vitrine. Der Nussknacker steht vor der Treppe." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Im Rücken des Nussknackers sitzt ein Aufziehschlüssel. Seine Beine sind so steif wie eine Feder, die zu lange stillstand." CR>)
                 (T <TELL "Der kleine Schlüssel im Rücken kann die Feder wieder spannen. Dann kann Bertrand von der Treppe weggehen." CR>)>)
          (<EQUAL? .STAGE 8>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Die Klappleiter zum Dachboden fährt nicht aus. Etwas ist verrostet." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Der Hebemechanismus ist trocken. Unter der Werkbank glänzt etwas Kupferfarbenes." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "In dem Kupferkännchen unter der Werkbank ist noch Öl." CR>)
                 (T <TELL "Die Tülle des Kupferkännchens ist dünn genug, um Öl zwischen die rostigen Gelenke zu träufeln." CR>)>)
          (<EQUAL? .STAGE 9>
           <COND (,CART-MOVED <TELL "Das eiserne Tor ist offen. Der Fuchsbau liegt östlich vom Schrottplatz." CR>)
                 (<EQUAL? ,HINT-LEVEL 1> <TELL "Jemand Kleines hat den Schlüssel genommen. Unter dem leeren Haken und draußen im Schnee sind Spuren zu sehen." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Vom Werkstattboden geht es durch die Tierklappe nach Norden in die verschneite Gasse. Ihre Fußspuren führen zum Uhrenplatz. Östlich vom Platz steht der Briefkasten." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Die Füchsin versteckt sich hinter dem Schrottplatz. Ein schwerer Wagen steht vor dem Weg zu ihrem Bau." CR>)
                 (T <TELL "Die Gasse führt nach Osten zum Uhrenplatz; von dort liegt der Schrottplatz südlich. Der Schrottwagen sperrt dort den Weg zum Fuchsbau." CR>)>)
          (T
           <TELL "Großvaters Zeichnung ist jetzt die beste Anleitung. Jedes Spielzeug, dem Pip geholfen hat, kann am Herzen stehen." CR>)>
    <RTRUE>>

; === V-EASY-TOGGLE HANDLER ===

<ROUTINE V-EASY-TOGGLE ()
    <COND (,TIMER-ACTIVE
           <SETG TIMER-ACTIVE <>>
           <DISABLE <QUEUE I-TICK>>
           <DISABLE <QUEUE I-DAWN-WARNING>>
           <TELL "Der Countdown bis zur Morgendämmerung ist ausgeschaltet. Erkunde Wrenfold in deinem eigenen Tempo. Gib erneut EINFACH ein, um den Wettlauf zu starten." CR>)
          (T
           <SETG TIMER-ACTIVE T>
           <ENABLE <QUEUE I-TICK 1>>
           <ENABLE <QUEUE I-DAWN-WARNING 25>>
           <TELL "Der Countdown bis zur Morgendämmerung läuft. Jeder Zug bringt den Morgen näher: Zieh das Herz auf, bevor die Sonne aufgeht. Gib erneut EINFACH ein, um den Countdown auszuschalten." CR>)>>

; === WORKSHOP-FLOOR OBJECT HANDLERS ===

<ROUTINE KEY-HOOK-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Der Messingschlüsselhaken an der Wand hält keinen Schlüssel.">
           <COND (<AND <IN? ,KEY-STRING ,WORKSHOP-FLOOR> <NOT <FSET? ,KEY-STRING ,TOUCHBIT>>>
                  <TELL " Nur eine ausgefranste Schnur baumelt davon.">)>
           <TELL " Der Haken selbst ist kalt – keine Spur von Magie." CR>)
           (<VERB? TAKE>
            <TELL "Der Haken sitzt fest an der Wand.">
            <COND (<AND <IN? ,KEY-STRING ,WORKSHOP-FLOOR> <NOT <FSET? ,KEY-STRING ,TOUCHBIT>>>
                   <TELL " Aber die Schnur, die daran baumelt, sieht aus, als ließe sie sich lösen.">)>
            <CRLF>)
           (<VERB? RUB>
            <TELL "Pip berührt den Haken. Er ist kalt wie eine Winterpfütze. Letzte Nacht summte er warm unter Pips Fingern, so wie es immer war, wenn der Schlüssel dort hing." CR>)
           (<VERB? SMELL>
            <TELL "Pip schnuppert am Haken. Messing, altes Öl - und, sehr schwach, etwas wildes und pelziges, wie ein Fuchs." CR>)
           (<VERB? KNOCK>
            <TELL "Pip klopft an den Haken. Ein dünner, einsamer Ton verklingt in der stillen Werkstatt." CR>)
           (<VERB? LISTEN>
            <TELL "Pip wartet auf das vertraute Summen des Schlüssels. Der Haken ist so still, dass Pip das leise Knacken der Werkstatt hören kann." CR>)>>

<ROUTINE WORKBENCH-F ()
    <COND (<VERB? EXAMINE LOOK-INSIDE LOOK-UNDER SEARCH>
           <COND (<VERB? LOOK-UNDER>
                  <TELL "Pip späht unter die Werkbank.">)
                 (T
                  <TELL "Winzige Werkzeuge und halbfertige Spielsachen bedecken die Werkbank.">)>
           <COND (<AND <EQUAL? ,HERE ,WORKSHOP-FLOOR> <IN? ,SWEEP-BROOM ,WORKSHOP-FLOOR> <NOT <FSET? ,SWEEP-BROOM ,TOUCHBIT>>>
                  <TELL " Pips Besen lehnt im Sägemehl an einem Tischbein.">)>
           <COND (<AND <EQUAL? ,HERE ,WORKSHOP-FLOOR> <IN? ,OIL-CAN ,WORKSHOP-FLOOR> <NOT <FSET? ,OIL-CAN ,TOUCHBIT>>>
                  <FCLEAR ,OIL-CAN ,INVISIBLE>
                  <THIS-IS-IT ,OIL-CAN>
                  <TELL " Darunter steht im Schatten ein winziges Ölkännchen aus Kupfer.">)
                 (<VERB? LOOK-UNDER>
                  <TELL " Sonst ist nichts darunter.">)>
           <CRLF>
           <RTRUE>)
          (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,WORKBENCH>>
           <TELL "Die Werkbankplatte ist weit über Pips Kopf. Von hier unten lässt sich nichts daraufstellen." CR>
           <RTRUE>)
          (<VERB? CLIMB CLIMB-FOO CLIMB-UP>
           <TELL "Pip klettert das geschnitzte Werkbankbein hinauf und benutzt Schubladengriffe und Holzverbindungen als Tritte. Endlich greift eine Hand die Tischplatte. Pip schwingt sich über den Rand und landet zwischen Locken aus Zedernspänen." CR>
           <GOTO ,WORKBENCH-TOP>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Klopf, klopf. Niemand antwortet, aber eine Zedernspanlocke schwebt von oben herab und landet auf Pips Mütze." CR>)
          (<VERB? SMELL>
           <TELL "Die Werkbank riecht nach Zeder, Leim und Großvaters Pfefferminzbonbons. Sie riecht nach jedem schönen Abend, an den Pip sich erinnern kann." CR>)
          (<VERB? RUB>
           <TELL "Die geschnitzten Beine sind glatt abgenutzt und haben kleine Vertiefungen, genau passend für Pips Hände und Stiefel. Großvater sagte immer, Pip klettere besser als ein Eichhörnchen." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Pip drückt mit aller Kraft. Die Werkbank ist für Pip so groß wie ein Haus und bewegt sich keinen Millimeter." CR>)>>

<ROUTINE OIL-CAN-F ()
    <COND (<AND <VERB? TAKE> <NOT <FSET? ,OIL-CAN ,TOUCHBIT>> <NOT <HELD? ,OIL-CAN>>>
        <COND (<EQUAL? <ITAKE> T> <TELL "Pip nimmt das Ölkännchen. Öl schwappt darin, und die Tülle ist dünn genug für ein rostiges Scharnier." CR>)> <RTRUE>)
       (<VERB? EXAMINE>
           <TELL "Ein winziges Ölkännchen aus Kupfer, nicht größer als Pips Daumen. Es ist ungefähr halb voll. Auf dem Etikett steht: „Tollivers Bestes – gegen Quietschen und steife Gelenke.“" CR>)
          (<VERB? SHAKE>
           <TELL "Pip schüttelt das Kännchen sanft. Darin schwappt Öl – genug für ein paar Anwendungen." CR>)
          (<VERB? SMELL>
           <TELL "Das Öl riecht warm und nussig wie geröstete Samen. Es ist der Geruch quietschender Dinge, die wieder leise werden." CR>)
          (<VERB? RUB>
           <TELL "Pip poliert das Kupfer mit einem Ärmel, bis es wie eine neue Münze glänzt. Darin erscheint ein winziges, verzerrtes Spiegelbild von Pips Gesicht." CR>)
          (<VERB? OPEN>
           <TELL "Pip dreht die kleine Kappe auf. Ein goldener Tropfen glänzt an der Tülle. Pip schraubt die Kappe wieder zu – besser das Öl für etwas Steifes und Rostiges aufheben." CR>)>>

<ROUTINE SAWDUST-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Weiches goldenes Sägemehl bedeckt die Dielen. Es riecht nach Zeder und altem Holz. An jedem anderen Abend würde Pip es zusammenfegen, doch heute gibt es Wichtigeres." CR>)
          (<VERB? TAKE>
           <TELL "Das Sägemehl rieselt durch Pips Finger. Es lässt sich nicht genug davon tragen." CR>)
          (<VERB? SMELL>
           <TELL "Pip atmet ein: Zeder, süß und scharf. Pip niest – hatschi! – und eine kleine goldene Wolke stiebt auf." CR>)
          (<VERB? KICK PLAY>
           <TELL "Pip wirbelt Sägemehl auf, und es regnet glitzernd im Lampenlicht herab. Einen Augenblick fühlt es sich wie eine gewöhnliche Nacht an." CR>)
          (<VERB? RUB SEARCH>
           <TELL "Das Sägemehl ist weich und warm unter Pips Händen. Pip findet einen verbogenen Reißnagel und einen Bleistiftspan, sonst nichts." CR>)>>

<ROUTINE PET-DOOR-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Unten in die große Werkstatttür ist eine kleine Tierklappe geschnitten. Sie hat genau die richtige Größe für einen Werkstattgnom – oder eine Spielzeugfüchsin. Mondlicht und kalte Luft dringen hindurch." CR>)
          (<VERB? OPEN>
           <TELL "Die Tierklappe schwingt frei. Sie ist gerade breit genug, dass Pip in die verschneite Nacht schlüpfen kann." CR>)
          (<VERB? PUSH>
           <TELL "Die Klappe schwingt mit einem leisen Klacken nach außen. Ein Hauch eisiger Luft und drei Schneeflocken wehen um Pips Stiefel herein." CR>)
          (<VERB? KNOCK>
           <TELL "Tock, tock. Die Klappe klappert. Niemand klopft zurück – nur der Wind." CR>)
          (<VERB? LISTEN>
           <TELL "Durch die Klappe hört Pip den Wind in der Gasse seufzen und weit entfernt das langsame Ticken des Uhrturms." CR>)>>

<ROUTINE SWEEP-BROOM-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Pips winziger Besen hat abgenutzte Borsten und einen vom Gebrauch glatten Stiel. Er war eines der ersten Dinge, die Tolliver für seinen Lehrling machte." CR>)
          (<VERB? SMELL>
           <TELL "Der Besen riecht nach Sägemehl und Stroh und ein wenig nach Großvaters Pfeife." CR>)
          (<VERB? RUB>
           <TELL "Der Stiel ist an zwei Stellen glatt abgenutzt, genau dort, wo Pips Hände ihn immer halten." CR>)
          (<VERB? SHAKE>
           <TELL "Pip schüttelt den Besen. Goldenes Sägemehl fällt wie Schnee von den Borsten." CR>)>>

<ROUTINE WT-SQUARE-LADDER-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-UP CLIMB-ON THROUGH> <DO-WALK ,P?UP> <RTRUE>)
          (<VERB? EXAMINE> <TELL "Die Leiter führt vom Uhrenplatz hinauf zu den Zinnlaternen." CR>)>>

<ROUTINE WT-FOX-TOPIC-F ()
    <COND (<AND <EQUAL? ,PRSO ,TOPIC-FOX> <VERB? EXAMINE TELL HELLO>>
           <TELL "Hier ist keine Füchsin zu sehen. Ihre Spuren führen durch den Schnee zum Schrottplatz. Hinter den Kisten liegt ihr Bau." CR>)>>

<ROUTINE WT-KEY-TOPIC-F ()
    <COND (<OR <VERB? ASK TELL> <NOT <==? ,PRSO ,TOPIC-KEY>>> <RFALSE>)
          (,KEY-WOUND <TELL "Der Schlüssel dreht sich noch im Herzen." CR>)
          (,KEY-FOUND <TELL "Pip spürt noch die Wärme des Schlüssels. Er selbst ist nicht hier." CR>)
          (T <TELL "Pip kann nach dem Schlüssel fragen. Wo er hing, ist nur eine ausgefranste Schnur geblieben." CR>)>>

<GLOBAL WT-TWIN-ANSWER <>>

<ROUTINE I-WT-TWIN ()
    <DISABLE <INT I-WT-TWIN>>
    <COND (,STUDY-ACCESS <RFALSE>)>
    <SETG WT-TWIN-ANSWER T>
    <COND (<==? ,HERE ,WORKSHOP-FLOOR ,STORAGE-LOFT>
           <TELL CR "Zweimal klopft die Wanduhr. Ein drittes, viel leiseres Klopfen kommt von hinter dem Vogel oben. Da klemmt etwas." CR>)
          (T <RFALSE>)>>

<SYNTAX LISTEN = V-WT-LISTEN>
<ROUTINE V-WT-LISTEN ()
    <COND (<==? ,HERE ,WORKSHOP-FLOOR> <PERFORM ,V?LISTEN ,CLOCK-FACE>)
          (<==? ,HERE ,STORAGE-LOFT> <PERFORM ,V?LISTEN ,OLD-TICK>)
          (<==? ,HERE ,FOX-DEN> <PERFORM ,V?LISTEN ,NUTMEG>)
          (<==? ,HERE ,WORKSHOP-HEART> <PERFORM ,V?LISTEN ,HEART-MECH>)
          (<FSET? ,WT-SCARRED-CLAMP ,TOUCHBIT>
           <TELL "Seit der Draht still ist, hört Pip, dass jedes Spielzeug ein wenig anders tickt." CR>)
          (T <TELL "Hoch über der Werkbank quietscht etwas bei jedem zweiten Ticken." CR>)>>

<ROUTINE CLOCK-FACE-F ()
    <COND (<AND <VERB? LISTEN> ,WT-TWIN-ANSWER <NOT ,STUDY-ACCESS>>
           <TELL "Tick, tick, stock. Ein Draht führt hinauf zum Riegel hinter der Dachbodenuhr. Eine kleine Pfote käme wohl heran." CR>)
          (<VERB? THROUGH CLIMB-FOO CLIMB-UP>
           <COND (,STUDY-ACCESS
                  <TELL "Pip schlüpft hinter die offene Uhr und steigt die schmale Treppe hinauf." CR>
                  <GOTO ,TOLLIVER-STUDY>)
                 (T
                  <TELL "Die Uhr liegt dicht an der Wand. Noch führt kein Weg dahinter." CR>)>
           <RTRUE>)
          (<VERB? EXAMINE>
           <TELL "Eine alte Kuckucksuhr hängt an der Werkstattwand. Sie tickt leise und gleichmäßig, ein beruhigendes Geräusch. Ihre Zeiger stehen kurz vor Mitternacht.">
           <COND (<AND ,KEY-FOUND <NOT ,STUDY-ACCESS>>
                  <TELL " Seit Pip den Schlüssel hat, scheint die Uhr dringlicher zu ticken. Vielleicht weiß ihre Zwillingsuhr auf dem Dachboden, wie man sie öffnet.">)>
           <COND (,STUDY-ACCESS
                  <TELL " Die Uhr ist aufgeschwungen und gibt eine schmale Treppe ins Arbeitszimmer frei.">)>
           <TELL CR>)
          (<VERB? LISTEN>
           <TELL "Pip legt ein Ohr an die Uhr. Tick, tick, tick – gleichmäßig wie ein Herzschlag. Darunter klingt ein anderer Rhythmus, tiefer und ferner, wie ein zweites Herz unter der Werkstatt." CR>)
          (<VERB? KNOCK>
           <COND (,STUDY-ACCESS
                  <TELL "Pip klopft an das offene Uhrgehäuse. Der Klang hallt die schmale Treppe dahinter hinauf." CR>)
                 (T
                  <TELL "Tock, tock. Das Gehäuse klingt seltsam hohl, als wäre hinter der Wand ein leerer Raum. Die kleine Kuckuckstür bleibt geschlossen." CR>)>)
          (<VERB? PUSH MOVE OPEN>
           <COND (,STUDY-ACCESS
                  <TELL "Die Uhr ist bereits aufgeschwungen. Eine schmale Treppe führt ins Arbeitszimmer." CR>)
                 (T
                  <TELL "Pip drückt und zieht, aber die Uhr sitzt fest an der Wand. Irgendetwas muss sie verschlossen halten." CR>)>)
          (<VERB? RUB>
           <TELL "In das Holz sind winzige Eichenblätter geschnitzt. Pips Finger finden dazwischen ein kleines Zahnrad – Großvaters Zeichen." CR>)
          (<VERB? WIND SPIN>
           <TELL "Diese Uhr tickt von selbst; Pip findet keine Aufziehöffnung. Ihre Zwillingsuhr auf dem Dachboden hat eine." CR>)>>

<ROUTINE KEY-STRING-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein ausgefranstes Stück Schnur, an dem einst der Werkstattschlüssel hing. Die Enden sind zerbissen – offenbar von kleinen, scharfen Zähnen." CR>)
          (<VERB? SMELL>
           <TELL "Pip schnuppert an der Schnur. Sie riecht nach Schnee und etwas Wildem, Pelzigem. Bestimmt ein Fuchs." CR>)
          (<VERB? RUB>
           <TELL "Pip zieht die Schnur zwischen zwei Fingern hindurch. Das zerbissene Ende ist noch ein wenig feucht." CR>)>>

<ROUTINE LOFT-LADDER-F ()
    <COND (<VERB? CLIMB CLIMB-FOO CLIMB-UP>
           <COND (,LADDER-OILED
                  <TELL "Pip fährt die Klappleiter aus und steigt auf ihren breiten Holzsprossen zum Dachboden hinauf." CR>
                  <GOTO ,STORAGE-LOFT>)
                 (T
                  <TELL "Die Leiter lässt sich nicht ausfahren. Ihr rostiger Hebemechanismus braucht zuerst Öl." CR>)>
           <RTRUE>)
          (<VERB? OIL> <V-OIL>)
          (<VERB? EXAMINE>
           <COND (,LADDER-OILED
                  <TELL "Eine hölzerne Klappleiter mit breiten, für Pip passenden Sprossen. Seit ihr Mechanismus geölt ist, fährt sie leicht an der Kuckucksuhr vorbei zum Dachboden hinauf." CR>)
                  (T
                   <TELL "Die Leiter liegt zusammengeklappt unter der Kuckucksuhr an der Wand. Ihr Hebemechanismus ist fest verrostet. Ein Tropfen Öl könnte ihn lösen." CR>)>)
          (<VERB? PUSH MOVE>
           <COND (,LADDER-OILED
                  <TELL "Die Leiter schwingt so leicht auf und ab wie eine Tür. Sie kann nun bestiegen werden." CR>)
                 (T
                  <TELL "Die Leiter ruckelt und knarrt, doch der verrostete Mechanismus hält sie fest an der Wand." CR>)>)
          (<VERB? KNOCK RUB>
           <TELL "Die breiten Sprossen sind aus guter Eiche, warm und glatt. Großvater baute sie breit genug, dass ein Gnom mit beiden Stiefeln darauf stehen kann." CR>)>>

<ROUTINE LADDER-MECH-F ()
    <COND (<VERB? OIL> <V-OIL>)
          (<VERB? EXAMINE>
           <COND (,LADDER-OILED
                  <TELL "Der eiserne Hebemechanismus ist nun gut geölt. Er bewegt sich frei und lässt die Dachbodenleiter ausfahren." CR>)
                 (T
                  <TELL "Der eiserne Hebemechanismus ist völlig festgerostet. Er braucht dringend Öl." CR>)>
           <RTRUE>)
          (<VERB? TURN>
           <COND (,LADDER-OILED
                  <TELL "Der Mechanismus dreht sich leicht unter Pips Händen. Die Klappleiter fährt zum Dachboden hinauf." CR>)
                 (T
                  <TELL "Pip stemmt sich gegen den Mechanismus, aber er ist festgerostet. Das Eisen braucht zuerst Öl." CR>)>
           <RTRUE>)
          (<VERB? RUB>
           <COND (,LADDER-OILED <TELL "Das Eisen ist nun glatt und glänzend vom Öl. Pip wischt die Finger an der Schürze ab." CR>)
                 (T <TELL "Rostflocken lösen sich unter Pips Fingern, orange wie Karottenschalen." CR>)>)
          (<VERB? KICK KNOCK>
           <COND (,LADDER-OILED <TELL "Klang! Der Mechanismus klingt wie eine kleine Glocke und funktioniert weiter einwandfrei." CR>)
                 (T <TELL "Klang! Ein Rostregen fällt herab, aber der Mechanismus bleibt stecken. Er braucht Öl, keine Tritte." CR>)>)>>

; === TOOL-BENCH OBJECT HANDLERS ===

"What Pip can show a toy to ask about Grandfather Tolliver: his name, his
coat, and the pages in his handwriting."

<ROUTINE TOLLIVER-TOPIC? (OBJ)
    <OR <EQUAL? .OBJ ,TOPIC-TOLLIVER ,TOLLIVER-COAT ,LETTER>
        <EQUAL? .OBJ ,TOLLIVER-JOURNAL ,STUDY-JOURNAL>>>

<ROUTINE BERTRAND-F ()
    <COND (<VERB? PLAY>
           <COND (,BERTRAND-WOUND
                  <TELL "„Spielen? Ein Kapitän ist im Dienst!“, sagt Bertrand. Dann marschiert er doch drei zackige Schritte auf der Bank auf und ab, um Pip zu zeigen, wie es geht." CR>)
                 (T <TELL "Pip versucht, Soldaten zu spielen, aber der erstarrte Kapitän kann nicht einmal blinzeln. Er muss zuerst aufgezogen werden." CR>)>)
          (<VERB? WIND> <V-WIND>)
          (<VERB? EXAMINE>
           <COND (,BERTRAND-WOUND
                  <TELL "Kapitän Bertrand von der Nussknackerbrigade steht stramm und strahlt vor Selbstbewusstsein. Sein nun wieder beweglicher Kiefer ist zu einem Ausdruck geschlossen, den er vermutlich für würdevoll hält. Der Weg zur Arbeitsplatte ist frei." CR>)
                 (T
                  <TELL "Ein bemalter hölzerner Nussknacker steht mitten im Schritt erstarrt, einen Fuß in der Luft. Sein Kiefer ist fest geschlossen; ob zur Grimasse oder zum Lächeln, lässt sich schwer sagen.">
                  <COND (<IN? ,BERTRAND-KEY ,TOOL-BENCH>
                         <TELL " In seinem Rücken steckt ein winziger Aufziehschlüssel aus Messing.">)
                        (T
                         <TELL " Die Aufziehöffnung in seinem Rücken ist leer.">)>
                  <CRLF>)>)
          (<VERB? PUSH>
           <COND (,BERTRAND-WOUND
                  <TELL "Kapitän Bertrand lässt sich nur ungern schieben. Er sieht Pip streng an, tritt aber trotzdem zur Seite." CR>)
                 (T
                  <TELL "Bertrand ist viel zu schwer, um ihn wegzuschieben. Außerdem würde Pip niemals unhöflich zu einem Nussknacker sein." CR>)>)
          (<VERB? TALK-TO ASK TELL>
           <COND (,BERTRAND-WOUND
                  <COND (<OR <EQUAL? ,PRSI ,WORKSHOP-KEY ,TOPIC-KEY> <EQUAL? ,PRSI ,KEY-HOOK ,KEY-STRING>>
                         <TELL "„Der Schlüssel des Meisters? Er fehlt am Haken, das habe ich bemerkt. Höchst ungewöhnlich. Ich hätte selbst nachgeforscht, aber ...“ Er deutet auf seine Holzbeine. „Meine Beweglichkeit ist leider eingeschränkt.“" CR>)
                        (<EQUAL? ,PRSI ,BERTRAND-KEY>
                         <TELL "„Mein Aufziehschlüssel! Bewahre ihn gut auf, kleiner Lehrling. Ein Kapitän ist nur so gut wie seine Feder, und Großvater ist nicht hier, um mich um sechs aufzuziehen.“" CR>)
                        (<EQUAL? ,PRSI ,HEART-MECH ,TOPIC-WORKSHOP-HEART>
                         <TELL "„Das Herz braucht Gesellschaft, wenn es schlägt“, sagt Bertrand. „Großvater stellte immer ein Spielzeug daneben, nachdem er es aufgezogen hatte.“" CR>)
                        (<TOLLIVER-TOPIC? ,PRSI>
                         <TELL "„Der Großvater? Der beste Spielzeugmacher in drei Landkreisen. Er hat mich jeden Abend um sechs selbst aufgezogen.“ Seine Stimme wird weicher. „Heute ist er nicht heruntergekommen. Ich mache mir ... Sorgen.“" CR>)
                        (T
                         <TELL "„Ich bin Kapitän Bertrand von der Nussknackerbrigade. Nenne dein Anliegen, kleiner Lehrling.“ Er salutiert und neigt dann seinen bemalten Hut zu den gestapelten Büchern. „Die Arbeitsplatte steht zur Inspektion offen.“" CR>)>)
                  (T
                   <TELL "Sein bemalter Mund bleibt fest geschlossen. Er sieht aus, als hätte er viel zu sagen, wenn ihn nur jemand aufzöge." CR>)>)
          (<VERB? KNOCK>
           <COND (,BERTRAND-WOUND
                  <TELL "Pip klopft höflich an Bertrands hölzerne Brust. „Herein!“, bellt er, dann sieht er verwirrt aus. „Nein, Moment. So funktionieren Brustkörbe nicht.“" CR>)
                 (T
                  <TELL "Pip klopft an die Brust des Nussknackers. Tock, tock – massives Holz. Seine gemalten Augen blinzeln nicht einmal." CR>)>)
          (<VERB? RUB>
           <COND (,BERTRAND-WOUND
                  <TELL "Pip richtet Bertrands bemalten Mantel. „Danke, Lehrling“, sagt er steif. „Ein Kapitän muss im Dienst tadellos aussehen.“" CR>)
                 (T
                  <TELL "Bertrands Farbe ist kühl und glänzend. Sein Holzarm steckt in einem unvollendeten Gruß fest." CR>)>)
          (<VERB? KISS>
           <COND (,BERTRAND-WOUND
                  <TELL "Pip küsst Bertrands bemalte Wange. Sein Gesicht wird, wenn möglich, noch röter. „Höchst ungewöhnlich“, murmelt er, doch sein Schnurrbart zuckt vor Vergnügen." CR>)
                 (T
                  <TELL "Pip küsst den erstarrten Nussknacker auf die bemalte Wange. Nichts geschieht. Küsse wirken in Geschichten, aber Nussknacker müssen aufgezogen werden." CR>)>)
          (<VERB? KICK ATTACK>
           <TELL "Pip würde niemals ein Spielzeug treten, nicht einmal ein aufgeblasenes. Großvater sagt immer, Spielzeuge seien zum Liebhaben da, nicht zum Schlagen." CR>)>>

<ROUTINE BERTRAND-KEY-F ()
    <COND (<VERB? SPIN>
           <COND (<AND <EQUAL? ,HERE ,TOOL-BENCH> <IN? ,BERTRAND ,TOOL-BENCH>> <PERFORM ,V?WIND ,BERTRAND>)
                 (T <TELL "Pip dreht den Schlüssel zwischen zwei Fingern. Seine eckige Spitze passt in die Öffnung an Bertrands Rücken." CR>)>)
          (<VERB? EXAMINE>
           <COND (<IN? ,BERTRAND-KEY ,TOOL-BENCH>
                  <TELL "Ein winziger Aufziehschlüssel aus Messing ragt aus dem Rücken des Nussknackers. Seine kleinen Flügel passen zu Pips Fingern; einmal ordentlich aufziehen würde den Kapitän wecken." CR>)
                  (T
                   <TELL "Ein winziger Aufziehschlüssel aus Messing. Er hat genau die richtige Größe für einen Nussknacker – oder ein anderes mechanisches Spielzeug." CR>)>)
          (<VERB? RUB>
           <TELL "Die kleinen Messingflügel sind glatt und warm, poliert von Großvaters Fingern, die Bertrand jahrelang jeden Abend um sechs aufzogen." CR>)>>

<ROUTINE VARNISH-POT-F ()
    <COND (<VERB? EXAMINE LOOK-INSIDE>
           <TELL "Ein offener Lacktopf. Sein Inhalt ist dick und klebrig geworden und taugt nicht mehr für feine Arbeit. Der Geruch ist schwach süßlich und chemisch." CR>)
          (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,VARNISH-POT>>
           <TELL "Was in diesen klebrigen Lack fällt, käme nie wieder sauber heraus. Pip überlegt es sich anders." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Pip schnuppert und rümpft unwillkürlich die Nase. Der Lack riecht zugleich süß und scharf, nach verbranntem Zucker und Kiefern." CR>)
          (<VERB? RUB>
           <TELL "Pip tupft mit einem Finger auf die Oberfläche. Ein langer klebriger Faden bleibt daran hängen. Igitt! Pip wischt ihn an der Bank ab." CR>)>>

<ROUTINE TOOL-RACK-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Großvater hat für jedes Werkzeug eine Kerbe geschnitten.">
           <COND (<AND <IN? ,TOY-CHISELS ,TOOL-BENCH> <FSET? ,TOY-CHISELS ,NDESCBIT>> <TELL " Winzige Meißel hängen in einer Reihe.">)>
           <COND (<AND <IN? ,TOY-FILES ,TOOL-BENCH> <FSET? ,TOY-FILES ,NDESCBIT>> <TELL " Die Nadelfeilen teilen sich eine Kerbe.">)>
           <COND (<AND <IN? ,DETAIL-HAMMER ,TOOL-BENCH> <FSET? ,DETAIL-HAMMER ,NDESCBIT>> <TELL " Ein Juwelierhammer hängt an seinem Kopf.">)>
           <TELL " Unter dem Gestell steht ein offener Lacktopf." CR>)
          (<VERB? KNOCK MOVE>
           <TELL "Pip klopft an das Gestell. Die winzigen Werkzeuge schwingen und klingen aneinander wie kleine silberne Glocken." CR>)
          (<VERB? RUB>
           <TELL "Jede Kerbe ist mit Großvaters winziger Bleistiftschrift beschriftet, damit jedes Werkzeug immer an seinen Platz zurückfindet." CR>)>>

<ROUTINE MAKESHIFT-STEPS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Eine niedrige Versandkiste bildet die erste Stufe. Von dort erreicht Pip die Sitzfläche eines alten Stuhls und kann dann über drei flach an seiner Lehne gestapelte Reparaturbücher steigen. Die letzte Stufe führt sicher und ohne Überhang zur Arbeitsplatte.">
           <COND (<NOT ,BERTRAND-WOUND>
                  <TELL " Der erstarrte Nussknacker steht mitten auf dem Stuhlsitz.">)>
           <CRLF>
           <RTRUE>)
          (<VERB? CLIMB CLIMB-FOO CLIMB-UP>
           <COND (,BERTRAND-WOUND
                  <TELL "Pip steigt von der Kiste auf den Stuhl, klettert vorsichtig über die breiten Bücher und zieht sich auf die Arbeitsplatte hinauf." CR>
                  <GOTO ,COUNTERTOP>)
                 (T
                  <TELL "Kapitän Bertrands erstarrte Holzstiefel versperren den Stuhlsitz. Pip erreicht die Bücher erst, wenn er sich bewegt." CR>)>
           <RTRUE>)
          (<VERB? PUSH MOVE>
           <TELL "Pip lehnt sich gegen die Kiste. Sie wackelt kein bisschen. Großvater hat diese Stufen für die Ewigkeit gebaut." CR>)
          (<VERB? SMELL>
           <TELL "Die alten Reparaturbücher riechen nach Leder und Staub, die Kiste nach den Äpfeln, die einst darin lagen." CR>)>>
; === WORKBENCH TOP OBJECT HANDLERS ===

<ROUTINE REPAIR-BOOK-F ()
    <COND (<VERB? EXAMINE>
           <COND (,REPAIR-BOOK-OPEN
                  <TELL "Das offene Buch zeigt eine winzige Werkstatt aus Papier: Zahnräder, Treppen, Bänke und Türen sind ineinander gefaltet. Eine Maus mit einer Ölkanne steht neben einem eingezeichneten Pfad, der zu einem zweiten Herzen unter dem Boden führt." CR>)
                 (T
                  <TELL "Ein riesiges grünes Lederbuch mit abgewetzten Messingecken. Großvater Tolliver hat ein winziges Zahnrad und einen Pinsel in den Deckel geprägt. Pip hat gesehen, wie er Reparaturen darin skizzierte, es aber noch nie allein geöffnet." CR>)>
           <RTRUE>)
          (<AND <VERB? READ LOOK-INSIDE> ,REPAIR-BOOK-OPEN>
           <TELL "Pip liest die Randnotiz noch einmal. Neben der Maus mit der Ölkanne hat Großvater geschrieben: „Wenn die Werkstatt ihren Weg verliert, folge dem Ticken unter dem Ticken.“" CR>
           <RTRUE>)
          (<VERB? OPEN READ LOOK-INSIDE>
           <COND (,REPAIR-BOOK-OPEN
                  <TELL "Das Reparaturbuch liegt bereits aufgeschlagen da und zeigt Tollivers Papierwerkstatt." CR>)
                 (T
                  <TELL "Pip stemmt beide Stiefel gegen das Buch und drückt. Der Holzdeckel öffnet sich mit einem Hauch Zedernstaub. Die Seiten richten sich auf und bilden kleine Zahnräder und Treppen aus Papier. Am Rand hat Großvater eine Maus gezeichnet, nicht größer als Pip, die eine Ölkanne wie eine Laterne hochhält. Darunter steht: „Wenn die Werkstatt ihren Weg verliert, folge dem Ticken unter dem Ticken.“" CR>
                  <SETG REPAIR-BOOK-OPEN T>
                  <FSET ,REPAIR-BOOK ,OPENBIT>
                  <SCORE-UPD 2>)>
           <RTRUE>)
          (<VERB? CLOSE>
           <COND (,REPAIR-BOOK-OPEN
                  <TELL "Pip senkt den schweren Deckel. Die Papierwerkstatt faltet sich still zwischen den Seiten zusammen." CR>
                  <SETG REPAIR-BOOK-OPEN <>>
                  <FCLEAR ,REPAIR-BOOK ,OPENBIT>)
                 (T
                  <TELL "Das Reparaturbuch ist bereits geschlossen." CR>)>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Das Buch riecht nach altem Leder, Zedernstaub und Bleistiftspänen, genau wie Großvaters Ärmel." CR>)
          (<VERB? RUB>
           <TELL "Pip fährt dem winzigen Zahnrad und Pinsel nach, die in den Deckel geprägt sind. Das Leder ist weich und warm wie ein viel getragener Stiefel." CR>)
          (<VERB? KNOCK>
           <TELL "Bumm, bumm. Der schwere Deckel dröhnt wie eine Trommel. Das Buch ist eine sehr ernste Angelegenheit." CR>)>>

<ROUTINE HALF-FINISHED-TOYS-F ()
    <COND (<VERB? EXAMINE LOOK-INSIDE>
           <TELL "Pip läuft zwischen den unvollendeten Erfindungen des Großvaters: ein Segelboot, das auf seinen Mast wartet, ein Zug mit vorsichtigen roten Rädern und eine Holzente, deren fehlendes Rad es geneigt lässt, als ob es zuhören würde. Nichts hier wird weggeworfen. Alles wartet darauf, dass Tolliver zurückkehrt." CR>
           <RTRUE>)
          (<VERB? PLAY>
           <TELL "Pip lässt den Zug eine kleine Runde drehen und die Ente hinterherwatscheln. „Tschu-tschu! Quak!“ Die Spielzeuge wachen nicht auf, doch Pip fühlt sich ein wenig mutiger." CR>)
          (<VERB? RUB>
           <TELL "Das unfertige Holz ist immer noch rau und wartet auf Großvaters Sandpapier." CR>)>>
; === COUNTERTOP OBJECT HANDLERS ===

<ROUTINE MARZIPAN-F ()
    <COND (<VERB? PLAY>
           <TELL "Marzipan klatscht mit ihren weichen Händen und spielt mit Pip ein Klatschspiel. Sie hält den Takt genau und kichert jedes Mal, wenn Pip ihn verpasst." CR>)
          (<VERB? EXAMINE>
           <COND (,MARZIPAN-BUTTON
                  <TELL "Die Stoffpuppe Marzipan hat nun beide Knopfaugen. Sie passen nicht zusammen, doch das macht ihren Ausdruck irgendwie wärmer. Leise summt sie eine Melodie voller Geheimnisse." CR>)
                 (T
                  <TELL "Eine Stoffpuppe mit einem Knopfauge und einem gestickten Lächeln. Ihr Stoff ist stellenweise geflickt, aber sorgfältig ausgebessert – Tollivers Handarbeit. Sie summt eine sanfte, verspielte Melodie.">
                  <COND (<AND <IN? ,BUTTON ,COUNTERTOP> <NOT <FSET? ,BUTTON ,TOUCHBIT>>> <TELL " An ihrem Fuß liegt ein Ersatzknopf.">)>
                  <CRLF>)>)
          (<VERB? ASK TELL>
           <COND (<TOLLIVER-TOPIC? ,PRSI>
                  <TELL "„Großvater hat mir das Lied beigebracht“, sagt Marzipan. „Er summte es, wenn er mir die Flicken aufnähte.“" CR>)
                 (,MARZIPAN-BUTTON
                  <COND (<EQUAL? ,PRSI ,NUTMEG ,TOPIC-FOX ,FOOTPRINTS>
                         <TELL "Marzipan singt: „Füchslein, Füchslein, ganz allein, / frierst im Schnee und kalten Stein. / Schenk ihr etwas Warmes, Rot, / dann vertraut sie dir in Not.“" CR>)
                        (<OR <EQUAL? ,PRSI ,WORKSHOP-KEY ,TOPIC-KEY> <EQUAL? ,PRSI ,KEY-HOOK ,KEY-STRING>>
                         <TELL "Sie neigt den Kopf und singt: „Der Schlüssel tickt und schlug einst hier, / der Fuchs nahm ihn mit durch die Tür. / Dort weht der kalte Winterwind, / dort suche, wo die Spuren sind.“" CR>)
                        (T
                         <TELL "Marzipan sieht dich nun mit beiden Augen an und singt: „Hinter der Uhr, die tickt und tickt, / liegt eine Tür, die niemand schließt. / Nur eine kleine Pfote passt / zum Riegel, wenn du Hilfe hast.“" CR>)>)
                  (T
                   <TELL "Marzipan neigt den Kopf und singt: „Fuchspfoten sprangen fort im Schnee, / durch die Tür und auf den Weg. / Den Schlüssel am Hals, das Herz so schwer, / bei kaputtem Spielzeug such sie her.“" CR>)>)
          (<VERB? LISTEN>
           <TELL "Pip lauscht aus nächster Nähe. Marzipans Summen hat keine Worte, doch es steigt und fällt wie Schnee vor einem Fenster. Ab und zu späht sie zu Pip, um zu sehen, ob Pip noch zuhört." CR>)
          (<VERB? RUB SQUEEZE>
           <TELL "Pip umarmt Marzipan. Sie ist weich und schlaff und riecht nach Lavendel. Ihr Summen wird ein wenig wärmer." CR>)
          (<VERB? KISS>
           <TELL "Pip küsst Marzipans geflickte Wange. Sie kichert – ein winziges Geräusch wie ein rollender Fingerhut – und verbirgt ihr gesticktes Lächeln hinter einer Hand." CR>)
          (<VERB? KICK ATTACK>
           <TELL "Pip würde Marzipan nie wehtun. Sie ist eines von Großvaters liebsten Spielsachen." CR>)>>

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
                         <TELL " Durch das Glas siehst du">
                         <COND (<IN? ,TIN-SOLDIER ,DISPLAY-CASE> <TELL " einen Zinnsoldaten">)>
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
           <TELL "Pip wischt mit dem Ärmel einen Streifen im Staub frei. Nun ist der Ärmel staubig und das Glas glänzt." CR>)>>

<ROUTINE TIN-SOLDIER-F ()
    <COND (<VERB? PLACE-HEART> <V-PLACE-HEART>)
          (<VERB? EXAMINE>
           <TELL "Ein tapferer Zinnsoldat, in leuchtendem Rot und Blau bemalt. Auf seinem Bajonett ist ein Rostfleck, aber seine gemalten Augen sind ruhig. Er steht aufmerksam da, als ob er auf Befehle warten würde." CR>)
          (<AND <VERB? PLAY RUB KNOCK> <IN? ,TIN-SOLDIER ,DISPLAY-CASE> <NOT <FSET? ,DISPLAY-CASE ,OPENBIT>>>
           <TELL "Der Zinnsoldat steht hinter dem Glas. Pips Finger quietschen nur an der Vorderseite der Vitrine." CR>)
          (<VERB? PLAY>
           <TELL "„Links, rechts, links, rechts!“ Pip lässt den Zinnsoldaten über die Arbeitsplatte marschieren. Er ist schwerer, als er aussieht, und steht sehr sicher auf den Füßen." CR>)
          (<VERB? RUB>
           <TELL "Pip reibt die Roststelle am Bajonett. Sie geht nicht ab, aber das Zinn wird in Pips Händen schnell warm." CR>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an den Zinnhut des Soldaten. Ting! Es klingt hell und mutig, wie ein winziges Horn." CR>)>>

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
                   <TELL "Eine kleine silberne Musikbox mit einer winzigen Kurbel an der Seite. Sie würde wohl eine Melodie spielen, wenn sie aufgezogen wäre." CR>)>)
          (<AND <VERB? LISTEN RUB> <IN? ,MUSIC-BOX ,DISPLAY-CASE> <NOT <FSET? ,DISPLAY-CASE ,OPENBIT>>>
           <TELL "Die Spieldose steht still hinter dem Glas. Pip drückt die Nase an die Vitrine, kann die Dose aber nicht berühren." CR>)
          (<VERB? LISTEN>
           <COND (<AND <IN? ,MUSIC-BOX ,WORKSHOP-HEART> <NOT <FSET? ,MUSIC-BOX ,TAKEBIT>>>
                  <TELL "Das Schlaflied spielt weiter und weiter und hält mit dem großen Herzen den Takt." CR>)
                 (,MUSIC-BOX-PLAYED
                  <TELL "Die Melodie hat aufgehört, aber Pip kann sie immer noch summen. Großvaters Schlaflied ist schwer zu vergessen." CR>)
                 (T
                  <TELL "Pip hält den Kasten an ein Ohr. Stille -- aber irgendwo drinnen wartet eine kleine Feder darauf zu singen." CR>)>)
          (<VERB? RUB>
           <TELL "Pip poliert den silbernen Deckel. Unter dem Staub erscheinen winzige eingravierte Schneeflocken." CR>)>>

<ROUTINE SHOP-WINDOW-F ()
    <COND (<VERB? EXAMINE LOOK-THROUGH>
           <TELL "Durch das frostige Schaufenster kann Pip die schneebedeckte Straße draußen sehen. Das Zifferblatt des Uhrturms ist blass im Mondlicht und der Schnee ist tiefer als Pip hoch.">
           <COND (<L? ,TICK-COUNT 31>
                  <TELL " Der Himmel ist jetzt merklich heller. Die Morgendämmerung nähert sich.">)>
           <TELL CR>)
          (<VERB? RUB>
           <TELL "Pip reibt mit seinem Ärmel ein rundes Guckloch in den Frost. Draußen driften die Schneeflocken so langsam an den Straßenlaternen vorbei wie Federn." CR>)
          (<VERB? KNOCK>
           <TELL "Klopfen, Klopfen, Klopfen. Das kalte Glas klappert ein wenig in seinem Rahmen. Auf der Straße schaut niemand nach oben." CR>)
          (<VERB? OPEN>
           <TELL "Das Fenster ist zugemalt und viel zu groß für Pip. Der Weg nach draußen führt durch die kleine Klappe in der Werkstatttür." CR>)>>

<ROUTINE TOY-BUTTON-F ()
    <COND (<VERB? GIVE-TO> <V-GIVE-TO>)
          (<VERB? PLACE-HEART> <V-PLACE-HEART>)
          (<VERB? EXAMINE>
           <TELL "Ein schwarzer Ersatzknopf, genau richtig für das fehlende Auge einer Puppe. Er ist glatt und leicht warm, als hätte ihn jemand in der Hand gehalten." CR>)
          (<VERB? RUB>
           <TELL "Pip reibt den Knopf, bis er glänzt. Darin sieht Pip ein winziges rundes Spiegelbild – und hinter sich das eine Auge der Stoffpuppe, das hoffnungsvoll zusieht." CR>)
          (<VERB? SPIN>
           <TELL "Pip dreht den Knopf auf der Arbeitsplatte. Er wirbelt wie ein winziger Kreisel, wackelt und fällt mit einem Klicken um." CR>)>>

; === STORAGE-LOFT OBJECT HANDLERS ===

<ROUTINE RELEASE-STUDY-LATCH ()
    <COND (,STUDY-ACCESS <RFALSE>)
          (<G? ,NUTMEG-TRUST 0>
           <TELL "Plötzlich tritt Nutmeg aus dem Schatten. „Ich kann ihn erreichen“, sagt sie leise. „Ich kenne den Weg. Ich bin dem alten Mann einmal gefolgt, als er nach oben ging.“ Sie schlüpft hinter Old Tick und greift nach einem versteckten Riegel. Von unten antwortet ein leises Klicken. „Die andere Uhr“, flüstert sie. „Auf dem Werkstattboden. Sie ist aufgeschwungen. Dahinter liegt die Treppe zum Arbeitszimmer. Dort ist er hingegangen.“" CR>
           <SETG STUDY-ACCESS T>
           <SCORE-UPD 5> <RTRUE>)
          (<AND <EQUAL? ,NUTMEG-TRUST -1>
                <IN? ,TIN-SOLDIER ,WINNER>>
           <TELL "Ohne Nutmegs Hilfe improvisiert Pip. Das Bajonett des Zinnsoldats greift den Riegel hinter Old Tick. Ein Klick antwortet aus der Werkstatt unten: Die andere Uhr ist aufgeschwenkt und enthüllt die Treppe zum Arbeitszimmer." CR>
           <SETG STUDY-ACCESS T>
           <SCORE-UPD 5> <RTRUE>)>>

<ROUTINE OLD-TICK-F ()
    <COND (<VERB? PLAY>
           <COND (,OLD-TICK-HEARD
                  <TELL "Pip spielt mit dem kleinen Holzvogel Kuckuck. Er springt heraus, ruft „Kuckuck!“ und verschwindet wieder, sichtlich zufrieden mit sich." CR>)
                 (T <TELL "Pip kitzelt die geschnitzten Blätter der Uhr, aber nichts geschieht. Die alte Uhr muss erst aufgezogen werden, bevor sie spielen kann." CR>)>)
          (<VERB? OPEN PUSH>
           <COND (,STUDY-ACCESS <TELL "Der Riegel ist angehoben. Hinter der anderen Uhr unten steht der Zugang zum Arbeitszimmer offen." CR>)
                 (<AND ,OLD-TICK-HEARD <RELEASE-STUDY-LATCH>> <RTRUE>)
                 (<NOT ,OLD-TICK-HEARD> <TELL "Der Vogel schläft hinter seiner Tür. Zieh Old Tick auf, um ihn zu wecken." CR>)
                 (T <TELL "Pip schiebt eine Hand hinter die Uhr. Der Spalt ist zu schmal, um den Riegel zu erreichen. Eine kleine Fuchspfote könnte hineinpassen." CR>)>)
          (<VERB? WIND SPIN> <V-WIND>)
          (<VERB? EXAMINE>
           <COND (,OLD-TICK-HEARD
                  <TELL "Die alte Kuckucksuhr ist nun wach. Ihre Zeiger bewegen sich gleichmäßig, und der kleine Holzvogel späht mit leuchtenden aufgemalten Augen aus seiner Tür. Er wirkt sehr alt und sehr geduldig." CR>)
                 (T
                  <TELL "Eine alte Kuckucksuhr, der Zwilling der Uhr unten. Sie ist staubig und still, ihre Zeiger stehen auf fünf vor Mitternacht. Seltsam – sie scheint darauf zu warten, dass Pip etwas tut." CR>)>)
           (<VERB? ASK TELL>
            <COND (<AND ,OLD-TICK-HEARD
                        <TOLLIVER-TOPIC? ,PRSI>>
                   <TELL "Old Ticks Holzvogel neigt den Kopf. „Der Spielzeugmacher? Ach. Er besuchte mich jede Nacht um Mitternacht. Zog mich sorgsam auf, immer mit diesem kleinen Lächeln. Er sagte, ich sei sein ältester Freund. In der Nacht, als er verschwand, kam er früher als sonst. Er war besorgt: Der Schlüssel verliere seine Kraft, und er müsse das Herz selbst reparieren. Er nahm nichts mit. Nicht seinen Mantel. Nicht seinen Tee. Seither habe ich ihn nicht gesehen.“" CR>)
                  (<AND ,OLD-TICK-HEARD <NOT ,STUDY-ACCESS>>
                   <TELL "Old Ticks Vogel beugt sich heraus. „Noch ein wenig aufziehen, Pip. Mein Riegel klemmt, und meine Fuchsfreundin muss meinen Ruf hören. Zieh mich noch einmal auf, wenn du ihr Vertrauen gewonnen hast.“" CR>)
                  (,OLD-TICK-HEARD
                   <TELL "Old Ticks Holzvogel erscheint. „Die Antworten, die du suchst, stecken schon in deinen Taschen, Kleiner. Der Schlüssel, die Freunde, das Herz – du hast alles, was du brauchst. Nun benutze es.“" CR>)
                  (T
                   <TELL "Die Uhr bleibt still. Sie scheint auf eine etwas ... mechanischere Art von Aufmerksamkeit zu warten." CR>)>)
          (<VERB? LISTEN>
           <COND (,OLD-TICK-HEARD
                  <TELL "Pip lauscht. Die Uhr tickt tief und voll, fast wie ein Herzschlag. Darunter klingt das ferne Echo eines anderen Mechanismus, irgendwo weiter unten." CR>)
                 (T
                  <TELL "Pip legt ein Ohr an die alte Uhr. Stille. Aber dann – war da ein leises Ticken? Schwer zu sagen. Die Uhr muss offenbar aufgezogen werden, bevor sie spricht." CR>)>)
          (<VERB? KNOCK>
           <COND (,OLD-TICK-HEARD
                  <TELL "Pip klopft. Die kleine Tür springt auf, und der Holzvogel späht heraus. „Wer ist da?“, fragt er. „Ach, du bist es. Komm herein – oder lieber doch nicht. Hier ist kein Platz.“" CR>)
                 (T
                  <TELL "Tock, tock. Die kleine Vogeltür klappert, bleibt aber geschlossen. Der Vogel darin schläft wohl tief und fest." CR>)>)
          (<VERB? RUB>
           <TELL "Pip wischt den Staub vom Zifferblatt. Darunter sind die Zahlen golden gemalt, und neben der Zwölf ist ein winziger Fuchs geschnitzt." CR>)>>

<ROUTINE TOY-BOX-F ()
    <COND (<VERB? EXAMINE>
           <COND (<AND <IN? ,TOLLIVER-JOURNAL ,STORAGE-LOFT> <NOT <FSET? ,TOLLIVER-JOURNAL ,TOUCHBIT>>> <TELL "Ein ledernes Tagebuch liegt neben dem Karton. ">)>
           <COND (<FSET? ,TOY-BOX ,OPENBIT>
                  <TELL "Ein staubiger Karton mit der Aufschrift „Kaputt – zur Reparatur“.">
                  <COND (<IN? ,DOLL-ARM ,TOY-BOX>
                         <TELL " Im Inneren liegt ein Porzellanpuppenarm unter anderen zerbrochenen Stücken.">)>
                  <TELL CR>)
                 (T
                  <TELL "Ein staubiger Karton mit der Aufschrift „Kaputt – zur Reparatur“. Die Klappen sind geschlossen." CR>)>)
           (<AND <VERB? OPEN>
                 <NOT <FSET? ,TOY-BOX ,OPENBIT>>>
            <TELL "Pip öffnet den Karton. Darin liegen kaputte Spielzeugteile: ein Puppenarm aus Porzellan, ein Holzrad und einige Federn. Tolliver wollte sie immer reparieren." CR>
            <FSET ,TOY-BOX ,OPENBIT>
            <RTRUE>)
           (<AND <VERB? OPEN>
                 <FSET? ,TOY-BOX ,OPENBIT>>
            <TELL "Der Karton ist bereits geöffnet." CR>
            <RTRUE>)
           (<VERB? SMELL>
            <TELL "Die Schachtel riecht nach altem Karton und Staub, mit einem kleinen Hauch von Klebstoff." CR>)
           (<VERB? RUB>
            <TELL "Pip bläst den Staub vom Etikett. Großvaters Handschrift ist rund und vorsichtig, so wie er auf Pips Geburtstagskarten schreibt." CR>)
           (<VERB? PUSH MOVE>
            <TELL "Pip schiebt den Karton. Er kratzt über die Bretter, und darin rasselt etwas – vielleicht Federn oder Räder." CR>)>>

<ROUTINE DOLL-ARM-F ()
    <COND (<VERB? PLACE-HEART> <V-PLACE-HEART>)
          (<VERB? EXAMINE>
           <TELL "Ein zarter Porzellanpuppenarm aus Tollivers Reparaturbox. Die Finger sind leicht gekrümmt, als wollten sie nach etwas greifen. Tolliver bewahrte sogar dieses kleine zerbrochene Stück auf; auch es war ihm eine Reparatur wert." CR>)
          (<VERB? RUB>
           <TELL "Das Porzellan ist kühl und glatt wie eine Eierschale. Pip hält es sehr vorsichtig." CR>)
          (<VERB? SHAKE>
           <TELL "Pip schüttelt den Arm ein wenig. Die kleine Hand scheint Hallo zu winken." CR>)>>

<ROUTINE TOLLIVER-JOURNAL-F ()
    <COND (<VERB? READ EXAMINE>
           <COND (<NOT ,JOURNAL-READ>
                  <SETG JOURNAL-READ T>
                  <SCORE-UPD 3>)>
           <TELL "Pip öffnet das Lederjournal. Tollivers Handschrift ist ordentlich, wird aber mit jedem Eintrag zitternder. 14. Oktober - \"Der Werkstattschlüssel wird schwächer. Ich muss ihn jetzt öfter aufziehen. Die Magie in dieser Stadt hängt davon ab.\" 20. Oktober - \"Old Tick sagt mir, dass das Herz Aufmerksamkeit braucht. Ich werde heute Abend dafür sorgen.\" 21. Oktober - \"Ich konnte das Herz nicht allein erreichen. Etwas blockiert den Weg. Ich muss einen anderen Weg finden. Das Spielzeug braucht mich. Pip braucht mich.\" Die restlichen Seiten sind leer." CR>)>>

<ROUTINE COBWEBS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Staubige Spinnweben hängen wie graue Vorhänge an den Dachsparren. Sie sind schon lange hier; nichts stört den Staub da oben. Oder fast nichts." CR>)
          (<VERB? RUB MOVE>
           <TELL "Pip streicht die Spinnweben beiseite. Grau und klebrig hängen sie an den Fingern. Eine kleine Spinne starrt Pip vom Sparren aus an, bevor sie auf Zehenspitzen davonläuft." CR>)
          (<VERB? SMELL>
           <TELL "Staub kitzelt Pips Nase. Ah -- ah -- achoo! Die Spinnweben schwanken." CR>)>>

; === SNOWY-ALLEY OBJECT HANDLERS ===

<ROUTINE FOOTPRINTS-F ()
    <COND (<VERB? FOLLOW>
           <COND (<EQUAL? ,HERE ,MAILBOX-CORNER> <DO-WALK ,P?WEST>)
                 (T <DO-WALK ,P?EAST>)>)
          (<VERB? EXAMINE>
           <COND (<EQUAL? ,HERE ,MAILBOX-CORNER>
                  <TELL "Zwei Spuren überlappen sich hier. Die kleine Füchsin kam zum Pfosten, drehte um und setzte ihre Pfoten auf dem Rückweg nach Westen fast genau in die eigenen Spuren. Von dort führen sie nach Süden zum Schrottplatz." CR>)
                 (T
                  <TELL "Winzige Fuchsspuren im Schnee – unverkennbar von einem Spielzeug. Sie führen nach Osten durch die Gasse zum Uhrenplatz. Jemand kleiner und schneller kam in diese Richtung, und vor nicht allzu langer Zeit." CR>)>)
          (<VERB? RUB>
           <TELL "Pip kniet nieder und legt eine Hand in einen Abdruck. Die Pfote war kaum größer als Pips Handfläche und hatte vier zierliche Zehen." CR>)
          (<VERB? SMELL>
           <TELL "Pip schnupft den Schnee. Kalt und darunter ein schwacher Geruch nach Zedernspänen. Wer auch immer diese Spuren gemacht hat, war irgendwo in der Nähe einer Werkstatt." CR>)>>

<ROUTINE STREETLAMP-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Eine Straßenlaterne -- eigentlich eine Spielzeuglaterne, die an einer Stange montiert ist. Ihre Flamme flackert schwach, aber sie wirft immer noch einen warmen Lichtkreis auf den Schnee. Jemand kümmerte sich genug, um sie leuchten zu lassen." CR>)
          (<VERB? LAMP-ON>
           <TELL "Die Straßenlaterne leuchtet bereits, ihre Flamme brennt schon seit langem." CR>)
          (<VERB? LISTEN>
           <TELL "Die kleine Flamme zischt und knallt, wie jemand, der ein Geheimnis zu schnell flüstert, um es zu verstehen." CR>)
          (<VERB? KNOCK KICK>
           <TELL "Die Flamme zuckt, flackert und beruhigt sich wieder." CR>)
          (<VERB? RUB>
           <TELL "Pip wärmt seine kalten Hände am Laternenpfahl. Er ist nur ein wenig warm, aber es ist besser als nichts in einer Nacht wie dieser." CR>)>>

<ROUTINE SNOW-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Frischer Schnee bedeckt das Kopfsteinpflaster. Er funkelt um die Fuchsabdrücke herum und seine Kälte reicht sogar durch Pips Wollkleidung." CR>)
          (<VERB? TAKE>
           <TELL "Der Schnee schmilzt in Pips winzigen Händen. Es gibt keinen sinnvollen Weg, ihn zu tragen." CR>)
          (<VERB? PLAY>
           <TELL "Pip rollt einen Schneeball, der nicht größer als eine Erbse ist, und setzt ihn auf einen etwas größeren. Ein sehr kleiner Schneemann für einen sehr kleinen Gnom." CR>)
          (<VERB? KICK>
           <TELL "Pip tritt in den Schnee. Er sprüht glitzernd auseinander – und ein Teil davon fällt Pip in den Kragen. Brrr!" CR>)
          (<VERB? RUB>
           <TELL "Der Schnee ist oben weich und unten knirschend fest. Pips Finger werden rosa vor Kälte." CR>)>>

; === CLOCK-SQUARE OBJECT HANDLERS ===

<ROUTINE CLOCK-TOWER-F ()
    <COND (<VERB? EXAMINE>
           <COND (,TOWER-WOUND
                  <TELL "Der Uhrenturm ragt über dem Platz auf, seine große Uhr tickt nun langsam und gleichmäßig. Die Zeit scheint sich zu dehnen – Pip hat wertvolle Stunden gewonnen." CR>)
                  (T
                   <TELL "Der riesige Glockenturm dominiert den Platz. Sein Zifferblatt zeigt die Stunden bis zum Morgengrauen – jedes Vorrücken des großen Zeigers erinnert daran, dass die Zeit knapp wird. Ein Aufziehmechanismus aus Messing sitzt am Fuß des Turms, für Pip allein unerreichbar." CR>)>)
          (<VERB? LISTEN>
           <COND (,TOWER-WOUND
                  <TELL "TOCK ... ... TOCK. Der Turm tickt jetzt langsam, tief und geduldig, als ob die Zeit selbst beschlossen hat, auf Pip zu warten." CR>)
                 (T
                  <TELL "TOCK. TOCK. TOCK. Das Ticken des Turms ist so tief, dass Pip es in den Stiefeln spürt. Es klingt, als hätte die Uhr es eilig." CR>)>)
          (<VERB? WIND SPIN>
           <PERFORM ,V?WIND ,CLOCK-WINDING>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an den kalten Stein. Der Turm ist viel zu groß, um ihn zu bemerken." CR>)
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
                  <TELL "Ein kleines Rad fängt einen Zahn, hebt ihn an und lässt ihn fallen. Dieses kleine Fallen erzeugt das Ticken, das über den Platz zu hören ist." CR>)
                  (T
                   <TELL "Ein Aufziehmechanismus aus Messing am Fuß des Turms. Pip kann ihn knapp nicht erreichen und braucht etwas zum Daraufstehen." CR>)>)
          (<VERB? LISTEN>
           <TELL "Im Messinggehäuse klicken und drehen sich Zahnräder, so beschäftigt wie Bienen in einem Bienenstock." CR>)>>

<ROUTINE BAKER-TOY-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein hölzernes Bäckerspielzeug steht im Bäckereifenster, mitten beim Teigkneten erstarrt. Sein gemaltes Lächeln ist fröhlich, aber seine Augen sind reglos – keine Magie mehr in ihm." CR>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an das Bäckereifenster. Klopfen, Klopfen. Der Bäcker schaut nicht nach oben. Seine Hände bleiben im Holzteig versenkt." CR>)
          (<VERB? SMELL>
           <TELL "Pip drückt seine Nase an das Glas. Sehr schwach riecht das Fenster immer noch nach Zimtbrötchen." CR>)
          (<VERB? RUB>
           <TELL "Pip kann nur die kalte Scheibe vor dem Bäcker berühren. Darauf bleibt ein kleiner beschlagener Handabdruck zurück." CR>)>>

<ROUTINE TOY-LAMPS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Spielzeuglaternen aus Blech säumen das Kopfsteinpflaster, ihr Licht ist schwach und flackert. Wie alles andere in Wrenfold geht ihnen die Magie aus. Bald werden sie auch dunkel werden." CR>)
          (<VERB? RUB>
           <TELL "Die nächste Lampe ist kaum warm. Ihre winzige Flamme zittert, als wäre sie auch kalt." CR>)
          (<VERB? LISTEN>
           <TELL "Die Lampen zischen leise, wie ein Wasserkocher, der fast aufgegeben hat zu kochen." CR>)
          (<VERB? KICK ATTACK>
           <TELL "Die armen Lampen haben schon genug zu kämpfen. Pip lässt sie stehen." CR>)>>

; === MAILBOX-CORNER OBJECT HANDLERS ===

<ROUTINE MAILBOX-F ()
    <COND (<VERB? PLAY>
           <TELL "Pip steckt einen eingebildeten Brief durch die Klappe. Der Briefkasten rasselt vergnügt und tut so, als lese er ihn." CR>)
          (<VERB? EXAMINE>
           <TELL "Ein roter Blechbriefkasten mit verblassenden aufgemalten Blumen. Seine Klappe hängt offen wie ein Mund; hin und wieder zittert er, als wolle er sprechen.">
           <COND (<AND <IN? ,LETTER ,MAILBOX-CORNER> <NOT <FSET? ,LETTER ,TOUCHBIT>>> <TELL " Ein zerknitterter Umschlag ragt aus dem Schnee.">)>
           <COND (<AND <IN? ,SCARF ,MAILBOX-CORNER> <NOT <FSET? ,SCARF ,TOUCHBIT>>> <TELL " Zu seinen Füßen liegt ein Wollschal.">)>
           <CRLF>)
          (<VERB? LOOK-INSIDE>
           <TELL "Im Briefkasten wartet ein Bündel unversandter Briefe an Spielzeuge: Einladungen zum Tee, Dankesbriefe und eine Buntstiftzeichnung von einem Kind." CR>)
          (<VERB? OPEN>
           <TELL "Die Briefkastenklappe steht bereits offen. Sie hängt locker wie ein Mund, der sprechen möchte." CR>
           <RTRUE>)
          (<VERB? CLOSE>
           <TELL "Pip versucht, die Klappe zu schließen, aber sie schwingt sofort wieder auf – als hätte der Briefkasten etwas zu sagen." CR>
           <RTRUE>)
          (<VERB? ASK TELL>
           <COND (<EQUAL? ,PRSI ,NUTMEG ,TOPIC-FOX>
                  <TELL "Der Briefkasten zittert. Seine Klappe bewegt sich: „F-f-fuchs? Ja. Kam hier vorbei. Zum Schrottplatz, südlich des Platzes. Sie sah ... kalt aus. Kalt und einsam.“" CR>)
                 (<EQUAL? ,PRSI ,FOOTPRINTS>
                  <TELL "Der Briefkasten bebt. „Spuren im Schnee. Fuchsspuren. Zurück nach Westen zum Platz, dann nach Süden zum Schrottplatz. Die Arme. Niemand schreibt ihr Briefe.“" CR>)
                 (<EQUAL? ,PRSI ,SCARF>
                  <TELL "Die Klappe flattert. „R-rot. Warm. Er lag die ganze Nacht in meinem Schnee, und niemand kam zurück, um ihn zu holen. Wer friert, würde sich darüber freuen.“" CR>)
                 (<EQUAL? ,PRSI ,LETTER>
                  <TELL "Die Klappe klappert leise. „Die Handschrift des alten Spielzeugmachers. Er wollte ihn dir schicken, Kleiner. Er hatte es so eilig. Der Brief hat meinen Schlitz nie erreicht.“" CR>)
                 (T
                  <TELL "Der Briefkasten zittert, kann aber keine Worte bilden. Er weiß offenbar nur von den Dingen, die er von seiner Ecke aus gesehen hat." CR>)>)
          (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,MAILBOX>>
           <TELL "Der Briefkasten ist voller unversandter Briefe. Für weitere ist kein Platz." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an das rote Blech. „Au!“, sagt der Briefkasten. „Wer ist da? Oh. Ein Gnom. Hallo, Gnom.“" CR>)
          (<VERB? RUB>
           <TELL "Pip tätschelt die kalte rote Seite des Briefkastens. Einen Augenblick hört er auf zu zittern, und seine Klappe flattert vergnügt." CR>)
          (<VERB? KISS>
           <TELL "Pip küsst die Blechwange des Briefkastens. Die Klappe klappert verlegen. „So etwas hat mir noch nie jemand geschickt.“" CR>)>>

<ROUTINE LETTER-F ()
    <COND (<VERB? READ EXAMINE>
           <COND (<NOT ,LETTER-READ>
                  <SETG LETTER-READ T>
                  <SCORE-UPD 3>)>
           <TELL "Ein zerknitterter Umschlag enthält einen Brief in Tollivers Handschrift: „Mein lieber Pip – Das Herz versagt. Ich muss es selbst reparieren gehen. Mach dir keine Sorgen. Kümmere dich um die Spielsachen, während ich fort bin. Zieh den Schlüssel um Mitternacht auf, falls ich nicht zurückkehre. Ich bin stolz auf dich, kleiner Lehrling. – Großvater Tolliver.“ Der Brief ist drei Tage alt." CR>)
          (<VERB? SMELL>
           <TELL "Das Papier riecht nach Pfefferminze und Lampenöl. Es riecht genau wie Großvater." CR>)
          (<VERB? OPEN LOOK-INSIDE> <PERFORM ,V?READ ,LETTER> <RTRUE>)
          (<VERB? RUB> <TELL "Pip glättet den Umschlag. Eine Ecke bleibt gebogen, wo Großvater sie mit dem Daumen glatt strich." CR>)>>

<ROUTINE SCARF-F ()
    <COND (<VERB? GIVE-TO> <V-GIVE-TO>)
          (<VERB? EXAMINE>
           <TELL "Ein roter Wollschal, der in den Schnee gefallen ist. Er ist gut gemacht und noch warm – wer ihn verloren hat, kann nicht weit sein. Er würde einem kleinen Spielzeug genau passen." CR>)
          (<VERB? RUB SQUEEZE>
           <TELL "Die Wolle ist dick und weich, die Art, die den kältesten Wind fernhält." CR>)
          (<VERB? WEAR>
           <TELL "Pip wickelt den Schal mehrmals um den Hals. Er ist so lang, dass Pip über das Ende stolpert. Jemand, der kälter ist, braucht ihn mehr - Pip wickelt ihn wieder ab." CR>)
          (<VERB? SMELL>
           <TELL "Der Schal riecht nach Schnee und Wolle und ein wenig nach einem warmen Kamin in der Ferne." CR>)>>

<ROUTINE MAILBOX-LETTERS-F ()
    <COND (<VERB? EXAMINE READ>
           <TELL "Ein Bündel unversandter Briefe im Briefkasten. Sie sind an Spielzeug gerichtet - Einladungen zu Teepartys, Dankeschön-Notizen, eine Buntstiftzeichnung eines Kindes. Auf einem Umschlag steht in zittrigen Buchstaben nur „Für Nutmeg“. Er wurde nie geöffnet." CR>)>>

; === SCRAP-YARD OBJECT HANDLERS ===

<ROUTINE SCRAP-CART-F ()
    <COND (<VERB? EXAMINE>
           <COND (,CART-MOVED
                  <TELL "Der Schrottwagen ist zur Seite gerollt, seine Ladefläche noch voll geretteter Spielzeuge. Nun ruht er friedlich; seine Arbeit für diese Nacht ist getan." CR>)
                 (T
                   <TELL "Ein Schrottwagen auf rostigen Rädern, seine offene Ladefläche von niedrigen Eisenschienen eingefasst. Knarrend fährt er auf einer Schiene entlang und sammelt zerbrochene Spielzeuge ein. Doch bei näherem Hinsehen zeigt sich: Jemand hat seine Räder sorgfältig repariert und die Achsen geölt. Dieser Wagen zerstört keine Spielzeuge. Er rettet sie. Eine kopflose Porzellanpuppe liegt auf seiner Ladefläche, die Hände im Schoß gefaltet." CR>)>)
          (<VERB? OPEN CLOSE>
           <TELL "Der Wagen hat Seitenstreben, aber keinen Deckel. So kann ein kaputtes Spielzeug auf dem Heimweg immer den Himmel sehen." CR>)
          (<VERB? PUSH>
           <COND (,CART-MOVED
                  <TELL "Der Wagen ist bereits aus dem Weg gerollt." CR>)
                 (T
                  <TELL "Der Wagen ist viel zu schwer für Pip. Er rumpelt leise, fast wie ein Knurren, bewegt sich aber nicht." CR>)>)
          (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,SCRAP-CART>>
           <COND (<EQUAL? ,PRSO ,DOLL-HEAD>
                  <V-GIVE-TO>)
                 (<EQUAL? ,PRSO ,TOY-HORSE>
                  <TELL "Pip hebt das dreibeinige Pferd zum Wagen. Ein sanfter mechanischer Arm nimmt es entgegen und legt es zu den anderen geretteten Spielzeugen." CR>
                  <MOVE ,TOY-HORSE ,SCRAP-CART>
                  <FCLEAR ,TOY-HORSE ,TAKEBIT>)
                 (T
                  <TELL "Der mechanische Arm des Wagens schwebt kurz über dem Gegenstand und zieht sich zurück. Er sammelt nur zerbrochene Spielzeuge, die repariert werden müssen." CR>)>
           <RTRUE>)
          (<VERB? ATTACK>
           <COND (,CART-MOVED
                  <TELL "Der Wagen hat Pip nichts getan. Lass ihn in Ruhe." CR>)
                  (T
                   <TELL "Der Wagen wehrt sich nicht. Er setzt einfach seine Arbeit fort, knarrt an seiner Schiene entlang und beachtet Pip überhaupt nicht." CR>)>)
          (<VERB? LISTEN>
           <COND (,CART-MOVED <TELL "Der Wagen rumpelt leise vor sich hin, tief und zufrieden wie eine Katze am Kamin." CR>)
                 (T <TELL "Knarr ... klirr ... knarr. Unter all den Geräuschen scheint der Wagen den zerbrochenen Spielzeugen auf seiner Ladefläche eine langsame, traurige Melodie zu summen." CR>)>)
          (<VERB? RUB>
           <TELL "Pip tätschelt die kalte Eisenschiene. Das Knarren des Wagens wird einen Augenblick leiser, als freue er sich über die Aufmerksamkeit." CR>)
          (<VERB? KNOCK KICK>
           <TELL "Bong! Die Seitenwand des Wagens klingt wie eine Glocke. Sein mechanischer Arm hebt sich, winkt Pip verwundert zu und macht sich wieder an die Arbeit." CR>)>>

<ROUTINE HEADLESS-DOLL-F ()
    <COND (<VERB? EXAMINE>
           <COND (<IN? ,DOLL-HEAD ,SCRAP-CART>
                  <TELL "Die Porzellanpuppe liegt auf der Ladefläche des Wagens in ihrem zerrissenen Kleid, die Hände gefaltet, ihr bemalter Kopf ruht endlich neben ihr. Sie ist bereit, repariert zu werden." CR>)
                 (T
                  <TELL "Eine kopflose Porzellanpuppe in einem zerrissenen Kleid. Trotz ihres Zustands hat jemand ihre Hände ordentlich in ihrem Schoß gefaltet. Sie sieht irgendwie friedlich aus - als ob sie darauf wartet, wieder gesund zu werden." CR>)>)
          (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,DOLL-HEAD> <EQUAL? ,PRSI ,HEADLESS-DOLL>>
           <V-GIVE-TO>)
          (<VERB? LISTEN>
           <TELL "Pip hört keine Stimme, nur das stetige Klacken des Wagens unter den gefalteten Händen der Puppe." CR>)
          (<VERB? TAKE>
           <TELL "Der Wagen hat sie so vorsichtig hingelegt. Pip lässt sie in seiner Obhut." CR>)
          (<VERB? RUB>
           <TELL "Pip glättet das zerrissene Kleid der Puppe und steckt die lose Spitze wieder an ihren Platz. Ihre gefalteten Hände sind kalt wie Schnee." CR>)>>

<ROUTINE DOLL-HEAD-F ()
    <COND (<VERB? GIVE-TO> <V-GIVE-TO>)
          (<AND <VERB? TAKE> <IN? ,DOLL-HEAD ,SCRAP-CART>>
           <TELL "Der Kopf ruht jetzt neben seiner Puppe im Wagen. Pip lässt sie zusammen." CR>)
          (<VERB? EXAMINE>
           <TELL "Ein Porzellanpuppenkopf mit aufgemalten blauen Augen und Lippen wie Rosenknospen. Er passt zu der kopflosen Puppe im Wagen. Sie gehörten eindeutig einmal zusammen." CR>)
          (<VERB? RUB>
           <TELL "Pip wischt sanft den Schnee von den Wangen der Puppe. Ihre gemalten Augen sehen etwas weniger einsam aus." CR>)>>

<ROUTINE TOY-HORSE-F ()
    <COND (<AND <VERB? TAKE> <IN? ,TOY-HORSE ,SCRAP-CART>>
           <TELL "Das Pferd ist sicher auf der Ladefläche des Wagens und wartet darauf, repariert zu werden. Pip lässt es dort stehen." CR>)
          (<VERB? EXAMINE>
           <TELL "Ein hölzernes Spielzeugpferd, dessen Farbe abgeplatzt ist und dessen Bein fehlt. Es schaukelt sanft bei Pips Berührung, als ob es vom Galoppieren träumen würde." CR>)
          (<VERB? PLAY>
           <TELL "„Klippklapp, klippklapp!“ Pip schaukelt das Pferd hin und her. Es wackelt auf seinen drei Beinen, aber es scheint es zu genießen." CR>)
          (<VERB? RUB>
           <TELL "Pip streichelt die gemalte Mähne des Pferdes. Unter den abgeplatzten Stellen leuchtet noch das einstige Kirschrot." CR>)>>

<ROUTINE YARD-GATE-F ()
    <COND (<VERB? EXAMINE>
           <COND (,CART-MOVED
                  <TELL "Angekratzte Farbe am Tor zeigt, wie eng der Wagen verkeilt war. Jetzt kann Pip durchgehen, ohne sich seitlich zu drehen." CR>)
                  (T
                   <TELL "Ein Rad des Schrottwagens ist gegen den Torpfosten verkeilt, ein Schieben des Tores selbst würde nur gegen das Rad drücken." CR>)>)
          (<VERB? OPEN PUSH>
           <COND (,CART-MOVED <TELL "Das Tor steht bereits offen. Der Weg nach Osten ist klar." CR>)
                 (T <TELL "Pip drückt das Tor. Es klirrt gegen das Rad des Wagens und öffnet sich nicht, während der Wagen im Weg ist." CR>)>)
          (<VERB? KNOCK>
           <TELL "Klang, Klang. Das eiserne Tor klingelt in der kalten Luft. Irgendwo drüben geht etwas Kleines sehr leise." CR>)>>

; === FOX-DEN OBJECT HANDLERS ===

<ROUTINE NUTMEG-F ()
    <COND (<VERB? PLAY>
           <COND (<EQUAL? ,NUTMEG-TRUST -1>
                  <TELL "Nutmeg kehrt Pip den Rücken zu. Sie ist noch nicht bereit zu spielen. Eine Entschuldigung könnte helfen." CR>)
                 (<OR ,KEY-FOUND <G? ,NUTMEG-TRUST 0>>
                  <TELL "Pip und Nutmeg spielen in der kleinen Höhle Fangen. Sie lässt Pip ihren Schwanz erwischen, stiehlt dann Pips Mütze und gibt sie mit einem Schwanzwedeln zurück." CR>)
                 (T <TELL "Pip bewegt die Finger wie eine Maus. Nutmegs Ohren zucken in ihre Richtung, doch sie bleibt zusammengerollt liegen und schaut zu. Sie vertraut Pip noch nicht." CR>)>)
          (<VERB? EXAMINE>
           <COND (<NOT <IN? ,NUTMEG ,FOX-DEN>>
                  <TELL "Nutmeg ist nicht hier. Ihr Bau wirkt leer: nur Stoffreste und eine kleine Kerze." CR>)
                 (<EQUAL? ,NUTMEG-TRUST -1>
                  <TELL "Nutmeg liegt in der hintersten Ecke ihres Baus zusammengerollt und kehrt Pip den Rücken zu. Ihre Schultern zittern leicht.">
                  <COND (<NOT ,KEY-FOUND> <TELL " Der Schlüssel hängt noch um ihren Hals, aber sie lässt Pip nicht in seine Nähe.">)>
                  <TELL CR>)
                 (,KEY-FOUND
                  <TELL "Nutmeg, die Spielzeugfüchsin, hat fleckiges orangefarbenes Fell und ungleiche Knopfaugen. Sie wirkt schief und verletzlich und sieht Pip inzwischen beinahe vertrauensvoll an. Der Werkstattschlüssel hängt nicht mehr um ihren Hals." CR>)
                 (<G? ,NUTMEG-TRUST 0>
                  <TELL "Nutmeg, die Spielzeugfüchsin, hat fleckiges orangefarbenes Fell und ungleiche Knopfaugen. Sie schreckt nicht mehr vor Pip zurück. Der Werkstattschlüssel vom leeren Haken hängt noch immer an einer Schnur um ihren Hals und tickt leise." CR>)
                 (T
                  <TELL "Ein Spielzeug in Fuchsform mit fleckigem orangefarbenem Fell. Ihre Knopfaugen beobachten Pip misstrauisch. Der Werkstattschlüssel vom leeren Haken hängt an einer Schnur um ihren Hals. Er tickt leise, und seine Magie wird schwächer." CR>)>)
          (<VERB? ATTACK>
           <COND (<EQUAL? ,NUTMEG-TRUST -1>
                  <TELL "Pip hat ihr schon genug wehgetan. Sie zuckt bei Pips Bewegung zusammen, wehrt sich aber nicht." CR>)
                 (T
                  <TELL "Nutmeg schreckt zurück. „Ich wusste es“, flüstert sie. „Du bist genau wie die anderen.“ Sie zieht sich in die hinterste Ecke des Baus zurück">
                  <COND (<NOT ,KEY-FOUND> <TELL " und presst den Schlüssel fest an die Brust">)>
                  <TELL ". Sie sieht Pip nicht mehr an." CR>
                  <SETG NUTMEG-TRUST -1>)>
           <RTRUE>)
          (<VERB? ASK TELL>
           <COND (<EQUAL? ,NUTMEG-TRUST -1>
                  ;"A frightened fox must not strand the story: saying sorry
                    gives back whatever trust Pip's gifts had earned."
                  <TELL "Pip kniet sich an den Rand des Nestes. „Es tut mir leid, Nutmeg. Ich hätte dir niemals Angst machen dürfen.“ Lange sagt sie nichts. Dann wendet sich ein Ohr zu Pip. „Noch nie hat sich jemand bei mir entschuldigt“, flüstert sie. Sie rollt sich ein wenig auf und sieht Pip wieder an." CR>
                  <SETG NUTMEG-TRUST ,NUTMEG-GIFTS>
                  <RTRUE>)
                 (<OR <EQUAL? ,PRSI ,WORKSHOP-KEY>
                      <EQUAL? ,PRSI ,TOPIC-KEY>>
                  <COND (,KEY-FOUND
                         <TELL "Nutmeg blickt auf den Schlüssel bei Pip. „Er gehört zu den anderen. Es ... es war falsch, ihn zu nehmen.“ Nachdem sie es ausgesprochen hat, wirkt sie erleichtert." CR>)
                        (<G? ,NUTMEG-TRUST 0>
                         <TELL "Nutmeg drückt den Schlüssel näher an sich. „Ich weiß, dass er nicht mir gehört. Aber er ist das Einzige, was je für mich getickt hat. Weißt du, wie das ist? Ein Spielzeug zu sein, das niemand wollte?“ Sie hält Pip den Schlüssel zögernd hin." CR>)
                        (T
                         <TELL "„Warum sollte ich ihn zurückgeben?“ Ihre Stimme klingt scharf. „Niemand hat mir je etwas geschenkt. Warum sollte ich das Einzige hergeben, was je mir gehört hat?“" CR>)>)
                  (<TOLLIVER-TOPIC? ,PRSI>
                   <COND (<G? ,NUTMEG-TRUST 1>
                          <TELL "Nutmegs Ohren sinken. „Der alte Mann ... er hat mich einmal repariert. Als meine Naht aufging. Er musste das nicht tun – niemand hat ihn darum gebeten. Er hat es einfach gemacht. Und dann kam er nicht mehr. Ich dachte, er hätte mich vergessen. Wie alle anderen.“ Eine Träne – ein winziger Tautropfen – rollt über ihre Stoffwange." CR>)
                         (T
                          <TELL "„Der Spielzeugmacher?“ Sie sieht weg. „Er war freundlich. Zu freundlich. Er wollte alles reparieren. Und sieh, was geschehen ist.“ Mehr sagt sie noch nicht." CR>)>)
                 (<AND ,KEY-FOUND <NOT ,STUDY-ACCESS>>
                  <TELL "Nutmeg berührt Pips Ärmel. „Die alte Uhr auf dem Dachboden – zieh sie noch einmal auf. Ihr Vogel kann mich zum Riegel rufen. Ich treffe dich dort.“" CR>)
                 (,KEY-FOUND
                  <TELL "„Ich kenne einen kürzeren Weg“, sagt Nutmeg. „Sobald das erste Spielzeug neben dem Herzen steht, komme ich aus meinem Versteck.“" CR>)
                 (<G? ,NUTMEG-TRUST 0>
                  <TELL "Nutmeg rollt sich ein wenig auf. „Du kannst mich jetzt nach dem Schlüssel fragen“, sagt sie. „Oder mir etwas vom Spielzeugmacher zeigen. Ich glaube, ich kann über ihn sprechen.“" CR>)
                 (T
                  <TELL "„Nutmeg“, sagt sie schließlich. „So heiße ich. Bitte nimm mir das Ticken nicht weg. Hier ist es schon kalt genug.“" CR>)>)
          (<VERB? RUB>
           <COND (<EQUAL? ,NUTMEG-TRUST -1>
                  <TELL "Pip streckt die Hand aus, doch Nutmeg zittert und wendet sich weiter ab. Sie muss zuerst hören, dass es Pip leidtut." CR>)
                 (<OR ,KEY-FOUND <G? ,NUTMEG-TRUST 0>>
                  <TELL "Nutmeg lehnt sich an Pips Hand. Ihr fleckiges Fell ist weich wie ein alter Fäustling, und sie seufzt leise und überrascht." CR>)
                 (T
                  <TELL "Nutmeg schreckt vor Pips Hand zurück. Dann streckt sie ganz langsam die Nase vor und beschnuppert Pips Finger." CR>)>)
          (<VERB? KISS>
           <COND (<EQUAL? ,NUTMEG-TRUST -1>
                  <TELL "Nutmeg verbirgt das Gesicht in ihren Pfoten. Noch nicht." CR>)
                 (T
                  <TELL "Pip küsst Nutmeg auf den Kopf. Verlegen legt sie die Ohren an, doch ihr Schwanz wedelt ein kleines Mal." CR>)>)
          (<VERB? LISTEN>
           <COND (,KEY-FOUND
                  <TELL "Nutmeg summt. Zum ersten Mal hört Pip sie glücklich klingen." CR>)
                 (T
                  <TELL "Unter Nutmegs ruhigem Atem tickt der Werkstattschlüssel leise an ihrer Brust: tick ... tick ... langsamer, als er sollte." CR>)>)
          (<VERB? KICK>
           <TELL "Pip würde Nutmeg niemals treten. Sie hat schon genug gelitten." CR>)>>

<ROUTINE WORKSHOP-KEY-F ()
    <COND (<VERB? SPIN>
           <COND (<EQUAL? ,HERE ,WORKSHOP-HEART> <PERFORM ,V?WIND ,HEART-MECH>)
                 (T <TELL "Der Schlüssel dreht sich zwischen Pips Fingern. Er gehört in die Aufziehöffnung des Werkstattherzens." CR>)>)
          (<AND <VERB? TAKE> ,KEY-WOUND>
           <TELL "Die ineinandergreifenden Zähne halten ihn fest. Pip lässt den Schlüssel mit dem Herzen drehen." CR>)
          (<VERB? LISTEN>
           <COND (,KEY-WOUND <TELL "Der Schlüssel tickt nun laut und gleichmäßig im Takt des großen Herzens." CR>)
                 (T <TELL "Tick ... tick ... tick. Das Ticken des Schlüssels ist schwach und langsam, wie ein verschlafener Herzschlag." CR>)>)
          (<VERB? RUB>
           <TELL "Das Messing ist warm, wärmer als Metall sein sollte. Unter Pips Daumen fühlt sich das geschnitzte Muster an wie winzige Zahnräder." CR>)
          (<VERB? EXAMINE>
           <COND (,KEY-WOUND <TELL "Die kleinen Rillen im Messingschlüssel greifen in die Zähne des Herzens. Mit jedem Ticken dreht sich der Schlüssel eine Kerbe weiter." CR>)
                 (,KEY-FOUND
                  <TELL "Der Werkstattschlüssel aus Messing liegt warm in Pips Hand. Seinen Griff schmückt ein kunstvoll verschlungenes Muster. Er tickt schwach -- ein winziger Herzschlag. Das hält Wrenfolds Spielzeug am Leben." CR>)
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
           <TELL "Nutmeg schweigt lange. Dann streift sie langsam den Schlüssel mit der Pfote vom Hals und legt ihn vor Pip. „Nimm ihn“, sagt sie mit brüchiger Stimme. „Es tut mir leid, dass ich ihn genommen habe. Ich wollte nur nicht allein sein, wenn das Ticken aufhört. Aber du bist den ganzen Weg gekommen. Ich bin dir wirklich wichtig, nicht wahr?“ Sie blickt Pip mit ihren ungleichen Knopfaugen an. „Komm bitte wieder.“" CR>
           <SETG KEY-FOUND T>
           <SETG NUTMEG-KEY-METHOD 1>
           <MOVE ,WORKSHOP-KEY ,WINNER>
           <FCLEAR ,WORKSHOP-KEY ,NDESCBIT>
            <THIS-IS-IT ,WORKSHOP-KEY>
            <RTRUE>)>>

<ROUTINE RAG-BED-F ()
    <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
           <COND (<AND <IN? ,STRING-BALL ,FOX-DEN> <NOT <FSET? ,STRING-BALL ,TOUCHBIT>>> <TELL "Ein rotes Wollknäuel liegt zwischen den Lumpen. ">)>
           <TELL "Ein gemütliches Nest aus Stoffresten und Zweigen. Es riecht schwach nach Zedernspänen, genau wie Tollivers Werkstatt. Jemand hat sich hier ein Zuhause geschaffen." CR>)
          (<VERB? RUB>
           <TELL "Die Lumpen sind weich und immer noch ein wenig warm. Einer stammt von Großvaters altem Flanellhemd." CR>)
          (<VERB? SMELL>
           <TELL "Zedernspäne und warmer Fuchs. Es riecht wie jemand, der sich sehr bemüht, sich zu Hause zu fühlen." CR>)>>

<ROUTINE TOY-CANDLE-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Eine winzige Spielzeugkerze, nicht größer als Pips Finger. Ihre Flamme brennt ruhig und warm – echtes Feuer, echtes Licht. Sie muss schon lange brennen." CR>)
          ;"Not LAMP-OFF: its TURN OFF grammar wants the candle in hand, so a
            reader's menu would offer an action that can only be refused."
          (<VERB? BLOW>
           <TELL "Pip erwägt, sie auszublasen, hält aber inne. Es ist die einzige Wärme in dieser kalten kleinen Höhle." CR>)
          (<VERB? SMELL>
           <TELL "Die Kerze riecht nach Honig und Bienenwachs, süß wie ein Sommernachmittag." CR>)
          (<VERB? RUB>
           <TELL "Pip hält seine kalten Hände in der Nähe der kleinen Flamme - nicht zu nahe. Wärme kriecht zurück in seine Finger." CR>)>>

<ROUTINE STRING-BALL-F ()
    <COND (<VERB? GIVE-TO> <V-GIVE-TO>)
          (<VERB? EXAMINE>
           <TELL "Ein rotes Wollknäuel. Es ist leicht ausgefranst, als ob jemand damit gespielt hätte. Ein Fuchs vielleicht." CR>)
          (<VERB? PLAY>
           <TELL "Pip rollt das Garn über den Boden. Dabei rollt es einen roten Faden ab, den Pip sorgfältig wieder aufwickelt." CR>)
          (<VERB? RUB SQUEEZE>
           <TELL "Das Garn ist weich und zerzaust, mit Zahnspuren hier und da." CR>)>>

; === TOLLIVER-STUDY OBJECT HANDLERS ===

<ROUTINE TOLLIVER-COAT-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Großvater Tollivers abgenutzter Tweedmantel. Er riecht immer noch nach ihm – nach Holzspänen, Lampenöl und einem Hauch Pfefferminze. Die Taschen sind leer." CR>)
          (<VERB? WEAR>
           <TELL "Der Mantel ist viel zu groß für Pip; er würde ihn ganz verschlingen. Trotzdem wickelt Pip eine Ecke um seine Schultern. Es ist warm. Es fühlt sich immer noch an wie Tolliver." CR>)
          (<VERB? SMELL>
           <TELL "Pip vergräbt sein Gesicht im Tweed. Holzspäne, Lampenöl, Pfefferminze. Für einen Moment stechen Pips Augen." CR>)
          (<VERB? SQUEEZE>
           <TELL "Pip umarmt den großen Mantel, so fest er kann. Es ist fast so, als würde er den Großvater umarmen." CR>)
          (<VERB? SEARCH LOOK-INSIDE>
           <TELL "Pip klettert auf halbem Weg in eine Tasche. Sie hält nur eine Pfefferminzhülle und eine kleine Locke aus Messingdraht." CR>)>>

<ROUTINE TEA-CUP-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Eine Tasse Tee, lange kalt. Eine Haut aus Staub schwimmt auf der Oberfläche. Tolliver hat ihn nie ausgetrunken." CR>)
          (<VERB? DRINK>
           <TELL "Pip taucht einen Finger in den kalten Tee. Er ist inzwischen bitter geworden, also lässt Pip den Rest stehen." CR>)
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
           <TELL "Pip kriecht unter dem Schreibtisch. Hier ist das Ticken von unten am lautesten und kommt durch die Bretter." CR>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an den Schreibtisch. Etwas tief unter dem Boden scheint zu antworten." CR>)
          (<VERB? RUB>
           <TELL "Das Holz ist hell abgewetzt, wo die Ellbogen des Großvaters Nacht für Nacht ruhten." CR>)>>

<ROUTINE DIAGRAM-F ()
    <COND (<VERB? READ EXAMINE>
           <COND (<NOT ,DIAGRAM-READ>
                  <SETG DIAGRAM-READ T>
                  <SCORE-UPD 3>)>
           <TELL "Tolliver hat den Werkstattschlüssel neben das Schlüsselloch im Herzen gezeichnet. Ringsum markieren kleine Fußabdrücke die Plätze der Spielzeuge. Am Rand steht in seiner Handschrift „Jedes Spielzeug erinnert sich an die Kinder, die es geliebt haben. Vielleicht geben diese Erinnerungen dem Herzen Kraft.“" CR>)>>

<ROUTINE STUDY-JOURNAL-F ()
    <COND (<VERB? READ EXAMINE>
           <COND (<NOT ,STUDY-JOURNAL-READ>
                  <SETG STUDY-JOURNAL-READ T>
                  <SCORE-UPD 3>)>
           <TELL "Tollivers Tagebuch, offen für den letzten Eintrag. Die Handschrift ist wackelig, aber entschlossen: „Ich kann das Herz nicht alleine aufziehen. Die Magie ist schwach geworden und ich bin alt. Aber Pip – mein lieber Pip – ist immer noch klein genug, um die Herzkammer zu erreichen. Wenn der Schlüssel gefunden wird und Pip Freunde gefunden hat, dann kann das Herz vielleicht wieder schlagen. Ich habe den Schlüssel in der Werkstatt gelassen. Ich hoffe nur, dass es genug ist. Pip, wenn du das liest – ich bin stolz auf dich. Du warst immer mehr als nur ein Lehrling. – G.T.“" CR>)>>

<ROUTINE STUDY-CHR-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Der Stuhl steht zurückgeschoben, als wäre Großvater nur kurz aufgestanden.">
           <COND (<AND <IN? ,TOLLIVER-COAT ,TOLLIVER-STUDY> <NOT <FSET? ,TOLLIVER-COAT ,TOUCHBIT>>> <TELL " Sein Mantel hängt immer noch über dem Rücken.">)>
           <CRLF>)
          (<VERB? RUB>
           <TELL "Der Sitz ist zu einer weichen Mulde durchgesessen. Er ist jetzt kalt – niemand hat seit Tagen hier gesessen." CR>)
          (<VERB? PUSH MOVE>
           <TELL "Pip schiebt den Stuhl ordentlich unter den Schreibtisch, so wie es Großvater gefällt. So ist alles bereit, wenn er nach Hause kommt." CR>)>>

; === WORKSHOP-HEART OBJECT HANDLERS ===

<ROUTINE HEART-DESC-F (RARG "AUX" TOY)
    <COND (<EQUAL? .RARG ,M-OBJDESC>
           <COND (,KEY-WOUND <TELL "Das Messingherz schlägt mit dem Werkstattschlüssel in seinem Schlüsselloch">
                  <SET TOY <FIRST? ,WORKSHOP-HEART>>
                  <REPEAT ()
                      <COND (<NOT .TOY> <RETURN>)>
                      <COND (<AND <OR <EQUAL? .TOY ,TIN-SOLDIER ,MUSIC-BOX>
                                      <EQUAL? .TOY ,DOLL-ARM ,BUTTON>>
                                  <NOT <FSET? .TOY ,TAKEBIT>>>
                             <COND (<EQUAL? .TOY ,MUSIC-BOX> <TELL ". Die silberne Spieldose spielt mit">)
                                   (<EQUAL? .TOY ,TIN-SOLDIER> <TELL ". Der Zinnsoldat steht Wache">)
                                   (<EQUAL? .TOY ,BUTTON> <TELL ". Der Ersatzknopf liegt am Fuß des Herzens">)
                                   (T <TELL ". Der Porzellanpuppenarm liegt am Fuß des Herzens">)>)>
                      <SET TOY <NEXT? .TOY>>>
                  <TELL "." CR>)
                 (T <TELL "In der Mitte des Messingherzens wartet ein Schlüsselloch." CR>)>
           <RTRUE>)>>

<ROUTINE HEART-MECH-F ()
    <COND (<VERB? WIND SPIN> <V-WIND>)
          (<AND <VERB? PUT> <EQUAL? ,PRSO ,WORKSHOP-KEY> <EQUAL? ,PRSI ,HEART-MECH>>
           <TELL "Der Werkstattschlüssel passt in das Schlüsselloch. Eine Drehung würde das Herz aufziehen." CR>)
          (<AND <VERB? PUT-ON PUT> <EQUAL? ,PRSI ,HEART-MECH>
                <OR <EQUAL? ,PRSO ,DOLL-ARM ,BUTTON>
                    <EQUAL? ,PRSO ,TIN-SOLDIER ,MUSIC-BOX>>>
           <TELL "Die Zahnräder brauchen Platz. Auf dem Boden neben dem Herzen kann das Spielzeug seine Kraft spenden." CR>)
          (<VERB? EXAMINE>
           <COND (,KEY-WOUND
                  <TELL "Das Werkstattherz dreht sich jetzt - langsam, aber stetig. Seine Messingzahnräder fangen das Kerzenlicht. Ein tiefes, resonantes Ticken füllt die Kammer. Es klingt wie Hoffnung.">
                  <COND (<G? ,COMPANION-COUNT 0>
           <TELL " Die Anwesenheit von Pips Gefährten hat das Licht heller gemacht, das Ticken stärker.">)>
                  <COND (<G? ,COMPANION-COUNT 0>
                         <TELL " Pip kann weitere Gefährten herbringen oder VOLLENDE eingeben und einige Spielzeuge schlafen lassen.">)>
                  <TELL " Ein Messingschlüsselloch leuchtet in seiner Mitte - der Werkstattschlüssel ist vorhanden." CR>)
                 (T
                  <TELL "Das Herz der Werkstatt - ein riesiger Messingmechanismus aus ineinandergreifenden Zahnrädern - steht völlig still. In seiner Mitte wartet ein Schlüsselloch, dunkel und leer. An den Wänden stehen Dutzende Spielzeuge, im Schatten erstarrt, als wären sie in der Hoffnung hergekommen, wieder aufgezogen zu werden." CR>)>)
          (<VERB? LISTEN>
           <COND (,KEY-WOUND
                  <TELL "Pip drückt eine Hand auf den Mechanismus. Tick, tick, tick -- ein Herzschlag, der stärker wird." CR>)
                  (T
                   <TELL "Stille. Das Herz ist völlig still. Nicht einmal ein Echo." CR>)>)
          (<VERB? RUB>
           <COND (,KEY-WOUND <TELL "Das Messing wird unter Pips Hand warm wie ein Brotlaib frisch aus dem Ofen." CR>)
                 (T <TELL "Das Messing ist kalt wie Eis. Pip zieht die Hand zurück und bläst an den Fingern." CR>)>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an das große Messinggehäuse. BONGGG. Der Ton hallt durch die Kammer, und die stillen Spielzeuge scheinen zu lauschen." CR>)
          (<VERB? PUSH MOVE KICK>
           <TELL "Pip stemmt sich mit seinem ganzen Gewicht gegen das Herz. Für Pip ist es größer als ein Haus und rührt sich nicht. Nur sein Schlüssel kann es drehen." CR>)>>

<ROUTINE KEY-SLOT-F ()
    <COND (<AND <VERB? PUT> <EQUAL? ,PRSO ,WORKSHOP-KEY> <EQUAL? ,PRSI ,KEY-SLOT>>
           <TELL "Der Werkstattschlüssel passt in das Schlüsselloch. Eine Drehung würde das Herz aufziehen." CR>)
          (<VERB? EXAMINE>
           <COND (,KEY-WOUND
                  <TELL "Der Werkstattschlüssel befindet sich im Schlüsselloch und dreht sich stetig. Das Messing leuchtet mit neuer Wärme." CR>)
                  (T
                   <TELL "In der Mitte des Herzens befindet sich ein leeres Messingschlüsselloch. Vier quadratische Ecken warten auf einen Aufziehschlüssel." CR>)>)
          (<VERB? LOOK-INSIDE>
           <TELL "Pip späht in das Schlüsselloch. Tief im Inneren warten Reihen von Messingzähnen im Dunkeln, bereit, einen Schlüssel zu fangen." CR>)
          (<VERB? RUB>
           <TELL "Die Ränder des Schlüssellochs sind glatt und glänzend, blank gerieben durch Großvaters jahrelanges sorgfältiges Aufziehen." CR>)>>

<ROUTINE WT-HEART-PRINTS-F ()
    <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,WT-HEART-PRINTS>>
           <V-PLACE-HEART> <RTRUE>)
          (<VERB? EXAMINE SEARCH>
           <COND (,KEY-WOUND <TELL "Die leeren Plätze im Kreis leuchten auf. Hier können Pips Spielsachen neben dem Herzen stehen." CR>)
                 (T <TELL "Die Fußspuren sind fast unsichtbar. In der Mitte wartet das Messingschlüsselloch." CR>)>)>>

<ROUTINE SILENT-TOYS-F ()
    <COND (<VERB? EXAMINE>
           <COND (,KEY-WOUND
                  <COND (,GAME-WON
                         <TELL "Die Spielzeuge um das Herz herum bewegen sich. Ihre Farben leuchten wieder. Die Gelenke lockern sich. Sie wachen auf." CR>)
                        (T
                         <TELL "Die Augen der Spielzeuge sind auf die Lücken im Kreis gerichtet. In jede Lücke passt genau ein Spielzeug." CR>)>)
                  (T
                   <TELL "Dutzende Spielzeugfiguren stehen um die Herzkammer herum. Soldaten, Puppen, hölzerne Tiere - alle bewegungslos. Ihre Farbe ist stumpf. Ihre Gelenke sind steif. Sie warten darauf, dass das Herz wieder schlägt." CR>)>)
          (<VERB? RUB>
           <TELL "Pip tippt einem Holzbären auf die Nase. Seine Farbe ist kalt, aber Pip ist sicher, dass er ein Ohr zuckte." CR>)
          (<VERB? LISTEN>
           <COND (,KEY-WOUND <TELL "Hier und da knarrt eine Feder und ein Gelenk klickt. Die Spielsachen beginnen sich zu rühren." CR>)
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
           <TELL "Von innen kommt das leise Ticken der Kuckucksuhr. Es klingt einsam, ohne dass Großvater mitsummt." CR>)>>

<ROUTINE MOON-F ()
    <COND (<VERB? EXAMINE>
           <COND (<L? ,TICK-COUNT 31>
                  <TELL "Der Wintermond verblasst vor dem heller werdenden Himmel." CR>)
                  (T
                   <TELL "Ein heller Wintermond hängt über uns und wirft lange blaue Schatten über den Schnee. Es ist eine wunderschöne Nacht - aber eine kalte." CR>)>)
          (<VERB? LISTEN>
           <TELL "Der Mond macht überhaupt keinen Ton, aber der Schnee darunter scheint sehr leise zu summen." CR>)>>

<ROUTINE BAKERY-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein verlassener Bäckereiladen. Hinter dem staubigen Fenster steht ein hölzernes Bäckerspielzeug mitten beim Teigkneten erstarrt. Die Scheibe ist altersblind und die Tür steht einen Spalt offen." CR>)
          (<VERB? SMELL>
           <TELL "Selbst jetzt weht ein Hauch von Zimt und warmem Brot aus der Bäckereitür. Pips Bauch rumpelt." CR>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an die Bäckereitür. Sie knarrt etwas breiter, aber niemand kommt. Innen ist alles dunkel und still." CR>)
          (<VERB? ENTER THROUGH OPEN>
           <TELL "Die Bäckereitür ist vom Frost verklebt und öffnet sich nur einen Spalt. Heute Nacht muss Pip den Schlüssel finden, keine Brötchen." CR>)>>

<ROUTINE COBBLER-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein alter Schusterladen, dessen Schild im Wind knarrt. Hinter dem staubigen Fenster stehen winzige Schuhe: puppengroße Stiefel und spielzeuggroße Hausschuhe. Seit langer Zeit hat hier niemand mehr gearbeitet." CR>)>>

; === GIVE HANDLER OVERRIDES ===

<SYNTAX GIVE OBJECT TO OBJECT = V-GIVE-TO>
<SYNTAX GIVE OBJECT AN OBJECT = V-GIVE-TO>
<SYNTAX GIVE OBJECT (ON-GROUND IN-ROOM) OBJECT (HELD HAVE) = V-WT-GIVE-FROM>

<ROUTINE V-WT-GIVE-FROM ()
    <PERFORM ,V?GIVE-TO ,PRSI ,PRSO>
    <RTRUE>>

<ROUTINE V-GIVE-TO ()
    <COND (<AND <OR <AND <EQUAL? ,PRSO ,BUTTON> <EQUAL? ,PRSI ,MARZIPAN>>
                    <AND <EQUAL? ,PRSO ,SCARF ,STRING-BALL> <EQUAL? ,PRSI ,NUTMEG>>
                    <AND <EQUAL? ,PRSO ,DOLL-HEAD> <EQUAL? ,PRSI ,SCRAP-CART ,HEADLESS-DOLL>>>
                <NOT <HELD? ,PRSO>>>
           <TELL "Pip muss das erst aufheben (" D ,PRSO ")." CR>)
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
                  <TELL "Der Wagen ist bereits zur Seite gerollt. Seine Arbeit hier ist getan." CR>)
                 (T
     <TELL "Pip hält den Kopf der Porzellanpuppe hoch. Der Wagen hält inne. Ein mechanischer Arm streckt sich aus und nimmt Pip den Kopf behutsam aus den Händen. Er legt ihn zu der kopflosen Puppe ins Wagenbett. Einen Moment lang rührt sich nichts. Dann brummt der Wagen leise, fast wie ein Schnurren, und rollt zur Seite. Dahinter liegt das eiserne Tor nach Osten." CR>
                  <MOVE ,DOLL-HEAD ,SCRAP-CART>
                  <SETG CART-MOVED T>
                  <SETG CART-HELPED T>
                  <SCORE-UPD 5>)>
           <RTRUE>)
          (<AND <EQUAL? ,PRSI ,NUTMEG>
                <NOT <IN? ,NUTMEG ,HERE>>>
           <TELL "Nutmeg ist nicht hier." CR>)
          (T
           <TELL "Pip hält den Gegenstand hin, aber das Angebot bleibt ohne Wirkung." CR>)>>

; === PLACE HANDLER FOR FINAL REWIND ===

<SYNTAX POSITION OBJECT = V-PLACE-HEART>
<SYNONYM POSITION PLATZIERE STELL STELLE>
<SYNTAX POSITION OBJECT (HELD HAVE) BESIDE OBJECT (IN-ROOM) = V-PLACE-HEART>
<SYNTAX DROP OBJECT (HELD HAVE) BESIDE OBJECT (IN-ROOM) = V-PLACE-HEART>
<SYNONYM BESIDE NEBEN>
<SYNTAX PUT OBJECT (HELD HAVE) BESIDE OBJECT (IN-ROOM) = V-PLACE-HEART>

<ROUTINE V-PLACE-HEART ()
    <COND (<OR <NOT <EQUAL? ,HERE ,WORKSHOP-HEART>>
               <AND ,PRSI <NOT <EQUAL? ,PRSI ,HEART-MECH ,WT-HEART-PRINTS>>>>
           <TELL "Es gibt keinen Grund, das hier zu platzieren." CR>)
          (,GAME-WON
     <TELL "Das Herz schlägt schon kräftig. Pip hat hier alles getan." CR>)
          (<NOT ,KEY-WOUND>
           <TELL "Das Herz ist noch nicht aufgezogen. Pip muss es zuerst mit dem Schlüssel aufziehen." CR>)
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
     <TELL "Pip legt den Puppenarm behutsam neben das Herz. Es ist eine kleine Geste, doch das Herz weiß, dass jede Reparatur und jede freundliche Tat die Magie nähren." CR>
           <SETG COMPANION-COUNT <+ ,COMPANION-COUNT 1>>
           <SCORE-UPD 10>
           <MOVE ,DOLL-ARM ,WORKSHOP-HEART>
           <FCLEAR ,DOLL-ARM ,TAKEBIT>
           <FSET ,DOLL-ARM ,NDESCBIT>
           <CHECK-ENDING>)
          (<EQUAL? ,PRSO ,BUTTON>
     <TELL "Pip legt den Ersatzknopf an den Fuß des Herzens. Eine winzige Gabe, an die sich das Herz erinnern wird." CR>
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
     (T <TELL "Pip kann noch weitere Gefährten herbringen. Mit VOLLENDE beendet Pip das Aufziehen jetzt, doch einige Spielzeuge schlafen dann weiter." CR>)>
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
                  <TELL "Der Porzellanarm fängt das Licht ein. Eine Wachspuppe streckt ihm ihre kleine Hand entgegen." CR>)>
           <COND (<IN? ,BUTTON ,WORKSHOP-HEART>
                  <TELL "Der kleine Knopf leuchtet an der Basis des Herzens wie ein Versprechen, dass auch kleine Geschenke wichtig sind." CR>)>
           <TELL CR>
           <TELL "Weit oben fliegt die Ladentür auf, und Stiefel stampfen den Schnee ab. „Pip?“, ruft Großvater Tolliver. Außer Atem hat er die ganze Stadt nach einem anderen Weg zum Herzen durchsucht. Er eilt die Treppe vom Arbeitszimmer hinunter, sieht die drehenden Zahnräder und lacht. „Du hast den Weg selbst gefunden. Gut gemacht, Lehrling. Gut gemacht.“" CR CR>
           <COND (,NUTMEG-SAVED
                  <TELL "Nutmeg rollt sich zu Pips Füßen zusammen. Ihr geflicktes Fell ist warm">
                  <COND (<IN? ,SCARF ,NUTMEG>
                         <TELL " und ihr neuer roter Schal leuchtet im Kerzenlicht">)>
                  <TELL ". „Ich dachte, ich müsste wieder allein warten“, sagt sie. „Aber hier ist Platz für mich.“" CR CR>)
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
         (T <TELL "Die Vorderfelge schleift am Torpfosten. Pip muss den ganzen Wagen anschieben." CR>)>)
          (<VERB? EXAMINE>
           <COND (,CART-MOVED <TELL "Vier rostige Linien enden gleich hinter dem Tor. Die Ränder stehen jetzt frei von dem Pfosten." CR>) (T <TELL "Die Vorderfelge hat einen hellen Streifen auf dem Torpfosten gerieben, die Hinterräder sitzen noch direkt auf den Schienen." CR>)>)>>

<ROUTINE DETAIL-SAILBOAT-F ()
    <COND (<VERB? PUSH> <TELL "Der Rumpf schaukelt zweimal und ruht dann auf seinem Kiel." CR>)
          (<VERB? PLAY> <TELL "Pip bläst in das kleine Segel. „Huuu!“ Das Segelboot schaukelt auf einem eingebildeten Meer aus Sägemehl." CR>)
  (<VERB? RUB> <TELL "Pip fährt mit einem Finger am Rumpf entlang. Der Bug ist so glatt, dass er durch jede Welle gleiten würde." CR>)>>

<ROUTINE DETAIL-WOODEN-TRAIN-F ()
    <COND (<VERB? PUSH> <TELL "Der Zug rollt eine Fingerlänge weit. Sein letztes Rad zieht einen roten Streifen über die Bank." CR>)
  (<VERB? PLAY MOVE> <TELL "„Tschu-tschu!“ Pip zieht den Zug am Riss in der Werkbank entlang. Heute muss der Riss als Gleis herhalten." CR>)
          (<VERB? LISTEN> <TELL "Die kleine Lokomotive ist still. Pip pfeift so leise, dass der Ton in ihren Schornstein passen würde." CR>)>>

<ROUTINE DETAIL-WOODEN-DUCK-F ()
    <COND (<VERB? PUSH> <TELL "Die Ente rollt auf ihrem einen guten Rad im Kreis und stößt gegen Pips Daumen." CR>)
          (<VERB? PLAY> <TELL "„Quak, quak“, sagt Pip für die Ente, die es selbst noch nicht kann. Die Ente neigt sich, als stimme sie zu." CR>)
          (<VERB? KNOCK> <TELL "Pip klopft an den hohlen Bauch der Ente. Ein kleines hölzernes Glucksen antwortet – das kommt einem Quaken nahe genug." CR>)>>

<ROUTINE MUSIC-TOOTH-F ()
    <COND (<VERB? RUB> <TELL "Ein winziges Summen kitzelt Pips Fingerspitze, während der Ton verklingt." CR>)>>

<ROUTINE DISTANT-TICK-F ()
    <COND (<VERB? LISTEN> <TELL "Tick ... tick. Unter dem Schreibtisch ist es am lautesten; dort führt der Weg durch die Dielen hinab." CR>)>>

<ROUTINE DETAIL-PAINT-MARK-F ()
    <COND (<VERB? READ> <TELL "Der rote Pfeil zeigt nach Osten zum Briefkasten." CR>)
          (<VERB? FOLLOW> <DO-WALK ,P?EAST>)
          (<VERB? RUB> <TELL "Die Farbe ist trocken und blättert ein wenig ab. Wer den Pfeil gemalt hat, hatte es eilig." CR>)>>

<ROUTINE COUNTER-STEPS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-DOWN> <DO-WALK ,P?DOWN>)>>

<ROUTINE LOFT-RUNGS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-DOWN> <DO-WALK ,P?DOWN>)>>

<ROUTINE STUDY-STAIRS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-DOWN THROUGH> <DO-WALK ,P?OUT>)>>

<ROUTINE RACK-TOOL-F ()
    <COND (<VERB? TAKE>
           <V-TAKE>
           <COND (<IN? ,PRSO ,WINNER> <FCLEAR ,PRSO ,NDESCBIT>)>
           <RTRUE>)>>

<ROUTINE SQUARE-PATHS-F ()
    <COND (<VERB? RUB>
           <TELL "Das hölzerne Pflaster ist von vielen Jahren kleiner Schritte rund und glatt abgenutzt: Spielzeugfüße, Gnomenfüße und Kinderstiefel." CR>)
          (<VERB? FOLLOW>
           <TELL "Die Wege schlängeln sich in alle Richtungen. Der rote Pfeil auf dem Pflaster zeigt nach Osten zum Briefkasten." CR>)
          (<VERB? KNOCK>
           <TELL "Pip stampft auf dem Pflaster. Tock, tock – die hohlen kleinen Holzklötze klingen wie das Xylofon eines Riesen." CR>)>>

<ROUTINE MAILBOX-SNOW-F ()
    <COND (<VERB? PLAY>
           <TELL "Pip schaufelt eine kleine Höhle in die Schneewehe, gerade groß genug zum Hineinsetzen. Hier im Windschatten ist es überraschend gemütlich." CR>)
          (<VERB? KICK RUB>
           <TELL "Die Schneewehe hat eine harte Kruste. Pips Stiefel bricht knirschend hindurch in den Pulverschnee darunter." CR>)>>

<ROUTINE TOWN-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Wrenfold ist eine kleine Stadt mit schiefen Dächern und verschneiten Schornsteinen. Heute Nacht ist jedes Fenster dunkel. In jedem Haus, das weiß Pip, liegen Spielzeuge ganz still." CR>)
          (<VERB? LISTEN>
           <TELL "Die ganze Stadt ist verstummt. Keine Spieldosen, keine Zinntrommeln, keine Spielzeugzüge, die unter Betten entlangrasseln. Nur der Uhrturm tickt." CR>)>>

<ROUTINE DEN-ENTRANCE-F ()
    <COND (<VERB? RUB>
           <TELL "Ein paar orangefarbene Haare hängen am Draht. Jemand kommt und geht häufig auf diesem Weg." CR>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an eine Kiste neben der Öffnung. Vom Bett her ist ein leises, erschrockenes Schnuppern zu hören." CR>)>>

<ROUTINE BENCH-SHAVINGS-F ()
    <COND (<VERB? SMELL>
           <TELL "Die Späne riechen nach frischer Zeder, süß und sauber wie das Innere eines neuen Bleistifts." CR>)
          (<VERB? PLAY KICK>
   <TELL "Pip wirft einen gerollten Span in die Luft und fängt ihn auf dem Kopf. Was für ein feiner Hut!" CR>)
          (<VERB? TAKE>
   <TELL "Pip hebt einen gerollten Span auf und legt ihn wieder hin. Heute Nacht gibt es Wichtigeres zu tragen." CR>)>>

<ROUTINE WORK-LAMP-F ()
    <COND (<VERB? RUB>
           <TELL "Der Messingschirm ist warm. Pip hält die Hände nahe daran und spürt, wie die Kälte aus den Fingern weicht." CR>)
          (<VERB? SMELL>
           <TELL "Die Lampe riecht nach warmem Messing und ein wenig nach Lampenöl. So riecht es, wenn Großvater bis spät arbeitet." CR>)
          (<VERB? MOVE PUSH>
           <TELL "Der Gelenkarm schwingt ein wenig, und der goldene Lichtkreis gleitet über das halbfertige Spielzeug." CR>)>>

<ROUTINE HEART-CHAMBER-F ()
    <COND (<VERB? RUB>
           <TELL "Pip legt eine Hand auf das nächste Rohr. ">
     <COND (,KEY-WOUND <TELL "Bei jedem Herzschlag ist ein sanftes Pochen zu spüren. Es fühlt sich warm an wie eine schlafende Katze." CR>)
                 (T <TELL "Es ist kalt und still." CR>)>)
          (<VERB? KNOCK LISTEN>
           <TELL "Pip klopft an ein Rohr. Ting – der Ton steigt zur Decke und kehrt aus der Ferne zurück, als lauschte die ganze Werkstatt." CR>)>>

<ROUTINE BENCH-SHELF-F ()
    <COND (<VERB? RUB>
           <TELL "Pip fährt mit einer Hand am Holz entlang. Es ist rau und voller kleiner Kerben; eine davon hat fast genau die Form eines Sterns." CR>)
          (<VERB? KNOCK>
           <TELL "Tock, tock. Die Werkzeuge am Gestell klirren zur Antwort." CR>)>>

<ROUTINE COUNTER-TOP-F ()
    <COND (<VERB? RUB>
           <TELL "Pip fährt mit einem Finger über das polierte Holz. Es quietscht, und an Pips Finger bleibt ein wenig Staub zurück." CR>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an die Arbeitsplatte. Hinter dem Glas rasseln die ausgestellten Spielzeuge leise." CR>)>>

<ROUTINE WORKSHOP-HEART-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Spielzeuge stehen im Kreis um die große Messingmaschine.">
           <COND (,KEY-WOUND
                  <TELL " Die Rohre summen. Zwischen den Spielzeugen sind Plätze auf dem Boden neben dem Herzen frei.">)
                 (T
                  <TELL " Die Messingrohre sind still und kalt.">)>
           <TELL " Der enge Gang führt zurück ins Arbeitszimmer." CR>)>>

;"Optional field routes."

;"Adventure-specific optional routes. Each repair is monotone and cannot make the original route unwinnable."

<ROUTINE WT-SCARRED-CLAMP-F ()
 <COND (<AND <VERB? EXAMINE SPIN TURN> <FSET? ,WT-SCARRED-CLAMP ,TOUCHBIT>>
        <TELL "Der Draht hängt frei über der Kerbe. Kein Quietschen." CR> <RTRUE>)
       (<VERB? EXAMINE> <THIS-IS-IT ,WT-SCARRED-CLAMP> <TELL "Tolliver sägte eine Seite der Klemme so niedrig, dass ein Lehrling sie erreichen konnte. Seit Jahren ist sie nicht mehr so geschlossen worden." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-SCARRED-CLAMP>
        <FSET ,WT-SCARRED-CLAMP ,TOUCHBIT>
        <TELL "Pip dreht die Klemme eine halbe Umdrehung. Der Draht reibt nicht länger an der Schramme." CR> <RTRUE>)>>


<ROUTINE WT-LACED-RUNG-F ()
 <COND (<AND <VERB? EXAMINE MOVE> <FSET? ,WT-LACED-RUNG ,TOUCHBIT>>
        <TELL "Pips Zeh passt genau in die Drahtschlaufe." CR> <RTRUE>)
       (<VERB? EXAMINE> <THIS-IS-IT ,WT-LACED-RUNG> <TELL "Ein alter Draht bindet die gesprungene Sprosse an den stabilsten Balken. Sie wird halten, wenn Pip sein Gewicht nahe ihrer Mitte lässt." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-LACED-RUNG>
        <FSET ,WT-LACED-RUNG ,TOUCHBIT>
        <TELL "Pip zieht das lose Drahtende durch die Bindung und schafft genug Platz für die Zehenspitzen." CR> <RTRUE>)>>

<ROUTINE WT-YELLOW-LENS-F ()
 <COND (<AND <VERB? EXAMINE SPIN TURN> <FSET? ,WT-YELLOW-LENS ,TOUCHBIT>>
        <TELL "Ein einziger bernsteinfarbener Lichtkreis liegt auf dem Platz." CR> <RTRUE>)
       (<VERB? EXAMINE> <THIS-IS-IT ,WT-YELLOW-LENS> <TELL "Die matte Seite mildert das Licht. Sie sollte zu den Schlafenden zeigen, nicht zum kalten Spiegel." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-YELLOW-LENS>
        <FSET ,WT-YELLOW-LENS ,TOUCHBIT>
        <TELL "Pip dreht die trübe Seite zum Platz. Aus zwei grellen Punkten wird ein weicher Lichtkreis." CR> <RTRUE>)>>


<ROUTINE WT-HINGED-SLOT-F ()
 <COND (<AND <VERB? EXAMINE OPEN> <FSET? ,WT-HINGED-SLOT ,OPENBIT>>
        <TELL "Ein Luftzug streicht durch den offenen Schlitz." CR> <RTRUE>)
       (<VERB? EXAMINE> <THIS-IS-IT ,WT-HINGED-SLOT> <TELL "Ein Stück Draht repariert die Feder, ohne die abgeplatzte Aufschrift RÜCKSENDUNG zu verdecken." CR> <RTRUE>)
       (<VERB? OPEN> <THIS-IS-IT ,WT-HINGED-SLOT>
        <FSET ,WT-HINGED-SLOT ,OPENBIT>
        <TELL "Der Schlitz knarrt auf und bleibt einen Finger breit geöffnet." CR> <RTRUE>)>>


<ROUTINE WT-RUNG-CRADLE-F ()
 <COND (<AND <VERB? EXAMINE PUSH> <FSET? ,WT-RUNG-CRADLE ,TOUCHBIT>>
        <TELL "Die Halterung liegt flach an. Hier könnte ein Huf sicher stehen." CR> <RTRUE>)
       (<VERB? EXAMINE> <THIS-IS-IT ,WT-RUNG-CRADLE> <TELL "Hinter der Halterung liegt eine stumpfe Stufe, die Hufe von den Metallspänen fernhält. Der untere Weg ist für lockere Gelenke markiert." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-RUNG-CRADLE>
        <FSET ,WT-RUNG-CRADLE ,TOUCHBIT>
        <TELL "Pip drückt die Halterung flach an die Wand und macht ihre stumpfste Kante zu einem Tritt." CR> <RTRUE>)>>


<ROUTINE WT-WOVEN-HASP-F ()
 <COND (<AND <VERB? EXAMINE RAISE OPEN> <FSET? ,WT-WOVEN-HASP ,TOUCHBIT>>
        <TELL "Die Wollzunge liegt frei. Noch immer duftet es nach Zimt." CR> <RTRUE>)
       (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOVEN-HASP> <TELL "Eine geflochtene Zunge aus Wolle hält den Deckel der Truhe zu. Sie lässt sich anheben." CR> <RTRUE>)
       (<VERB? RAISE OPEN> <THIS-IS-IT ,WT-WOVEN-HASP>
        <FSET ,WT-WOVEN-HASP ,TOUCHBIT>
        <TELL "Pip hebt die Zunge. Der Deckel öffnet sich einen Spalt und duftet nach Zimt." CR> <RTRUE>)>>


<ROUTINE WT-BENCH-ROUNDS ()
 <COND (,REPAIR-BOOK-OPEN <TELL "Schließe das Reparaturbuch, bevor du die Werkbank verlässt." CR> <RFALSE>)
       (T <RETURN ,WT-LAMP-PLATFORM>)>>

<ROUTINE WT-ROUNDS-EPILOGUE ()
 <COND (<FSET? ,WT-YELLOW-LENS ,TOUCHBIT>
        <TELL "Im weichen gelben Licht öffnen sich die bemalten Augen, ein Paar nach dem anderen." CR>)>
 <COND (<IN? ,WT-PURL ,WT-GROUND-REST>
        <TELL "Zum ersten Mal seit Jahren kommt die Morgenpost zu spät. Purl verschläft das erste Läuten." CR>)>>

<ROUTINE WT-ROUNDS-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,WT-LAMP-PLATFORM>
        <CHOICE "wt.1.1.inspect" "verkratzte Klemme untersuchen" "untersuche klemme" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.1.1.action" "verkratzte Klemme drehen" "drehe klemme" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.1.1.down" "Weiter: Werkbankoberfläche" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-LADDER-OF-AMBER>
        <CHOICE "wt.2.1.inspect" "umschnürte Sprosse untersuchen" "untersuche sprosse" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.1.action" "umschnürte Sprosse ziehen" "ziehe sprosse" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.1.north" "Weiter: Bemalte Laternenstufe" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "wt.2.1.down" "Weiter: Uhrenplatz" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-PAINTED-LANTERN-STEP>
        <CHOICE "wt.2.2.inspect" "gelbe Linse untersuchen" "untersuche linse" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.2.2.action" "gelbe Linse drehen" "drehe linse" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.2.2.south" "Weiter: Bernsteinleiter" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-WARM-POST-STEP>
        <CHOICE "wt.3.1.inspect" "Klappschlitz untersuchen" "untersuche klappschlitz" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.3.1.action" "Klappschlitz öffnen" "öffne klappschlitz" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.3.1.up" "Weiter: Briefkasten-Ecke" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-SWARF-STOOP>
        <CHOICE "wt.4.1.inspect" "Sprossenwiege untersuchen" "untersuche sprossenwiege" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.4.1.action" "Sprossenwiege drücken" "drücke sprossenwiege" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.4.1.up" "Weiter: Schrottplatz" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,WT-RAFTER-NOOK>
        <CHOICE "wt.5.1.inspect" "geflochtene Schließe untersuchen" "untersuche schliesse" ,CHOICE-INVESTIGATE 92>
        <CHOICE "wt.5.1.action" "geflochtene Schließe anheben" "hebe schliesse" ,CHOICE-EXPERIMENT 86>
        <CHOICE "wt.5.1.down" "Weiter: Vorratsboden" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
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
    <LTABLE "Lehrling des Spielzeugmachers"
         "Spielzeugmachergeselle"
         "Spielzeugmachermeister"
         "Großmeister der Handwerkskunst"
         "Der letzte Spielzeugmacher">>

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
             "In Tollivers Arbeitszimmer zurückkehren"
             "betritt uhr"
             ,CHOICE-RETURN
             80>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Key found, study accessed"
    (<AND ,KEY-FOUND ,STUDY-ACCESS>
     <CHOICE "workshop-floor.enter-study"
             "Durch die Uhr in Tollivers Arbeitszimmer gehen"
             "betritt uhr"
             ,CHOICE-PROGRESS
             100>
     <CHOICE-DETAILS "group" "move">
     <CHOICE "workshop-floor.go-outside"
             "Durch die Tierklappe in die verschneite Gasse schlüpfen"
             "norden"
             ,CHOICE-PROGRESS
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Key found, study not accessed"
    (<AND ,KEY-FOUND <NOT ,STUDY-ACCESS>>
     <CHOICE "workshop-floor.wind-clock"
             "Die Kuckucksuhr an der Wand aufziehen"
             "kurble uhr"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "workshop-floor.climb-loft"
             "Über die Klappleiter zum Dachboden steigen"
             "oben"
             ,CHOICE-PROGRESS
             85>
     <CHOICE-DETAILS "group" "move">
     <CHOICE "workshop-floor.go-outside"
             "Durch die Tierklappe in die verschneite Gasse schlüpfen"
             "norden"
             ,CHOICE-PROGRESS
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Ladder oiled, can reach loft"
    (<AND ,LADDER-OILED <NOT ,KEY-FOUND>>
     <CHOICE "workshop-floor.climb-loft"
             "Über die Klappleiter zum Dachboden steigen"
             "oben"
             ,CHOICE-PROGRESS
             90>
     <CHOICE-DETAILS "group" "move">
     <CHOICE "workshop-floor.go-outside"
             "Durch die Tierklappe in die verschneite Gasse schlüpfen"
             "norden"
             ,CHOICE-PROGRESS
             70>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Have oil can, ladder not oiled"
    (<AND <IN? ,OIL-CAN ,WINNER> <NOT ,LADDER-OILED> <NOT ,KEY-FOUND>>
     <CHOICE "workshop-floor.oil-ladder"
             "Den rostigen Hebemechanismus ölen"
             "öle mechanismus mit ölkanne"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "workshop-floor.examine-workbench"
             "Die riesige Werkbank untersuchen"
             "untersuche werkbank"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "workshop-floor.climb-workbench"
             "Auf die Werkbank klettern"
             "klettere werkbank"
             ,CHOICE-INVESTIGATE
             70>)

    ;"State: Initial"
    (<NOT ,KEY-FOUND>
     <CHOICE "workshop-floor.examine-workbench"
             "Die riesige Werkbank untersuchen"
             "untersuche werkbank"
             ,CHOICE-INVESTIGATE
             90>
     <CHOICE "workshop-floor.examine-hook"
             "Den leeren Schlüsselhaken untersuchen"
             "untersuche haken"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "workshop-floor.climb-workbench"
             "Auf die Werkbank klettern"
             "klettere werkbank"
             ,CHOICE-INVESTIGATE
             88>
     <COND (<FSET? ,OIL-CAN ,INVISIBLE>
            <CHOICE "workshop-floor.look-under-workbench"
                    "Unter die Werkbank spähen"
                    "schau unter werkbank"
                    ,CHOICE-INVESTIGATE
                    85>)
           (<IN? ,OIL-CAN ,WORKSHOP-FLOOR>
            <CHOICE "workshop-floor.take-oil-can"
                    "Die kleine Ölkanne unter der Werkbank hervorziehen"
                    "nimm ölkanne"
                    ,CHOICE-PROGRESS
                    85>)>)>
   <COND
     (<FSET? ,TOOL-BENCH ,TOUCHBIT>
      <CHOICE "workshop-floor.go-toolbench"
              "Zur Werkzeugbank gehen"
              "osten"
              ,CHOICE-RETURN
              75>
      <CHOICE-DETAILS "group" "move">)
     (T
      <CHOICE "workshop-floor.go-toolbench"
              "Zur Werkzeugbank gehen"
              "osten"
              ,CHOICE-PROGRESS
              75>
      <CHOICE-DETAILS "group" "move">)>>

;"=== WORKBENCH TOP ==="

<ROUTINE SUGGEST-WORKBENCH-TOP ()
  <COND
    (,REPAIR-BOOK-OPEN
     <CHOICE "workbench-top.read-repair-book"
             "Großvaters Reparaturbuch lesen"
             "lies buch"
             ,CHOICE-INVESTIGATE
             90>
     <CHOICE "workbench-top.close-repair-book"
             "Das Reparaturbuch schließen"
             "schließe buch"
             ,CHOICE-PROGRESS
             110>)
    (T
     <CHOICE "workbench-top.open-repair-book"
             "Großvaters bebildertes Reparaturbuch öffnen"
             "öffne buch"
             ,CHOICE-PROGRESS
             110>
     <CHOICE "workbench-top.examine-toys"
             "Großvaters halbfertige Spielsachen ansehen"
             "untersuche spielzeug"
             ,CHOICE-INVESTIGATE
             70>
     <CHOICE "workbench-top.go-down"
             "Zum Werkstattboden hinunterklettern"
             "unten"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)>>

;"=== TOOL-BENCH ==="

<ROUTINE SUGGEST-TOOL-BENCH ()
  <COND
    ;"State: Bertrand wound"
    (,BERTRAND-WOUND
     <CHOICE "tool-bench.climb-countertop"
             "Über Kiste, Stuhl und Bücher zur Arbeitsplatte klettern"
             "oben"
             ,CHOICE-PROGRESS
             90>
     <CHOICE-DETAILS "group" "move">
     <CHOICE "tool-bench.ask-bertrand"
             "Bertrand nach Großvater Tolliver fragen"
             "frage nussknacker nach tolliver"
             ,CHOICE-INTERACT
             70>
     <CHOICE "tool-bench.go-workshop"
             "Zum Werkstattboden zurückkehren"
             "westen"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Bertrand not wound, have key"
    (<AND <NOT ,BERTRAND-WOUND> <IN? ,BERTRAND-KEY ,WINNER>>
     <CHOICE "tool-bench.wind-bertrand"
             "Den Nussknacker aufziehen"
             "kurble nussknacker"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "tool-bench.examine-bertrand"
             "Bertrand genauer betrachten"
             "untersuche nussknacker"
             ,CHOICE-INVESTIGATE
             70>
     <CHOICE "tool-bench.go-workshop"
             "Zum Werkstattboden zurückkehren"
             "westen"
             ,CHOICE-RETURN
             55>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Bertrand not wound, no key"
    (<NOT ,BERTRAND-WOUND>
     <CHOICE "tool-bench.take-key"
             "Den Aufziehschlüssel aus Bertrands Rücken nehmen"
             "nimm schlüssel"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "tool-bench.examine-bertrand"
             "Bertrand genauer betrachten"
             "untersuche nussknacker"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "tool-bench.go-workshop"
             "Zum Werkstattboden zurückkehren"
             "westen"
             ,CHOICE-RETURN
             55>
     <CHOICE-DETAILS "group" "move">)>>

;"=== COUNTERTOP ==="

<ROUTINE SUGGEST-COUNTERTOP ()
  <COND
    ;"State: Marzipan has button"
    (,MARZIPAN-BUTTON
     <CHOICE "countertop.ask-fox"
             "Marzipan nach dem Fuchs fragen"
             "frage puppe nach fuchs"
             ,CHOICE-INVESTIGATE
             90>
     <CHOICE "countertop.ask-key"
             "Marzipan nach dem Werkstattschlüssel fragen"
             "frage puppe nach schlüssel"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "countertop.go-down"
             "Zur Werkzeugbank hinunterklettern"
             "unten"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Case open, items remaining"
    (<AND <FSET? ,DISPLAY-CASE ,OPENBIT>
          <OR <IN? ,TIN-SOLDIER ,DISPLAY-CASE>
              <IN? ,MUSIC-BOX ,DISPLAY-CASE>>>
     <CHOICE "countertop.take-soldier"
             "Den Zinnsoldaten aus der Vitrine nehmen"
             "nimm soldat"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "countertop.take-music-box"
             "Die silberne Spieluhr nehmen"
             "nimm spieldose"
             ,CHOICE-PROGRESS
             85>
     <CHOICE "countertop.take-button"
             "Den Ersatzknopf neben der Puppe nehmen"
             "nimm knopf"
             ,CHOICE-INVESTIGATE
             75>
     <CHOICE "countertop.give-button"
             "Der Stoffpuppe den Knopf geben"
             "gib knopf zu puppe"
             ,CHOICE-INTERACT
             80>
     <CHOICE "countertop.go-down"
             "Zur Werkzeugbank hinunterklettern"
             "unten"
             ,CHOICE-RETURN
             55>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Case open, empty — button still on surface"
    (<AND <FSET? ,DISPLAY-CASE ,OPENBIT>
          <NOT <IN? ,TIN-SOLDIER ,DISPLAY-CASE>>
          <NOT <IN? ,MUSIC-BOX ,DISPLAY-CASE>>>
     <CHOICE "countertop.take-button"
             "Den Ersatzknopf neben der Puppe nehmen"
             "nimm knopf"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "countertop.give-button"
             "Der Stoffpuppe den Knopf geben"
             "gib knopf zu puppe"
             ,CHOICE-INTERACT
             85>
     <CHOICE "countertop.ask-fox"
             "Marzipan nach dem Fuchs fragen"
             "frage puppe nach fuchs"
             ,CHOICE-INVESTIGATE
             75>
     <CHOICE "countertop.go-down"
             "Zur Werkzeugbank hinunterklettern"
             "unten"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Case closed"
    (<NOT <FSET? ,DISPLAY-CASE ,OPENBIT>>
     <CHOICE "countertop.open-case"
             "Die staubige Glasvitrine öffnen"
             "öffne vitrine"
             ,CHOICE-INVESTIGATE
             90>
     <CHOICE "countertop.ask-marzipan"
             "Marzipan nach Großvater Tolliver fragen"
             "frage puppe nach tolliver"
             ,CHOICE-INTERACT
             75>
     <CHOICE "countertop.go-down"
             "Zur Werkzeugbank hinunterklettern"
             "unten"
             ,CHOICE-RETURN
             55>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Default"
    (T
     <CHOICE "countertop.ask-fox"
             "Marzipan nach dem Fuchs fragen"
             "frage puppe nach fuchs"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "countertop.ask-key"
             "Marzipan nach dem Werkstattschlüssel fragen"
             "frage puppe nach schlüssel"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "countertop.give-button"
             "Der Stoffpuppe den Knopf geben"
             "gib knopf zu puppe"
             ,CHOICE-INTERACT
             75>
     <CHOICE "countertop.go-down"
             "Zur Werkzeugbank hinunterklettern"
             "unten"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)>>

;"=== STORAGE-LOFT ==="

<ROUTINE SUGGEST-STORAGE-LOFT ()
  <COND
    ;"State: Toy box open, doll arm inside"
    (<AND <FSET? ,TOY-BOX ,OPENBIT> <IN? ,DOLL-ARM ,TOY-BOX>>
     <CHOICE "loft.take-doll-arm"
             "Den Porzellanarm aus dem Karton nehmen"
             "nimm puppenarm"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "loft.read-journal"
             "Tollivers ledernes Tagebuch lesen"
             "lies tagebuch"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "loft.wind-old-tick"
             "Die alte Kuckucksuhr aufziehen"
             "kurble uhr"
             ,CHOICE-INVESTIGATE
             75>
     <CHOICE "loft.go-down"
             "Zur Werkstatt hinunterklettern"
             "unten"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Toy box closed"
    (<NOT <FSET? ,TOY-BOX ,OPENBIT>>
     <CHOICE "loft.open-box"
             "Den staubigen Karton öffnen"
             "öffne karton"
             ,CHOICE-INVESTIGATE
             90>
     <CHOICE "loft.wind-old-tick"
             "Die alte Kuckucksuhr aufziehen"
             "kurble uhr"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "loft.read-journal"
             "Tollivers ledernes Tagebuch lesen"
             "lies tagebuch"
             ,CHOICE-INVESTIGATE
             75>
     <CHOICE "loft.go-down"
             "Zur Werkstatt hinunterklettern"
             "unten"
             ,CHOICE-RETURN
             55>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Old Tick heard"
    (,OLD-TICK-HEARD
     <CHOICE "loft.ask-tick-tolliver"
             "Old Tick nach Großvater Tolliver fragen"
             "frage uhr nach tolliver"
             ,CHOICE-INTERACT
             85>
     <CHOICE "loft.read-journal"
             "Tollivers ledernes Tagebuch lesen"
             "lies tagebuch"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "loft.wind-old-tick"
             "Die alte Kuckucksuhr aufziehen"
             "kurble uhr"
             ,CHOICE-INVESTIGATE
             70>
     <CHOICE "loft.go-down"
             "Zur Werkstatt hinunterklettern"
             "unten"
             ,CHOICE-RETURN
             60>
     <CHOICE-DETAILS "group" "move">)

    ;"State: Default"
    (T
     <CHOICE "loft.wind-old-tick"
             "Die alte Kuckucksuhr aufziehen"
             "kurble uhr"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "loft.read-journal"
             "Tollivers ledernes Tagebuch lesen"
             "lies tagebuch"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "loft.open-box"
             "Den staubigen Karton öffnen"
             "öffne karton"
             ,CHOICE-INVESTIGATE
             70>
     <CHOICE "loft.go-down"
             "Zur Werkstatt hinunterklettern"
             "unten"
             ,CHOICE-RETURN
             55>
     <CHOICE-DETAILS "group" "move">)>>

;"=== SNOWY-ALLEY ==="

<ROUTINE SUGGEST-SNOWY-ALLEY ()
  <CHOICE "alley.examine-footprints"
          "Die kleinen Fuchsspuren untersuchen"
          "untersuche spuren"
          ,CHOICE-INVESTIGATE
          90>
  <CHOICE "alley.examine-snow"
          "Den frischen Schnee ansehen"
          "untersuche schnee"
          ,CHOICE-INVESTIGATE
          60>
  <MOVE-CHOICE "alley.go-clock-square"
               "Den Spuren nach Osten zum Uhrenplatz folgen"
               "osten"
               ,CHOICE-PROGRESS
               85>
  <MOVE-CHOICE "alley.go-workshop"
               "Durch die Tierklappe zur Werkstatt zurückkehren"
               "süden"
               ,CHOICE-RETURN
               55>>

;"=== CLOCK-SQUARE ==="

<ROUTINE SUGGEST-CLOCK-SQUARE ()
  <COND
    ;"State: Tower wound"
    (,TOWER-WOUND
     <CHOICE "square.examine-tower"
             "Den Uhrturm untersuchen"
             "untersuche turm"
             ,CHOICE-INVESTIGATE
             75>
     <MOVE-CHOICE "square.go-alley"
                  "In die verschneite Gasse zurückkehren"
                  "westen"
                  ,CHOICE-RETURN
                  65>
     <MOVE-CHOICE "square.go-mailbox"
                  "Nach Osten zur Briefkastenecke gehen"
                  "osten"
                  ,CHOICE-PROGRESS
                  70>
     <MOVE-CHOICE "square.go-scrap-yard"
                  "Nach Süden zum Schrottplatz gehen"
                  "süden"
                  ,CHOICE-PROGRESS
                  70>)

    ;"State: Tower not wound, have soldier"
    (<AND <NOT ,TOWER-WOUND> <IN? ,TIN-SOLDIER ,WINNER>>
     <CHOICE "square.wind-tower"
             "Den Mechanismus des Uhrturms aufziehen"
             "kurble mechanismus"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "square.examine-tower"
             "Den Uhrturm untersuchen"
             "untersuche turm"
             ,CHOICE-INVESTIGATE
             70>
     <MOVE-CHOICE "square.go-alley"
                  "In die verschneite Gasse zurückkehren"
                  "westen"
                  ,CHOICE-RETURN
                  55>
     <MOVE-CHOICE "square.go-mailbox"
                  "Nach Osten zur Briefkastenecke gehen"
                  "osten"
                  ,CHOICE-PROGRESS
                  65>
     <MOVE-CHOICE "square.go-scrap-yard"
                  "Nach Süden zum Schrottplatz gehen"
                  "süden"
                  ,CHOICE-PROGRESS
                  65>)

    ;"State: Tower not wound"
    (T
     <CHOICE "square.examine-tower"
             "Den Uhrturm untersuchen"
             "untersuche turm"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "square.examine-winding"
             "Den Aufziehmechanismus am Fuß des Turms ansehen"
             "untersuche mechanismus"
             ,CHOICE-INVESTIGATE
             75>
     <MOVE-CHOICE "square.go-alley"
                  "In die verschneite Gasse zurückkehren"
                  "westen"
                  ,CHOICE-RETURN
                  60>
     <MOVE-CHOICE "square.go-mailbox"
                  "Nach Osten zur Briefkastenecke gehen"
                  "osten"
                  ,CHOICE-PROGRESS
                  70>
     <MOVE-CHOICE "square.go-scrap-yard"
                  "Nach Süden zum Schrottplatz gehen"
                  "süden"
                  ,CHOICE-PROGRESS
                  70>)>>

;"=== MAILBOX-CORNER ==="

<ROUTINE SUGGEST-MAILBOX-CORNER ()
  <COND
    ;"State: Scarf not taken"
    (<NOT <IN? ,SCARF ,WINNER>>
     <CHOICE "mailbox.take-scarf"
             "Den roten Wollschal aus dem Schnee nehmen"
             "nimm schal"
             ,CHOICE-PROGRESS
             95>
     <CHOICE "mailbox.ask-fox"
             "Den Briefkasten nach dem Fuchs fragen"
             "frage briefkasten nach fuchs"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "mailbox.read-letter"
             "Den zerknitterten Brief lesen"
             "lies brief"
             ,CHOICE-INVESTIGATE
             80>
     <MOVE-CHOICE "mailbox.go-square"
                  "Zum Uhrenplatz zurückkehren"
                  "westen"
                  ,CHOICE-RETURN
                  60>)

    ;"State: Scarf taken"
    (T
     <CHOICE "mailbox.ask-fox"
             "Den Briefkasten nach dem Fuchs fragen"
             "frage briefkasten nach fuchs"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "mailbox.read-letter"
             "Den zerknitterten Brief lesen"
             "lies brief"
             ,CHOICE-INVESTIGATE
             75>
     <CHOICE "mailbox.examine-letters"
             "Die Briefe im Briefkasten ansehen"
             "untersuche briefe"
             ,CHOICE-INVESTIGATE
             65>
     <MOVE-CHOICE "mailbox.go-square"
                  "Zum Uhrenplatz zurückkehren"
                  "westen"
                  ,CHOICE-RETURN
                  60>)>>

;"=== SCRAP-YARD ==="

<ROUTINE SUGGEST-SCRAP-YARD ()
  <COND
    ;"State: Cart moved"
    (,CART-MOVED
     <MOVE-CHOICE "yard.go-fox-den"
                  "Dem Weg nach Osten zum Fuchsbau folgen"
                  "osten"
                  ,CHOICE-PROGRESS
                  90>
     <CHOICE "yard.examine-cart"
             "Den Schrottwagen untersuchen"
             "untersuche wagen"
             ,CHOICE-INVESTIGATE
             65>
     <MOVE-CHOICE "yard.go-square"
                  "Zum Uhrenplatz zurückkehren"
                  "norden"
                  ,CHOICE-RETURN
                  60>)

    ;"State: Cart blocking, have doll head"
    (<AND <NOT ,CART-MOVED> <IN? ,DOLL-HEAD ,WINNER>>
     <CHOICE "yard.give-head"
             "Dem Schrottwagen den Puppenkopf geben"
             "gib puppenkopf zu wagen"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "yard.examine-cart"
             "Den Schrottwagen untersuchen"
             "untersuche wagen"
             ,CHOICE-INVESTIGATE
             70>
     <MOVE-CHOICE "yard.go-square"
                  "Zum Uhrenplatz zurückkehren"
                  "norden"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Cart blocking"
    (<NOT ,CART-MOVED>
     <CHOICE "yard.examine-cart"
             "Den Schrottwagen untersuchen"
             "untersuche wagen"
             ,CHOICE-INVESTIGATE
             90>
     <COND (<FSET? ,DOLL-HEAD ,INVISIBLE>
            <CHOICE "yard.search-piles"
                    "Den Schnee von den Spielzeughaufen fegen"
                    "durchsuche haufen"
                    ,CHOICE-INVESTIGATE
                    85>)
           (<IN? ,DOLL-HEAD ,SCRAP-YARD>
            <CHOICE "yard.take-head"
                    "Den Porzellankopf aus dem Schrott nehmen"
                    "nimm puppenkopf"
                    ,CHOICE-PROGRESS
                    85>)>
     <CHOICE "yard.examine-doll"
             "Die kopflose Puppe im Wagen ansehen"
             "untersuche puppe"
             ,CHOICE-INVESTIGATE
             70>
     <MOVE-CHOICE "yard.go-square"
                  "Zum Uhrenplatz zurückkehren"
                  "norden"
                  ,CHOICE-RETURN
                  55>)>>

;"=== FOX-DEN ==="

<ROUTINE SUGGEST-FOX-DEN ()
  <COND
    ;"State: Trust -1 (hostile)"
    (<EQUAL? ,NUTMEG-TRUST -1>
     <CHOICE "den.say-sorry"
             "Nutmeg sagen, dass es Pip leidtut"
             "erzähl fuchs"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "den.examine-nutmeg"
             "Nutmeg aus der Ferne betrachten"
             "untersuche fuchs"
             ,CHOICE-INVESTIGATE
             70>
     <CHOICE "den.examine-candle"
             "Die Spielzeugkerze flackern sehen"
             "untersuche kerze"
             ,CHOICE-INVESTIGATE
             55>
     <MOVE-CHOICE "den.go-scrap-yard"
                  "Den Bau verlassen und zum Schrottplatz zurückkehren"
                  "westen"
                  ,CHOICE-RETURN
                  65>)

    ;"State: Trust 3+ (trusting) — key available"
    (<G? ,NUTMEG-TRUST 2>
     <CHOICE "den.take-key"
             "Den Werkstattschlüssel von Nutmeg nehmen"
             "nimm schlüssel"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "den.ask-key"
             "Nutmeg nach dem Werkstattschlüssel fragen"
             "frage fuchs nach schlüssel"
             ,CHOICE-INTERACT
             80>
     <CHOICE "den.tell-tolliver"
             "Nutmeg von Großvater Tolliver erzählen"
             "erzähl fuchs über tolliver"
             ,CHOICE-INTERACT
             75>
     <MOVE-CHOICE "den.go-scrap-yard"
                  "Den Bau verlassen und zum Schrottplatz zurückkehren"
                  "westen"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Trust 2 (softening) — key available"
    (<EQUAL? ,NUTMEG-TRUST 2>
     <CHOICE "den.take-key"
             "Den Werkstattschlüssel von Nutmeg nehmen"
             "nimm schlüssel"
             ,CHOICE-PROGRESS
             95>
     <CHOICE "den.tell-tolliver"
             "Nutmeg von Großvater Tolliver erzählen"
             "erzähl fuchs über tolliver"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "den.ask-key"
             "Nutmeg nach dem Werkstattschlüssel fragen"
             "frage fuchs nach schlüssel"
             ,CHOICE-INVESTIGATE
             80>
     <CHOICE "den.give-string"
             "Nutmeg das Wollknäuel anbieten"
             "gib ball zu fuchs"
             ,CHOICE-INTERACT
             75>
     <MOVE-CHOICE "den.go-scrap-yard"
                  "Den Bau verlassen und zum Schrottplatz zurückkehren"
                  "westen"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Trust 1 (wary) — key available"
    (<EQUAL? ,NUTMEG-TRUST 1>
     <CHOICE "den.take-key"
             "Den Werkstattschlüssel von Nutmeg nehmen"
             "nimm schlüssel"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "den.give-string"
             "Nutmeg das Wollknäuel anbieten"
             "gib ball zu fuchs"
             ,CHOICE-PROGRESS
             85>
     <CHOICE "den.tell-tolliver"
             "Nutmeg von Großvater Tolliver erzählen"
             "erzähl fuchs über tolliver"
             ,CHOICE-PROGRESS
             80>
     <CHOICE "den.ask-key"
             "Nutmeg nach dem Werkstattschlüssel fragen"
             "frage fuchs nach schlüssel"
             ,CHOICE-INVESTIGATE
             70>
     <MOVE-CHOICE "den.go-scrap-yard"
                  "Den Bau verlassen und zum Schrottplatz zurückkehren"
                  "westen"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Trust 0 (initial)"
    (T
     <CHOICE "den.examine-nutmeg"
             "Nutmeg aus der Ferne betrachten"
             "untersuche fuchs"
             ,CHOICE-INVESTIGATE
             90>
     <CHOICE "den.give-scarf"
             "Nutmeg den roten Wollschal geben"
             "gib schal zu fuchs"
             ,CHOICE-PROGRESS
             85>
     <CHOICE "den.tell-tolliver"
             "Nutmeg von Großvater Tolliver erzählen"
             "erzähl fuchs über tolliver"
             ,CHOICE-INTERACT
             75>
     <MOVE-CHOICE "den.go-scrap-yard"
                  "Den Bau verlassen und zum Schrottplatz zurückkehren"
                  "westen"
                  ,CHOICE-RETURN
                  60>)>>

;"=== TOLLIVER-STUDY ==="

<ROUTINE SUGGEST-TOLLIVER-STUDY ()
  <COND
    ;"State: Both read"
    (<AND ,STUDY-JOURNAL-READ ,DIAGRAM-READ>
     <CHOICE "study.examine-desk"
             "Den vollgestellten Schreibtisch untersuchen"
             "untersuche schreibtisch"
             ,CHOICE-INVESTIGATE
             65>
     <CHOICE "study.examine-coat"
             "Tollivers abgetragenen Mantel untersuchen"
             "untersuche mantel"
             ,CHOICE-INVESTIGATE
             55>
     <MOVE-CHOICE "study.go-heart"
                  "Zum Herzen der Werkstatt hinabsteigen"
                  "unten"
                  ,CHOICE-PROGRESS
                  95>
     <MOVE-CHOICE "study.go-workshop"
                  "Zum Werkstattboden zurückkehren"
                  "raus"
                  ,CHOICE-RETURN
                  60>)

    ;"State: Diagram not read"
    (<NOT ,DIAGRAM-READ>
     <CHOICE "study.read-diagram"
             "Die handgezeichnete Aufziehanleitung lesen"
             "lies zeichnung"
             ,CHOICE-PROGRESS
             100>
     <CHOICE "study.read-journal"
             "Tollivers letzten Tagebucheintrag lesen"
             "lies tagebuch"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "study.examine-desk"
             "Den vollgestellten Schreibtisch untersuchen"
             "untersuche schreibtisch"
             ,CHOICE-INVESTIGATE
             65>
     <MOVE-CHOICE "study.go-workshop"
                  "Zum Werkstattboden zurückkehren"
                  "raus"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Journal not read"
    (<NOT ,STUDY-JOURNAL-READ>
     <CHOICE "study.read-journal"
             "Tollivers letzten Tagebucheintrag lesen"
             "lies tagebuch"
             ,CHOICE-PROGRESS
             95>
     <CHOICE "study.read-diagram"
             "Die handgezeichnete Aufziehanleitung lesen"
             "lies zeichnung"
             ,CHOICE-INVESTIGATE
             85>
     <CHOICE "study.examine-desk"
             "Den vollgestellten Schreibtisch untersuchen"
             "untersuche schreibtisch"
             ,CHOICE-INVESTIGATE
             65>
     <MOVE-CHOICE "study.go-heart"
                  "Zum Herzen der Werkstatt hinabsteigen"
                  "unten"
                  ,CHOICE-PROGRESS
                  80>
     <MOVE-CHOICE "study.go-workshop"
                  "Zum Werkstattboden zurückkehren"
                  "raus"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Default"
    (T
     <CHOICE "study.read-diagram"
             "Die handgezeichnete Aufziehanleitung lesen"
             "lies zeichnung"
             ,CHOICE-PROGRESS
             90>
     <CHOICE "study.read-journal"
             "Tollivers letzten Tagebucheintrag lesen"
             "lies tagebuch"
             ,CHOICE-INVESTIGATE
             85>
     <MOVE-CHOICE "study.go-heart"
                  "Zum Herzen der Werkstatt hinabsteigen"
                  "unten"
                  ,CHOICE-PROGRESS
                  80>
     <MOVE-CHOICE "study.go-workshop"
                  "Zum Werkstattboden zurückkehren"
                  "raus"
                  ,CHOICE-RETURN
                  55>)>>

;"=== WORKSHOP-HEART ==="

<ROUTINE SUGGEST-WORKSHOP-HEART ()
  <COND
    ;"State: Game won"
    (,GAME-WON
     <CHOICE "heart.examine-toys"
             "Die erwachenden Spielsachen beobachten"
             "untersuche spielzeug"
             ,CHOICE-INTERACT
             70>
     <CHOICE "heart.listen"
             "Dem Schlagen des Herzens lauschen"
             "höre mechanismus"
             ,CHOICE-INTERACT
             65>)

    ;"State: Key wound"
    (<AND ,KEY-WOUND <NOT ,GAME-WON>>
     <COND (<AND <IN? ,TIN-SOLDIER ,WINNER>
                  <NOT <IN? ,TIN-SOLDIER ,WORKSHOP-HEART>>>
            <CHOICE "heart.place-soldier"
                    "Den Zinnsoldaten neben das Herz stellen"
                    "platziere soldat"
                    ,CHOICE-PROGRESS
                    95>)>
     <COND (<AND <IN? ,MUSIC-BOX ,WINNER>
                  <NOT <IN? ,MUSIC-BOX ,WORKSHOP-HEART>>>
            <CHOICE "heart.place-music-box"
                    "Die Spieluhr beim Herzen aufstellen"
                    "platziere spieldose"
                    ,CHOICE-PROGRESS
                    90>)>
     <COND (<AND <IN? ,DOLL-ARM ,WINNER>
                  <NOT <IN? ,DOLL-ARM ,WORKSHOP-HEART>>>
            <CHOICE "heart.place-doll-arm"
                    "Den Puppenarm neben das Herz legen"
                    "platziere puppenarm"
                    ,CHOICE-PROGRESS
                    80>)>
     <COND (<AND <IN? ,BUTTON ,WINNER>
                  <NOT <IN? ,BUTTON ,WORKSHOP-HEART>>>
            <CHOICE "heart.place-button"
                    "Den Ersatzknopf an den Fuß des Herzens legen"
                    "platziere knopf"
                    ,CHOICE-PROGRESS
                    75>)>
     <CHOICE "heart.examine-heart"
             "Das Herz der Werkstatt untersuchen"
             "untersuche mechanismus"
             ,CHOICE-INVESTIGATE
             70>
     <CHOICE "heart.listen"
             "Dem Schlagen des Herzens lauschen"
             "höre mechanismus"
             ,CHOICE-INVESTIGATE
             60>
     <MOVE-CHOICE "heart.go-study"
                  "In Tollivers Arbeitszimmer zurückkehren"
                  "oben"
                  ,CHOICE-RETURN
                  55>)

    ;"State: Key not wound"
    (<NOT ,KEY-WOUND>
     <COND (<IN? ,WORKSHOP-KEY ,WINNER>
            <CHOICE "heart.wind-heart"
                    "Den Werkstattschlüssel einsetzen und das Herz aufziehen"
                    "kurble herz"
                    ,CHOICE-PROGRESS
                    100>)>
     <CHOICE "heart.examine-heart"
             "Das Herz der Werkstatt untersuchen"
             "untersuche mechanismus"
             ,CHOICE-INVESTIGATE
             75>
     <CHOICE "heart.examine-slot"
             "Das Messingschlüsselloch in der Mitte des Herzens ansehen"
             "untersuche schlüsselloch"
             ,CHOICE-INVESTIGATE
             70>
     <MOVE-CHOICE "heart.go-study"
                  "In Tollivers Arbeitszimmer zurückkehren"
                  "oben"
                  ,CHOICE-RETURN
                  60>)>>

;"=== GENERIC FALLBACK ==="

<ROUTINE SUGGEST-GENERIC ()
  <CHOICE "generic.look"
          "Sich umsehen"
          "schau"
          ,CHOICE-INVESTIGATE
          80>
  <CHOICE "generic.inventory"
          "Nachsehen, was du bei dir trägst"
          "inventar"
          ,CHOICE-INVESTIGATE
          60>>

;"=== SCENE ROUTINE ==="

<ROUTINE SUGGEST-SCENE ()
  <COND
    (<EQUAL? ,HERE ,WORKSHOP-FLOOR>
     <COND (,KEY-WOUND
            <SCENE "workshop.floor-endgame"
                   "Der Werkstattboden ist von zurückkehrender Magie erwärmt.">)
           (,STUDY-ACCESS
            <SCENE "workshop.floor-study-open"
                   "Die Uhr in der Werkstatt steht offen.">)
           (,LADDER-OILED
            <SCENE "workshop.floor-oiled"
                   "In der Werkstatt ist die Klappleiter zum Dachboden ausgefahren.">)
           (T
            <SCENE "workshop.floor-initial"
                   "Großvater Tollivers Werkstatt, mit Sägemehl auf den Dielen.">)>)

    (<EQUAL? ,HERE ,WORKBENCH-TOP>
     <COND (,REPAIR-BOOK-OPEN
            <SCENE "workbench.top-open"
                   "Auf der Werkbank erhebt sich Tollivers Papierwerkstatt aus dem offenen Reparaturbuch.">)
           (T
            <SCENE "workbench.top-closed"
                   "Auf der Werkbank liegt Tollivers geschlossenes Bilderbuch zwischen halbfertigen Spielsachen.">)>)

    (<EQUAL? ,HERE ,TOOL-BENCH>
     <COND (,BERTRAND-WOUND
            <SCENE "toolbench.bertrand-wound"
                   "An der Werkzeugbank steht Bertrand stolz zur Seite.">)
           (T
            <SCENE "toolbench.bertrand-frozen"
                   "An der Werkzeugbank versperrt ein erstarrter Nussknacker den Weg nach oben.">)>)

    (<EQUAL? ,HERE ,COUNTERTOP>
     <COND (,MARZIPAN-BUTTON
            <SCENE "countertop.marzipan-happy"
                   "Auf der Arbeitsplatte summt Marzipan zufrieden neben der Vitrine.">)
           (T
            <SCENE "countertop.initial"
                   "Die staubige Vitrine auf der Arbeitsplatte, daneben singt Marzipan leise.">)>)

    (<EQUAL? ,HERE ,STORAGE-LOFT>
     <SCENE "storage-loft.dusty"
            "Ein staubiger Dachboden mit Spinnweben und alten Spielzeugteilen.">)

    (<EQUAL? ,HERE ,SNOWY-ALLEY>
     <SCENE "snowy-alley.night"
            "Winzige Fuchsspuren im Mondlicht einer verschneiten Gasse.">)

    (<EQUAL? ,HERE ,CLOCK-SQUARE>
     <SCENE "clock-square.dominant"
            "Der Uhrturm überragt den stillen Platz mit seinen Spielzeugläden.">)

    (<EQUAL? ,HERE ,MAILBOX-CORNER>
     <SCENE "mailbox-corner.snowy"
            "Eine stille Ecke mit einem roten Blechbriefkasten, der schief im Schnee steht.">)

    (<EQUAL? ,HERE ,SCRAP-YARD>
     <COND (,CART-MOVED
            <SCENE "scrap-yard.open"
                   "Auf dem Schrottplatz steht das eiserne Tor offen.">)
           (T
            <SCENE "scrap-yard.blocked"
                   "Auf dem Schrottplatz versperrt ein Wagen zwischen zerbrochenem Spielzeug den Weg.">)>)

    (<EQUAL? ,HERE ,FOX-DEN>
     <COND (<G? ,NUTMEG-TRUST 0>
            <SCENE "fox-den.trusting"
                   "In einem gemütlichen Bau sieht Nutmeg dich mit sanften, vertrauensvollen Augen an.">)
           (<EQUAL? ,NUTMEG-TRUST -1>
            <SCENE "fox-den.hostile"
                   "In einem dämmrigen Bau sitzt Nutmeg abgewandt in der Ecke.">)
           (T
            <SCENE "fox-den.initial"
                   "In einem gemütlichen Bau aus Stoffresten beobachtet dich eine Spielzeugfüchsin misstrauisch.">)>)

    (<EQUAL? ,HERE ,TOLLIVER-STUDY>
     <SCENE "study.cluttered"
            "Großvater Tollivers privates Arbeitszimmer duftet nach Holzspänen.">)

    (<EQUAL? ,HERE ,WORKSHOP-HEART>
     <COND (,KEY-WOUND
            <SCENE "heart.beating"
                   "Im Werkstattherz drehen sich die Zahnräder mit neuer Kraft.">)
           (T
            <SCENE "heart.silent"
                   "In der riesigen, stillen Herzkammer warten Spielzeuge im Schatten.">)>)>>

;"The tray changes thresholds with the weight itself."
<ROUTINE WT-BENCH-RAISED? () <FIRST? ,WT-COUNTER-CUP>>

<ROUTINE WT-BENCH-TO-REST () <RETURN ,WT-GROUND-REST>>

<ROUTINE WT-REST-TO-BENCH () <RETURN ,WT-PORTER-BENCH>>

<ROUTINE WT-PORTER-BENCH-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "An der schwenkbaren Bank hängt eine Gegengewichtsschale. Die Briefkastenecke liegt im Westen; die Bank reicht zum Ruheplatz im Osten." CR>)>>

<ROUTINE WT-PORTER-TRAY-F ()
 <COND (<AND <VERB? EXAMINE PUSH MOVE> <WT-BENCH-RAISED?>>
        <TELL "Das Gewicht in der Schale hält die Bank auf Höhe der Schwelle. Pip kommt darunter noch zum Ruheplatz." CR> <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "Die Latten und die Schale liegen auf entgegengesetzten Seiten des Drehstifts. Ein Gewicht in der Schale drückt ein Ende hinab und hebt die Latten zur Schwelle." CR> <RTRUE>)
       (<VERB? LOOK-UNDER>
        <TELL "Zwei Holzanschläge begrenzen die Bewegung. Die Bank kann weder in den Spalt fallen noch höher als bis zur Lieferschwelle steigen." CR> <RTRUE>)
       (<VERB? PUSH MOVE>
        <TELL "Die Bank kippt unter Pips Hand und kommt zur Ruhe, sobald Pip loslässt. Sie braucht ein Gewicht, das in der Schale bleiben kann." CR> <RTRUE>)>>

<ROUTINE WT-COUNTER-CUP-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Der runde Boden ist so breit wie eine Spule. Ein eckiger Gegenstand müsste auf seiner Kante stehen." CR> <RTRUE>)>>

<ROUTINE WT-PURL-DESC (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,WT-PURL ,WT-GROUND-REST>
               <TELL "Purl ruht am Kleiderhaken. Eine Papierpfote steckt unter dem Teppich, die andere hält die zusammengerollte Lieferliste fest." CR>)
              (T <TELL "Purl wiegt sich am Ende der Latten auf den Fersen." CR>)>
        <RTRUE>)>>

<ROUTINE WT-PURL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Purl ist aus einer alten Lieferliste gefaltet. Ein halbes Dutzend Namen steht auf seinem weißen Rücken; eine Falte läuft genau durch seinen eigenen." CR> <RTRUE>)
       (<VERB? TAKE RUB>
        <TELL "Purl macht einen halben Schritt zurück. „Ich kann ein Paket tragen. Ich möchte nicht das Paket sein.“" CR> <RTRUE>)
       (<VERB? ASK TELL>
        <COND (<TOLLIVER-TOPIC? ,PRSI>
               <TELL "„Tolliver hat mich gefaltet“, sagt Purl. „Er ließ meinen Namen auf dem Papier stehen.“" CR>)
              (<EQUAL? ,PRSI ,TOPIC-WORKSHOP-HEART>
               <TELL "„Ich höre das Herz sonst bis zur Trägerbank ticken“, sagt Purl. „Heute ist es ganz leise.“" CR>)
              (<EQUAL? ,PRSI ,WT-REST-CARPET ,WT-COAT-PEG>
               <TELL "„Auf dem Teppich ist Platz für beide Pfoten. Und der Haken hängt so tief, dass ich drankomme.“" CR>)
              (<EQUAL? ,PRSI ,TOPIC-KEY>
               <TELL "„Bei mir wurde kein Schlüssel abgegeben“, sagt Purl. Er wirft einen Blick auf die Lieferliste." CR>)
              (,PRSI <TELL "„Ich kenne meine Lieferliste“, sagt Purl. „Frag mich nach Tolliver oder dem Schlüssel.“" CR>)
              (<IN? ,WT-PURL ,WT-GROUND-REST>
               <TELL "Purl blickt zum Fenster und schiebt auch die zweite Pfote unter den Teppich. „Das kann bis morgen warten. Briefe gibt es dann immer noch.“" CR>)
              (T <MOVE ,WT-PURL ,WT-GROUND-REST>
                 <TELL "Purl setzt erst einen Fuß auf den Teppich, dann den anderen. „Ich darf hier aufhören, ohne jemandem etwas schuldig zu bleiben.“ Aus eigener Kraft geht er zum Kleiderhaken." CR>)>
        <RTRUE>)>>

<ROUTINE WT-COAT-PEG-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Der Haken ist stark genug für einen Papiermantel. Sein Ende ist weich, weil jemand es umgefaltet hat, damit der Mantel nicht reißt." CR> <RTRUE>)>>

<ROUTINE V-SHOW ()
 <TELL D ,PRSI " schaut kurz hin. Der Gegenstand bleibt bei Pip." CR>
 <RTRUE>>
