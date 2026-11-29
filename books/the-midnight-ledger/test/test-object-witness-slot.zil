<INSERT-FILE "books/the-midnight-ledger/the-midnight-ledger">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "down"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "wet grey cuff" <CO-RESUME ,CO "look through slot">>
 <ASSERT "The slot exposed a cuff, not an evidentiary sighting"
         ,LDG-SAW-CUFF <NOT ,LDG-TRIED-RACK> <NOT ,CASE-READY>>
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "down">
 <ASSERT-TEXT "much broader open bay" <CO-RESUME ,CO "look through slot">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "a little farewell" <CO-RESUME ,CO "push rack">>
 <ASSERT "Pushing displaces the same cover"
         ,LDG-TRIED-RACK <FSET? ,LDG-AIRING-ARM ,TOUCHBIT>>
 <ASSERT-TEXT "as if it had just come back" <CO-RESUME ,CO "pull rack">>
 <ASSERT "Pull restores the cover but doesn't erase the experiment"
         ,LDG-TRIED-RACK <NOT <FSET? ,LDG-AIRING-ARM ,TOUCHBIT>>>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "up"> <CO-RESUME ,CO "west">
 <ASSERT-TEXT "She strikes through her sentence" <CO-RESUME ,CO "tell Nell about slot">>
 <ASSERT "Her reply changes the scene, not the proof"
         <IN? ,LDG-NELL ,LDG-COPY-HATCH>
         <IN? ,LDG-NELL-COPY ,LDG-COPY-LEDGE>
         <NOT ,CASE-READY> <NOT ,REG-READ> <NOT ,SCALE-SEEN> <NOT ,SEAL-SEEN>>>
