;"General parser actions and their replies."

;"Objects handle story actions first; these are fallback replies."
<ROUTINE V-RPG-ATTACK () <SAY-NO-TARGET>>

<ROUTINE V-RPG-POWER () <SAY-NO-POWER>>

<ROUTINE V-RPG-RESCUE () <SAY-NO-RESCUE>>

<ROUTINE V-MD-FREE ()
 <COND (<OR <EQUAL? ,PRSO ,TRAM ,MD-YELLOW-BOY ,MD-DECKHAND>
            <EQUAL? ,PRSO ,MD-PATIENTS ,MD-STALLHOLDERS>>
        <PERFORM ,V?RPG-RESCUE ,PRSO>)
       (T <PERFORM ,V?UNTIE ,PRSO>)>>

<ROUTINE V-MD-HELP ()
 <COND (<AND <EQUAL? ,HERE ,BRIDGE> <EQUAL? ,PRSO ,TRAM ,MD-YELLOW-BOY ,HANDS>>
        <COND (<AND ,PRSI <NOT <EQUAL? ,PRSI ,CREW>>>
               <TELL "Only the crew below has a net wide enough to catch them." CR>)
              (T <PERFORM ,V?RPG-RESCUE ,TRAM>)>)
       (T <SAY-NO-RESCUE>)>>

<ROUTINE V-RPG-DISABLE () <SAY-NO-CONTROL>>

<ROUTINE V-MD-AIM () <TELL "You can't aim " THE ,PRSO ,PERIOD>>
<ROUTINE V-MD-DISTRACT () <TELL CTHE ,PRSO " pays no attention" ,PERIOD>>

<ROUTINE V-MD-REPORT ()
 <COND (,PRSO <TELL "No one can hear a report through " THE ,PRSO ,PERIOD>)
       (<EQUAL? ,HERE ,MD-AMBULANCE-BAY> <PERFORM ,V?MD-REPORT ,MD-INTERCOM>)
       (<EQUAL? ,HERE ,MD-MARKET-ROOF> <PERFORM ,V?MD-REPORT ,MD-ROOF-BEACON>)
       (<EQUAL? ,HERE ,MD-FEEDER-LANDING> <PERFORM ,V?MD-REPORT ,MD-FEEDER-HANDSET>)
       (<EQUAL? ,HERE ,MD-CLINIC-WARD> <TELL "The bay intercom is just south of the ward." CR>)
       (<EQUAL? ,HERE ,MD-MARKET-HALL> <TELL "The roof beacon is north of the stalls." CR>)
       (T <TELL "There's no open channel here." CR>)>>

<ROUTINE V-MD-FIT () <TELL "There's no fitting for " THE ,PRSO " here." CR>>

;"Keep installation on the same PUT path as an explicit socket choice."
<ROUTINE MD-FIT-PART ()
 <COND (<NOT <HELD? ,PRSO>> <TELL "You don't have " THE ,PRSO ,PERIOD>)
       (,PRSI <PERFORM ,V?PUT ,PRSO ,PRSI>)
       (<EQUAL? ,HERE ,MD-BOOSTER-GALLERY> <PERFORM ,V?PUT ,PRSO ,MD-BOOSTER-MOUNT>)
       (<EQUAL? ,HERE ,MD-ACCUMULATOR> <PERFORM ,V?PUT ,PRSO ,MD-BUFFER-SOCKET>)
       (<EQUAL? ,PRSO ,MD-INSULATED-LINK> <TELL "The sleeve is stamped BOOSTER GALLERY." CR>)
       (T <TELL "The case is stamped ACCUMULATOR HALL." CR>)>
 <RTRUE>>

<ROUTINE V-RPG-STATUS ()
 <COND (,RESCUED <TELL "The passengers are safe.">)
       (<MD-STRAP-TAUT?> <TELL "The tram is steady. The passengers are waiting at the door.">)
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

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION CONNECTION INFERENCE)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 4>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (<EQUAL? ,HINT-LEVEL 3> <TELL .CONNECTION CR>)
          (T <TELL .INFERENCE CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
 <COND (<MD-OPTIONAL-HINT> <RTRUE>)
       (<AND <NOT ,RESCUED> <MD-STRAP-TAUT?>>
        <SHOW-HINT 18
           "The carriage is still. The net is right beneath the door."
           "The crew can catch the passengers now, but nobody below can reach them."
           "A boy reaches for your hand. The first step down is too far for him."
           "The passengers need your help getting down to the waiting crew.">)
       (<AND <NOT ,RESCUED> <HELD? ,MD-RESCUE-STRAP>>
        <SHOW-HINT 17
           "The strap has two hooks. One fits the tram's grab rail."
           "The cable swings with the tram. The bridge doesn't move."
           "One section of railing is still firmly bolted to the bridge."
           "The strap could hold the swinging carriage against that fixed railing.">)
       (<NOT ,RESCUED>
        <SHOW-HINT 1
           "Each time the crew gets the net in place, the tram swings away."
           "The passengers could get out if the carriage stayed still."
           "The railing beside you barely moves in the wind."
           "An orange rescue strap lies within reach. Its hooks are as wide as the railing.">)
       (<NOT ,MD-RELAY>
        <COND (<EQUAL? ,HERE ,BRIDGE>
               <SHOW-HINT 19
                  "The guard drone watches the relay lever across the bridge."
                  "The station is east. The drone guards the lever, not the doorway."
                  "Its red eye twitches when a patch of light moves."
                  "The bright patch in the doorway comes from a hinged inspection lamp.">)
              (<OR ,DISABLED <MD-DRONE-WATCHING-WALL?>>
               <SHOW-HINT 20
                  "Nothing stands between you and the console now."
                  "The console's ready light is on."
                  "The manual bypass lever is within reach."
                  "The lever handle has room to travel toward you.">)
              (T <SHOW-HINT 2
                  "The guard drone watches the relay lever."
                  "Its eye follows the brightest moving thing in the hall."
                  "The inspection lamp pivots on a hinge."
                  "The beam can reach a wall well away from the lever.">)>)
       (<NOT ,MD-MANIFEST-READ> <MD-FERRY-HINT>)
       (<NOT ,MD-ROOFS>
        <COND (<OR ,MD-CLINIC-REPORT
                   <AND <NOT ,MD-MARKET-REPORT>
                        <OR <EQUAL? ,HERE ,MD-MARKET-HALL ,MD-MARKET-ROOF>
                            <AND <EQUAL? ,MD-CREW 2> <NOT <EQUAL? ,HERE ,MD-AMBULANCE-BAY ,MD-CLINIC-WARD>>>>>>
               <MD-MARKET-HINT>)
              (T <MD-CLINIC-HINT>)>)
       (T <MD-HEIGHTS-HINT>)>>

<ROUTINE MD-FERRY-HINT ()
 <COND (<AND <NOT ,MD-FERRY> <EQUAL? ,HERE ,RELAY ,BRIDGE>>
        <SHOW-HINT 21
           "The relay is live. A ferry crew is calling for help."
           "Their landing is on the other side of the bridge."
           "The river stair on the bridge is open now."
           "The stair descends west from the bridge to the ferry landing.">)
       (<NOT ,MD-X-RIVER-READY>
        <SHOW-HINT 3
           "The ferry deck is too low for the deckhand to step ashore."
           "The platform rides on guides that run down to the pump bay."
           "Steps south of the landing reach the tide arcade. The old library is north of the arcade."
           "The tide slate in the library records how the pumps work in a flood.">)
       (<NOT ,MD-PLATFORM>
        <SHOW-HINT 22
           "The platform is still under water."
           "The pump walk is east of the reading room."
           "The foot bolt holds the pump gate shut."
           "The bolt slides upward in its guides.">)
       (<AND <NOT ,MD-LINE> <NOT <HELD? ,MD-FERRY-HOOK>>>
        <SHOW-HINT 4
           "The deck is level now. The boat keeps drifting away."
           "The loose line has a loop just beyond reach."
           "The ferry hook has a long handle and a curved tip."
           "The pump walk east of the library is where the crew keeps its hook.">)
       (<NOT ,MD-LINE>
        <SHOW-HINT 5
           "The boat still needs to stay alongside."
           "The landing is up from the tide arcade."
           "The end of the line is too far for your hand."
           "The curve of the hook matches the loop in the line.">)
       (<NOT ,MD-FERRY>
        <SHOW-HINT 6
           "The ferry is alongside the landing."
           "The line holds firm. The deckhand is still aboard."
           "She's reaching across the gap."
           "She could step ashore with a little help from your side.">)
       (<NOT ,MD-CREW>
        <SHOW-HINT 7
           "Inez has one crew and two calls."
           "The signal cabin is west of the landing."
           "Each lever answers a different district."
           "You can manage either district alone. The lever that comes down first gets the crew.">)
       (T <SHOW-HINT 8
           "Inez left something for you at the quay."
           "The shelter is south of the signal cabin."
           "The manifest lists the people still waiting in both districts."
           "The rescue teams will need you to know those names before anyone moves.">)>>

<ROUTINE MD-CLINIC-HINT ()
 <COND (<NOT ,MD-RAMP>
        <SHOW-HINT 9
           "The clinic needs a clear route out of the ward."
           "The ambulance bay is north of Triage Junction."
           "The ramp sits below the ward floor."
           "The hand pump raises the ramp. A crew at the bay can also hear the intercom.">)
       (<NOT ,MD-TROLLEY>
        <SHOW-HINT 23
           "The ramp is level, but the patients can't travel safely yet."
           "The trolley is in the ward north of the bay."
           "Its wheels keep slipping on the wet tiles."
           "The catch above the outer wheel is a foot brake.">)
       (<NOT ,MD-CLINIC>
        <SHOW-HINT 24
           "The trolley is steady and the ramp is level."
           "Mara has the list of names in the ward."
           "The patients are waiting beside the trolley."
           "They still need your help getting upstairs.">)
       (T <SHOW-HINT 25
           "The patients are safe. The Heights is still waiting for news."
           "The ambulance bay is south of the ward."
           "The bay intercom reaches the Heights."
           "An all-clear from the clinic would change the incident board.">)>>

<ROUTINE MD-MARKET-HINT ()
 <COND (<NOT ,MD-BENCH>
        <SHOW-HINT 10
           "The stallholders are stranded above the dry aisle."
           "The market is west of Triage Junction."
           "A chalk sketch on the load board shows how wide the gap is."
           "The bench could span the gap if it rested against the stalls.">)
       (<NOT ,MD-MARKET>
        <SHOW-HINT 26
           "The bench is steady. The stalls are still full."
           "Tomas is waiting beside the high stalls."
           "The first stallholder has one foot on the bench."
           "They need help coming down one at a time.">)
       (T <SHOW-HINT 27
           "The stalls are empty. The Heights hasn't heard yet."
           "The market roof is north of the hall."
           "The beacon faces the Heights."
           "Its handle is marked MARKET ALL CLEAR.">)>>

<ROUTINE MD-HEIGHTS-HINT ()
 <COND (<NOT ,MD-LEDGER>
        <SHOW-HINT 11
           "Both districts are clear. The Heights circuit is still open."
           "Steps lead up from Triage Junction."
           "The circuit ledger hangs on the steps."
           "It lists the two parts the crews set aside and where each fits.">)
       (<NOT ,MD-LINK>
        <SHOW-HINT 28
           "The clinic side of the circuit is dark."
           "The booster gallery is north of the Heights steps."
           "The insulated link came from the clinic ward."
           "Its brass contacts match the empty slot on the booster mount.">)
       (<NOT ,MD-BUFFER>
        <SHOW-HINT 29
           "The market side keeps flickering."
           "Accumulator Hall is north of the booster."
           "The market crew kept a charged cell on the roof."
           "The wide terminals match the buffer socket.">)
       (<NOT ,MD-HORN>
        <SHOW-HINT 12
           "Both circuits are live. Two crews have to answer."
           "The lookout is north of Accumulator Hall."
           "Voices are coming through the crossover horn."
           "There should be two short tones after the second voice.">)
       (<NOT ,MD-TRANSFER>
        <SHOW-HINT 13
           "The crews are ready for a feeder test."
           "Transfer House is north of the lookout."
           "The two tones released the lock on the drum."
           "The drum has a handle worn smooth along a circular arc.">)
       (<NOT ,MD-LATCH>
        <SHOW-HINT 14
           "The feeder held under load. The path is still shut."
           "Line Walk runs east from Transfer House."
           "The inspection latch shows green now."
           "The locking pin has withdrawn. The latch can rise.">)
       (<NOT ,MD-CLEAR>
        <SHOW-HINT 15
           "The exchange still needs your test result."
           "Feeder Landing is east of Line Walk."
           "A voice is waiting on the handset."
           "The crew downstairs can unlock the stairs once they hear that the feeder held.">)
       (T <SHOW-HINT 16
           "The relay is clear and ready."
           "The stairs down from Feeder Landing lead to the relay station."
           "Both district indicators are green."
           "The same lever that woke the console can carry the full load now.">)>>

<ROUTINE V-BOOK-LISTEN ()
 <COND (<EQUAL? ,HERE ,MD-LOOKOUT> <PERFORM ,V?LISTEN ,MD-CROSSOVER-HORN>)
       (<EQUAL? ,HERE ,BRIDGE>
        <COND (<MD-BRIDGE-CALL-AVAILABLE?> <MD-NOTICE-BRIDGE-CALL>)
              (T <MSG-LISTEN-BRIDGE>)>)
       (<EQUAL? ,HERE ,MD-SORTING-LOFT>
        <TELL "Hangers knock together in Jude's hands. When he stops, you can hear a pencil scratch from across the table." CR>)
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
 <COND (<AND <EQUAL? ,PRSI ,CREW> <EQUAL? ,PRSO ,MD-RESCUE-STRAP>>
        <TELL "The chief points from the tram to the railing. “One hook on each. We’ll move the net as soon as it stops swinging.”" CR>)
       (<AND <EQUAL? ,PRSI ,MD-SALMA> <EQUAL? ,PRSO ,MD-CHALK-TUBE>>
        <TELL "Salma points up the track. “That’s the chalk for the upper beam. The mark needs to be where I can see it from the cradle.”" CR>)
       (<AND <EQUAL? ,PRSI ,MD-SALMA> <EQUAL? ,PRSO ,MD-CAGE-PIN>>
        <TELL "Salma points at the keeper. “See the two bright rings? When the pin is properly seated, they line up with the lugs.”" CR>)
       (T <TELL CTHE ,PRSI " glances at " THE ,PRSO " and has nothing to add." CR>)>>

<ROUTINE V-MD-SNAG ()
 <TELL "You can't get a useful hold on " THE ,PRSO " with " THE ,PRSI ,PERIOD>>

<ROUTINE V-MD-MOUNT ()
 <PERFORM ,V?BOARD ,PRSO>
 <RTRUE>>
