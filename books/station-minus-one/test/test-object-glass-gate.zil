<INSERT-FILE "books/station-minus-one/station-minus-one">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "take puck">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "put puck in cradle"> <CO-RESUME ,CO "push stud"> <CO-RESUME ,CO "take puck">
 <CO-RESUME ,CO "west"> <CO-RESUME ,CO "west">
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "north"> <CO-RESUME ,CO "up">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "take ribbon">
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "take wedge"> <CO-RESUME ,CO "west"> <CO-RESUME ,CO "south">
 <ASSERT-TEXT "blows back over your knuckles" <CO-RESUME ,CO "put ribbon on test grille">>
 <CO-RESUME ,CO "south">
 <ASSERT-TEXT "give me something I can see move" <CO-RESUME ,CO "ring work bell">>
 <ASSERT "Calder starts at the landing and is visible after a valid call"
         <IN? ,SN-CALDER ,SN-GLASS-LANDING> <NOT <FSET? ,SN-CALDER ,INVISIBLE>>>
 <CO-RESUME ,CO "north">
 <ASSERT-TEXT "stops opposite the test grille" <CO-RESUME ,CO "listen to ribbon">>
 <ASSERT "The actor is where the story said she walked" <IN? ,SN-CALDER ,SN-GLASS-WATCH>>
 <CO-RESUME ,CO "north"> <CO-RESUME ,CO "northeast">
 <ASSERT-TEXT "You've half a minute" <CO-RESUME ,CO "look at gate">>
 <ASSERT "A hold is not the lasting state" <IN? ,SN-CALDER ,SN-GLASS-TURN>
         <NOT ,SN-WEDGE-SEATED>>
 <ASSERT-TEXT "lower safety notch" <CO-RESUME ,CO "northeast">>
 <ASSERT-TEXT "would jump back out" <CO-RESUME ,CO "put puck in lower notch">>
 <ASSERT "Refusing does not remove the calibration weight" <HELD? ,TEST-PUCK>>
 <ASSERT-TEXT "gate doesn't move" <CO-RESUME ,CO "put rubber wedge in safety notch">>
 <ASSERT "The material object braces the gate" <IN? ,SN-GLASS-WEDGE ,SN-GLASS-NOTCH>
         ,SN-WEDGE-SEATED>
 <CO-RESUME ,CO "northeast">
 <ASSERT "The shortcut reaches Watch Platform, not a berth" <EQUAL? ,HERE ,SN-CHECKCOAT>
         <EQUAL? ,STATION-END 0>>
 <CO-RESUME ,CO "southwest">
 <ASSERT-TEXT "gate shuts" <CO-RESUME ,CO "take rubber wedge">>
 <ASSERT "Recovering the wedge shuts both approaches" <HELD? ,SN-GLASS-WEDGE>
         <NOT ,SN-WEDGE-SEATED>>>
