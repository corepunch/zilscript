<INSERT-FILE "books/last-broadcast/last-broadcast">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "up">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "pool lies behind the seated plug" <CO-RESUME ,CO "examine scupper">>
 <ASSERT-TEXT "pool dwindles" <CO-RESUME ,CO "turn scupper wheel">>
 <ASSERT-TEXT "already up" <CO-RESUME ,CO "open scupper">>
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "One yellow light holds steady" <CO-RESUME ,CO "look through slit">>
 <ASSERT "Dry-first can never invent the second observation"
         <AND ,LB-LOW-DRY-SEEN <NOT ,LB-LOW-WET-SEEN>>>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "Try it yourself" <CO-RESUME ,CO "ask mabel about lamps">>
 <ASSERT-TEXT "pencil stops" <CO-RESUME ,CO "read watch sheet">>
 <ASSERT-NOT-TEXT "pool dwindles" <CO-RESUME ,CO "open scupper">>
 <ASSERT "The watch sheet takes real corroboration" <NOT ,LB-WATCH-ENTERED>>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "no second fixture stands there" <CO-RESUME ,CO "look through frame">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "valley goes dark" <CO-RESUME ,CO "close hood">>
 <ASSERT-TEXT "still burning" <CO-RESUME ,CO "examine hood">>
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "No square falls" <CO-RESUME ,CO "read gauge">>
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "No yellow light reaches" <CO-RESUME ,CO "examine slit">>
 <ASSERT "A hidden lamp is not a wet sighting" <NOT ,LB-LOW-WET-SEEN>>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "flat skin returns" <CO-RESUME ,CO "close scupper">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "bright hairline" <CO-RESUME ,CO "examine frame">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "far wall again" <CO-RESUME ,CO "lift hood">>
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "A steady yellow square" <CO-RESUME ,CO "read gauge">>
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "lower one breaks into pieces" <CO-RESUME ,CO "search slit">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "Two lights, one fitting" <CO-RESUME ,CO "tell mabel about marker">>
 <ASSERT-TEXT "2. LAMPS CONFIRMED: 1" <CO-RESUME ,CO "read sheet">>
 <ASSERT-TEXT "Nobody learns much" <CO-RESUME ,CO "ask mabel about light">>
 <ASSERT-TEXT "two very different numbers" <CO-RESUME ,CO "look">>
 <ASSERT "No roof procedure can be used as a murder deduction"
         <NOT <OR ,LB-ROUTE ,LB-RUTH-CLEARED ,LB-SOUND ,LB-PROVENANCE ,LB-RECONSTRUCTED ,LB-WON>>>
>
