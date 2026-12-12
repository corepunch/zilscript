;"Locations, exits, room descriptions and room hooks."

;"Bridge and relay station."
<ROOM BRIDGE (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR MD-PASSENGER-TOPIC) (ACTION BRIDGE-F)
 (DESC "Meridian Bridge")
 (EAST TO RELAY IF RESCUED ELSE "The passengers are still hanging over the river.")
 (WEST TO MD-FERRY-LANDING IF MD-RELAY ELSE "The river stair opens when the relay is safe.")
 (DOWN TO MD-HANDOVER-PORCH IF RESCUED ELSE "The lower stair is unsafe while the tram swings overhead.")>

<ROOM RELAY (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR) (ACTION RELAY-F)
 (DESC "Relay Station")
 (WEST TO BRIDGE)
 (OUT TO BRIDGE)
 (SOUTH TO MD-INSPECTION-CRADLE)
 (UP TO MD-FEEDER-LANDING IF MD-CLEAR ELSE "The feeder stairs open after the Heights sends clearance.")>

;"Riverbank."
<ROOM MD-FERRY-LANDING (IN ROOMS) (DESC "Ferry Landing") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-FERRY-LOOK-F)
 (EAST TO BRIDGE)
 (WEST TO MD-SIGNAL-CABIN)
 (SOUTH TO MD-X-TIDE-ARCADE)>

<ROOM MD-SIGNAL-CABIN (IN ROOMS) (DESC "Signal Cabin") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-SIGNAL-CABIN-LOOK-F)
 (EAST TO MD-FERRY-LANDING)
 (SOUTH TO MD-QUAY)>

<ROOM MD-QUAY (IN ROOMS) (DESC "Quay Shelter") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-QUAY-LOOK-F)
 (NORTH TO MD-SIGNAL-CABIN)
 (EAST TO MD-TRIAGE)
 (WEST TO MD-SORTING-LOFT)
 (SOUTH TO MD-TURN-ARCH)>

;"City districts."
<ROOM MD-TRIAGE (IN ROOMS) (DESC "Triage Junction") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-TRIAGE-LOOK-F)
 (NORTH TO MD-AMBULANCE-BAY)
 (WEST TO MD-MARKET-HALL)
 (SOUTH TO MD-QUAY)
 (UP TO MD-HEIGHTS-STEPS IF MD-ROOFS ELSE "The Heights crew needs reports from the clinic and market roofs.")>

<ROOM MD-AMBULANCE-BAY (IN ROOMS) (DESC "Ambulance Bay") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-BAY-LOOK-F)
 (SOUTH TO MD-TRIAGE)
 (NORTH TO MD-CLINIC-WARD)
 (EAST TO MD-BELL-BENCH)>

<ROOM MD-CLINIC-WARD (IN ROOMS) (DESC "Isolation Ward") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-WARD-LOOK-F)
 (SOUTH TO MD-AMBULANCE-BAY)>

<ROOM MD-MARKET-HALL (IN ROOMS) (DESC "Market Hall") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-MARKET-LOOK-F)
 (EAST TO MD-TRIAGE)
 (NORTH TO MD-MARKET-ROOF)>

<ROOM MD-MARKET-ROOF (IN ROOMS) (DESC "Market Roof") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-MARKET-ROOF-LOOK-F)
 (SOUTH TO MD-MARKET-HALL)>

;"Meridian Heights."
<ROOM MD-HEIGHTS-STEPS (IN ROOMS) (DESC "Heights Steps") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-HEIGHTS-STEPS-LOOK-F)
 (DOWN TO MD-TRIAGE)
 (NORTH TO MD-BOOSTER-GALLERY)>

<ROOM MD-BOOSTER-GALLERY (IN ROOMS) (DESC "Booster Gallery") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-BOOSTER-GALLERY-LOOK-F)
 (SOUTH TO MD-HEIGHTS-STEPS)
 (NORTH TO MD-ACCUMULATOR)
 (EAST TO MD-LOOKOUT)>

<ROOM MD-ACCUMULATOR (IN ROOMS) (DESC "Accumulator Hall") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-ACCUMULATOR-LOOK-F)
 (SOUTH TO MD-BOOSTER-GALLERY)
 (NORTH TO MD-LOOKOUT)>

<ROOM MD-LOOKOUT (IN ROOMS) (DESC "Heights Lookout") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-LOOKOUT-LOOK-F)
 (SOUTH TO MD-ACCUMULATOR)
 (WEST TO MD-BOOSTER-GALLERY)
 (NORTH TO MD-TRANSFER-HOUSE)>

<ROOM MD-TRANSFER-HOUSE (IN ROOMS) (DESC "Transfer House") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-TRANSFER-HOUSE-LOOK-F)
 (SOUTH TO MD-LOOKOUT)
 (EAST TO MD-LINE-WALK)>

<ROOM MD-LINE-WALK (IN ROOMS) (DESC "Line Walk") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-LINE-WALK-LOOK-F)
 (WEST TO MD-TRANSFER-HOUSE)
 (EAST TO MD-FEEDER-LANDING IF MD-LATCH ELSE "The inspection latch holds the feeder path shut.")>

<ROOM MD-FEEDER-LANDING (IN ROOMS) (DESC "Feeder Landing") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-FEEDER-LOOK-F)
 (WEST TO MD-LINE-WALK)
 (DOWN TO RELAY IF MD-CLEAR ELSE "The relay steps are locked. The handset light blinks.")>

;"River route."
<ROOM MD-X-TIDE-ARCADE (IN ROOMS)
 (DESC "Tide Arcade") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-X-TIDE-ARCADE-LOOK-F)
 (NORTH TO MD-X-DROWNED-READING-ROOM)
 (UP TO MD-FERRY-LANDING)
 (SOUTH TO MD-TURN-ARCH)>

<ROOM MD-X-DROWNED-READING-ROOM (IN ROOMS)
 (DESC "Drowned Reading Room") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-X-DROWNED-READING-ROOM-LOOK-F)
 (SOUTH TO MD-X-TIDE-ARCADE)
 (EAST TO MD-X-PUMP-WALK)>

<ROOM MD-X-PUMP-WALK (IN ROOMS)
 (DESC "Pump Walk") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-X-PUMP-WALK-LOOK-F)
 (WEST TO MD-X-DROWNED-READING-ROOM)
 (EAST TO MD-QUAY)>

;"Hoist."
<ROOM MD-INSPECTION-CRADLE (IN ROOMS) (DESC "Inspection Cradle") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-CRADLE-ROOM-F)
 (NORTH TO RELAY)>

;"Civic route."
<ROOM MD-SORTING-LOFT (IN ROOMS) (DESC "Sorting Loft")
 (FLAGS RLANDBIT ONBIT) (ACTION MD-SORTING-LOFT-F)
 (EAST TO MD-QUAY)>

;"Rehearsal hall."
<ROOM MD-BELL-BENCH (IN ROOMS) (DESC "Bell Bench") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-BELL-BENCH-LOOK-F)
 (WEST TO MD-AMBULANCE-BAY)
 (NORTH TO MD-COMMON-LANDING)>

<ROOM MD-COMMON-LANDING (IN ROOMS) (DESC "Rehearsal Landing") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-COMMON-LANDING-LOOK-F)
 (SOUTH TO MD-BELL-BENCH)>

;"Low walk."
<ROOM MD-TURN-ARCH (IN ROOMS) (DESC "Turn Arch") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-TURN-ARCH-LOOK-F)
 (NORTH TO MD-QUAY)
 (SOUTH TO MD-X-TIDE-ARCADE)>

;"Below the bridge."
<ROOM MD-HANDOVER-PORCH (IN ROOMS) (DESC "Handover Porch") (FLAGS RLANDBIT ONBIT)
 (GLOBAL DISTANT-TRAM)
 (ACTION MD-HANDOVER-PORCH-LOOK-F)
 (UP TO BRIDGE)
 (EAST TO MD-HANDWHEEL-ARCH)>

<ROOM MD-HANDWHEEL-ARCH (IN ROOMS) (DESC "Handwheel Arch") (FLAGS RLANDBIT ONBIT)
 (GLOBAL DISTANT-TRAM)
 (ACTION MD-HANDWHEEL-LOOK-F)
 (WEST TO MD-HANDOVER-PORCH)>

<ROUTINE ROOM-BEG ()
 <COND (<SCENE-REACTION> <RTRUE>) (<AND <VERB? LEAP> <NOT ,PRSO>>
        <COND (<EQUAL? ,HERE ,BRIDGE> <MSG-LEAP-BRIDGE>)
              (T <MSG-LEAP-IDLE>)>)
       (<AND <VERB? SWIM> <NOT ,PRSO>> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)>>

<ROUTINE BRIDGE-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG> <ROOM-BEG>)
       (<EQUAL? .RARG ,M-ENTER>
        <COND (<AND <MD-BRIDGE-CALL-AVAILABLE?> <0? ,MD-BRIDGE-CALL>>
               <ENABLE <QUEUE I-MD-BRIDGE-CALL 3>>)>
        <RFALSE>)
       (<EQUAL? .RARG ,M-LOOK>
        <TELL "Rain lashes the bridge. ">
        <COND (,RESCUED
               <TELL CTHE ,STATION " lies " DIR ,P?EAST ".">)
              (T <TELL "The wreck cuts off " THE ,STATION " to the " DIR ,P?EAST ".">)>
        <CRLF> <RTRUE>)>>

<ROUTINE RELAY-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG> <ROOM-BEG>)
       (<EQUAL? .RARG ,M-LOOK>
        <TELL CA ,CONSOLE " lights the concrete hall. " CA ,MD-INSPECTION-LAMP " and " A ,SUPPLIES " flank the bridge door " DIR ,P?WEST ".">
        <COND (,MD-CLEAR <TELL " Stairs lead " DIR ,P?UP " to the feeder.">)
              (T <TELL " A gate blocks the stairs " DIR ,P?UP ".">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-FERRY-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL CTHE ,MD-FERRY-LINE " rises and falls at your feet. ">
        <COND (,MD-FERRY <TELL "The boat is empty. ">)
              (,MD-LINE <TELL "The line holds " THE ,MD-DECKHAND "'s ferry alongside. ">)
              (T <TELL CA ,MD-DECKHAND " is stranded aboard. ">)>
        <TELL "The signal cabin is " DIR ,P?WEST ".">
        <CRLF>)>>

<ROUTINE MD-TRIAGE-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL CA ,MD-INCIDENT-BOARD " faces the clinic " DIR ,P?NORTH ". The market is " DIR ,P?WEST " and the quay " DIR ,P?SOUTH ".">
        <COND (,MD-ROOFS <TELL " Steps run " DIR ,P?UP " to the Heights.">)
              (T <TELL " The Heights steps " DIR ,P?UP " are closed.">)>
        <CRLF>)>>

<ROUTINE MD-BAY-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL CA ,MD-INTERCOM " and " A ,MD-HAND-PUMP " flank the receiving area. The ward is " DIR ,P?NORTH ", rehearsal " DIR ,P?EAST " and Triage Junction " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-WARD-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-CLINIC <TELL "Water creeps across the empty ward. ">)
              (T <TELL CTHE ,MD-PATIENTS " wait beside " THE ,MD-WARD-TROLLEY " as water creeps across the ward. ">)>
        <TELL "The switch hall is " DIR ,P?SOUTH "." CR> <RTRUE>)>>

<ROUTINE MD-MARKET-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-MARKET <TELL "The high stalls are empty above " THE ,MD-RESCUE-BENCH ". ">)
              (T <TELL "Stallholders call from the high stalls above " THE ,MD-RESCUE-BENCH ". ">)>
        <TELL "The roof is " DIR ,P?NORTH " and Triage Junction " DIR ,P?EAST "." CR> <RTRUE>)>>

<ROUTINE MD-FEEDER-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL CA ,MD-FEEDER-HANDSET " hangs above the relay steps. Line Walk is " DIR ,P?WEST ". ">
        <COND (,MD-CLEAR <TELL "The steps " DIR ,P?DOWN " to the relay are open.">)
              (T <TELL "The relay steps " DIR ,P?DOWN " are closed.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-SORTING-LOFT-F (CTX)
 <COND (<EQUAL? .CTX ,M-ENTER> <MD-ARM-COAT-VOICES> <RFALSE>)
       (<EQUAL? .CTX ,M-LOOK>
        <TELL "A slanted sorting table catches the light beside " THE ,MD-SORTING-HOOKS ". The quay is " DIR ,P?EAST "." CR>)>>

<ROUTINE MD-CRADLE-ROOM-F (CTX)
 <COND (<EQUAL? .CTX ,M-LOOK>
        <TELL THE ,MD-CAGE-KEEPER ", " D ,MD-TOOL-CUP " and " D ,MD-CAGE-CONTROL " are within reach. The relay is " DIR ,P?NORTH ".">
        <CRLF> <RTRUE>)>>

<ROUTINE MD-HANDWHEEL-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL CA ,MD-DOOR-STEM " projects from " THE ,MD-UNDERBRIDGE-DOOR ".">
        <COND (<NOT ,MD-UNDERBRIDGE-OPEN> <TELL " The door is barred.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-SIGNAL-CABIN-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "The cabin faces two dark districts. " CTHE ,MD-CLINIC-LEVER " and " D ,MD-MARKET-LEVER " stand side by side. The ferry landing is " DIR ,P?EAST " and the quay shelter " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-QUAY-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Rain ticks on the shelter roof above " THE ,MD-MANIFEST ". The signal cabin is " DIR ,P?NORTH "." CR>)>>

<ROUTINE MD-MARKET-ROOF-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL CTHE ,MD-ROOF-BEACON " offers a little shelter from the wind. The market hall is " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-HEIGHTS-STEPS-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "The last warm air rises past " A ,MD-CIRCUIT-LEDGER ". The gallery is " DIR ,P?NORTH " and the junction " DIR ,P?DOWN "." CR>)>>

<ROUTINE MD-BOOSTER-GALLERY-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL CTHE ,MD-BOOSTER-MOUNT " is at eye level. To the " DIR ,P?NORTH ", light leaks from Accumulator Hall. The lookout opens to the " DIR ,P?EAST "." CR>)>>

<ROUTINE MD-ACCUMULATOR-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL CTHE ,MD-BUFFER-SOCKET " glows in the dark hall. Wind blows in from the lookout to the " DIR ,P?NORTH ". The hall narrows " DIR ,P?SOUTH " toward the booster." CR>)>>

<ROUTINE MD-LOOKOUT-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Both district roofs are visible beside " THE ,MD-CROSSOVER-HORN ". Accumulator Hall is " DIR ,P?SOUTH ", Booster Gallery " DIR ,P?WEST " and Transfer House " DIR ,P?NORTH "." CR>)>>

<ROUTINE MD-TRANSFER-HOUSE-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "The floor vibrates beneath " A ,MD-TRANSFER-DRUM ". The lookout is " DIR ,P?SOUTH " and Line Walk " DIR ,P?EAST "." CR>)>>

<ROUTINE MD-LINE-WALK-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "You are above the bridge approach. " CA ,MD-INSPECTION-LATCH " guards Feeder Landing " DIR ,P?EAST ". Transfer House is " DIR ,P?WEST "." CR>)>>

<ROUTINE MD-X-TIDE-ARCADE-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A chain ticks against " A ,MD-X-BOLLARD ". Drowned Reading Room is " DIR ,P?NORTH "." CR>)>>

<ROUTINE MD-X-DROWNED-READING-ROOM-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL CA ,MD-X-SLATE " hangs in the old ferry library. The arcade opens " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-X-PUMP-WALK-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "The last span springs underfoot. " CA ,MD-X-FOOTBOLT " and " CA ,MD-X-BASKET " are here." CR>)>>

<ROUTINE MD-BELL-BENCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A vise holds " A ,MD-BELL-MOULD "." CR>)>>

<ROUTINE MD-COMMON-LANDING-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "The handrail ends in a tin bird beside a low " D ,MD-REHEARSAL-HOOK "." CR>)>>

<ROUTINE MD-TURN-ARCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "The arch narrows to one shoulder's width. " CTHE ,MD-TURN-GATE " is here." CR>)>>

<ROUTINE MD-HANDOVER-PORCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL CA ,MD-HANDOVER-SLATE " hangs beside the wet coats." CR>)>>
