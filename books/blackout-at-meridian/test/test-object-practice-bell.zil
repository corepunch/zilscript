<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <CO-RESUME ,CO "take strap"> <CO-RESUME ,CO "tie strap to rails">
 <CO-RESUME ,CO "rescue tram"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "turn lamp"> <CO-RESUME ,CO "pull lever">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "read tide slate">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "pull red foot bolt">
 <CO-RESUME ,CO "take ferry hook"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "south"> <CO-RESUME ,CO "up">
 <CO-RESUME ,CO "put ferry hook in ferry line">
 <CO-RESUME ,CO "rescue deckhand"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "pull clinic lever"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "read quay manifest"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "east">
 <ASSERT "The clinic route connects to the retained rehearsal rooms"
         <EQUAL? ,HERE ,MD-BELL-BENCH>>
 <ASSERT-TEXT "bare metal" <CO-RESUME ,CO "examine practice bell">>
 <ASSERT "Looking at the bell starts Edda's real visit" ,MD-BELL-NOTICED>
 <CO-RESUME ,CO "take pad"> <CO-RESUME ,CO "take practice bell">
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "look">
 <ASSERT "Edda moves while the player stays in the rehearsal landing"
         <IN? ,MD-EDDA ,MD-COMMON-LANDING> <EQUAL? ,HERE ,MD-COMMON-LANDING>>
 <ASSERT-TEXT "thin, sharp note" <CO-RESUME ,CO "ring practice bell">>
 <ASSERT "The bare bell does not mark a usable note" <NOT ,MD-PRACTICE-HEARD>>
 <ASSERT-TEXT "flexes around the rim" <CO-RESUME ,CO "use felt on practice bell">>
 <ASSERT-TEXT "felt crescent sits snug" <CO-RESUME ,CO "examine practice bell">>
 <ASSERT-TEXT "one low note" <CO-RESUME ,CO "ring practice bell">>
 <ASSERT "The padded note is heard only at the curtain" ,MD-PRACTICE-HEARD>
 <ASSERT-TEXT "takes it in both hands" <CO-RESUME ,CO "give practice bell to Mina">>
 <ASSERT "Bell and mute remain nested at Mina's reach"
         <IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
         <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>>
