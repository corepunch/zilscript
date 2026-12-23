<INSERT-FILE "books/last-broadcast/last-broadcast">
<GLOBAL CO <CO-CREATE GO>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "n">
 <CO-RESUME ,CO "e">
 <ASSERT-TEXT "I heard Ada all through" <CO-RESUME ,CO "ask Ruth about last broadcast">>
 <ASSERT-TEXT "glass in it" <CO-RESUME ,CO "ask Ruth about Edith">>
 <ASSERT-TEXT "figures in the wage ledger" <CO-RESUME ,CO "ask Ruth about wages">>
 <ASSERT "Conversation alone does not clear Ruth" <NOT ,LB-RUTH-CLEARED>>
>
