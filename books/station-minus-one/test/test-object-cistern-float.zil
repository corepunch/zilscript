<INSERT-FILE "books/station-minus-one/station-minus-one">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "take puck"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "south"> <CO-RESUME ,CO "down">
 <ASSERT-TEXT "close enough to pick up" <CO-RESUME ,CO "north">>
 <ASSERT "The float is still a real object alongside the walk"
         <IN? ,SN-CISTERN-FLOAT ,SN-CISTERN-INLET> <EQUAL? ,SN-CISTERN-FLOAT-PHASE 1>>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "still visible through the bars" <CO-RESUME ,CO "look under spill screen">>
 <ASSERT-TEXT "Your fingers can't get there" <CO-RESUME ,CO "take float">>
 <ASSERT "A failed take didn't move the visible float into hand"
         <IN? ,SN-CISTERN-FLOAT ,SN-CISTERN-LIP> <NOT <HELD? ,SN-CISTERN-FLOAT>>>
 <ASSERT-TEXT "between the riveted bars" <CO-RESUME ,CO "examine float">>
 <ASSERT-TEXT "It has kept the birch float" <CO-RESUME ,CO "east">>
 <ASSERT-TEXT "a key for a recessed spindle" <CO-RESUME ,CO "take birch float">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "test which way" <CO-RESUME ,CO "turn drain spindle with float">>
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "west">
 <ASSERT-TEXT "won't grip it" <CO-RESUME ,CO "turn test tap with puck">>
 <ASSERT "The wrong tool did not do the test and remains held"
         <NOT ,SN-CISTERN-TESTED> <HELD? ,TEST-PUCK>>
 <ASSERT-TEXT "stains the far half of the ring" <CO-RESUME ,CO "turn test tap with fork key">>
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "north">
 <ASSERT-TEXT "takes its echo with it" <CO-RESUME ,CO "turn drain spindle with drain key">>
 <ASSERT "The new route was changed, not the platform or the older bypass"
         ,SN-CISTERN-DRAINED ,SN-CISTERN-TESTED <NOT ,SN-DRAINED>
         <EQUAL? ,STATION-END 0> <HELD? ,SN-CISTERN-FLOAT>>
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "walk across upper plate">
 <ASSERT "The physical crossing leads to the old Runoff Walk" <EQUAL? ,HERE ,SN-SALT>>
 <CO-RESUME ,CO "down"> <CO-RESUME ,CO "north"> <CO-RESUME ,CO "north">
 <ASSERT-TEXT "The ladder in the landing remains dry" <CO-RESUME ,CO "turn spindle with float">>
 <ASSERT "One use doesn't consume the key; the route is reversible" <HELD? ,SN-CISTERN-FLOAT> <NOT ,SN-CISTERN-DRAINED>>>
