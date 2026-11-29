<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "passengers need you" <CO-RESUME ,CO "down">>
 <CO-RESUME ,CO "take rescue strap"><CO-RESUME ,CO "tie strap to rails">
 <CO-RESUME ,CO "rescue passengers"><CO-RESUME ,CO "down">
 <CO-RESUME ,CO "east">
 <ASSERT-NOT-TEXT "A red handwheel is in the recessed hatch" <CO-RESUME ,CO "north">>
 <ASSERT-TEXT "no lid to lift or lower" <CO-RESUME ,CO "open hatch">>
 <ASSERT-TEXT "cot rolls as it is" <CO-RESUME ,CO "close cot">>
 <ASSERT-TEXT "nothing here you can take" <CO-RESUME ,CO "take all">>
 <ASSERT-TEXT "make out three spokes" <CO-RESUME ,CO "examine wheel">>
 <ASSERT-TEXT "mouth of the hatch is too narrow" <CO-RESUME ,CO "take wheel">>
 <ASSERT-TEXT "don't have the red handwheel" <CO-RESUME ,CO "put wheel on cot">>
 <ASSERT "Reaching past an occupied container has no implicit TAKE"
         <IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL> <NOT <FSET? ,MD-ESCAPE-WHEEL ,TAKEBIT>>>
 <ASSERT-TEXT "canvas slowly stops" <CO-RESUME ,CO "sit on cot">>
 <ASSERT "The rescue cot is a real place" <IN? ,WINNER ,MD-RESCUE-COT>>
 <CO-RESUME ,CO "pull foot brake">
 <ASSERT-TEXT "already up" <CO-RESUME ,CO "pull foot brake">>
 <ASSERT-TEXT "while standing on it" <CO-RESUME ,CO "pull cot">>
 <ASSERT-TEXT "down onto the dry boards" <CO-RESUME ,CO "get off cot">>
 <ASSERT-TEXT "clicks down" <CO-RESUME ,CO "push foot brake">>
 <ASSERT-TEXT "already down" <CO-RESUME ,CO "push foot brake">>
 <ASSERT-TEXT "foot brake checks" <CO-RESUME ,CO "pull cot">>
 <CO-RESUME ,CO "pull foot brake">
 <ASSERT-TEXT "old hatch is clear" <CO-RESUME ,CO "pull cot">>
 <CO-RESUME ,CO "take wheel">
 <ASSERT "Clearing the cot makes the same wheel reachable"
         <IN? ,MD-ESCAPE-WHEEL ,WINNER> <NOT <IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>>>
 <ASSERT-TEXT "three old marks" <CO-RESUME ,CO "put wheel in hatch">>
 <ASSERT-TEXT "canvas keeps the water out" <CO-RESUME ,CO "push cot">>
 <ASSERT "Returning the wheel and covering it restores the obstruction"
         <IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL> <IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
         <NOT <FSET? ,MD-ESCAPE-WHEEL ,TAKEBIT>>>
 <CO-RESUME ,CO "west"><CO-RESUME ,CO "north">
 <ASSERT-TEXT "grease card" <CO-RESUME ,CO "southeast">>
 <ASSERT "Southeast is a direction, even when its number equals a pronoun"
         <EQUAL? ,HERE ,MD-PUMP-SHELF>>>
