<INSERT-FILE "books/station-minus-one/station-minus-one">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south">
 <ASSERT-NOT-TEXT "Nella's voice" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "until the gauge verifies a real train" <CO-RESUME ,CO "pull signal handle">>
 <ASSERT "Connecting early does not disclose the speaker or commit a berth"
         <FSET? ,SN-NELLA-VOICE ,INVISIBLE> <NOT ,SN-CALLED> <EQUAL? ,STATION-END 0>>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "take puck"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "put puck in cradle"> <CO-RESUME ,CO "push stud">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "turn contact screw">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south">
 <ASSERT-TEXT "Not your fingers, love" <CO-RESUME ,CO "pull signal handle">>
 <ASSERT-NOT-TEXT "Not your fingers, love" <CO-RESUME ,CO "pull signal handle">>
 <ASSERT-TEXT "ask her about the cancelled stop" <CO-RESUME ,CO "look">>
 <ASSERT-TEXT "Ask the archive for the blue call ticket" <CO-RESUME ,CO "ask Nella about stop">>
 <ASSERT-TEXT "keeping a mitten against the glass" <CO-RESUME ,CO "tell driver about passengers">>
 <ASSERT-TEXT "I can talk about the stop or the passengers" <CO-RESUME ,CO "ask Nella about handle">>
 <ASSERT-TEXT "I've still got the wrapper" <CO-RESUME ,CO "listen to Nella">>
 <ASSERT-TEXT "only a voice coming out of the mouthpiece" <CO-RESUME ,CO "examine driver">>
 <ASSERT "Speaking does not acknowledge the old signal or commit the platform"
         ,SN-CALLED <NOT ,SN-ANSWERED> <NOT ,SN-NAMED> <EQUAL? ,STATION-END 0>>
 <CO-RESUME ,CO "west">
 <ASSERT-NOT-TEXT "keeping a mitten against the glass" <CO-RESUME ,CO "ask Nella about passengers">>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north"> <CO-RESUME ,CO "take call ticket">
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "If the dates are blank" <CO-RESUME ,CO "ask Nella about berth">>
 <ASSERT-TEXT "Can't see a thing through copper" <CO-RESUME ,CO "give call ticket to Nella">>
 <ASSERT "The remote voice cannot take physical evidence" <HELD? ,SN-DRAWER-PROP> <NOT ,SN-TICKET-DATED>>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "put call ticket in press"> <CO-RESUME ,CO "push press"> <CO-RESUME ,CO "take call ticket">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "Please don't let them file the second date" <CO-RESUME ,CO "tell driver about cancelled stop">>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south"> <CO-RESUME ,CO "push answer key">
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "south">
 <ASSERT-TEXT "take your mitten off the glass" <CO-RESUME ,CO "ask Nella about child">>
 <ASSERT "The player retains the evidence and the decision about the berth"
         <HELD? ,SN-DRAWER-PROP> ,SN-ANSWERED <EQUAL? ,STATION-END 0>>>
