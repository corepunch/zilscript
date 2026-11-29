<INSERT-FILE "books/station-minus-one/station-minus-one">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "north"> <CO-RESUME ,CO "sw">
 <ASSERT-TEXT "across the only dry recess" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "strip of blue twill" <CO-RESUME ,CO "look under drawbar">>
 <ASSERT-TEXT "not close enough to put a hand on it" <CO-RESUME ,CO "examine twill">>
 <ASSERT-TEXT "put your wrist under the drawbar" <CO-RESUME ,CO "take twill">>
 <ASSERT-TEXT "no safe place" <CO-RESUME ,CO "pull drawbar">>
 <ASSERT "Reach, not vision, is blocked" <IN? ,SN-BOGIE-TWILL ,SN-BOGIE-FRAME> <NOT ,SN-BOGIE-HIGH>>
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "take leather sling">
 <ASSERT-TEXT "Its wider end has come clean" <CO-RESUME ,CO "look">>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "tie sling to drawbar">
 <ASSERT-TEXT "free end of the leather sling" <CO-RESUME ,CO "look">>
 <ASSERT "Tie connects but does not lift" <IN? ,SN-BUNK-PROP ,SN-BOGIE-DRAWBAR> <NOT ,SN-BOGIE-HIGH>>
 <ASSERT-TEXT "single click" <CO-RESUME ,CO "pull sling">>
 <ASSERT-TEXT "slip the loose tie" <CO-RESUME ,CO "untie sling">>
 <ASSERT "The pawl, not the strap, holds the weight now" ,SN-BOGIE-HIGH <HELD? ,SN-BUNK-PROP>>
 <ASSERT-TEXT "The caught pawl takes its whole weight" <CO-RESUME ,CO "look">>
 <ASSERT-NOT-TEXT "free end of the leather sling" <CO-RESUME ,CO "look">>
 <ASSERT-NOT-TEXT "drawbar points into the roof" <CO-RESUME ,CO "inventory">>
 <CO-RESUME ,CO "take twill">
 <CO-RESUME ,CO "lower drawbar">
 <ASSERT-TEXT "can't put anything in" <CO-RESUME ,CO "put strip in wagon">>
 <ASSERT "Lowering never teleports a held object" <NOT ,SN-BOGIE-HIGH> <HELD? ,SN-BOGIE-TWILL>>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "ne">
 <ASSERT "The two old rail exits have not changed" <EQUAL? ,HERE ,SN-LEDGER>>>
