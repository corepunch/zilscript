<INSERT-FILE "books/borrowed-tomorrows/borrowed-tomorrows">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "open cabinet">
 <CO-RESUME ,CO "take leaf">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "little box" <CO-RESUME ,CO "show leaf to Ivo">>
 <ASSERT-TEXT "both hands in his pockets" <CO-RESUME ,CO "give leaf to ivo">>
 <ASSERT "Ivo leaves the leaf with the player" <IN? ,LEAF ,WINNER>>
>
