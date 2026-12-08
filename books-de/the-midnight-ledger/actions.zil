<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punkte: " N ,SCORE " von " N ,SCORE-MAX " Punkten, in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 16> 1>> "." CR>
    ,SCORE>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T> <SETG HERE ,VESTIBULE> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "Lot 9 ist aus einer versiegelten Kiste verschwunden. Das Auktionshaus macht Porter Ives dafür verantwortlich. Du wurdest herbeigerufen, um herauszufinden, wer es genommen hat, wann und wie." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<SYNTAX HINT = V-BOOK-HINT>
<SYNTAX TURN OBJECT = V-SPIN>
; The classic rules only know ATTACK WITH a weapon; a hearing has none, so
; a bare "attack ives" reaches the actor's own reply.
<SYNTAX ATTACK OBJECT (FIND ACTORBIT) (ON-GROUND IN-ROOM) = V-ATTACK>
; SIT is a synonym of CLIMB, which wants an object; sitting down alone is
; answered by the room.
<SYNTAX CLIMB = V-LEDGER-SIT>

<ROUTINE V-LEDGER-SIT ()
 <COND (<EQUAL? ,HERE ,CHAMBER> <PERFORM ,V?CLIMB-ON ,MTABLE> <RTRUE>)
       (T <TELL "Es gibt hier nichts zum Sitzen oder Klettern, und die Anhörung wartet." CR>)>>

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
 <COND (<LDG-ANNEX-HINT> <RTRUE>)>
 <COND (<OR <NOT ,SCALE-SEEN> <NOT ,LEDGER-READ>>
        <SHOW-HINT 1
           "Die Kiste hat zu einem bestimmten Zeitpunkt Gewicht verloren."
           "Waagenraum und Aktenraum haben jeweils eine Art Uhr."
           "Vergleiche den Waagenstreifen im Waagenraum mit dem Mitternachtsregister im Aktenraum."
           "UNTERSUCHE WAAGE im Waagenraum; LIES REGISTER im Aktenraum.">)
       (<OR <NOT ,SEAL-SEEN> <NOT ,CAB-SEEN>>
        <SHOW-HINT 2
           "Etwas hat die Kiste geöffnet, ohne eine Spur zu hinterlassen."
           "Der Transitkäfig und seine Aufzeichnungen erklären wie."
           "Untersuche das Siegel und den Schlüsselschrank, um zu erfahren, wie die Kiste ungestört verändert werden konnte."
           "UNTERSUCHE SIEGEL und UNTERSUCHE SCHRANK im Transitkäfig.">)
       (<NOT ,REG-READ>
        <SHOW-HINT 3
           "Die Anhörung braucht einen Namen und eine Uhrzeit."
           "Die öffentliche Registratur verzeichnet, wer sich ein- und ausgetragen hat."
           "Lies das Schichtregister, um zu sehen, wer während des Verlustzeitraums gegangen ist."
           "LIES REGISTER in der Registratur.">)
       (<NOT ,CASE-READY>
        <SHOW-HINT 4
           "Das Beweispanel hat drei Spalten."
           "Jede Spalte muss ausgefüllt sein, bevor du ein Ergebnis vorlegen kannst."
           "Drehe das Beweispanel, wenn WO, WANN und WER alle feststehen."
           "DREHE PANEL in der Anhörungskammer.">)
       (T
        <SHOW-HINT 5
           "Das Ergebnis liegt bei dir."
           "Zwei Karten hängen am Panel."
           "Wähle die Karte, deren Namen die Beweise stützen."
           "DREHE IVES-KARTE oder DREHE ORR-KARTE.">)>>

<ROUTINE VESTIBULE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Nasse Fußspuren überqueren die Auktionsvorhalle vorbei an einem Aushang und einem Kaffeekessel. Stimmen murmeln in der Anhörungskammer nördlich. Ives ist in der Garderobe östlich." " Die Fährenpassage am öffentlichen Kai liegt westlich." CR>)>>

<ROUTINE CHAMBER-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "In der Anhörungskammer wartet Schreiberin Venn neben dem Beweispanel.">
 <COND (,CASE-READY <TELL " Karten bieten Urteile für Ives und Orr.">)>
 <TELL " Der Waagenraum liegt westlich und der Aktenraum östlich. Die Registratur liegt nördlich, die Auktionsvorhalle südlich." CR>)>>

<ROUTINE CLOAKROOM-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der Heizkörper zischt hinter nassen Mänteln. Porter Ives greift nach Taschen, die nicht mehr da sind. Die Auktionsvorhalle liegt westlich." " Ein Gang östlich führt zum Trockenraum." CR>)>>

<ROUTINE SCALEHOUSE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Eine Uhr tickt über der Waage des Waagenraums und ihrem Papierstreifen. Die Anhörungskammer liegt östlich." " Der Pulsleiter führt westlich zur Reglerwerkstatt." CR>)>>

<ROUTINE RECORDS-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der Aktenraum tropft um ein offenes Mitternachtsregister herum. Ein Schlüsselschrank hängt neben dem offenen Gitter nördlich zum Transitkäfig. Die Anhörungskammer liegt westlich." " Die Akteneingangshalle liegt östlich." CR>)>>

<ROUTINE CAGE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der Transitkäfig wirft Schatten auf ein Syndikatsiegel und eine Kiste, die">
       <COND (,CRATE-CLOSED <TELL " mit geschlossenem Deckel dasteht.">)
             (T <TELL " ihren Deckel schräg angelehnt hat.">)>
       <TELL " Der beleuchtete Aktenraum liegt südlich." " Die Probierbank in der Packwerkstatt liegt nördlich." CR>)>>

<ROUTINE REGISTRY-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der Regen hat das Schichtregister der öffentlichen Registratur aufgeweicht. Orr öffnet und schließt fortwährend eine Manschette, seine Dokumentenmappe unter dem Arm. Die Kammer liegt südlich." " Das Zählfoyer liegt nördlich und der Versandkorridor östlich." CR>)>>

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
  (<VERB? MOVE> <TELL "Ives fängt den Mantel am Kragen auf, bevor er herunterrutscht. „Das ist der einzige trockene Haken,” sagt er, obwohl der Mantel völlig nass ist." CR>)
  (<VERB? SMELL> <TELL "Nasse Wolle und Kreide. Keine Orangen." CR>)
  (<VERB? TAKE> <TELL "„Das gehört mir,” sagt Ives, bevor deine Hand dort ankommt." CR>)>>

<ROUTINE MIVES-F ()
 <COND
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,LDG-NELL-COPY>>
   <LDG-IVES-READ-COPY> <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,MCOAT ,MPOCKETS>>
   <TELL "„Ein Stück Kreide für eine ganze Schicht.” Ives hält Daumen und Zeigefinger einen Zentimeter auseinander. „Wenn ich die Kiste auseinandergenommen hätte, glaubst du nicht, ich hätte mehr als das in meinen Taschen gehabt?”" CR>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,MRADIATOR>>
   <TELL "„Er schlägt die ganze Nacht,” sagt Ives. „Die Uhr geht falsch, die Rohre klagen. Irgendwie wird nur der Portier je notiert.”" CR>)
  (<VERB? EXAMINE TELL> <COND (,CASE-READY <TELL "„Lasst sie sagen, wessen Hand am Riegel war,” sagt Ives. „Ich kann vieles ertragen, aber nicht noch einen Satz über meinen Charakter.”" CR>)
  (,CLOCK-SEEN <TELL "„Ich habe ihnen gesagt, es war zwölf nach der Uhr im Waagenraum,” sagt Ives. „Wenn diese Uhr zweimal zwölf zeigt, ist das der Fehler der Uhr, nicht meiner.”" CR>)
  (T <TELL "Ives verschränkt seine großen Arme. „Die Kreide in meiner Tasche ist für die Versandmarkierungen,” sagt er. „Ich kreide jede Kiste, wenn sie gepackt wird. Ich habe die ganze Nacht meinen Dienst an der Waage gemacht und nie einen Schlüssel berührt.” Er wartet, wütend und still, darauf, dass du versuchst, ihn zu überführen." CR>)>)
  (<VERB? SMELL> <TELL "Nasse Wolle und Kreidestaub." CR>)
  (<VERB? RUB> <TELL "Er zuckt zurück. „Frag mich, was du willst. Streichle mich nicht wie ein Pferd.”" CR>)
  (<VERB? ATTACK KICK> <TELL "Die Anhörung war ohne dich schon hart genug für ihn." CR>)>>

<ROUTINE MVENN-F ()
 <COND
  (<VERB? EXAMINE TELL> <COND (,CASE-READY <TELL "„Das Ergebnis kommt auf Papier unter deinem Namen, nicht meinem,” sagt Venn. „Drehe die Karte, die dazu passt.”" CR>)
  (,SEAL-SEEN <TELL "„Ein geliehenes Siegel kann einen von uns schuldig aussehen lassen,” sagt Venn. „Finde heraus, wer die Kiste tatsächlich hätte erreichen können, als sie Gewicht verlor.”" CR>)
  (T <TELL "Venn verschließt ihren Stift. „Die Papiere liegen alle für dich bereit,” sagt sie. „Drehe das Panel, wenn du zeigen kannst, wo, wann und wer, so eindeutig, dass ein Lügner dieselbe Geschichte damit nicht erzählen könnte.”" CR>)>)
  (<VERB? LISTEN> <TELL "Ihr Stift kratzt gleichmäßig. Sie schreibt alles auf, was jemand sagt, auch du." CR>)
  (<VERB? RUB> <TELL "Venn sieht deine Hand an, bis du sie zurückziehst." CR>)
  (<VERB? ATTACK KICK> <TELL "Die Schreiberin einer Anhörung zu schlagen würde dich zum nächsten Fall auf der Liste machen." CR>)>>

<ROUTINE MORR-F ()
 <COND
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,MREG>>
   <COND (,REG-READ
          <TELL "Orr legt einen Finger knapp über seine 11:55-Unterschrift. „Das verzeichnet, wann ich den Raum verlassen habe, nicht wohin ich gegangen bin.” Er lässt eine saubere Lücke zwischen seinem Finger und der Zeile für den fehlenden Schlüssel." CR>)
         (T <TELL "Orr dreht das Schichtregister zu dir hin. „Die Einträge sind öffentlich. Lies die Zeiten selbst.”" CR>)>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,MSLEEVE>>
   <TELL "Orr drückt die Schnalle zu. „Bewertungen.” Etwas Hartes klopft von innen gegen die Schnalle; er bietet nicht an, dich prüfen zu lassen." CR>)
  (<VERB? EXAMINE TELL> <COND (,CASE-READY <TELL "„Ich dachte, du würdest sein Wort gegen meins stellen,” sagt Orr. Er hat aufgehört, die Manschette zuzuknöpfen." CR>)
  (,REG-READ <TELL "„Du wirst sehen, dass ich mich um fünf vor zwölf aus der Registratur ausgetragen habe,” sagt Orr. „Wohin ich danach gegangen bin? Das Register ist kein Tagebuch.”" CR>)
  (T <TELL "Orr lächelt dünn. „Der Portier hatte seine Kreide überall auf dieser Kiste,” sagt er. „Das sollte für jeden vernünftigen Menschen genug sein.”" CR>)>)
  (<VERB? SMELL> <TELL "Teure Seife, und darunter, sehr schwach, Orangen." CR>)
  (<VERB? SEARCH> <TELL "„Du hast keine Befugnis, einen Taxator zu durchsuchen,” sagt Orr und schiebt seine lange Dokumentenmappe noch enger unter seinen Arm." CR>)
  (<VERB? RUB> <TELL "Er tritt zurück. „Vorsicht mit dem Anzug.”" CR>)
  (<VERB? ATTACK KICK> <TELL "Das würde Orr genau die Szene geben, die er will." CR>)>>

<ROUTINE MSCALE-F ()
 <COND
  (<VERB? EXAMINE READ SEARCH> <COND (<NOT ,SCALE-SEEN> <SCORE-UPD 3>)> <SETG SCALE-SEEN T> <TELL "Die Waage druckt für jede Wägung einen Papierstreifen aus. Der heutige Streifen zeigt dieselbe Kiste zweimal gewogen, sechs Minuten auseinander. Beim zweiten Mal war sie genau elf Pfund leichter: das Gewicht des Astrolabs und seines Filztabletts. Die Zeiten auf dem Streifen werden durch einen separaten Puls gestempelt, der durch das Sprachrohr geschickt wird, nicht von der Wanduhr abgenommen." CR>)
  (<VERB? TAKE> <TELL "Der Streifen bleibt am Drucker, bis die Schreiberin ihn für das Protokoll abreißt." CR>)
  (<VERB? CLIMB-ON CLIMB-FOO> <TELL "Du trittst auf die Plattform. Die Nadel schwenkt zu deinem Gewicht, und du steigst wieder ab, bevor der Drucker dich verzeichnen kann." CR>)
  (<VERB? PUSH MOVE> <TELL "Die Plattform wiegt sich unter deiner Hand; die Nadel zuckt und kehrt zu null zurück." CR>)
  (<VERB? LISTEN> <TELL "Das Sprachrohr neben dem Drucker zischt leise, und einmal pro Minute gibt es einen kleinen Klick: der Puls, der die Zeit stempelt." CR>)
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
  (<VERB? EAT> <TELL "„Lass einem Mann sein Bonbon,” sagt Ives. Du legst es zurück in den Mantel." CR>)
  (<VERB? TAKE> <TELL "„Das gehört mir,” sagt Ives. Du legst seine Sachen zurück in den Mantel." CR>)
  (<VERB? SMELL> <TELL "Kreide und Pfefferminz. Keine Orangen." CR>)>>

<ROUTINE MRADIATOR-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein eiserner Heizkörper unter den leeren Haken, zischend und dampfend. Ives' Mantel tropft darauf, und die Tropfen zischen auf." CR>)
  (<VERB? RUB TAKE> <TELL "Er ist zu heiß, um ihn lange zu berühren." CR>)
  (<VERB? LISTEN> <TELL "Er tickt und zischt wie eine ungeduldige Schreiberin." CR>)>>

<ROUTINE MPAPERS-F ()
 <COND
  (<VERB? EXAMINE READ> <TELL "Venns Unterlagen liegen ordentlich am Ende des Tisches: ein leeres Ergebnisformular mit WO, WANN und WER leer gelassen, und ihre Notizen zu allem, was heute Nacht gesagt wurde, in einer zu kleinen Schrift, um sie von unten zu lesen." CR>)
  (<VERB? TAKE> <TELL "Venn legt ihren Stift darauf. „Meins,” sagt sie." CR>)>>

<ROUTINE MTUBE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein Messing-Sprachrohr verläuft neben dem Drucker der Waage. Einmal pro Minute klickt es, und der Drucker stempelt die Zeit von diesem Klick, nicht von der Wanduhr." CR>)
  (<VERB? LISTEN> <TELL "Es zischt leise, und einmal pro Minute gibt es einen kleinen Klick: der Puls, der die Zeit stempelt." CR>)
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
  (<VERB? TAKE OPEN SEARCH LOOK-INSIDE> <TELL "Orr wendet die Schulter. „Papiere des Syndikats,” sagt er. „Solange du kein Ergebnis hast, bleiben sie bei mir.”" CR>)
  (<VERB? LISTEN> <TELL "Etwas darin gibt ein leises Klirren, wenn er den Griff wechselt. Was immer es ist, es ist kein Papier." CR>)
  (<VERB? RUB> <TELL "Orr legt seinen Daumen auf die runde Wölbung beim Verschluss. „Ich nehme an, du hast etwas gegen eine gut gemachte Mappe?”" CR>)
  (<VERB? SMELL> <TELL "Leder und Orangen." CR>)>>

<ROUTINE MSEAL-F ()
 <COND
  (<VERB? EXAMINE> <COND (<NOT ,SEAL-SEEN> <SCORE-UPD 3>)> <SETG SEAL-SEEN T> <TELL "Ein Wachssiegel auf einem unterschriebenen Papierschildchen. Aber es ist das PRÜFSIEGEL, das durch das innere Scharnier der Kiste befestigt ist, nicht das Versandsiegel. Ives' Kreide-Versandmarkierung ist auf dem Deckel, an einer ganz anderen Stelle. Der Deckel könnte also von der Scharnierseite angehoben werden, ohne Ives' Kreide zu stören, aber nicht ohne den Schlüssel eines Taxators." CR>)
  (<VERB? RUB> <TELL "Das Wachs ist sauber durchgebrochen, so wie Wachs bricht, wenn ein Scharnier geschwungen wird, nicht wenn es geschnitten wird." CR>)
  (<VERB? SMELL> <TELL "Siegelwachs und ein schwacher Geruch nach Orangen." CR>)
  (<VERB? TAKE> <TELL "Es ist Beweismittel. Du lässt es hängen, wo es gefunden wurde." CR>)>>

<ROUTINE MCRATE-F ()
 <COND
  (<VERB? EXAMINE>
   <COND (,CRATE-CLOSED
    <TELL "Der Deckel ist unten. Die Kreidemarkierung auf dem Deckel ist intakt.">
    <COND (<NOT <FSET? ,MOIL ,INVISIBLE>> <TELL " Das Öl ist auf der Scharnierseite, weg von der Versandmarkierung.">)>
    <CRLF>)
    (T
     <SETG CRATE-INSPECTED T> <FCLEAR ,MFELT ,INVISIBLE> <FCLEAR ,MOIL ,INVISIBLE>
     <TELL "Die Kiste ist leer bis auf zwei Filzecken vom Tablett des Astrolabs. Auf der Scharnierseite, neu freigelegt, ist ein Halbkreis Öl. Ives' Kreidemarkierung auf der Außenseite des Deckels ist ungebrochen; niemand musste ihn berühren." CR>)>)
  (<VERB? OPEN LOOK-INSIDE SEARCH>
   <SETG CRATE-INSPECTED T> <SETG CRATE-CLOSED <>>
   <FCLEAR ,MFELT ,INVISIBLE> <FCLEAR ,MOIL ,INVISIBLE>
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

<ROUTINE MPANEL-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Das Panel ist eine Scharnierplatte mit drei Spalten, überschrieben WO, WANN und WER. Wenn alle drei ausgefüllt werden können, legt das Drehen eine Rekonstruktion des Diebstahls für den ganzen Raum offen, bevor jemand ein Ergebnis unterschreibt." CR>)
  (<VERB? TURN SPIN> <COND (,CASE-READY <TELL "Die Ives-Karte und die Orr-Karte hängen schon daran. Die Entscheidung liegt noch bei dir." CR>)
     (<OR <NOT ,SCALE-SEEN> <NOT ,LEDGER-READ>> <TELL "WANN ist leer. Die Kiste hat Gewicht verloren, aber du hast keinen Zeitraum vorzuweisen." CR>)
     (<OR <NOT ,SEAL-SEEN> <NOT ,CAB-SEEN>> <TELL "WO ist unvollständig. Etwas hat die Kiste geöffnet, ohne ihr Siegel zu brechen." CR>)
     (<NOT ,REG-READ> <TELL "WER ist leer. Die Anhörung braucht einen Namen und eine Uhrzeit." CR>)
     (T <SETG CASE-READY T> <SCORE-UPD 5> <FCLEAR ,MIVES-TAB ,INVISIBLE> <FCLEAR ,MORR-TAB ,INVISIBLE>
      <TELL "Du legst die drei Spalten zusammen. WANN: Die Kiste wurde zwischen 11:57 und 12:03 elf Pfund leichter. WO: Sie wurde durch das Prüfscharnier geöffnet, das eine Versandmarkierung nicht stören muss. WER: Dieser Riegel brauchte den Schlüssel des Taxators, und der Schlüssel war den gesamten Zeitraum draußen. Venn schiebt zwei Papierkarten herunter, eine Ives-Karte und eine Orr-Karte, jede mit einer Markierung für deinen Daumen. Drehe die Karte, von der du glaubst, dass die Beweise sie stützen." CR>)>)
  (<VERB? RUB> <TELL "Das Scharnier ist steif, und die Platte ist warm von der Lampe darüber." CR>)
  (<VERB? TAKE> <TELL "Venn stützt die Platte ab. „Das Protokoll bleibt hier. Wenn du genug hast, um ein Ergebnis vorzulegen, drehe es, damit wir alle es sehen können.”" CR>)
  (<VERB? KNOCK> <TELL "Drei leichte Klopfzeichen, eines für jede Spalte. Venn legt ihren Stift ab, nimmt ihn dann aber wieder auf, als du nichts sagst." CR>)
  (<VERB? PUSH MOVE> <TELL "Es lässt sich nicht schieben. Es ist zum Drehen gemacht, wenn du bereit bist." CR>)>>

<ROUTINE MIVES-TAB-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Diese Karte zu drehen würde verzeichnen, dass Ives das Astrolab entfernt hat. Venn wartet darauf, dass du sie drehst, wenn das dein Ergebnis ist. Die Markierung würde den Verlust Ives anlasten und ihn dafür verantwortlich machen." CR>)
  (<VERB? TURN SPIN> <TELL "Du zögerst. Ives hat die Kreidemarkierung gemacht, nicht das innere Siegel, woher hätte er also einen Schlüssel bekommen können? Venn lässt beide Karten offen und das Ergebnis ununterschrieben. Auf der anderen Seite des Tisches lässt Ives den angehaltenen Atem los; Orr blickt auf die Mappe in seinem Schoß hinunter. Die Beweise brauchen noch eine Erklärung, keinen bequemen Namen." CR>)>>

<ROUTINE MORR-TAB-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Diese Karte zu drehen würde verzeichnen, dass Orr das Astrolab entfernt hat. Venn wartet darauf, dass du sie drehst, wenn das dein Ergebnis ist. Die Markierung würde den Verlust Orr anlasten und ihn dafür verantwortlich machen." CR>)
  (<VERB? TURN SPIN> <COND (,CASE-READY <SETG CASE-DONE T> <SCORE-UPD 5>
    <TELL "Dass Orr sich aus der Registratur ausgetragen hatte, bewies für sich allein nichts. Der Schlüssel, die ungebrochene Versandmarkierung und die fehlenden elf Pfund beweisen genug. Ohne ein Wort zieht Orr das lange Messinginstrument aus seiner Dokumentenmappe und legt es auf den Tisch, so ordentlich, als würde er es in eine Spalte eintragen. Ives nimmt endlich seinen Mantel von der Wand. Er dankt dir erst, als ihr beide unter demselben Regen draußen seid." CR CR> <LDG-RETURN-DETAIL>
    <COND (,LDG-IVES-HEARD-COPY
           <COND (<HELD? ,LDG-NELL-COPY>
                  <TELL "Unter dem Vordach fragt er, ob du Nells letzte Zeile laut vorlesen würdest. Er geht weiter, während du es tust, also musst du mit ihm gehen." CR CR>)
                 (T <TELL "Unter dem Vordach fragt er, ob du dich an Nells letzte Zeile erinnerst. Er wartet, während du die Worte in ihre alte Reihenfolge zurückfügst." CR CR>)>)>
    <COND (,LDG-IMPRESSION-FILED <TELL "Morgen werden das wiedergefundene Instrument und dein beglaubigter Pulsabdruck nebeneinander liegen. Niemand wird die Zeit mehr als Ansichtssache bezeichnen können." CR CR>)>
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
  (<VERB? KNOCK> <TELL "Venn blickt auf. „Ordnung,” sagt sie mild und kehrt zum Schreiben zurück." CR>)
  (<VERB? CLIMB-ON CLIMB-FOO> <TELL "Du ziehst einen Stuhl heraus und sitzt einen Moment. Es ist das erste Mal heute Nacht, dass du dich gesetzt hast." CR>)>>

<ROUTINE MPEGS-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ives' Mantel hängt am mittleren Haken. Regen hat das Holz darunter dunkel gefärbt; alle anderen Haken sind trocken. Darunter zischt und dampft der Heizkörper." CR>)
  (<VERB? RUB> <TELL "Kaltes Messing, von Jahren von Mänteln poliert." CR>)
  (<VERB? TAKE> <TELL "Sie sind in die Wandverkleidung geschraubt." CR>)
  (<VERB? KNOCK> <TELL "Die Haken antworten in dünnen, hellen Tönen. Ives' Mantel dämpft den mittleren." CR>)>>

<ROUTINE MDUST-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Grauer Staub überall, außer in sauberen Quadraten, wo Kisten standen, bis sie bewegt wurden. Ein Quadrat, das nächste an der Waage, hat noch scharfe Kanten." CR>)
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

; Public quay and delivery
<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<GLOBAL LDG-QUAY-1-USED <>>
<GLOBAL LDG-QUAY-2-USED <>>
<GLOBAL LDG-QUAY-3-USED <>>
<GLOBAL LDG-QUAY-4-USED <>>
<GLOBAL LDG-QUAY-5-USED <>>
<GLOBAL LDG-QUAY-6-USED <>>
<GLOBAL LDG-QUAY-7-USED <>>
<GLOBAL LDG-QUAY-8-USED <>>
<GLOBAL LDG-QUAY-9-USED <>>
<ROUTINE LDG-QUAY-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Außenseite listet Fahrgastpreise auf. Ein Mitarbeitertarif wurde unter die untere Klappe geschoben, unterhalb der gedruckten Linie." CR>)
  (<VERB? READ>
   <TELL "Öffentliche Überfahrt, vier Pence. Fracht nur mit Deklaration. Unterhalb der Linie gibt es einen zweiten gefalteten Tarif. Du kannst die Klappe anheben, um ihn zu lesen." CR>)
  (<VERB? OPEN LOOK-UNDER>
   <COND (,LDG-QUAY-1-USED <FSET ,LDG-QUAY-1-FIX ,OPENBIT> <TELL "Der Kleingedruckte ist noch immer beim Mitarbeitertarif geöffnet." CR>)
         (T <SETG LDG-QUAY-1-USED T> <FSET ,LDG-QUAY-1-FIX ,OPENBIT> <TELL "Der Mitarbeitertarif ist vor der Morgendämmerung null. Ein angestellter Taxator könnte ohne Quittung überqueren; ein Portier bei einer deklarierten Wägung dürfte seinen Posten überhaupt nicht verlassen." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-QUAY-1-FIX ,OPENBIT> <FCLEAR ,LDG-QUAY-1-FIX ,OPENBIT>
          <TELL "Du schließt " THE ,LDG-QUAY-1-FIX "." CR>)
         (T <TELL "Er ist bereits geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-2-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Die Rinne wendet sich nach außen zum Haltebereich. Eine Kiste, die elf Pfund weniger wiegt, wäre leicht von Hand zu nehmen, aber keine ganz neue Kiste." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,LDG-QUAY-2-USED <TELL "Der Staub bricht noch immer an derselben Stelle." CR>)
         (T <SETG LDG-QUAY-2-USED T> <TELL "Die Rinne endet bei trockenem Staub, nicht bei einem zweiten Rädersatz. Die Kiste wurde innen geleert, nicht auf der Rampe ausgetauscht." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Frachtpläne verwenden eine andere Neun: Lotnummern und Liegeplatznummern sollten nie übereinstimmen." CR>)
  (<VERB? RUB>
   <COND (,LDG-QUAY-3-USED <TELL "Der Rand der Tünche ist scharf genug, um einen Faden einzufangen." CR>)
         (T <SETG LDG-QUAY-3-USED T> <TELL "Jemand hat die Zahl seit der letzten Beladung neu getüncht. Eine helle Linie von einem Portiersgürtel endet hier, ein Weg für Menschen, nicht für eine beladene Schubkarre." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Flagge hängt mit dem weißen Ende heraus für eine Frachtbefreiung. Die Mappe des Taxators würde als Handgepäck gelten, nicht als Fracht." CR>)
  (<VERB? MOVE>
   <COND (,LDG-QUAY-4-USED <TELL "Die Flagge liegt bereit für das übliche Signal." CR>)
         (T <SETG LDG-QUAY-4-USED T> <TELL "Das lockere Leinen zeigt das weiße Ende für die Rückkehrschicht zuoberst gefaltet. Niemand hätte eine abgehende Mappe in diesem Zeitraum kontrollieren können." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-4-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Eine aufgerollte Inspektionsflagge wird unter einer hölzernen Leiste in der Zollstation aufbewahrt. Der Weg führt nördlich zur Treppe zu Liegeplatz Neun." CR>
  <COND (,LDG-QUAY-8-USED <TELL "Der geöffnete Weg führt westlich zum Hafenausgang." CR>)
        (T <TELL "Der Weg westlich zum Hafenausgang ist geschlossen." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-QUAY-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Kupplung hat zwei Anschläge: ein Kistenheben und eine Handtrage-Einstellung zum Testen der Lager. Die Aufnahmerinne zeigt, welche Last von der Rampe hätte kommen können." CR>)
  (<VERB? MOVE>
   <COND (,LDG-QUAY-5-USED <TELL "Du lässt sie in der Inspektionskerbe, nicht unter Last." CR>)
         (<NOT ,LDG-QUAY-2-USED> <TELL "Folge der Abfertigungsrinne die Kopfsteinrampe hinunter, bevor du einen arbeitenden Kran bewegst." CR>)
         (T <SETG LDG-QUAY-5-USED T> <TELL "Die Kupplung klickt einmal beim Handtragen, zweimal bei einer Kiste. Das Intervall auf der Frachtmarkierung erlaubt das Erste, aber nicht das Zweite." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Der Pin ist für die Verwendung nach dem letzten Frachtschiff der Nacht markiert, nicht nach der im Waagenraum sichtbaren Stunde." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-QUAY-6-USED <TELL "Du lässt die gestempelte Seite nach außen zeigen." CR>)
         (T <SETG LDG-QUAY-6-USED T> <TELL "Der Pin zeigt das Zeitband für Handgepäck, 11:54 bis 12:08. Das ist ein Zugangsfenster, noch kein Beweis, dass jemand es benutzt hat." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Der Vorhang verbirgt den Raum hinter der Zollstation. Seine Unterkante hat eine Messingsperrvorrichtung in Hüfthöhe abgerieben." CR>)
  (<VERB? MOVE>
   <COND (,LDG-QUAY-7-USED <TELL "Die Aussage ist knapp, und du lässt sie so." CR>)
         (T <SETG LDG-QUAY-7-USED T> <TELL "Du findest die alte Aussage eines Portiers an der Innennaht: Er sah die silberne Schnalle einer Dokumentenmappe, nicht ihr Inneres. Das ist alles, was er beschwören kann." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Halterung enthält einen Abdruck, keine Quittung. Mitarbeitertransporte werden gewöhnlich mit einer kurzen blinden Kerbe angezeigt." CR>)
  (<VERB? OPEN>
   <COND (,LDG-QUAY-8-USED <FSET ,LDG-QUAY-8-FIX ,OPENBIT> <TELL "Die Kerbe macht jetzt mehr Sinn, da du die Flagge und " THE ,LDG-QUAY-6-FIX ,PERIOD>)
         (<NOT <AND ,LDG-QUAY-4-USED ,LDG-QUAY-6-USED>> <TELL "Prüfe sowohl die Inspektionsflagge als auch den gestempelten Gezeitenpin, bevor du den quittungslosen Abdruck liest." CR>)
         (T <SETG LDG-QUAY-8-USED T> <FSET ,LDG-QUAY-8-FIX ,OPENBIT> <TELL "Sie hat eine blinde Kerbe im genauen Zeitraum. Du weißt nicht, wer sie hielt; du weißt, dass die Route benutzbar war." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-QUAY-8-FIX ,OPENBIT> <FCLEAR ,LDG-QUAY-8-FIX ,OPENBIT>
          <TELL "Du schließt " THE ,LDG-QUAY-8-FIX "." CR>)
         (T <TELL "Sie ist bereits geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Der Drehteller regelt den öffentlichen Ausgang; der Kai dahinter kann nie feststellen, wer den Käfigriegel benutzt hat." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-QUAY-9-USED <TELL "Der Drehteller schließt unter seiner eigenen leichten Feder." CR>)
         (T <SETG LDG-QUAY-9-USED T> <SCORE-UPD 4> <TELL "Du folgst dem Halbmond mit deiner Fußspitze. Ein sauberer Bericht kann eine Gelegenheit am Kai belegen, ohne jeden Passanten zum Verdächtigen zu machen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Stiefel haben einen nassen Halbmond um den abgenutzten Drehteller gemacht. Alle weichen an derselben Stelle aus. Der Weg führt hinauf zum Kaizollplatz." CR>
  <COND (,LDG-QUAY-8-USED <TELL "Der geöffnete Weg führt östlich zur Kaizollstation." CR>)
        (T <TELL "Der Weg östlich zur Kaizollstation ist geschlossen." CR>)>
  <RTRUE>)>>

; The workers' rooms
<GLOBAL LDG-CREW-1-USED <>>
<GLOBAL LDG-CREW-2-USED <>>
<GLOBAL LDG-CREW-3-USED <>>
<GLOBAL LDG-CREW-4-USED <>>
<GLOBAL LDG-CREW-5-USED <>>
<GLOBAL LDG-CREW-6-USED <>>
<GLOBAL LDG-CREW-7-USED <>>
<GLOBAL LDG-CREW-8-USED <>>
<GLOBAL LDG-CREW-9-USED <>>
<ROUTINE LDG-CREW-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Der Stoff ist für eine gespaltene Naht markiert, nicht für eine fehlende Tasche. Ein Portier hätte einen Käfigschlüssel nicht in diesem Mantel tragen können, ohne dass es aufgefallen wäre." CR>)
  (<VERB? RUB>
   <COND (,LDG-CREW-1-USED <TELL "Trockene Wolle wärmt sich schneller als deine Finger." CR>)
         (T <SETG LDG-CREW-1-USED T> <TELL "Der Stich an der Naht entspricht dem an der Innenseite von Ives' Manschette. Die Reparatur wurde vor heute Nacht gemacht, langsam, von Menschen, die zu wenig hatten, um ihn zu ersetzen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Vorderseite listet Stunden auf, keine Summen. Die Rückseite könnte einbehaltenen Lohn von einer Arbeitssuspendierung unterscheiden." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-CREW-2-USED <TELL "Du hältst die gestempelte Seite sichtbar." CR>)
         (T <SETG LDG-CREW-2-USED T> <TELL "„Einbehalten bis zur Unterschrift” ist auf der Rückseite gestempelt. Zu unterschreiben, um seinen Lohn zu retten, würde genau das eingestehen, was Ives sagt, er habe es nicht getan." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-2-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Eine abgenutzte Lohnkarte steckt in einem Vertretungsschalter-Schlitz. Der Trockenraum liegt westlich, und Stufen führen zur Wäsche hinunter." CR>
  <COND (,LDG-CREW-8-USED <TELL "Der geöffnete Weg führt nordöstlich zum Rückkehrabsatz." CR>)
        (T <TELL "Der Weg nordöstlich zum Rückkehrabsatz ist geschlossen." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-CREW-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Markierung ist von der Tasche gefallen, die jeden Abend diese Stufe gestreift hat. Sie ist gleichmäßig weiß ohne das Wachs oder Pigment eines Siegels." CR>)
  (<VERB? RUB>
   <COND (,LDG-CREW-3-USED <TELL "Die Markierung geht ohne Farbe zu hinterlassen ab." CR>)
         (T <SETG LDG-CREW-3-USED T> <TELL "Weißes Pulver kommt trocken ab. Wer auch immer das orangengeölte Scharnier berührt hat, hat eine andere Art von Spur hinterlassen, und die beiden sollten nicht in dieselbe Spalte eingetragen werden." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Es gibt stabile Falten für die Leute, die sich an der Waage abwechseln. Die Falte, wo Ives jemand anderen vertreten würde, ist leer gelassen." CR>)
  (<VERB? OPEN>
   <COND (,LDG-CREW-4-USED <FSET ,LDG-CREW-4-FIX ,OPENBIT> <TELL "Die Falten halten ihre Plätze ohne deine Hände." CR>)
         (T <SETG LDG-CREW-4-USED T> <FSET ,LDG-CREW-4-FIX ,OPENBIT> <TELL "Die leere Falte war für Vertretungsarbeiter, aber in diesem Zeitraum gibt es keine Vertretung. Jemand hoffte, dass ein Leerfeld wie eine Genehmigung aussehen würde." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-CREW-4-FIX ,OPENBIT> <FCLEAR ,LDG-CREW-4-FIX ,OPENBIT>
          <TELL "Du schließt " THE ,LDG-CREW-4-FIX "." CR>)
         (T <TELL "Es ist bereits geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Der kleine Griff wurde an diesem Abend angebracht, nicht in der Gießerei. Er ist kalt, weil kein Offizieller sich die Mühe gemacht hat, jemanden von der Waage zu holen." CR>)
  (<VERB? OPEN>
   <COND (,LDG-CREW-5-USED <FSET ,LDG-CREW-5-FIX ,OPENBIT> <TELL "Das Wasser bleibt still." CR>)
         (T <SETG LDG-CREW-5-USED T> <FSET ,LDG-CREW-5-FIX ,OPENBIT> <TELL "Du kippst den Emailledeckel aufrecht. Darin ist nur Wasser für die nächste Person, als wäre erwartet worden, dass die Schicht noch zu Ende geführt wird." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-CREW-5-FIX ,OPENBIT> <FCLEAR ,LDG-CREW-5-FIX ,OPENBIT>
          <TELL "Du schließt " THE ,LDG-CREW-5-FIX "." CR>)
         (T <TELL "Er ist bereits geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Ein Graphitfleck unter der Platte markiert, wo die Portiers ihre Stiefel reparieren. Die Treppe ist kein Weg für jemanden, der behauptet, Scharnieröl berührt zu haben." CR>)
  (<VERB? KNOCK>
   <COND (,LDG-CREW-6-USED <TELL "Du lässt das langsame Klopfen wieder Teil der Treppe werden." CR>)
         (T <SETG LDG-CREW-6-USED T> <TELL "Die Antwort ist hohl, eine Stufe vor dir. Es ist ein kleiner gewöhnlicher Ton, ungeeignet zu beweisen, welcher Mann irgendwo gegangen ist." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Es ist keine Uhr. Es indiziert die Lohnkartenseiten für eine Wandbuchung; du musst wissen, welche Seite aktuell ist." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-CREW-7-USED <TELL "Sechs Stunden werden noch auf dem Rad angezeigt." CR>)
         (<NOT ,LDG-CREW-2-USED> <TELL "Das Rad indiziert die aktive Seite der Lohnkarte. Drehe zuerst die Karte am Vertretungsschalter." CR>)
         (T <SETG LDG-CREW-7-USED T> <TELL "Das Rad bringt sechs einbehaltene Stunden. Die Regel kürzt die gesamte Schicht, einschließlich der Zeit, in der der Portier festgehalten wird, um Beweise zu geben." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das Personal konnte einen Lohnwiderspruch anonym einreichen, sobald die einbehaltenen Stunden eingetragen waren." CR>)
  (<VERB? OPEN>
   <COND (,LDG-CREW-8-USED <FSET ,LDG-CREW-8-FIX ,OPENBIT> <TELL "Der Widerspruch zeigt den einbehaltenen Betrag, nicht eine Unterschrift unter Schuld." CR>)
         (<NOT ,LDG-CREW-7-USED> <TELL "Es gibt keinen nützlichen Widerspruch ohne die Zahl von " THE ,LDG-CREW-7-FIX ,PERIOD>)
         (T <SETG LDG-CREW-8-USED T> <FSET ,LDG-CREW-8-FIX ,OPENBIT> <TELL "Jemand hat einen leeren Widerspruch für den Mann hinterlassen, dessen Fall als letzter gehört wird. Du reichst die Sechsstunden-Zahl ein, ohne sein Geständnis zu liefern." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-CREW-8-FIX ,OPENBIT> <FCLEAR ,LDG-CREW-8-FIX ,OPENBIT>
          <TELL "Du schließt " THE ,LDG-CREW-8-FIX "." CR>)
         (T <TELL "Es ist bereits geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Sie kann kein Schiff rufen; sie ruft Leute einer gemeinsamen Schicht zum Tee herunter. Das Mundstück wurde von mehr als einer Person glatt abgenutzt." CR>)
  (<VERB? LISTEN>
   <COND (,LDG-CREW-9-USED <TELL "Du hörst es wieder, wenn du dich wieder umwendest." CR>)
         (T <SETG LDG-CREW-9-USED T> <SCORE-UPD 4> <TELL "Der Regen über dem Mundstück macht einen leisen Ton. Das war eine Routine, bei der man zu spät kommen konnte, ohne seinen Namen zu verlieren." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Eine Holzpfeife sitzt auf der obersten Stufe, schon lange aus der Form geschnitzt. Der Weg führt hinunter zur Personalpoststube." CR>
  <COND (,LDG-CREW-8-USED <TELL "Der geöffnete Weg führt südwestlich zum Vertretungsschalter." CR>)
        (T <TELL "Der Weg südwestlich zum Vertretungsschalter ist geschlossen." CR>)>
  <RTRUE>)>>

; The independent clocks
<GLOBAL LDG-PULSE-1-USED <>>
<GLOBAL LDG-PULSE-2-USED <>>
<GLOBAL LDG-PULSE-3-USED <>>
<GLOBAL LDG-PULSE-4-USED <>>
<GLOBAL LDG-PULSE-5-USED <>>
<GLOBAL LDG-PULSE-6-USED <>>
<GLOBAL LDG-PULSE-7-USED <>>
<GLOBAL LDG-PULSE-8-USED <>>
<GLOBAL LDG-PULSE-9-USED <>>
<ROUTINE LDG-PULSE-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Werkstatt fängt das lokale Pendel für Wartungsarbeiten auf. Die Waage empfängt den Hafenpuls auf einer separaten Leitung." CR>)
  (<VERB? MOVE>
   <COND (,LDG-PULSE-1-USED <TELL "Das Pendel ist wieder still geworden." CR>)
         (T <SETG LDG-PULSE-1-USED T> <TELL "Das Pendel schwingt einen halben Schlag, dann stoppt es wieder. Nichts zittert im Pulsleiter: Das ist ein unabhängiger Fehler." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Sie passt zum fehlenden Zeiger der Waagenraumsuhr. Der Ersatz ist quadratisch gefeilt, wurde aber nie angebracht." CR>)
  (<VERB? RUB>
   <COND (,LDG-PULSE-2-USED <TELL "Es gibt noch immer keine Spur der fehlenden Schraube." CR>)
         (T <SETG LDG-PULSE-2-USED T> <TELL "Es gibt keine Delle von einer Schraube. Eine Uhr in Reparatur sah überzeugend aus, auch während sie ein Ereignis nicht auf die Minute genau einordnen konnte." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Ein aufgezogener Regler bringt einen kleinen unregelmäßigen Stromkreis auf einen Puls pro Minute. Der Pendelstromkreis kann ihn nicht aus dem Takt bringen." CR>)
  (<VERB? WIND>
   <COND (,LDG-PULSE-3-USED <TELL "Der Rotor scheint seinen eigenen Rhythmus gefunden zu haben." CR>)
         (T <SETG LDG-PULSE-3-USED T> <TELL "Die kleine rote Bürste gleitet in einen gleichmäßigen Schwung. Sie würde den Papierstreifen ehrlich halten, selbst wenn die öffentliche Uhr kaputt ginge." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Der Hammer meldet den Reglerton. Er wird nicht gleichmäßig klingeln, bis der Regler eine saubere Umdrehung abgeschlossen hat." CR>)
  (<VERB? LISTEN>
   <COND (,LDG-PULSE-4-USED <TELL "Der Puls kommt jede Minute." CR>)
         (<NOT ,LDG-PULSE-3-USED> <TELL "Der Hammer ist noch nicht geladen. Drehe den bernsteinfarbenen Rotor auf der Fliehkrafttreppe." CR>)
         (T <SETG LDG-PULSE-4-USED T> <TELL "Du zählst drei gleiche Abstände, dann noch einen gleichen Abstand, nachdem du das Pendel der lokalen Uhr stillgehalten hast. Sie sind separate Stromkreise." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-4-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "An einem losen Rohrstück bleibt ein Drahthammer weniger als einen Zentimeter von der Wand entfernt. Der Weg führt hinunter zum Uhrschraubstock." CR>
  <COND (,LDG-PULSE-7-USED <TELL "Der geöffnete Weg führt nördlich zum Prüffenster." CR>)
        (T <TELL "Der Weg nördlich zum Prüffenster ist geschlossen." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-PULSE-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Ein Zahn hinterlässt eine doppelte Kerbe. Sie soll einen Hafenpuls von einer Papierpapieruhr unterscheiden, die jemand von Hand zurückgestellt hat." CR>)
  (<VERB? PUSH>
   <COND (,LDG-PULSE-5-USED <TELL "Die kopierte doppelte Kerbe lässt sich klar ablesen." CR>)
         (<NOT ,LDG-PULSE-4-USED> <TELL "Höre zuerst auf einen echten Puls am Tonrohr: Ein unbewegter Kamm beweist nur, dass es einen Kamm gibt." CR>)
         (T <SETG LDG-PULSE-5-USED T> <TELL "Du drückst den Kamm in weiche schwarze Tinte. Die doppelte Markierung entspricht beiden Zeitstempeln auf dem heutigen Streifen: zwei Pulse, nicht zwei Geschichten." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Dichtung hält das Tonkabel von stehendem Wasser fern. Wenn sie Wasser durchlassen würde, wäre eine saubere doppelte Kerbe unmöglich." CR>)
  (<VERB? RUB>
   <COND (,LDG-PULSE-6-USED <TELL "Sie ist genau dort feucht, wo sie sein sollte." CR>)
         (T <SETG LDG-PULSE-6-USED T> <TELL "Das Moos ist nur oben feucht. Der Signalpfad blieb trocken; das Wetter kann als Ursache der Uhrenabweichung ausgeschlossen werden." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-7-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Die Löcher wiederholen sich in einem Sechspositionsband. Es ist möglich, Papier auszurichten, ohne zu raten, welcher öffentlichen Uhr man vertrauen soll." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,LDG-PULSE-7-USED <TELL "Das Band hat keine Verbindungsstelle." CR>)
         (<NOT ,LDG-PULSE-5-USED> <TELL "Vergleiche die doppelte Markierung des Druckerkamms, bevor du " THE ,LDG-PULSE-7-FIX " ausrichtest." CR>)
         (T <SETG LDG-PULSE-7-USED T> <FCLEAR ,LDG-PULSE-IMPRESSION ,INVISIBLE>
            <THIS-IS-IT ,LDG-PULSE-IMPRESSION> <TELL "Das Band klammert 11:57 und 12:03 ein. Es gibt keine Unterbrechung, wo jemand still eine frühere Zeit hätte ersetzen können. Ein loser getinteter Pulsabdruck gleitet aus dem Band." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Eine Skala ist für Pulse; die untere Skala ist für verstrichene Zeit. Du musst nicht beide lesen, um den Unterschied zu kennen." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-PULSE-8-USED <TELL "Das Testlünette bleibt am sechsten Intervall fixiert." CR>)
         (T <SETG LDG-PULSE-8-USED T> <TELL "Sechs Markierungen drehen sich unter einer ruhenden Hand. Der Fall hängt von einem gemessenen Intervall ab, nicht davon, sich an den Klang von zwölf zu erinnern." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Der Schieber hält den akzeptierten Standard. Die unabhängigen Tests gehören nur dann daneben, wenn die zwei Zeitmarkierungen berücksichtigt sind." CR>)
  (<VERB? PUSH>
   <COND (,LDG-PULSE-9-USED <TELL "Der Vergleich bleibt im Prüffenster, wo Venn ihn prüfen kann." CR>)
         (<NOT ,LDG-PULSE-7-USED> <TELL "Richte zuerst den Lochstreifen gegen die getestete Druckermarkierung aus." CR>)
         (T <SETG LDG-PULSE-9-USED T> <SCORE-UPD 4> <TELL "Du stellst den Pulstest neben beide aufgezeichneten Gewichte. Der daraus resultierende Bericht entlastet den Waagenschreiber, ohne eine fehlerhafte Wanduhr als Beweis für Fälschung zu behandeln." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Ein kalibrierter Schieber neigt sich zu einem Licht über dem Waagenraum. Der Weg führt hinunter zum Stillen Zifferblatt." CR>
  <COND (,LDG-PULSE-7-USED <TELL "Der geöffnete Weg führt südlich zum Tonrohr." CR>)
        (T <TELL "Der Weg südlich zum Tonrohr ist geschlossen." CR>)>
  <RTRUE>)>>

; Arbitration offices
<GLOBAL LDG-FILE-1-USED <>>
<GLOBAL LDG-FILE-2-USED <>>
<GLOBAL LDG-FILE-3-USED <>>
<GLOBAL LDG-FILE-4-USED <>>
<GLOBAL LDG-FILE-5-USED <>>
<GLOBAL LDG-FILE-6-USED <>>
<GLOBAL LDG-FILE-7-USED <>>
<GLOBAL LDG-FILE-8-USED <>>
<GLOBAL LDG-FILE-9-USED <>>
<ROUTINE LDG-FILE-1-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Der Schein weist einem öffentlichen Protokoll ein Fach zu und gibt einer berechtigten Person eine zweite Nummer für die erhältliche Kopie." CR>)
  (<VERB? READ>
   <COND (,LDG-FILE-1-USED <TELL "Die zwei Nummern sind verschieden, wie sie es sein sollten." CR>)
         (T <SETG LDG-FILE-1-USED T> <TELL "Venns Vorgänger hat die Kopie separat nummeriert, damit ein Gläubiger sie nicht mit dem Original entfernen konnte." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Zwei Seiten desselben Kohlepapiers tragen verschiedene Namen. Nur die untere Seite verzeichnet, wer jede Kopie beantragt hat." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-FILE-2-USED <TELL "Die Antragsseite bleibt nach oben." CR>)
         (T <SETG LDG-FILE-2-USED T> <TELL "„Taxator” ist auf der Antragsseite, nicht auf der Beweisseite. Die Beweise zu beantragen konnte ihm kein Recht geben, sie zu besitzen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-2-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der Kopiersitz ist glatt gerieben. Die Akteneingangshalle liegt westlich und der Mandatsabsatz südlich." CR>
  <COND (,LDG-FILE-6-USED <TELL "Der geöffnete Weg führt nördlich zum Schiedsgerichtsrücklauf." CR>)
        (T <TELL "Der Weg nördlich zum Schiedsgerichtsrücklauf ist geschlossen." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-FILE-3-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Unter dem öffentlichen Ergebnis gibt es einen Weg, Namen vorübergehend zurückzuhalten: die von Beobachtern, nicht die Namen der Hauptbeteiligten." CR>)
  (<VERB? READ>
   <COND (,LDG-FILE-3-USED <TELL "In der Klausel steht nichts, das eine Anschuldigung automatisch wahr macht." CR>)
         (T <SETG LDG-FILE-3-USED T> <TELL "Du findest die Zeile, die ein geheimes Urteil unmöglich macht. Eine Kopie kann zurückgehalten werden; das unterschriebene Ergebnis nicht." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das Gitter lässt eine nicht beglaubigte Notiz durch einen engen Schlitz fallen, ohne das Ergebnissiegel zu berühren." CR>)
  (<VERB? OPEN>
   <COND (,LDG-FILE-4-USED <FSET ,LDG-FILE-4-FIX ,OPENBIT> <TELL "Die anonyme Notiz ist noch immer außerhalb des Beweiskastens." CR>)
         (T <SETG LDG-FILE-4-USED T> <FSET ,LDG-FILE-4-FIX ,OPENBIT> <TELL "Der untere Haken hält eine ununterschriebene Anschuldigung. Jemand wollte, dass die Anhörung mit einem Namen statt einem Gewicht beginnt, und war nicht bereit zu unterschreiben." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-FILE-4-FIX ,OPENBIT> <FCLEAR ,LDG-FILE-4-FIX ,OPENBIT>
          <TELL "Du schließt " THE ,LDG-FILE-4-FIX "." CR>)
         (T <TELL "Es ist bereits geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Eine Neubindung markiert eine Korrektur als Nachtrag statt als Änderung. Der Kopiersitz kann sagen, wessen Antrag eine Korrektur verwechselt werden könnte." CR>)
  (<VERB? MOVE>
   <COND (,LDG-FILE-5-USED <TELL "Der Knoten ist am Nachtrag, die Originalseite bleibt frei." CR>)
         (<NOT ,LDG-FILE-2-USED> <TELL "Prüfe das Doppelkohlepapier, bevor du eine Korrektur an ein Fach bindest, das die Kopie möglicherweise nicht enthält." CR>)
         (T <SETG LDG-FILE-5-USED T> <TELL "Du ziehst die zwei Enden zusammen, ohne das Original zu verdecken. Es gibt Platz, die Zeit zu korrigieren, ohne zu löschen, wer sie zuerst aufgeschrieben hat." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Eine öffentliche Kopie wird mit dem Tagesstempel gemacht, während das Original unbefleckt bleibt. Es gibt eine schmale Einstellung für eine anerkannte Änderung." CR>)
  (<VERB? PUSH>
   <COND (,LDG-FILE-6-USED <TELL "Die Markierungen stehen nebeneinander, ohne eine von beiden zu verdecken." CR>)
         (<NOT ,LDG-FILE-5-USED> <TELL "Der Stempel hat nichts zu beglaubigen. Eine Korrektur ohne Quelle ist wertlos." CR>)
         (T <SETG LDG-FILE-6-USED T> <TELL "Du stempelst die Korrektur separat. Wer sie morgen liest, kann beide Daten sehen und whichever Version zur Anschuldigung geführt hat." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Der Schrank stellt denjenigen eine Kopie zur Verfügung, die eine Kopiergebühr nicht bezahlen können. Der letzte Strich ist der einzige, der nicht berechnet wurde." CR>)
  (<VERB? RUB>
   <COND (,LDG-FILE-7-USED <TELL "Das Graphit ist gerade scharf genug, um sich von den früheren Markierungen zu unterscheiden." CR>)
         (T <SETG LDG-FILE-7-USED T> <TELL "Ein fünfter Strich zeigt sich in Graphit durch. Die Schreiberin hat diese Kopie für eine Person mit einem Portierslohn gemacht, nicht für einen Sammler." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Der Streifen ist nur für ein ausgestelltes Objekt. Zusätzliche Beweise zu einem Ergebnis einzureichen würde es nicht ohne Beglaubigung dort ablegen." CR>)
  (<VERB? RUB>
   <COND (,LDG-FILE-8-USED <TELL "Die unfertige Linie hilft dir, dich daran zu erinnern, sie nicht aus Gewohnheit auszufüllen." CR>)
         (T <SETG LDG-FILE-8-USED T> <TELL "Die Bank ist kalt genug, dass du zu schnell unterschreiben würdest, nur um aufzustehen. Das Leerfeld sollte leer bleiben, bis eine echte Sache dort ist." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-9-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Der Nachtrag verzeichnet, wer eine Korrektur eingereicht hat und ob sie aus ordnungsgemäßem Gewahrsam kam. Das ursprüngliche Ergebnis muss noch immer bei der Anhörung unterschrieben werden." CR>)
  (<VERB? READ>
   <COND (,LDG-FILE-9-USED <TELL "Die zusätzliche Angelegenheit wird nicht mit dem Diebstahlsbefund verwechselt werden." CR>)
         (<NOT ,LDG-FILE-6-USED> <TELL "Eine rechtmäßige Korrektur braucht einen beglaubigten Eintrag, nicht nur einen Faden. Drücke den Klammerstempel im Binderregal." CR>)
         (T <SETG LDG-FILE-9-USED T> <SCORE-UPD 4> <TELL "Es gibt Platz zu berichten, dass jemand einen Arbeiter unter Druck gesetzt hat, den Verlust zu akzeptieren, bevor die Beweise vollständig waren. Venn wird es als separate Angelegenheit eintragen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der ausgehängte Nachtrag hat ein kleines schnurloses Öhr, an dem ein Widerspruch befestigt werden kann. Der Weg führt östlich zur verblassten Bank." CR>
  <COND (,LDG-FILE-6-USED <TELL "Der geöffnete Weg führt südlich zum Kopiersitz." CR>)
        (T <TELL "Der Weg südlich zum Kopiersitz ist geschlossen." CR>)>
  <COND (,LDG-FILE-6-USED <TELL "Ein offener Gang führt nordöstlich zur Personalpoststube." CR>)
        (T <TELL "Der Weg nordöstlich zur Personalpoststube ist geschlossen." CR>)>
  <RTRUE>)>>

; Packing and the false seal
<GLOBAL LDG-PACK-1-USED <>>
<GLOBAL LDG-PACK-2-USED <>>
<GLOBAL LDG-PACK-3-USED <>>
<GLOBAL LDG-PACK-4-USED <>>
<GLOBAL LDG-PACK-5-USED <>>
<GLOBAL LDG-PACK-6-USED <>>
<GLOBAL LDG-PACK-7-USED <>>
<GLOBAL LDG-PACK-8-USED <>>
<GLOBAL LDG-PACK-9-USED <>>
<ROUTINE LDG-PACK-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die lange Kante passt zum Prüfscharnier, nicht zum Siegel am anderen Ende der Kiste. Keines von beiden müsste die äußere Kreide berühren." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-PACK-1-USED <TELL "Die Schablone liegt noch immer entlang der Scharnierseite." CR>)
         (T <SETG LDG-PACK-1-USED T> <TELL "Die Schablone liegt gegen die Maserung, ohne die Kreideline zu überqueren. Die richtige Art von Schlüssel könnte die Kiste sauber öffnen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Eine Flasche Zitrusöl wurde zum Lösen von Scharnierbolzen verwendet. Das Bad zieht den Duft unter das Metall, nicht auf eine Versandmarkierung." CR>)
  (<VERB? OPEN>
   <COND (,LDG-PACK-2-USED <FSET ,LDG-PACK-2-FIX ,OPENBIT> <TELL "Der offene Topf ist noch immer zu scharf, um ihn unter der Nase zu halten." CR>)
         (T <SETG LDG-PACK-2-USED T> <FSET ,LDG-PACK-2-FIX ,OPENBIT> <TELL "Der schärfere Geruch ist genau der, der um den Schlüsselschrank hing. Du kannst jetzt eine Spur, die beim Bewerten hinterlassen wurde, von einer beim Verpacken unterscheiden." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-PACK-2-FIX ,OPENBIT> <FCLEAR ,LDG-PACK-2-FIX ,OPENBIT>
          <TELL "Du schließt " THE ,LDG-PACK-2-FIX "." CR>)
         (T <TELL "Er ist bereits geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Unterlage hält die Kreide am Paket, während ein Prüfer das Gewicht nach vorne neigt, um das andere Ende zu öffnen." CR>)
  (<VERB? PUSH>
   <COND (,LDG-PACK-3-USED <TELL "Die beiden Enden sind noch immer unabhängig voneinander gestützt." CR>)
         (<NOT ,LDG-PACK-1-USED> <TELL "Sieh erst, in welche Richtung die geriffelte Schablone passt, bevor du die Paketunterlage drückst." CR>)
         (T <SETG LDG-PACK-3-USED T> <TELL "Der Druck hebt die Prüfkante, berührt aber die andere Seite der Form nicht. Die Kreide könnte überlebt haben, so wie Ives sie hinterlassen hat." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-3-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Eine Papierform lässt einen Streifen ihrer hölzernen Unterlage sichtbar. Das Nadelöl-Bad liegt südlich und der Wachsmusterraum westlich." CR>
  <COND (,LDG-PACK-6-USED <TELL "Der geöffnete Weg führt nordöstlich zum Ausgabeschalter." CR>)
        (T <TELL "Der Weg nordöstlich zum Ausgabeschalter ist versperrt." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-PACK-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Ein Prüfstempel würde zur ersten Markierung zurückkehren. Eine Versandmarkierung, die mit Kreide gemacht wurde, würde verschmieren, wenn jemand dieses Ende berührt." CR>)
  (<VERB? RUB>
   <COND (,LDG-PACK-4-USED <TELL "Du hinterlässt keinen eigenen Abdruck darin." CR>)
         (T <SETG LDG-PACK-4-USED T> <TELL "Die flache Kante ist warm genug, um einen zweiten Abdruck aufzunehmen — genau deshalb kann die Rosette allein nicht bestimmen, wessen Hand die erste gemacht hat." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Vier Messingsecken wurden bereits herausgeschnitten; sie markieren, wo jemand das Instrument anheben konnte, ohne seine Schale zu falten." CR>)
  (<VERB? MOVE>
   <COND (,LDG-PACK-5-USED <TELL "Die fehlenden Ecken sind sauber geschnitten, nicht gerissen." CR>)
         (T <SETG LDG-PACK-5-USED T> <TELL "Die lange Form bleibt gerade, während die Unterlage loslässt. Eine Hülle könnte eine gefaltete Schale verbergen, ohne vom Flur aus voll auszusehen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die zwei Muster ermöglichen es, die Wirkung gewöhnlichen Hebens zu untersuchen, ohne echte Beweise anzufassen." CR>)
  (<VERB? PUSH>
   <COND (,LDG-PACK-6-USED <TELL "Die Versuchsspuren sind nicht ineinander gelaufen." CR>)
         (<NOT <AND ,LDG-PACK-2-USED ,LDG-PACK-3-USED>> <TELL "Prüfe den Öltopf und passe die Paketunterlage an, bevor du die Spuren der Kiste kopierst." CR>)
         (T <SETG LDG-PACK-6-USED T> <TELL "Du machst einen sauberen Versuch an der Prüfkante. Die orangefarbene Spur liegt an einem Ende; die Kreide bleibt am anderen unberührt." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Leinwand ist innen glatt gewalkt. Alles, was darunter herausgezogen wurde, hätte dunklere Streifen hinterlassen." CR>)
  (<VERB? MOVE>
   <COND (,LDG-PACK-7-USED <TELL "Der alte Riemen kehrt in seine Kerbe zurück." CR>)
         (T <SETG LDG-PACK-7-USED T> <TELL "Die Unterseite hat noch sauberes Garn. Elf Pfund kamen per Hand heraus, nicht durch eine für eine Kiste breite Tür." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das Licht erzeugt den Schatten für genau eine Sache dieser Länge. Form ist Bestätigung und nicht so stark wie das Finden des Instruments." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-PACK-8-USED <TELL "Das Profil hat eine gebogene Kante, die Papier nicht hat." CR>)
         (<NOT ,LDG-PACK-5-USED> <TELL "Finde erst heraus, wie die Filzschale auf dem Packrahmen zusammenfällt, bevor du den Schatten einer Hülle abgleichst." CR>)
         (T <SETG LDG-PACK-8-USED T> <TELL "Das Astrolab würde mit eingeklappstem Ring passen. Ein wirklich flaches Rechnungsbündel würde keinen solch gebogenen Schatten werfen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Jemand goss es absichtlich ohne Schloss, damit Lehrlinge sehen konnten, wie ein Prüfer die hintere Kante öffnet, ohne eine gespaltene Spur zu hinterlassen." CR>)
  (<VERB? MOVE>
   <COND (,LDG-PACK-9-USED <TELL "Die freie Klinke hat die mögliche Methode bewiesen, keinen Namen." CR>)
         (<NOT ,LDG-PACK-6-USED> <TELL "Mache den Kreideversuch, bevor du ein Klicken einer Übungsklinke als Rekonstruktion behandelst." CR>)
         (T <SETG LDG-PACK-9-USED T> <SCORE-UPD 4> <TELL "Mit dem Versuchsbrett in deiner Erinnerung verhält sich der Verschluss eindeutig: Eine versandte Kiste und eine geöffnete Kiste können aus zwei Schritten Entfernung identisch aussehen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Die eingedellte Übungsklinke ist das entfernteste Stück der Werkstatt, das man vom verschlossenen Käfig aus erreichen konnte. Der Weg führt westlich zum Prüffenster." CR>
  <COND (,LDG-PACK-6-USED <TELL "Der geöffnete Weg führt südwestlich zur Doppelform." CR>)
        (T <TELL "Der Weg südwestlich zur Doppelform ist versperrt." CR>)>
  <COND (,LDG-DAWN-8-USED <TELL "Ein offener Durchgang führt nordwestlich zum Abfahrtsbogen." CR>)
        (T <TELL "Der Weg nordwestlich zum Abfahrtsbogen ist versperrt." CR>)>
  <RTRUE>)>>

; The bidders' parlours
<GLOBAL LDG-BID-1-USED <>>
<GLOBAL LDG-BID-2-USED <>>
<GLOBAL LDG-BID-3-USED <>>
<GLOBAL LDG-BID-4-USED <>>
<GLOBAL LDG-BID-5-USED <>>
<GLOBAL LDG-BID-6-USED <>>
<GLOBAL LDG-BID-7-USED <>>
<GLOBAL LDG-BID-8-USED <>>
<GLOBAL LDG-BID-9-USED <>>
<ROUTINE LDG-BID-1-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Reservierungen für Los 8 und Los 10 stehen in Tinte. Die Nummer dazwischen trägt weder ein Gebot noch eine Ausgangsgenehmigung." CR>)
  (<VERB? READ>
   <COND (,LDG-BID-1-USED <TELL "Die offene Zeile bleibt eine Zeile für eine andere Auktion." CR>)
         (T <SETG LDG-BID-1-USED T> <TELL "Los 9 war für einen zukünftigen Verkauf versprochen. Sein gegenwärtiger Wert sollte eine Leerstelle bleiben, egal wer es heute Nacht zurückbrachte." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Gläser blicken nur zur Galerie. Sie könnten jemandem einen Blick auf ein Objekt ermöglichen, ohne dass man wissen kann, wer es später fortgetragen hat." CR>)
  (<VERB? OPEN>
   <COND (,LDG-BID-2-USED <FSET ,LDG-BID-2-FIX ,OPENBIT> <TELL "Du lässt die Gläser offen ruhen, in Richtung dessen, was sie tatsächlich erreichen." CR>)
         (T <SETG LDG-BID-2-USED T> <FSET ,LDG-BID-2-FIX ,OPENBIT> <TELL "Die Hälften schwingen auf, zeigen aber auf die öffentliche Treppe, nicht hinunter zum Käfig. Ein behaupteter Augenzeuge hätte von diesem Stuhl aus die Prüfklinke nicht sehen können." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-BID-2-FIX ,OPENBIT> <FCLEAR ,LDG-BID-2-FIX ,OPENBIT>
          <TELL "Du schließt " THE ,LDG-BID-2-FIX "." CR>)
         (T <TELL "Sie sind bereits geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das Panel faltet sich nach innen, sodass ein Prüfer in der Galerie den Bestätigungsschreibtisch eines privaten Bieters nicht sehen kann." CR>)
  (<VERB? MOVE>
   <COND (,LDG-BID-3-USED <TELL "Die Falten halten den Bestätigungsschreibtisch außer Sicht." CR>)
         (T <SETG LDG-BID-3-USED T> <TELL "Der Bestätigungsbereich ist von jedem Prüferstuhl abgeschirmt. Niemand, der hier saß, hatte guten Grund zu wissen, ob ein Verkauf abgeschlossen wurde." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Du kannst ein Messinginstrument hier ablegen, ohne seine Papiere zu zeigen. Dasselbe Modell könnte zweimal verkauft werden, wenn niemand fragt, welcher Verkauf den Eigentumstitel überträgt." CR>)
  (<VERB? OPEN>
   <COND (,LDG-BID-4-USED <FSET ,LDG-BID-4-FIX ,OPENBIT> <TELL "Das Versprechen ist klein genug, um es unter einer Münze zu verstecken." CR>)
         (T <SETG LDG-BID-4-USED T> <FSET ,LDG-BID-4-FIX ,OPENBIT> <TELL "Unter dem Samt befindet sich ein Bleistiftversprechen. Orr sollte einen wahrscheinlichen Käufer nennen, aber der Eigentumstitel war nicht seiner zu vergeben." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-BID-4-FIX ,OPENBIT> <FCLEAR ,LDG-BID-4-FIX ,OPENBIT>
          <TELL "Du schließt " THE ,LDG-BID-4-FIX "." CR>)
         (T <TELL "Er ist bereits geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-4-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Schwarzer Samt liegt nackt auf einem gefalteten Papierpodest. Der Registraturüberblick liegt unten und die Inspektionslogggia nördlich." CR>
  <COND (,LDG-BID-7-USED <TELL "Der geöffnete Weg führt südwestlich zur Überblick-Rückkehr." CR>)
        (T <TELL "Der Weg südwestlich zur Überblick-Rückkehr ist versperrt." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-BID-5-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Eine Garantie nennt die Personen, die schulden, wenn die Zahlung ausbleibt, nicht die Person, die die Waren vor der Zahlung beanspruchen kann." CR>)
  (<VERB? READ>
   <COND (,LDG-BID-5-USED <TELL "Du behältst die Worte \”nach Zahlung\” im Blick." CR>)
         (<NOT ,LDG-BID-1-USED> <TELL "Die Garantie verspricht Zahlung, aber Zahlung ist nicht dasselbe wie Besitz." CR>)
         (T <SETG LDG-BID-5-USED T> <TELL "Die empfangende Partei hatte das Recht, Los 9 zu inspizieren, es nicht zu nehmen. Die Versuchung war, einen Verlust zu fabrizieren, bevor dieses Papier ein zweites Mal gelesen wurde." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Spalten verzeichnen Anfrage und Genehmigung. Eine einflussreiche Person kann darauf bestehen, dass das dieselbe Eintragung ist, bis eine andere Person sie laut vorliest." CR>)
  (<VERB? RUB>
   <COND (,LDG-BID-6-USED <TELL "Die leere Spalte bleibt leer, wenn du sie zweimal liest." CR>)
         (T <SETG LDG-BID-6-USED T> <TELL "Die erste Kreidelinie zeigt die Anfrage für Los 9; die Genehmigungsspalte ist leer. Diese Abwesenheit ist kein Ersatz für das Nachverfolgen des Schlüssels." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Schließe öffnet sich vom unteren Ende. Die Garantie hat ein Datum; es könnte dir verraten, welche von zwei verschiedenen Kopien echt sein könnte." CR>)
  (<VERB? OPEN>
   <COND (,LDG-BID-7-USED <FSET ,LDG-BID-7-FIX ,OPENBIT> <TELL "Die zwei Klauseln können beide gelesen werden, ohne den Vertrag wieder zu versiegeln." CR>)
         (<NOT ,LDG-BID-5-USED> <TELL "Zwei Kopien existieren. Ohne ein Datum gibt es keine Möglichkeit zu sagen, welche zuerst kam." CR>)
         (T <SETG LDG-BID-7-USED T> <FSET ,LDG-BID-7-FIX ,OPENBIT> <TELL "Die frühere Kopie erlaubt keinen frühzeitigen Besitz. Ein nicht paraphierter Zusatz auf der oberen Kopie könnte jemanden ermutigt haben, der ein Versprechen für eine Quittung hielt." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-BID-7-FIX ,OPENBIT> <FCLEAR ,LDG-BID-7-FIX ,OPENBIT>
          <TELL "Du schließt “ THE ,LDG-BID-7-FIX “." CR>)
         (T <TELL "Sie ist bereits geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Sie ist so groß wie ein Signaturstrich; sie könnte Papier berühren, ohne genug Öl zu halten, um ein Scharnier zu lösen." CR>)
  (<VERB? RUB>
   <COND (,LDG-BID-8-USED <TELL "Der getrocknete Pinsel ist nicht deine Quelle für Orangenöl." CR>)
         (T <SETG LDG-BID-8-USED T> <TELL "Es fühlt sich wie steifes Haar an, nicht wie Stoff. Die Borsten riechen nach grauer Tinte, nicht nach Orangen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-9-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Es listet auf, wer ein vorteilhaftes Motiv hatte. Ein Befund, der allein darauf basiert, würde die meisten im Raum benennen." CR>)
  (<VERB? READ>
   <COND (,LDG-BID-9-USED <TELL "Die Frage des Motivs hat jetzt ihre eigene Zeile, außerhalb der Beweis-Spalten." CR>)
         (<NOT ,LDG-BID-7-USED> <TELL "Lies zuerst beide Vertragskopien. Ein vorteilhaftes Motiv reicht nicht, um zu wissen, was jeder Bieter erwartet hat." CR>)
         (T <SETG LDG-BID-9-USED T> <SCORE-UPD 4> <TELL "Du trennst Motiv von Verwahrung in der Randspalte. Der Vertrag erklärt, warum jemand das Messing wollte; nur der Verbleib des Schlüssels kann es in seine Hand legen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Ein gedämpfter Zeitplan sitzt in einem Filzstreifen, um das Fenster am Klappern gegen die Namen der Auktionatoren zu hindern. Der Weg führt östlich zur Salonsenke." CR>
  <COND (,LDG-BID-7-USED <TELL "Der geöffnete Weg führt nordöstlich zum Auktionator-Ersatzzimmer." CR>)
        (T <TELL "Der Weg nordöstlich zum Auktionator-Ersatzzimmer ist versperrt." CR>)>
  <RTRUE>)>>

; The morning launch annex
<GLOBAL LDG-DAWN-1-USED <>>
<GLOBAL LDG-DAWN-2-USED <>>
<GLOBAL LDG-DAWN-3-USED <>>
<GLOBAL LDG-DAWN-4-USED <>>
<GLOBAL LDG-DAWN-5-USED <>>
<GLOBAL LDG-DAWN-6-USED <>>
<GLOBAL LDG-DAWN-7-USED <>>
<GLOBAL LDG-DAWN-8-USED <>>
<GLOBAL LDG-DAWN-9-USED <>>
<ROUTINE LDG-DAWN-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das Seil ruft eine Schicht vor der Morgendämmerung. Es gibt eine Kerbe, die einem Schreiber erlauben würde, nur eine Seite des Stegs zu läuten." CR>)
  (<VERB? MOVE>
   <COND (,LDG-DAWN-1-USED <TELL "Die eine Antwort stirbt im Schacht oben." CR>)
         (T <SETG LDG-DAWN-1-USED T> <TELL "Eine Seite antwortet; niemand reagiert auf der anderen. Die strittige Lieferung wurde von den Bootsleuten noch nicht anerkannt." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-2-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Eine Naht isoliert streitige Objekte von unterzeichneten Ladungen. Die Glockenkerbe entscheidet, welche Papiere auf die Morgenseite verschoben werden können." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,LDG-DAWN-2-USED <TELL "Nur die unterzeichneten Papiere gehören auf die vordere Schale." CR>)
         (<NOT ,LDG-DAWN-1-USED> <TELL "Prüfe, welche Seite des Bahnhofs auf die Glocke antwortet, bevor du dich auf die Morgenschale verlässt." CR>)
         (T <SETG LDG-DAWN-2-USED T> <TELL "Die strittige Zelle ist leer. Dieses Los kann nicht durch Beschlagnahme der nächsten Lieferung zurückgewonnen werden; jemand muss heute Nacht den Befund erstellen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-2-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Filz teilt die Sortierschale in nasse und trockene Hälften. Der Versandbahnhof liegt westlich und der Sackraum südlich." CR>
  <COND (,LDG-DAWN-8-USED <TELL "Der geöffnete Weg führt nordöstlich zum Abfahrtsbogen." CR>)
        (T <TELL "Der Weg nordöstlich zum Abfahrtsbogen ist versperrt." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-DAWN-3-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Einem Porter zuzuhören beweist nicht, dass er etwas getragen hat. Das nummerierte Leinenband beansprucht, wer einer Ladung zugeteilt wurde, nicht wer sie berührt hat." CR>)
  (<VERB? READ>
   <COND (,LDG-DAWN-3-USED <TELL "Das Leinen ist unter der zugeteilten Ladung gefaltet." CR>)
         (T <SETG LDG-DAWN-3-USED T> <TELL "Ives' Markierung ist auf dem Waagen-Stapel, wo jeder sie sehen konnte. Sein Knoten ist nicht auf der abgehenden Seite und war es nie." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Es gibt einen trockenen Platz zum Stehen, bevor man jemanden im Regen beschuldigt. Das Laternen-Scharnier ist frei von dem Orangenöl, das an den Prüfgeräten verwendet wird." CR>)
  (<VERB? OPEN>
   <COND (,LDG-DAWN-4-USED <FSET ,LDG-DAWN-4-FIX ,OPENBIT> <TELL "Du lässt die Laterne halb zur Treppe geneigt." CR>)
         (T <SETG LDG-DAWN-4-USED T> <FSET ,LDG-DAWN-4-FIX ,OPENBIT> <TELL "Du findest einen winzigen Zufluchtsort aus reflektiertem Licht auf der Stufe. Eine Person könnte hier warten, ohne wie ein Flüchtling aus der Registratur auszusehen." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-DAWN-4-FIX ,OPENBIT> <FCLEAR ,LDG-DAWN-4-FIX ,OPENBIT>
          <TELL "Du schließt " THE ,LDG-DAWN-4-FIX "." CR>)
         (T <TELL "Sie ist bereits geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die helle Etikettenkante ist für eine Lieferung, die tatsächlich nicht akzeptiert wurde. Die Morgenschale legt jede strittige Lieferung auf die Wartenseite." CR>)
  (<VERB? RUB>
   <COND (,LDG-DAWN-5-USED <TELL "Der ungefüllte Platz bedeutet noch immer keine Akzeptanz." CR>)
         (<NOT ,LDG-DAWN-2-USED> <TELL "Prüfe die strittige Zelle der Filzschale, bevor du ein leeres Etikett als unterzeichnete Abfahrt behandelst." CR>)
         (T <SETG LDG-DAWN-5-USED T> <TELL "Du verfolgst den Ausschnitt. Ives gegenüber sollte nach dem Morgengrauen nichts passieren, bevor auf dieser Seite eine echte Akzeptanz eingetragen ist." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-6-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Die letzte abgeschlossene Spalte wurde vor neun Uhr eingetragen. Die leere nächste Spalte lässt es einem Träger nicht zu, eine Anfrage zu fabrizieren." CR>)
  (<VERB? READ>
   <COND (,LDG-DAWN-6-USED <TELL "Die Rückgabezeile wartet auf ein echtes Objekt." CR>)
         (T <SETG LDG-DAWN-6-USED T> <TELL "Der Morgenaufseher hat eine Zeile reserviert, die als Rückgabe in öffentliche Verwahrung markiert ist. Wer auch immer das Los wiederherstellt, kann es einzeichnen, ohne es privat an jemanden zu senden." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Das Wachs ist hinten abgenutzt, wo die Beobachter standen, nicht wo die Lader die Ladungen sehen mussten." CR>)
  (<VERB? RUB>
   <COND (,LDG-DAWN-7-USED <TELL "Das Wachs wird in der Kälte wieder matt." CR>)
         (T <SETG LDG-DAWN-7-USED T> <TELL "Eine Reihe von Fingerkuppen hat die Kante weich gemacht. Nur eine davon war darin geübt, eine Kiste zu heben; die anderen kamen zum Zuschauen, ohne Schuld zu unterzeichnen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Strittige Etiketten und abgeschlossene Quittungen gehen durch separate Öffnungen. Die Schiene und die Bücher zusammen können zeigen, auf welchem Weg ein fehlendes Objekt zurückkommen sollte." CR>)
  (<VERB? MOVE>
   <COND (,LDG-DAWN-8-USED <TELL "Der Rückgabeschlitz bleibt bereit für einen unterzeichneten Befund." CR>)
         (<NOT <AND ,LDG-DAWN-5-USED ,LDG-DAWN-6-USED>> <TELL "Prüfe das leere Versandetikett und das Quittungsbuch, bevor du eine Seite des Verschlusses öffnest." CR>)
         (T <SETG LDG-DAWN-8-USED T> <TELL "Du öffnest die Rückgabeseite, ohne etwas auf den Steg zu entlassen. Was die Anhörung wiedergewinnt, bleibt in öffentlicher Verwahrung, anstatt eine weitere private Forderung zu werden." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Der Fensterladen trennt die Wartehalle vom Morgengang; Bootshände können ein akzeptiertes Los sehen, wenn es bereit ist." CR>)
  (<VERB? OPEN>
   <COND (,LDG-DAWN-9-USED <FSET ,LDG-DAWN-9-FIX ,OPENBIT> <TELL "Der Fensterladen hält halb offen, ohne jemanden aufs Meer zu schicken." CR>)
         (T <SETG LDG-DAWN-9-USED T> <SCORE-UPD 4> <FSET ,LDG-DAWN-9-FIX ,OPENBIT> <TELL "Niemand ruft nach dem Los. Du kehrst zur Anhörung zurück und weißt, dass das Gebäude auf eine bessere Antwort warten kann als die einfachste." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-DAWN-9-FIX ,OPENBIT> <FCLEAR ,LDG-DAWN-9-FIX ,OPENBIT>
          <TELL "Du schließt " THE ,LDG-DAWN-9-FIX "." CR>)
         (T <TELL "Er ist bereits geschlossen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Kaltes Licht zeichnet eine Linie durch den dünnen Morgenfensterladen und berührt das Wasser noch nicht. Der Weg führt südlich zur Wartewende." CR>
  <COND (,LDG-DAWN-8-USED <TELL "Der geöffnete Weg führt südwestlich zum Sortiertisch." CR>)
        (T <TELL "Der Weg südwestlich zum Sortiertisch ist versperrt." CR>)>
  <COND (,LDG-DAWN-8-USED <TELL "Ein offener Durchgang führt südöstlich zum Ausgabeschalter." CR>)
        (T <TELL "Der Weg südöstlich zum Ausgabeschalter ist versperrt." CR>)>
  <RTRUE>)>>

<ROUTINE LDG-ANNEX-HINT ()
 <COND
  (<EQUAL? ,HERE ,LDG-QUAY-1>
   <TELL "Versuche, den gefalteten Tarif zu öffnen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-2>
   <TELL "Versuche, die Versandrinne zu durchsuchen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-3>
   <TELL "Versuche, die nummerierte Vertäuung zu reiben. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-4>
   <TELL "Versuche, die Inspektionsflagge zu ziehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-5>
   <COND (<NOT ,LDG-QUAY-2-USED> <TELL "Folge der Abfertigungsrinne die Kopfsteinrampe hinunter, bevor du einen arbeitenden Kran bewegst." CR>)
         (T <TELL "Versuche, den Kranverschluss zu ziehen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-6>
   <TELL "Versuche, den Gezeitenbolzen zu drehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-7>
   <TELL "Versuche, den Wachstuchvorhang zu ziehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-8>
   <COND (<NOT <AND ,LDG-QUAY-4-USED ,LDG-QUAY-6-USED>> <TELL "Prüfe sowohl die Inspektionsflagge als auch den gestempelten Gezeitenbolzen, bevor du den nicht quittierten Abdruck liest." CR>)
         (T <TELL "Versuche, die Quittungsklammer zu öffnen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-9>
   <TELL "Versuche, die abgenutzte Drehscheibe zu drehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-1>
   <TELL "Versuche, den Stoppring zu berühren. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-2>
   <TELL "Versuche, die Lohnkarte zu drehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-3>
   <TELL "Versuche, die weiße Kreideware zu reiben. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-4>
   <TELL "Versuche, das Faltbuchregal zu öffnen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-5>
   <TELL "Versuche, den Emailledeckel zu öffnen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-6>
   <TELL "Versuche, auf die lose Stiefelplatte zu klopfen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-7>
   <COND (<NOT ,LDG-CREW-2-USED> <TELL "Das Rad indiziert die aktive Seite der Lohnkarte. Drehe die Karte zuerst am Ablöseschreibtisch." CR>)
         (T <TELL "Versuche, das Überstundenrad zu drehen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-8>
   <COND (<NOT ,LDG-CREW-7-USED> <TELL "Ohne die Nummer von " THE ,LDG-CREW-7-FIX " gibt es keine nützliche Beschwerde." CR>)
         (T <TELL "Versuche, das Gewerkschaftsrohr zu öffnen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-9>
   <TELL "Versuche, der Holzpfeife zuzuhören. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-1>
   <TELL "Versuche, den Pendelriegel zu ziehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-2>
   <TELL "Versuche, die Minutenhülse zu berühren. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-3>
   <TELL "Versuche, den Bernsteinrotor aufzuziehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-4>
   <COND (<NOT ,LDG-PULSE-3-USED> <TELL "Der Schläger ist noch nicht geladen. Ziehe den Bernsteinrotor auf den Reglerstufen auf." CR>)
         (T <TELL "Versuche, dem Tonschläger zuzuhören." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-5>
   <COND (<NOT ,LDG-PULSE-4-USED> <TELL "Höre zuerst am Tonpfeifenrohr auf einen echten Puls: Ein unbeweglicher Kamm beweist nur, dass es einen Kamm gibt." CR>)
         (T <TELL "Versuche, den Druckkamm zu drücken." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-6>
   <TELL "Versuche, die Moosdichtung zu berühren. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-7>
   <COND (<NOT ,LDG-PULSE-5-USED> <TELL "Vergleiche die Doppelmarkierung vom Druckkamm, bevor du " THE ,LDG-PULSE-7-FIX " ausrichtest." CR>)
         (T <TELL "Versuche, das Lochband zu durchsuchen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-8>
   <TELL "Versuche, die Stoppscheibe zu drehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-9>
   <COND (<NOT ,LDG-PULSE-7-USED> <TELL "Richte das Lochband zuerst an der geprüften Druckermarkierung aus." CR>)
         (T <TELL "Versuche, den kalibrierten Schieber zu drücken." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-1>
   <TELL "Versuche, das Schließfachformular zu lesen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-2>
   <TELL "Versuche, den Doppeldurchschlag zu drehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-3>
   <TELL "Versuche, die Klausel über Fensterladen zu lesen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-4>
   <TELL "Versuche, das Belüftungsgitter zu öffnen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-5>
   <COND (<NOT ,LDG-FILE-2-USED> <TELL "Prüfe den Doppeldurchschlag, bevor du eine Korrektur an eine Schachtel bindest, die möglicherweise nicht die Kopie enthält." CR>)
         (T <TELL "Versuche, das feine rote Band zu ziehen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-6>
   <COND (<NOT ,LDG-FILE-5-USED> <TELL "Binde die Korrektur im Rotfadenraum an die richtige Kopie, bevor du sie stempelst." CR>)
         (T <TELL "Versuche, den Verschlussstempel zu drücken." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-7>
   <TELL "Versuche, den Schranktally zu reiben. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-8>
   <TELL "Versuche, die leere Namenzeile zu berühren. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-9>
   <COND (<NOT ,LDG-FILE-6-USED> <TELL "Eine rechtmäßige Korrektur braucht einen authentifizierten Eintrag, nicht nur einen Faden. Drücke den Verschlussstempel im Buchbinderzimmer." CR>)
         (T <TELL "Versuche, den ausgehängten Nachtrag zu lesen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-1>
   <TELL "Versuche, die geriffelte Schablone zu drehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-2>
   <TELL "Versuche, den orangenfarbenen Öltopf zu öffnen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-3>
   <COND (<NOT ,LDG-PACK-1-USED> <TELL "Sieh erst, in welche Richtung die geriffelte Schablone passt, bevor du die Paketunterlage drückst." CR>)
         (T <TELL "Versuche, die hölzerne Unterlage zu drücken." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-4>
   <TELL "Versuche, die gepresste Rosette zu berühren. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-5>
   <TELL "Versuche, den Filzspanner zu ziehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-6>
   <COND (<NOT <AND ,LDG-PACK-2-USED ,LDG-PACK-3-USED>> <TELL "Prüfe den Öltopf und passe die Paketunterlage an, bevor du die Spuren der Kiste kopierst." CR>)
         (T <TELL "Versuche, das Versuchsbrett zu drücken." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-7>
   <TELL "Versuche, den Packgurt zu ziehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-8>
   <COND (<NOT ,LDG-PACK-5-USED> <TELL "Finde erst heraus, wie die Filzschale auf dem Packrahmen zusammenfällt, bevor du den Schatten einer Hülle abgleichst." CR>)
         (T <TELL "Versuche, das Messprofil zu drehen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-9>
   <COND (<NOT ,LDG-PACK-6-USED> <TELL "Mache den Kreideversuch, bevor du ein Klicken einer Übungsklinke als Rekonstruktion behandelst." CR>)
         (T <TELL "Versuche, die eingedellte Übungsklinke zu ziehen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-1>
   <TELL "Versuche, die Kupferreservierung zu lesen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-2>
   <TELL "Versuche, die blaue Opernbrille zu öffnen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-3>
   <TELL "Versuche, den Sichtvorhang zu ziehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-4>
   <TELL "Versuche, das Papierpodest zu entfalten. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-5>
   <COND (<NOT ,LDG-BID-1-USED> <TELL "Lies das Reservierungsetikett, bevor du eine Garantie als Beweis einer abgeschlossenen Auktion behandelst." CR>)
         (T <TELL "Versuche, die blaue Garantie zu lesen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-6>
   <TELL "Versuche, die Aufrufstafel zu reiben. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-7>
   <COND (<NOT ,LDG-BID-5-USED> <TELL "Prüfe das Datum auf der blauen Garantie, bevor du entscheidest, welche Kopie zuerst kam." CR>)
         (T <TELL "Versuche, die silberne Schließe zu öffnen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-8>
   <TELL "Versuche, den getrockneten Pinsel zu berühren. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-9>
   <COND (<NOT ,LDG-BID-7-USED> <TELL "Lies zuerst beide Vertragskopien. Ein vorteilhaftes Motiv reicht nicht, um zu wissen, was jeder Bieter erwartet hat." CR>)
         (T <TELL "Versuche, den gedämpften Zeitplan zu lesen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-1>
   <TELL "Versuche, das Morgenglocken-Seil zu ziehen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-2>
   <COND (<NOT ,LDG-DAWN-1-USED> <TELL "Prüfe, welche Seite des Bahnhofs auf die Glocke antwortet, bevor du dich auf die Morgenschale verlässt." CR>)
         (T <TELL "Versuche, die geteilte Schale zu durchsuchen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-3>
   <TELL "Versuche, das Trägerband zu lesen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-4>
   <TELL "Versuche, die verhüllte Laterne zu öffnen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-5>
   <COND (<NOT ,LDG-DAWN-2-USED> <TELL "Prüfe die strittige Zelle der Filzschale, bevor du ein leeres Etikett als unterzeichnete Abfahrt behandelst." CR>)
         (T <TELL "Versuche, das abwesende Versandetikett zu reiben." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-6>
   <TELL "Versuche, das schlichte Quittungsbuch zu lesen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-7>
   <TELL "Versuche, die Talgmarkierung zu berühren. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-8>
   <COND (<NOT <AND ,LDG-DAWN-5-USED ,LDG-DAWN-6-USED>> <TELL "Prüfe das leere Versandetikett und das Quittungsbuch, bevor du eine Seite des doppelten Verschlusses öffnest." CR>)
         (T <TELL "Versuche, den doppelten Verschluss zu ziehen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-9>
   <TELL "Versuche, den Morgenfensterladen zu öffnen. Der Weg ist optional; die ursprüngliche Untersuchung liegt noch offen hinter dir." CR>
   <RTRUE>)
  (T <RFALSE>)>>

<ROUTINE LDG-RETURN-DETAIL ()
 <COND
  (,LDG-DAWN-8-USED <TELL "Venn benutzt den Rückgabeschlitz, den du vorbereitet hast. Das Astrolab bleibt in öffentlicher Verwahrung, während die Anhörung sich schließt." CR CR>)
  (,LDG-CREW-8-USED <TELL "Venn nimmt die Lohnbeschwerde, ohne Ives zu bitten, irgendetwas wegzuzeichnen. Sechs Stunden kehren neben seinem Namen zurück." CR CR>)
  (,LDG-FILE-9-USED <TELL "Der Druck auf Ives bekommt seinen eigenen Nachtrag, auf Papier, das niemand still mit dem Diebstahl-Befund verwechseln kann." CR CR>)
  (,LDG-PULSE-9-USED <TELL "Neben dem wiedergewonnenen Messing platziert Venn den unabhängigen Pulstest. Die Arbeit des Waagenschreibers bleibt im Register." CR CR>)
  (,LDG-PACK-9-USED <TELL "Venn schreibt die Unterscheidung auf, die dein Versuch festgestellt hat: Eine unberührte Versandmarkierung war keine unberührte Kiste." CR CR>)
  (,LDG-BID-9-USED <TELL "Das Motiv bleibt in der Randspalte, wo du es platziert hast. Es setzt keinen Namen eines Bieters unter eine Anschuldigung." CR CR>)
  (,LDG-QUAY-8-USED <TELL "Venn fügt hinzu, dass der Kai Handgepäck ohne Inspektion zuließ, nicht dass jeder, der eine Hülle trug, schuldig war." CR CR>)
  (T <RFALSE>)>>

;"An impression is a real portable corroboration. No amount of guessing at
  the clock or signing the panel will make it evidence without the test."
<GLOBAL LDG-IMPRESSION-MATCHED <>>
<GLOBAL LDG-IMPRESSION-FILED <>>

<SYNTAX COMPARE OBJECT (HELD CARRIED HAVE) WITH OBJECT (ON-GROUND IN-ROOM) = V-LDG-COMPARE>

<ROUTINE V-LDG-COMPARE ()
 <COND
  (<NOT <EQUAL? ,PRSO ,LDG-PULSE-IMPRESSION>> <TELL "Diese zwei Dinge geben dir keine vergleichbaren Markierungen." CR>)
  (<NOT <EQUAL? ,PRSI ,MSCALE>> <TELL "Ein Abdruck aus dem Uhrmacherladen sollte am Waagendrucker überprüft werden, nicht in ein beliebiges Register kopiert werden." CR>)
  (,LDG-IMPRESSION-MATCHED <TELL "Die zwei Pulsmarkierungen passen noch immer zur Doppelkerbe des Waagendruckers." CR>)
  (T <SETG LDG-IMPRESSION-MATCHED T> <SCORE-UPD 3>
   <TELL "Die Doppelkerbe auf dem Abdruck passt zur eigenen Markierung des Waagendruckers. Das bestätigt die Uhrzeit, ohne von der Wanduhr oder Ives' Wort abzuhängen." CR>)>>

<ROUTINE LDG-PULSE-IMPRESSION-F ()
 <COND
  (<VERB? EXAMINE READ> <TELL "Zwei Doppelkerben markieren 11:57 und 12:03. Venn würde wollen, dass dies mit dem Waagendrucker selbst verglichen wird, nicht nur mit einer weiteren Kopie der Zeiten." CR>)
  (<AND <VERB? GIVE> <EQUAL? ,PRSI ,MVENN>>
   <COND (,LDG-IMPRESSION-FILED <TELL "Venn beendet ihren Vergleichshinweis und schiebt den Abdruck zurück in deine Hand." CR>)
         (<NOT ,LDG-IMPRESSION-MATCHED> <TELL "\”Vergleiche ihn mit dem Waagendrucker\”, sagt Venn. \”Ich werde keine weitere ungeprüfte Uhr eintragen.\”" CR>)
         (T <SETG LDG-IMPRESSION-FILED T> <SCORE-UPD 3>
            <TELL "Venn verzeichnet ein unabhängig authentifiziertes Intervall neben dem Gewicht. Sie lässt den Abdruck bei dir, bis jemand das Los selbst unterzeichnen kann." CR>)>)>>

<ROUTINE LDG-CREW-8-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Ein stumpfes Zinnrohr der Gewerkschaft ragt aus der Täfelung hervor. Die Akkordnische liegt nördlich und die Rückkehrstufe oben." CR>
  <COND (,LDG-FILE-6-USED <TELL "Ein offener Durchgang führt südwestlich zur Schiedsrichter-Rückkehr." CR>)
        (T <TELL "Der Weg südwestlich zur Schiedsrichter-Rückkehr ist versperrt." CR>)>
  <RTRUE>)>>

;"Reader choices."
<ROUTINE SUGGEST-ACTIONS ()
 <LDG-SIDE-CHOICES>
 <LDG-CONNECTING-ROUTES>
 <LDG-IMPRESSION-CHOICES>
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
   <CHOICE "scalehouse.3" "Kehre zur Anhörung zurück" "ost" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,RECORDS>
   <CHOICE "records.1" "Lies das Mitternachtsregister" "lies mitternachtsregister" ,CHOICE-INVESTIGATE 99>
   <CHOICE "records.2" "Prüfe, welcher Schlüssel genommen wurde" "untersuche schluesselschrank" ,CHOICE-INVESTIGATE 98>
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

;"Additional choices for open routes and for the objects on them."
<ROUTINE LDG-SIDE-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,VESTIBULE>
   <CHOICE "ldg.annex.quay" "Erkunde die Fährenpassage" "west" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,CLOAKROOM>
   <CHOICE "ldg.annex.crew" "Erkunde den Trockenraum" "ost" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,SCALEHOUSE>
   <CHOICE "ldg.annex.pulse" "Erkunde den Reglerladen" "west" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,RECORDS>
   <CHOICE "ldg.annex.file" "Erkunde die Akteneingangshalle" "ost" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,CAGE>
   <CHOICE "ldg.annex.pack" "Erkunde die Probierbank" "nord" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,REGISTRY>
   <CHOICE "ldg.annex.bid" "Erkunde das Zählfoyer" "nord" ,CHOICE-INVESTIGATE 76>
   <CHOICE "ldg.annex.dawn" "Erkunde den Versandkorridor" "ost" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,LDG-QUAY-1>
   <CHOICE "ldg.quay.1.examine" "Untersuche den gefalteten Tarif" "untersuche tarif" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.1.act" "Öffne den gefalteten Tarif" "öffne tarif" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.1.west" "Geh west zur Kopfsteinrampe" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.1.east" "Geh ost zur Auktionsvorhalle" "ost" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-2>
   <CHOICE "ldg.quay.2.examine" "Untersuche die Abfertigungsrinne" "untersuche rinne" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.2.act" "Durchsuche die Abfertigungsrinne" "durchsuche rinne" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.2.east" "Geh ost zur Fährenpassage" "ost" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.2.down" "Geh hinab zur Treppe zu Liegeplatz Neun" "hinab" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.2.north" "Geh nord zum Öffentlichen Kran" "nord" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-3>
   <CHOICE "ldg.quay.3.examine" "Untersuche die nummerierte Vertäuung" "untersuche vertaeuung" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.3.act" "Reibe die nummerierte Vertäuung" "reibe vertaeuung" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.3.up" "Geh hinauf zur Kopfsteinrampe" "hinauf" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.3.south" "Geh süd zur Kaizollstation" "süd" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-4>
   <CHOICE "ldg.quay.4.examine" "Untersuche die Inspektionsflagge" "untersuche flagge" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.4.act" "Ziehe die Inspektionsflagge" "ziehe flagge" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.4.north" "Geh nord zur Treppe zu Liegeplatz Neun" "nord" ,CHOICE-RETURN 85>
   <COND (,LDG-QUAY-8-USED
   <CHOICE "ldg.quay.4.west" "Geh west zum Hafenausgang" "west" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-QUAY-5>
   <CHOICE "ldg.quay.5.examine" "Untersuche die Krankupplung" "untersuche kupplung" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.5.act" "Ziehe die Krankupplung" "ziehe kupplung" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.5.south" "Geh süd zur Kopfsteinrampe" "süd" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.5.west" "Geh west zum Seewärtsuhr-Pflock" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-6>
   <CHOICE "ldg.quay.6.examine" "Untersuche den Gezeitenbolzen" "untersuche pin" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.6.act" "Drehe den Gezeitenbolzen" "drehe pin" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.6.east" "Geh ost zum Öffentlichen Kran" "ost" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.6.south" "Geh süd zum Regenschutz" "süd" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-7>
   <CHOICE "ldg.quay.7.examine" "Untersuche den Wachstuchvorhang" "untersuche vorhang" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.7.act" "Ziehe den Wachstuchvorhang" "ziehe vorhang" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.7.north" "Geh nord zum Seewärtsuhr-Pflock" "nord" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.7.west" "Geh west zur Kai-Pfütze" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-8>
   <CHOICE "ldg.quay.8.examine" "Untersuche die Quittungsklammer" "untersuche halterung" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.8.act" "Öffne die Quittungsklammer" "öffne halterung" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.8.east" "Geh ost zum Regenschutz" "ost" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.8.down" "Geh hinab zum Hafenausgang" "hinab" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-9>
   <CHOICE "ldg.quay.9.examine" "Untersuche die abgenutzte Drehscheibe" "untersuche drehteller" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.9.act" "Drehe die abgenutzte Drehscheibe" "drehe drehteller" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.9.up" "Geh hinauf zur Kai-Pfütze" "hinauf" ,CHOICE-RETURN 85>
   <COND (,LDG-QUAY-8-USED
   <CHOICE "ldg.quay.9.east" "Geh ost zur Kaizollstation" "ost" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-CREW-1>
   <CHOICE "ldg.crew.1.examine" "Untersuche den Stoppring" "untersuche ring" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.1.act" "Fühle den Stoppring" "berühre ring" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.1.east" "Geh ost zum Ablöseschreibtisch" "ost" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.1.west" "Geh west zur Garderobe" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-2>
   <CHOICE "ldg.crew.2.examine" "Untersuche die Lohnkarte" "untersuche lohnkarte" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.2.act" "Drehe die Lohnkarte" "drehe lohnkarte" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.2.west" "Geh west zum Trockenraum" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.2.down" "Geh hinab zu den Wäschestufen" "hinab" ,CHOICE-RETURN 85>
   <COND (,LDG-CREW-8-USED
   <CHOICE "ldg.crew.2.ne" "Geh nordost zur Rückkehrstufe" "nordost" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-CREW-3>
   <CHOICE "ldg.crew.3.examine" "Untersuche den weißen Kreidestab" "untersuche balken" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.3.act" "Reibe den weißen Kreidestab" "reibe balken" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.3.up" "Geh hinauf zum Ablöseschreibtisch" "hinauf" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.3.east" "Geh ost zum Pausenraum" "ost" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-4>
   <CHOICE "ldg.crew.4.examine" "Untersuche das Faltbuchregal" "untersuche regal" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.4.act" "Öffne das Faltbuchregal" "öffne regal" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.4.west" "Geh west zu den Wäschestufen" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.4.north" "Geh nord zum Glockenfenster" "nord" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.4.east" "Geh ost zur Zeugentür" "ost" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-5>
   <CHOICE "ldg.crew.5.examine" "Untersuche den Emailledeckel" "untersuche deckel" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.5.act" "Öffne den Emailledeckel" "öffne deckel" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.5.south" "Geh süd zum Pausenraum" "süd" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.5.up" "Geh hinauf zur Porterstreppe" "hinauf" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-6>
   <CHOICE "ldg.crew.6.examine" "Untersuche die lose Stiefelplatte" "untersuche stiefelplatte" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.6.act" "Klopfe auf die lose Stiefelplatte" "klopfe an stiefelplatte" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.6.down" "Geh hinab zum Glockenfenster" "hinab" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.6.east" "Geh ost zur Akkordnische" "ost" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-7>
   <CHOICE "ldg.crew.7.examine" "Untersuche das Überstundenrad" "untersuche rad" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.7.act" "Drehe das Überstundenrad" "drehe rad" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.7.west" "Geh west zur Porterstreppe" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.7.south" "Geh süd zur Personalpoststube" "süd" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-8>
   <CHOICE "ldg.crew.8.examine" "Untersuche das Gewerkschaftsrohr" "untersuche rohr" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.8.act" "Öffne das Gewerkschaftsrohr" "öffne rohr" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.8.north" "Geh nord zur Akkordnische" "nord" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.8.up" "Geh hinauf zur Rückkehrstufe" "hinauf" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-9>
   <CHOICE "ldg.crew.9.examine" "Untersuche die Holzpfeife" "untersuche pfeife" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.9.act" "Höre der Holzpfeife zu" "höre pfeife" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.9.down" "Geh hinab zur Personalpoststube" "hinab" ,CHOICE-RETURN 85>
   <COND (,LDG-CREW-8-USED
   <CHOICE "ldg.crew.9.sw" "Geh südwest zum Ablöseschreibtisch" "südwest" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-PULSE-1>
   <CHOICE "ldg.pulse.1.examine" "Untersuche den Pendelriegel" "untersuche haken" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.1.act" "Ziehe den Pendelriegel" "ziehe haken" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.1.west" "Geh west zum Uhrzwinge" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.1.east" "Geh ost zum Waageraum" "ost" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-2>
   <CHOICE "ldg.pulse.2.examine" "Untersuche die Minutenhülse" "untersuche buchse" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.2.act" "Fühle die Minutenhülse" "berühre buchse" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.2.east" "Geh ost zum Reglerladen" "ost" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.2.north" "Geh nord zu den Reglerstufen" "nord" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.2.up" "Geh hinauf zum Tonrohr" "hinauf" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-3>
   <CHOICE "ldg.pulse.3.examine" "Untersuche den Bernsteinrotor" "untersuche rotor" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.3.act" "Ziehe den Bernsteinrotor auf" "drehe rotor" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.3.south" "Geh süd zum Uhrzwinge" "süd" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.3.west" "Geh west zum Pulsbank" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-4>
   <CHOICE "ldg.pulse.4.examine" "Untersuche den Tonschläger" "untersuche hammer" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.4.act" "Höre dem Tonschläger zu" "höre hammer" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.4.down" "Geh hinab zum Uhrzwinge" "hinab" ,CHOICE-RETURN 85>
   <COND (,LDG-PULSE-7-USED
   <CHOICE "ldg.pulse.4.north" "Geh nord zum Prüffenster" "nord" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-PULSE-5>
   <CHOICE "ldg.pulse.5.examine" "Untersuche den Druckkamm" "untersuche kamm" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.5.act" "Drücke den Druckkamm" "drücke kamm" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.5.east" "Geh ost zu den Reglerstufen" "ost" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.5.down" "Geh hinab zur Kabelrückkehr" "hinab" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-6>
   <CHOICE "ldg.pulse.6.examine" "Untersuche die Moosdichtung" "untersuche dichtung" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.6.act" "Fühle die Moosdichtung" "berühre dichtung" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.6.up" "Geh hinauf zur Pulsbank" "hinauf" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.6.north" "Geh nord zur Schreiberpodest" "nord" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-7>
   <CHOICE "ldg.pulse.7.examine" "Untersuche das Lochband" "untersuche streifen" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.7.act" "Durchsuche das Lochband" "durchsuche streifen" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.7.south" "Geh süd zur Kabelrückkehr" "süd" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.7.west" "Geh west zur Ruhezifferblatt" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-8>
   <CHOICE "ldg.pulse.8.examine" "Untersuche das Stoppzifferblatt" "untersuche zifferblatt" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.8.act" "Drehe das Stoppzifferblatt" "drehe zifferblatt" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.8.east" "Geh ost zur Schreiberpodest" "ost" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.8.up" "Geh hinauf zum Prüffenster" "hinauf" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-9>
   <CHOICE "ldg.pulse.9.examine" "Untersuche den kalibrierten Schieber" "untersuche schieber" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.9.act" "Drücke den kalibrierten Schieber" "drücke schieber" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.9.down" "Geh hinab zur Ruhezifferblatt" "hinab" ,CHOICE-RETURN 85>
   <COND (,LDG-PULSE-7-USED
   <CHOICE "ldg.pulse.9.south" "Geh süd zum Tonrohr" "süd" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-FILE-1>
   <CHOICE "ldg.file.1.examine" "Untersuche den Kassettenschein" "untersuche schein" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.1.act" "Lies den Kassettenschein" "lies schein" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.1.east" "Geh ost zum Kopiersitz" "ost" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.1.west" "Geh west zum Aktenraum" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-2>
   <CHOICE "ldg.file.2.examine" "Untersuche das Doppelkohlepapier" "untersuche kohlepapier" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.2.act" "Drehe das Doppelkohlepapier" "drehe kohlepapier" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.2.west" "Geh west zur Akteneingangshalle" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.2.south" "Geh süd zum Mandatsabsatz" "süd" ,CHOICE-RETURN 85>
   <COND (,LDG-FILE-6-USED
   <CHOICE "ldg.file.2.north" "Geh nord zum Schiedsgerichtsrücklauf" "nord" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-FILE-3>
   <CHOICE "ldg.file.3.examine" "Untersuche die Fensterlädenklauel" "untersuche klausel" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.3.act" "Lies die Fensterlädenklauel" "lies klausel" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.3.north" "Geh nord zum Kopiersitz" "nord" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.3.east" "Geh ost zur Kupferlüftung" "ost" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-4>
   <CHOICE "ldg.file.4.examine" "Untersuche das Lüftungsgitter" "untersuche gitter" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.4.act" "Öffne das Lüftungsgitter" "öffne gitter" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.4.west" "Geh west zum Mandatsabsatz" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.4.up" "Geh hinauf zum Rotes-Faden-Zimmer" "hinauf" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-5>
   <CHOICE "ldg.file.5.examine" "Untersuche das feine rote Band" "untersuche band" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.5.act" "Ziehe das feine rote Band" "ziehe band" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.5.down" "Geh hinab zur Kupferlüftung" "hinab" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.5.ne" "Geh nordost zum Binderregal" "nordost" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-6>
   <CHOICE "ldg.file.6.examine" "Untersuche den Klammerstempel" "untersuche stempel" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.6.act" "Drücke den Klammerstempel" "drücke stempel" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.6.sw" "Geh südwest zum Rotes-Faden-Zimmer" "südwest" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.6.down" "Geh hinab zum Fensterbankarchiv" "hinab" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-7>
   <CHOICE "ldg.file.7.examine" "Untersuche das Schrankkonto" "untersuche konto" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.7.act" "Reibe das Schrankkonto" "reibe konto" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.7.up" "Geh hinauf zum Binderregal" "hinauf" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.7.north" "Geh nord zur Verblassten Bank" "nord" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.7.east" "Geh ost zur Kopierluke" "ost" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-8>
   <CHOICE "ldg.file.8.examine" "Untersuche die leere Namenslinie" "untersuche linie" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.8.act" "Fühle die leere Namenslinie" "berühre linie" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.8.south" "Geh süd zum Fensterbankarchiv" "süd" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.8.west" "Geh west zum Schiedsgerichtsrücklauf" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-9>
   <CHOICE "ldg.file.9.examine" "Untersuche den ausgehängten Nachtrag" "untersuche nachtrag" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.9.act" "Lies den ausgehängten Nachtrag" "lies nachtrag" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.9.east" "Geh ost zur Verblassten Bank" "ost" ,CHOICE-RETURN 85>
   <COND (,LDG-FILE-6-USED
   <CHOICE "ldg.file.9.south" "Geh süd zum Kopiersitz" "süd" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-PACK-1>
   <CHOICE "ldg.pack.1.examine" "Untersuche die gerippte Schablone" "untersuche schablone" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.1.act" "Drehe die gerippte Schablone" "drehe schablone" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.1.north" "Geh nord zum Stiftbad" "nord" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.1.south" "Geh süd zum Transitkäfig" "süd" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-2>
   <CHOICE "ldg.pack.2.examine" "Untersuche den orangefarbenen Öltopf" "untersuche oeltopf" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.2.act" "Öffne den orangefarbenen Öltopf" "öffne oeltopf" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.2.south" "Geh süd zur Probierbank" "süd" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.2.north" "Geh nord zum Doppelformular" "nord" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-3>
   <CHOICE "ldg.pack.3.examine" "Untersuche die hölzerne Rückenplatte" "untersuche rueckenplatte" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.3.act" "Drücke die hölzerne Rückenplatte" "drücke rueckenplatte" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.3.south" "Geh süd zum Stiftbad" "süd" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.3.west" "Geh west zum Wachsprobenzimmer" "west" ,CHOICE-RETURN 85>
   <COND (,LDG-PACK-6-USED
   <CHOICE "ldg.pack.3.ne" "Geh nordost zum Freigabeschalter" "nordost" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-PACK-4>
   <CHOICE "ldg.pack.4.examine" "Untersuche die gepresste Rosette" "untersuche rosette" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.4.act" "Fühle die gepresste Rosette" "berühre rosette" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.4.east" "Geh ost zum Doppelformular" "ost" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.4.up" "Geh hinauf zum Verpackungsrahmen" "hinauf" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-5>
   <CHOICE "ldg.pack.5.examine" "Untersuche den Filzspanner" "untersuche spanner" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.5.act" "Ziehe den Filzspanner" "ziehe spanner" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.5.down" "Geh hinab zum Wachsprobenzimmer" "hinab" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.5.ne" "Geh nordost zum Prüftisch" "nordost" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-6>
   <CHOICE "ldg.pack.6.examine" "Untersuche das Versuchsbrett" "untersuche brett" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.6.act" "Drücke das Versuchsbrett" "drücke brett" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.6.sw" "Geh südwest zum Verpackungsrahmen" "südwest" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.6.east" "Geh ost zur Verpackungstreppe" "ost" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-7>
   <CHOICE "ldg.pack.7.examine" "Untersuche den Verpackungsriemen" "untersuche riemen" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.7.act" "Ziehe den Verpackungsriemen" "ziehe riemen" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.7.west" "Geh west zum Prüftisch" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.7.up" "Geh hinauf zum Probierfenster" "hinauf" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-8>
   <CHOICE "ldg.pack.8.examine" "Untersuche das Mesingprofil" "untersuche profil" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.8.act" "Drehe das Mesingprofil" "drehe profil" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.8.down" "Geh hinab zur Verpackungstreppe" "hinab" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.8.east" "Geh ost zum Freigabeschalter" "ost" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-9>
   <CHOICE "ldg.pack.9.examine" "Untersuche das eingedellte Übungsschloss" "untersuche schloss" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.9.act" "Ziehe das eingedellte Übungsschloss" "ziehe schloss" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.9.west" "Geh west zum Probierfenster" "west" ,CHOICE-RETURN 85>
   <COND (,LDG-PACK-6-USED
   <CHOICE "ldg.pack.9.sw" "Geh südwest zum Doppelformular" "südwest" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-BID-1>
   <CHOICE "ldg.bid.1.examine" "Untersuche die kupferne Reservierung" "untersuche reservierung" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.1.act" "Lies die kupferne Reservierung" "lies reservierung" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.1.north" "Geh nord zum Seitensalon" "nord" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.1.south" "Geh süd zur Öffentlichen Registratur" "süd" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-2>
   <CHOICE "ldg.bid.2.examine" "Untersuche das blaue Opernglas" "untersuche opernglas" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.2.act" "Öffne das blaue Opernglas" "öffne opernglas" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.2.south" "Geh süd zum Zählfoyer" "süd" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.2.west" "Geh west zur Registraturaussicht" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-3>
   <CHOICE "ldg.bid.3.examine" "Untersuche den Beobachtungsschirm" "untersuche schirm" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.3.act" "Ziehe den Beobachtungsschirm" "ziehe schirm" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.3.east" "Geh ost zum Seitensalon" "ost" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.3.up" "Geh hinauf zum Auktionatorsreservezimmer" "hinauf" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-4>
   <CHOICE "ldg.bid.4.examine" "Untersuche das Papierredepult" "untersuche redepult" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.4.act" "Öffne das Papierredepult" "öffne redepult" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.4.down" "Geh hinab zur Registraturaussicht" "hinab" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.4.north" "Geh nord zum Prüfabsatz" "nord" ,CHOICE-RETURN 85>
   <COND (,LDG-BID-7-USED
   <CHOICE "ldg.bid.4.sw" "Geh südwest zur Aussichtsrückkehr" "südwest" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-BID-5>
   <CHOICE "ldg.bid.5.examine" "Untersuche die blaue Garantie" "untersuche garantie" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.5.act" "Lies die blaue Garantie" "lies garantie" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.5.south" "Geh süd zum Auktionatorsreservezimmer" "süd" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.5.west" "Geh west zum Schreiberbüro" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-6>
   <CHOICE "ldg.bid.6.examine" "Untersuche die Aufrufstafel" "untersuche stafel" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.6.act" "Reibe die Aufrufstafel" "reibe stafel" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.6.east" "Geh ost zum Prüfabsatz" "ost" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.6.down" "Geh hinab zum Kleinen Vertragszimmer" "hinab" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.6.north" "Geh nord zum Salonwaschbecken" "nord" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-7>
   <CHOICE "ldg.bid.7.examine" "Untersuche die silberne Klamme" "untersuche klamme" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.7.act" "Öffne die silberne Klamme" "öffne klamme" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.7.up" "Geh hinauf zum Schreiberbüro" "hinauf" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-8>
   <CHOICE "ldg.bid.8.examine" "Untersuche den getrockneten Pinsel" "untersuche pinsel" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.8.act" "Fühle den getrockneten Pinsel" "berühre pinsel" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.8.south" "Geh süd zum Schreiberbüro" "süd" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.8.west" "Geh west zur Aussichtsrückkehr" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-9>
   <CHOICE "ldg.bid.9.examine" "Untersuche den gedämpften Stundenplan" "untersuche stundenplan" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.9.act" "Lies den gedämpften Stundenplan" "lies stundenplan" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.9.east" "Geh ost zum Salonwaschbecken" "ost" ,CHOICE-RETURN 85>
   <COND (,LDG-BID-7-USED
   <CHOICE "ldg.bid.9.ne" "Geh nordost zum Auktionatorsreservezimmer" "nordost" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-DAWN-1>
   <CHOICE "ldg.dawn.1.examine" "Untersuche das Morgenglockenseil" "untersuche seil" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.1.act" "Ziehe das Morgenglockenseil" "ziehe seil" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.1.east" "Geh ost zum Sortiertisch" "ost" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.1.west" "Geh west zur Öffentlichen Registratur" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-2>
   <CHOICE "ldg.dawn.2.examine" "Untersuche das geteilte Tablett" "untersuche tablett" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.2.act" "Durchsuche das geteilte Tablett" "durchsuche tablett" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.2.west" "Geh west zum Versandkorridor" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.2.south" "Geh süd zum Sacklager" "süd" ,CHOICE-RETURN 85>
   <COND (,LDG-DAWN-8-USED
   <CHOICE "ldg.dawn.2.ne" "Geh nordost zum Abfahrtsbogen" "nordost" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-DAWN-3>
   <CHOICE "ldg.dawn.3.examine" "Untersuche das Trägerband" "untersuche band" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.3.act" "Lies das Trägerband" "lies band" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.3.north" "Geh nord zum Sortiertisch" "nord" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.3.up" "Geh hinauf zur Beleuchteten Treppe" "hinauf" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-4>
   <CHOICE "ldg.dawn.4.examine" "Untersuche die abgedeckte Laterne" "untersuche laterne" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.4.act" "Öffne die abgedeckte Laterne" "öffne laterne" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.4.down" "Geh hinab zum Sacklager" "hinab" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.4.east" "Geh ost zum Podest leerer Haken" "ost" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-5>
   <CHOICE "ldg.dawn.5.examine" "Untersuche das fehlende Versandschild" "untersuche schild" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.5.act" "Reibe das fehlende Versandschild" "reibe schild" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.5.west" "Geh west zur Beleuchteten Treppe" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.5.south" "Geh süd zu den Vorausregistern" "süd" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-6>
   <CHOICE "ldg.dawn.6.examine" "Untersuche das schlichte Quittungsbuch" "untersuche buch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.6.act" "Lies das schlichte Quittungsbuch" "lies buch" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.6.north" "Geh nord zum Podest leerer Haken" "nord" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.6.up" "Geh hinauf zum Zeugengeländer" "hinauf" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-7>
   <CHOICE "ldg.dawn.7.examine" "Untersuche den Talgstift" "untersuche stift" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.7.act" "Fühle den Talgstift" "berühre stift" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.7.down" "Geh hinab zu den Vorausregistern" "hinab" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.7.west" "Geh west zur Haltekurve" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-8>
   <CHOICE "ldg.dawn.8.examine" "Untersuche den Doppelriegel" "untersuche riegel" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.8.act" "Ziehe den Doppelriegel" "ziehe riegel" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.8.east" "Geh ost zum Zeugengeländer" "ost" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.8.north" "Geh nord zum Abfahrtsbogen" "nord" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-9>
   <CHOICE "ldg.dawn.9.examine" "Untersuche den Morgenrolladen" "untersuche rolladen" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.9.act" "Öffne den Morgenrolladen" "öffne rolladen" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.9.south" "Geh süd zur Haltekurve" "süd" ,CHOICE-RETURN 85>
   <COND (,LDG-DAWN-8-USED
   <CHOICE "ldg.dawn.9.sw" "Geh südwest zum Sortiertisch" "südwest" ,CHOICE-RETURN 85> )>)
 >>

<ROUTINE LDG-IMPRESSION-CHOICES ()
 <COND
  (<AND <IN? ,LDG-PULSE-IMPRESSION ,HERE> <NOT <FSET? ,LDG-PULSE-IMPRESSION ,INVISIBLE>>>
   <CHOICE "ledger.impression.take" "Nimm den losen Pulsabdruck" "nimm abdruck" ,CHOICE-INVESTIGATE 94>)
  (<AND <EQUAL? ,HERE ,SCALEHOUSE> <HELD? ,LDG-PULSE-IMPRESSION> <NOT ,LDG-IMPRESSION-MATCHED>>
   <CHOICE "ledger.impression.compare" "Gleiche die Markierungen am Drucker ab" "vergleiche abdruck mit waage" ,CHOICE-INVESTIGATE 96>)
  (<AND <IN? ,MVENN ,HERE> <HELD? ,LDG-PULSE-IMPRESSION> ,LDG-IMPRESSION-MATCHED <NOT ,LDG-IMPRESSION-FILED>>
   <CHOICE "ledger.impression.file" "Zeige Venn den authentifizierten Abdruck" "gib abdruck schreiberin venn" ,CHOICE-INTERACT 95>)>>

<ROUTINE LDG-CONNECTING-ROUTES ()
 <COND  (<AND <EQUAL? ,HERE ,LDG-DAWN-9> ,LDG-DAWN-8-USED>
   <CHOICE "ldg-dawn-9.through" "Nimm den südöstlichen Durchgang zum Freigabeschalter" "südost" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,LDG-PACK-9> ,LDG-DAWN-8-USED>
   <CHOICE "ldg-pack-9.through" "Nimm den nordwestlichen Durchgang zum Abfahrtsbogen" "nordwest" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,LDG-FILE-9> ,LDG-FILE-6-USED>
   <CHOICE "ldg-file-9.through" "Nimm den nordöstlichen Durchgang zur Personalpoststube" "nordost" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,LDG-CREW-8> ,LDG-FILE-6-USED>
   <CHOICE "ldg-crew-8.through" "Nimm den südwestlichen Durchgang zum Schiedsgerichtsrücklauf" "südwest" ,CHOICE-RETURN 84>)
>>

;"The cuff in the slot belongs to a cover, not the coat in evidence."
<GLOBAL LDG-SAW-CUFF <>>
<GLOBAL LDG-TRIED-RACK <>>
<GLOBAL LDG-IVES-HEARD-COPY <>>

<ROUTINE LDG-WITNESS-NOTICE-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "LÄUFER WARTEN AM SCHLITZ. Wenn du einen Porter vorbeigehen siehst, schreib auf, wer es war. In kleiner Schrift: Nur was du gesehen hast. Eine Stecknadel geht durch das N in Nur." CR>)
       (<VERB? RUB> <TELL "Der Regen hat eine Ecke angehoben. Nur die nasse Unterseite ist noch weiß." CR>)
       (<VERB? TAKE> <TELL "Du lässt die Bekanntmachung dort, wo der nächste Läufer sie lesen könnte." CR>)>>

<ROUTINE LDG-WITNESS-LOOKOUT-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Ellenbogen haben einen Streifen unter dem Sichtschlitz poliert.">
        <COND (<IN? ,LDG-NELL ,HERE>
               <TELL " Nell hat ihren Entwurf beim Schlitz gelassen.">)
              (T <TELL " Nell hat den Streifen frei gelassen, mit dem alten Entwurf daneben liegend.">)>
        <TELL " Die Zeugentür liegt südlich. Östlich dreht sich die Wand, mit Stufen, die dahinter führen." CR>)>>

<ROUTINE LDG-WITNESS-SLOT-F ()
 <COND (<AND <EQUAL? ,HERE ,LDG-SHIFT-STAIR> <VERB? EXAMINE LOOK-INSIDE LOOK-THROUGH>>
        <TELL "Von hinten ist der Schlitz ein schmaler Schnitt oben an einer viel breiteren offenen Bucht. Du kannst Licht sehen, aber nicht, wer sein Gesicht hineingedrückt hat. Um den Boden der Bucht zu erreichen, geh östlich." CR>)
       (<VERB? EXAMINE LOOK-INSIDE LOOK-THROUGH>
        <COND (<FSET? ,LDG-AIRING-ARM ,TOUCHBIT>
               <TELL "Es ist nur eine weiße Naht im Dunkeln. Du könntest auf die Naht schwören und auf nichts, was dahinter stehen könnte." CR>)
              (T <SETG LDG-SAW-CUFF T>
                 <TELL "Ein nasser grauer Ärmel hängt im Lichtstreifen. Er ist gerade weit genug entfernt, dass du die Hand nicht siehst, die du darin erwartet hättest. Unten und oben ist nur Holz." CR>)>)
       (<VERB? LISTEN> <TELL "Die Wand gibt dir das Schaben des Ständers. Für Stimmen hilft sie nicht." CR>)
       (<VERB? LOOK-UNDER RUB> <TELL "Zwei Kerben markieren, wo jemand kleineres als du ihre Ellenbogen aufgestützt hat." CR>)
       (<VERB? OPEN PUSH> <TELL "Es ist ein Loch in Holz geschnitten, kein Fenster. Du könntest die Stufen auf der anderen Seite versuchen." CR>)>>

<ROUTINE LDG-INITIAL-SLIP-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (<IN? ,LDG-NELL ,HERE>
               <TELL "Der Entwurf lautet: ICH SAH DEN PORTER HINAUSGEHEN. Nells Bleistift ist zweimal um SAH gegangen und einmal um PORTER." CR>)
              (T <TELL "Nell hat den Entwurf einmal durchgestrichen, noch lesbar. Am Ende: SIEHE KORREKTUR. Sie hat ihn nicht zerrissen." CR>)>)
       (<VERB? TAKE> <TELL "Es ist ihr Entwurf. Du kannst ihn lesen, aber du kannst ihre Worte nicht mitnehmen, während sie noch darüber entscheidet." CR>)
       (<VERB? RUB> <TELL "Wo der Bleistift zweimal herum ist, ist das Papier fast durchgewetzt." CR>)>>

<ROUTINE LDG-VARNISH-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein einzelner Roststreifen führt von einer Schraube im Rahmen hinunter zu einer Pfütze. Es führt keine Linie aus der Pfütze heraus." CR>)
       (<VERB? RUB> <TELL "Alter Roststaub, körnig statt fettig. Das ist nicht das Orangenöl bei der Kiste." CR>)
       (<VERB? SMELL> <TELL "Nasses Eisen. Das Orange ist die Farbe, nicht der Geruch." CR>)>>

<ROUTINE LDG-WITNESS-RAIL-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein kleineres Geländer wurde unterhalb der alten Schraubenlöcher angebracht. Von daneben kannst du den Schlitz von hinten sehen, aber nicht eine Person, die davor steht." CR>)
       (<VERB? RUB> <TELL "Deine Hand bedeckt das von den Läufern blank geriebene Stück. Es ist nicht breiter als drei deiner Finger." CR>)
       (<VERB? CLIMB-ON CLIMB-FOO> <TELL "Dein Gewicht würde es aus der Wand reißen. Du nimmst die Stufe daneben." CR>)>>

<ROUTINE LDG-AIRING-BAY-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Ein Leinwandmantelbezug hängt an einem Schwingständer">
        <COND (<FSET? ,LDG-AIRING-ARM ,TOUCHBIT> <TELL " an der Wand, frei vom Schlitz.">)
              (T <TELL " direkt hinter dem Schlitz.">)>
        <TELL " Die Schichttreppe liegt westlich, und die Kopierluke ist nördlich." CR>)>>

<ROUTINE LDG-AIRING-ARM-F ()
 <COND (<VERB? EXAMINE LOOK-BEHIND>
        <TELL "Ein einzelner Eisenarm trägt den nassen Bezug. Du kannst ihn flach gegen die Wand drücken oder ihn zurück zum Schlitz ziehen. Im Ärmel ist nichts außer dem Arm." CR>)
       (<AND <VERB? PUSH MOVE SPIN>
             <NOT <EQUAL? <GET ,P-VTBL 0> ,W?PULL ,W?TUG ,W?YANK>>>
        <COND (<FSET? ,LDG-AIRING-ARM ,TOUCHBIT> <TELL "Er ist bereits zurückgefaltet." CR>)
              (T <FSET ,LDG-AIRING-ARM ,TOUCHBIT> <SETG LDG-TRIED-RACK T>
                 <TELL "Du schwingst den Arm flach. Der leere Ärmel macht einen kleinen Abschied, der von der anderen Seite der Wand für eine Welle gelten könnte." CR>)>)
       (<OR <VERB? PULL OPEN>
            <AND <VERB? MOVE> <EQUAL? <GET ,P-VTBL 0> ,W?PULL ,W?TUG ,W?YANK>>>
        <COND (<FSET? ,LDG-AIRING-ARM ,TOUCHBIT>
               <FCLEAR ,LDG-AIRING-ARM ,TOUCHBIT>
               <TELL "Du ziehst den Arm wieder heraus. Der Ärmel hängt im Schlitz, als wäre er gerade zurückgekehrt." CR>)
              (T <TELL "Der Arm ist bereits heraus und lässt den Bezug trocknen." CR>)>)
       (<VERB? RUB SMELL> <TELL "Feuchte Leinwand, kein Mantelwolle. Aus der Nähe würde niemand eines für das andere halten." CR>)
       (<VERB? TAKE> <TELL "Er gehört über die Mäntel des Nachtpersonals. Das Scharnier wird schwingen; er muss nicht abgenommen werden." CR>)>>

<ROUTINE LDG-NELL-F ()
 <COND
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,LDG-WITNESS-SLOT ,LDG-INITIAL-SLIP>>
   <COND (<NOT ,LDG-SAW-CUFF>
          <TELL "»Schau erst mal hindurch«, sagt Nell. »Ich will wissen, welchen Teil du aufgeschrieben hättest.«" CR>
          <COND (<FSET? ,LDG-AIRING-ARM ,TOUCHBIT>
                 <TELL "Sie kniff die Augen zusammen. »Es ist jetzt leer. Kannst du zurücklegen, was dort war?«" CR>)>)
         (<NOT ,LDG-TRIED-RACK>
          <TELL "»Du hast auch einen Ärmel gesehen?« Ihr Bleistift kehrt zum Wort TRÄGER zurück. »Hinter der Wand gibt es einen Weg. Ich konnte von hier keine Hand sehen.«" CR>)
         (T <MOVE ,LDG-NELL ,LDG-COPY-HATCH>
            <MOVE ,LDG-NELL-COPY ,LDG-COPY-LEDGE>
            <FCLEAR ,LDG-NELL-COPY ,INVISIBLE>
            <TELL "»Ein Ärmel kann vorbeigehen, wenn niemand vorbeigeht.« Nell sagt es einmal als Frage und das zweite Mal ohne eine. Sie streicht durch ihren Satz, statt ihn wegzuwischen. »Ich behalte die erste Kopie mit dem Fehler. Wenn ich nur den richtigen Teil lasse, sieht es aus, als hätte ich das andere nie gesagt.« Sie geht mit ihrem Bleistift zur Kopierluke." CR>)>
   <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,LDG-NELL-COPY>>
   <TELL "»Die ist für ihn«, sagt Nell. »Ich würde sie selbst bringen, aber ich glaube, er hatte heute Nacht genug Leute, die er nicht kennt, die nach ihm gesehen haben.«" CR>
   <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<VERB? EXAMINE HELLO TELL>
   <COND (<IN? ,LDG-NELL ,LDG-COPY-HATCH>
          <TELL "Nell steckt ihren Bleistift ins Haar. »Ich werde mich daran erinnern, wie sich das anfühlte«, sagt sie. »Nicht den Fehler. Den Moment davor, als ich dachte, ich wäre sicher.«" CR>)
         (T <TELL "»Sie haben meinen Namen auf die Zeile für Zeugen geschrieben.« Nell drückt beide Ellenbogen in den polierten Streifen. »Es sah sehr schön dort aus. Ich will ihn nicht auf der falschen Zeile.«" CR>)>
   <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<VERB? LISTEN> <TELL "Sie spricht ihren Satz so leise, dass du nur hören kannst, wo sie für Atem innehält." CR>)>>

<ROUTINE LDG-COPY-HATCH-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "An der Kopierluke gibt es ein steinernes Gesims auf der Höhe eines Blattes Papier, nicht eines Gesichts. Das Archiv liegt westlich. Die Lüftungsbucht liegt südlich.">
        <COND (<IN? ,LDG-NELL ,HERE>
               <TELL " Nell steht mit Tinte an der Seite ihrer Hand, wo sie sich abgestützt hat.">)>
        <CRLF>)>>

<ROUTINE LDG-COPY-LEDGE-F ()
 <COND (<AND <EQUAL? ,PRSI ,LDG-COPY-LEDGE> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,LDG-NELL-COPY>
               <MOVE ,LDG-NELL-COPY ,LDG-COPY-LEDGE>
               <TELL "Du legst es flach auf das Kopiergesims. Der kleine Rand hält das Papier über dem Zugwind." CR>)
              (T <TELL "Der Rand des Gesimses ist schmal genug für ein Blatt Papier. Du lässt ihn frei." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "Eine flache Rinne hält Papiere zurück, bevor sie nach innen rutschen. Von hier kannst du eine Kopie erreichen, ohne jemanden zu sehen, der hinter ihr über die Seite gebeugt ist." CR>)
       (<VERB? KNOCK> <TELL "Das Gesims gibt das kurze Klicken eines abgelegten Stifts zurück." CR>)
       (<VERB? RUB> <TELL "Auf beiden Seiten gibt es abgenutzte Stellen, wo jemand ein Blatt hielt und jemand anderes es nahm." CR>)>>

<ROUTINE LDG-NELL-COPY-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Nell hat geschrieben: ICH SAH EINEN GRAUEN ÄRMEL. ICH SAH KEINE HAND UND KEIN GESICHT. Darunter steht ein kleinerer Satz: Es tut mir leid, dass ich deinen Namen für die Worte benutzt habe, die ich nicht hatte." CR>)
       (<AND <VERB? GIVE> <EQUAL? ,PRSI ,MIVES>>
        <LDG-IVES-READ-COPY> <RTRUE>)
       (<AND <VERB? GIVE> <EQUAL? ,PRSI ,MVENN>>
        <TELL "Venn lässt ihren Stift unten. »Die ist an Ives adressiert. Mach daraus kein Beweisstück, das mehr sagt, als sie gesehen hat.« Du behältst die Kopie." CR>
        <RTRUE>)
       (<VERB? RUB LOOK-BEHIND>
        <TELL "Die neue Tinte ist am Punkt durchgesunken, nicht weiter." CR>)>>

<ROUTINE LDG-IVES-READ-COPY ()
 <COND (<NOT <HELD? ,LDG-NELL-COPY>>
        <TELL "Bring ihm ihre eigenen Worte, keine andere Version davon." CR>)
       (,LDG-IVES-HEARD-COPY
        <TELL "»Ich habe es gelesen.« Ives betrachtet das gefaltete Blatt. »Lies die letzte Zeile zweimal.« Du hast die Kopie noch." CR>)
       (T <SETG LDG-IVES-HEARD-COPY T> <SCORE-UPD 1>
          <TELL "Ives legt einen Daumen auf das Papier, damit es sich nicht wellt. »Sie hat meinen Namen aus dem richtigen Satz gelassen und ihn in den richtigen eingetragen.« Er wartet, bis du beide Zeilen auch gelesen hast, dann schiebt er die Kopie zurück." CR>)>>
