<INSERT-FILE "books/last-broadcast/last-broadcast">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "RED: ACROSS THE CUT" <CO-RESUME ,CO "read chalk tally">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "narrower than the slot" <CO-RESUME ,CO "examine reach hook">>
 <CO-RESUME ,CO "take hook">
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "nothing to step on" <CO-RESUME ,CO "cross cut">>
 <ASSERT-TEXT "Only the marked board" <CO-RESUME ,CO "put hook on socket">>
 <ASSERT "The wrong tool is still held" <IN? ,LB-REACH-HOOK ,WINNER>>
 <ASSERT-TEXT "still in reach" <CO-RESUME ,CO "west">>
 <ASSERT-TEXT "past the dry edge" <CO-RESUME ,CO "wait">>
 <ASSERT "Visible and physically in the channel" <IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-PROP>>
 <ASSERT-TEXT "your fingers will not reach" <CO-RESUME ,CO "take board">>
 <ASSERT-TEXT "made to take a person's weight" <CO-RESUME ,CO "rub board">>
 <ASSERT-TEXT "onto the dry paving" <CO-RESUME ,CO "use board with hook">>
 <ASSERT "Recovering does not bypass ordinary inventory checks"
         <IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-LIP>>
 <CO-RESUME ,CO "take board">
 <ASSERT-NOT-TEXT "slips round the bend" <CO-RESUME ,CO "wait">>
 <ASSERT "The second callback never removes a recovered board" <IN? ,LB-DRIFT-BOARD ,WINNER>>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "far end settles" <CO-RESUME ,CO "put board on socket">>
 <CO-RESUME ,CO "walk across board">
 <ASSERT "The spanning board gives a real second route" <EQUAL? ,HERE ,LB-FAR-SOCKET>>
 <ASSERT-TEXT "This end is plain" <CO-RESUME ,CO "look">>
 <CO-RESUME ,CO "cross gap">
 <ASSERT-TEXT "lifting slot is on this side" <CO-RESUME ,CO "look">>
 <CO-RESUME ,CO "take board">
 <ASSERT-TEXT "Store Stairs reach" <CO-RESUME ,CO "east">>
 <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "still dry enough" <CO-RESUME ,CO "rub rail">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "The net is dry on top" <CO-RESUME ,CO "rub seine">>
 <CO-RESUME ,CO "north">
 <ASSERT "The warehouse connects back to old shore rooms" <EQUAL? ,HERE ,LX-DRYSTEP>>
 <ASSERT "No core fact was invented from the shortcut"
         <NOT <OR ,LB-ROUTE ,LB-TRACE ,LB-SOUND ,LB-PROVENANCE ,LB-RECONSTRUCTED ,LB-WON>>>
>
