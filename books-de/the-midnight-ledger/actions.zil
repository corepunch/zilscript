<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punkte: " N ,SCORE " von " N ,SCORE-MAX " Punkten, in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 8> 1>> "." CR>
    ,SCORE>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T> <SETG HERE ,VESTIBULE> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "Los 9 ist aus einer versiegelten Kiste verschwunden. Das Auktionshaus beschuldigt Ives. Venn will Beweise. Auf ihrer Tafel fehlen Ort, Zeit und Name." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<SYNTAX TELL OBJECT (FIND ACTORBIT) (IN-ROOM) FROM OBJECT = V-TELL>
<SYNTAX HINT = V-BOOK-HINT>
<SYNONYM HINT TIPP HINWEIS HILFE>
<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX CHOOSE OBJECT (IN-ROOM) = V-CHOOSE-FINDING>
<SYNONYM CHOOSE WÄHLE WÄHL WAEHLE WAEHL>
<SYNTAX KLAPP UM OBJECT = V-SPIN>
<SYNTAX LOOK UM = V-LOOK>
<SYNONYM KLAPP KLAPPE>
; The classic rules only know ATTACK WITH a weapon; a hearing has none, so
; a bare "attack ives" reaches the actor's own reply.
<SYNTAX ATTACK OBJECT (FIND ACTORBIT) (ON-GROUND IN-ROOM) = V-ATTACK>
; SIT is a synonym of CLIMB, which wants an object; sitting down alone is
; answered by the room.
<SYNTAX CLIMB = V-LEDGER-SIT>

<ROUTINE V-LEDGER-SIT ()
 <COND (<EQUAL? ,HERE ,CHAMBER> <PERFORM ,V?CLIMB-ON ,MTABLE> <RTRUE>)
       (T <TELL "Es gibt hier nichts zum Sitzen oder Klettern, und die Anhörung wartet." CR>)>>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION INFERENCE)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 3>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (T <TELL .INFERENCE CR>)>
    <RTRUE>>

<ROUTINE V-BOOK-HINT ()
 <COND (<NOT ,SCALE-SEEN>
        <SHOW-HINT 1
           "Das Gewicht der versiegelten Kiste hat sich verändert."
           "Der Waagenraum liegt westlich der Anhörungskammer."
           "Der Papierstreifen an der Waage hält jede Wägung fest.">)
       (<NOT ,LEDGER-READ>
        <SHOW-HINT 6
           "Die elf Pfund verschwanden zwischen den letzten beiden Wägungen."
           "Der Aktenraum liegt östlich der Anhörungskammer."
           "Im Mitternachtsregister stehen die Wiegezeiten.">)
       (<NOT ,SEAL-SEEN>
        <SHOW-HINT 2
           "Ein Siegel erfasst nur die Fuge, über der es sitzt."
           "Der Transitkäfig liegt nördlich des Aktenraums."
           "Die Kiste trägt zwei verschiedene Markierungen.">)
       (<NOT ,CAB-SEEN>
        <SHOW-HINT 7
           "Das Prüfscharnier hat einen eigenen Riegel."
           "Die Schlüssel zum Transitkäfig hängen im Aktenraum."
           "Die Schlüssel hängen einzeln an beschrifteten Haken.">)
       (<NOT ,REG-READ>
        <SHOW-HINT 3
           "Die Anhörung braucht einen Namen und eine Uhrzeit."
           "Die öffentliche Registratur verzeichnet, wer sich ein- und ausgetragen hat."
           "Nur wer zwischen den beiden Wägungen ging, kommt infrage. Im Schichtregister stehen die Uhrzeiten.">)
       (<NOT ,CASE-READY>
        <SHOW-HINT 4
           "Die Beweistafel hat drei Spalten."
           "Jede Spalte muss ausgefüllt sein, bevor du ein Ergebnis vorlegen kannst."
           "Die Scharnierseite der Tafel hält die Rekonstruktion für die Anhörung bereit.">)
       (T
        <SHOW-HINT 5
           "Das Ergebnis liegt bei dir."
           "Zwei Karten hängen am Panel."
           "Auf beiden Karten steht ein Name. Der passende Name erklärt, mit welchem Schlüssel sich die Kiste öffnen ließ.">)>>

<SYNTAX LISTEN = V-LEDGER-LISTEN>
<SYNTAX SMELL = V-LEDGER-SMELL>

<ROUTINE V-LEDGER-LISTEN ()
 <COND (<==? ,HERE ,VESTIBULE>
        <TELL "Eine Stimme im Norden: »Elf Pfund.« Eine zweite, näher: »Er war die ganze Zeit an der Waage.«" CR>)
       (<==? ,HERE ,CHAMBER> <PERFORM ,V?LISTEN ,MVENN>)
       (<==? ,HERE ,SCALEHOUSE> <PERFORM ,V?LISTEN ,MTUBE>)
       (<==? ,HERE ,CLOAKROOM> <PERFORM ,V?LISTEN ,MRADIATOR>)
       (<==? ,HERE ,REGISTRY> <PERFORM ,V?LISTEN ,MSLEEVE>)
       (<==? ,HERE ,CAGE> <PERFORM ,V?LISTEN ,MCRATE>)
       (T <TELL "Wasser tropft in einen Eimer. Dazwischen klirren die Messingmarken der Schlüssel." CR>)>>

<ROUTINE V-LEDGER-SMELL ()
 <COND (<==? ,HERE ,VESTIBULE> <PERFORM ,V?SMELL ,MURN>)
       (<==? ,HERE ,CLOAKROOM> <PERFORM ,V?SMELL ,MCOAT>)
       (<==? ,HERE ,REGISTRY> <PERFORM ,V?SMELL ,MSLEEVE>)
       (<==? ,HERE ,CAGE> <PERFORM ,V?SMELL ,MCRATE>)
       (<==? ,HERE ,RECORDS>
        <TELL "Es riecht nach Orangenschale, am stärksten beim Schlüsselschrank." CR>)
       (<==? ,HERE ,SCALEHOUSE>
        <TELL "Heißes Farbband und der Kreidestaub des Trägers." CR>)
       (T <TELL "Tinte und feuchte Kragen. An einem Ärmel hängt Kaffeeduft." CR>)>>

<ROUTINE VESTIBULE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Nasse Fußspuren überqueren die Auktionsvorhalle vorbei an einem Aushang und einem Kaffeekessel. Stimmen murmeln in der Anhörungskammer nördlich. Ives ist in der Garderobe östlich." CR>)>>

<ROUTINE CHAMBER-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "In der Anhörungskammer wartet Schreiberin Venn neben der Beweistafel.">
 <COND (,CASE-READY <TELL " Die Karten für Ives und Orr hängen zur Entscheidung an der Tafel.">)
       (<AND ,SCALE-SEEN ,LEDGER-READ ,SEAL-SEEN ,CAB-SEEN ,REG-READ>
        <TELL " Venn hat neben jeder Spalte einen Beleg liegen. Sie legt die Hand an das Scharnier.">)>
 <TELL " Der Waagenraum liegt westlich und der Aktenraum östlich. Die Registratur liegt nördlich, die Auktionsvorhalle südlich." CR>)>>

<ROUTINE CLOAKROOM-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der Heizkörper zischt hinter nassen Mänteln. Porter Ives greift nach Taschen, die nicht mehr da sind. Die Auktionsvorhalle liegt westlich." CR>)>>

<ROUTINE SCALEHOUSE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Eine Uhr tickt über der Waage des Waagenraums und ihrem Papierstreifen. Die Anhörungskammer liegt östlich." CR>)>>

<ROUTINE RECORDS-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Wasser tropft im Aktenraum von der Decke. Das Mitternachtsregister liegt offen. Ein Schlüsselschrank hängt neben dem offenen Gitter nördlich zum Transitkäfig. Die Anhörungskammer liegt westlich." CR>)>>

<ROUTINE CAGE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der Transitkäfig wirft Schatten auf ein Syndikatsiegel und eine Kiste, die">
       <COND (,CRATE-CLOSED <TELL " mit geschlossenem Deckel dasteht.">)
             (T <TELL " ihren Deckel schräg angelehnt hat.">)>
       <TELL " Der beleuchtete Aktenraum liegt südlich." CR>)>>

<ROUTINE REGISTRY-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der Regen hat das Schichtregister der öffentlichen Registratur aufgeweicht. Orr öffnet und schließt fortwährend eine Manschette, seine Dokumentenmappe unter dem Arm. Die Kammer liegt südlich." CR>)>>

<ROUTINE MNOTICE-F ()
 <COND
  (<VERB? EXAMINE READ> <TELL "Ein getippter Aushang des Auktionssyndikats. Lot 9, ein Messing-Astrolab, wurde nach der öffentlichen Besichtigung in eine Transitkiste gepackt. Bei der Mitternachtswägung war es verschwunden, und Porter Ives soll für den Verlust unterschreiben. Darunter hat die Schreiberin mit Tinte hinzugefügt: Ein öffentliches Ergebnis muss angeben, wo, wann und von wem das Lot genommen wurde, nicht nur, wer das Geld nötig hatte." CR>)
  (<VERB? RUB> <TELL "Das Papier ist feucht genug, um es mit dem Daumen zu falten. Die Tinte der Notiz der Schreiberin ist etwas verlaufen." CR>)
  (<VERB? SMELL> <TELL "Feuchtes Papier und abgestandener Kaffee." CR>)
  (<VERB? TAKE> <TELL "Er ist für die Öffentlichkeit angeschlagen und bleibt angeschlagen." CR>)>>

<ROUTINE MURN-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein hoher Stahlkaffeekessel. Die letzten Tassen sind zu schwarzem Schlamm auf dem Boden eingekocht. Ein aufgeklebtes Schild besagt, dass er nur auf Anweisung der Schreiberin geleert werden darf." CR>)
  (<VERB? RUB> <TELL "Noch warm. Jemand hat ihn die ganze Nacht eingeschaltet gelassen, und niemand hat daraus getrunken." CR>)
  (<VERB? SMELL> <TELL "Verbrannter Kaffee, der Geruch jeder langen Nacht im Auktionshaus." CR>)
  (<VERB? OPEN LOOK-INSIDE> <TELL "Du hebst den Deckel über einem Zentimeter schwarzen Schlamm und legst ihn wieder auf." CR>)
  (<VERB? DRINK TAKE> <TELL "Auch nach einer solchen Nacht bist du nicht so verzweifelt." CR>)>>

<ROUTINE MCOAT-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ives' schwerer Mantel, völlig durchnässt und auf den Boden tropfend. Weißer Kreidestaub ist in beide Taschen eingerieben." CR>)
  (<VERB? SEARCH LOOK-INSIDE OPEN>
   <FCLEAR ,MPOCKETS ,INVISIBLE>
   <TELL "Ives sieht dir dabei zu. Die Taschen enthalten einen Kreidestummel, eine Straßenbahnfahrkarte und ein Zuckerbonbon. Keinen Schlüssel." CR>)
  (<VERB? RUB> <TELL "Du drückst eine Falte des Wollstoffs. Wasser läuft dir ans Handgelenk; der Mantel würde die ganze Nacht zum Trocknen brauchen." CR>)
  (<VERB? MOVE> <TELL "Ives fängt den Mantel am Kragen auf, bevor er herunterrutscht. »Das ist der einzige trockene Haken,« sagt er, obwohl der Mantel völlig nass ist." CR>)
  (<VERB? SMELL> <TELL "Nasse Wolle und Kreide. Keine Orangen." CR>)
  (<VERB? TAKE> <TELL "»Das gehört mir,« sagt Ives, bevor deine Hand dort ankommt." CR>)>>

<ROUTINE MIVES-F ()
 <COND
   (<AND <VERB? TELL> <EQUAL? ,PRSO ,MIVES> <EQUAL? ,PRSI ,MLOT>>
   <TELL "»Ich habe den Deckel markiert, bevor die Kiste zur Waage kam«, sagt Ives. »Die Markierung war noch da, als sie die Kiste leer fanden.«" CR>)
 (<AND <VERB? TELL> <EQUAL? ,PRSI ,MCOAT ,MPOCKETS>>
   <TELL "»Ein Stück Kreide für eine ganze Schicht.« Ives hält Daumen und Zeigefinger einen Zentimeter auseinander. »Wenn ich die Kiste auseinandergenommen hätte, glaubst du nicht, ich hätte mehr als das in meinen Taschen gehabt?«" CR>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,MRADIATOR>>
   <TELL "»Er schlägt die ganze Nacht,« sagt Ives. »Die Uhr geht falsch, die Rohre klagen. Irgendwie wird nur der Portier je notiert.«" CR>)
  (<VERB? EXAMINE TELL> <COND (,CASE-READY <TELL "»Lasst sie sagen, wessen Hand am Riegel war,« sagt Ives. »Ich kann vieles ertragen, aber nicht noch einen Satz über meinen Charakter.«" CR>)
  (,CLOCK-SEEN <TELL "»Ich habe ihnen gesagt, es war zwölf nach der Uhr im Waagenraum,« sagt Ives. »Wenn diese Uhr zweimal zwölf zeigt, ist das der Fehler der Uhr, nicht meiner.«" CR>)
  (T <TELL "Ives verschränkt seine großen Arme. »Die Schreibkreide in meiner Tasche ist für die Versandmarkierungen,« sagt er. »Ich kreide jede Kiste, wenn sie gepackt wird. Ich habe die ganze Nacht meinen Dienst an der Waage gemacht und nie einen Schlüssel berührt.« Er wartet, wütend und still, darauf, dass du versuchst, ihn zu überführen." CR>)>)
  (<VERB? SMELL> <TELL "Nasse Wolle und Kreidestaub." CR>)
  (<VERB? RUB> <TELL "Er zuckt zurück. »Frag mich, was du willst. Streichle mich nicht wie ein Pferd.«" CR>)
  (<VERB? ATTACK KICK> <TELL "Die Anhörung war ohne dich schon hart genug für ihn." CR>)>>

<ROUTINE MVENN-F ()
 <COND
   (<AND <VERB? TELL> <EQUAL? ,PRSO ,MVENN> <EQUAL? ,PRSI ,MLEDGER>>
   <TELL "»Zwei Wägungen im Register«, sagt Venn. »Prüf genau, was Ives da unterschrieben hat.«" CR>)
  (<AND <VERB? TELL> <EQUAL? ,PRSO ,MVENN> <EQUAL? ,PRSI ,MSCALE>>
   <TELL "»Sieh dir beide Wägungen auf dem Papierstreifen an«, sagt Venn. »Auf den Unterschied kommt es an.«" CR>)
  (<AND <VERB? TELL> <EQUAL? ,PRSO ,MVENN> <EQUAL? ,PRSI ,MLOT>>
   <TELL "»Das Astrolabium und seine Einlage fehlen«, sagt Venn. »Fang mit den beiden Gewichten der Kiste an.«" CR>)
 (<VERB? EXAMINE TELL> <COND (,CASE-READY <TELL "»Das Ergebnis kommt auf Papier unter deinem Namen, nicht meinem,« sagt Venn. »Drehe die Karte, die dazu passt.«" CR>)
  (,SEAL-SEEN <TELL "»Ein geliehenes Siegel kann einen von uns schuldig aussehen lassen,« sagt Venn. »Finde heraus, wer die Kiste tatsächlich hätte erreichen können, als sie Gewicht verlor.«" CR>)
  (T <TELL "Venn verschließt ihren Stift. »Die Papiere liegen alle für dich bereit,« sagt sie. »Drehe das Panel, wenn du zeigen kannst, wo, wann und wer, so eindeutig, dass ein Lügner dieselbe Geschichte damit nicht erzählen könnte.«" CR>)>)
  (<VERB? LISTEN> <TELL "Ihr Stift kratzt gleichmäßig. Sie schreibt alles auf, was jemand sagt, auch du." CR>)
  (<VERB? RUB> <TELL "Venn sieht deine Hand an, bis du sie zurückziehst." CR>)
  (<VERB? ATTACK KICK> <TELL "Die Schreiberin einer Anhörung zu schlagen würde dich zum nächsten Fall auf der Liste machen." CR>)>>

<ROUTINE MORR-F ()
 <COND
   (<AND <VERB? TELL> <EQUAL? ,PRSO ,MORR> <EQUAL? ,PRSI ,MLOT>>
   <TELL "»Ein Astrolabium aus Messing«, sagt Orr. »Das kann dir jeder sagen, der bei der Besichtigung war.«" CR>)
 (<AND <VERB? TELL> <EQUAL? ,PRSI ,MREG>>
   <COND (,REG-READ
          <TELL "Orr legt einen Finger knapp über seine 11:55-Unterschrift. »Das verzeichnet, wann ich den Raum verlassen habe, nicht wohin ich gegangen bin.« Er lässt eine saubere Lücke zwischen seinem Finger und der Zeile für den fehlenden Schlüssel." CR>)
         (T <TELL "Orr dreht das Schichtregister zu dir hin. »Die Einträge sind öffentlich. Lies die Zeiten selbst.«" CR>)>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,MSLEEVE>>
   <TELL "Orr drückt die Schnalle zu. »Bewertungen.« Etwas Hartes klopft von innen gegen die Schnalle; er bietet nicht an, dich prüfen zu lassen." CR>)
  (<VERB? EXAMINE TELL> <COND (,CASE-READY <TELL "»Ich dachte, du würdest sein Wort gegen meins stellen,« sagt Orr. Er hat aufgehört, die Manschette zuzuknöpfen." CR>)
  (,REG-READ <TELL "»Du wirst sehen, dass ich mich um 11:55 Uhr aus der Registratur ausgetragen habe,« sagt Orr. »Wohin ich danach gegangen bin? Das Register ist kein Tagebuch.«" CR>)
  (T <TELL "Orr lächelt dünn. »Der Portier hatte seine Kreide überall auf dieser Kiste,« sagt er. »Das sollte für jeden vernünftigen Menschen genug sein.«" CR>)>)
  (<VERB? SMELL> <TELL "Teure Seife, und darunter, sehr schwach, Orangen." CR>)
  (<VERB? SEARCH> <TELL "»Du hast keine Befugnis, einen Taxator zu durchsuchen,« sagt Orr und schiebt seine lange Dokumentenmappe noch enger unter seinen Arm." CR>)
  (<VERB? RUB> <TELL "Er tritt zurück. »Vorsicht mit dem Anzug.«" CR>)
  (<VERB? ATTACK KICK> <TELL "Das würde Orr genau die Szene geben, die er will." CR>)>>

<ROUTINE MSCALE-F ()
 <COND
  (<VERB? EXAMINE READ SEARCH> <COND (<NOT ,SCALE-SEEN> <SCORE-UPD 3>)> <SETG SCALE-SEEN T> <TELL "Die Waage druckt für jede Wägung einen Papierstreifen aus. Der heutige Streifen zeigt dieselbe Kiste zweimal gewogen, sechs Minuten auseinander. Beim zweiten Mal war sie genau elf Pfund leichter: das Gewicht des Astrolabs und seines Filztabletts. Die Zeiten auf dem Streifen werden durch einen separaten Puls gestempelt, der durch das Sprachrohr geschickt wird, nicht von der Wanduhr abgenommen." CR>)
  (<VERB? TAKE> <TELL "Der Streifen bleibt am Drucker, bis die Schreiberin ihn für das Protokoll abreißt." CR>)
  (<VERB? CLIMB-ON CLIMB-FOO> <TELL "Du trittst auf die Plattform. Die Nadel schwenkt zu deinem Gewicht, und du steigst wieder ab, bevor der Drucker dich verzeichnen kann." CR>)
  (<VERB? PUSH MOVE> <TELL "Die Plattform wiegt sich unter deiner Hand; die Nadel zuckt und kehrt zu null zurück." CR>)
  (<VERB? LISTEN> <M-HEAR-PULSE> <TELL "Das Sprachrohr neben dem Drucker zischt leise, und einmal pro Minute gibt es einen kleinen Klick: der Puls, der die Zeit stempelt." CR>)
  (<VERB? KNOCK> <TELL "Die Plattform gibt einen hohlen Ton. Der Drucker sitzt auf seiner eigenen Halterung und zittert nicht einmal." CR>)
  (<VERB? LOOK-UNDER>
   <TELL "Unter der Plattform legt sich eine Feder gegen ihren Anschlag. Es gibt nirgends einen Platz, elf Pfund Messing zu verstecken, ohne ihr Gewicht wieder auf die Waage zu legen." CR>)
  (<VERB? RUB> <TELL "Zwei helle Bögen verlaufen über die Plattform, wo schwere Kisten rauf- und runtergezogen wurden." CR>)>>

<ROUTINE MCLOCK-F ()
 <COND
  (<VERB? EXAMINE READ> <COND (<NOT ,CLOCK-SEEN> <SCORE-UPD 3>)> <SETG CLOCK-SEEN T> <TELL "Der Sekundenzeiger läuft noch um, aber der Minutenzeiger fehlt; jemand hat ihn zur Reparatur abgenommen. Nur der Stundenzeiger ist noch da und zeigt auf zwölf, sodass diese Uhr eine ganze Stunde lang zwölf zeigt, egal welche Minute. Niemand könnte die Zeit auf die Minute genau ablesen." CR>)
  (<VERB? LISTEN> <TELL "Sie tickt laut und gleichmäßig, als wäre nichts mit ihr verkehrt." CR>)
  (<VERB? SPIN TURN> <TELL "Es gibt kein Zifferblatt, das du vom Boden aus drehen kannst. Den Stundenzeiger zu stellen würde den Minutenzeiger noch immer fehlen lassen." CR>)
  (<VERB? WIND> <TELL "Sie ist fest aufgezogen. Das Problem ist nicht die Feder; es ist der fehlende Zeiger." CR>)
  (<VERB? TAKE MOVE RUB> <TELL "Sie hängt hoch an der Wand, über der Waage, außer bequemer Reichweite." CR>)>>

<ROUTINE MLEDGER-F ()
 <COND
  (<VERB? EXAMINE READ SEARCH> <COND (<NOT ,LEDGER-READ> <SCORE-UPD 3>)> <SETG LEDGER-READ T> <TELL "Die heutigen Einträge, in der ordentlichen Handschrift des Waagenschreibers. Er hat beide Zeitstempel vom Waagenstreifen abgeschrieben: um 11:57 wog die Kiste elf Pfund mehr; um 12:03 wog dieselbe Kiste elf Pfund weniger. Am Rand verbindet eine Klammer die zwei Zeilen, und Ives hat sie unterschrieben. Die Klammer verzeichnet zwei WÄGUNGEN der Kiste, nicht zwei Besuche im Käfig." CR>)
  (<VERB? RUB> <TELL "Ives' Unterschrift ist tief eingedrückt, mit etwas Kreidestaub in den Buchstaben." CR>)
  (<VERB? SMELL> <TELL "Feuchtes Papier und Tinte. Dieses hier ist zumindest trocken geblieben." CR>)
  (<VERB? TAKE> <TELL "Das Register ist Beweismittel und bleibt im Aktenraum, wo die Schreiberin dafür bürgen kann." CR>)
  (<VERB? LOOK-INSIDE OPEN> <PERFORM ,V?EXAMINE ,MLEDGER> <RTRUE>)
  (<VERB? CLOSE> <TELL "Du drückst den Einband auf halbem Weg herunter. Feuchte Luft perlt auf dem Tuch, also lässt du das Buch offen auf der heutigen Seite trocknen." CR>)>>

<ROUTINE MCAB-F ()
 <COND
  (<VERB? EXAMINE SEARCH LOOK-INSIDE> <COND (<NOT ,CAB-SEEN> <SCORE-UPD 3>)> <SETG CAB-SEEN T> <TELL "Jeder Käfigschlüssel hängt an seinem eigenen Messingschildchen. Ives' Schlüssel ist noch an die Wand gekettet, unter einer gedruckten Regel, dass ein Portier während einer Wägung bei der Waage bleiben muss. Das Schildchen des Taxators, Orrs, hängt jetzt wieder an seinem Haken, und es ist mit dem orangenduftenden Öl beschmiert, das für frische Scharnierbolzen verwendet wird." CR>)
  (<VERB? OPEN> <TELL "Er ist nicht verschlossen. Die Schlüssel darin klimpern an ihren Haken, wenn die Tür aufschwingt." CR>)
  (<VERB? CLOSE> <TELL "Du drückst die Tür zu. Sie schwingt wieder einen Zentimeter auf; der Riegel ist längst glatt geworden." CR>)
  (<VERB? SMELL> <TELL "Orangen, am schärfsten nahe einem der Haken." CR>)
  (<VERB? RUB> <TELL "Deine Fingerspitzen fühlen sich leicht ölig an." CR>)
  (<VERB? TAKE MOVE> <TELL "Er ist an die Wand geschraubt." CR>)>>

<ROUTINE MKEYS-F ()
 <COND
  (<VERB? EXAMINE SEARCH READ> <COND (<NOT ,CAB-SEEN> <SCORE-UPD 3>)> <SETG CAB-SEEN T> <TELL "Jeder Käfigschlüssel hängt an seinem eigenen Messingschildchen im Schrank. Ives' Schlüssel ist an die Wand gekettet, unter einer gedruckten Regel, dass ein Portier während einer Wägung bei der Waage bleiben muss. Orrs Schildchen hängt wieder an seinem Haken, beschmiert mit dem orangenduftenden Öl für frische Scharnierbolzen." CR>)
  (<VERB? SMELL> <TELL "Orangen, am stärksten an Orrs Schildchen." CR>)
  (<VERB? RUB> <TELL "Deine Fingerspitzen fühlen sich von Orrs Schildchen leicht ölig an. Die anderen sind trocken." CR>)
  (<VERB? TAKE MOVE PULL> <TELL "Die Schlüssel bleiben an ihren Haken. Orrs Schildchen ist jetzt Beweismittel, und das Öl daran auch." CR>)>>

<ROUTINE MPOCKETS-F ()
 <COND
  (<VERB? EXAMINE READ> <TELL "Ein Stummel weißer Versandkreide, auf einer Seite flach abgenutzt, eine Straßenbahnfahrkarte für den letzten Wagen nach Hause gestempelt, und ein Zuckerbonbon noch in seinem Papier. Nichts in Ives' Taschen würde ein Schloss öffnen." CR>)
  (<VERB? EAT> <TELL "»Lass einem Mann sein Bonbon,« sagt Ives. Du legst es zurück in den Mantel." CR>)
  (<VERB? TAKE> <TELL "»Das gehört mir,« sagt Ives. Du legst seine Sachen zurück in den Mantel." CR>)
  (<VERB? SMELL> <TELL "Kreide und Pfefferminz. Keine Orangen." CR>)>>

<ROUTINE MRADIATOR-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein eiserner Heizkörper unter den leeren Haken, zischend und dampfend. Ives' Mantel tropft darauf, und die Tropfen zischen auf." CR>)
  (<VERB? RUB TAKE> <TELL "Er ist zu heiß, um ihn lange zu berühren." CR>)
  (<VERB? LISTEN> <TELL "Er tickt und zischt wie eine ungeduldige Schreiberin." CR>)>>

<ROUTINE MPAPERS-F ()
 <COND
  (<AND <VERB? READ EXAMINE> ,CASE-READY>
   <TELL "Venn hat die sechs Minuten unterstrichen. Unter WER ist gerade Platz für einen Namen." CR>
   <COND (,M-PULSE-PROVED <TELL "Am Rand: Drucker am Zeitsignal geprüft. Wanduhr nicht berücksichtigt." CR>)> <RTRUE>)
  (<VERB? EXAMINE READ> <TELL "Venns Unterlagen liegen ordentlich am Ende des Tisches: ein leeres Ergebnisformular mit WO, WANN und WER leer gelassen, und ihre Notizen zu allem, was heute Nacht gesagt wurde, in einer zu kleinen Schrift, um sie von unten zu lesen." CR>)
  (<VERB? TAKE> <TELL "Venn legt ihren Stift darauf. »Meins,« sagt sie." CR>)>>

<GLOBAL M-PULSE-PENDING <>>
<GLOBAL M-PULSE-PROVED <>>

;"Observe the independent clock in operation, not just its printed claim.
   Offstage a click is lost. Listening again always starts a fresh test."
<ROUTINE M-HEAR-PULSE ()
 <COND (<OR ,M-PULSE-PENDING ,M-PULSE-PROVED> <RFALSE>)>
 <SETG M-PULSE-PENDING T>
 <ENABLE <QUEUE I-M-PULSE 2>>>

<ROUTINE I-M-PULSE ()
 <DISABLE <INT I-M-PULSE>>
 <SETG M-PULSE-PENDING <>>
 <COND (<OR ,M-PULSE-PROVED <NOT <==? ,HERE ,SCALEHOUSE>>> <RFALSE>)>
 <SETG M-PULSE-PROVED T>
 <SCORE-UPD 5>
 <TELL CR "Klick. Ein Rädchen im Drucker springt einen Zahn weiter. Die Wanduhr zeigt noch immer zwölf. Jetzt weißt du, welcher Uhr der Schreiber trauen konnte." CR>
 <RTRUE>>

<ROUTINE MTUBE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein Messing-Sprachrohr verläuft neben dem Drucker der Waage. Einmal pro Minute klickt es, und der Drucker stempelt die Zeit von diesem Klick, nicht von der Wanduhr." CR>)
  (<VERB? LISTEN> <M-HEAR-PULSE> <TELL "Es zischt leise, und einmal pro Minute gibt es einen kleinen Klick: der Puls, der die Zeit stempelt." CR>)
  (<VERB? TELL> <TELL "Niemand antwortet. Das Rohr trägt nur die Zeit." CR>)>>

<ROUTINE MFELT-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Zwei grüne Filzecken, die in Eile vom Tablett des Astrolabs abgerissen wurden, als es herausgehoben wurde." CR>)
  (<VERB? TAKE> <TELL "Sie sind Beweismittel. Du lässt sie in der Kiste." CR>)
  (<VERB? SMELL> <TELL "Kiefernspäne und Orangen." CR>)>>

<ROUTINE MOIL-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein Halbkreis Öl auf der Scharnierseite der Kiste, wo ein frisch geölter Scharnierbolzen hindurchgeschwungen wurde. Es riecht nach Orangen." CR>)
  (<VERB? RUB> <TELL "Es ist noch klebrig. Wer auch immer dieses Scharnier geölt hat, hat es heute Nacht getan." CR>)
  (<VERB? SMELL> <TELL "Orangen, scharf und frisch." CR>)>>

<ROUTINE MWIRE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Wände aus schwerem Drahtgeflecht, vom Boden bis zur Decke verschraubt. Niemand könnte von außen eine Kiste hier drin erreichen; man kommt durch das Gitter aus dem Aktenraum herein oder gar nicht." CR>)
  (<VERB? CLIMB-ON CLIMB-FOO CLIMB-UP> <TELL "Das Geflecht ist zu fein für einen Zehengriff." CR>)
  (<VERB? RUB PUSH> <TELL "Es klingt leise und hält." CR>)>>

<ROUTINE MSLEEVE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Eine lange Lederdokumentenmappe, wie sie ein Taxator für seine Bewertungen trägt. Sie ist praller als Bewertungen sie machen würden, und Orr hält sie unter dem Arm eingeklemmt." CR>)
  (<VERB? TAKE OPEN SEARCH LOOK-INSIDE> <TELL "Orr wendet die Schulter. »Papiere des Syndikats,« sagt er. »Solange du kein Ergebnis hast, bleiben sie bei mir.«" CR>)
  (<VERB? LISTEN> <TELL "Etwas darin gibt ein leises Klirren, wenn er den Griff wechselt. Was immer es ist, es ist kein Papier." CR>)
  (<VERB? RUB> <TELL "Orr legt seinen Daumen auf die runde Wölbung beim Verschluss. »Ich nehme an, du hast etwas gegen eine gut gemachte Mappe?«" CR>)
  (<VERB? SMELL> <TELL "Leder und Orangen." CR>)>>

<ROUTINE MSEAL-F ()
 <COND
  (<VERB? EXAMINE> <COND (<NOT ,SEAL-SEEN> <SCORE-UPD 3>)> <SETG SEAL-SEEN T> <TELL "Ein Wachssiegel auf einem unterschriebenen Papierschildchen. Aber es ist das PRÜFSIEGEL, das durch das innere Scharnier der Kiste befestigt ist, nicht das Versandsiegel. Ives' Kreide-Versandmarkierung ist auf dem Deckel, an einer ganz anderen Stelle. Der Deckel könnte also von der Scharnierseite angehoben werden, ohne Ives' Kreide zu stören, aber nicht ohne den Schlüssel eines Taxators." CR>)
  (<VERB? RUB> <TELL "Das Wachs ist sauber durchgebrochen, so wie Wachs bricht, wenn ein Scharnier geschwungen wird, nicht wenn es geschnitten wird." CR>)
  (<VERB? SMELL> <TELL "Siegelwachs und ein schwacher Geruch nach Orangen." CR>)
  (<VERB? TAKE> <TELL "Es ist Beweismittel. Du lässt es hängen, wo es gefunden wurde." CR>)>>

<ROUTINE M-REVEAL-TRAY ()
 <SETG CRATE-INSPECTED T>
 <SETG CRATE-CLOSED <>>
 <FCLEAR ,MFELT ,INVISIBLE>
 <FCLEAR ,MOIL ,INVISIBLE>>

<ROUTINE MCRATE-F ()
 <COND
  (<VERB? EXAMINE>
   <COND (,CRATE-CLOSED
    <TELL "Der Deckel ist unten. Die Kreidemarkierung auf dem Deckel ist intakt.">
    <COND (<NOT <FSET? ,MOIL ,INVISIBLE>> <TELL " Das Öl ist auf der Scharnierseite, weg von der Versandmarkierung.">)>
    <CRLF>)
    (T
     <M-REVEAL-TRAY>
     <TELL "Die Kiste ist leer bis auf zwei Filzecken vom Tablett des Astrolabs. Auf der Scharnierseite, neu freigelegt, ist ein Halbkreis Öl. Ives' Kreidemarkierung auf der Außenseite des Deckels ist ungebrochen; niemand musste ihn berühren." CR>)>)
  (<VERB? OPEN LOOK-INSIDE SEARCH>
   <M-REVEAL-TRAY>
   <TELL "Du hebst den Deckel an. Darin sind nur die zwei Filzecken, ein Halbkreis Öl am Scharnier und ein Geruch nach Orangen." CR>)
  (<VERB? CLOSE>
   <COND (,CRATE-CLOSED <TELL "Der Deckel ist bereits unten." CR>)
         (T <SETG CRATE-CLOSED T> <FSET ,MFELT ,INVISIBLE>
            <TELL "Du lässt den Deckel vorsichtig herunter. Ives' Kreidemarkierung bleibt ungebrochen." CR>)>)
  (<VERB? TAKE> <TELL "Sie ist Beweismittel und schwerer als sie aussieht, selbst leer. Sie bleibt im Käfig." CR>)
  (<VERB? SMELL> <TELL "Kiefernspäne und, unverkennbar, Orangen." CR>)
  (<VERB? PUSH MOVE LISTEN>
   <COND (,CRATE-INSPECTED <TELL "Eine lose Filzecke schabt mit einem trockenen Flüstern über die Bretter." CR>)
         (T <TELL "Ein trockenes Flüstern unter dem Deckel. Was auch immer sich da drin verschoben hat, war viel leichter als Messing." CR>)>)
  (<VERB? KNOCK>
   <COND (,CRATE-CLOSED <TELL "Du tippst einen Knöchel gegen den Deckel. Der Klang ist zu hohl für elf Pfund Messing." CR>)
         (T <TELL "Du tippst einen Knöchel gegen den angehobenen Deckel. Die Bretter klingen zu hohl für elf Pfund Messing." CR>)>)
  (<VERB? RUB> <TELL "Du bürstest Staub vom Rand mit deinem Ärmel, darauf bedacht, die Versandkreide nicht zu berühren." CR>)
  (<VERB? KICK ATTACK> <TELL "Sie ist Beweismittel, und es gibt Zeugen." CR>)>>

<ROUTINE MREG-F ()
 <COND
  (<VERB? EXAMINE READ OPEN LOOK-INSIDE SEARCH> <COND (<NOT ,REG-READ> <SCORE-UPD 5>)> <SETG REG-READ T> <TELL "Die Unterschriften der Nacht. Um 11:55 trägt Orr sich aus der Registratur aus; um 12:06 trägt er sich wieder ein. Neben diesen Zeilen hat der Posten Ives als die ganze Zeit im Waagenraum anwesend abgezeichnet. Und der Käfigschlüssel des Taxators ist für denselben Zeitraum als DRAUSSEN vermerkt. Es war kein Schlüssel, den der Portier sich hätte borgen können." CR>)
  (<VERB? RUB> <TELL "Die Tinte ist verschwommen, wo nasse Ärmel darüber gezogen wurden, aber die Zeiten lassen sich noch lesen." CR>)
  (<VERB? CLOSE> <TELL "Du hältst die Einbände einen Moment zusammen. Die feuchten Seiten beginnen zu kleben, also lässt du die Unterschriften offen an der Luft." CR>)
  (<VERB? TAKE> <TELL "Das Register ist an seinen Tisch gekettet, wie es bei öffentlichen Registern üblich ist." CR>)>>

<ROUTINE V-CHOOSE-FINDING ()
 <COND (<EQUAL? ,PRSO ,MIVES-TAB ,MORR-TAB> <PERFORM ,V?SPIN ,PRSO> <RTRUE>)
       (T <TELL "Venn nimmt nur eine der beiden Karten an der Beweistafel als Entscheidung entgegen." CR>)>>

<ROUTINE MPANEL-F ()
 <COND
  (<VERB? EXAMINE READ> <TELL "Die Beweistafel hängt an einem Scharnier. Sie hat drei Spalten: WO, WANN und WER. Wenn alle drei ausgefüllt werden können, legt das Drehen eine Rekonstruktion des Diebstahls für den ganzen Raum offen, bevor jemand ein Ergebnis unterschreibt." CR>)
  (<VERB? TURN SPIN> <COND (,CASE-READY <TELL "Die Ives-Karte und die Orr-Karte hängen schon daran. Die Entscheidung liegt noch bei dir." CR>)
     (<OR <NOT ,SCALE-SEEN> <NOT ,LEDGER-READ>> <TELL "WANN ist leer. Die Kiste hat Gewicht verloren, aber du hast keinen Zeitraum vorzuweisen." CR>)
     (<OR <NOT ,SEAL-SEEN> <NOT ,CAB-SEEN>> <TELL "WO ist unvollständig. Etwas hat die Kiste geöffnet, ohne die Kreidemarkierung zu verwischen." CR>)
     (<NOT ,REG-READ> <TELL "WER ist leer. Die Anhörung braucht einen Namen und eine Uhrzeit." CR>)
     (T <SETG CASE-READY T> <SCORE-UPD 5> <FCLEAR ,MIVES-TAB ,INVISIBLE> <FCLEAR ,MORR-TAB ,INVISIBLE>
      <TELL "Du legst die drei Spalten zusammen. WANN: Die Kiste wurde zwischen 11:57 und 12:03 elf Pfund leichter. WO: Sie wurde durch das Prüfscharnier geöffnet, das eine Versandmarkierung nicht stören muss. WER: Dieser Riegel brauchte den Schlüssel des Taxators, und der Schlüssel war den gesamten Zeitraum draußen. Venn schiebt zwei Papierkarten herunter, eine Ives-Karte und eine Orr-Karte, jede mit einer Markierung für deinen Daumen. Drehe die Karte, von der du glaubst, dass die Beweise sie stützen." CR>)>)
  (<VERB? RUB> <TELL "Das Scharnier ist steif, und die Platte ist warm von der Lampe darüber." CR>)
  (<VERB? TAKE> <TELL "Venn stützt die Platte ab. »Das Protokoll bleibt hier. Wenn du genug hast, um ein Ergebnis vorzulegen, drehe es, damit wir alle es sehen können.«" CR>)
  (<VERB? KNOCK> <TELL "Drei leichte Klopfzeichen, eines für jede Spalte. Venn legt ihren Stift ab, nimmt ihn dann aber wieder auf, als du nichts sagst." CR>)
  (<VERB? PUSH MOVE> <TELL "Es lässt sich nicht schieben. Es ist zum Drehen gemacht, wenn du bereit bist." CR>)>>

<GLOBAL M-OBJECTION <>>

<ROUTINE I-M-OBJECTION ()
 <DISABLE <INT I-M-OBJECTION>>
 <COND (<OR ,CASE-DONE <NOT ,CASE-READY>> <RFALSE>)>
 <SETG M-OBJECTION T>
 <COND (<==? ,HERE ,CHAMBER>
        <TELL CR "Venn zieht das Kohlepapier unter dem Bescheid hervor. »Die Wache hat Ives an der Waage gesehen. Belasten Sie ihn, müssen Sie auch die Wache vorladen.«" CR>)
       (<==? ,HERE ,REGISTRY>
        <TELL CR "Orr reibt mit dem Handballen über seinen Namen. Die Tinte ist trocken." CR>)
       (T <RFALSE>)>>

<ROUTINE MIVES-TAB-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Diese Karte zu drehen würde verzeichnen, dass Ives das Astrolab entfernt hat. Venn wartet darauf, dass du sie drehst, wenn das dein Ergebnis ist. Die Markierung würde den Verlust Ives anlasten und ihn dafür verantwortlich machen." CR>)
  (<AND <VERB? TURN SPIN> ,M-OBJECTION>
   <TELL "Der Bescheid ist noch nicht unterschrieben. Ives war alle sechs Minuten an der Waage. Dafür bürgt die Wache mit ihrem Namen." CR>)
  (<VERB? TURN SPIN> <ENABLE <QUEUE I-M-OBJECTION 2>> <TELL "»Mit wessen Schlüssel?«, fragt Venn. Du lässt die Karte los. Es ist so still, dass du Ives in der Garderobe aufatmen hörst. Venn lässt beide Karten offen. Der Bescheid bleibt ohne Unterschrift." CR>)>>

<ROUTINE MORR-TAB-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Diese Karte zu drehen würde verzeichnen, dass Orr das Astrolab entfernt hat. Venn wartet darauf, dass du sie drehst, wenn das dein Ergebnis ist. Die Markierung würde den Verlust Orr anlasten und ihn dafür verantwortlich machen." CR>)
  (<VERB? TURN SPIN> <COND (,CASE-READY <SETG CASE-DONE T> <SCORE-UPD 5>
    <COND (,M-PULSE-PROVED <TELL "»Die Uhr ging falsch«, setzt Orr an. Venn tippt auf deine Notiz zum Drucker. »Ja. Wir haben es geprüft.«" CR>)>
    <TELL "Dass Orr sich aus der Registratur ausgetragen hatte, bewies für sich allein nichts. Der Schlüssel, die ungebrochene Versandmarkierung und die fehlenden elf Pfund beweisen genug. Ohne ein Wort zieht Orr das lange Messinginstrument aus seiner Dokumentenmappe und legt es auf den Tisch, so ordentlich, als würde er es in eine Spalte eintragen. Ives nimmt endlich seinen Mantel von der Wand. Er dankt dir erst, als ihr beide unter demselben Regen draußen seid." CR CR>
    <TELL "ENDE: DAS GEWICHT DES REGISTERS" CR> <FINISH>)
    (T <TELL "Es ist noch kein Ergebnis verfügbar." CR>)>)>>

<ROUTINE MFOOT-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Dutzende nasser Fußspuren kreuzen sich auf den Fliesen: schwere Stiefel, ordentliche Schuhe, ein Satz bloßer Füße, der sich als der eines Hundes herausstellt. Die meisten führen nördlich, in die Anhörung." CR>)
  (<VERB? FOLLOW>
   <TELL "Der Hund ging in die Anhörungskammer. Jemand mit sehr schmalen Schuhen ist zur Tür zurückgegangen. Seitdem hereingezogener Regen hat die Ränder aufgeweicht; du könntest nicht beschwören, welche Abdrücke zuerst da waren." CR>)
  (<VERB? RUB> <TELL "Dein Schuh verwischt den nächsten Abdruck. Du trittst zurück. Ein Ermittler sollte keine zusätzlichen Beweise hinterlassen." CR>)>>

<ROUTINE MTABLE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein langer Eichentisch, ringsum mit leeren Stühlen. Das Beweispanel steht in der Mitte, und Venns Unterlagen liegen ordentlich an einem Ende." CR>)
  (<VERB? KNOCK> <TELL "Venn blickt auf. »Ordnung,« sagt sie mild und kehrt zum Schreiben zurück." CR>)
  (<VERB? CLIMB-ON CLIMB-FOO> <TELL "Du ziehst einen Stuhl heraus und sitzt einen Moment. Es ist das erste Mal heute Nacht, dass du dich gesetzt hast." CR>)>>

<ROUTINE MPEGS-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ives' Mantel hängt am mittleren Haken. Regen hat das Holz darunter dunkel gefärbt; alle anderen Haken sind trocken. Darunter zischt und dampft der Heizkörper." CR>)
  (<VERB? RUB> <TELL "Kaltes Messing, von Jahren von Mänteln poliert." CR>)
  (<VERB? TAKE> <TELL "Sie sind in die Wandverkleidung geschraubt." CR>)
  (<VERB? KNOCK> <TELL "Die Haken antworten in dünnen, hellen Tönen. Ives' Mantel dämpft den mittleren." CR>)>>

<ROUTINE MDUST-F ()
 <COND
  (<VERB? EXAMINE LOOK-ON> <TELL "Grauer Staub überall, außer in sauberen Quadraten, wo Kisten standen, bis sie bewegt wurden. Ein Quadrat, das nächste an der Waage, hat noch scharfe Kanten." CR>)
  (<VERB? RUB> <TELL "Es kommt an deiner Fingerspitze ab, fein und grau. Darunter sind die Bretter von Kistenkanten geritzt." CR>)>>

<ROUTINE MSHELVES-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Regal um Regal alter Protokollbücher, Jahre von Auktionen in verblichenen Leineneinbänden. Nur das heutige Buch zählt, und es liegt abseits von ihnen, unter dem einzigen trockenen Quadrat der Decke." CR>)
  (<VERB? SMELL> <TELL "Schimmel und alter Leim." CR>)
  (<VERB? TAKE> <TELL "Keines davon erfasst die heutige Nacht. Das Mitternachtsregister tut es." CR>)>>

<ROUTINE MCEILING-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Die Decke tropft an einem Dutzend Stellen. Es gibt ein einziges trockenes Putzquadrat, und das Mitternachtsregister wurde genau darunter gelegt." CR>)
  (<VERB? LISTEN> <TELL "Tropf. Tropf. Tropf, in einen Eimer irgendwo hinter den Regalen." CR>)>>

<ROUTINE MGRILLE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein zusammenklappbares eisernes Gitter, das den Transitkäfig abschließt. Es steht jetzt offen, und der Käfig dahinter ist dunkel." CR>)
  (<VERB? CLOSE> <TELL "Du lässt es offen. Der Käfig ist Teil der Beweise." CR>)
  (<VERB? OPEN> <TELL "Es ist bereits offen, zurück an die Wand gefaltet." CR>)
  (<VERB? RUB> <TELL "Seine Scharniere sind frisch geölt, und das Öl riecht nach Orangen." CR>)>>

;"Optional district mechanisms and choices."
; Optional routes. Their discoveries deepen the finding; none replace the original evidence.
<VOC-EXACT-FIRST "unfold" "open">
<VOC-EXACT-FIRST "lift" "open">




;"Reader choices."
<ROUTINE SUGGEST-ACTIONS ()
 <COND
  (<EQUAL? ,HERE ,VESTIBULE>
   <CHOICE "vestibule.1" "Lies, warum die Anhörung einberufen wurde" "lies aushang" ,CHOICE-INVESTIGATE 99>
   <CHOICE "vestibule.urn" "Schau in den Kaffeekessel" "untersuche kaffeekessel" ,CHOICE-INVESTIGATE 98>
   <CHOICE "vestibule.2" "Betritt die Anhörung" "nord" ,CHOICE-INVESTIGATE 98>
   <CHOICE "vestibule.3" "Finde den Porter" "ost" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,CHAMBER>
   <CHOICE "chamber.1" "Höre der Schreiberin zu" "untersuche schreiberin venn" ,CHOICE-INVESTIGATE 99>
   <CHOICE "chamber.2" "Untersuche das Beweispanel" "untersuche panel" ,CHOICE-INVESTIGATE 98>
   <COND (<NOT ,CASE-READY> <CHOICE "chamber.3" "Versuche, den Verlust zu rekonstruieren" "drehe panel" ,CHOICE-INVESTIGATE 97>)>
   <COND (,CASE-READY <CHOICE "chamber.4" "Erwäge den Befund gegen Ives" "untersuche ives karte" ,CHOICE-INVESTIGATE 96>)>
   <COND (,CASE-READY <CHOICE "chamber.5" "Erwäge den Befund gegen Orr" "untersuche orr karte" ,CHOICE-INVESTIGATE 95>)>
   <COND (,CASE-READY <CHOICE "chamber.6" "Verzeichne einen Befund gegen Ives" "drehe ives karte" ,CHOICE-INVESTIGATE 94>)>
   <COND (,CASE-READY <CHOICE "chamber.7" "Verzeichne einen Befund gegen Orr" "drehe orr karte" ,CHOICE-INVESTIGATE 93>)>
   <CHOICE "chamber.8" "Geh zur Waage" "west" ,CHOICE-INVESTIGATE 92>
   <CHOICE "chamber.9" "Prüfe die Aufzeichnungen" "ost" ,CHOICE-INVESTIGATE 91>
   <CHOICE "chamber.10" "Geh zur Registratur" "nord" ,CHOICE-INVESTIGATE 90>
   <CHOICE "chamber.11" "Kehre zur Vorhalle zurück" "süd" ,CHOICE-INVESTIGATE 89>)
  (<EQUAL? ,HERE ,CLOAKROOM>
   <CHOICE "cloakroom.1" "Höre, wie Ives sich erklärt hat" "untersuche porter ives" ,CHOICE-INVESTIGATE 99>
   <CHOICE "cloakroom.coat" "Durchsuche Ives' nassen Mantel" "durchsuche mantel" ,CHOICE-INVESTIGATE 98>
   <CHOICE "cloakroom.2" "Geh zurück zur Vorhalle" "west" ,CHOICE-INVESTIGATE 98>)
  (<EQUAL? ,HERE ,SCALEHOUSE>
   <CHOICE "scalehouse.1" "Untersuche die Waage" "untersuche waage" ,CHOICE-INVESTIGATE 99>
   <CHOICE "scalehouse.2" "Prüfe die Wanduhr" "untersuche wanduhr" ,CHOICE-INVESTIGATE 98>
   <COND (<NOT ,M-PULSE-PROVED>
          <CHOICE "scalehouse.pulse" "Am Sprachrohr lauschen" "höre Sprachrohr" ,CHOICE-INVESTIGATE 97>)>
   <CHOICE "scalehouse.3" "Kehre zur Anhörung zurück" "ost" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,RECORDS>
   <CHOICE "records.1" "Lies das Mitternachtsregister" "lies mitternachtsregister" ,CHOICE-INVESTIGATE 99>
   <CHOICE "records.2" "Prüfe, welcher Schlüssel genommen wurde" "untersuche schlüsselschrank" ,CHOICE-INVESTIGATE 98>
   <CHOICE "records.3" "Sieh dir die Kiste an" "nord" ,CHOICE-INVESTIGATE 97>
   <CHOICE "records.4" "Kehre zur Anhörung zurück" "west" ,CHOICE-INVESTIGATE 96>)
  (<EQUAL? ,HERE ,CAGE>
   <CHOICE "cage.1" "Untersuche das Siegel" "untersuche syndikatsiegel" ,CHOICE-INVESTIGATE 99>
   <CHOICE "cage.2" "Untersuche die Kiste" "untersuche transitkiste" ,CHOICE-INVESTIGATE 98>
   <CHOICE "cage.lid" "Hebe den Kistendeckel" "öffne transitkiste" ,CHOICE-INVESTIGATE 97>
   <CHOICE "cage.3" "Kehre zu den Akten zurück" "süd" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,REGISTRY>
   <CHOICE "registry.1" "Prüfe das Schichtregister" "lies schichtregister" ,CHOICE-INVESTIGATE 99>
   <CHOICE "registry.2" "Höre dem Taxator zu" "untersuche taxator orr" ,CHOICE-INVESTIGATE 98>
   <CHOICE "registry.smell" "Tritt nah genug, um Orrs Geruch aufzufangen" "rieche taxator orr" ,CHOICE-INVESTIGATE 97>
   <CHOICE "registry.3" "Kehre zur Anhörung zurück" "süd" ,CHOICE-INVESTIGATE 97>)
 >>

<ROUTINE M-RECORDS-NAME-F ()
 <COND (<VERB? EXAMINE> <RECORDS-F ,M-LOOK>)>>

<ROUTINE M-ASTROLABE-F ()
 <COND (<VERB? EXAMINE TAKE FIND>
        <TELL "Das Messing-Astrolab ist verschwunden. Hier steht nur die Transitkiste, in der es verpackt war." CR>)>>

<ROUTINE M-PANEL-LOCATION-F ()
 <COND (<VERB? EXAMINE TURN SPIN FIND>
        <TELL "Die Beweistafel hängt in der Anhörungskammer. Durch den Aktenraum im Süden kommst du zurück dorthin." CR>)>>

<SYNTAX SHOW OBJECT TO OBJECT (FIND ACTORBIT) = V-LEDGER-SHOW>
<SYNTAX SHOW OBJECT (FIND ACTORBIT) (IN-ROOM) OBJECT = V-LEDGER-SHOW-TO>
<ROUTINE V-LEDGER-SHOW-TO () <PERFORM ,V?LEDGER-SHOW ,PRSI ,PRSO> <RTRUE>>

<ROUTINE V-LEDGER-SHOW ()
 <COND (<NOT <FSET? ,PRSI ,ACTORBIT>>
        <TELL "Wem willst du das zeigen?" CR>)
       (<NOT <ACCESSIBLE? ,PRSO>>
        <TELL "Dieser Beleg ist außer Reichweite." CR>)
       (<AND <EQUAL? ,PRSI ,MIVES> <EQUAL? ,PRSO ,MCOAT ,MPOCKETS>>
        <TELL "»Die Kreide war für die Versandmarkierung«, sagt Ives. »Schau dir den Deckel an, wenn du mir nicht glaubst.«" CR>)
       (<AND <EQUAL? ,PRSI ,MVENN> <EQUAL? ,PRSO ,MPAPERS ,MPANEL>>
        <TELL "Venn fährt mit dem Finger über die Überschriften. »Ort, Zeit und Name. Für jeden Punkt brauchen wir einen Beleg.«" CR>)
       (<AND <EQUAL? ,PRSI ,MORR> <EQUAL? ,PRSO ,MREG>>
        <TELL "Orr legt einen Finger neben seine Unterschriften. »Da steht nur, wann ich ging und wann ich zurückkam.«" CR>)
       (T
        <TELL "Auf den Beleg, den du zeigst, bekommst du keine Antwort." CR>)>>
