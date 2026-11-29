<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "take strap">
 <CO-RESUME ,CO "tie strap to rails"> <CO-RESUME ,CO "rescue tram">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "turn lamp"> <CO-RESUME ,CO "pull lever">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "down">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "north"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "take crook"> <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east">
 <ASSERT "First sighting arms a current, with one real pennant"
         ,MD-PENNANT-STARTED <IN? ,MD-RIVER-PENNANT ,MD-RIVER-CHANNEL>>
 <ASSERT-TEXT "different colour" <CO-RESUME ,CO "examine pennant">>
 <ASSERT-TEXT "beyond your reach" <CO-RESUME ,CO "take pennant">>
 <ASSERT-TEXT "catches the mended loop" <CO-RESUME ,CO "pull pennant with crook">>
 <ASSERT "The tool takes the same object" <IN? ,MD-RIVER-PENNANT ,WINNER>>
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "south"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "north">
 <ASSERT "The river cannot move a held pennant" <IN? ,MD-RIVER-PENNANT ,WINNER>>
 <ASSERT-TEXT "Only a pennant" <CO-RESUME ,CO "put crook on signal arm">>
 <ASSERT "The wrong signal does not consume your gear" <IN? ,MD-WILLOW-CROOK ,WINNER> <NOT ,MD-LOW-WALK-OPEN>>
 <CO-RESUME ,CO "put pennant on signal arm">
 <CO-RESUME ,CO "listen"> <CO-RESUME ,CO "examine signal arm">
 <ASSERT-TEXT "latch knocks" <CO-RESUME ,CO "examine turn gate">>
 <ASSERT "The warden physically arrived and the signal stays up"
         ,MD-LOW-WALK-OPEN <IN? ,MD-NABIL ,MD-SIGNAL-APRON> <IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>>
 <CO-RESUME ,CO "north">
 <ASSERT "Gate links real locations" <EQUAL? ,HERE ,MD-TURN-ARCH>>
 <CO-RESUME ,CO "south">
 <ASSERT "Gate is reversible as a route" <EQUAL? ,HERE ,MD-SIGNAL-APRON> <0? ,LAST-ROLL>>>
