<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "take strap"> <CO-RESUME ,CO "tie strap to rails"> <CO-RESUME ,CO "rescue tram"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "already level" <CO-RESUME ,CO "pull call chain">>
 <CO-RESUME ,CO "in">
 <ASSERT-TEXT "retaining pin in the locker" <CO-RESUME ,CO "ask Salma about keeper">>
 <ASSERT-TEXT "Fingers inside" <CO-RESUME ,CO "pull travel handle">>
 <ASSERT "Departure clears both playable docking gates"
         <NOT ,MD-CAGE-LOW> <NOT ,MD-CAGE-HIGH> <EQUAL? ,HERE ,MD-INSPECTION-CRADLE>>
 <ASSERT-TEXT "Not until one of the sills" <CO-RESUME ,CO "out">>
 <ASSERT-TEXT "drops toward the net" <CO-RESUME ,CO "wait">>
 <ASSERT "Unsecured cargo moves to the real net"
         <IN? ,MD-CHALK-TUBE ,MD-HOIST-NET> <NOT ,MD-CAGE-HIGH>>
 <ASSERT-TEXT "upper sill is level now" <CO-RESUME ,CO "wait">>
 <CO-RESUME ,CO "out"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "tangled by its cap" <CO-RESUME ,CO "search safety net">>
 <CO-RESUME ,CO "take tube"> <CO-RESUME ,CO "north">
 <ASSERT-TEXT "won't have to hang out" <CO-RESUME ,CO "put tube on survey bench">>
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "two painted lines meet" <CO-RESUME ,CO "read sight plate">>
 <CO-RESUME ,CO "down"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "cradle has stopped high" <CO-RESUME ,CO "examine sheave">>
 <CO-RESUME ,CO "up">
 <ASSERT-TEXT "no cradle" <CO-RESUME ,CO "in">>
 <ASSERT-TEXT "latch lifts" <CO-RESUME ,CO "pull call chain">>
 <CO-RESUME ,CO "north">
 <ASSERT-NOT-TEXT "The cradle settles" <CO-RESUME ,CO "wait">>
 <ASSERT "The unoccupied cradle can travel with the player offstage"
         ,MD-CAGE-LOW <NOT ,MD-CAGE-HIGH> <0? ,MD-CAGE-PHASE>>
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "in">
 <ASSERT-TEXT "lower sill is west" <CO-RESUME ,CO "look">>
 <ASSERT "No inspection step changes the relay, chalk keeps its location"
         <NOT ,MD-RELAY> <IN? ,MD-CHALK-TUBE ,MD-INSPECTION-BENCH>>>
