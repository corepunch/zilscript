<INSERT-FILE "books-de/silent-vector/silent-vector">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look">
 <SETG HERE ,CLINIC> <MOVE ,WINNER ,HERE>
 <ASSERT-TEXT "Lies mein Krankenjournal" <CO-RESUME ,CO "frage Mara nach der fünften Person">>
 <ASSERT-TEXT "Lies mein Krankenjournal" <CO-RESUME ,CO "frage Mara nach der Folie">>
 <ASSERT-TEXT "nie körperlich" <CO-RESUME ,CO "frage Mara nach Senns Tochter">>
 <ASSERT-TEXT "nie körperlich" <CO-RESUME ,CO "frage Mara nach Lena Orlov">>
>
