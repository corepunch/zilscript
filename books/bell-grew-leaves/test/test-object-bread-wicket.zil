<INSERT-FILE "books/bell-grew-leaves/bell-grew-leaves">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west">
 <ASSERT-TEXT "Pick up the loaf first" <CO-RESUME ,CO "break loaf">>
 <CO-RESUME ,CO "take loaf"> <CO-RESUME ,CO "north">
 <ASSERT-TEXT "whole loaf won't fit" <CO-RESUME ,CO "put loaf on sill">>
 <ASSERT "The whole loaf stays with Pip" <IN? ,BL-SUPPER-LOAF ,WINNER>>
 <CO-RESUME ,CO "split loaf">
 <ASSERT "Splitting leaves two carryable pieces" <NOT <LOC ,BL-SUPPER-LOAF>>
         <IN? ,BL-LOAF-HEEL ,WINNER> <IN? ,BL-LOAF-HEART ,WINNER>>
 <ASSERT-TEXT "can't see any sparrow" <CO-RESUME ,CO "examine sparrow">>
 <ASSERT-TEXT "Gran's fingers" <CO-RESUME ,CO "pass middle through wicket">>
 <ASSERT "Only the middle crosses the wicket" <IN? ,BL-LOAF-HEART ,BL-GRAN>
         <IN? ,BL-LOAF-HEEL ,WINNER>>>
