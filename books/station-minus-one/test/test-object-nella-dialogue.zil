<INSERT-FILE "books/station-minus-one/station-minus-one">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south">
 <ASSERT-TEXT "until the gauge verifies a real train" <CO-RESUME ,CO "pull signal handle">>
 <ASSERT "The early call does not disclose its speaker" <FSET? ,SN-NELLA-VOICE ,INVISIBLE>
         <NOT ,SN-CALLED> <EQUAL? ,STATION-END 0>>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "take puck"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "put puck in cradle"> <CO-RESUME ,CO "push stud">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "turn contact screw">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south">
 <ASSERT-TEXT "Not your fingers, love" <CO-RESUME ,CO "pull signal handle">>
 <ASSERT "The connected speaker is real, but the platform remains neutral"
         ,SN-CALLED <NOT <FSET? ,SN-NELLA-VOICE ,INVISIBLE>>
         <NOT ,SN-ANSWERED> <NOT ,SN-NAMED> <EQUAL? ,STATION-END 0>>
 <ASSERT-TEXT "Ask the archive for the blue call ticket" <CO-RESUME ,CO "ask Nella about stop">>
 <ASSERT-TEXT "keeping a mitten against the glass" <CO-RESUME ,CO "ask Nella about passengers">>
 <ASSERT-TEXT "I can talk about the stop or the passengers" <CO-RESUME ,CO "ask Nella about handle">>
 <ASSERT-TEXT "Nella is on the line" <CO-RESUME ,CO "talk to the handle">>
 <ASSERT-TEXT "I've still got the wrapper" <CO-RESUME ,CO "listen to Nella">>
 <ASSERT-TEXT "only a voice coming out of the mouthpiece" <CO-RESUME ,CO "examine driver">>
 <ASSERT "Speaking does not answer the old call or commit the berth"
         ,SN-CALLED <NOT ,SN-ANSWERED> <NOT ,SN-NAMED> <EQUAL? ,STATION-END 0>>>
