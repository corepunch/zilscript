<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <CO-RESUME ,CO "north"><CO-RESUME ,CO "take strap"><CO-RESUME ,CO "tie strap to rails">
 <CO-RESUME ,CO "rescue tram"><CO-RESUME ,CO "east"><CO-RESUME ,CO "turn lamp">
 <CO-RESUME ,CO "pull lever"><CO-RESUME ,CO "south"><CO-RESUME ,CO "in">
 <CO-RESUME ,CO "pull travel handle"><CO-RESUME ,CO "wait"><CO-RESUME ,CO "wait">
 <CO-RESUME ,CO "out">
 <ASSERT-TEXT "chalk tube is caught by its cap" <CO-RESUME ,CO "east">>
 <ASSERT "The description follows actual cargo" <IN? ,MD-CHALK-TUBE ,MD-HOIST-NET>>
 <ASSERT-TEXT "Taken" <CO-RESUME ,CO "take chalk tube">>
 <ASSERT-TEXT "an empty pocket in the mesh" <CO-RESUME ,CO "look">>
 <ASSERT-NOT-TEXT "chalk tube is caught by its cap" <CO-RESUME ,CO "look">>
 <ASSERT "Looking did not move the object" <IN? ,MD-CHALK-TUBE ,WINNER>>>
