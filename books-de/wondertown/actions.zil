<SYNTAX ATTACK OBJECT (FIND ACTORBIT) = V-ATTACK>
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
<SYNONYM EASY EINFACH>
<SYNTAX FINISH REWIND = V-FINISH-REWIND>
<SYNTAX VOLLENDE = V-FINISH-REWIND>
<SYNONYM WIND KURBLE>
<SYNONYM LUBRICATE ÖLE OELE SCHMIERE SCHMIER>
<SYNONYM CLIMB KLETTERE>
<SYNONYM HINT HINTS HINWEIS HINWEISE>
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
    <TELL "Du bist Pip, Tollivers Lehrling. Die Spielzeuge werden still. Finde den Schlüssel und ziehe das Herz der Werkstatt vor Sonnenaufgang auf." CR CR>
    <COND (<NOT ,TIMER-ACTIVE>
           <TELL "Gib EINFACH ein, um den optionalen Wettlauf gegen die Morgendämmerung zu starten." CR CR>)>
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
                  <TELL "Der Herzmechanismus ist still. Sein Schlüsselloch ist dunkel und leer. Der Werkstattschlüssel wird benötigt, um ihn wieder zum Leben zu erwecken." CR>)
                 (,KEY-WOUND
                  <TELL "Das Herz dreht sich bereits. Seine Zahnräder bewegen sich, aber zu langsam. Stelle Gefährten neben das Herz, zum Beispiel mit PLATZIERE SOLDAT." CR>)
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
            <TELL "Dort gibt es nichts aufzuziehen." CR>)>>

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
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Nutmeg hat Angst. Ein verängstigter Freund braucht ein sanftes Wort." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Pip kann sich entschuldigen. Sprich dazu mit ihr." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Sprich mit Nutmeg. Eine Entschuldigung stellt das Vertrauen wieder her, das Pips Geschenke gewonnen hatten." CR>)
                 (T <TELL "ERZÄHL FUCHS ÜBER TOLLIVER. Gib ihr danach ein Geschenk, wenn sie noch eines braucht." CR>)>)
          (<EQUAL? .STAGE 2>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Die Füchsin ist schon sehr lange allein. Sie braucht Freundlichkeit statt Forderungen." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Gib ihr etwas: den roten Schal aus der Briefkastenecke oder das Wollknäuel in ihrem Bau." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Geschenke und freundliche Worte schaffen Vertrauen. Sie muss wissen, dass sich jemand um sie kümmert." CR>)
                 (T <TELL "GIB SCHAL ZU FUCHS. ERZÄHL FUCHS ÜBER TOLLIVER. NIMM dann den SCHLÜSSEL." CR>)>)
          (<EQUAL? .STAGE 3>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Der Wagen ist nicht unfreundlich. Sieh ihn dir genauer an." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Der Wagen trägt zerbrochenes Spielzeug. Einer Puppe fehlt der Kopf. Durchsuche die Haufen." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Gib dem Wagen den Puppenkopf. Freundlichkeit bewegt ihn, nicht Drücken." CR>)
                 (T <TELL "DURCHSUCHE HAUFEN. NIMM PUPPENKOPF. GIB PUPPENKOPF ZU WAGEN." CR>)>)
          (<EQUAL? .STAGE 4>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Das Herz dreht sich, aber es braucht mehr als mechanische Kraft." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Die Spielzeuge, denen du geholfen hast, können ihm ihre Kraft leihen." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Stelle deine Gefährten um das Herz. Jeder schenkt der Magie seine Liebe. Der Zinnsoldat, die Spieldose und der Puppenarm können alle helfen." CR>)
                 (T <TELL "PLATZIERE SOLDAT. PLATZIERE SPIELDOSE. PLATZIERE PUPPENARM. Nutmeg hilft mit, wenn du freundlich zu ihr warst." CR>)>)
          (<EQUAL? .STAGE 5>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Im Arbeitszimmer hinter der offenen Uhr liegen Großvaters Pläne." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Lies die Zeichnung im Arbeitszimmer und folge dann dem Ticken hinunter zum Herzen." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Kurble das Herz in der Herzkammer mit dem Werkstattschlüssel auf." CR>)
                 (T <TELL "Gib auf dem Werkstattboden BETRITT UHR ein, dann UNTEN und schließlich KURBLE HERZ." CR>)>)
          (<EQUAL? .STAGE 6>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Jetzt, da du den Schlüssel hast, scheint die Kuckucksuhr anders zu sein. Der Weg zum Herzen liegt dahinter." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Old Tick, die Uhr auf dem Dachboden, sprach von einem Riegel hinter sich." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Kurble Old Tick auf dem Dachboden. Nutmeg kann den versteckten Riegel erreichen; wenn sie nicht hilft, kann es der Zinnsoldat." CR>)
                 (T <TELL "Klettere nach OBEN auf den Dachboden und gib KURBLE UHR ein." CR>)>)
          (<EQUAL? .STAGE 7>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Der Nussknacker auf der Werkzeugbank versperrt die Stufen. Er sieht aus, als stecke er fest." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Untersuche den Nussknacker genau. In seinem Rücken steckt etwas." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Drehe den kleinen Schlüssel in seinem Rücken, um ihn aufzuziehen." CR>)
                 (T <TELL "Geh nach OSTEN zur Werkzeugbank und gib KURBLE NUSSKNACKER ein." CR>)>)
          (<EQUAL? .STAGE 8>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Die Klappleiter zum Dachboden fährt nicht aus. Etwas ist verrostet." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Der Hebemechanismus braucht Öl. Sieh unter der Werkbank nach." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Nimm die Ölkanne unter der Werkbank und öle den Mechanismus." CR>)
                 (T <TELL "SCHAU UNTER WERKBANK. NIMM ÖLKANNE. ÖLE MECHANISMUS." CR>)>)
          (<EQUAL? .STAGE 9>
           <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Jemand Kleines hat den Schlüssel genommen. Sieh dir den leeren Haken an und folge dann draußen der Spur." CR>)
                 (<EQUAL? ,HINT-LEVEL 2> <TELL "Winzige Fußspuren in der verschneiten Gasse führen zum Uhrenplatz. Der Briefkasten an der Ecke hat gesehen, wohin sie gingen." CR>)
                 (<EQUAL? ,HINT-LEVEL 3> <TELL "Die Füchsin versteckt sich hinter dem Schrottplatz, südlich des Uhrenplatzes. Hilf zuerst dem Schrottwagen aus dem Weg." CR>)
                 (T <TELL "Geh NORDEN, OSTEN und SÜDEN zum Schrottplatz. DURCHSUCHE HAUFEN, NIMM PUPPENKOPF und GIB PUPPENKOPF ZU WAGEN. Geh dann OSTEN zur Füchsin." CR>)>)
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
            <TELL "Pip klopft an den Haken. Ein dünner, einsamer Ton verklingt in der stillen Werkstatt." CR>)
           (<VERB? LISTEN>
            <TELL "Pip wartet auf das vertraute Summen des Schlüssels. Der Haken ist so leise, dass Pip die Werkstatt hören kann, die sich um ihn herum niederlässt." CR>)>>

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
    <COND (<VERB? EXAMINE>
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

<ROUTINE CLOCK-FACE-F ()
    <COND (<VERB? THROUGH CLIMB-FOO CLIMB-UP>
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
                        (<EQUAL? ,PRSI ,HEART-MECH>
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
                  <TELL "Pip steigt von der Kiste auf den Stuhl, klettert vorsichtig über die breiten Bücher und zieht sich hinauf auf " CR>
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
           <COND (,MARZIPAN-BUTTON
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
           <TELL "Pip reibt die Roststelle am Bajonett, sie kommt nicht ab, aber die Dose erwärmt sich schnell in Pips Händen." CR>)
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
           <TELL "Die Musikbox sitzt still hinter dem Glas. Pip drückt seine Nase auf den Koffer, kann ihn aber nicht berühren." CR>)
          (<VERB? LISTEN>
           <COND (<AND <IN? ,MUSIC-BOX ,WORKSHOP-HEART> <NOT <FSET? ,MUSIC-BOX ,TAKEBIT>>>
                  <TELL "Das Schlaflied spielt weiter und weiter und hält Zeit mit dem großen Herzen." CR>)
                 (,MUSIC-BOX-PLAYED
                  <TELL "Die Melodie hat aufgehört, aber Pip kann es immer noch summen. Großvaters Schlaflied ist schwer zu vergessen." CR>)
                 (T
                  <TELL "Pip hält den Kasten an ein Ohr. Stille -- aber irgendwo drinnen wartet eine kleine Feder darauf zu singen." CR>)>)
          (<VERB? RUB>
           <TELL "Pip poliert den silbernen Deckel. Unter dem Staub erscheinen winzige eingravierte Schneeflocken." CR>)>>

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
            <TELL "Pip schiebt den Kasten. Es kratzt über die Bretter und etwas in Rasseln - Federn vielleicht, oder Räder." CR>)>>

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
                  <TELL "Zwei Spuren überlappen sich hier. Der kleine Fuchs kam zum Pfosten, drehte sich um und legte eine Pfote fast genau in ihren eigenen Druck zurück nach Westen. Von dort führen sie nach Süden zum Schrottplatz." CR>)
                 (T
                  <TELL "Winzige Fuchs-Fußabdrücke im Schnee - unverkennbar spielzeuggroß. Sie führen nach Osten durch die Gasse, in Richtung des Uhrenquadrats. Jemand kleiner und schneller kam in diese Richtung, und vor nicht allzu langer Zeit." CR>)>)
          (<VERB? RUB>
           <TELL "Pip kniet und steckt eine Hand in einen Druck. Die Pfote, die es machte, war kaum größer als Pips eigene Handfläche mit vier ordentlichen Zehen." CR>)
          (<VERB? SMELL>
           <TELL "Pip schnupft den Schnee. Kalt und darunter ein schwacher Geruch von Zedernspäne. Wer auch immer diese Spuren gemacht hat, war irgendwo in der Nähe einer Werkstatt." CR>)>>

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
           <TELL "Pip rollt einen Schneeball, der nicht größer als eine Erbse ist, und setzt ihn auf einen etwas größeren. Ein sehr kleiner Schneemann für einen sehr kleinen Gnom." CR>)
          (<VERB? KICK>
           <TELL "Pip tritt in den Schnee. Es sprüht in einen glitzernden Ventilator - und ein Teil davon geht durch seinen Kragen. Brrr!" CR>)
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
                  <TELL "Ein kleines Rad fängt einen Zahn, hebt ihn an und lässt ihn fallen. Dieser kleine Tropfen lässt die Zecke vom Quadrat hören." CR>)
                  (T
                   <TELL "Ein Aufziehmechanismus aus Messing am Fuß des Turms. Pip kann ihn knapp nicht erreichen und braucht etwas zum Daraufstehen." CR>)>)
          (<VERB? LISTEN>
           <TELL "Innerhalb des Messinggehäuses klicken und wirbeln Gänge, so beschäftigt wie Bienen in einem Bienenstock." CR>)>>

<ROUTINE BAKER-TOY-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein hölzernes Bäckerspielzeug steht im Bäckereifenster, eingefroren im Akt des Knetens von Teig. Sein gemaltes Lächeln ist fröhlich, aber seine Augen sind immer noch - keine Magie mehr in ihm." CR>)
          (<VERB? KNOCK>
           <TELL "Pip klopft an das Bäckereifenster. Klopfen, Klopfen. Der Bäcker schaut nicht nach oben. Seine Hände bleiben im Holzteig versenkt." CR>)
          (<VERB? SMELL>
           <TELL "Pip drückt seine Nase an das Glas. Sehr schwach riecht das Fenster immer noch nach Zimtbrötchen." CR>)
          (<VERB? RUB>
           <TELL "Pip kann nur das kalte Fenster vor dem Bäcker berühren. Es hinterlässt einen kleinen, nebligen Handabdruck." CR>)>>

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
           <TELL "Ein Porzellanpuppenkopf mit aufgemalten blauen Augen und rosenknospenförmigen Lippen. Er passt zu der kopflosen Puppe im Wagen. Sie gehörten eindeutig einmal zusammen." CR>)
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
           <TELL "Pip streichelt die gemalte Mähne des Pferdes. Unter den Chips war die Farbe einst ein leuchtendes Kirschrot." CR>)>>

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
                         <TELL "Nutmeg drückt den Schlüssel näher an sich. „Ich weiß, dass er nicht mir gehört. Aber er ist das Einzige, was je für mich getickt hat. Weißt du, wie das ist? Ein Spielzeug zu sein, das niemand wollte?“" CR>)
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
                  <TELL "„Du hast dein Versprechen gehalten“, sagt Nutmeg. „Ich komme mit. Ich will nicht mehr allein warten.“" CR>)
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
                 (T <TELL "Der Schlüssel dreht sich zwischen Pips Fingern. Er gehört in die Aufziehöffnung von " THE ,HEART-MECH ,PERIOD>)>)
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
           <TELL "Pip klettert auf halbem Weg in eine Tasche. Sie hält nur eine Pfefferminzhülle und eine kleine Locke aus Messingdraht." CR>)>>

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
           <TELL "Pip kriecht unter dem Schreibtisch. Hier ist das Ticken von unten am lautesten und kommt durch die Bretter." CR>)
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
           <TELL "Pip klopft an die Bäckereitür. Sie knarrt etwas breiter, aber niemand kommt. Innen ist alles dunkel und still." CR>)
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
           <TELL "Pip muss den Gegenstand zuerst aufnehmen: " THE ,PRSO "." CR>)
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
           <TELL "Pip hält den Gegenstand hin, aber das Angebot bleibt ohne Wirkung." CR>)>>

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
           <TELL "Pip legt den Puppenarm sanft neben das Herz. Es ist eine kleine Geste, aber das Herz weiß - jedes reparierte Spielzeug, jede freundliche Handlung nährt die Magie." CR>
           <SETG COMPANION-COUNT <+ ,COMPANION-COUNT 1>>
           <SCORE-UPD 10>
           <MOVE ,DOLL-ARM ,WORKSHOP-HEART>
           <FCLEAR ,DOLL-ARM ,TAKEBIT>
           <FSET ,DOLL-ARM ,NDESCBIT>
           <CHECK-ENDING>)
          (<EQUAL? ,PRSO ,BUTTON>
           <TELL "Pip legt den Ersatzknopf an die Basis des Herzens. Eine winzige Gabe – doch das Herz erinnert sich an alles." CR>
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
    <COND (<VERB? PUSH> <TELL "Der Rumpf schaukelt zweimal und ruht dann auf seinem Kiel." CR>)
          (<VERB? PLAY> <TELL "Pip bläst in das kleine Segel. „Huuu!“ Das Segelboot schaukelt auf einem eingebildeten Meer aus Sägemehl." CR>)
          (<VERB? RUB> <TELL "Pip fährt mit einem Finger am Rumpf entlang. Am Bug ist das Holz glatt genug, um keine einzige Welle aufzuhalten." CR>)>>

<ROUTINE DETAIL-WOODEN-TRAIN-F ()
    <COND (<VERB? PUSH> <TELL "Der Zug rollt eine Fingerlänge weit. Sein letztes Rad zieht einen roten Streifen über die Bank." CR>)
          (<VERB? PLAY MOVE> <TELL "„Tschu-tschu!“ Pip zieht den Zug an einem Riss in der Bank entlang, als wäre er ein Gleis." CR>)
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
    <COND (<VERB? CLIMB-FOO CLIMB-DOWN> <DO-WALK ,P?OUT>)>>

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
           <TELL "Pip wirft eine Locke in die Luft und fängt sie wie einen Hut auf dem Kopf. Sie sieht sehr fein aus." CR>)
          (<VERB? TAKE>
           <TELL "Pip hebt eine Locke auf und legt sie wieder hin. Heute Nacht gibt es Wichtigeres zu tragen." CR>)>>

<ROUTINE WORK-LAMP-F ()
    <COND (<VERB? RUB>
           <TELL "Der Messingschirm ist warm. Pip hält die Hände nahe daran und spürt, wie die Kälte aus den Fingern weicht." CR>)
          (<VERB? SMELL>
           <TELL "Die Lampe riecht nach warmem Messing und ein wenig nach Lampenöl. So riecht es, wenn Großvater bis spät arbeitet." CR>)
          (<VERB? MOVE PUSH>
           <TELL "Der Gelenkarm schwingt ein wenig, und der goldene Lichtkreis gleitet über " THE ,HALF-FINISHED-TOYS ,PERIOD>)>>

<ROUTINE HEART-CHAMBER-F ()
    <COND (<VERB? RUB>
           <TELL "Pip legt eine Hand auf das nächste Rohr. ">
           <COND (,KEY-WOUND <TELL "Es pocht sanft, warm wie eine Katze, bei jedem Schlag des Herzens." CR>)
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
                  <TELL " Die Rohre summen. Ein Spielzeug zuckt.">)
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
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SCARRED-CLAMP> <TELL "Tolliver sägte eine Seite der Klemme so niedrig, dass ein Lehrling sie erreichen konnte. Seit Jahren ist sie nicht mehr so geschlossen worden." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-SCARRED-CLAMP>
        <TELL "Pip dreht die Klemme eine halbe Umdrehung. Der Draht reibt nicht länger an der Schramme." CR> <RTRUE>)>>

<ROUTINE WT-PAINT-STIRRER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PAINT-STIRRER> <TELL "Das eine Ende hat genau die Farbe der Fenster des alten Ladens. Das andere ist unlackiert, damit die Hände das Holz dort anfassen können." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-PAINT-STIRRER>
        <TELL "Pip zieht den Rührer an den Rand und schiebt die Späne mit dem unlackierten Ende zurück." CR> <RTRUE>)>>

<ROUTINE WT-DOUBLE-MOULD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-DOUBLE-MOULD> <TELL "Die Probeente aus Zinn gleicht der Holzente auf der Werkbank, doch ihr linkes Rad braucht die flachere Bohrung. Ein einzelner Kratzer kennzeichnet die betreffende Seite." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE LOOK-UNDER> <THIS-IS-IT ,WT-DOUBLE-MOULD>
        <COND (,WT-DOUBLE-MOULD-DONE <TELL "Sie ist bereits eingestellt. ">) (T <SETG WT-DOUBLE-MOULD-DONE T>)>
        <TELL "Pip bürstet die Stelle sauber. In den Boden des flacheren Abdrucks ist LINKE ENTE geritzt." CR> <RTRUE>)>>

<ROUTINE WT-LEATHER-GUARD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-LEATHER-GUARD> <TELL "Der Schutz trägt dieselben drei Stiche wie Pips Schürze. Tolliver hat ihn absichtlich fingerklein gemacht." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-LEATHER-GUARD>
        <TELL "Pip streicht das Leder glatt. Es bedeckt den Splitter mit einer Krümmung, die wie ein Lächeln aussieht." CR> <RTRUE>)>>

<ROUTINE WT-BENT-CALIPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BENT-CALIPER> <TELL "Der Messzirkel misst den Sitz des Rads. Die linke Vertiefung ist flacher als die rechte." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-BENT-CALIPER>
        <TELL "Pip stellt den Zirkel links um eine Kerbe enger. Jetzt wird die Ente nicht mehr einseitig schleifen." CR> <RTRUE>)>>

<ROUTINE WT-PEG-GAUGE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PEG-GAUGE> <TELL "Die Lehre hält beim neuen Maß an. Wäre das linke Rad wieder falsch eingestellt, würde sein Rand am Gestell klemmen." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-PEG-GAUGE>
        <COND (<NOT ,WT-DOUBLE-MOULD-DONE> <TELL "Untersuche die Abdrücke für das linke Rad und stelle dann den Messzirkel am Rahmenbrett ein. Ohne Angabe der Seite nützt das Maß nichts." CR> <RTRUE>)>
        <COND (,WT-PEG-GAUGE-DONE <TELL "Sie ist bereits eingestellt. ">) (T <SETG WT-PEG-GAUGE-DONE T>)>
        <TELL "Pip drückt die Lehre bis zur flachen Markierung. Darüber bleibt ein schmaler waldgrüner Streifen sichtbar." CR> <RTRUE>)>>

<ROUTINE WT-PAPER-PATTERN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PAPER-PATTERN> <TELL "Tolliver nähte seine Schürze nach demselben Schnitt, nur breit genug für seinen Mittelfinger." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-PAPER-PATTERN>
        <TELL "An der kurzen Seite steht eine kleine Bleistiftnotiz: PLATZ FÜR EIN WEITERES PAAR HÄNDE LASSEN." CR> <RTRUE>)>>

<ROUTINE WT-BLUE-COUNTERWEIGHT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BLUE-COUNTERWEIGHT> <TELL "Das Gegengewicht ist schwerer, als es aussieht. Hebe es nur so weit, dass zwischen den Trockenleinen ein kleiner Spalt entsteht." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,WT-BLUE-COUNTERWEIGHT>
        <TELL "Der erste Faden hebt sich, ohne dass ein Farbtropfen herunterfällt." CR> <RTRUE>)>>

<ROUTINE WT-ADJUSTABLE-RAMP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-ADJUSTABLE-RAMP> <TELL "Die Bahn muss auf die Radtiefe aus dem Achsschlitz eingestellt werden. Ohne dieses Maß driftet die Ente zum Rand." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-ADJUSTABLE-RAMP>
        <COND (<NOT ,WT-PEG-GAUGE-DONE> <TELL "Markiere zuerst die Tiefe im Achsschlitz, bevor du eine Rampe für zwei unterschiedlich große Räder baust." CR> <RTRUE>)>
        <COND (,WT-ADJUSTABLE-RAMP-DONE <TELL "Sie ist bereits eingestellt. ">) (T <SETG WT-ADJUSTABLE-RAMP-DONE T>)>
        <TELL "Die Ente rollt die erste, einen Zoll hohe Schräge gerade hinab. Die Höhe der Rampe wird sie nicht vom Regal schicken." CR> <RTRUE>)>>

<ROUTINE WT-DIVIDERS-COMB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-DIVIDERS-COMB> <TELL "Die Zähne stehen weiter auseinander als nötig. Jemand hat Platz für Muster gelassen, die noch nicht gezeichnet wurden." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-DIVIDERS-COMB>
        <TELL "Pip richtet den Kamm gerade und legt ihn so zurück, dass sich die nächste Schublade sanft schließt." CR> <RTRUE>)>>

<ROUTINE WT-SPRING-CATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SPRING-CATCH> <TELL "Der helle Zahn hält die Ente zwischen den Tests sicher auf dem Regal. Vor dem Lösen müssen Rampe und Radmaß stimmen." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-SPRING-CATCH>
        <COND (<NOT ,WT-ADJUSTABLE-RAMP-DONE> <TELL "Stelle vor dem Freigeben der Ente die verstellbare Rampe auf die Achstiefe ein." CR> <RTRUE>)>
        <COND (,WT-SPRING-CATCH-DONE <TELL "Sie ist bereits eingestellt. ">) (T <SETG WT-SPRING-CATCH-DONE T> <MOVE ,WT-TIN-DUCK ,WT-DUCK-TEST-TRACK> <FSET ,WT-TIN-DUCK ,TOUCHBIT>)>
        <TELL "Pip löst die Sperre, und die Zinnente rollt sechs Zoll weit, ohne umzukippen. Für einen ersten Ausflug sind sechs Zoll offenbar eine beträchtliche Strecke." CR> <RTRUE>)>>

<ROUTINE WT-FELT-BRUSH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-FELT-BRUSH> <TELL "In der Mitte zeigen die Borsten in zwei Richtungen. Früher bürstete Pip gegen den Strich, wenn niemand zusah." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-FELT-BRUSH>
        <TELL "Pip streicht die Borsten in Strichrichtung glatt. So liegt die Bürste besser in der Hand." CR> <RTRUE>)>>
<GLOBAL WT-KEEPER-LOG-DONE <>>
<GLOBAL WT-TILTED-MIRROR-DONE <>>
<GLOBAL WT-STRANDED-CHAIN-DONE <>>
<GLOBAL WT-DOUBLE-CATCH-DONE <>>

<ROUTINE WT-LACED-RUNG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-LACED-RUNG> <TELL "Ein alter Draht bindet die gesprungene Sprosse an den stabilsten Balken. Sie wird halten, wenn Pip sein Gewicht nahe ihrer Mitte lässt." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-LACED-RUNG>
        <TELL "Pip zieht das lose Drahtende durch die Bindung und schafft genug Platz für die Zehenspitzen." CR> <RTRUE>)>>

<ROUTINE WT-YELLOW-LENS-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-YELLOW-LENS> <TELL "Die matte Seite mildert das Licht. Sie sollte zu den Schlafenden zeigen, nicht zum kalten Spiegel." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-YELLOW-LENS>
        <TELL "Pip dreht die trübe Seite zum Platz. Aus zwei grellen Punkten wird ein weicher Lichtkreis." CR> <RTRUE>)>>

<ROUTINE WT-SEED-TRAY-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SEED-TRAY> <TELL "Die Schale hat eine hohe Rückwand. Sie fängt die Samen auf, die sonst hinunterrollen und den Lampenmechanismus blockieren würden." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-SEED-TRAY>
        <TELL "Pip schiebt die Schale über den letzten Nagelkopf und hört, wie die Samen gemeinsam bergauf gleiten." CR> <RTRUE>)>>

<ROUTINE WT-KEEPER-LOG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-KEEPER-LOG> <TELL "Heute Nacht blinken die Lampen von unten nach oben; erst wenn sie stillstehen, zeigt der Spiegel geradeaus. Ein Strich mit der Feder bildet einen Pfeil zurück zum Platz." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-KEEPER-LOG>
        <COND (,WT-KEEPER-LOG-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG WT-KEEPER-LOG-DONE T>)>
        <TELL "Das Buch liegt aufgeschlagen da. Tollivers letzte Schicht beginnt mit den Worten: KEIN FLUTLICHT. ICH WILL NICHT ALLE AUF EINMAL WECKEN." CR> <RTRUE>)>>

<ROUTINE WT-MILKY-PANE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-MILKY-PANE> <TELL "Der Rand der Scheibe ist trocken. Ihre milchige Seite sollte zum hellen Licht zeigen, damit es draußen gedämpft bleibt." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-MILKY-PANE>
        <TELL "Pip reibt einen fingernagelbreiten Streifen Reif vom Rand und lässt die intakte Seite unangetastet." CR> <RTRUE>)>>

<ROUTINE WT-TILTED-MIRROR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-TILTED-MIRROR> <TELL "Lies das Wärterprotokoll und richte dann den Spiegel über der ersten niedrigen Lampe aus. Vor der Morgendämmerung soll der Platz nicht aussehen, als wäre es schon hell." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-TILTED-MIRROR>
        <COND (<NOT ,WT-KEEPER-LOG-DONE> <TELL "Lies zuerst das Wärterprotokoll. Darin steht, welcher Lampe das Signal gilt und warum die hohen Häuser dunkel bleiben sollen." CR> <RTRUE>)>
        <COND (,WT-TILTED-MIRROR-DONE <TELL "Er ist bereits eingestellt. ">) (T <SETG WT-TILTED-MIRROR-DONE T>)>
        <TELL "Ein Lichtdreieck fällt auf die niedrige Lampe. Die hohen Fenster bleiben dunkel." CR> <RTRUE>)>>

<ROUTINE WT-WICK-DRUM-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WICK-DRUM> <TELL "Der Kerzendocht reicht für die ganze Nacht, solange nichts davon in die falsche Maschine gerät." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-WICK-DRUM>
        <TELL "Pip löst behutsam eine Windung. Das frische Stück kringelt sich weich, statt zu reißen." CR> <RTRUE>)>>

<ROUTINE WT-SPRUNG-SHUTTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SPRUNG-SHUTTER> <TELL "Würde man den Verschluss von Hand schließen, klemmte der alte Papierrand ein. Hebt man zuerst die Sperre, geschieht das nicht." CR> <RTRUE>)
       (<VERB? CLOSE> <THIS-IS-IT ,WT-SPRUNG-SHUTTER>
        <TELL "Eine Feder zittert zweimal. Pip hält das alte Papier mit einem Finger frei, bis der Luftzug aufhört." CR> <RTRUE>)>>

<ROUTINE WT-STRANDED-CHAIN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-STRANDED-CHAIN> <TELL "Senke diese Lampe erst, wenn der Spiegel den Fuß des Platzes beleuchtet. So bleibt die erste Stufe sichtbar, ohne die oberen Räume zu erhellen." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-STRANDED-CHAIN>
        <COND (<NOT ,WT-TILTED-MIRROR-DONE> <TELL "Richte zuerst den Signalspiegel über der niedrigen Lampe aus, bevor du sie an ihrer Kette herablässt." CR> <RTRUE>)>
        <COND (,WT-STRANDED-CHAIN-DONE <TELL "Sie ist bereits eingestellt. ">) (T <SETG WT-STRANDED-CHAIN-DONE T>)>
        <TELL "Pip senkt sie vorsichtig um einen Zoll. Ein schmaler Lichtkreis schließt sich um die Markierung im Kopfsteinpflaster." CR> <RTRUE>)>>

<ROUTINE WT-CEDAR-PLUG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CEDAR-PLUG> <TELL "Die Rillen des Pfropfens entsprechen der Form eines abgewinkelten Schwalbenflügels. Als die Kälte kam, versuchte der Schwarm, hier hindurchzugelangen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-CEDAR-PLUG>
        <TELL "Pip wischt etwas Wurmmehl heraus und lässt den Pfropfen an seinem Platz." CR> <RTRUE>)>>

<ROUTINE WT-DOUBLE-CATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-DOUBLE-CATCH> <TELL "Sobald die niedrige Lampe ihre Markierung beleuchtet, reicht diese Sperre den Schein von Lampe zu Lampe weiter, ohne die hohen Fenster grell zu beleuchten." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-DOUBLE-CATCH>
        <COND (<NOT ,WT-STRANDED-CHAIN-DONE> <TELL "Lass zuerst die Kette an der niedrigen Lampenplattform herab." CR> <RTRUE>)>
        <COND (,WT-DOUBLE-CATCH-DONE <TELL "Sie ist bereits eingestellt. ">) (T <SETG WT-DOUBLE-CATCH-DONE T>)>
        <TELL "Die Sperre klickt zweimal. Eine Lampe nach der anderen blinkt auf, als öffnete sie widerwillig ein Auge." CR> <RTRUE>)>>

<ROUTINE WT-CHINA-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CHINA-CUP> <TELL "Die ersten Tropfen ziehen einzelne Ringe. Der letzte fällt zu langsam, um einen neuen Ring zu bilden." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,WT-CHINA-CUP>
        <TELL "Pip legt einen Finger auf den Rand und spürt das dritte Klopfen durch das Porzellan." CR> <RTRUE>)>>
<GLOBAL WT-CHALK-ROUTE-DONE <>>
<GLOBAL WT-BLUE-LEDGER-DONE <>>
<GLOBAL WT-RED-LEVER-DONE <>>
<GLOBAL WT-WOODEN-MOUTH-DONE <>>

<ROUTINE WT-HINGED-SLOT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-HINGED-SLOT> <TELL "Ein Stück Draht repariert die Feder, ohne die abgeplatzte Aufschrift RÜCKSENDUNG zu verdecken." CR> <RTRUE>)
       (<VERB? OPEN> <THIS-IS-IT ,WT-HINGED-SLOT>
        <TELL "Der Schlitz knarrt auf und bleibt einen Finger breit geöffnet." CR> <RTRUE>)>>

<ROUTINE WT-CHALK-ROUTE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CHALK-ROUTE> <TELL "Ein dicker Pfeil bedeutet: zum Platz bringen. Ein dünner Pfeil bedeutet: zum Spielzeug zurückbringen, das den Brief geschrieben hat, unabhängig davon, ob es noch an derselben Adresse wohnt." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-CHALK-ROUTE>
        <COND (,WT-CHALK-ROUTE-DONE <TELL "Sie ist bereits markiert. ">) (T <SETG WT-CHALK-ROUTE-DONE T>)>
        <TELL "Pip findet unter einer Schramme einen dünnen Pfeil und fährt ihn mit einer sauberen Fingerspitze nach." CR> <RTRUE>)>>

<ROUTINE WT-RED-SPOOL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-RED-SPOOL> <TELL "Der Faden verläuft über die ganze Theke bis zu einem Umschlag. Der gespaltene Rand kann ihm wohl kaum eine Richtung weisen." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-RED-SPOOL>
        <TELL "Pip löst eine Windung von der gespaltenen Stelle und legt das unbeschädigte Ende unter den Rand." CR> <RTRUE>)>>

<ROUTINE WT-BLUE-LEDGER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BLUE-LEDGER> <TELL "Ein Verzeichnis der Nachsendeadressen, einige davon durchgestrichen. Ein Spielzeug, das weggezogen ist, wollte deshalb nicht unbedingt keine Post mehr bekommen." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-BLUE-LEDGER>
        <COND (<NOT ,WT-CHALK-ROUTE-DONE> <TELL "Die Einträge verschwimmen. Ohne zu wissen, welches Zeichen eine Rücksendung bedeutet, ist das Buch nur eine Liste von Namen." CR> <RTRUE>)>
        <COND (,WT-BLUE-LEDGER-DONE <TELL "Es ist bereits gelesen. ">) (T <SETG WT-BLUE-LEDGER-DONE T>)>
        <TELL "Pip liest: ROTER FUCHS, KEINE NEUE ADRESSE. ZURÜCK AN ABSENDER? Das Fragezeichen scheint viel später mit Bleistift hinzugefügt worden zu sein." CR> <RTRUE>)>>

<ROUTINE WT-THIN-FLAP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-THIN-FLAP> <TELL "Unter der Klappe ist eine Flickenstelle in einem anderen Rotton zu sehen. Jemand hat sie ausgebessert, nachdem die erste Adresse abgefallen war." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,WT-THIN-FLAP>
        <TELL "Pip dreht die Klappe gerade weit genug, um die verblassten, sorgfältig geschriebenen Buchstaben der alten Adresse zu erkennen." CR> <RTRUE>)>>

<ROUTINE WT-BLANK-SLIDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BLANK-SLIDER> <TELL "Der Name eines Gastwirts wurde abgekratzt, doch die Form eines Buchstabens ist neben dem Schlitz noch sichtbar." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-BLANK-SLIDER>
        <TELL "Pip drückt den leeren Schieber auf die abgenutzte Stelle. Für einen Augenblick sieht es aus, als wäre der fehlende Buchstabe zurückgekehrt." CR> <RTRUE>)>>

<ROUTINE WT-STAMP-PAD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-STAMP-PAD> <TELL "Nur die äußerste rechte Ecke nimmt Tinte an. Die Stempel in der Mitte sind zu trocken, um eine Adresse erkennen zu lassen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-STAMP-PAD>
        <TELL "Pip drückt leicht darauf. Am Handballen bleibt eine blaue Mondsichel zurück." CR> <RTRUE>)>>

<ROUTINE WT-BRASS-GUIDE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BRASS-GUIDE> <TELL "Die Führung hat drei Schlitze und eine glatte Stelle. Eines Tages gibt es vielleicht ein Paket, das in keinen der Schlitze passt." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-BRASS-GUIDE>
        <TELL "Pip dreht die Führung um und betrachtet, wie viel größer ihre leere Seite ist." CR> <RTRUE>)>>

<ROUTINE WT-RED-LEVER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-RED-LEVER> <TELL "Ziehe den Hebel erst, wenn das Register unzustellbarer Briefe den Absender nennt: Der Brief des roten Fuchses ist eine Rücksendung, die noch ein Ziel braucht." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-RED-LEVER>
        <COND (<NOT ,WT-BLUE-LEDGER-DONE> <TELL "Sieh dir den dünnen Pfeil an der Schneetreppe an und lies das blaue Register, um herauszufinden, wohin die Antwort geschickt wurde." CR> <RTRUE>)>
        <COND (,WT-RED-LEVER-DONE <TELL "Er ist bereits eingestellt. ">) (T <SETG WT-RED-LEVER-DONE T>)>
        <TELL "Pip zieht den Hebel während der Pause. Auf dem Rad ersetzt ein F aus Messing das R, und der Brief des Fuchses bleibt auf der Route." CR> <RTRUE>)>>

<ROUTINE WT-COOL-GLUEPOT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-COOL-GLUEPOT> <TELL "Gekochter Mehlkleister taugt nichts mehr, wenn er nach Essig riecht. Dieser duftet noch nach Weizen." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,WT-COOL-GLUEPOT>
        <TELL "Der frische Geruch erinnert Pip an das Mittagessen, das schon sehr lange zurückliegt." CR> <RTRUE>)>>

<ROUTINE WT-WOODEN-MOUTH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOODEN-MOUTH> <TELL "Die Rückseite des Schlitzes öffnet sich nur dann zum Weg des Fuchses, wenn die Nachsendeuhr ihn tatsächlich umgestellt hat." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-WOODEN-MOUTH>
        <COND (<NOT ,WT-RED-LEVER-DONE> <TELL "Stelle den roten Hebel auf Weiterleitung, bevor du den Brief in den Versandschlitz steckst." CR> <RTRUE>)>
        <COND (,WT-WOODEN-MOUTH-DONE <TELL "Er ist bereits eingestellt. ">) (T <SETG WT-WOODEN-MOUTH-DONE T>)>
        <TELL "Der Brief gleitet außer Reichweite und fällt in den schmalen Kasten. Irgendwo tief darunter meldet eine Holzklappe die Zustellung." CR> <RTRUE>)>>

<ROUTINE WT-ROLLER-FRAME-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-ROLLER-FRAME> <TELL "Der Rahmen hat an einer Seite eine zusätzliche Kerbe, damit auch Papier trocknen kann, das für die alte Form zu breit ist." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-ROLLER-FRAME>
        <TELL "Pip probiert die breite Kerbe aus, ohne Papier hineinzulegen. Die leere Lücke sieht bedeutsam aus." CR> <RTRUE>)>>
<GLOBAL WT-CHECKED-LEDGER-DONE <>>
<GLOBAL WT-CAST-SOCKET-DONE <>>
<GLOBAL WT-SHORT-JACK-DONE <>>
<GLOBAL WT-SIDE-BOLT-DONE <>>

<ROUTINE WT-RUNG-CRADLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-RUNG-CRADLE> <TELL "Hinter der Halterung liegt eine stumpfe Stufe, die Hufe von den Metallspänen fernhält. Der untere Weg ist für lockere Gelenke markiert." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-RUNG-CRADLE>
        <TELL "Pip drückt die Halterung flach an die Wand und macht ihre stumpfste Kante zu einem Tritt." CR> <RTRUE>)>>

<ROUTINE WT-WHISKER-BRUSH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WHISKER-BRUSH> <TELL "Jemand hat mit dieser Bürste Wolle aus einem Beingelenk gezupft, statt sie abzuschaben." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-WHISKER-BRUSH>
        <TELL "Pip löst eine kleine graue Locke aus der Bürste und hängt sie an den Nagel." CR> <RTRUE>)>>

<ROUTINE WT-CHECKED-LEDGER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CHECKED-LEDGER> <TELL "Ein Kasten um den Namen des Zinnmaultiers bedeutet, dass die anderen Beine bleiben sollen. Das Ersatzbein muss nur Gewicht tragen, nicht gleich aussehen." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-CHECKED-LEDGER>
        <COND (,WT-CHECKED-LEDGER-DONE <TELL "Es ist bereits gelesen. ">) (T <SETG WT-CHECKED-LEDGER-DONE T>)>
        <TELL "Zwei Beine tragen vorne das Gewicht; die hintere Halterung muss seitlich sitzen. Daneben steht handschriftlich: LASS ES SCHIEF SEIN, WENN ES LAUFEN KANN." CR> <RTRUE>)>>

<ROUTINE WT-WOBBLE-FRAME-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOBBLE-FRAME> <TELL "Das Gewicht des dritten Beins verlagert sich zur Seite. Beobachte, wie weit das Gestell nachgibt, bevor die andere Seite es auffangen muss." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-WOBBLE-FRAME>
        <TELL "Pip drückt das lose Ende. Es kommt erst zur Ruhe, als beide unteren Schuhe aufliegen." CR> <RTRUE>)>>

<ROUTINE WT-CAST-SOCKET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-CAST-SOCKET> <TELL "Drehe den Schlitz für das Maultier aus dem Verzeichnis zur Seite. Sein neues Bein trägt dann Gewicht, ohne die alten Beine einzuengen." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-CAST-SOCKET>
        <COND (<NOT ,WT-CHECKED-LEDGER-DONE> <TELL "Lies das geprüfte Verzeichnis. Die Maße stehen mit Bleistift neben dem Kasten, nicht auf der Fassung." CR> <RTRUE>)>
        <COND (,WT-CAST-SOCKET-DONE <TELL "Sie ist bereits eingestellt. ">) (T <SETG WT-CAST-SOCKET-DONE T>)>
        <TELL "Die Fassung dreht sich gerade so weit, dass der seitliche Schlitz hell genug ist, um hindurchzusehen." CR> <RTRUE>)>>

<ROUTINE WT-PIVOT-PIN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PIVOT-PIN> <TELL "Ein gebrochenes Ende ist glatt wie Knochen. Die Kerbe sieht neu aus, ist aber schon länger als einen Winter dort." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-PIVOT-PIN>
        <TELL "Pip schiebt den Stift halb zurück. Er verhindert, dass das Gelenk an seiner äußeren Kante wackelt." CR> <RTRUE>)>>

<ROUTINE WT-FELT-FILTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-FELT-FILTER> <TELL "Hebt man den Filter gerade hoch, kommt der Metallstaub mit. Lose gelassen schwimmt er auf und treibt den Staub weiter hinein." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,WT-FELT-FILTER>
        <TELL "Pip hebt ihn, bis die ersten Tropfen klar ablaufen. Der Rest wird Zeit brauchen." CR> <RTRUE>)>>

<ROUTINE WT-WOOL-PAD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOOL-PAD> <TELL "Der runde Flicken ist weicher als der Rest. Er wurde zugeschnitten, um einem Gelenk Platz zu lassen, nicht um einen Fleck zu verbergen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-WOOL-PAD>
        <TELL "Pip ertastet eine dicke Naht und fährt mit dem Daumen um den freien Platz für das Gelenk." CR> <RTRUE>)>>

<ROUTINE WT-SHORT-JACK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SHORT-JACK> <TELL "Ein kurzer Wagenheber mit flacher Auflage. Bei richtigem Winkel könnte der Huf das Gewicht tragen." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-SHORT-JACK>
        <COND (<NOT ,WT-CAST-SOCKET-DONE> <TELL "Der Wagenheber wackelt im falschen Winkel. Das Gewicht würde sofort abrutschen." CR> <RTRUE>)>
        <COND (,WT-SHORT-JACK-DONE <TELL "Er ist bereits eingestellt. ">) (T <SETG WT-SHORT-JACK-DONE T>)>
        <TELL "Pip lässt das Gewicht vorsichtig auf das Ersatzbein sinken. Der kurze Huf berührt den Boden, bevor die Rückseite des Wagenhebers auf den Brettern aufliegt." CR> <RTRUE>)>>

<ROUTINE WT-COUNTER-MAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-COUNTER-MAT> <TELL "Der Rand ist vom Rollen abgenutzt, nicht vom Laufen. Kleine Räder benutzten diese Stelle, bevor hier die neuen Hufe ausprobiert wurden." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-COUNTER-MAT>
        <TELL "Pip zieht die Matte über die engste Ecke. Unter dem flachen kleinen Taschenmesser bleibt sie liegen." CR> <RTRUE>)>>

<ROUTINE WT-SIDE-BOLT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SIDE-BOLT> <TELL "Wenn der erste Schritt Gewicht trägt, öffne die niedrige Seite. Ein gut repariertes Maultier darf das hohe Tor ablehnen." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-SIDE-BOLT>
        <COND (<NOT ,WT-SHORT-JACK-DONE> <TELL "Senke zuerst den Wagenheber auf dem Maultierübungsplatz, bevor du das Übungstor öffnest." CR> <RTRUE>)>
        <COND (,WT-SIDE-BOLT-DONE <TELL "Er ist bereits geöffnet. ">) (T <SETG WT-SIDE-BOLT-DONE T> <MOVE ,WT-TIN-MULE ,WT-KNEE-HIGH-GATE> <FSET ,WT-TIN-MULE ,TOUCHBIT>)>
        <TELL "Pip zieht den Riegel auf. Das reparierte Maultier geht mit einem bewusst weiten Schritt hindurch." CR> <RTRUE>)>>

<ROUTINE WT-PASTE-JAR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PASTE-JAR> <TELL "Der feuchte Kleister riecht am Rand sauer und darunter etwas milder. Die Arbeit kann heute warten, bis der Kleister sich gesetzt hat." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,WT-PASTE-JAR>
        <TELL "Pip schnuppert und stellt den Topf zurück, ohne das Wasser darin aufzuwirbeln." CR> <RTRUE>)>>
<GLOBAL WT-NOTCHED-CAST-LIST-DONE <>>
<GLOBAL WT-HIDDEN-PULLEY-DONE <>>
<GLOBAL WT-DIMMER-TONGUE-DONE <>>
<GLOBAL WT-PADDED-CLEAT-DONE <>>

<ROUTINE WT-WOVEN-HASP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOVEN-HASP> <TELL "Die Zunge besteht aus Wolle statt aus Eisen. Wer die Kiste verschließen wollte, rechnete damit, dass der Deckel etwas nachgibt." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,WT-WOVEN-HASP>
        <TELL "Pip hebt die Zunge. Der Deckel öffnet sich einen Spalt und duftet nach Zimt." CR> <RTRUE>)>>

<ROUTINE WT-WOODEN-SLIPPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-WOODEN-SLIPPER> <TELL "Spuren auf dem Spann zeigen, dass dieser Schuh von innen neu besohlt wurde. Jemand hat die erste Sohle durchgetanzt." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-WOODEN-SLIPPER>
        <TELL "Das Holz ist kalt; das Seidenfutter bewahrt noch die Form des fehlenden Fußes." CR> <RTRUE>)>>

<ROUTINE WT-NOTCHED-CAST-LIST-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-NOTCHED-CAST-LIST> <TELL "Die fehlende Rolle ist der Fuchs. Beim letzten Mal hob sich der Vorhang von der Seite, damit niemand im vollen Licht auftreten musste." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-NOTCHED-CAST-LIST>
        <COND (,WT-NOTCHED-CAST-LIST-DONE <TELL "Sie ist bereits gelesen. ">) (T <SETG WT-NOTCHED-CAST-LIST-DONE T>)>
        <TELL "Der fast abgeriebene Satz des Fuchses lautet: WENN DU MIR EIN WENIG DUNKEL LÄSST, KANN ICH ANFANGEN." CR> <RTRUE>)>>

<ROUTINE WT-PAPER-CONE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PAPER-CONE> <TELL "Gefalteter Karton verhindert, dass der Schall nach oben dringt. Ein gutes Flüstern sollte an den Vorhängen entlanglaufen und nicht durch die Dachbalken." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,WT-PAPER-CONE>
        <TELL "Pip hört ein winziges Knarren, wo ein Stift ins alte Holz hinein- und wieder herausführt." CR> <RTRUE>)>>

<ROUTINE WT-IRON-COSTUME-HOOK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-IRON-COSTUME-HOOK> <TELL "Das Fuchskostüm hing hier so lange, dass es eine Stelle am Haken blank polierte. Es musste nicht neu aussehen, um es wieder aufzuhängen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-IRON-COSTUME-HOOK>
        <TELL "Pip reibt die Stelle glatt; ein loser Faden bleibt am Ärmel hängen." CR> <RTRUE>)>>

<ROUTINE WT-HIDDEN-PULLEY-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-HIDDEN-PULLEY> <TELL "Eine kleine Rolle hinter der Vorhangstange. Das Seil ist noch für einen schnellen Lichtwechsel eingefädelt." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,WT-HIDDEN-PULLEY>
        <COND (<NOT ,WT-NOTCHED-CAST-LIST-DONE> <TELL "Der Vorhang schwingt, doch es ist nicht zu erkennen, wohin das Licht fallen soll. Hinter der Bühne muss stehen, wie dieses Zeichen gemeint war." CR> <RTRUE>)>
        <COND (,WT-HIDDEN-PULLEY-DONE <TELL "Sie ist bereits eingestellt. ">) (T <SETG WT-HIDDEN-PULLEY-DONE T>)>
        <TELL "Der rote Stoff läuft quer herüber, lässt aber hinter der Bühne ein wenig Dunkelheit." CR> <RTRUE>)>>

<ROUTINE WT-EMBROIDERED-TAIL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-EMBROIDERED-TAIL> <TELL "An einem Ende der Stickerei sitzen drei Reparaturknoten. Als der Faden riss, verließ der Fuchs die Bühne auf einem anderen Weg." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-EMBROIDERED-TAIL>
        <TELL "Pip stellt beide Füße über den Schwanz, als wollte Pip ihn für seinen Besitzer warm halten." CR> <RTRUE>)>>

<ROUTINE WT-BACKED-CUE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-BACKED-CUE> <TELL "Der nächste Satz soll hinter der Bühne gesprochen werden. Das hilft, wenn der Zuhörer noch nicht gesehen werden möchte." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,WT-BACKED-CUE>
        <TELL "Mit Bleistift steht dort: LASS EINEN FUSS IM SCHATTEN." CR> <RTRUE>)>>

<ROUTINE WT-DIMMER-TONGUE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-DIMMER-TONGUE> <TELL "Stelle dies erst ein, wenn die Kulissen wie auf der Besetzungsliste stehen. Der Fuchs braucht genug Licht zum Sehen, aber nicht genug, um gesehen zu werden." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,WT-DIMMER-TONGUE>
        <COND (<NOT ,WT-HIDDEN-PULLEY-DONE> <TELL "Stelle zuerst die versteckte Rolle so ein, dass ein dunkler Eingang bleibt." CR> <RTRUE>)>
        <COND (,WT-DIMMER-TONGUE-DONE <TELL "Sie ist bereits eingestellt. ">) (T <SETG WT-DIMMER-TONGUE-DONE T>)>
        <TELL "Pip schiebt die Zunge in die linke Kerbe. Der Boden leuchtet sanft, außerhalb des Blickfelds des Publikums." CR> <RTRUE>)>>

<ROUTINE WT-SOFT-STOPPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-SOFT-STOPPER> <TELL "Dieser Stopfen lässt den Applaus gedämpft zurückklingen. Das ist kein Trick: Beifall hinter der Bühne muss nicht durch den ganzen Raum dringen, um zu zählen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-SOFT-STOPPER>
        <TELL "Pip drückt die Wolle fest, und das Klopfen der Fingerknöchel verstummt." CR> <RTRUE>)>>

<ROUTINE WT-PADDED-CLEAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-PADDED-CLEAT> <TELL "Befestige das Seil, sobald die Bühne ohne grelles Licht zu sehen ist. Wenn alles bereit ist, mache den Vorhang für morgen auch für eine kleinere Hand leicht bedienbar." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,WT-PADDED-CLEAT>
        <COND (<NOT ,WT-DIMMER-TONGUE-DONE> <TELL "Stelle die Verdunkelungszunge auf der Halblichtbühne ein. Der Vorhang allein kann das Licht nicht sanft machen." CR> <RTRUE>)>
        <COND (,WT-PADDED-CLEAT-DONE <TELL "Sie ist bereits befestigt. ">) (T <SETG WT-PADDED-CLEAT-DONE T>)>
        <TELL "Die Schnur hebt sich gleichmäßig und zieht den alten Vorhang an seinen Platz. Am Bühnenrand ist gerade Platz für einen hölzernen Fuchs." CR> <RTRUE>)>>

<ROUTINE WT-VELVET-SCRAP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,WT-VELVET-SCRAP> <TELL "Der Samt ist darunter noch tiefgrün. Die abgewetzte Seite trägt die Spuren vieler Jahre, in denen Kinder sich neugierig nach vorn lehnten." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,WT-VELVET-SCRAP>
        <TELL "Pip faltet die grüne Seite zurück in ihre Dunkelheit und lässt einen Platz zum Sitzen frei." CR> <RTRUE>)>>

<ROUTINE WT-BENCH-ROUNDS ()
 <COND (,REPAIR-BOOK-OPEN <TELL "Schließe das Reparaturbuch, bevor du die Werkbank verlässt." CR> <RFALSE>)
       (T <RETURN ,WT-LAMP-PLATFORM>)>>

<ROUTINE WT-ROUNDS-EPILOGUE ()
 <COND (,WT-SPRING-CATCH-DONE <TELL "Über der Werkbank rollt die Probeente aus Zinn auf ihren neu ausbalancierten Rädern. Am Rand hält sie inne, fasst Mut und dreht zu einer zweiten Runde um." CR>)>
 <COND (,WT-DOUBLE-CATCH-DONE <TELL "Die Laternen erwachen der Reihe nach, erst tief beim Pflaster und dann hoch über dem Platz. Der Bäcker an der Ecke hebt erleichtert und zum Gruß einen hölzernen Laib zu Pip empor." CR>)>
 <COND (,WT-WOODEN-MOUTH-DONE <TELL "Die Nachtpost stellt vor Sonnenaufgang einen Brief zu. Nutmeg kann die Neuigkeit riechen, bevor sie bei ihr ankommt: Zeder und der feine holzige Duft eines Papierumschlags." CR>)>
 <COND (,WT-SIDE-BOLT-DONE <TELL "Im Licht der Schrottplatzlaterne verlässt ein schiefes Zinnmaultier den Hof aus eigener Kraft. Es läuft nicht geradeaus. Einmal schwenkt es seinen schiefen Kopf und geht weiter." CR>)>
 <COND (,WT-PADDED-CLEAT-DONE <TELL "Tolliver erkennt das Stück roten Vorhang, bevor er Pip sieht. „Ich weiß noch, wo wir den aufgehängt haben“, sagt er. Das alte Theater bekommt einen weiteren Abend." CR>)>>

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
        <COND (,WT-SPRING-CATCH-DONE <TELL "Das Zinnmodell ruht gerade auf zwei Rädern. Rechts ragt die Achse weiter heraus; links reicht sie für das neue Rad genau aus." CR>)
              (T <TELL "Das Probemodell besteht ganz aus Zinn, anders als die schiefe Holzente auf der Werkbank. Ein einzelner Kratzer links weist auf die Form für das fehlende Rad." CR>)>
        <RTRUE>)
       (<VERB? PUSH>
        <COND (,WT-SPRING-CATCH-DONE <TELL "Pip gibt der Zinnente einen kleinen Schubs. Sie folgt der Bahn und kommt von selbst zurück, noch immer aufrecht." CR>)
              (T <TELL "Die geschlossene Sperre bietet ihr einen sicheren Warteplatz. Benutze die Radform, bevor du die Bahn ausprobierst." CR>)>
        <RTRUE>)
       (<VERB? KNOCK> <TELL "Ein leises, hohles Klonk. Eine Holzente würde sanfter antworten." CR> <RTRUE>)>>

<ROUTINE WT-TIN-MULE-F ()
 <COND (<VERB? EXAMINE>
        <COND (,WT-SIDE-BOLT-DONE <TELL "Sein vierter Huf zeigt noch immer nach außen. Gerade in diesem seltsamen Winkel kann er etwas Gewicht tragen." CR>)
              (T <TELL "Das Zinnmaultier steht still, während der Wagenheber es trägt. Seine zerkratzte Seite zeigt dasselbe eingerahmte Zeichen wie der Name im Verzeichnis." CR>)>
        <RTRUE>)
       (<VERB? RUB> <TELL "Pip krault es zwischen den Ohren, wo nichts geschliffen oder geradegerichtet werden muss. Das Maultier neigt den Kopf zu Pips Hand." CR> <RTRUE>)
       (<VERB? LISTEN> <TELL "Drei schwere Tritte und ein leichter vierter sind zu hören. Der helle Klang gehört zu einem anderen Metall, nicht zu einem anderen Tier." CR> <RTRUE>)>>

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
     <COND (<G? ,NUTMEG-TRUST 2>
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

;"The tray changes thresholds with the weight itself. It gives Purl a choice."
<ROUTINE WT-BENCH-RAISED? () <IN? ,WT-BRASS-REEL ,WT-COUNTER-CUP>>

<ROUTINE WT-BENCH-TO-WINDOW ()
 <COND (<WT-BENCH-RAISED?> <RETURN ,WT-PORTER-WINDOW>)
       (T <TELL "Die Lieferschwelle liegt über der Bank. Mit der Gegengewichtsschale lässt sich die Bank anheben." CR> <RFALSE>)>>

<ROUTINE WT-WINDOW-TO-BENCH ()
 <COND (<WT-BENCH-RAISED?> <RETURN ,WT-PORTER-BENCH>)
       (T <TELL "Die nahe Bankkante liegt weit unter der Schwelle. Nimm den Weg über die Ersatzschürze und die Seitentür." CR> <RFALSE>)>>

<ROUTINE WT-BENCH-TO-REST ()
 <COND (<NOT <WT-BENCH-RAISED?>> <RETURN ,WT-GROUND-REST>)
       (T <TELL "Pip sieht den Teppich, aber von der angehobenen Bank ist es zu weit hinunter. Der Pfotendurchgang führt außen herum." CR> <RFALSE>)>>

<ROUTINE WT-REST-TO-BENCH ()
 <COND (<NOT <WT-BENCH-RAISED?>> <RETURN ,WT-PORTER-BENCH>)
       (T <TELL "Die Bank ist für Pip außer Reichweite. Der niedrige Pfotendurchgang bleibt offen." CR> <RFALSE>)>>

<ROUTINE WT-PORTER-BENCH-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "An der schwenkbaren Bank hängt eine Gegengewichtsschale. Die Treppe liegt im Süden, der Pfotendurchgang im Westen.">
        <COND (<WT-BENCH-RAISED?> <TELL " Die Bank reicht bis zur hohen Lieferschwelle im Nordosten. Der Teppich im Osten ist zu weit unten.">)
              (T <TELL " Die Bank reicht zum Ruheplatz im Osten. Die Lieferschwelle im Nordosten ist zu hoch.">)>
        <CRLF>)>>

<ROUTINE WT-PORTER-TRAY-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Latten und die Schale liegen auf entgegengesetzten Seiten des Drehstifts. Ein Gewicht in der Schale drückt ein Ende hinab und hebt die Latten zur Schwelle." CR> <RTRUE>)
       (<VERB? LOOK-UNDER>
        <TELL "Zwei Holzanschläge begrenzen die Bewegung. Die Bank kann weder in den Spalt fallen noch höher als bis zur Lieferschwelle steigen." CR> <RTRUE>)
       (<VERB? PUSH MOVE>
        <TELL "Die Bank kippt unter Pips Hand und kommt zur Ruhe, sobald Pip loslässt. Sie braucht ein Gewicht, das in der Schale bleiben kann." CR> <RTRUE>)>>

<ROUTINE WT-COUNTER-CUP-F ()
 <COND (<AND <EQUAL? ,PRSI ,WT-COUNTER-CUP> <VERB? PUT PUT-ON>>
        <COND (<AND <EQUAL? ,PRSO ,WT-BRASS-REEL> <HELD? ,PRSO>>
               <MOVE ,WT-BRASS-REEL ,WT-COUNTER-CUP>
               <TELL "Die Messingspule sitzt in der Schale. Die nahe Kante steigt sanft, bis die Latten die hohe Schwelle erreichen." CR>
               <COND (<IN? ,WT-PURL ,WT-PORTER-BENCH>
                      <TELL "Purl legt beide Pfoten flach auf. „Ich kann hier oben Dinge abliefern. Das heißt nicht, dass ich hier oben bleiben möchte.“" CR>)>)
              (T <TELL "Das sitzt nicht sicher in der runden Schale. Man könnte es zu leicht im Spalt verlieren." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <COND (<WT-BENCH-RAISED?> <TELL "Die Spule liegt dicht an der Innenwand. Die Schale hält das entfernte Ende unten." CR>)
              (T <TELL "Der runde Boden ist so breit wie eine Spule. Ein eckiger Gegenstand müsste auf seiner Kante stehen." CR>)>
        <RTRUE>)>>

<ROUTINE WT-BRASS-REEL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Sie ist schwerer als eine leere Spule. Ihr flacher Rand würde in einer runden Schale aufliegen, statt wegzurollen." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Die Schnur liegt in ihrer abgenutzten Rille; keine lose Schlaufe kann eine Pfote einfangen." CR> <RTRUE>)
       (<AND <VERB? TAKE> <IN? ,WT-BRASS-REEL ,WT-COUNTER-CUP>>
        <MOVE ,WT-BRASS-REEL ,WINNER>
        <TELL "Pip hebt die Spule heraus. Die Bank sinkt, bis ihre nahe Kante wieder den Teppich erreicht." CR> <RTRUE>)>>

<ROUTINE WT-PURL-DESC (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,WT-PURL ,WT-GROUND-REST>
               <TELL "Purl hat eine Papierpfote unter den Teppich gesteckt. Die andere liegt noch draußen, als hätte er sich noch nicht ganz entschieden, mit der Arbeit aufzuhören." CR>)
              (<WT-BENCH-RAISED?>
               <TELL "Purl hält sich mit einer flachen Pfote an der hohen Kante fest und schaut zum Teppich, ohne sich hinüberzulehnen." CR>)
              (T <TELL "Purl wiegt sich am Ende der Latten auf den Fersen." CR>)>
        <RTRUE>)>>

<ROUTINE WT-PURL-F ()
 <COND (<AND <VERB? SHOW> <EQUAL? ,PRSI ,WT-PURL> <EQUAL? ,PRSO ,WT-BRASS-REEL>>
        <TELL "Purl tippt mit einem Papierzeigefinger auf den runden Boden. „Das ist ein gutes Gewicht. Nur ein Teil der Bank muss tiefer sinken, wenn du es hineinlegst.“" CR> <RTRUE>)
       (<AND <VERB? GIVE GIVE-TO> <EQUAL? ,PRSI ,WT-PURL> <EQUAL? ,PRSO ,WT-BRASS-REEL>>
        <TELL "Purl hebt beide Pfoten. „Ich habe heute genug getragen. Wenn es die Bank bewegen soll, leg es selbst in die Schale.“" CR> <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "Purl ist aus einer alten Lieferliste gefaltet. Ein halbes Dutzend Namen steht auf seinem weißen Rücken; eine Falte läuft genau durch seinen eigenen." CR> <RTRUE>)
       (<VERB? TAKE RUB>
        <TELL "Purl macht einen halben Schritt zurück. „Ich kann ein Paket tragen. Ich möchte nicht das Paket sein.“" CR> <RTRUE>)
       (<VERB? TELL>
        <COND (<IN? ,WT-PURL ,WT-GROUND-REST>
               <TELL "Purl blickt zum Fenster und schiebt die zweite Pfote unter den Teppich. „Es kann bis morgen warten. Es wird immer noch Briefe geben.“" CR>)
              (<WT-BENCH-RAISED?>
               <TELL "Purl spricht, ohne die Latten loszulassen. „Für die Briefe ist die Schwelle gut. Ich hätte gern Boden unter den Füßen, unter dem nichts mehr ist.“" CR>)
              (T <MOVE ,WT-PURL ,WT-GROUND-REST>
                 <TELL "Purl setzt erst einen Fuß auf den Teppich, dann den anderen. „Ich darf hier aufhören, ohne jemandem etwas schuldig zu bleiben.“ Aus eigener Kraft geht er zum Kleiderhaken." CR>)>
        <RTRUE>)>>

<ROUTINE WT-PAW-SILL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Auf der Schwelle ist ein breiter Platz für ein Paket und ein schmaler für die Zehen dessen, der es hindurchreicht." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Eine kalte, halbmondförmige Stelle ist dort abgenutzt, wo früher eine Papierpfote ruhte, während ihr Besitzer auf Antwort wartete." CR> <RTRUE>)>>

<ROUTINE WT-COAT-PEG-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Der Haken ist stark genug für einen Papiermantel. Sein Ende ist weich, weil jemand es umgefaltet hat, damit der Mantel nicht reißt." CR> <RTRUE>)>>

<ROUTINE WT-AIRY-APRON-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Unter der Schürze wird das Licht honigfarben. Für ein Kind oder einen Papierhasen ist hier Platz, doch auf dem Boden ist nichts versteckt." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Die neueren Stiche sind schwer zu erkennen, bis Pip den Saum von unten abreibt." CR> <RTRUE>)>>

<ROUTINE WT-PAW-RIDGES-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Spuren führen am Boden um den Drehpunkt herum. Jemand hat sie ausgetreten, um größeren Füßen Platz zu lassen." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Die Rillen fühlen sich an wie die Innenseite der abgenutzten gelben Stiftschale zu Hause." CR> <RTRUE>)>>

<ROUTINE WT-SHORT-STEP-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Jemand hat eine kleinere Stufe in die große geschnitten, ohne den Platz für einen großen Fuß wegzunehmen." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Die kleinere Stufe ist an ihrer Innenseite bis ganz nach oben glatt poliert." CR> <RTRUE>)>>

<ROUTINE V-SHOW ()
 <TELL "Pip zeigt " THE ,PRSI ": " THE ,PRSO ". Der Gegenstand bleibt bei Pip." CR>
 <RTRUE>>
