<INSERT-FILE "books/museum-unsent-signals/museum-unsent-signals">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "take spool">
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "RETURN sign" <CO-RESUME ,CO "look">>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "size of a loan case" <CO-RESUME ,CO "examine wooden table">>
 <ASSERT-TEXT "taking it away in the morning" <CO-RESUME ,CO "look under table">>
 <ASSERT-TEXT "Mira has it clipped in place" <CO-RESUME ,CO "take slip">>
 <ASSERT-TEXT "Close the case" <CO-RESUME ,CO "ask mira about loan">>
 <ASSERT-TEXT "A blank for the borrower" <CO-RESUME ,CO "tell mira about slip">>
 <ASSERT-TEXT "weight turns the public label" <CO-RESUME ,CO "read return slip">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "shallow crescent" <CO-RESUME ,CO "examine earcap">>
 <ASSERT-TEXT "without cutting" <CO-RESUME ,CO "take earcap">>
 <ASSERT-TEXT "already cut for one earcap" <CO-RESUME ,CO "put spool in case">>
 <ASSERT "The private spool remains in hand" <IN? ,MESSAGE-SPOOL ,WINNER>>
 <CO-RESUME ,CO "take case">
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "DUE BACK." <CO-RESUME ,CO "read label">>
 <ASSERT-TEXT "this side of the wall" <CO-RESUME ,CO "turn label">>
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "will seat only the loan case" <CO-RESUME ,CO "put spool in drawer">>
 <ASSERT-TEXT "open lid catches" <CO-RESUME ,CO "put case in drawer">>
 <ASSERT "Failed insertion preserves case's state and custody"
         <AND <IN? ,MS-LOAN-CASE ,WINNER> <FSET? ,MS-LOAN-CASE ,OPENBIT>>>
 <CO-RESUME ,CO "close case">
 <ASSERT-TEXT "hear a plate turn" <CO-RESUME ,CO "put case in drawer">>
 <ASSERT-TEXT "Its brass stud bears down" <CO-RESUME ,CO "examine drawer">>
 <ASSERT-TEXT "wall leaves no room" <CO-RESUME ,CO "open case">>
 <ASSERT "The lid stays shut and visible from the correct side"
         <AND <IN? ,MS-LOAN-CASE ,MS-CUSTODY-DRAWER> <NOT <FSET? ,MS-LOAN-CASE ,OPENBIT>>>>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "reads RETURNED" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "display is deliberately empty" <CO-RESUME ,CO "read label">>
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "a date by that, not a name" <CO-RESUME ,CO "ask mira about loan">>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "spring ticks" <CO-RESUME ,CO "take case">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "reads DUE BACK" <CO-RESUME ,CO "look">>
 <ASSERT "No change to the actual sender's message or the story ending"
         <AND <IN? ,MESSAGE-SPOOL ,WINNER> <NOT ,SIGNAL-HEARD> <EQUAL? ,MUSEUM-END 0>>>
>
