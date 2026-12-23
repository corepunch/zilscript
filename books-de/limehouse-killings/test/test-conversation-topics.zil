<INSERT-FILE "books-de/limehouse-killings/limehouse-killings">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look">
 <MOVE ,TELEGRAM ,WINNER>
 <SETG HERE ,DINING-ROOM> <MOVE ,WINNER ,HERE>
 <ASSERT-TEXT "meine Handschrift" <CO-RESUME ,CO "frage Lady Ashworth nach dem Telegramm">>
 <ASSERT-TEXT "meine Handschrift" <CO-RESUME ,CO "zeige Lady Ashworth das Telegramm">>
 <SETG HERE ,LIBRARY> <MOVE ,WINNER ,HERE>
 <ASSERT-TEXT "verschlossener Raum" <CO-RESUME ,CO "frage Moriarty nach dem Mord">>
>
