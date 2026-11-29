<INSERT-FILE "books/last-broadcast/last-broadcast">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
  <CO-RESUME ,CO "">
  <CO-RESUME ,CO "north">
  <CO-RESUME ,CO "east">
  <ASSERT-TEXT "Saint Bride calling" <CO-RESUME ,CO "listen to ruth">>
  <ASSERT-TEXT "plate faces you" <CO-RESUME ,CO "knock on microphone">>
  <ASSERT-TEXT "I thought the red meant live" <CO-RESUME ,CO "ask ruth about the lamp">>
  <ASSERT-TEXT "I was in the kitchen" <CO-RESUME ,CO "tell ruth about the appeal">>
  <ASSERT "Questions and a live tap do not authenticate the recording" <NOT ,LB-SOUND>>
  <ASSERT "The interview is not an alibi check" <NOT ,LB-RUTH-CLEARED>>
  <CO-RESUME ,CO "east">
  <ASSERT-NOT-TEXT "I thought the red meant live" <CO-RESUME ,CO "ask ruth about the lamp">>
  <CO-RESUME ,CO "south">
  <CO-RESUME ,CO "take stylus">
  <CO-RESUME ,CO "north">
  <CO-RESUME ,CO "use stylus on gramophone">
  <CO-RESUME ,CO "north">
  <CO-RESUME ,CO "east">
  <CO-RESUME ,CO "open sleeve">
  <CO-RESUME ,CO "take disc">
  <CO-RESUME ,CO "west">
  <CO-RESUME ,CO "south">
  <CO-RESUME ,CO "put disc on gramophone">
  <CO-RESUME ,CO "west">
  <CO-RESUME ,CO "east">
  <CO-RESUME ,CO "play gramophone">
  <CO-RESUME ,CO "take disc">
  <CO-RESUME ,CO "west">
  <ASSERT-TEXT "two dry coughs" <CO-RESUME ,CO "show disc to ruth">>
  <ASSERT-TEXT "enough time to go below and come back" <CO-RESUME ,CO "ask ruth about the broadcast">>
  <ASSERT-TEXT "ask the mainland" <CO-RESUME ,CO "knock on the microphone">>
  <ASSERT-TEXT "I was in the kitchen" <CO-RESUME ,CO "listen to ruth">>
  <ASSERT "Ruth's exhibit never clears Edith" <NOT ,LB-EDITH-CLEARED>>
>
