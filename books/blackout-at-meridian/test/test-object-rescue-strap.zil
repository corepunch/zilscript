<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "choose arc">
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "bright orange rescue strap" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "Pick up" <CO-RESUME ,CO "tie strap to rails">>
 <CO-RESUME ,CO "take rescue strap">
 <ASSERT-TEXT "needs something solid" <CO-RESUME ,CO "tie strap to cable">>
 <ASSERT "Wrong target leaves strap in hand" <IN? ,MD-RESCUE-STRAP ,WINNER>>
 <ASSERT-TEXT "carriage stops swinging" <CO-RESUME ,CO "tie rescue strap to rails">>
 <ASSERT "Only the actual strap position makes the rescue safe" <MD-STRAP-TAUT?> <NOT ,RESCUED>>
 <ASSERT-TEXT "orange strap holds the tram steady" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "already holding" <CO-RESUME ,CO "tie rescue strap to rails">>
 <ASSERT-TEXT "tram swings again" <CO-RESUME ,CO "untie rescue strap">>
 <ASSERT "Undo restores the strap and removes the protection"
         <IN? ,MD-RESCUE-STRAP ,WINNER> <NOT <MD-STRAP-TAUT?>>>
 <ASSERT-TEXT "carriage stops swinging" <CO-RESUME ,CO "attach strap to rails">>
 <ASSERT-NOT-TEXT "check." <CO-RESUME ,CO "rescue passengers">>
 <ASSERT "Prepared rescue succeeds without spending Health" ,RESCUED <EQUAL? <STAT ,HERO ,A-HEALTH> 90>>
 <ASSERT-TEXT "already safe" <CO-RESUME ,CO "rescue passengers">>
 <ASSERT "Karma is paid just once" <EQUAL? <STAT ,HERO ,A-KARMA> 60>>
 <CO-RESUME ,CO "east">
 <ASSERT "Relay opens after rescue" <EQUAL? ,HERE ,RELAY>>>
