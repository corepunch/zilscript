<INSERT-FILE "books-de/bell-grew-leaves/bell-grew-leaves">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "o">
 <CO-RESUME ,CO "nimm Schilfdocht">
 <CO-RESUME ,CO "s">
 <ASSERT-TEXT "drei leise Schläge" <CO-RESUME ,CO "sprich mit den Nachbarn">>
 <CO-RESUME ,CO "n">
 <CO-RESUME ,CO "w">
 <CO-RESUME ,CO "w">
 <CO-RESUME ,CO "w">
 <ASSERT-TEXT "am Speisekammerfenster" <CO-RESUME ,CO "zeige Mutter den Schilfdocht">>
 <ASSERT-TEXT "Kruste" <CO-RESUME ,CO "frage Mutter nach Oma">>
 <CO-RESUME ,CO "nimm Brot">
 <CO-RESUME ,CO "n">
 <ASSERT-TEXT "weiches Stück" <CO-RESUME ,CO "zeige Oma das Brot">>
 <ASSERT-TEXT "trockener Halm" <CO-RESUME ,CO "zeige Oma den Schilfdocht">>
 <ASSERT-TEXT "Gib mir nicht das Ganze" <CO-RESUME ,CO "gib Oma das Brot">>
 <ASSERT "Gran leaves the loaf with the player" <IN? ,BL-SUPPER-LOAF ,WINNER>>
>
