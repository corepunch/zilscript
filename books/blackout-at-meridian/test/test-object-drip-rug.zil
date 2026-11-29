<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "take rescue strap">
 <CO-RESUME ,CO "tie rescue strap to rails"> <CO-RESUME ,CO "rescue passengers">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "turn inspection lamp"> <CO-RESUME ,CO "pull lever">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "down"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "north">
 <ASSERT-NOT-TEXT "drops a wooden hanger" <CO-RESUME ,CO "north">>
 <ASSERT-TEXT "slotted grille" <CO-RESUME ,CO "look under rug">>
 <ASSERT "Looking under the rug does not lift it" <NOT ,MD-DRIP-RUG-UP> <FSET? ,MD-DRYING-GRILLE ,INVISIBLE>>
 <ASSERT-TEXT "wet prints start to fade" <CO-RESUME ,CO "walk across rug">>
 <ASSERT "Crossing does not leave the ramp" <EQUAL? ,HERE ,MD-X-COAT-RAMP>>
 <ASSERT "The first gossip beat followed an ordinary action" <EQUAL? ,MD-COAT-VOICES 1>>
 <CO-RESUME ,CO "down">
 <ASSERT-NOT-TEXT "Put down the person first" <CO-RESUME ,CO "wait">>
 <ASSERT "The next conversation beat waits for a listener" <EQUAL? ,MD-COAT-VOICES 1>>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "flat and blue" <CO-RESUME ,CO "look under clothesline">>
 <CO-RESUME ,CO "take claim">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "tear straight through" <CO-RESUME ,CO "put claim on clips">>
 <ASSERT "Refusal does not take your ticket" <HELD? ,MD-COAT-CLAIM>>
 <CO-RESUME ,CO "up">
 <CO-RESUME ,CO "put claim on rug">
 <ASSERT-TEXT "off first" <CO-RESUME ,CO "lift rug">>
 <ASSERT "Lifting must not lose something on the rug"
         <NOT ,MD-DRIP-RUG-UP> <IN? ,MD-COAT-CLAIM ,MD-X-RUG>>
 <CO-RESUME ,CO "take claim">
 <ASSERT-TEXT "warm grille" <CO-RESUME ,CO "lift rug">>
 <ASSERT-TEXT "There is no level part" <CO-RESUME ,CO "put claim on rug">>
 <ASSERT-TEXT "ring of damp" <CO-RESUME ,CO "put claim on grille">>
 <ASSERT-TEXT "cover the coat claim" <CO-RESUME ,CO "pull rug">>
 <CO-RESUME ,CO "take claim">
 <CO-RESUME ,CO "wait">
 <ASSERT-NOT-TEXT "RED BUTTON" <CO-RESUME ,CO "read claim">>
 <ASSERT "Removing the claim early cancels the dry" <NOT ,MD-CLAIM-DRY>>
 <CO-RESUME ,CO "put claim on grille">
 <CO-RESUME ,CO "down">
 <ASSERT-NOT-TEXT "ticket crackles" <CO-RESUME ,CO "wait">>
 <ASSERT "Paper dries offstage without a ghost announcement" ,MD-CLAIM-DRY>
 <CO-RESUME ,CO "up">
 <ASSERT-TEXT "RED BUTTON" <CO-RESUME ,CO "read claim">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "someone should get to say" <CO-RESUME ,CO "ask jude about claim">>
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "west">
 <ASSERT-TEXT "facing the queue" <CO-RESUME ,CO "put claim on clips">>
 <ASSERT "An actual ticket was filed, without changing rescue flags"
         <IN? ,MD-COAT-CLAIM ,MD-RETURN-CLIPS> <NOT ,MD-CLEAR>>
 <ASSERT-TEXT "Taken" <CO-RESUME ,CO "take claim">>
 <ASSERT "Taking it back reverses the result" <HELD? ,MD-COAT-CLAIM> <NOT <IN? ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>>>>
