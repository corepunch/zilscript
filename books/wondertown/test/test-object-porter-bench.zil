<INSERT-FILE "books/wondertown/wondertown">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south">
 <ASSERT-TEXT "tilting bench is north" <CO-RESUME ,CO "west">>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "take brass reel">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "north">
 <ASSERT-TEXT "delivery sill is above" <CO-RESUME ,CO "northeast">>
 <ASSERT-TEXT "I've carried enough today" <CO-RESUME ,CO "give reel to hare">>
 <ASSERT "A refusal leaves the reel in Pip's hands" <HELD? ,WT-BRASS-REEL>>
 <ASSERT-TEXT "seats in the cup" <CO-RESUME ,CO "put reel on cup">>
 <ASSERT-TEXT "bench sinks" <CO-RESUME ,CO "take reel">>
 <ASSERT "Taking the reel actually lowers the bench" <NOT <WT-BENCH-RAISED?>>>
 <ASSERT-TEXT "stop here" <CO-RESUME ,CO "talk to purl">>
 <ASSERT "Purl goes to ground rest on his own" <IN? ,WT-PURL ,WT-GROUND-REST>>
 <ASSERT-TEXT "one paper paw under the carpet" <CO-RESUME ,CO "east">>
 <ASSERT "The porter's bench never starts dawn or winds the heart" <NOT ,TIMER-ACTIVE> <NOT ,KEY-WOUND>>>
