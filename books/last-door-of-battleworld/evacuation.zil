;"A storm divides the evacuation. Signals, supplies and the return circuit
  stay usable independently of the hero's power checks."

<GLOBAL BW-PASSENGERS-READ <>>
<GLOBAL BW-CISTERN-SET <>>
<GLOBAL BW-PLANK-DOWN <>>
<GLOBAL BW-SURVEY-READ <>>
<GLOBAL BW-VANE-READ <>>
<GLOBAL BW-SIGNAL-PINNED <>>
<GLOBAL BW-SIGNAL-ROUTE <>>
<GLOBAL BW-FAMILIES-MATCHED <>>
<GLOBAL BW-SCREEN-SET <>>
<GLOBAL BW-FERRY-SET <>>
<GLOBAL BW-GRAIN-READY <>>
<GLOBAL BW-RATIONS-READY <>>
<GLOBAL BW-MUSTER-ROUTE <>>
<GLOBAL BW-EVAC-ROUTE <>>
<GLOBAL BW-DOCK-READ <>>
<GLOBAL BW-BRAKE-SET <>>
<GLOBAL BW-RETURN-CHART-READ <>>
<GLOBAL BW-ECHO-HEARD <>>
<GLOBAL BW-BALLAST-LINKED <>>
<GLOBAL BW-RETURN-READY <>>

<ROUTINE BWX-PASSENGERS-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (,EVACUATED
               <SETG BW-PASSENGERS-READ T>
               <TELL "The skiff passengers are all on the board. One of them, Ren, has asked to stay beside her grandfather. Copy their names for the village. The ridge is quicker on foot. The canal ferry can carry people who need a rest." CR>)
              (T <TELL "There is space for the people from the skiff. Bring them ashore and their names can be entered here." CR>)>)>>

<ROUTINE BWX-WATER-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The waterwheel feeds the canal. Turn it to raise the waiting ferry to its landing." CR>)
       (<VERB? MOVE PUSH TURN BW-TURN USE>
        <COND (,BW-CISTERN-SET <TELL "The wheel is latched open. Water is still flowing toward the canal." CR>)
              (T <SETG BW-CISTERN-SET T>
                 <TELL "Water climbs above the old tide mark and spills into the canal. Far below, a ferry rises from the mud." CR>)>)>>

<ROUTINE BWX-PLANK-F ()
 <COND (<VERB? EXAMINE>
        <COND (,BW-PLANK-DOWN <TELL "The gangplank lies level across the gap." CR>)
              (T <TELL "Push the gangplank over its balance point to reach the survey station." CR>)>)
       (<VERB? PUSH MOVE BW-PULL BW-TURN USE>
        <COND (,BW-PLANK-DOWN <TELL "The gangplank is already down." CR>)
              (T <SETG BW-PLANK-DOWN T>
                 <TELL "The gangplank tips over and rests on the far stone. The survey station is north." CR>)>)>>

<ROUTINE BWX-SURVEY-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG BW-SURVEY-READ T>
        <TELL "The survey chart has two lines. The blue ridge path serves people who can walk in the wind. The amber canal path lets them ride, but its ferry sits too low until the cistern fills. The gatehouse signal tells the crew which line to work." CR>)>>

<ROUTINE BWX-VANE-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG BW-VANE-READ T>
        <TELL "The vane drops when the gusts come from below. The wind screen at Mill Walk should face the valley to keep the ridge crossing calm." CR>)>>

<ROUTINE BWX-FLARE-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <COND (<FSET? ,BWX-FLARE-LOCKER ,OPENBIT>
               <TELL "The locker is open. Look for a flag with a loop to clip to " THE ,BWX-SIGNAL-MAST ,PERIOD>)
              (T <TELL "The flare locker has a loose lid. You can open it by hand." CR>)>)
       (<VERB? OPEN>
        <FSET ,BWX-FLARE-LOCKER ,OPENBIT>
        <COND (<IN? ,BWX-SIGNAL-FLAG ,BWX-FLARE-LOCKER>
               <TELL "Inside the locker is a folded signal flag." CR>)
              (T <TELL "The signal flag is out of the locker." CR>)>)>>

<ROUTINE BWX-FLAG-F ()
 <COND (<VERB? EXAMINE>
        <TELL "One face is blue, the other amber. A sewn loop fits " THE ,BWX-SIGNAL-MAST ,PERIOD>)>>

<ROUTINE BWX-MAST-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSO ,BWX-SIGNAL-FLAG> <EQUAL? ,PRSI ,BWX-SIGNAL-MAST>>
        <COND (,BW-SIGNAL-PINNED <TELL "The flag is already pinned." CR>)
              (<IN? ,BWX-SIGNAL-FLAG ,WINNER>
               <SETG BW-SIGNAL-PINNED T>
               <REMOVE ,BWX-SIGNAL-FLAG>
               <TELL "The loop catches. From the gatehouse you can lift either face of the same flag." CR>)
              (T <TELL "You need to have the signal flag in hand." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (,BW-SIGNAL-PINNED <TELL "The flag is attached. The two levers in the gatehouse decide which face the crew sees." CR>)
              (T <TELL "There is an empty catch. Put the signal flag in " THE ,BWX-SIGNAL-MAST ,PERIOD>)>)>>

<ROUTINE BWX-ROUTE-LEVER-F ("AUX" ROUTE)
 <SET ROUTE <COND (<EQUAL? ,PRSO ,BWX-RIDGE-LEVER> 1) (T 2)>>
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? .ROUTE 1>
               <TELL "Pull the ridge lever to send the crew to Mill Walk. The walkers will use the wind screen." CR>)
              (T <TELL "Pull the canal lever to send the crew to Reed Path. The ferry needs water from the cistern." CR>)>)
       (<VERB? MOVE PUSH BW-PULL BW-TURN USE>
        <COND (,BW-EVAC-ROUTE <TELL "The receiving gate is open. People are already on the route they agreed to." CR>)
              (<NOT ,BW-SURVEY-READ> <TELL "The lever sends a crew to a path below. Read the survey chart so you know whom that path will serve." CR>)
              (<NOT ,BW-PASSENGERS-READ> <TELL "The crew needs to know who is coming. Read the passenger board in the dispatch yard after rescuing the skiff." CR>)
              (<NOT ,BW-SIGNAL-PINNED> <TELL "The lever tugs an empty line. Fit the flag to the mast in the signal loft." CR>)
              (<EQUAL? .ROUTE ,BW-SIGNAL-ROUTE> <TELL "That route is already showing." CR>)
              (T <SETG BW-SIGNAL-ROUTE .ROUTE>
                 <COND (<EQUAL? .ROUTE 1>
                        <TELL "The flag shows blue. The dispatch crew heads for Mill Walk beyond the village commons. The camp steps are open below you." CR>)
                       (T <TELL "The flag shows amber. The dispatch crew takes the canal path at the village commons. The camp steps are open below you." CR>)>)>)>>

<ROUTINE BW-RIDGE-PATH ()
 <COND (<EQUAL? ,BW-SIGNAL-ROUTE 1> ,BWX-MILL-WALK)
       (T <TELL "There is no crew on Mill Walk. Send the blue ridge signal from the gatehouse to use that path." CR> <RFALSE>)>>

<ROUTINE BW-CANAL-PATH ()
 <COND (<EQUAL? ,BW-SIGNAL-ROUTE 2> ,BWX-REED-PATH)
       (T <TELL "There is no crew on Reed Path. Send the amber canal signal from the gatehouse to use that path." CR> <RFALSE>)>>

<ROUTINE BWX-FAMILY-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (,BW-PASSENGERS-READ
               <SETG BW-FAMILIES-MATCHED T>
               <TELL "You match the families to the names from the passenger board. Ren has drawn a loop around herself and her grandfather. You leave their names together for " THE ,BWX-MUSTER-ROLL ,PERIOD>)
              (T <TELL "The family board has spaces beside several names. The passenger board in the dispatch yard will tell you who came off the skiff." CR>)>)>>

<ROUTINE BWX-SCREEN-F ()
 <COND (<VERB? EXAMINE> <TELL "The wind screen swivels on its foot. The weather vane on the bluff can tell you which way to set it." CR>)
       (<VERB? PUSH MOVE BW-TURN USE>
        <COND (<NOT ,BW-VANE-READ>
               <TELL "The wind could catch either face. Check the weather vane on Beacon Bluff before setting the screen." CR>)
              (,BW-SCREEN-SET <TELL "The screen is already shielding the walk." CR>)
              (T <SETG BW-SCREEN-SET T>
                 <TELL "You set the screen toward the valley. In the quiet behind it, Ren takes her grandfather's arm and the two walk through." CR>)>)>>

<ROUTINE BWX-FERRY-F ()
 <COND (<VERB? EXAMINE> <TELL "The ferry chain can bring the ferry to the landing, once the cistern has raised the water." CR>)
       (<VERB? PUSH MOVE BW-PULL USE>
        <COND (<NOT ,BW-CISTERN-SET>
               <TELL "The ferry digs into the mud. Turn the waterwheel at the rain cistern to lift it." CR>)
              (,BW-FERRY-SET <TELL "The ferry is already tied to the landing." CR>)
              (T <SETG BW-FERRY-SET T>
                 <TELL "The ferry noses up against the landing. Ren's grandfather sits down in the bow and holds a place at his side." CR>)>)>>

<ROUTINE BWX-GRAIN-F ()
 <COND (<VERB? EXAMINE> <TELL "There is enough dry grain for the walk or the boat. Pull the scoop through it and fill the meal sacks." CR>)
       (<VERB? MOVE PUSH BW-PULL USE>
        <COND (,BW-GRAIN-READY <TELL "The sacks for the journey are already full." CR>)
              (T <SETG BW-GRAIN-READY T>
                 <TELL "You fill enough sacks for everyone on the family board. The granary runner takes them into the assembly room." CR>)>)>>

<ROUTINE BWX-RATIONS-F ()
 <COND (<VERB? EXAMINE> <TELL "The ration chest has separate bundles for families traveling together." CR>)
       (<VERB? OPEN USE>
        <COND (<NOT ,BW-GRAIN-READY> <TELL "The chest is empty. Fill the meal sacks with the grain scoop in the granary." CR>)
              (<NOT ,BW-FAMILIES-MATCHED> <TELL "The grain is here. Check the family board in the commons so each bundle goes to the right people." CR>)
              (,BW-RATIONS-READY <TELL "The bundles have already gone to the families." CR>)
              (T <SETG BW-RATIONS-READY T>
                 <FSET ,BWX-RATION-CHEST ,OPENBIT>
                 <TELL "You open the chest and divide the bundles by household. Everyone going to the receiving gate has food for the crossing." CR>)>)>>

<ROUTINE BWX-MUSTER-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,BW-RATIONS-READY> <TELL "The roll has names, but the travelers still need their bundles from " THE ,BWX-RATION-CHEST ,PERIOD>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 1>
               <COND (,BW-SCREEN-SET <SETG BW-MUSTER-ROUTE 1>
                      <TELL "Everyone is accounted for on the ridge list. The receiving gate can open." CR>)
                     (T <TELL "The ridge walkers are waiting for the wind screen at Mill Walk." CR>)>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 2>
               <COND (,BW-FERRY-SET <SETG BW-MUSTER-ROUTE 2>
                      <TELL "Everyone is accounted for on the ferry list. The receiving gate can open." CR>)
                     (T <TELL "The canal group is waiting for the ferry at Reed Path." CR>)>)
              (T <TELL "The muster room is waiting for the gatehouse signal." CR>)>)>>

<ROUTINE BWX-RECEIVE-F ()
 <COND (<VERB? EXAMINE> <TELL "Open this gate after the muster roll confirms everybody is here." CR>)
       (<VERB? CLOSE>
        <COND (,BW-EVAC-ROUTE <TELL "A catch holds it open for the families." CR>)
              (T <TELL "The receiving gate is already closed." CR>)>)
       (<VERB? OPEN MOVE PUSH USE>
        <COND (,BW-EVAC-ROUTE <TELL "The receiving gate is open. The families are waiting under cover." CR>)
              (<OR <NOT ,BW-MUSTER-ROUTE> <NOT <EQUAL? ,BW-MUSTER-ROUTE ,BW-SIGNAL-ROUTE>>>
               <TELL "Check the muster roll for the route currently showing. Everyone needs to be accounted for before the gate opens." CR>)
              (T <SETG BW-EVAC-ROUTE ,BW-MUSTER-ROUTE>
                 <FSET ,BWX-RECEIVING-GATE ,OPENBIT>
                 <COND (<EQUAL? ,BW-EVAC-ROUTE 1>
                        <TELL "The ridge crew brings the last walkers under cover. Ren taps her grandfather's boot to show him they made it." CR>)
                       (T <TELL "The ferry crew brings its passengers under cover. Ren makes her grandfather laugh by calling him captain." CR>)>
                 <TELL "The people are ready for a way home. Take the stair down to the market for the Loom or the Worldship." CR>)>)>>

<ROUTINE BWX-DOCK-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG BW-DOCK-READ T>
        <TELL "The slate warns that the converter rocks the deck once each cycle. Push the bridge brake when the deck dips on your side. A return chart in the map vault shows where power can go." CR>)>>

<ROUTINE BWX-BRAKE-F ()
 <COND (<VERB? EXAMINE> <TELL "The bridge brake has a tooth that must take the deck's weight. Check the dock slate for when to push it." CR>)
       (<VERB? PUSH MOVE BW-TURN USE>
        <COND (<NOT ,BW-DOCK-READ> <TELL "The deck is rising under the brake. Read the dock slate so you know when to set it." CR>)
              (,BW-BRAKE-SET <TELL "The brake is holding the deck level." CR>)
              (T <SETG BW-BRAKE-SET T>
                 <TELL "You wait for the dip. The brake takes the deck's weight, and the way north to the cargo hold comes level." CR>)>)>>

<ROUTINE BWX-DRAWER-F ()
 <COND (<VERB? EXAMINE> <TELL "A diagram on the cargo drawer shows a shunt bridging two contacts. The drawer can be opened the rest of the way." CR>)
       (<VERB? OPEN>
        <FSET ,BWX-CARGO-DRAWER ,OPENBIT>
        <COND (<IN? ,BWX-BRASS-SHUNT ,BWX-CARGO-DRAWER>
               <TELL "A brass shunt sits in a cutout in the drawer." CR>)
              (T <TELL "The shunt's cutout is empty." CR>)>)>>

<ROUTINE BWX-SHUNT-F ()
 <COND (<VERB? EXAMINE> <TELL "The shunt joins two contacts exactly the width of the gap in " THE ,BWX-BALLAST-SOCKET ,PERIOD>)>>

<ROUTINE BWX-CHART-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG BW-RETURN-CHART-READ T>
        <TELL "Two lines lead back toward Battleworld. Either can return power, but only the one receiving a live answer is safe. Listen at the echo grille to hear which route the people are using." CR>)>>

<ROUTINE BWX-GRILLE-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (<NOT ,BW-EVAC-ROUTE> <TELL "The grille repeats your steps. It will relay an answer when the receiving gate is open and the people are in shelter." CR>)
              (T <SETG BW-ECHO-HEARD T>
                 <COND (,BW-KLAW-FREE <TELL "Klaw taps a note beside the open prism. An answer comes through the grille. ">)>
                 <COND (<EQUAL? ,BW-EVAC-ROUTE 1>
                        <TELL "Three brisk footfalls answer from the ridge. That is the line carrying the live signal." CR>)
                       (T <TELL "Two deliberate knocks answer from the canal ferry. That is the line carrying the live signal." CR>)>)>)>>

<ROUTINE BWX-BALLAST-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSO ,BWX-BRASS-SHUNT> <EQUAL? ,PRSI ,BWX-BALLAST-SOCKET>>
        <COND (,BW-BALLAST-LINKED <TELL "The ballast circuit is already joined." CR>)
              (<IN? ,BWX-BRASS-SHUNT ,WINNER>
               <SETG BW-BALLAST-LINKED T>
               <REMOVE ,BWX-BRASS-SHUNT>
               <TELL "The shunt bridges the gap. The bright line continues north to the return station." CR>)
              (T <TELL "Have the brass shunt in hand before fitting it." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (,BW-BALLAST-LINKED <TELL "There is a steady light in the joined socket." CR>)
              (T <TELL "Fit the brass shunt into the ballast socket to join the return circuit." CR>)>)>>

<ROUTINE BWX-DIAL-F ()
 <COND (<VERB? EXAMINE> <TELL "The dial can connect the converter to the line where the receiving crew answers." CR>)
       (<VERB? TURN BW-TURN MOVE USE>
        <COND (,BW-RETURN-READY <TELL "The dial is already set to the live line." CR>)
              (<NOT ,BW-RETURN-CHART-READ> <TELL "Read the return chart in the map vault to learn what the two positions mean." CR>)
              (<NOT ,BW-BALLAST-LINKED> <TELL "The dial has no power. Fit the brass shunt in " THE ,BWX-BALLAST-SOCKET ,PERIOD>)
              (<NOT ,BW-ECHO-HEARD> <TELL "You need an answer from the people. Listen to the echo grille after opening " THE ,BWX-RECEIVING-GATE ,PERIOD>)
              (T <SETG BW-RETURN-READY T>
                 <COND (<EQUAL? ,BW-EVAC-ROUTE 1> <TELL "You connect the converter to the live ridge line." CR>)
                       (T <TELL "You connect the converter to the live canal line." CR>)>
                 <TELL "The converter is through the west passage." CR>)>)>>

<ROUTINE MSG-BW-EVACUATION-BLOCK ()
 <COND (<NOT ,BW-SIGNAL-ROUTE>
        <TELL "Opening the door now would scatter the families. Start with the passenger board north of the repair shop and send a route from the gatehouse." CR>)
       (T <TELL "The dispatch crew is working, but the families are still out on the paths. Go north from the village and open the receiving gate after the muster." CR>)>>

<ROUTINE MSG-BW-EVACUATION-END ()
 <COND (<EQUAL? ,BW-EVAC-ROUTE 1>
        <TELL "The ridge walkers go through in pairs. Ren waits until her grandfather steps over, then follows him with their two packs." CR>)
       (<EQUAL? ,BW-EVAC-ROUTE 2>
        <TELL "The ferry crew comes through together. Ren carries the chain hook back to its owner before she joins her grandfather at the door." CR>)>>

<ROUTINE BWX-CHOICES ()
 <COND (<AND ,BW-SIGNAL-ROUTE <EQUAL? ,HERE ,CAMP>>
        <CHOICE "bw.camp.gatehouse" "Climb the gatehouse steps" "up" ,CHOICE-INVESTIGATE 88>)
       (<EQUAL? ,HERE ,MARKET>
        <CHOICE "bw.market.receiving" "Climb to the receiving house" "up" ,CHOICE-INVESTIGATE 80>)
       (<EQUAL? ,HERE ,WORKSHOP>
        <CHOICE "bw.shop.dispatch" "Go to the dispatch yard" "north" ,CHOICE-PROGRESS 97>)
       (<EQUAL? ,HERE ,VILLAGE>
        <CHOICE "bw.village.commons" "Go to the village commons" "north" ,CHOICE-PROGRESS 96>)
       (<EQUAL? ,HERE ,BW-WORLDSHIP>
        <CHOICE "bw.ship.dock" "Explore the return circuit from the dock" "east" ,CHOICE-PROGRESS 92>)
       (<EQUAL? ,HERE ,BW-CONVERTER>
        <CHOICE "bw.converter.station" "Check the return station" "east" ,CHOICE-INVESTIGATE 90>)
       (<EQUAL? ,HERE ,BWX-DISPATCH-YARD>
        <COND (<NOT ,BW-PASSENGERS-READ>
               <CHOICE "bw.dispatch.names" "Copy the rescued passengers' names" "read passenger board" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.dispatch.cistern" "Go to the rain cistern" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.dispatch.shop" "Return to the repair shop" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-RAIN-CISTERN>
        <COND (<NOT ,BW-CISTERN-SET>
               <CHOICE "bw.cistern.water" "Raise the water for the ferry" "turn waterwheel" ,CHOICE-INTERACT 100>)>
        <CHOICE "bw.cistern.crossing" "Walk to the dry crossing" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.cistern.dispatch" "Go back to dispatch" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-DRY-CROSSING>
        <COND (,BW-PLANK-DOWN <CHOICE "bw.crossing.survey" "Cross to the survey station" "north" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bw.crossing.plank" "Push the gangplank down" "push gangplank" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.crossing.cistern" "Go back to the cistern" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-SURVEY-STATION>
        <COND (<NOT ,BW-SURVEY-READ>
               <CHOICE "bw.survey.chart" "Read how the two routes differ" "read survey chart" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.survey.bluff" "Climb to Beacon Bluff" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.survey.crossing" "Go back to the crossing" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-BEACON-BLUFF>
        <COND (<NOT ,BW-VANE-READ>
               <CHOICE "bw.bluff.wind" "Find which way the gusts strike" "examine weather vane" ,CHOICE-INVESTIGATE 100>)>
        <CHOICE "bw.bluff.flare" "Climb to Flare Court" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.bluff.survey" "Go back to the survey station" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-FLARE-COURT>
        <COND (<NOT <FSET? ,BWX-FLARE-LOCKER ,OPENBIT>>
               <CHOICE "bw.flare.open" "Open the flare locker" "open flare locker" ,CHOICE-PROGRESS 100>)
              (<IN? ,BWX-SIGNAL-FLAG ,BWX-FLARE-LOCKER>
               <CHOICE "bw.flare.take" "Take the two-sided flag" "take signal flag" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.flare.loft" "Go to the signal loft" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.flare.bluff" "Go back to Beacon Bluff" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-SIGNAL-LOFT>
        <COND (<AND <NOT ,BW-SIGNAL-PINNED> <IN? ,BWX-SIGNAL-FLAG ,WINNER>>
               <CHOICE "bw.loft.fit" "Clip the flag to the mast" "put signal flag in signal mast" ,CHOICE-PROGRESS 100>)
              (<NOT ,BW-SIGNAL-PINNED>
               <CHOICE "bw.loft.mast" "Find what fits the mast" "examine signal mast" ,CHOICE-INVESTIGATE 99>)>
        <CHOICE "bw.loft.gatehouse" "Go to the gatehouse levers" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.loft.flare" "Go back to Flare Court" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-GATEHOUSE>
        <COND (<AND <NOT ,BW-EVAC-ROUTE> ,BW-PASSENGERS-READ ,BW-SURVEY-READ ,BW-SIGNAL-PINNED>
               <COND (<NOT <EQUAL? ,BW-SIGNAL-ROUTE 1>>
                      <CHOICE "bw.gatehouse.ridge" "Send the crew to the ridge for a walk" "pull ridge lever" ,CHOICE-PROGRESS 98>)>
               <COND (<NOT <EQUAL? ,BW-SIGNAL-ROUTE 2>>
                      <CHOICE "bw.gatehouse.canal" "Send the crew to the canal for a ferry" "pull canal lever" ,CHOICE-PROGRESS 97>)>)>
        <COND (,BW-SIGNAL-ROUTE
               <CHOICE "bw.gatehouse.camp" "Take the steps down to camp" "down" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.gatehouse.loft" "Go back to the signal loft" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-COMMONS>
        <COND (<NOT ,BW-FAMILIES-MATCHED>
               <CHOICE "bw.commons.names" "Match the families to the passenger list" "read family board" ,CHOICE-PROGRESS 100>)>
        <COND (<EQUAL? ,BW-SIGNAL-ROUTE 1>
               <CHOICE "bw.commons.ridge" "Follow the blue signal to Mill Walk" "north" ,CHOICE-PROGRESS 98>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 2>
               <CHOICE "bw.commons.canal" "Follow the amber signal to Reed Path" "east" ,CHOICE-PROGRESS 98>)>
        <CHOICE "bw.commons.village" "Go back to the village" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-MILL-WALK>
        <COND (<NOT ,BW-SCREEN-SET>
               <CHOICE "bw.walk.screen" "Try setting the wind screen" "push wind screen" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.walk.granary" "Go east to the granary" "east" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.walk.commons" "Go back to the commons" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-REED-PATH>
        <COND (<NOT ,BW-FERRY-SET>
               <CHOICE "bw.reeds.chain" "Bring the ferry in by its chain" "pull ferry chain" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.reeds.granary" "Go north to the granary" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.reeds.commons" "Go back to the commons" "west" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-GRANARY>
        <COND (<NOT ,BW-GRAIN-READY>
               <CHOICE "bw.granary.sacks" "Fill meal sacks for the crossing" "pull grain scoop" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.granary.assembly" "Go north to the assembly room" "north" ,CHOICE-PROGRESS 93>
        <COND (<EQUAL? ,BW-SIGNAL-ROUTE 1>
               <CHOICE "bw.granary.walk" "Go back to Mill Walk" "west" ,CHOICE-RETURN 82>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 2>
               <CHOICE "bw.granary.reeds" "Go back to Reed Path" "south" ,CHOICE-RETURN 82>)>)
       (<EQUAL? ,HERE ,BWX-ASSEMBLY-ROOM>
        <COND (<NOT ,BW-RATIONS-READY>
               <CHOICE "bw.assembly.rations" "Try handing out the families' rations" "open ration chest" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.assembly.muster" "Go to Muster Court" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.assembly.granary" "Go back to the granary" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-MUSTER-COURT>
        <COND (<NOT ,BW-EVAC-ROUTE>
               <CHOICE "bw.muster.roll" "Check who has made it to shelter" "read muster roll" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.muster.receiving" "Go to the receiving house" "east" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.muster.assembly" "Go back to the assembly room" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-RECEIVING-HOUSE>
        <COND (<NOT ,BW-EVAC-ROUTE>
               <CHOICE "bw.receiving.gate" "Try opening the receiving gate" "open receiving gate" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.receiving.market" "Take the stair down to the market" "down" ,CHOICE-PROGRESS 94>
        <CHOICE "bw.receiving.muster" "Go back to Muster Court" "west" ,CHOICE-RETURN 92>)
       (<EQUAL? ,HERE ,BWX-DOCK-LANDING>
        <COND (<NOT ,BW-DOCK-READ>
               <CHOICE "bw.dock.slate" "Read the warning on the dock slate" "read dock slate" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.dock.walk" "Go to the counterweight walk" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.dock.gallery" "Return to the sound gallery" "west" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-COUNTERWEIGHT-WALK>
        <COND (,BW-BRAKE-SET <CHOICE "bw.counterweight.hold" "Cross to the cargo hold" "north" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bw.counterweight.brake" "Try bracing the moving deck" "push bridge brake" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.counterweight.dock" "Go back to the dock landing" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-CARGO-HOLD>
        <COND (<NOT <FSET? ,BWX-CARGO-DRAWER ,OPENBIT>>
               <CHOICE "bw.cargo.drawer" "Open the cargo drawer" "open cargo drawer" ,CHOICE-PROGRESS 100>)
              (<IN? ,BWX-BRASS-SHUNT ,BWX-CARGO-DRAWER>
               <CHOICE "bw.cargo.shunt" "Take the brass connector" "take brass shunt" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.cargo.maps" "Go to the map vault" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.cargo.walk" "Go back to the counterweight walk" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-MAP-VAULT>
        <COND (<NOT ,BW-RETURN-CHART-READ>
               <CHOICE "bw.maps.chart" "Read how the power can return to the planet" "read return chart" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.maps.echo" "Go to the echo hall" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.maps.cargo" "Go back to the cargo hold" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-ECHO-HALL>
        <COND (<NOT ,BW-ECHO-HEARD>
               <CHOICE "bw.echo.listen" "Listen for a reply from the receiving crew" "listen to echo grille" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.echo.ballast" "Go to the ballast walk" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.echo.maps" "Go back to the map vault" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-BALLAST-WALK>
        <COND (<AND <NOT ,BW-BALLAST-LINKED> <IN? ,BWX-BRASS-SHUNT ,WINNER>>
               <CHOICE "bw.ballast.fit" "Join the two contacts with the shunt" "fit brass shunt in ballast socket" ,CHOICE-PROGRESS 100>)
              (<NOT ,BW-BALLAST-LINKED>
               <CHOICE "bw.ballast.socket" "Inspect the gap in the return circuit" "examine ballast socket" ,CHOICE-INVESTIGATE 98>)>
        <CHOICE "bw.ballast.station" "Go to the return station" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.ballast.echo" "Go back to the echo hall" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-RETURN-STATION>
        <COND (<NOT ,BW-RETURN-READY>
               <CHOICE "bw.station.dial" "Try setting the dial to the live return line" "turn return dial" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.station.converter" "Go west to the converter room" "west" ,CHOICE-PROGRESS 93>
        <COND (,BW-BRAKE-SET
               <CHOICE "bw.station.ballast" "Go back to the ballast walk" "south" ,CHOICE-RETURN 82>)>)>
 <COND (<AND <NOT ,BW-SIGNAL-PINNED> <IN? ,BWX-SIGNAL-FLAG ,HERE>>
        <CHOICE "bw.flag.retake" "Pick the signal flag back up" "take signal flag" ,CHOICE-PROGRESS 100>)>
 <COND (<AND <NOT ,BW-BALLAST-LINKED> <IN? ,BWX-BRASS-SHUNT ,HERE>>
        <CHOICE "bw.shunt.retake" "Pick the brass shunt back up" "take brass shunt" ,CHOICE-PROGRESS 100>)>>
