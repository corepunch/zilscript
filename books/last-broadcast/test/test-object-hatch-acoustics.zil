<INSERT-FILE "books/last-broadcast/last-broadcast">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
	<CO-RESUME ,CO "look" T>
	<ASSERT-TEXT "ticking" <CO-RESUME ,CO "listen">>
	<ASSERT-TEXT "steady as a pulse" <CO-RESUME ,CO "listen to clock">>
	<CO-RESUME ,CO "north">
	<CO-RESUME ,CO "north">
	<ASSERT-TEXT "feel the engine more than you hear it" <CO-RESUME ,CO "listen to iron trapdoor">>
	<ASSERT-TEXT "goes quiet under your finger" <CO-RESUME ,CO "touch pen">>
	<ASSERT-TEXT "not a clock moving" <CO-RESUME ,CO "listen to chained pen">>
	<ASSERT-TEXT "desk chain is too short" <CO-RESUME ,CO "take pen">>
	<ASSERT-TEXT "ticking stops" <CO-RESUME ,CO "push pen">>
	<ASSERT-NOT-TEXT "pen ticks" <CO-RESUME ,CO "listen">>
	<ASSERT-TEXT "starts ticking again" <CO-RESUME ,CO "pull pen">>
	<ASSERT-NOT-TEXT "misses half a beat" <CO-RESUME ,CO "wait">>
	<ASSERT "The acoustic demonstration is not time-of-death evidence" <NOT ,LB-CLOCK>>
	<CO-RESUME ,CO "south">
	<CO-RESUME ,CO "east">
	<ASSERT-TEXT "felt swallows her voice" <CO-RESUME ,CO "listen">>
	<CO-RESUME ,CO "east">
	<ASSERT-TEXT "Nothing is coming from the gramophone" <CO-RESUME ,CO "listen">>
	<ASSERT "Bare listening never authorizes the disc exhibit" <NOT ,LB-SOUND>>
	<CO-RESUME ,CO "south">
	<CO-RESUME ,CO "take spanner">
	<CO-RESUME ,CO "down">
	<ASSERT-TEXT "sound runs north" <CO-RESUME ,CO "listen">>
	<CO-RESUME ,CO "north">
	<ASSERT-TEXT "cuts out the office" <CO-RESUME ,CO "listen to hatch">>
	<ASSERT-NOT-TEXT "misses half a beat" <CO-RESUME ,CO "use spanner on hatch">>
	<ASSERT-TEXT "faint ticking" <CO-RESUME ,CO "listen for hatch">>
	<ASSERT-TEXT "big sound below and the small one above resume together" <CO-RESUME ,CO "wait">>
	<ASSERT-TEXT "rim gives a sharp tap" <CO-RESUME ,CO "knock on hatch">>
	<ASSERT-NOT-TEXT "misses half a beat" <CO-RESUME ,CO "wait">>
	<ASSERT "Neither opening nor listening proves the route" <NOT ,LB-ROUTE>>
	<CO-RESUME ,CO "up">
	<ASSERT "Traversing the passage still records the route" ,LB-ROUTE>
	<ASSERT-TEXT "comes up through the open square" <CO-RESUME ,CO "listen">>
	<CO-RESUME ,CO "close hatch">
	<CO-RESUME ,CO "use spanner on hatch">
	<CO-RESUME ,CO "close hatch">
	<ASSERT-NOT-TEXT "misses half a beat" <CO-RESUME ,CO "wait">>
	<CO-RESUME ,CO "use spanner on hatch">
	<CO-RESUME ,CO "push pen">
	<ASSERT-TEXT "just the engine this time" <CO-RESUME ,CO "down">>
	<ASSERT-TEXT "tapping upstairs has stopped" <CO-RESUME ,CO "listen">>
	<CO-RESUME ,CO "close hatch">
	<CO-RESUME ,CO "use spanner on hatch">
	<CO-RESUME ,CO "south">
	<ASSERT-NOT-TEXT "misses half a beat" <CO-RESUME ,CO "wait">>
	<CO-RESUME ,CO "north">
	<ASSERT-TEXT "tapping upstairs has stopped" <CO-RESUME ,CO "listen">>
	<ASSERT "Pen manipulation never validates the office clock" <NOT ,LB-CLOCK>>
	<ASSERT "Pen manipulation leaves the recording untouched" <NOT ,LB-SOUND>>
>
