<INSERT-FILE "books/pocket-weather/pocket-weather">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <ASSERT-NOT-TEXT "tray of soup" <CO-RESUME ,CO "ask pip about yesterday">>
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "Ask him about the forecast, yesterday" <CO-RESUME ,CO "examine baker">>
 <ASSERT-TEXT "tray of soup" <CO-RESUME ,CO "ask pip about yesterday">>
 <ASSERT-TEXT "south of the dispatch post" <CO-RESUME ,CO "tell baker about yesterday">>
 <ASSERT "A tip does not provide firsthand evidence" <NOT ,REPORT-READ>>
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "open weatherbox">
 <CO-RESUME ,CO "take report">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "turning the kettle handle away" <CO-RESUME ,CO "steam report over kettle">>
 <ASSERT-NOT-TEXT "turning the kettle handle away" <CO-RESUME ,CO "steam report over kettle">>
 <ASSERT-TEXT "tray of soup" <CO-RESUME ,CO "ask pip about yesterday">>
 <CO-RESUME ,CO "read report">
 <ASSERT-TEXT "Ludo did ask, then" <CO-RESUME ,CO "ask baker about yesterday">>
 <ASSERT-NOT-TEXT "tray of soup" <CO-RESUME ,CO "ask pip about yesterday">>
 <ASSERT-TEXT "Evidence is kinder" <CO-RESUME ,CO "show report to pip">>
 <CO-RESUME ,CO "take spoon">
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "search apron">
 <CO-RESUME ,CO "take button">
 <CO-RESUME ,CO "take ribbon">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "give button to rook">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "turn vane">
 <CO-RESUME ,CO "down">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "dig gutter with spoon">
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "tie ribbon to chime">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "listen to cloud">
 <CO-RESUME ,CO "show report to cloud">
 <CO-RESUME ,CO "ask cloud about pause">
 <CO-RESUME ,CO "tell cloud about promise">
 <ASSERT "The conversation remembers the new agreement" ,AGREED>
 <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "made enough for the cloud" <CO-RESUME ,CO "ask pip about yesterday">>>
