<INSERT-FILE "books/house-of-the-ebb/house-of-the-ebb">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look">
 <ASSERT-TEXT "My mug?" <CO-RESUME ,CO "ask kit about mug">>
 <ASSERT-TEXT "wait for me" <CO-RESUME ,CO "ask kit about promise">>
 <ASSERT-TEXT "The last ferry" <CO-RESUME ,CO "ask kit about the last ferry">>
>
