<INSERT-FILE "books/blackwood-horror/blackwood-horror">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "a sewn name: Nell" <CO-RESUME ,CO "pull canvas hood">>
 <ASSERT "The real hood is carried" <IN? ,BH-COVERED-WALK-PROP ,WINNER>>
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "south">
 <ASSERT "Reached the real bell" <EQUAL? ,HERE ,BH-BOUNDARY-BELL>>
 <ASSERT-TEXT "branch brushes the clapper" <CO-RESUME ,CO "look">>
 <ASSERT-NOT-TEXT "child's voice" <CO-RESUME ,CO "listen">>

 ;"ACTION on the indirect object changes actual containment."
 <ASSERT-TEXT "bell can't ring" <CO-RESUME ,CO "put canvas hood on boundary bell">>
 <ASSERT "Hood is in the bell, not still in inventory"
         <IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
         <NOT <HELD? ,BH-COVERED-WALK-PROP>>>
 ;"DESCFCN shows a changed state from the object's current location."
 <ASSERT-TEXT "red lining shows" <CO-RESUME ,CO "look">>
 ;"CONTFCN can block the requested operation despite the object being visible."
 <ASSERT-TEXT "Pull it free" <CO-RESUME ,CO "look under canvas hood">>
 <ASSERT "Trying to inspect did not free the hood"
         <IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>>
 <ASSERT-TEXT "three small knocks" <CO-RESUME ,CO "listen to boundary bell">>

 <CO-RESUME ,CO "north">
 <ASSERT-NOT-TEXT "child's voice" <CO-RESUME ,CO "listen">>
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "You pull the hood free." <CO-RESUME ,CO "take hood">>
 <ASSERT "TAKE falls through the container guard" <IN? ,BH-COVERED-WALK-PROP ,WINNER>>
 <ASSERT-TEXT "name is stitched inside" <CO-RESUME ,CO "look under canvas hood">>
 <ASSERT-TEXT "Two soft ringing strokes" <CO-RESUME ,CO "listen">>
 <ASSERT-NOT-TEXT "red lining shows" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "bell can't ring" <CO-RESUME ,CO "put hood in bell">>
 <ASSERT-TEXT "three small knocks" <CO-RESUME ,CO "listen">>>
