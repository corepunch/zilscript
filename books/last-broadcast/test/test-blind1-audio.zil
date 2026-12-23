; The opening points to the casebook, which carries the audio evidence.
<INSERT-FILE "books/last-broadcast/last-broadcast">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
 <ASSERT-TEXT "Your casebook records the time of his last broadcast." <CO-RESUME ,CO "">>
 <ASSERT-TEXT "9:17 the appeal began; at 9:21 Vane was found" <CO-RESUME ,CO "read casebook">>
 <ASSERT-TEXT "two coughs, then “Even this old island can learn to speak.”" <CO-RESUME ,CO "examine casebook">>
>
