<INSERT-FILE "books/house-of-the-ebb/house-of-the-ebb">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "northeast">
 <ASSERT-TEXT "TURN and LOOK AGAIN" <CO-RESUME ,CO "look under model">>
 <CO-RESUME ,CO "take practice card">
 <CO-RESUME ,CO "southwest">
 <ASSERT-TEXT "both ways" <CO-RESUME ,CO "show card to Kit">>
 <ASSERT "Showing the card with no experience neither gives the card away nor resolves the memory"
         <HELD? ,EBB-SIGHT-CARD> <NOT ,EBB-SIGHT-SHARED>>
 <CO-RESUME ,CO "northeast"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "need a card" <CO-RESUME ,CO "look through hood">>
 <ASSERT "Empty hood has no observation" <NOT ,EBB-SIGHT-SAW-NORMAL> <NOT ,EBB-SIGHT-SAW-REFLECTION>>
 <CO-RESUME ,CO "put card in hood">
 <ASSERT-TEXT "far point stays" <CO-RESUME ,CO "look through hood">>
 <CO-RESUME ,CO "turn pivot flap">
 <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "close canvas screen">
 <ASSERT-TEXT "holding back light" <CO-RESUME ,CO "examine sight window">>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "only the weaving" <CO-RESUME ,CO "look into viewer">>
 <ASSERT "The other room's screen changes optics without resetting the pivot"
         ,EBB-SIGHT-INWARD <NOT ,EBB-SIGHT-SAW-REFLECTION>>
 <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "open canvas screen">
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "moves with this pane" <CO-RESUME ,CO "look through hood">>
 <CO-RESUME ,CO "take practice card">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "southwest">
 <ASSERT-TEXT "I kept a place for it" <CO-RESUME ,CO "show card to Kit">>
 <ASSERT-TEXT "not to fold it" <CO-RESUME ,CO "show card to Kit">>
 <ASSERT-TEXT "sure about everything else" <CO-RESUME ,CO "ask Kit about card">>
 <ASSERT "The shared memory neither replaces evidence nor commits an ending"
         ,EBB-SIGHT-SHARED <HELD? ,EBB-SIGHT-CARD> <NOT ,EBB-ENDING>
         <NOT ,MUG-SEEN> <NOT ,TALLY-READ> <NOT ,PLATE-READ>>>
