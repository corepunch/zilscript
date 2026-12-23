<INSERT-FILE "books/museum-unsent-signals/museum-unsent-signals">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <ASSERT-TEXT "your own footsteps" <CO-RESUME ,CO "listen">>
 <ASSERT-TEXT "forty years" <CO-RESUME ,CO "read plaque">>
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "rings softly" <CO-RESUME ,CO "knock on cases">>
 <ASSERT-TEXT "take them for damage" <CO-RESUME ,CO "examine spool">>
 <CO-RESUME ,CO "take spool"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north">
 <ASSERT-TEXT "The basin is empty" <CO-RESUME ,CO "push stud">>
 <ASSERT "an empty audition cannot authorize routing" <NOT ,SIGNAL-HEARD>>
 <CO-RESUME ,CO "put spool in basin">
 <ASSERT "playing medium is in the basin" <IN? ,MESSAGE-SPOOL ,READING-BASIN>>
 <ASSERT-TEXT "asks for the kind of address" <CO-RESUME ,CO "push stud">>
 <ASSERT "audition alone cannot authorize routing" <NOT ,SIGNAL-HEARD>>
 <ASSERT-TEXT "The keys stay dark" <CO-RESUME ,CO "push return key">>
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "west">
 <ASSERT-TEXT "two hollows" <CO-RESUME ,CO "sit on bench">>
 <ASSERT-TEXT "not the spool itself" <CO-RESUME ,CO "read diagram">>
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "loose hinge" <CO-RESUME ,CO "examine lens">>
 <ASSERT "examining the lens is not tilting it" <NOT ,LENS-READ>>
 <ASSERT-TEXT "RETURN ONLY" <CO-RESUME ,CO "tilt lens">>
 <ASSERT "turned lens exposed the legend" ,LENS-READ>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north">
 <ASSERT-TEXT "whisper of tape" <CO-RESUME ,CO "listen to spool">>
 <ASSERT-TEXT "spindle is already turning" <CO-RESUME ,CO "turn spool">>
 <ASSERT "looking for sound did not audition the loaded tape" <NOT ,SIGNAL-HEARD>>
 <ASSERT-TEXT "only reads them as the tape plays" <CO-RESUME ,CO "push return key">>
 <ASSERT-TEXT "Neither will send her voice" <CO-RESUME ,CO "push audition stud">>
 <ASSERT "routing is unlocked after replay" ,SIGNAL-HEARD>
 <ASSERT-TEXT "both sending keys go dark" <CO-RESUME ,CO "remove spool from basin">>
 <ASSERT "the spool is held after removal" <IN? ,MESSAGE-SPOOL ,WINNER>>
 <ASSERT "removal clears authorization" <NOT ,SIGNAL-HEARD>>
 <ASSERT-TEXT "The keys stay dark" <CO-RESUME ,CO "press memorial key">>
 <ASSERT "a removed spool cannot trigger an ending" <EQUAL? ,MUSEUM-END 0>>
 <CO-RESUME ,CO "put spool on basin">
 <ASSERT-TEXT "The keys stay dark" <CO-RESUME ,CO "push return key">>
 <ASSERT "reloading alone cannot trigger an ending" <EQUAL? ,MUSEUM-END 0>>
 <ASSERT-TEXT "private return register" <CO-RESUME ,CO "play spool">>
 <ASSERT-TEXT "ENDING: PRIVATE RETURN" <CO-RESUME ,CO "push return key">>
 <ASSERT "private destination" <EQUAL? ,MUSEUM-END 1>>
 <ASSERT-TEXT "At dawn the museum closes forever" <CO-RESUME ,CO "restart">>
 <ASSERT "restart clears lens and audition" <NOT <OR ,LENS-READ ,SIGNAL-HEARD>>>
 <ASSERT "restart restores spool" <IN? ,MESSAGE-SPOOL ,DEAD-LETTERS>>
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "tilt lens"> <CO-RESUME ,CO "take spool">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north"> <CO-RESUME ,CO "put spool in basin"> <CO-RESUME ,CO "push stud">
 <ASSERT-TEXT "minute without the voice" <CO-RESUME ,CO "push memorial key">>
 <ASSERT "public quiet not private reply" <EQUAL? ,MUSEUM-END 2>>>
