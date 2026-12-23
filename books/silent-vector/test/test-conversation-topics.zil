<INSERT-FILE "books/silent-vector/silent-vector">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look">
 <SETG HERE ,CLINIC> <MOVE ,WINNER ,HERE>
 <ASSERT-TEXT "Read my clinical log" <CO-RESUME ,CO "ask mara about the fifth person">>
 <ASSERT-TEXT "Read my clinical log" <CO-RESUME ,CO "ask mara about foil">>
 <ASSERT-TEXT "never received" <CO-RESUME ,CO "ask mara about Senn’s daughter">>
 <ASSERT-TEXT "never received" <CO-RESUME ,CO "ask mara about Lena Orlov">>
>
