<INSERT-FILE "books/last-broadcast/last-broadcast">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "NOT THE RACK" <CO-RESUME ,CO "read gear roster">>
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "loop has rested" <CO-RESUME ,CO "examine peg">>
 <ASSERT-TEXT "S.G." <CO-RESUME ,CO "examine coat">>
 <CO-RESUME ,CO "take oilskin">
 <ASSERT-TEXT "small peg is bare" <CO-RESUME ,CO "examine peg">>
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "use brush on coat">
 <ASSERT "A local but unheld brush does not change the cuff" <NOT ,LB-COAT-BRUSHED>>
 <CO-RESUME ,CO "take brush">
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "water soaks straight in" <CO-RESUME ,CO "examine strap">>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "It'll catch on the rail" <CO-RESUME ,CO "give coat to noll">>
 <ASSERT-TEXT "split is repaired" <CO-RESUME ,CO "put coat on rack">>
 <ASSERT "Refused exchanges preserve the actual object" <IN? ,LB-OILSKIN ,WINNER>>
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "Show me which side went" <CO-RESUME ,CO "examine ellen">>
 <ASSERT-TEXT "leaves it in your hand" <CO-RESUME ,CO "show coat to ellen">>
 <ASSERT "Showing alone never queues sewing" <NOT ,LB-COAT-PENDING>>
 <ASSERT-TEXT "Salt first, thread second" <CO-RESUME ,CO "give oilskin to ellen">>
 <ASSERT-TEXT "little white falls" <CO-RESUME ,CO "use coat with horsehair brush">>
 <ASSERT-TEXT "No more salt" <CO-RESUME ,CO "use brush on coat">>
 <ASSERT-TEXT "right out of your hand" <CO-RESUME ,CO "give coat to ellen">>
 <ASSERT "A waiting actor, not a global menu, holds the coat"
         <AND ,LB-COAT-PENDING <IN? ,LB-OILSKIN ,LB-ELLEN>>>
 <ASSERT-NOT-TEXT "Taken." <CO-RESUME ,CO "take coat">>
 <CO-RESUME ,CO "south">
 <ASSERT-NOT-TEXT "Ellen bites through the thread" <CO-RESUME ,CO "wait">>
 <ASSERT "An offstage repair still happens exactly once"
         <AND ,LB-COAT-MENDED <NOT ,LB-COAT-PENDING> <IN? ,LB-OILSKIN ,LB-ISSUE-RACK>>>
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "cuff is still folded" <CO-RESUME ,CO "examine issue rack">>
 <CO-RESUME ,CO "take coat">
 <ASSERT-TEXT "doesn't need me again" <CO-RESUME ,CO "give coat to ellen">>
 <ASSERT-NOT-TEXT "projecting from her bundle" <CO-RESUME ,CO "wait">>
 <ASSERT-TEXT "No snag" <CO-RESUME ,CO "show coat to noll">>
 <ASSERT "Showing does not issue gear" <NOT ,LB-COAT-ISSUED>>
 <ASSERT-TEXT "His hand fits" <CO-RESUME ,CO "give coat to noll">>
 <ASSERT "The wearer actually has the coat"
         <AND ,LB-COAT-ISSUED <IN? ,LB-OILSKIN ,LB-NOLL>>>
 <ASSERT "Optional work does not settle the murder"
         <NOT <OR ,LB-SOUND ,LB-PROVENANCE ,LB-RUTH-CLEARED ,LB-ROUTE ,LB-RECONSTRUCTED ,LB-WON>>>
>
