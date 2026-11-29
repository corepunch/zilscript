<INSERT-FILE "books/blackwood-horror/blackwood-horror">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "east">
 <ASSERT-NOT-TEXT "palms are flat" <CO-RESUME ,CO "examine drawing">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "would never snag" <CO-RESUME ,CO "feel nailheads">>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "two unhurried strokes" <CO-RESUME ,CO "feel handhold">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "the wall can never let you see both seats" <CO-RESUME ,CO "sit on bench">>
 <ASSERT-TEXT "pad the heel" <CO-RESUME ,CO "listen">>
 <CO-RESUME ,CO "southeast">
 <ASSERT-TEXT "bare iron stop" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "sill is reachable around it" <CO-RESUME ,CO "open partition">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "shakes too hard" <CO-RESUME ,CO "listen">>
 <ASSERT "Inspection never supplies proof or a danger tick here" <NOT ,BH-VISIT-HEARD> <0? ,COLD-EXPOSURE>>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "take clog">
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "The iron stops speaking" <CO-RESUME ,CO "put clog under wooden partition">>
 <ASSERT "Actual cloth takes the weight" <IN? ,BH-VISIT-CLOG ,BH-VISIT-LEAF> <NOT <HELD? ,BH-VISIT-CLOG>>>
 <ASSERT-TEXT "child's clog instead of the iron stop" <CO-RESUME ,CO "look">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "which side of the sill your hand was on" <CO-RESUME ,CO "feel sill">>
 <ASSERT "Tactile observation leaves a durable finding" ,BH-VISIT-HEARD>
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "falls sharply onto the stop" <CO-RESUME ,CO "pull clog">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "shakes too hard" <CO-RESUME ,CO "listen to sill">>
 <ASSERT "Acoustics are reversible; memory is not lost" ,BH-VISIT-HEARD
         <NOT <BH-VISIT-QUIET?>>>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west">
 <ASSERT-TEXT "palms are flat" <CO-RESUME ,CO "read child's drawing">>>
