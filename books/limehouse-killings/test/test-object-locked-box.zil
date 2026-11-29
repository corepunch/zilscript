<INSERT-FILE "books/limehouse-killings/limehouse-killings">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 ;"Place the player at the box. Only this setup is synthetic: the evidence
   route itself is covered in test-walkthrough. Every operation is parsed."
 <SETG HERE ,STUDY>
 <MOVE ,WINNER ,HERE>
 <ASSERT-TEXT "The locked box is closed." <CO-RESUME ,CO "look in locked box">>
 <ASSERT "The statement starts inaccessible" <NOT <ACCESSIBLE? ,BANK-STATEMENT>>>
 <ASSERT-TEXT "no keyhole" <CO-RESUME ,CO "open box">>
 <ASSERT-NOT-TEXT "bank statement" <CO-RESUME ,CO "search locked box">>
 <ASSERT-TEXT "sealed-letter engraving" <CO-RESUME ,CO "align box to moriarty">>
 <SETG DEAD-LETTER-FOUND T>
 <SETG POISON-IDENTIFIED T>
 <SETG SECRET-LEDGER-FOUND T>
 <ASSERT-TEXT "revealing a bank statement" <CO-RESUME ,CO "align box to moriarty">>
 <ASSERT "The same statement is now reachable in the box"
         <IN? ,BANK-STATEMENT ,LOCKED-BOX> <ACCESSIBLE? ,BANK-STATEMENT>>
 <ASSERT-TEXT "dial stays at MORIARTY" <CO-RESUME ,CO "close box">>
 <ASSERT "A solved latch does not mean contents are reachable when closed"
         ,LOCKED-BOX-OPENED <NOT <ACCESSIBLE? ,BANK-STATEMENT>>>
 <CO-RESUME ,CO "take bank statement">
 <ASSERT "Failed take left the statement in the box" <IN? ,BANK-STATEMENT ,LOCKED-BOX>>
 <ASSERT-TEXT "still inside" <CO-RESUME ,CO "open box">>
 <ASSERT-TEXT "You take the bank statement." <CO-RESUME ,CO "take bank statement">>
 <ASSERT "One statement exists, now held" <IN? ,BANK-STATEMENT ,WINNER>>
 <ASSERT-TEXT "The locked box is empty." <CO-RESUME ,CO "look in locked box">>>
