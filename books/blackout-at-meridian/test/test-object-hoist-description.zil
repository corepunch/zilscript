<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <CO-RESUME ,CO "take strap"> <CO-RESUME ,CO "tie strap to rails">
 <CO-RESUME ,CO "rescue tram"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "turn lamp"> <CO-RESUME ,CO "pull lever">
 <CO-RESUME ,CO "south">
 <ASSERT "The retained cradle is the room south of relay"
         <EQUAL? ,HERE ,MD-INSPECTION-CRADLE>>
 <ASSERT-TEXT "relay hall to the north" <CO-RESUME ,CO "aim lamp">>
 <ASSERT-TEXT "controls the hoist" <CO-RESUME ,CO "examine cradle">>
 <CO-RESUME ,CO "use cradle">
 <ASSERT-TEXT "drops toward the net" <CO-RESUME ,CO "wait">>
 <ASSERT "The object description can follow moved cargo"
         <IN? ,MD-CHALK-TUBE ,MD-HOIST-NET>>
 <ASSERT-TEXT "tangled in its cap" <CO-RESUME ,CO "examine safety net">>
 <CO-RESUME ,CO "take tube">
 <ASSERT "Taking the described object changes the same location"
         <IN? ,MD-CHALK-TUBE ,WINNER>>
 <ASSERT-TEXT "Nothing is in it now" <CO-RESUME ,CO "examine safety net">>>
