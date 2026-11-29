<INSERT-FILE "books/the-water-that-answers/the-water-that-answers">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T> <CO-RESUME ,CO "choose doctor">
 <CO-RESUME ,CO "east"><CO-RESUME ,CO "up"><CO-RESUME ,CO "south"><CO-RESUME ,CO "east">
 <CO-RESUME ,CO "north"><CO-RESUME ,CO "north">
 <ASSERT-TEXT "before turning it" <CO-RESUME ,CO "turn tally board">>
 <CO-RESUME ,CO "take tally board">
 <ASSERT-TEXT "face now reads ASHORE" <CO-RESUME ,CO "turn tally board">>
 <ASSERT "Turning a held board is not a public signal"
         <IN? ,WT-RISA ,WT-QUAY-TURN> <IN? ,WT-TALLY-BOARD ,WINNER>>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "word showing is ASHORE" <CO-RESUME ,CO "put board on hooks">>
 <ASSERT "Mounting visibly changes the same person's actual location"
         <IN? ,WT-RISA ,WT-CUP-STEP> <IN? ,WT-TALLY-BOARD ,WT-TALLY-HOOKS>>
 <ASSERT-TEXT "hooks have no door" <CO-RESUME ,CO "close tally hooks">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "word is ASHORE" <CO-RESUME ,CO "look through sight slit">>
 <ASSERT-TEXT "can't see any board" <CO-RESUME ,CO "take board">>
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "out of both hooks" <CO-RESUME ,CO "take board">>
 <ASSERT "Removing the board reverses the public signal without falsifying evidence"
         <IN? ,WT-RISA ,WT-QUAY-TURN> <NOT ,HAVE-MARKER> <NOT ,WT-SIGNED>
         <NOT ,WT-DIVERTED> <NOT ,WT-PROVEN>>>
