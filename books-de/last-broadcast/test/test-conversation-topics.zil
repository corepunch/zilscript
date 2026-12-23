<INSERT-FILE "books-de/last-broadcast/last-broadcast">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "n">
 <CO-RESUME ,CO "o">
 <ASSERT-TEXT "9:16" <CO-RESUME ,CO "erzähle Ruth von Vane">>
 <ASSERT-TEXT "während des gesamten Aufrufs" <CO-RESUME ,CO "frage Ruth nach Ada">>
 <ASSERT-TEXT "Glasscherben" <CO-RESUME ,CO "frage Ruth nach Edith">>
 <ASSERT-TEXT "Zahlen im Lohnbuch" <CO-RESUME ,CO "frage Ruth nach den Löhnen">>
 <ASSERT-TEXT "Lampe" <CO-RESUME ,CO "frage Ruth nach dem roten Licht">>
 <ASSERT "Conversation alone does not clear Ruth" <NOT ,LB-RUTH-CLEARED>>
>
