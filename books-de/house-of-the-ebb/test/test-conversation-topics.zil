<INSERT-FILE "books-de/house-of-the-ebb/house-of-the-ebb">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look">
 <ASSERT-TEXT "Mein Becher" <CO-RESUME ,CO "frage Kit nach der Tasse">>
 <ASSERT-TEXT "auf mich warten" <CO-RESUME ,CO "frage Kit nach dem Versprechen">>
 <ASSERT-TEXT "Die letzte Fähre" <CO-RESUME ,CO "frage Kit nach der letzten Fähre">>
>
