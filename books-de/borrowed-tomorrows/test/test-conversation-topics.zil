<INSERT-FILE "books-de/borrowed-tomorrows/borrowed-tomorrows">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "öffne schrank">
 <CO-RESUME ,CO "nimm morgenblatt">
 <CO-RESUME ,CO "w">
 <ASSERT-TEXT "kleine Kästchen" <CO-RESUME ,CO "zeige Ivo das Morgenblatt">>
 <ASSERT "Ivo leaves the leaf with the player" <IN? ,LEAF ,WINNER>>
>
