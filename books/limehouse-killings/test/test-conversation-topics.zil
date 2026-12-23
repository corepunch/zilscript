<INSERT-FILE "books/limehouse-killings/limehouse-killings">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look">
 <MOVE ,TELEGRAM ,WINNER>
 <SETG HERE ,DINING-ROOM> <MOVE ,WINNER ,HERE>
 <ASSERT-TEXT "my handwriting" <CO-RESUME ,CO "ask lady ashworth about telegram">>
 <ASSERT-TEXT "my handwriting" <CO-RESUME ,CO "show telegram to lady ashworth">>
 <SETG HERE ,LIBRARY> <MOVE ,WINNER ,HERE>
 <ASSERT-TEXT "locked room establishes" <CO-RESUME ,CO "ask moriarty about murder">>
>
