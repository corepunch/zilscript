<INSERT-FILE "books/pocket-weather/pocket-weather">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "look" T>
 <CO-RESUME ,CO "north">
 <ASSERT "At the terrace before any crossing" <EQUAL? ,HERE ,TERRACE>>
 <ASSERT "The spring starts at rest" <EQUAL? ,ROOF-SIGNAL ,ROOF-QUIET>>
 <ASSERT-NOT-TEXT "click, click, clack" <CO-RESUME ,CO "examine warm tiles">>
 <ASSERT-TEXT "click, click, clack" <CO-RESUME ,CO "walk across warm tiles">>
 <ASSERT "Crossing charges in place" <EQUAL? ,HERE ,TERRACE> <EQUAL? ,ROOF-SIGNAL ,ROOF-SET>>
 <ASSERT-NOT-TEXT "click, click, clack" <CO-RESUME ,CO "walk across warm tiles">>
 <ASSERT-TEXT "From the rookery comes Aster's voice" <CO-RESUME ,CO "up">>
 <ASSERT "The approach cue is independent of release" <EQUAL? ,ROOF-SIGNAL ,ROOF-HEARD>>
 <ASSERT-NOT-TEXT "two dry clucks" <CO-RESUME ,CO "touch weather vane">>
 <ASSERT "Touching the wrong part preserves the charge" <EQUAL? ,ROOF-SIGNAL ,ROOF-HEARD>>
 <ASSERT-TEXT "two dry clucks" <CO-RESUME ,CO "touch spring catch">>
 <ASSERT "Releasing the spring consumes it" <EQUAL? ,ROOF-SIGNAL ,ROOF-QUIET>>
 <ASSERT-NOT-TEXT "two dry clucks" <CO-RESUME ,CO "touch spring catch">>>
