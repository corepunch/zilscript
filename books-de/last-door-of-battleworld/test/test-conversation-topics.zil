<INSERT-FILE "books-de/last-door-of-battleworld/last-door-of-battleworld">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "Storm">
 <ASSERT-TEXT "Der Ring hat uns hierhergebracht" <CO-RESUME ,CO "frage Magneto nach dem Wrack">>
 <ASSERT-TEXT "Kang beschießt" <CO-RESUME ,CO "frage Magneto nach Kang">>
 <ASSERT-TEXT "Schildzeichen am Stecker" <CO-RESUME ,CO "frage Magneto nach der Kupferspule">>
 <ASSERT-TEXT "Hör auf die Stimmen" <CO-RESUME ,CO "frage Magneto nach den Hilferufen">>
 <ASSERT-TEXT "ruft jemand um Hilfe" <CO-RESUME ,CO "hör die Hilferufe">>
 <CO-RESUME ,CO "nimm Kupferspule">
 <ASSERT-TEXT "Schildzeichen am Stecker" <CO-RESUME ,CO "zeige Magneto die Kupferspule">>
 <ASSERT "The coil stays in hand" <IN? ,COIL ,WINNER>>
 <ASSERT "Talking leaves the ridge shield off" <NOT ,BW-SHIELD>>
 <CO-RESUME ,CO "n">
 <CO-RESUME ,CO "benutze die Kupferspule mit dem Schildrelais">
 <CO-RESUME ,CO "n">
 <ASSERT "The party reached camp" <EQUAL? ,HERE ,CAMP>>
 <ASSERT-TEXT "Sein Webstuhl" <CO-RESUME ,CO "frage Ms Marvel nach Doom">>
 <ASSERT-TEXT "für Rettungsrufe gedacht" <CO-RESUME ,CO "frage Ms Marvel nach dem Messingfunkfeuer">>
 <ASSERT-TEXT "braucht die Namen" <CO-RESUME ,CO "frage Ms Marvel nach der Besatzung">>
 <ASSERT-TEXT "Lies zuerst die Fahrgasttafel" <CO-RESUME ,CO "sprich mit der Besatzung">>
 <ASSERT-TEXT "Lies zuerst die Fahrgasttafel" <CO-RESUME ,CO "frage die Besatzung nach dem Torhaus">>
 <ASSERT "Talking leaves the passenger board unread" <NOT ,BW-PASSENGERS-READ>>
 <ASSERT "Talking leaves the span rescue pending" <NOT ,EVACUATED>>
>
