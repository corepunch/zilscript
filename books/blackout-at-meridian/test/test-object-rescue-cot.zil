<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <CO-RESUME ,CO "take strap"> <CO-RESUME ,CO "tie strap to rails">
 <CO-RESUME ,CO "rescue tram"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "turn lamp"> <CO-RESUME ,CO "pull lever">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "down"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "red spoke through the frame" <CO-RESUME ,CO "look under cot">>
 <ASSERT-TEXT "foot brake stops it" <CO-RESUME ,CO "push cot">>
 <ASSERT "The brake keeps the cot over the recessed wheel"
         <IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL> <IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
         <NOT <FSET? ,MD-ESCAPE-WHEEL ,TAKEBIT>>>
 <ASSERT-TEXT "ready to roll" <CO-RESUME ,CO "pull foot brake">>
 <ASSERT-TEXT "old hatch is free" <CO-RESUME ,CO "push cot">>
 <ASSERT "Rolling the cot exposes the same handwheel"
         <EQUAL? ,HERE ,MD-HANDWHEEL-ARCH> <IN? ,MD-RESCUE-COT ,MD-HANDWHEEL-ARCH>
         <FSET? ,MD-ESCAPE-WHEEL ,TAKEBIT>>
 <ASSERT-TEXT "square socket" <CO-RESUME ,CO "take red handwheel">>
 <ASSERT-TEXT "fits all four sides" <CO-RESUME ,CO "put red handwheel on square stem">>
 <ASSERT-TEXT "bring them through" <CO-RESUME ,CO "turn square stem">>
 <ASSERT "The optional route opens only after relay clearance"
         ,MD-UNDERBRIDGE-OPEN <IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM>>
 <CO-RESUME ,CO "take red handwheel">
 <CO-RESUME ,CO "put handwheel in equipment hatch">
 <ASSERT "The wheel goes back to its recess" <IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>>
 <ASSERT "Returning the wheel leaves the bar pinned up" ,MD-UNDERBRIDGE-OPEN>>
