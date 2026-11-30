;"General parser actions and their replies."

;"Objects handle story actions first; these are fallback replies."
<ROUTINE V-RPG-ATTACK () <SAY-NO-TARGET>>

<ROUTINE V-RPG-POWER () <SAY-NO-POWER>>

<ROUTINE V-RPG-RESCUE () <SAY-NO-RESCUE>>

<ROUTINE V-RPG-DISABLE () <SAY-NO-CONTROL>>

<ROUTINE V-RPG-STATUS ()
 <COND (,RESCUED <TELL "The passengers are safe.">)
       (T <TELL "The tram still hangs over the river.">)>
 <COND (,DISABLED <TELL " The relay drone is down.">)
       (,MD-RELAY <TELL " The relay is active.">)>
 <CRLF>>

<ROUTINE V-RPG-DIAGNOSE ()
 <COND (<NOT ,CLOCK-PAUSED> <SETG CLOCK-WAIT T>)>
 <V-RPG-STATUS>>

<ROUTINE SAY-NO-TARGET () <TELL "That is not a target." CR>>

<ROUTINE SAY-NO-RESCUE () <TELL "Nobody needs rescuing there." CR>>

<ROUTINE SAY-NO-CONTROL () <TELL "That is not a control system." CR>>

<ROUTINE SAY-NO-POWER () <TELL "That does not help." CR>>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION ACTION COMMAND)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 4>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (<EQUAL? ,HINT-LEVEL 3> <TELL .ACTION CR>)
          (T <TELL .COMMAND CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
 <COND (<NOT ,RESCUED>
        <SHOW-HINT 1
           "The tram is hanging by a cable over the river."
           "Something on the bridge could hold the tram steady against the rails."
           "Tie the orange rescue strap to the rails, then rescue the passengers."
           "TAKE STRAP. TIE STRAP TO RAILS. RESCUE PASSENGERS.">)
       (<NOT ,DISABLED>
        <SHOW-HINT 2
           "The guard drone watches the relay lever."
           "The inspection lamp catches the drone's attention."
           "Turn the lamp away from the lever so the drone follows it, then pull the lever."
           "TURN LAMP. PULL LEVER.">)
       (<NOT ,MD-GAUGE>
        <SHOW-HINT 3
           "The river district needs clearing before the relay can switch."
           "The river stairs lead west from the bridge."
           "The flood gauge at the river stairs shows the safe water mark."
           "READ FLOOD GAUGE.">)
       (<NOT ,MD-PLATFORM>
        <SHOW-HINT 4
           "The ferry platform is too low to reach."
           "There is a yard wheel in the floodgate yard, north of the river stairs."
           "Turn the yard wheel to raise the platform to the safe mark."
           "TURN YARD WHEEL.">)
       (<NOT ,MD-LINE>
        <SHOW-HINT 5
           "The ferry needs a line to hold it alongside."
           "A hook could secure the ferry. Check the pump chest west of the floodgate yard."
           "Put the ferry hook in the ferry line at the landing."
           "OPEN PUMP CHEST. TAKE FERRY HOOK. PUT FERRY HOOK IN FERRY LINE.">)
       (<NOT ,MD-FERRY>
        <SHOW-HINT 6
           "The ferry is alongside the landing."
           "The deckhand is trying to reach the landing."
           "Help the deckhand onto the landing."
           "RESCUE DECKHAND.">)
       (<NOT ,MD-CREW>
        <SHOW-HINT 7
           "The crew needs a call before they can move."
           "The signal cabin has levers for the clinic and the market."
           "Pull one of the levers to send the crew. Read the quay manifest afterward."
           "PULL CLINIC LEVER or PULL MARKET LEVER.">)
       (<NOT ,MD-MANIFEST-READ>
        <SHOW-HINT 8
           "Inez needs to know where to go."
           "The quay manifest is south of the signal cabin."
           "Read the quay manifest, then take the footway west."
           "READ QUAY MANIFEST.">)
       (<NOT ,MD-CLINIC-REPORT>
        <SHOW-HINT 9
           "One district still needs clearing."
           "The clinic is north from Triage Junction."
           "Help the patients at the clinic and report from its roof."
           "Go north from Triage Junction. Rescue the patients, then use the roof beacon.">)
       (<NOT ,MD-MARKET-REPORT>
        <SHOW-HINT 10
           "One district still needs clearing."
           "The market is west from Triage Junction."
           "Clear the passage, rescue the stallholders, and report from the market roof."
           "Read the load board. Brace the cart, pull the brake, then rescue the stallholders.">)
       (<AND ,MD-ROOFS <NOT <AND ,MD-LINK ,MD-BUFFER>>>
        <SHOW-HINT 11
           "The Heights crossing needs two parts to close the circuit."
           "Go up at Triage Junction. The circuit ledger is in the survey loft."
           "Fit the insulated link from the clinic and the buffer cell from the market."
           "READ CIRCUIT LEDGER. PUT LINK IN BOARD. PUT BUFFER IN BOARD.">)
       (<AND ,MD-ROOFS <NOT ,MD-HORN>>
        <SHOW-HINT 12
           "The crossover needs both crews to answer."
           "The Heights lookout has a crossover horn."
           "Listen to the horn to check that both crews have reported."
           "LISTEN TO CROSSOVER HORN.">)
       (<AND ,MD-ROOFS <NOT ,MD-TRANSFER>>
        <SHOW-HINT 13
           "The transfer has not been tested."
           "The transfer house is north of the Heights lookout."
           "Turn the transfer drum to test the circuit."
           "TURN TRANSFER DRUM.">)
       (<AND ,MD-ROOFS <NOT ,MD-LATCH>>
        <SHOW-HINT 14
           "The inspection route to the feeder is still closed."
           "The line walk has an inspection latch."
           "Pull the inspection latch to open the route to the feeder landing."
           "PULL INSPECTION LATCH.">)
       (<NOT ,MD-CLEAR>
        <SHOW-HINT 15
           "The relay is almost ready for the final switch."
           "The feeder landing has a handset."
           "Use the feeder handset to clear the relay."
           "USE FEEDER HANDSET.">)
       (T
        <SHOW-HINT 16
           "The relay is clear and ready."
           "Return to the relay station."
           "Disable the console to restore power to the city."
           "DISABLE CONSOLE.">)>>

<ROUTINE V-BOOK-LISTEN ()
 <COND (<EQUAL? ,HERE ,BRIDGE>
        <COND (<MD-BRIDGE-CALL-AVAILABLE?> <MD-NOTICE-BRIDGE-CALL>)
              (T <MSG-LISTEN-BRIDGE>)>)
       (<EQUAL? ,HERE ,MD-SORTING-LOFT>
        <TELL "Hangers knock together in Jude's hands. When he stops, you can hear a pencil scratch from across the table." CR>)
       (<EQUAL? ,HERE ,MD-X-COAT-RAMP>
        <COND (,MD-DRIP-RUG-UP <TELL "Warm air hums in the uncovered grille. The voices come from the Sorting Loft, not the floor." CR>)
              (T <TELL "There is a small, steady breath under the rug. From the loft comes the clack of wooden hangers." CR>)>)
       (<NOT <EQUAL? ,HERE ,RELAY>> <TELL "Listen to anything nearby that seems worth checking. Across the city, rain is still falling." CR>)
       (,DISABLED <MSG-LISTEN-RELAY-DRONE-DOWN>)
       (<MD-DRONE-WATCHING-WALL?>
        <TELL "The rotors whine against the far wall, not over the lever. The console's hum is close enough to feel" ,PERIOD>)
       (T <MSG-LISTEN-RELAY>)>>

<ROUTINE MSG-LISTEN-BRIDGE ()
 <TELL "Rain, wind, and the cable creaking over the river." CR>>

<ROUTINE MSG-LISTEN-RELAY-DRONE-DOWN ()
 <TELL "The deep hum of the console, and nothing else." CR>>

<ROUTINE MSG-LISTEN-RELAY ()
 <TELL "The deep hum of the console and the high whine of the drone's rotors." CR>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
 <TELL "Score: " N ,SCORE " of " N ,SCORE-MAX " points, in " N ,MOVES>
 <COND (<1? ,MOVES> <TELL " move.">) (T <TELL " moves.">)>
 <CRLF>
 <TELL "Rank: " <GET ,RANKINGS <+ </ ,SCORE 25> 1>> "." CR>
 ,SCORE>

<ROUTINE V-USE () <MSG-USE>>

<ROUTINE V-MD-SHOW ()
 <TELL CTHE ,PRSI " doesn't know what you want to show about " THE ,PRSO ,PERIOD>>

<ROUTINE V-MD-SNAG ()
 <TELL "You can't get a useful hold on " THE ,PRSO " with " THE ,PRSI ,PERIOD>>

<ROUTINE V-MD-MOUNT ()
 <PERFORM ,V?BOARD ,PRSO>
 <RTRUE>>
