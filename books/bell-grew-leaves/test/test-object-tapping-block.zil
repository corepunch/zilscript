<INSERT-FILE "books/bell-grew-leaves/bell-grew-leaves">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "take reed wick">
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "up">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "take stitched felt tongue">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "leave it in your hand" <CO-RESUME ,CO "put wick in pearwood block">>
 <ASSERT "The main-story wick has not moved" <IN? ,WICK ,WINNER>>
 <ASSERT-TEXT "deep BONG" <CO-RESUME ,CO "knock on tapping block">>
 <ASSERT "A rumble doesn't produce a reply" <NOT ,BL-TAP-PENDING>>
 <CO-RESUME ,CO "put tongue in tapping block">
 <ASSERT-TEXT "three little ticks" <CO-RESUME ,CO "knock on block">>
 <ASSERT-TEXT "enough for now" <CO-RESUME ,CO "knock on block">>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "child's laugh" <CO-RESUME ,CO "listen to bowl">>
 <ASSERT "A real reply was heard" ,BL-TAP-ANSWERED ,BL-TAP-HEARD <NOT ,BL-TAP-PENDING>>
 <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "take felt tongue">
 <ASSERT-TEXT "deep BONG" <CO-RESUME ,CO "knock on block">>
 <ASSERT "The acoustic padding is reversible; the main wick is intact" <IN? ,WICK ,WINNER> <IN? ,BL-FELT-TONGUE ,WINNER>>
>
