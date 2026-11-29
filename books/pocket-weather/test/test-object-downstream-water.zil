<INSERT-FILE "books/pocket-weather/pocket-weather">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "down">
 <ASSERT-TEXT "Only dust in the bottom" <CO-RESUME ,CO "look in cracked bowl">>
 <ASSERT-TEXT "cracked edge against the brick" <CO-RESUME ,CO "push cracked saucer">>
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "near edge tips" <CO-RESUME ,CO "walk across shard footbridge">>
 <ASSERT "Failed crossing stays at the verge and doesn't fix it" <EQUAL? ,HERE ,PW-SLUG-VERGE> <NOT ,PW-BRIDGE-WEDGED>>
 <ASSERT-TEXT "slide a dry leaf" <CO-RESUME ,CO "touch shard footbridge">>
 <ASSERT-TEXT "A little slug goes under it in the other direction" <CO-RESUME ,CO "cross shard footbridge">>
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "Don't guess over somebody's front door" <CO-RESUME ,CO "turn copper diverter">>
 <ASSERT "No water without a safe route" <NOT ,PW-TEST-WATER-ON-WAY>>
 <CO-RESUME ,CO "up">
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "read white dipstick">
 <CO-RESUME ,CO "down">
 <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "northwest">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "push carved divider">
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "southeast">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "on its way to the saucers" <CO-RESUME ,CO "turn copper diverter">>
 <ASSERT "The launched drop has not arrived" ,PW-TEST-WATER-ON-WAY <NOT ,PW-WET-BRICK>>
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "darkens the brick" <CO-RESUME ,CO "west">>
 <ASSERT "The unprepared saucer leaks, without undoing the safe route" ,PW-WET-BRICK <NOT ,PW-SAUCER-WATER> ,PW-COPPER-DIVERTER-DONE>
 <ASSERT-TEXT "dark streak from the crack" <CO-RESUME ,CO "look inside cracked saucer">>
 <ASSERT-TEXT "crack uphill" <CO-RESUME ,CO "turn cracked saucer">>
 <ASSERT-TEXT "already faces uphill" <CO-RESUME ,CO "turn white bowl">>
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "turn copper diverter">
 <ASSERT-TEXT "It needs a little time" <CO-RESUME ,CO "turn copper diverter">>
 <ASSERT "Repeated turn leaves the original drop pending" ,PW-TEST-WATER-ON-WAY>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "test drop shines in the runnel" <CO-RESUME ,CO "walk across shard footbridge">>
 <ASSERT "The same drop was not delayed by the repeat" ,PW-SAUCER-WATER <NOT ,PW-TEST-WATER-ON-WAY>>
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "That one went past the front door" <CO-RESUME ,CO "listen to reed snorkel">>
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "a wool scarf" <CO-RESUME ,CO "look in cracked saucer">>
 <ASSERT-TEXT "No one will go thirsty" <CO-RESUME ,CO "push cracked saucer">>
 <ASSERT "Draining the bowl is reversible and doesn't reroute the garden" <NOT ,PW-SAUCER-TILTED> <NOT ,PW-SAUCER-WATER> ,PW-COPPER-DIVERTER-DONE>>
