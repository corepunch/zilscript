<INSERT-FILE "books/bell-grew-leaves/bell-grew-leaves">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "take reed wick">
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "take felt tongue"> <CO-RESUME ,CO "north">
 <ASSERT-TEXT "deep BONG" <CO-RESUME ,CO "knock on block">>
 <ASSERT-TEXT "leave it in your hand" <CO-RESUME ,CO "put reed wick in block">>
 <ASSERT "The main-story wick has not moved" <IN? ,WICK ,WINNER>>
 <ASSERT-TEXT "small reed holes still face out" <CO-RESUME ,CO "put felt tongue in block">>
 <ASSERT-TEXT "three little ticks" <CO-RESUME ,CO "knock on block">>
 <ASSERT "A reply waits but has not been heard" ,BL-TAP-PENDING <NOT ,BL-TAP-HEARD>>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east">
 <ASSERT "Leaving the arch answers without crediting a hearing" ,BL-TAP-ANSWERED <NOT ,BL-TAP-HEARD>>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "south"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "knock on block"> <CO-RESUME ,CO "knock on block"> <CO-RESUME ,CO "knock on block">
 <CO-RESUME ,CO "knock on block">
 <ASSERT "The retry hears its reply" ,BL-TAP-HEARD <NOT ,BL-TAP-PENDING>>
 <CO-RESUME ,CO "take felt tongue"> <CO-RESUME ,CO "knock on block">
 <ASSERT "Padding is reversible and the story wick remains held" <IN? ,WICK ,WINNER> <IN? ,BL-FELT-TONGUE ,WINNER>>
>
