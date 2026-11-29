<INSERT-FILE "books/limehouse-killings/limehouse-killings">

<GLOBAL CO <CO-CREATE GO T>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "">
 <CO-RESUME ,CO "n">
 <CO-RESUME ,CO "d">
 <CO-RESUME ,CO "w">
 <CO-RESUME ,CO "d">
 <CO-RESUME ,CO "w">
 <CO-RESUME ,CO "w">
 <CO-RESUME ,CO "w">
 <ASSERT-TEXT "can't reach it from this window" <CO-RESUME ,CO "close canvas blind">>
 <ASSERT "Showing a landscape does not grant reach" <FSET? ,LH-COURT-BLIND ,OPENBIT>>
 <CO-RESUME ,CO "s">
 <CO-RESUME ,CO "e">
 <ASSERT-TEXT "Not in front of that glass" <CO-RESUME ,CO "ask nell about statement">>
 <CO-RESUME ,CO "s">
 <ASSERT-TEXT "lower the canvas" <CO-RESUME ,CO "pull blind">>
 <ASSERT "The pole changes the real blind" <NOT <FSET? ,LH-COURT-BLIND ,OPENBIT>>>
 <CO-RESUME ,CO "n">
 <ASSERT-TEXT "A glove is what I saw" <CO-RESUME ,CO "ask nell baines about testimony">>
 <ASSERT-TEXT "chair sideways" <CO-RESUME ,CO "look">>
 <ASSERT "Private confidence did not file evidence or interview a suspect"
  <AND ,LH-NELL-SPOKE <NOT ,LH-WITNESS-LOGGED> <ZERO? ,SUSPECTS-INTERVIEWED>
       <ZERO? ,EVIDENCE-FOUND> <NOT ,INSPECTOR-PRESENT>>>
 <CO-RESUME ,CO "s">
 <ASSERT-TEXT "clear line" <CO-RESUME ,CO "open blind">>
 <CO-RESUME ,CO "n">
 <ASSERT-TEXT "Not in front of that glass" <CO-RESUME ,CO "ask nell about testimony">>
 <ASSERT "Reopening the blind does not erase her memory" ,LH-NELL-SPOKE>>
