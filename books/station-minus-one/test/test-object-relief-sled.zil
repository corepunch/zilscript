<INSERT-FILE "books/station-minus-one/station-minus-one">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "take puck"> <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "take brick"> <CO-RESUME ,CO "take sleeve">
 <ASSERT-TEXT "tiny hob was made to hold the brick" <CO-RESUME ,CO "put puck on hob">>
 <ASSERT "The wrong object remains in hand" <HELD? ,TEST-PUCK>>
 <CO-RESUME ,CO "put brick on hob">
 <ASSERT "The clock does not heat the brick immediately" <NOT ,SN-BRICK-WARM>>
 <ASSERT-TEXT "hob has warmed it through" <CO-RESUME ,CO "look under hob">>
 <CO-RESUME ,CO "take brick"> <CO-RESUME ,CO "put brick in sleeve">
 <ASSERT "The heat belongs to the actual brick inside actual fabric"
         ,SN-BRICK-WARM <IN? ,SN-WARM-BRICK ,SN-WARM-SLEEVE>>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "would ride loose" <CO-RESUME ,CO "put puck on sled">>
 <CO-RESUME ,CO "put flannel sleeve on trolley">
 <ASSERT-TEXT "carries the sled east" <CO-RESUME ,CO "pull release">>
 <ASSERT-TEXT "little limp of a bent rim" <CO-RESUME ,CO "east">>
 <ASSERT-TEXT "pointer reads OUT" <CO-RESUME ,CO "read pointer">>
 <ASSERT-TEXT "drop onto the lower return rail" <CO-RESUME ,CO "east">>
 <ASSERT-TEXT "There is no sled bearing down" <CO-RESUME ,CO "pull return chain">>
 <ASSERT-TEXT "sled is home again" <CO-RESUME ,CO "wait">>
 <ASSERT "The same parcel came back without being consumed"
         <IN? ,SN-SERVICE-SLED ,SN-SERVICE-LAUNCH>
         <IN? ,SN-WARM-SLEEVE ,SN-SERVICE-SLED>
         <IN? ,SN-WARM-BRICK ,SN-WARM-SLEEVE> ,SN-BRICK-WARM>
 <ASSERT "Nothing chose a berth" <EQUAL? ,STATION-END 0> <NOT ,LOOP-OBSERVED>>>
