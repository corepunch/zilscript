<INSERT-FILE "books/last-door-of-battleworld/last-door-of-battleworld">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "Storm">
 <ASSERT-TEXT "The ring brought us here" <CO-RESUME ,CO "ask magneto about the wreck">>
 <ASSERT-TEXT "Kang has the path" <CO-RESUME ,CO "ask magneto about Kang">>
 <ASSERT-TEXT "stamped on the plug" <CO-RESUME ,CO "ask magneto about the copper coil">>
 <ASSERT-TEXT "Listen to the voices" <CO-RESUME ,CO "ask magneto about the cries">>
 <ASSERT-TEXT "calls for help" <CO-RESUME ,CO "listen to cries">>
 <CO-RESUME ,CO "take coil">
 <ASSERT-TEXT "shield stamped on the plug" <CO-RESUME ,CO "show coil to Magneto">>
 <ASSERT "The coil stays in hand" <IN? ,COIL ,WINNER>>
 <ASSERT "Talking leaves the ridge shield off" <NOT ,BW-SHIELD>>
 <CO-RESUME ,CO "n">
 <CO-RESUME ,CO "put coil in relay">
 <CO-RESUME ,CO "n">
 <ASSERT "The party reached camp" <EQUAL? ,HERE ,CAMP>>
 <ASSERT-TEXT "His Loom" <CO-RESUME ,CO "ask ms marvel about Doom">>
 <ASSERT-TEXT "for rescue calls" <CO-RESUME ,CO "ask ms marvel about the beacon">>
 <ASSERT-TEXT "needs the names" <CO-RESUME ,CO "ask ms marvel about the dispatch crew">>
 <ASSERT-TEXT "Read the passenger board" <CO-RESUME ,CO "talk to the dispatch crew">>
 <ASSERT-TEXT "Read the passenger board" <CO-RESUME ,CO "ask the crew about the gatehouse">>
 <ASSERT "Talking leaves the passenger board unread" <NOT ,BW-PASSENGERS-READ>>
 <ASSERT "Talking leaves the span rescue pending" <NOT ,EVACUATED>>
>
