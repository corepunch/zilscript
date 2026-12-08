;"Zug-Interrupts und Szenenfolgen."

<ROUTINE MD-BRIDGE-CALL-AVAILABLE? ()
 <AND ,RESCUED ,MD-RELAY <EQUAL? ,HERE ,BRIDGE> <L? ,MD-BRIDGE-CALL 2>>>

<ROUTINE MD-NOTICE-BRIDGE-CALL ()
 <COND (<0? ,MD-BRIDGE-CALL>
        <SETG MD-BRIDGE-CALL 1>
        <TELL "Zwei Klopfer klettern die Schiene von unten herauf. Der Junge im gelben Regenmantel hat seine Knöchel an einem Schienenpfosten. Er wartet und schaut zu dir hinauf" ,PERIOD>)
       (T <TELL "Der Junge hält eine Hand am Schienenpfosten und wartet auf eine Antwort" ,PERIOD>)>>

<ROUTINE I-MD-BRIDGE-CALL ()
 <COND (<AND <MD-BRIDGE-CALL-AVAILABLE?> <0? ,MD-BRIDGE-CALL>>
        <MD-NOTICE-BRIDGE-CALL>)
       (T <RFALSE>)>>

<ROUTINE MD-CITY-ENDING ()
 <TELL "Du wirfst den Umgehungshebel um. Das Relais nimmt die Last." CR>
 <COND (<EQUAL? ,MD-CREW 1>
        <TELL "Die Kliniklichter gehen als erste an. Mara erwischt den Jungen dabei, wie er mit Inez' Team Decken verteilt. Er legt ihr eine um die Schultern, während sie wieder zu zählen beginnt." CR>)
       (T <TELL "Die Marktlichter gehen als erste an. Tomas hält eine Lampe tief, während Inez' Team der Bäckerin hilft, ihren Sauerteigansatz zum Stand zu tragen. Sie schreiben die Namen der ersten Menschen auf, die sie versorgen werden." CR>)>
 <MD-EXTRA-ENDING>
 <COND (<IN? ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
        <TELL "Im Unterstand nimmt ein Mädchen den blauen Mantel, den dein Ticket bezeichnet hat. Sie schiebt den einzelnen roten Knopf durchs Knopfloch und bringt ihn zum Jungen, der gerade noch drinnen wartet, statt draußen im Regen." CR>)>
 <COND (<IN? ,MD-CHALK-TUBE ,MD-INSPECTION-BENCH>
        <TELL "Oben am Hebewerk zieht Salma die Markierung nach, die sie im Dunkeln nicht erreichen konnte. Darunter setzt sie das Datum, damit niemand beim nächsten Sturm rätseln muss, ob sich der Träger heute Nacht bewegt hat." CR>)>
 <COND (<AND <IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
             <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
        <TELL "In der Klinik gibt Mina ihrer kleinen Glocke einen tiefen Ton. Zwei Personen legen ab, was sie gerade tun, und gehen zur Anlegestelle. Niemand läuft. Sie wartet, bis sie sie sehen." CR>)>
 <COND (<AND ,MD-LOW-WALK-OPEN <IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>>
        <TELL "Nabil führt die letzten zwei Personen entlang des Tiefgangs. Eine hält dort inne, wo die Wimpel am Pfeiler klopft. Die andere legt eine Hand in seinen Rücken, bis er sich bewegt." CR>)>
 <COND (,MD-UNDERBRIDGE-OPEN
        <TELL "Unter der Brücke hält ein Junge eine Hand an der unteren Leinenschlaufe, reicht sie an jemand Kleineres weiter, geht dann zurück und findet sie selbst erneut." CR>)>
 <TELL "Vom Höhenbereich antworten sich die beiden Dächer ein letztes Mal. Die ganze Skyline kehrt Fenster für Fenster zurück." CR CR>>

<ROUTINE MSG-TRAM-RESCUED-NOW ()
 <TELL "Du stabilisierst " THE ,TRAM " und lässt die Passagiere einzeln in das Netz " THE ,CREW " hinunter. Der Letzte von ihnen, ein Junge im gelben Regenmantel, hält deine Hand, bis beide Stiefel auf dem Boden sind. Dann klopft er zweimal auf deinen Handschuh." CR>
 <TELL "Der Weg " DIR ,P?EAST " zur " THE ,STATION " ist offen." CR>
 <RTRUE>>

<ROUTINE MSG-CONSOLE-WIN ()
 <TELL "Auf der Brücke zeigt der Junge im gelben Regenmantel auf das erste erleuchtete Fenster, und das Rettungsteam jubelt." CR CR
       "Dein Funk knistert. »Leitstelle an die Brücke. Wir sehen die Lichter.«" CR CR
       "DAS ENDE: DIE LICHTER VON MERIDIAN" CR CR>>

<ROUTINE MD-ARM-COAT-VOICES ()
 <COND (<L? ,MD-COAT-VOICES 2>
        <ENABLE <QUEUE I-MD-COAT-VOICES 3>>)>>

<ROUTINE I-MD-COAT-VOICES ()
 ;"A local exchange pauses if nobody can hear it, and resumes on return."
 <COND (<OR <NOT <EQUAL? ,HERE ,MD-SORTING-LOFT ,MD-X-COAT-RAMP>>
            <G=? ,MD-COAT-VOICES 2>>
        <DISABLE <INT I-MD-COAT-VOICES>> <RFALSE>)>
 <SETG MD-COAT-VOICES <+ ,MD-COAT-VOICES 1>>
 <COND (<EQUAL? ,MD-COAT-VOICES 1>
        <TELL CR "Jemand lässt in " THE ,MD-SORTING-LOFT " einen Holzbügel fallen. »Ein blauer Mantel, mit einem roten Knopf«, sagt ein Mädchen. Jude schiebt den Bügel über den Tisch. »Ich kann einen Mantel als verloren verzeichnen. Was trage ich ein, wenn die Person zurückkommt?«" CR>
        <QUEUE I-MD-COAT-VOICES 3>)
       (T
        <TELL CR "Das Mädchen ist jetzt nah genug, dass du ihre Schritte hörst. »Schreib zuerst die Person auf.« Es folgt eine Pause, dann das Kratzen von Judes Bleistift." CR>
        <DISABLE <INT I-MD-COAT-VOICES>>)>
 <RTRUE>>

<ROUTINE MD-ARM-CLAIM-DRY ()
 <COND (<NOT ,MD-CLAIM-DRY> <ENABLE <QUEUE I-MD-CLAIM-DRY 4>>)>>

<ROUTINE I-MD-CLAIM-DRY ()
 ;"Heat continues offstage, but stopped heat never dries a ticket."
 <COND (<OR ,MD-CLAIM-DRY <NOT ,MD-DRIP-RUG-UP>
            <NOT <IN? ,MD-COAT-CLAIM ,MD-DRYING-GRILLE>>>
        <DISABLE <INT I-MD-CLAIM-DRY>> <RFALSE>)>
 <SETG MD-CLAIM-DRY T>
 <DISABLE <INT I-MD-CLAIM-DRY>>
 <COND (<EQUAL? ,HERE ,MD-X-COAT-RAMP>
        <TELL CR "Das Ticket knistert einmal. Der feuchte Fleck hebt sich und lässt zwei lesbare Wörter zurück." CR>
        <RTRUE>)
       (T <RFALSE>)>>

<ROUTINE MD-HOIST-START (HIGH)
 <SETG MD-CAGE-DEST-HIGH .HIGH>
 <SETG MD-CAGE-LOW <>>
 <SETG MD-CAGE-HIGH <>>
 <SETG MD-CAGE-PHASE 1>
 <ENABLE <QUEUE I-MD-INSPECTION-CRADLE 3>>
 <RTRUE>>

<ROUTINE I-MD-INSPECTION-CRADLE ()
 <COND (<EQUAL? ,MD-CAGE-PHASE 1>
        <SETG MD-CAGE-PHASE 2>
        <QUEUE I-MD-INSPECTION-CRADLE 3>
        <COND (<AND <IN? ,MD-CHALK-TUBE ,MD-TOOL-CUP>
                    <NOT <IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>>>
               <MOVE ,MD-CHALK-TUBE ,MD-HOIST-NET>
               <COND (<EQUAL? ,HERE ,MD-INSPECTION-CRADLE>
                      <TELL CR "Salma will die Kreidestange auffangen und überlegt es sich anders, die Hand außerhalb des Käfigs auszustrecken. Sie fällt zum Netz hin." CR> <RTRUE>)
                     (<EQUAL? ,HERE ,MD-BEAM-WALK ,MD-SIGNAL-BALCONY>
                      <TELL CR "Etwas Kleines landet im Sicherheitsnetz, statt den ganzen Weg zum Fluss hinunterzufallen." CR> <RTRUE>)>)
              (<EQUAL? ,HERE ,MD-INSPECTION-CRADLE>
               <COND (<IN? ,MD-CHALK-TUBE ,MD-TOOL-CUP>
                      <TELL CR "Der Träger fasst die Gondel für einen halben Atemzug. Salma prüft den Halter mit einem Finger. Die Stange bleibt." CR>)
                     (T
                      <TELL CR "An der Kurve stützt Salma ihre Handfläche gegen die Schiene. Sie wartet, um zu sprechen, bis das Summen aufhört." CR>)>
               <RTRUE>)>
        <RFALSE>)
       (<EQUAL? ,MD-CAGE-PHASE 2>
        <SETG MD-CAGE-PHASE 0>
        <SETG MD-CAGE-HIGH ,MD-CAGE-DEST-HIGH>
        <SETG MD-CAGE-LOW <NOT ,MD-CAGE-DEST-HIGH>>
        <DISABLE <INT I-MD-INSPECTION-CRADLE>>
        <COND (<OR <EQUAL? ,HERE ,MD-INSPECTION-CRADLE>
                   <AND ,MD-CAGE-HIGH <EQUAL? ,HERE ,MD-CRADLE-HEAD ,MD-SIGHT-SHELF>>
                   <AND ,MD-CAGE-LOW <EQUAL? ,HERE ,MD-CRADLE-FOOT ,MD-CABLE-WELL>>>
               <TELL CR "Die Gondel kommt zur Ruhe. »Achte auf den Spalt«, sagt Salma und legt zwei Finger über die Fuge.">
               <COND (,MD-CAGE-HIGH <TELL " Die obere Schwelle ist jetzt ebenerdig.">)
                     (T <TELL " Die untere Schwelle ist jetzt ebenerdig.">)>
               <CRLF> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE MD-NOTICE-PRACTICE-BELL ()
 <COND (<AND <NOT ,MD-BELL-NOTICED> <EQUAL? ,HERE ,MD-BELL-BENCH>>
        <SETG MD-BELL-NOTICED T>
        <ENABLE <QUEUE I-MD-EDDA-ROUND 4>>)>>

<ROUTINE I-MD-EDDA-ROUND ()
 <DISABLE <INT I-MD-EDDA-ROUND>>
 <COND (<NOT <IN? ,MD-EDDA ,MD-BELL-BENCH>> <RFALSE>)>
 <MOVE ,MD-EDDA ,MD-REHEARSAL-TURN>
 <COND (<EQUAL? ,HERE ,MD-BELL-BENCH ,MD-RAMP-GALLERY>
        <TELL CR "Edda testet die Rampe mit der flachen Seite ihres Stiefels. »Ich warte beim Vorhang. Wenn du einen Ton findest, den wir ertragen, probiere ihn dort.« Sie nimmt die Kurve langsam und lässt die Bank leer." CR>
        <RTRUE>)
       (T <RFALSE>)>>

<ROUTINE MD-START-DRIFT ()
 <COND (<AND <NOT ,MD-PENNANT-STARTED> <IN? ,MD-RIVER-PENNANT ,MD-RIVER-CHANNEL>>
        <SETG MD-PENNANT-STARTED T>
        <ENABLE <QUEUE I-MD-PENNANT-DRIFT 5>>)>>

<ROUTINE I-MD-PENNANT-DRIFT ()
 <COND (<IN? ,MD-RIVER-PENNANT ,MD-RIVER-CHANNEL>
        <MOVE ,MD-RIVER-PENNANT ,MD-EDDY-VIEW>
        <QUEUE I-MD-PENNANT-DRIFT 5>
        <COND (<EQUAL? ,HERE ,MD-REACH-GALLERY>
               <TELL CR "Eine nasse Ecke der weißen Wimpel löst sich. Ein kleiner Ruck der Strömung trägt sie unter die Wand, in Richtung des Gegenbeckens." CR> <RTRUE>)
              (<EQUAL? ,HERE ,MD-COUNTERPOOL>
               <TELL CR "Die weiße Wimpel kommt um die Ecke, Spitze zuerst, und dreht sich im Gegenbecken." CR> <RTRUE>)>
        <RFALSE>)
       (<IN? ,MD-RIVER-PENNANT ,MD-EDDY-VIEW>
        <MOVE ,MD-RIVER-PENNANT ,MD-SILT-BASKET>
        <DISABLE <INT I-MD-PENNANT-DRIFT>>
        <COND (<EQUAL? ,HERE ,MD-COUNTERPOOL>
               <TELL CR "Die kleine Strömung lässt los. Der Stoff geht durch den Ausfluss zum Drahtkorb am Pfeiler." CR> <RTRUE>)
              (<EQUAL? ,HERE ,MD-BASKET-PIER>
               <TELL CR "Wasser kratzt am Boden des Drahtkorbs. Als das Wasser abfließt, bleibt etwas Weißes zurück." CR> <RTRUE>)>
        <RFALSE>)>
 <DISABLE <INT I-MD-PENNANT-DRIFT>>
 <RFALSE>>

<ROUTINE MD-ARM-LOW-WALK ()
 <COND (<NOT ,MD-LOW-WALK-OPEN>
        <ENABLE <QUEUE I-MD-LOW-WALK 4>>)>>

<ROUTINE I-MD-LOW-WALK ()
 <DISABLE <INT I-MD-LOW-WALK>>
 <COND (<OR ,MD-LOW-WALK-OPEN <NOT <IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>>> <RFALSE>)>
 <SETG MD-LOW-WALK-OPEN T>
 <SCORE-UPD 2>
 <MOVE ,MD-NABIL ,MD-SIGNAL-APRON>
 <COND (<EQUAL? ,HERE ,MD-SIGNAL-APRON ,MD-TURN-ARCH>
        <TELL CR "Nabil sieht die weiße Wimpel am Pfeilerstein vorbeiziehen. Der Riegel klopft gegen den Bogen. Er kommt durch das Drehtor, geht es einmal ab und lässt es offen." CR> <RTRUE>)
       (T <RFALSE>)>>

<ROUTINE MD-DISPATCH-CREW (ROUTE)
 <SETG MD-CREW .ROUTE>
 <SETG MD-CREW-PHASE 0>
 <ENABLE <QUEUE I-MD-CREW-WALK 2>>>

<ROUTINE I-MD-CREW-WALK ()
 <COND (<0? ,MD-CREW-PHASE>
        <SETG MD-CREW-PHASE 1>
        <MOVE ,MD-DECKHAND ,MD-FOOTWAY>
        <QUEUE I-MD-CREW-WALK 2>
        <COND (<EQUAL? ,HERE ,MD-QUAY ,MD-FOOTWAY>
               <TELL CR "Das letzte Paar Stiefel verlässt den Kai. Inez geht an der Spitze, der weißen Seite des Umleitungsschilds folgend." CR> <RTRUE>)>
        <RFALSE>)
       (<EQUAL? ,MD-CREW-PHASE 1>
        <SETG MD-CREW-PHASE 2>
        <MOVE ,MD-DECKHAND ,MD-TRIAGE>
        <QUEUE I-MD-CREW-WALK 1>
        <COND (<EQUAL? ,HERE ,MD-FOOTWAY ,MD-TRIAGE>
               <TELL CR "Ein nasser Ärmel streift das Einsatzschild. Inez prüft, ob das letzte Mitglied des Teams die Kreuzung erreicht hat, bevor sie ">
               <COND (<EQUAL? ,MD-CREW 1> <TELL "nördlich">) (T <TELL "westlich">)>
               <TELL " zeigt" ,PERIOD> <RTRUE>)>
        <RFALSE>)
       (<EQUAL? ,MD-CREW-PHASE 2>
        <SETG MD-CREW-PHASE 3>
        <DISABLE <INT I-MD-CREW-WALK>>
        <COND (<EQUAL? ,MD-CREW 1>
               <MOVE ,MD-DECKHAND ,MD-AMBULANCE-BAY>
               <COND (<EQUAL? ,HERE ,MD-AMBULANCE-BAY ,MD-TRIAGE>
                      <TELL CR "Vom Wartehof ein sauberer Klopfer auf den Rampengeländer. Das Team hat die Klinik erreicht." CR> <RTRUE>)>)
              (T <MOVE ,MD-DECKHAND ,MD-SERVICE-COURT>
                 <COND (<EQUAL? ,HERE ,MD-SERVICE-COURT ,MD-MARKET-ARCADE ,MD-TRIAGE>
                        <TELL CR "Ein Scharren kommt von den Marktstufen. Inez hat ein Stück unterhalb des beladenen Karrens angehalten, um den Boden zu prüfen." CR> <RTRUE>)>)>)>
 <RFALSE>>
