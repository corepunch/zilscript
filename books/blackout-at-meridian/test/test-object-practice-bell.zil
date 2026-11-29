<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "take strap">
 <CO-RESUME ,CO "tie strap to rails"> <CO-RESUME ,CO "rescue tram">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "turn lamp"> <CO-RESUME ,CO "pull lever">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "north"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "bare rim" <CO-RESUME ,CO "examine bell">>
 <ASSERT "First examination arms a departure, not an instant teleport" ,MD-BELL-NOTICED <IN? ,MD-EDDA ,HERE>>
 <CO-RESUME ,CO "take bell">
 <ASSERT-TEXT "bare rim" <CO-RESUME ,CO "show bell to Edda">>
 <ASSERT "Showing keeps the real bell in inventory" <IN? ,MD-PRACTICE-BELL ,WINNER>>
 <ASSERT-TEXT "I'll wait by the curtain" <CO-RESUME ,CO "give bell to Edda">>
 <ASSERT "Edda has moved; the player has not" <IN? ,MD-EDDA ,MD-REHEARSAL-TURN> <EQUAL? ,HERE ,MD-BELL-BENCH>>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "take felt pad"> <CO-RESUME ,CO "south">
 <ASSERT-TEXT "flexes around the rim" <CO-RESUME ,CO "put felt pad in bell">>
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south"> <CO-RESUME ,CO "south">
 <ASSERT-TEXT "Ring it by the curtain" <CO-RESUME ,CO "give bell to Mina">>
 <ASSERT "Showing near Mina is not the same as demonstrating the sound" <NOT ,MD-PRACTICE-HEARD>>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "one low note" <CO-RESUME ,CO "ring bell">>
 <ASSERT "She heard the quiet note" ,MD-PRACTICE-HEARD>
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "where she can reach" <CO-RESUME ,CO "put bell on hook">>
 <ASSERT "The bell and mute have real nested locations" <IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK> <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
 <ASSERT-TEXT "Now we can go" <CO-RESUME ,CO "ring bell">>
 <ASSERT "Ringing does not implicitly take it off the hook" <IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>>
 <CO-RESUME ,CO "take felt pad from bell">
 <ASSERT-TEXT "thin, sharp note" <CO-RESUME ,CO "ring bell">>
 <ASSERT "Removing the felt leaves the bell hanging, without a roll" <IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK> <0? ,LAST-ROLL>>>
