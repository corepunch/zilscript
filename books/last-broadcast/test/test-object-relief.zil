<INSERT-FILE "books/last-broadcast/last-broadcast">
<GLOBAL CO <CO-CREATE GO T>>
<ROUTINE RUN-TEST ()
 <CO-RESUME ,CO "">
 <CO-RESUME ,CO "n">
 <CO-RESUME ,CO "w">
 <CO-RESUME ,CO "w">
 <ASSERT-TEXT "Bess sent me a parcel that was warm" <CO-RESUME ,CO "ask tomas about relief">>
 <CO-RESUME ,CO "n">
 <CO-RESUME ,CO "w">
 <ASSERT-TEXT "stocking feet" <CO-RESUME ,CO "examine tracks">>
 <CO-RESUME ,CO "w">
 <ASSERT-TEXT "not written" <CO-RESUME ,CO "read packing lesson">>
 <CO-RESUME ,CO "w">
 <ASSERT-TEXT "wool sits on the low shelf" <CO-RESUME ,CO "look through iron grille">>
 <ASSERT-NOT-TEXT "Taken" <CO-RESUME ,CO "take parcel">>
 <ASSERT "Visible across the grille is not reachable" <IN? ,LB-WOOL-PARCEL ,LB-RELIEF-SHELF>>
 <CO-RESUME ,CO "n">
 <ASSERT-TEXT "thumbprint" <CO-RESUME ,CO "examine latch">>
 <CO-RESUME ,CO "enter door">
 <ASSERT-TEXT "see the trestle" <CO-RESUME ,CO "look through grille">>
 <CO-RESUME ,CO "take parcel">
 <ASSERT-TEXT "Leave other things out" <CO-RESUME ,CO "put casebook in parcel">>
 <ASSERT "Casebook is still safely held" <HELD? ,LB-CASEBOOK>>
 <ASSERT-TEXT "NORA DUNN" <CO-RESUME ,CO "read embroidered strip">>
 <CO-RESUME ,CO "take strip">
 <CO-RESUME ,CO "w">
 <ASSERT-TEXT "WITH SHOES" <CO-RESUME ,CO "read marks">>
 <CO-RESUME ,CO "s">
 <CO-RESUME ,CO "enter hatch">
 <ASSERT-TEXT "one good hand" <CO-RESUME ,CO "examine stretcher">>
 <CO-RESUME ,CO "w">
 <ASSERT-TEXT "don't need to read that" <CO-RESUME ,CO "give strip to len">>
 <ASSERT-TEXT "Close the parcel first" <CO-RESUME ,CO "give parcel to len">>
 <CO-RESUME ,CO "close parcel">
 <ASSERT-TEXT "Go and ask her" <CO-RESUME ,CO "give parcel to len">>
 <ASSERT "Wrong recipient and unsafe attempts keep both goods"
         <AND <HELD? ,LB-WOOL-PARCEL> <HELD? ,LB-NAME-STRIP> <ZERO? ,LB-RELIEF-SENT>>>
 <CO-RESUME ,CO "e">
 <CO-RESUME ,CO "e">
 <ASSERT-TEXT "wooden spoon" <CO-RESUME ,CO "listen to basin">>
 <CO-RESUME ,CO "e">
 <ASSERT-TEXT "basket handles" <CO-RESUME ,CO "examine wall">>
 <CO-RESUME ,CO "n">
 <CO-RESUME ,CO "w">
 <ASSERT-TEXT "There she is" <CO-RESUME ,CO "show strip to bess">>
 <ASSERT "Looking is not giving" <HELD? ,LB-NAME-STRIP>>
 <ASSERT-TEXT "Trust wool to get there first" <CO-RESUME ,CO "give strip to bess">>
 <ASSERT-TEXT "Nora Carter now" <CO-RESUME ,CO "ask bess about relief">>
 <CO-RESUME ,CO "n">
 <ASSERT-TEXT "three dried feet of glaze" <CO-RESUME ,CO "look under saucers">>
 <CO-RESUME ,CO "w">
 <CO-RESUME ,CO "w">
 <CO-RESUME ,CO "w">
 <CO-RESUME ,CO "s">
 <CO-RESUME ,CO "d">
 <CO-RESUME ,CO "w">
 <ASSERT-TEXT "That looks dry" <CO-RESUME ,CO "show parcel to len">>
 <ASSERT-TEXT "thing that stays has stayed" <CO-RESUME ,CO "give parcel to len">>
 <ASSERT-TEXT "lifting knots hold" <CO-RESUME ,CO "take parcel from sling">>
 <ASSERT-TEXT "folded wool keeps" <CO-RESUME ,CO "search parcel">>
 <ASSERT "Two homes for two physical items, no progress in the case"
         <AND <EQUAL? ,LB-RELIEF-SENT 1> <IN? ,LB-WOOL-PARCEL ,LB-LOAD-SLING>
              <IN? ,LB-NAME-STRIP ,LB-BESS>
              <NOT <OR ,LB-CLOCK ,LB-SOUND ,LB-PROVENANCE ,LB-TRACE ,LB-WEAPON
                       ,LB-ROUTE ,LB-MOTIVE ,LB-RECONSTRUCTED ,LB-WON>>>>>
