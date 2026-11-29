<INSERT-FILE "books/last-broadcast/last-broadcast">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "up">
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "Drip Stair" <CO-RESUME ,CO "look">>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "without its matching mark" <CO-RESUME ,CO "read job board">>
 <ASSERT-TEXT "PROVE RETURN" <CO-RESUME ,CO "examine job board">>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "She watches the paper" <CO-RESUME ,CO "examine pike">>
 <ASSERT-TEXT "From the landing" <CO-RESUME ,CO "ask pike about broadcast">>
 <ASSERT-TEXT "Leave the cutout open first" <CO-RESUME ,CO "ask pike about crank">>
 <ASSERT-TEXT "investigation remains open" <CO-RESUME ,CO "accuse pike">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "The paper is blank" <CO-RESUME ,CO "read paper strip">>
 <ASSERT-TEXT "only your fingernail" <CO-RESUME ,CO "knock on bells">>
 <ASSERT-TEXT "an electromagnet" <CO-RESUME ,CO "examine bells">>
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "ratchet take" <CO-RESUME ,CO "wind crank">>
 <ASSERT-TEXT "won't make it arrive any sooner" <CO-RESUME ,CO "wind crank">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "Its hammer never lifts" <CO-RESUME ,CO "wait">>
 <ASSERT-TEXT "one dot under CRANK" <CO-RESUME ,CO "read paper strip">>
 <ASSERT-NOT-TEXT "hard note" <CO-RESUME ,CO "wait">>
 <CO-RESUME ,CO "northwest">
 <ASSERT-TEXT "leaves a gap" <CO-RESUME ,CO "examine lever">>
 <ASSERT-TEXT "Both copper ends" <CO-RESUME ,CO "close lever">>
 <ASSERT-TEXT "already shut" <CO-RESUME ,CO "close lever">>
 <CO-RESUME ,CO "southeast">
 <ASSERT-TEXT "one dot under CRANK" <CO-RESUME ,CO "read strip">>
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "wind crank">
 <CO-RESUME ,CO "south">
 <ASSERT-NOT-TEXT "Something has answered" <CO-RESUME ,CO "wait">>
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "The bells are still" <CO-RESUME ,CO "listen to bells">>
 <ASSERT-TEXT "two dots" <CO-RESUME ,CO "read strip">>
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "Two marks with it shut" <CO-RESUME ,CO "ask pike about crank">>
 <ASSERT "The optional test leaves all acoustic and case gates alone"
         <NOT <OR ,LB-SOUND ,LB-PROVENANCE ,LB-RUTH-CLEARED ,LB-ROUTE ,LB-RECONSTRUCTED ,LB-WON>>>
>
