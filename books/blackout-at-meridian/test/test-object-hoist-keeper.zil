<INSERT-FILE "books/blackout-at-meridian/blackout-at-meridian">
<GLOBAL CO <CO-CREATE GO>>

<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "" T>
 <CO-RESUME ,CO "take strap"> <CO-RESUME ,CO "tie strap to rails">
 <CO-RESUME ,CO "rescue tram"> <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "turn lamp"> <CO-RESUME ,CO "pull lever">
 <CO-RESUME ,CO "south">
 <CO-RESUME ,CO "take pin">
 <ASSERT-TEXT "both holes" <CO-RESUME ,CO "put pin in keeper">>
 <ASSERT "The keeper contains the pin before movement"
         <IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>>
 <ASSERT-TEXT "Fingers in" <CO-RESUME ,CO "pull travel handle">>
 <CO-RESUME ,CO "wait">
 <ASSERT-TEXT "upper sill is level now" <CO-RESUME ,CO "wait">>
 <ASSERT "Pinned cargo stays in the real cup at the upper sill"
         ,MD-CAGE-HIGH <IN? ,MD-CHALK-TUBE ,MD-TOOL-CUP>>
 <ASSERT-TEXT "flat, worn side" <CO-RESUME ,CO "take tube">>
 <ASSERT-TEXT "Fingers in" <CO-RESUME ,CO "pull travel handle">>
 <CO-RESUME ,CO "wait"> <CO-RESUME ,CO "wait">
 <ASSERT "The same cradle returns to its lower sill"
         ,MD-CAGE-LOW <NOT ,MD-CAGE-HIGH> <0? ,MD-CAGE-PHASE>>>
