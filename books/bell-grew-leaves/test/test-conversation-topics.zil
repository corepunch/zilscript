<INSERT-FILE "books/bell-grew-leaves/bell-grew-leaves">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "take wick">
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "Three taps" <CO-RESUME ,CO "talk to village">>
 <ASSERT-TEXT "fog hides" <CO-RESUME ,CO "show wick to village">>
 <ASSERT-TEXT "One deep BONG" <CO-RESUME ,CO "tap block">>
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "w">
 <CO-RESUME ,CO "w">
 <CO-RESUME ,CO "w">
 <ASSERT-TEXT "pantry window" <CO-RESUME ,CO "show wick to mother">>
 <CO-RESUME ,CO "take loaf">
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "soft bit in the middle" <CO-RESUME ,CO "show loaf to Gran">>
 <ASSERT-TEXT "dry reed" <CO-RESUME ,CO "ask gran about bell">>
 <ASSERT-TEXT "Don't give me the whole thing" <CO-RESUME ,CO "give loaf to gran">>
 <ASSERT "Gran leaves the loaf with the player" <IN? ,BL-SUPPER-LOAF ,WINNER>>
>
