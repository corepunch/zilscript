<INSERT-FILE "books/station-minus-one/station-minus-one">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "take puck">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "put puck in cradle"> <CO-RESUME ,CO "push stud">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "up"> <CO-RESUME ,CO "north"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "so the child can go on holding it" <CO-RESUME ,CO "east">>
 <ASSERT "Nella and the actual bag are now visible"
         <NOT <FSET? ,SN-GOODBYE-NELLA ,INVISIBLE>> <NOT <FSET? ,SN-GOODBYE-BAG ,INVISIBLE>>>
 <ASSERT-TEXT "Your words end against the glass" <CO-RESUME ,CO "ask Nella about goodbye">>
 <ASSERT "Neither speech nor look has picked the medium"
         <EQUAL? ,SN-GOODBYE-CHOICE 0> <EQUAL? ,STATION-END 0>>
 <ASSERT-TEXT "copies you" <CO-RESUME ,CO "wave at Nella">>
 <ASSERT-TEXT "Only one hand is gripping it" <CO-RESUME ,CO "look inside schoolbag">>
 <ASSERT "Waving works without opening the sash" <EQUAL? ,SN-GOODBYE-CHOICE 2>
         <NOT <FSET? ,SN-GOODBYE-SASH ,OPENBIT>>>
 <ASSERT-TEXT "can't reach the strap" <CO-RESUME ,CO "open bag">>
 <CO-RESUME ,CO "raise low sash">
 <ASSERT-TEXT "That's all I want to say" <CO-RESUME ,CO "tell Nella about goodbye">>
 <ASSERT "The child chose the word without a ticket, choice of berth or clock"
         <EQUAL? ,SN-GOODBYE-CHOICE 1> ,SN-GOODBYE-WORD-HEARD
         <NOT ,SN-GOODBYE-TICKET-SEEN> <EQUAL? ,STATION-END 0>>
 <ASSERT-TEXT "does not ask the child to practice" <CO-RESUME ,CO "ask Nella about goodbye">>
 <ASSERT-TEXT "the sign you already know" <CO-RESUME ,CO "wave at Nella">>
 <CO-RESUME ,CO "down">
 <ASSERT "The pane has a real back stair" <EQUAL? ,HERE ,SN-CURRENT>>
 <ASSERT-NOT-TEXT "so the child can go on holding it" <CO-RESUME ,CO "up">>
 <ASSERT "The last chosen medium survives a return" <EQUAL? ,SN-GOODBYE-CHOICE 2>>>
