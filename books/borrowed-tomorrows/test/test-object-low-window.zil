<INSERT-FILE "books/borrowed-tomorrows/borrowed-tomorrows">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "open cabinet"> <CO-RESUME ,CO "take leaf">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "knock on louver bell"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "lower bell guard"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "open sky shutter">
 <ASSERT "The existing repair opens the actual shutter" <FSET? ,BT-SKY-SHUTTER ,OPENBIT> ,BT-ROOF-DONE>
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "pale line leads down" <CO-RESUME ,CO "turn wall mirror">>
 <CO-RESUME ,CO "down"> <CO-RESUME ,CO "take two-moon stencil"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "would only stop it" <CO-RESUME ,CO "put leaf in window slot">>
 <ASSERT "The borrowed page stays in hand" <HELD? ,LEAF>>
 <ASSERT-TEXT "Without light" <CO-RESUME ,CO "put stencil in window slot">>
 <ASSERT "The stencil in darkness is not a signal" <EQUAL? ,BT-LOW-WINDOW-PHASE 0>>
 <ASSERT-TEXT "Two small moons" <CO-RESUME ,CO "raise green blind">>
 <ASSERT-TEXT "already held open" <CO-RESUME ,CO "open blind">>
 <ASSERT-TEXT "Two more lines" <CO-RESUME ,CO "look">>
 <ASSERT "A voice is not a received slip yet" <FSET? ,BT-LOW-REPLY ,INVISIBLE> <NOT ,BT-WINDOW-ANSWERED>>
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "there is no reply" <CO-RESUME ,CO "look in basket">>
 <ASSERT-TEXT "reply skims down the wire" <CO-RESUME ,CO "listen to return basket">>
 <ASSERT "The reply is a physical object in the basket"
         <IN? ,BT-LOW-REPLY ,BT-RETURN-BASKET> <NOT <FSET? ,BT-LOW-REPLY ,INVISIBLE>>>
 <ASSERT-TEXT "Can we do the next one tomorrow?" <CO-RESUME ,CO "read reply">>
 <CO-RESUME ,CO "take slip"> <CO-RESUME ,CO "north">
 <ASSERT-TEXT "would only stop it" <CO-RESUME ,CO "put reply slip in window slot">>
 <ASSERT "Neither the reply nor the old loan is consumed" <HELD? ,BT-LOW-REPLY> <HELD? ,LEAF> ,ON-LOAN>>
