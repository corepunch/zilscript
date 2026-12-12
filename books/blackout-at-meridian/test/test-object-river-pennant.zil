<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <CO-RESUME ,CO "take strap"> <CO-RESUME ,CO "tie strap to rails">
 <CO-RESUME ,CO "rescue tram"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "turn lamp"> <CO-RESUME ,CO "pull lever">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "blue repair" <CO-RESUME ,CO "examine ferry pennant">>
 <CO-RESUME ,CO "take pennant"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "south">
 <ASSERT "The pennant and signal arm meet in Turn Arch"
         <EQUAL? ,HERE ,MD-TURN-ARCH>
         <IN? ,MD-RIVER-PENNANT ,WINNER>>
 <ASSERT-TEXT "wind pulls the white cloth" <CO-RESUME ,CO "put pennant on signal arm">>
 <ASSERT "The signal is a real transfer, not a room flag"
         <IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM> <NOT ,MD-LOW-WALK-OPEN>>
 <CO-RESUME ,CO "wait"> <CO-RESUME ,CO "wait"> <CO-RESUME ,CO "wait">
 <CO-RESUME ,CO "wait"> <CO-RESUME ,CO "wait">
 <ASSERT "The warden arrives and verifies the open route"
         ,MD-LOW-WALK-OPEN <IN? ,MD-NABIL ,MD-TURN-ARCH>
         <IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>>
 <ASSERT-TEXT "It'll stay open" <CO-RESUME ,CO "ask Nabil about gate">>>
