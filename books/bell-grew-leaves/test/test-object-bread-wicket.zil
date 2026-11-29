<INSERT-FILE "books/bell-grew-leaves/bell-grew-leaves">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "">
 <CO-RESUME ,CO "down">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "Pick up the loaf first" <CO-RESUME ,CO "break loaf">>
 <CO-RESUME ,CO "take loaf">
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "won't fit through the wicket" <CO-RESUME ,CO "put loaf in wicket">>
 <ASSERT "Refusing a whole loaf leaves it held" <IN? ,BL-SUPPER-LOAF ,WINNER>>
 <CO-RESUME ,CO "break loaf">
 <ASSERT "Breaking the loaf makes two real things to carry"
         <NOT <LOC ,BL-SUPPER-LOAF>> <IN? ,BL-LOAF-HEEL ,WINNER> <IN? ,BL-LOAF-HEART ,WINNER>>
 <ASSERT-TEXT "got a soft bit" <CO-RESUME ,CO "ask gran about bread">>
 <ASSERT-TEXT "can't see any sparrow" <CO-RESUME ,CO "examine sparrow">>
 <ASSERT-TEXT "still be here at breakfast" <CO-RESUME ,CO "give crust to gran">>
 <ASSERT "You still have the crust" <IN? ,BL-LOAF-HEEL ,WINNER>>
 <ASSERT-TEXT "Gran's fingers" <CO-RESUME ,CO "pass middle through wicket">>
 <ASSERT "Only the middle went through" <IN? ,BL-LOAF-HEART ,BL-GRAN> <IN? ,BL-LOAF-HEEL ,WINNER>>
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "down">
 <ASSERT-TEXT "sticks to one side of its beak" <CO-RESUME ,CO "examine sparrow">>
 <ASSERT-TEXT "beyond your fingers" <CO-RESUME ,CO "take sparrow">>
 <ASSERT-TEXT "cast shadows" <CO-RESUME ,CO "examine crumbs">>
 <ASSERT-TEXT "spoken for" <CO-RESUME ,CO "take crumbs">>
 <ASSERT-TEXT "both boots on" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "three crumbs" <CO-RESUME ,CO "talk to gran">>
 <ASSERT-TEXT "can't see any middle" <CO-RESUME ,CO "take middle">>>
