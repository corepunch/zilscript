<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <CO-RESUME ,CO "take strap"> <CO-RESUME ,CO "tie strap to rails">
 <CO-RESUME ,CO "rescue tram"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "turn lamp"> <CO-RESUME ,CO "pull lever">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "west">
 <ASSERT "The compact route reaches the live sorting loft"
         <EQUAL? ,HERE ,MD-SORTING-LOFT>>
 <ASSERT-TEXT "Every hook has two slips" <CO-RESUME ,CO "examine coat hooks">>
 <ASSERT-TEXT "Water blurs the ink" <CO-RESUME ,CO "examine claim">>
 <ASSERT "Examining the paper on the wet boards does not dry it" <NOT ,MD-CLAIM-DRY>>
 <ASSERT-TEXT "peel a wet blue ticket" <CO-RESUME ,CO "take claim">>
 <ASSERT-TEXT "clip would tear the wet paper" <CO-RESUME ,CO "put claim on clips">>
 <ASSERT "A wet claim cannot be filed" <NOT ,MD-CLAIM-DRY>
         <IN? ,MD-COAT-CLAIM ,WINNER>>
 <ASSERT-TEXT "ONE RED BUTTON" <CO-RESUME ,CO "read claim">>
 <ASSERT "Reading dries the actual claim" ,MD-CLAIM-DRY>
 <ASSERT-TEXT "ONE RED BUTTON facing the queue" <CO-RESUME ,CO "put claim on clips">>
 <ASSERT "The filed ticket stays available to the next reader"
         <IN? ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>>>
