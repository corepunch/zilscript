<INSERT-FILE "books/pocket-weather/pocket-weather">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "take weather card">
 <CO-RESUME ,CO "west">
 <ASSERT-TEXT "scorch the weather card" <CO-RESUME ,CO "put weather card on stove">>
 <ASSERT-TEXT "iron is hot enough" <CO-RESUME ,CO "examine oven">>
 <ASSERT-TEXT "little cloud in the flour" <CO-RESUME ,CO "rub flour">>
 <ASSERT "The failed placement does not lose the card" <HELD? ,CARD>>
 <CO-RESUME ,CO "take narrow spoon">
 <CO-RESUME ,CO "east"> <CO-RESUME ,CO "north"> <CO-RESUME ,CO "east">
 <ASSERT-TEXT "narrow, gentle scoop" <CO-RESUME ,CO "scoop channel with card">>
 <ASSERT "Wrong tool leaves the soil alone" <NOT ,GUTTER-READY>>
 <ASSERT-TEXT "No roots break" <CO-RESUME ,CO "scoop channel with spoon">>
 <ASSERT "Literal SCOOP clears the original gutter" ,GUTTER-READY>
 <ASSERT-TEXT "gutter is already clear" <CO-RESUME ,CO "scoop channel with spoon">>
 ;"Exercise the successful DIG branch too; otherwise this tests only repeats."
 <SETG GUTTER-READY <>>
 <ASSERT-NOT-TEXT "slow and tedious" <CO-RESUME ,CO "dig channel with spoon">>
 <ASSERT "Literal DIG clears a fresh gutter" ,GUTTER-READY>>
