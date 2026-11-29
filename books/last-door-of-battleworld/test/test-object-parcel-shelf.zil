<INSERT-FILE "books/last-door-of-battleworld/last-door-of-battleworld">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "">
 <CO-RESUME ,CO "choose storm">
 <CO-RESUME ,CO "take coil">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "put coil in relay">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "pull winch">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "north">
 <CO-RESUME ,CO "east">
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "loop of wire" <CO-RESUME ,CO "examine horse">>
 <ASSERT-TEXT "bars are too close" <CO-RESUME ,CO "take horse">>
 <ASSERT "The visible horse is not reachable with the hatch shut"
         <IN? ,BW-TIN-HORSE ,BW-PARCEL-HATCH> <NOT <FSET? ,BW-PARCEL-HATCH ,OPENBIT>>>
 <CO-RESUME ,CO "down">
 <ASSERT-TEXT "you can pull" <CO-RESUME ,CO "push slider">>
 <ASSERT-TEXT "stops on the felt" <CO-RESUME ,CO "pull slider">>
 <ASSERT-TEXT "nothing left" <CO-RESUME ,CO "pull slider">>
 <ASSERT "One physical horse, moved through the shelf"
         <IN? ,BW-TIN-HORSE ,BW-PARCEL-TRAY> <IN? ,BW-PARCEL-WEIGHT ,BW-PARCEL-SCALE>>
 <CO-RESUME ,CO "take horse">
 <CO-RESUME ,CO "east">
 <ASSERT-TEXT "coat at last" <CO-RESUME ,CO "give horse to Tavi">>
 <ASSERT-TEXT "loop of wire" <CO-RESUME ,CO "examine horse">>
 <ASSERT-TEXT "No need to take it away again" <CO-RESUME ,CO "take horse">>
 <ASSERT "The deposit remains visible beside its new custodian, with the old evacuation untouched"
         <IN? ,BW-TIN-HORSE ,BW-TAVI-BENCH> <NOT ,BW-EVAC-ROUTE>>>
