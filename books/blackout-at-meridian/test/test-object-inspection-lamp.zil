<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "take rescue strap">
 <CO-RESUME ,CO "tie strap to rails">
 <ASSERT-TEXT "still carries the weight" <CO-RESUME ,CO "examine cable">>
 <CO-RESUME ,CO "rescue passengers">
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "inspection lamp" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "eye follows the light" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "manual bypass lever" <CO-RESUME ,CO "read console">>
 <ASSERT-TEXT "within the sweep" <CO-RESUME ,CO "examine wall">>
 <ASSERT-TEXT "locked from above" <CO-RESUME ,CO "examine gate">>
 <ASSERT-TEXT "onto the bridge" <CO-RESUME ,CO "use console">>
 <ASSERT "The stun puts the reader back on the bridge" <EQUAL? ,HERE ,BRIDGE>>
 <ASSERT-TEXT "across the bridge" <CO-RESUME ,CO "hint">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "guard drone watches" <CO-RESUME ,CO "help">>
 <ASSERT-TEXT "brightest moving" <CO-RESUME ,CO "hint">>
 <ASSERT-TEXT "pivots" <CO-RESUME ,CO "hint">>
 <ASSERT-TEXT "well away from the lever" <CO-RESUME ,CO "hint">>
 <ASSERT-TEXT "hinge" <CO-RESUME ,CO "turn on lamp">>
 <ASSERT-TEXT "hinge" <CO-RESUME ,CO "use lamp on kit">>
 <ASSERT "Mis-aiming leaves the drone on guard" <NOT ,MD-LAMP-AIMED>>
 <ASSERT-TEXT "drone's red eye flicks" <CO-RESUME ,CO "examine inspection lamp">>
 <ASSERT-TEXT "eye flicks each time" <CO-RESUME ,CO "examine console">>
 <ASSERT-TEXT "drone turns with the beam" <CO-RESUME ,CO "take inspection lamp">>
 <ASSERT "Looking and taking do not move the lamp" <NOT ,MD-LAMP-AIMED>>
 <ASSERT-TEXT "red eye follows" <CO-RESUME ,CO "swivel lamp">>
 <CO-RESUME ,CO "turn lamp">
 <ASSERT-TEXT "red eye follows" <CO-RESUME ,CO "shine lamp at drone">>
 <ASSERT-TEXT "Nothing stands" <CO-RESUME ,CO "hint">>
 <ASSERT-TEXT "already on the far wall" <CO-RESUME ,CO "point lamp at far wall">>
 <ASSERT "A second aim preserves the diversion" <MD-DRONE-WATCHING-WALL?>>
 <CO-RESUME ,CO "turn lamp">
 <ASSERT-TEXT "red eye follows" <CO-RESUME ,CO "use lamp on drone">>
 <CO-RESUME ,CO "turn lamp">
 <ASSERT-TEXT "red eye follows" <CO-RESUME ,CO "distract drone with lamp">>
 <CO-RESUME ,CO "turn lamp">
 <ASSERT-TEXT "red eye follows it" <CO-RESUME ,CO "turn inspection lamp">>
 <ASSERT-TEXT "even when you move" <CO-RESUME ,CO "examine drone">>
 <ASSERT-TEXT "not over the lever" <CO-RESUME ,CO "listen">>
 <ASSERT-NOT-TEXT "Reason check" <CO-RESUME ,CO "examine console">>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "guard drone watches the far wall" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "hangs before the lever again" <CO-RESUME ,CO "turn inspection lamp">>
 <ASSERT-TEXT "eye flicks each time" <CO-RESUME ,CO "examine console">>
 <ASSERT-TEXT "red eye follows it" <CO-RESUME ,CO "push inspection lamp">>
 <ASSERT-TEXT "sits down without a shot" <CO-RESUME ,CO "pull lever">>
 <ASSERT "A careful diversion opens the same relay"
         ,MD-RELAY ,DISABLED>
 <ASSERT-TEXT "rests motionless" <CO-RESUME ,CO "examine drone">>
 <ASSERT-TEXT "waiting for city clearance" <CO-RESUME ,CO "pull lever">>
 <ASSERT "The relay is active" ,MD-RELAY>
 <CO-RESUME ,CO "west">
 <ASSERT-NOT-TEXT "Two knocks climb" <CO-RESUME ,CO "west">>
 <ASSERT "The same district route opens" <EQUAL? ,HERE ,MD-FERRY-LANDING>>
 <ASSERT-NOT-TEXT "Two knocks climb" <CO-RESUME ,CO "look">>
 <ASSERT "The optional timer does not print or advance the beat offstage" <0? ,MD-BRIDGE-CALL>>
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "examine cable">
 <ASSERT-TEXT "Two knocks climb" <CO-RESUME ,CO "examine rails">>
 <ASSERT-TEXT "waiting for an answer" <CO-RESUME ,CO "listen to rescue crew">>
 <ASSERT-TEXT "This time you can see him smile" <CO-RESUME ,CO "knock on rails">>
 <ASSERT-NOT-TEXT "you can see him smile" <CO-RESUME ,CO "knock on rails">>
 <CO-RESUME ,CO "west">
 <ASSERT "The handshake is optional and never resets progress" <EQUAL? ,HERE ,MD-FERRY-LANDING> ,MD-RELAY>>
