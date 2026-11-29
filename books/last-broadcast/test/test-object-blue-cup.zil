<INSERT-FILE "books/last-broadcast/last-broadcast">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "Blue is Ruth's" <CO-RESUME ,CO "ask edith about tea">>
 <ASSERT-TEXT "thumb-sized hollow" <CO-RESUME ,CO "examine blue cup">>
 <ASSERT-TEXT "not yours" <CO-RESUME ,CO "drink tea">>
 <CO-RESUME ,CO "take cup">
 <ASSERT "Ordinary singular noun takes the real object" <IN? ,LB-BLUE-CUP ,WINNER>>
 <ASSERT-TEXT "pale ring" <CO-RESUME ,CO "examine cups">>
 <CO-RESUME ,CO "east">
 <ASSERT-NOT-TEXT "say where I was" <CO-RESUME ,CO "show cup to ruth">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "always turns it to the back" <CO-RESUME ,CO "ask ruth about tea">>
 <ASSERT-TEXT "catches sight of the blue cup" <CO-RESUME ,CO "examine ruth">>
 <ASSERT-TEXT "say where I was, too" <CO-RESUME ,CO "show blue cup to ruth">>
 <ASSERT "Showing is neither giving nor testimony"
         <AND <EQUAL? ,LB-TEA-SCENE 1> <IN? ,LB-BLUE-CUP ,WINNER> <NOT ,LB-RUTH-CLEARED>>>
 <ASSERT-TEXT "I can pick it up" <CO-RESUME ,CO "ask ruth about tea">>
 <ASSERT-TEXT "waits until your hand is away" <CO-RESUME ,CO "put cup on ledge">>
 <ASSERT-TEXT "chip turned toward the wall" <CO-RESUME ,CO "look in ledge">>
 <ASSERT-TEXT "little country" <CO-RESUME ,CO "examine cup">>
 <ASSERT "Ruth left the actual cup on the ledge"
         <AND <EQUAL? ,LB-TEA-SCENE 2> <IN? ,LB-BLUE-CUP ,LB-STUDIO-LEDGE>>>
 <CO-RESUME ,CO "take cup">
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "I didn't want to make her be seen" <CO-RESUME ,CO "tell edith about tea">>
 <ASSERT-TEXT "if she's finished" <CO-RESUME ,CO "show cup to edith">>
 <ASSERT "A second display does not return ownership"
         <AND <EQUAL? ,LB-TEA-SCENE 2> <IN? ,LB-BLUE-CUP ,WINNER>>>
 <ASSERT-TEXT "draws out the empty chair" <CO-RESUME ,CO "give cup to edith">>
 <ASSERT-TEXT "Both Edith's hands lie open" <CO-RESUME ,CO "examine edith">>
 <ASSERT-TEXT "wait till she asks" <CO-RESUME ,CO "ask edith about tea">>
 <ASSERT "The cup is back and the scene still proves nothing"
         <AND <EQUAL? ,LB-TEA-SCENE 3> <IN? ,LB-BLUE-CUP ,LB-KITCHEN>
          <NOT <OR ,LB-EDITH-CLEARED ,LB-RUTH-CLEARED ,LB-PROVENANCE ,LB-SOUND ,LB-RECONSTRUCTED ,LB-WON>>>>
>
