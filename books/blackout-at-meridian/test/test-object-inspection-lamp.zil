<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "choose arc">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "take rescue strap">
 <CO-RESUME ,CO "tie strap to rails">
 <ASSERT-TEXT "keeps the carriage" <CO-RESUME ,CO "examine cable">>
 <CO-RESUME ,CO "rescue passengers">
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "inspection lamp" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "each time rain crosses it" <CO-RESUME ,CO "examine inspection lamp">>
 <ASSERT-TEXT "Risk a Reason check" <CO-RESUME ,CO "examine console">>
 <ASSERT-TEXT "fixed to the wall" <CO-RESUME ,CO "take inspection lamp">>
 <ASSERT "Looking and taking do not move the lamp" <NOT ,MD-LAMP-AIMED>>
 <ASSERT-TEXT "red eye follows it" <CO-RESUME ,CO "turn inspection lamp">>
 <ASSERT-TEXT "even when you move" <CO-RESUME ,CO "examine drone">>
 <ASSERT-TEXT "not over the lever" <CO-RESUME ,CO "listen">>
 <ASSERT-NOT-TEXT "Reason check" <CO-RESUME ,CO "examine console">>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "red eye across an oval of light" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "hangs in front of the lever again" <CO-RESUME ,CO "turn inspection lamp">>
 <ASSERT-TEXT "risk a Reason check" <CO-RESUME ,CO "examine console">>
 <ASSERT-TEXT "red eye follows it" <CO-RESUME ,CO "push inspection lamp">>
 <ASSERT-TEXT "settles to the floor without a shot" <CO-RESUME ,CO "pull lever">>
 <ASSERT "A careful diversion opens the same relay with no damage"
         ,MD-RELAY ,DISABLED <EQUAL? <STAT ,HERO ,A-HEALTH> 90>>
 <ASSERT-TEXT "rests motionless" <CO-RESUME ,CO "examine drone">>
 <ASSERT-TEXT "waiting for the city's clearance" <CO-RESUME ,CO "pull lever">>
 <ASSERT "The relay award is granted exactly once" <EQUAL? <STAT ,HERO ,A-KARMA> 80>>
 <CO-RESUME ,CO "west">
 <ASSERT-NOT-TEXT "Two knocks climb" <CO-RESUME ,CO "west">>
 <ASSERT "The same district route opens" <EQUAL? ,HERE ,MD-RIVER-STAIRS>>
 <ASSERT-NOT-TEXT "Two knocks climb" <CO-RESUME ,CO "look">>
 <ASSERT "The optional timer does not print or advance the beat offstage" <0? ,MD-BRIDGE-CALL>>
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "examine cable">
 <ASSERT-TEXT "Two knocks climb" <CO-RESUME ,CO "examine rails">>
 <ASSERT-TEXT "waiting for an answer" <CO-RESUME ,CO "listen to rescue crew">>
 <ASSERT-TEXT "This time you can see him smile" <CO-RESUME ,CO "knock on rails">>
 <ASSERT-NOT-TEXT "you can see him smile" <CO-RESUME ,CO "knock on rails">>
 <CO-RESUME ,CO "west">
 <ASSERT "The handshake is optional and never resets progress" <EQUAL? ,HERE ,MD-RIVER-STAIRS> ,MD-RELAY>>
