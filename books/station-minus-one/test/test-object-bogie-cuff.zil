<INSERT-FILE "books/station-minus-one/station-minus-one">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "take puck"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "take leather sling"> <CO-RESUME ,CO "north"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "southwest">
 <ASSERT-TEXT "dry recess" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "strip of blue twill" <CO-RESUME ,CO "look under drawbar">>
 <ASSERT-TEXT "put your wrist under the drawbar" <CO-RESUME ,CO "take twill">>
 <ASSERT "Reach, not vision, is blocked" <IN? ,SN-BOGIE-TWILL ,SN-BOGIE-FRAME> <NOT ,SN-BOGIE-HIGH>>
 <ASSERT-TEXT "bend around the toe" <CO-RESUME ,CO "put puck on drawbar">>
 <ASSERT-TEXT "out of the opening" <CO-RESUME ,CO "put sling on drawbar">>
 <ASSERT "Tie connects but does not lift" <IN? ,SN-BUNK-PROP ,SN-BOGIE-DRAWBAR> <NOT ,SN-BOGIE-HIGH>>
 <ASSERT-TEXT "single click" <CO-RESUME ,CO "pull sling">>
 <ASSERT-TEXT "slip the loose tie" <CO-RESUME ,CO "untie sling">>
 <ASSERT "The pawl, not the strap, holds the weight now" ,SN-BOGIE-HIGH <HELD? ,SN-BUNK-PROP>>
 <ASSERT-TEXT "caught pawl" <CO-RESUME ,CO "look">>
 <ASSERT-NOT-TEXT "out of the opening" <CO-RESUME ,CO "look">>
 <CO-RESUME ,CO "take twill"> <CO-RESUME ,CO "lower drawbar">
 <ASSERT "Lowering never teleports a held object" <NOT ,SN-BOGIE-HIGH> <HELD? ,SN-BOGIE-TWILL>>
 <CO-RESUME ,CO "northeast">
 <ASSERT "The archive remains connected to the bogie" <EQUAL? ,HERE ,SN-LEDGER>>>
