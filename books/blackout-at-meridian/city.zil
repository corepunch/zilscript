;"District rescues share one dispatch crew and feed one city circuit."

<SYNTAX TURN OBJECT = V-MOVE>

<GLOBAL MD-RELAY <>>
<GLOBAL MD-GAUGE <>>
<GLOBAL MD-PLATFORM <>>
<GLOBAL MD-LINE <>>
<GLOBAL MD-FERRY <>>
<GLOBAL MD-CREW <>>
<GLOBAL MD-MANIFEST-READ <>>
<GLOBAL MD-RAMP <>>
<GLOBAL MD-RAIL <>>
<GLOBAL MD-WARD-CARD-READ <>>
<GLOBAL MD-TROLLEY <>>
<GLOBAL MD-CLINIC <>>
<GLOBAL MD-WARD-CALL <>>
<GLOBAL MD-CLINIC-REPORT <>>
<GLOBAL MD-LOAD <>>
<GLOBAL MD-CART <>>
<GLOBAL MD-AWNING <>>
<GLOBAL MD-BENCH <>>
<GLOBAL MD-MARKET <>>
<GLOBAL MD-MARKET-REPORT <>>
<GLOBAL MD-ROOFS <>>
<GLOBAL MD-LEDGER <>>
<GLOBAL MD-LINK <>>
<GLOBAL MD-BUFFER <>>
<GLOBAL MD-HORN <>>
<GLOBAL MD-TRANSFER <>>
<GLOBAL MD-LATCH <>>
<GLOBAL MD-CLEAR <>>

<ROUTINE MD-FLOOD-GAUGE-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG MD-GAUGE T>
        <TELL "Water is above the lower mark. Someone has scored SAFE beside the upper mark and drawn the yard wheel beside it. Bring the ferry platform up to that mark." CR>)>>

<ROUTINE MD-YARD-WHEEL-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-PLATFORM <TELL "The wheel is stopped at the upper mark. The ferry platform is level with the landing." CR>)
              (T <TELL "The platform is too low to reach the ferry. Read the flood gauge at the stairs for the right level." CR>)>)
       (<VERB? MOVE PUSH PULL TURN USE>
        <COND (,MD-PLATFORM <TELL "The platform is already level." CR>)
              (<NOT ,MD-GAUGE> <TELL "There are two stops. Check the flood gauge before choosing one." CR>)
              (T <SETG MD-PLATFORM T>
                 <TELL "The platform rises past the wash and comes level with the path north to the ferry landing." CR>)>)>>

<ROUTINE MD-PUMP-CHEST-F ()
 <COND (<VERB? OPEN>
        <FSET ,MD-PUMP-CHEST ,OPENBIT>
        <COND (<IN? ,MD-FERRY-HOOK ,MD-PUMP-CHEST> <TELL "A ferry hook lies inside the chest." CR>)
              (T <TELL "The recess for the ferry hook is empty." CR>)>)
       (<VERB? EXAMINE>
        <TELL "There is a ferry emblem on the lid. The chest opens by hand." CR>)>>

<ROUTINE MD-FERRY-HOOK-F ()
 <COND (<AND <VERB? TAKE> <IN? ,MD-FERRY-HOOK ,MD-FERRY-LINE>>
        <TELL "Leave the hook in the line. It is holding the ferry." CR>)
       (<VERB? EXAMINE> <TELL "The hook catches the eye at the end of a ferry line. Fitted to that line, it can hold the boat against the landing." CR>)>>

<ROUTINE MD-FERRY-LINE-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,MD-FERRY-HOOK> <EQUAL? ,PRSI ,MD-FERRY-LINE>>
        <COND (,MD-LINE <TELL "The ferry is already secured." CR>)
              (T <MOVE ,MD-FERRY-HOOK ,MD-FERRY-LINE>
                 <SETG MD-LINE T>
                 <TELL "You catch the loose eye with the hook. The boat comes alongside. Now you can RESCUE DECKHAND." CR>)>)
       (<AND <VERB? EXAMINE PULL MOVE> <EQUAL? ,PRSO ,MD-FERRY-LINE>>
        <COND (,MD-LINE <TELL "The line holds the ferry against the landing." CR>)
              (T <TELL "The line needs a ferry hook. Put the hook in the ferry line to hold the boat." CR>)>)>>

<ROUTINE MD-DECKHAND-F ()
 <COND (<AND <VERB? RPG-RESCUE PULL MOVE> <EQUAL? ,PRSO ,MD-DECKHAND>>
        <COND (,MD-FERRY <TELL "Inez is already ashore. Her crew can answer one of the signals in the cabin." CR>)
              (<NOT ,MD-PLATFORM> <TELL "The boat is still below the landing. Raise the platform with the yard wheel first." CR>)
              (<NOT ,MD-LINE> <TELL "The ferry slips out of reach. Secure its line with the hook from the pump store first." CR>)
              (T <SETG MD-FERRY T>
                 <MOVE ,MD-DECKHAND ,MD-QUAY>
                 <TELL "You bring the deckhand over the last strip of moving water. 'Inez,' she says as she climbs. 'My crew can get one district moving. Signal from the cabin. I'll check in at the quay shelter first.'" CR>)>)
       (<VERB? EXAMINE TELL TALK LISTEN>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<EQUAL? ,MD-CREW 1> <TELL "Inez is on the clinic call. Use the bay intercom to coordinate with her crew." CR>)
              (<EQUAL? ,MD-CREW 2>
               <COND (,MD-CART <TELL "Inez's crew has opened the stock passage. Tomas is waiting for you in the market hall." CR>)
                     (T <TELL "Inez's crew has the cart braced. Pull its brake when you've checked " THE ,MD-LOAD-BOARD ,PERIOD>)>)
              (,MD-FERRY <TELL "Inez is safe. Her crew can take one call from the signal cabin." CR>)
              (,MD-LINE <TELL "'The line's holding,' the deckhand says. 'Can you help me onto the landing?' Try RESCUE DECKHAND." CR>)
              (T <TELL "The deckhand keeps one foot braced against the ferry rail. The boat slides out each time she reaches for the landing." CR>)>)>>

<ROUTINE MD-CLINIC-LEVER-F ()
 <MD-SEND-CREW 1>>

<ROUTINE MD-MARKET-LEVER-F ()
 <MD-SEND-CREW 2>>

<ROUTINE MD-SEND-CREW (ROUTE)
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? .ROUTE 1> <TELL "This signal sends Inez's crew to the clinic. They can raise the receiving ramp while you work inside." CR>)
              (T <TELL "This signal sends Inez's crew to the market. They can steady the cart and clear the stock passage." CR>)>
        <TELL "The crew can take one call. The other district has a way through by hand." CR>)
       (<VERB? PULL PUSH MOVE TURN USE>
        <COND (,MD-CREW <TELL "The crew is out on the call. The other district has a manual way through." CR>)
              (<NOT ,MD-FERRY> <TELL "You need a crew to answer this signal. Rescue the deckhand at the ferry landing first." CR>)
              (T
               <SETG MD-CREW .ROUTE>
               <COND (<EQUAL? .ROUTE 1> <MOVE ,MD-DECKHAND ,MD-AMBULANCE-BAY> <TELL "Inez answers from the quay. Her crew is heading to the clinic. When you get there, use the bay intercom to coordinate the lift." CR>)
                     (T <MOVE ,MD-DECKHAND ,MD-SERVICE-COURT> <TELL "Inez answers from the quay. Her crew is heading to the market. When you get there, pull the cart brake while they hold the load." CR>)>)>)>>

<ROUTINE MD-MANIFEST-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,MD-FERRY> <TELL "There is a space for the ferry deckhand. Her boat is still at the landing." CR>)
              (<NOT ,MD-CREW> <TELL "Inez has signed in and is waiting for your choice from the signal cabin." CR>)
              (T <SETG MD-MANIFEST-READ T>
                 <TELL "Inez signed in. Her notes say Mara is holding the clinic together and Tomas is looking after the market. The clinic moved its patients to the trolley. The market needs something to bridge the last gap below the stalls." CR>)>)>>

<ROUTINE MD-DETOUR-BOARD-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "The sign marks a dry walk to Triage Junction west. From there the clinic is north and the market west. The steps to the Heights need calls from both roofs." CR>)>>

<ROUTINE MD-INCIDENT-BOARD-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "Crew: ">
        <COND (<EQUAL? ,MD-CREW 1> <TELL "clinic">)
              (<EQUAL? ,MD-CREW 2> <TELL "market">)
              (T <TELL "waiting for a signal">)>
        <TELL ". Clinic roof: ">
        <COND (,MD-CLINIC-REPORT <TELL "checked in">) (T <TELL "unconfirmed">)>
        <TELL ". Market roof: ">
        <COND (,MD-MARKET-REPORT <TELL "checked in">) (T <TELL "unconfirmed">)>
        <TELL "." CR>)>>

<ROUTINE MD-INTERCOM-F ()
 <COND (<VERB? EXAMINE LISTEN> <TELL "The intercom connects to the ramp crew. Use it to ask them to raise the ramp." CR>)
       (<VERB? USE PUSH TALK RPG-POWER>
        <COND (,MD-RAMP <TELL "'The ramp is up. Mara's got the ward,' someone answers." CR>)
              (<EQUAL? ,MD-CREW 1>
               <SETG MD-RAMP T>
               <TELL "Inez answers through the intercom. The crew raises the ramp together. You hear Mara clearing a path for the first trolley." CR>)
              (T <TELL "'Nobody's on the lift yet,' says Mara. 'Turn the hand pump here at the bay and I'll meet you inside.'" CR>)>)>>

<ROUTINE MD-HAND-PUMP-F ()
 <COND (<VERB? EXAMINE> <TELL "The hand pump raises the receiving ramp from the bay. Its handle is within reach." CR>)
       (<VERB? TURN USE MOVE PULL PUSH>
        <COND (,MD-RAMP <TELL "The ramp is up and holding." CR>)
              (T <SETG MD-RAMP T>
                 <TELL "You work the pump until the ramp rises flush with the floor. Mara calls that she can roll a trolley over it now." CR>)>)>>

<ROUTINE MD-RAMP-RAIL-F ()
 <COND (<VERB? EXAMINE LISTEN PUSH>
        <SETG MD-RAIL T>
        <TELL "The guard rail is along the wall. The outer edge is exposed. The trolley's outer wheel needs its catch set before Mara takes it onto the ramp." CR>)>>

<ROUTINE MD-WARD-CARD-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG MD-WARD-CARD-READ T>
        <TELL "Mara's instructions are still legible. Check the ramp rail south of here to see which trolley wheel needs its catch. After everyone is safe upstairs, push the ward repeater." CR>)>>

<ROUTINE MD-WARD-TROLLEY-F ()
 <COND (<VERB? EXAMINE> <TELL "The trolley has a catch at each wheel. Check the guard rail on the receiving ramp, then push the trolley to set the appropriate catch." CR>)
       (<VERB? PUSH MOVE TURN USE>
        <COND (,MD-TROLLEY <TELL "The trolley is under control." CR>)
              (<NOT ,MD-RAIL> <TELL "Check the ramp rail first so you know which wheel to lock." CR>)
              (T <SETG MD-TROLLEY T>
                 <TELL "You set the catch at the outer wheel. The trolley will turn away from the open edge." CR>)>)>>

<ROUTINE MD-PATIENTS-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,MD-CLINIC <TELL "Mara is taking names upstairs. Everyone made it out of the ward." CR>)
              (T <TELL "Mara keeps a hand on the trolley. She needs a clear way upstairs and the names from " THE ,MD-MANIFEST ,PERIOD>)>)
       (<VERB? RPG-RESCUE PULL MOVE>
        <COND (,MD-CLINIC <TELL "The patients are already safe." CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "Mara won't leave anyone behind. Read Inez's manifest at the quay shelter." CR>)
              (<NOT ,MD-WARD-CARD-READ> <TELL "Check the ward card in the switch hall. Mara marked the evacuation procedure there." CR>)
              (<NOT ,MD-TROLLEY> <TELL "The trolley could skid. Set its catch before moving anybody." CR>)
              (T <SETG MD-CLINIC T>
                 <TELL "Mara calls each name as you help the patients upstairs. At the last landing a boy asks if he can be in charge of the blankets. Mara gives him two and goes back for more. The cabinet in the linen store can now spare its insulated link." CR>)>)>>

<ROUTINE MD-SUPPLY-CABINET-F ()
 <COND (<VERB? EXAMINE> <TELL "The cabinet holds the clinic's spare link. Mara has asked people to leave it here until the patients are upstairs." CR>)
       (<VERB? OPEN>
        <COND (<NOT ,MD-CLINIC> <TELL "Mara is still using the emergency spares. Help with the ward rescue first." CR>)
              (T <FSET ,MD-SUPPLY-CABINET ,OPENBIT>
                 <COND (<IN? ,MD-INSULATED-LINK ,MD-SUPPLY-CABINET> <TELL "The insulated link lies inside the cabinet." CR>)
                       (T <TELL "The slot for the link is empty." CR>)>)>)>>

<ROUTINE MD-INSULATED-LINK-F ()
 <COND (<AND <VERB? TAKE> <IN? ,MD-INSULATED-LINK ,MD-BOOSTER-MOUNT>>
        <TELL "The clinic link is part of the live feed. Leave it seated." CR>)
       (<VERB? EXAMINE> <TELL "It carries a clinic stamp. The Heights booster mount takes a link with that stamp." CR>)>>

<ROUTINE MD-WARD-REPEATER-F ()
 <COND (<VERB? EXAMINE> <TELL "The ward repeater sends the ward's all-clear to the roof plate. Push it once Mara's patients are safe." CR>)
       (<VERB? PUSH MOVE USE TURN>
        <COND (<NOT ,MD-CLINIC> <TELL "The ward is still occupied. Help the patients downstairs before sending an all-clear." CR>)
              (,MD-WARD-CALL <TELL "The repeater has already sent the all-clear up to the roof." CR>)
              (T <SETG MD-WARD-CALL T>
                 <TELL "The repeater clicks twice. The roof plate can send the ward's all-clear to the Heights now." CR>)>)>>

<ROUTINE MD-CHECK-ROOFS ()
 <COND (<AND ,MD-CLINIC-REPORT ,MD-MARKET-REPORT>
        <SETG MD-ROOFS T>
        <TELL "Both roofs have called in. The steps up from Triage Junction are open." CR>)>
 <RTRUE>>

<ROUTINE MD-ROOF-PLATE-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "The roof plate lists an insulated link for the Heights booster. ">
        <COND (,MD-CLINIC-REPORT <TELL "The indicator shows that the Heights received your report." CR>)
              (T <TELL "A stud beside the indicator forwards the all-clear. Use the roof plate to press it." CR>)>)
       (<VERB? USE PUSH>
        <COND (,MD-CLINIC-REPORT <TELL "The clinic report is already on the line. The Heights booster takes the clinic's insulated link." CR>)
              (<NOT ,MD-WARD-CALL> <TELL "The plate is waiting for the ward repeater on the roof stairs. It can forward the all-clear once the patients are safe." CR>)
              (T <SETG MD-CLINIC-REPORT T>
                 <TELL "You acknowledge the raised plate. The Heights can see that the clinic patients are clear. The plate also names the booster mount for the clinic's insulated link." CR>
                 <MD-CHECK-ROOFS>)>)>>

<ROUTINE MD-LOAD-BOARD-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG MD-LOAD T>
        <TELL "Brace the cart before you pull its brake. Inez's crew can hold the load. If they are elsewhere, take the wheel chock from the tool stall and PUT CHOCK UNDER CART." CR>)>>

<ROUTINE MD-WHEEL-CHOCK-F ()
 <COND (<AND <VERB? TAKE> <IN? ,MD-WHEEL-CHOCK ,MD-MARKET-CART>>
        <TELL "The cart is resting on the chock. Leave it in place for the people crossing." CR>)
       (<VERB? EXAMINE>
        <TELL "The wedge is cut to brace a heavy wheel. Put it under the market cart if the crew is elsewhere." CR>)>>

<ROUTINE MD-MARKET-CART-F ()
 <COND (<AND <VERB? PUT-UNDER PUT> <EQUAL? ,PRSO ,MD-WHEEL-CHOCK> <EQUAL? ,PRSI ,MD-MARKET-CART>>
        <COND (,MD-CART <TELL "The cart is already secured clear of the passage." CR>)
              (T <MOVE ,MD-WHEEL-CHOCK ,MD-MARKET-CART>
                 <TELL "You seat the chock under the loaded wheel. You can pull the cart brake safely now." CR>)>)
       (<VERB? EXAMINE>
        <COND (,MD-CART <TELL "The cart is clear of the stock passage." CR>)
              (T <TELL "The brake is holding a loaded cart. The load board in the arcade explains how to brace it." CR>)>)
       (<VERB? MOVE PULL PUSH TURN UNTIE USE>
        <COND (,MD-CART <TELL "The cart is already clear of the passage." CR>)
              (<NOT ,MD-LOAD> <TELL "The cart could roll toward you. Read the load board in the arcade before you pull the brake." CR>)
              (<EQUAL? ,MD-CREW 2>
               <SETG MD-CART T>
               <TELL "Inez's crew takes the weight. You pull the brake and they walk the cart aside, opening the stock passage north." CR>)
              (<IN? ,MD-WHEEL-CHOCK ,MD-MARKET-CART>
               <SETG MD-CART T>
               <TELL "The chock takes the weight. You ease back the brake, swing the cart aside and set it down on the chock. The stock passage is open." CR>)
              (T <TELL "No crew is on the cart. Fetch the wheel chock from the tool stall and put it under the cart first." CR>)>)>>

<ROUTINE MD-AWNING-STRAP-F ()
 <COND (<VERB? EXAMINE> <TELL "The loose strap pulls across the walkway with each gust. Pull it tight to clear the way for the stallholders." CR>)
       (<VERB? MOVE PULL PUSH USE>
        <COND (,MD-AWNING <TELL "The strap is tied back." CR>)
              (T <SETG MD-AWNING T>
                 <TELL "You tie the loose strap back. The awning leaves a clear path through the stock passage." CR>)>)>>

<ROUTINE MD-RESCUE-BENCH-F ()
 <COND (<VERB? EXAMINE> <TELL "The bench will reach from the high row to dry floor if you push it onto its feet." CR>)
       (<VERB? MOVE PUSH PULL TURN USE>
        <COND (,MD-BENCH <TELL "The bench is already steady beneath the stalls." CR>)
              (T <SETG MD-BENCH T>
                 <TELL "The bench settles on its feet, close enough for two people to steady a third as they climb down." CR>)>)>>

<ROUTINE MD-STALLHOLDERS-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,MD-MARKET <TELL "Tomas has walked the stallholders upstairs and gone back to count empty stalls." CR>)
              (T <TELL "Tomas takes the names of people waiting above the water. He needs a way down and a clear route out." CR>)>)
       (<VERB? RPG-RESCUE PULL MOVE>
        <COND (,MD-MARKET <TELL "The stallholders are upstairs and dry." CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "Tomas wants to check his names against Inez's manifest at the quay shelter." CR>)
              (<NOT ,MD-AWNING> <TELL "Pull the awning strap back in the stock passage first. The gusts keep closing the way out." CR>)
              (<NOT ,MD-BENCH> <TELL "Push the rescue bench into reach so the stallholders have a step down." CR>)
              (T <SETG MD-MARKET T>
                 <TELL "You steady the bench while Tomas calls the first name. People come down in pairs. A baker comes last with a paper bag held over her head. 'Tomorrow's starter,' she says. 'We can feed people with that.' The cold store can spare its buffer cell now." CR>)>)>>

<ROUTINE MD-BATTERY-LOCKER-F ()
 <COND (<VERB? EXAMINE> <TELL "The locker keeps a charged buffer cell. The market needs that backup until the stallholders are safe." CR>)
       (<VERB? OPEN>
        <COND (<NOT ,MD-MARKET> <TELL "Leave the backup here until Tomas has brought the stallholders out." CR>)
              (T <FSET ,MD-BATTERY-LOCKER ,OPENBIT>
                 <COND (<IN? ,MD-BUFFER-CELL ,MD-BATTERY-LOCKER> <TELL "A charged buffer cell lies in the locker." CR>)
                       (T <TELL "The recess for the buffer cell is empty." CR>)>)>)>>

<ROUTINE MD-BUFFER-CELL-F ()
 <COND (<AND <VERB? TAKE> <IN? ,MD-BUFFER-CELL ,MD-BUFFER-SOCKET>>
        <TELL "The cell is holding a load. Leave it seated." CR>)
       (<VERB? EXAMINE> <TELL "The cell can hold a load while the feed is switched. The Heights accumulator hall has its matching socket." CR>)>>

<ROUTINE MD-ROOF-BEACON-F ()
 <COND (<VERB? EXAMINE> <TELL "The beacon is the market's way to call the Heights. Pull its handle when the stallholders are clear." CR>)
       (<VERB? MOVE PULL PUSH TURN USE>
        <COND (,MD-MARKET-REPORT <TELL "The beacon is reporting the market clear." CR>)
              (<NOT ,MD-MARKET> <TELL "Tomas is still counting people down in the hall. Free the stallholders before you signal." CR>)
              (T <SETG MD-MARKET-REPORT T>
                 <TELL "The beacon flashes over the roofs. The Heights repeats the signal. Tomas says the word 'everyone' quietly, as if he has just counted to it." CR>
                 <MD-CHECK-ROOFS>)>)>>

<ROUTINE MD-CIRCUIT-LEDGER-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG MD-LEDGER T>
        <TELL "The clinic has sent an insulated link for the booster mount. The market cell belongs in the accumulator hall. Once both are in, listen for a reply at the lookout. The reply tells you when to turn the transfer drum." CR>)>>

<ROUTINE MD-BOOSTER-MOUNT-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,MD-BOOSTER-MOUNT>>
        <COND (<EQUAL? ,PRSO ,MD-BUFFER-CELL> <TELL "The buffer cell belongs in the accumulator hall to the north. This mount takes " THE ,MD-INSULATED-LINK ,PERIOD>)
              (<NOT <EQUAL? ,PRSO ,MD-INSULATED-LINK>> <TELL "The mount only takes the clinic's insulated link." CR>)
              (,MD-LINK <TELL "The clinic link is seated." CR>)
              (<NOT ,MD-LEDGER> <TELL "Check the circuit ledger at Heights Steps before fitting the link." CR>)
              (T <SETG MD-LINK T>
                 <MOVE ,MD-INSULATED-LINK ,MD-BOOSTER-MOUNT>
                 <TELL "The clinic link seats in its mount. Warm light travels out toward the clinic roof." CR>)>)
       (<VERB? EXAMINE>
        <COND (,MD-LINK <TELL "The clinic's insulated link is in place." CR>)
              (T <TELL "The empty booster mount takes the clinic's insulated link." CR>)>)>>

<ROUTINE MD-BUFFER-SOCKET-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,MD-BUFFER-SOCKET>>
        <COND (<EQUAL? ,PRSO ,MD-INSULATED-LINK> <TELL "The insulated link belongs in the booster gallery to the south. This socket takes " THE ,MD-BUFFER-CELL ,PERIOD>)
              (<NOT <EQUAL? ,PRSO ,MD-BUFFER-CELL>> <TELL "The socket only takes the market's buffer cell." CR>)
              (,MD-BUFFER <TELL "The market cell is seated." CR>)
              (<NOT ,MD-LEDGER> <TELL "Check the circuit ledger at Heights Steps before fitting the cell." CR>)
              (T <SETG MD-BUFFER T>
                 <MOVE ,MD-BUFFER-CELL ,MD-BUFFER-SOCKET>
                 <TELL "The buffer cell drops into the socket and takes the load. The room holds its light through the next gust." CR>)>)
       (<VERB? EXAMINE>
        <COND (,MD-BUFFER <TELL "The market's buffer cell is holding a steady load." CR>)
              (T <TELL "The empty socket takes the charged buffer cell from the market." CR>)>)>>

<ROUTINE MD-CROSSOVER-HORN-F ()
 <COND (<VERB? LISTEN EXAMINE USE>
        <COND (<NOT <AND ,MD-LINK ,MD-BUFFER>>
               <TELL "You hear the wind and a thin whine. The horn will carry the crews' replies once the booster and accumulator are ready." CR>)
              (T <SETG MD-HORN T>
                 <COND (<EQUAL? ,MD-CREW 1>
                        <TELL "Mara comes through first. She's holding Inez's radio. 'The clinic is clear. Wait for Tomas.' A second voice answers from the market. Both roofs are ready." CR>)
                       (T <TELL "Tomas comes through first on Inez's radio. 'The market is clear. Give Mara a moment.' Then the clinic answers. Both roofs are ready." CR>)>
                 <TELL "The two short notes are the cue to turn " THE ,MD-TRANSFER-DRUM ,PERIOD>)>)>>

<ROUTINE MD-TRANSFER-DRUM-F ()
 <COND (<VERB? EXAMINE> <TELL "The drum transfers the live circuit to the main feeder. The lookout horn relays the crews' ready signal." CR>)
       (<VERB? TURN MOVE PULL PUSH USE>
        <COND (,MD-TRANSFER <TELL "The main feeder is holding steady." CR>)
              (<NOT ,MD-HORN> <TELL "Listen at the lookout before transferring. You need both roofs to answer." CR>)
              (T <SETG MD-TRANSFER T>
                 <TELL "The drum catches on the second note. The feeder holds under load. Head east along the line walk for " THE ,MD-INSPECTION-LATCH ,PERIOD>)>)>>

<ROUTINE MD-INSPECTION-LATCH-F ()
 <COND (<VERB? EXAMINE> <TELL "The inspection latch holds the feeder path shut while the circuit is untested." CR>)
       (<VERB? OPEN MOVE PUSH PULL USE>
        <COND (,MD-LATCH <TELL "The feeder path is already clear." CR>)
              (<NOT ,MD-TRANSFER> <TELL "Test the feed with the transfer drum first." CR>)
              (T <SETG MD-LATCH T>
                 <TELL "The latch lifts. The feeder path is clear all the way to the landing." CR>)>)>>

<ROUTINE MD-FEEDER-HANDSET-F ()
 <COND (<VERB? EXAMINE LISTEN> <TELL "Use the handset to tell the relay you have checked the feeder. The relay crew will open the steps down." CR>)
       (<VERB? USE TALK PUSH>
        <COND (,MD-CLEAR <TELL "The relay is ready for you. The steps are open down to the console." CR>)
              (T <SETG MD-CLEAR T>
                 <TELL "'Both districts safe, feeder steady,' you tell dispatch. The steps down to the relay open. At the console you can bring the city back onto the line." CR>)>)>>

<ROUTINE MD-CITY-HELP ()
 <COND (,MD-CLEAR <TELL "Go down from the feeder landing or east from the bridge. DISABLE CONSOLE at the relay to bring power back." CR>)
       (,MD-ROOFS
        <COND (<NOT <AND ,MD-LINK ,MD-BUFFER>>
               <TELL "Go UP at Triage Junction. Read the circuit ledger, then fit the insulated link from the clinic and buffer cell from the market." CR>)
              (<NOT ,MD-HORN> <TELL "LISTEN TO CROSSOVER HORN at the Heights lookout for both crews to answer." CR>)
              (<NOT ,MD-TRANSFER> <TELL "TURN TRANSFER DRUM in the transfer house north of the lookout." CR>)
              (<NOT ,MD-LATCH> <TELL "PULL INSPECTION LATCH on the line walk to reach the feeder landing." CR>)
              (T <TELL "USE FEEDER HANDSET at the landing to clear the relay for the final switch." CR>)>)
       (<NOT ,MD-GAUGE> <TELL "Go west from the bridge to the river stairs and READ FLOOD GAUGE." CR>)
       (<NOT ,MD-PLATFORM> <TELL "TURN YARD WHEEL in the floodgate yard, north of the river stairs." CR>)
       (<NOT ,MD-LINE>
        <COND (<IN? ,MD-FERRY-HOOK ,WINNER> <TELL "PUT FERRY HOOK IN FERRY LINE at the ferry landing north of the yard." CR>)
              (T <TELL "Find the ferry hook. Look in the pump chest west of the floodgate yard if you haven't opened it yet." CR>)>)
       (<NOT ,MD-FERRY> <TELL "The ferry is alongside. RESCUE DECKHAND at the landing." CR>)
       (<NOT ,MD-CREW> <TELL "PULL CLINIC LEVER or PULL MARKET LEVER in the signal cabin. The crew can take one call. Read the quay manifest afterward." CR>)
       (<NOT ,MD-MANIFEST-READ> <TELL "READ QUAY MANIFEST south of the signal cabin, then take the footway west." CR>)
       (<NOT ,MD-CLINIC-REPORT> <TELL "The clinic is north from Triage Junction. Use the intercom or pump at the ambulance bay. Rescue the patients and report from the clinic roof." CR>)
       (T <TELL "The market is west from Triage Junction. Read the load board, clear the cart and rescue the stallholders. Report from the market roof." CR>)>>

<ROUTINE MD-CITY-ENDING ()
 <TELL "You throw the bypass lever. The relay takes the load." CR>
 <COND (<EQUAL? ,MD-CREW 1>
        <TELL "The clinic lights come on first. Mara catches the boy handing out blankets with Inez's crew. He puts one around her shoulders while she starts to count again." CR>)
       (T <TELL "The market lights come on first. Tomas holds a lamp low while Inez's crew helps the baker carry her starter back to the stall. They write the names of the first people they'll feed." CR>)>
 <MD-EXTRA-ENDING>
 <TELL "From the Heights, the two roofs answer each other one last time. The whole skyline comes back a window at a time." CR CR>>

<ROUTINE MD-FERRY-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "The river sucks at the ferry landing. The ferry line rises and falls at your feet. ">
        <COND (,MD-FERRY <TELL "The boat is empty. Inez made it ashore. ">)
              (,MD-LINE <TELL "The hooked line holds the boat alongside. The deckhand is within reach. ">)
              (T <TELL "A deckhand stands on the ferry, close enough for you to hear her boots scrape. ">)>
        <COND (,MD-PLATFORM <TELL "The platform leads south to the floodgate yard. ">)
              (T <TELL "The platform south to the floodgate yard is still down. ">)>
        <TELL "The signal cabin is west." CR> <RTRUE>)>>

<ROUTINE MD-TRIAGE-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Three streets meet where an ambulance used to turn. The incident board stands in the middle. The clinic is north, the market west and the footway east. ">
        <TELL "A barred shelter entrance is south. ">
        <COND (,MD-ROOFS <TELL "Both roofs have called in. The Heights steps are open.">)
              (T <TELL "The steps up to the Heights are waiting for reports from both roofs.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-BAY-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "The clinic bay has an intercom and a hand pump. ">
        <COND (,MD-RAMP <TELL "The raised receiving ramp is open to the north. ">)
              (<EQUAL? ,MD-CREW 1> <TELL "Inez is waiting to hear from the intercom before her crew lifts the ramp north. ">)
              (T <TELL "The receiving ramp to the north is still down. ">)>
        <TELL "Triage Junction is south. The rain porch is east." CR> <RTRUE>)>>

<ROUTINE MD-WARD-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Water creeps across the ward floor. The trolley leaves two tracks through it. ">
        <COND (,MD-CLINIC <TELL "From the roof stairs you hear Mara handing out blankets. ">)
              (T <TELL "The patients are waiting beside the trolley. ">)>
        <TELL "The roof stairs are north and the switch hall south." CR> <RTRUE>)>>

<ROUTINE MD-COURT-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-CART <TELL "The market cart is pulled aside and the stock passage is clear to the north. ">)
              (<EQUAL? ,MD-CREW 2> <TELL "Inez's crew is bracing the market cart, ready for you to pull its brake. The stock passage beyond it is north. ">)
              (T <TELL "The loaded market cart blocks the stock passage north. Its brake handle is within reach. ">)>
        <TELL "The tool stall is west and the arcade south." CR> <RTRUE>)>>

<ROUTINE MD-MARKET-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-MARKET <TELL "The high row of stalls is empty. Tomas is counting people on the roof. ">)
              (T <TELL "The stallholders call to each other from the high row. The rescue bench is below them. ">)>
        <TELL "The cold store is west, the market roof north and the stock passage south." CR> <RTRUE>)>>

<ROUTINE MD-BOOSTER-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "The booster mount is at eye level. ">
        <COND (,MD-LINK <TELL "The clinic link is seated in the mount. A steady light shines around its edges. ">)
              (T <TELL "Someone has rubbed a clean circle around the empty socket. ">)>
        <TELL "The accumulator hall is north, the lookout east and the steps south." CR> <RTRUE>)>>

<ROUTINE MD-ACCUMULATOR-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "The buffer socket casts a pool of warm light. ">
        <COND (,MD-BUFFER <TELL "The installed cell keeps it steady through the gusts. ">)
              (T <TELL "It goes dark whenever a gust hits the roof. ">)>
        <TELL "The lookout is north and the booster gallery south." CR> <RTRUE>)>>

<ROUTINE MD-FEEDER-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "You can see the relay station below your feet. The feeder handset is marked for the city call. The line walk is west. ">
        <COND (,MD-CLEAR <TELL "The steps down to the relay are open.">)
              (T <TELL "Use the handset to clear the steps down to the relay.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-STOCK-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-AWNING <TELL "The awning strap is tied back. The wind passes over the stock passage. ">)
              (T <TELL "A loose awning strap snaps over the stock passage. Each slap sounds like somebody calling your name. ">)>
        <TELL "The market hall is north and the service court south." CR> <RTRUE>)>>
