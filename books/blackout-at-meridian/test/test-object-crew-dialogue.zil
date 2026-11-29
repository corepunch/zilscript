<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "choose arc">
 <ASSERT-NOT-TEXT "We've got the net" <CO-RESUME ,CO "talk to chief">>
 <ASSERT-TEXT "from the overhead cable to the rails" <CO-RESUME ,CO "north">>
 <ASSERT-TEXT "That cable won't hold for long" <CO-RESUME ,CO "ask rescue crew about tram">>
 <ASSERT-TEXT "Clip the orange strap to that" <CO-RESUME ,CO "ask chief about overhead cable">>
 <ASSERT-TEXT "dry feet to count" <CO-RESUME ,CO "ask chief about relay station">>
 <ASSERT-TEXT "I haven't looked anywhere else tonight" <CO-RESUME ,CO "ask chief about river">>
 <ASSERT "Conversation does not move the world or do the player's work" <EQUAL? ,HERE ,BRIDGE> <NOT ,RESCUED> <NOT <MD-STRAP-TAUT?>>>
 <CO-RESUME ,CO "take rescue strap">
 <CO-RESUME ,CO "tie rescue strap to rails">
 <ASSERT-TEXT "the net comes up square" <CO-RESUME ,CO "tell chief about rescue strap">>
 <CO-RESUME ,CO "rescue passengers">
 <ASSERT-TEXT "a corner of the blanket over a boy's boots" <CO-RESUME ,CO "ask chief about tram">>
 <ASSERT-TEXT "You take the door while it's open" <CO-RESUME ,CO "ask chief about station">>
 <CO-RESUME ,CO "east">
 <ASSERT-NOT-TEXT "a second blanket" <CO-RESUME ,CO "ask chief about relay station">>
 <CO-RESUME ,CO "turn inspection lamp">
 <CO-RESUME ,CO "pull lever">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "My lot can use the river stairs now" <CO-RESUME ,CO "ask chief about station">>
 <ASSERT "Hearing the reaction leaves the bridge route intact" ,RESCUED ,MD-RELAY <EQUAL? ,HERE ,BRIDGE>>
 <CO-RESUME ,CO "west">
 <ASSERT "You can still reach the river stairs" <EQUAL? ,HERE ,MD-RIVER-STAIRS>>>
