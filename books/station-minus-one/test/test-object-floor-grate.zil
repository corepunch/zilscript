<INSERT-FILE "books/station-minus-one/station-minus-one">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <ASSERT-NOT-TEXT "Whoever answered" <CO-RESUME ,CO "turn wire clamp">>
 <ASSERT-NOT-TEXT "contact clicks shut" <CO-RESUME ,CO "walk across wire clamp">>
 <ASSERT "A plausible wrong target doesn't trigger the circuit"
         <EQUAL? ,HERE ,SN-LENGTH> <NOT ,SN-GRATE-LATCHED>>
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "A wire runs from it east" <CO-RESUME ,CO "look under floor grate">>
 <ASSERT "Observing does not trip the contact" <NOT ,SN-GRATE-LATCHED>>
 <ASSERT-TEXT "contact clicks shut" <CO-RESUME ,CO "walk across floor grate">>
 <ASSERT "Crossing changes the circuit, not the room" ,SN-GRATE-LATCHED <EQUAL? ,HERE ,SN-GRATE>>
 <ASSERT-TEXT "contact is still down" <CO-RESUME ,CO "cross grating">>
 <ASSERT-TEXT "Its metal is quiet" <CO-RESUME ,CO "look">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "high note" <CO-RESUME ,CO "listen">>
 <ASSERT-TEXT "Whoever answered waited for you to stop." <CO-RESUME ,CO "turn wire clamp">>
 <ASSERT "The receiver consumes the pulse" <NOT ,SN-GRATE-LATCHED>>
 <ASSERT-NOT-TEXT "Whoever answered" <CO-RESUME ,CO "turn wire clamp">>
 <ASSERT-NOT-TEXT "A single step" <CO-RESUME ,CO "listen to wire clamp">>
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "contact clicks shut" <CO-RESUME ,CO "walk across grating">>>
