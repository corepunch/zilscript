<INSERT-FILE "books/station-minus-one/station-minus-one">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "take puck">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "put puck in cradle"> <CO-RESUME ,CO "push stud"> <CO-RESUME ,CO "take puck">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "down"> <CO-RESUME ,CO "south">
 <ASSERT "The tag starts physically on the hook wall but hidden"
         <IN? ,SN-CLAIM-TAG ,SN-CLAIM-HOOK> <FSET? ,SN-CLAIM-TAG ,INVISIBLE>>
 <ASSERT-TEXT "kept a little brass heel tag" <CO-RESUME ,CO "look under brass hook">>
 <CO-RESUME ,CO "take tag"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north">
 <ASSERT-TEXT "I'll enter the number" <CO-RESUME ,CO "examine porter">>
 <ASSERT-NOT-TEXT "I'll enter the number" <CO-RESUME ,CO "examine porter">>
 <ASSERT-TEXT "Still oily" <CO-RESUME ,CO "show tag to porter">>
 <ASSERT "The first show did not transfer or verify the tag"
         <HELD? ,SN-CLAIM-TAG> <NOT ,SN-CLAIM-TAG-SHOWN>>
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "nothing on it to press" <CO-RESUME ,CO "push pad">>
 <ASSERT-TEXT "doesn't fit it" <CO-RESUME ,CO "put puck on pad">>
 <ASSERT "The unrelated weight is still in hand" <HELD? ,TEST-PUCK>>
 <CO-RESUME ,CO "put tag on pad"> <CO-RESUME ,CO "push pad"> <CO-RESUME ,CO "take tag">
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "hold up the back first" <CO-RESUME ,CO "give tag to porter">>
 <ASSERT-TEXT "only Venn can enter a claim" <CO-RESUME ,CO "put tag in cubby">>
 <ASSERT-TEXT "Two sets of feet" <CO-RESUME ,CO "show tag to Venn">>
 <ASSERT "Seeing remains different from filing" <HELD? ,SN-CLAIM-TAG> ,SN-CLAIM-TAG-SHOWN>
 <ASSERT-TEXT "Two people" <CO-RESUME ,CO "give tag to keeper">>
 <ASSERT "The report is supported by the actual tag" <IN? ,SN-CLAIM-TAG ,SN-CLAIM-CUBBY>
         <EQUAL? ,STATION-END 0>>
 <ASSERT-TEXT "You can change your mind" <CO-RESUME ,CO "take tag">>
 <ASSERT "Withdrawal recovers the original material" <HELD? ,SN-CLAIM-TAG>>>
