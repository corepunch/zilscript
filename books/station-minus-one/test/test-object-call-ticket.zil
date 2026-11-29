<INSERT-FILE "books/station-minus-one/station-minus-one">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "take puck">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "identical serial letters" <CO-RESUME ,CO "push date stamp">>
 <ASSERT-TEXT "not the ceramic puck" <CO-RESUME ,CO "put puck on date stamp">>
 <ASSERT "Dry running or loading the wrong object changes nothing"
         <HELD? ,TEST-PUCK> <NOT ,SN-TICKET-DATED>>
 <ASSERT-TEXT "caught by its flap" <CO-RESUME ,CO "north">>
 <ASSERT-TEXT "tea things" <CO-RESUME ,CO "read call ticket">>
 <ASSERT "Reading the ticket does not take it" <IN? ,SN-DRAWER-PROP ,SN-DRAWER>>
 <ASSERT-TEXT "ease the flap" <CO-RESUME ,CO "take blue card">>
 <ASSERT-NOT-TEXT "caught by its flap" <CO-RESUME ,CO "look">>
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "Neither grips an unmarked flap" <CO-RESUME ,CO "put card on ledger">>
 <ASSERT "Premature filing doesn't take the ticket" <HELD? ,SN-DRAWER-PROP>>
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "One end goes under each stamp" <CO-RESUME ,CO "put card in press bed">>
 <ASSERT "Loading is not stamping" <IN? ,SN-DRAWER-PROP ,SN-STAMP-PROP> <NOT ,SN-TICKET-DATED>>
 <ASSERT-TEXT "has no lid" <CO-RESUME ,CO "close press">>
 <ASSERT-TEXT "the same serial in different inks" <CO-RESUME ,CO "push press">>
 <ASSERT-TEXT "only blur the dates" <CO-RESUME ,CO "push press">>
 <ASSERT-TEXT "TODAY: RECEIVED" <CO-RESUME ,CO "read card">>
 <ASSERT "Reading the result leaves it in place" <IN? ,SN-DRAWER-PROP ,SN-STAMP-PROP>
         ,SN-TICKET-DATED>
 <CO-RESUME ,CO "take card"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "without having to cross either out" <CO-RESUME ,CO "put card on double ledger">>
 <ASSERT-TEXT "preserves a request" <CO-RESUME ,CO "read ledger">>
 <ASSERT-TEXT "rack holds both volumes flat" <CO-RESUME ,CO "close ledger">>
 <CO-RESUME ,CO "take card">
 <ASSERT-NOT-TEXT "preserves a request" <CO-RESUME ,CO "read ledger">>
 <ASSERT-TEXT "slide one end under each clip" <CO-RESUME ,CO "put card in ledger">>
 <ASSERT "The filed ticket is real, and can't commit the platform"
         <IN? ,SN-DRAWER-PROP ,SN-LEDGER-PROP> <NOT ,LOOP-OBSERVED> <EQUAL? ,STATION-END 0>>>
