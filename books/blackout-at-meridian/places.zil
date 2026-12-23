;"Locations, exits, room descriptions and room hooks."

;"Bridge and relay station."
<ROOM BRIDGE (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR MD-YELLOW-BOY) (ACTION BRIDGE-F)
 (DESC "Meridian Bridge")
 (EAST TO RELAY IF RESCUED ELSE "The passengers are still hanging over the river.")
 (WEST TO MD-FERRY-LANDING IF MD-RELAY ELSE "The river stair opens when the relay is safe.")
 (DOWN TO MD-HANDOVER-PORCH IF RESCUED ELSE "The lower stair is unsafe while the tram swings overhead.")>

<ROOM RELAY (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR) (ACTION RELAY-F)
 (DESC "Relay Station")
 (PSEUDO "GATE" MD-RELAY-GATE-F "STAIRS" MD-RELAY-GATE-F)
 (WEST TO BRIDGE)
 (OUT TO BRIDGE)
 (SOUTH TO MD-INSPECTION-CRADLE)
 (UP TO MD-FEEDER-LANDING IF MD-CLEAR ELSE "The feeder stairs open after the Heights sends clearance.")>

;"Riverbank."
<ROOM MD-FERRY-LANDING (IN ROOMS) (DESC "Ferry Landing") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-FERRY-LOOK-F)
 (PSEUDO "FERRY" MD-FERRY-BOAT-F "BOAT" MD-FERRY-BOAT-F
         "PLATFORM" MD-FERRY-PLATFORM-F)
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
 (UP TO MD-HEIGHTS-STEPS IF MD-ROOFS ELSE "The Heights steps stay closed until the clinic and market have both reported clear.")>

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
 (PSEUDO "CRADLE" MD-CRADLE-F "HOIST" MD-CRADLE-F
         "LAMP" MD-DOOR-LIGHT-F "LIGHT" MD-DOOR-LIGHT-F)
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
 (GLOBAL TRAM)
 (ACTION MD-HANDOVER-PORCH-LOOK-F)
 (UP TO BRIDGE)
 (EAST TO MD-HANDWHEEL-ARCH)>

<ROOM MD-HANDWHEEL-ARCH (IN ROOMS) (DESC "Handwheel Arch") (FLAGS RLANDBIT ONBIT)
 (GLOBAL TRAM)
 (ACTION MD-HANDWHEEL-LOOK-F)
 (WEST TO MD-HANDOVER-PORCH)>

<ROUTINE ROOM-BEG ()
 <COND (<SCENE-REACTION> <RTRUE>) (<AND <VERB? LEAP> <NOT ,PRSO>>
        <COND (<EQUAL? ,HERE ,BRIDGE> <MSG-LEAP-BRIDGE>)
              (T <MSG-LEAP-IDLE>)>)
       (<AND <VERB? SWIM> <NOT ,PRSO>> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)>>

<ROUTINE BRIDGE-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG>
        <COND (<AND <NOT ,RESCUED> <MD-STRAP-TAUT?>>
               <COND (<AND <VERB? WALK> <EQUAL? ,PRSO ,P?DOWN ,P?EAST>>
                      <TELL "The passengers are still aboard. You're the only one close enough to help them down." CR>
                      <RTRUE>)
                     (<AND <VERB? TAKE> <NOT ,PRSI> <EQUAL? ,PRSO ,HANDS ,MD-YELLOW-BOY ,TRAM>>
                      <PERFORM ,V?RPG-RESCUE ,TRAM> <RTRUE>)>)>
        <ROOM-BEG>)
       (<EQUAL? .RARG ,M-ENTER>
        <COND (<AND <MD-BRIDGE-CALL-AVAILABLE?> <0? ,MD-BRIDGE-CALL>>
               <ENABLE <QUEUE I-MD-BRIDGE-CALL 3>>)>
        <RFALSE>)
       (<EQUAL? .RARG ,M-LOOK>
        <TELL "Rain lashes the bridge. ">
        <COND (,RESCUED
               <TELL CTHE ,STATION " lies " DIR ,P?EAST ". Steps lead " DIR ,P?DOWN " to the porch.">
               <COND (,MD-RELAY <TELL " The ferry landing is " DIR ,P?WEST ".">)>)
              (T <TELL "The wreck cuts off " THE ,STATION " to the " DIR ,P?EAST ".">)>
        <CRLF> <RTRUE>)>>

<ROUTINE RELAY-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG> <ROOM-BEG>)
       (<EQUAL? .RARG ,M-LOOK>
        <TELL CA ,CONSOLE " lights the concrete hall. A hinged " D ,MD-INSPECTION-LAMP " and " A ,SUPPLIES " flank the bridge door " DIR ,P?WEST ".">
        <TELL " The inspection cradle is " DIR ,P?SOUTH ".">
        <COND (,MD-CLEAR <TELL " Stairs lead " DIR ,P?UP " to the feeder.">)
              (T <TELL " A gate blocks the stairs " DIR ,P?UP ".">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-RELAY-GATE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,PSEUDO-OBJECT>> <RFALSE>)
       (,MD-CLEAR <TELL "The stair gate stands open to the feeder landing." CR>)
       (T <TELL "The stair gate is locked from above. Its indicator reads AWAITING HEIGHTS CLEARANCE." CR>)>>

<ROUTINE MD-FERRY-LOOK-F (RARG)
 <COND (<AND <EQUAL? .RARG ,M-BEG> <VERB? BOARD THROUGH>
             <EQUAL? ,PRSO ,PSEUDO-OBJECT>
             <EQUAL? <GETP ,PRSO ,P?ACTION> ,MD-FERRY-BOAT-F>>
        <COND (,MD-FERRY <TELL "The ferry is empty. You stay on the landing." CR>)
              (T <TELL "You stay at the landing, where you can help the deckhand ashore." CR>)>)
       (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-FERRY <TELL "The empty ferry rides at the landing. ">)
              (<NOT ,MD-PLATFORM> <TELL "A deckhand waits aboard the ferry, below the sunken platform. ">)
              (,MD-LINE <TELL "The ferry line holds the boat alongside. The deckhand reaches for you. ">)
              (T <TELL "The platform is level, but the ferry drifts away on its loose line. ">)>
        <TELL "The bridge is " DIR ,P?EAST ", the signal cabin " DIR ,P?WEST ". Steps " DIR ,P?SOUTH " descend to the tide arcade under the landing." CR>)>>

<ROUTINE MD-TRIAGE-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL CA ,MD-INCIDENT-BOARD " stands where the clinic road runs " DIR ,P?NORTH ". The market is " DIR ,P?WEST " and the quay " DIR ,P?SOUTH ".">
        <COND (,MD-ROOFS <TELL " Steps run " DIR ,P?UP " to the Heights.">)
              (T <TELL " The Heights steps " DIR ,P?UP " are closed pending both all-clears.">)>
        <CRLF>)>>

<ROUTINE MD-BAY-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-RAMP <TELL "The receiving ramp sits level. ">)
              (T <TELL "The receiving ramp sags. ">)>
        <TELL CA ,MD-HAND-PUMP " stands by " A ,MD-INTERCOM ". The ward is " DIR ,P?NORTH ", the bell bench " DIR ,P?EAST " and Triage Junction " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-WARD-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-CLINIC <TELL "Water creeps past the abandoned trolley. ">)
              (,MD-TROLLEY <TELL CTHE ,MD-PATIENTS " gather beside the braked trolley. ">)
              (T <TELL CTHE ,MD-PATIENTS " wait beside a trolley that keeps rolling on the wet tiles. ">)>
        <TELL "The ambulance bay is " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-MARKET-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-MARKET <TELL "The high stalls are empty above the braced bench. ">)
              (,MD-BENCH <TELL "Stallholders wait above the braced bench. ">)
              (T <TELL "Stallholders huddle on the raised stalls. A rescue bench stands across the floodwater. ">)>
        <TELL CA ,MD-LOAD-BOARD " stands by the roof stair " DIR ,P?NORTH ". The exit " DIR ,P?EAST " leads to Triage Junction." CR>)>>

<ROUTINE MD-FEEDER-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL CA ,MD-FEEDER-HANDSET " crackles above the inspection bench. Line Walk is " DIR ,P?WEST ". ">
        <COND (,MD-CLEAR <TELL "The steps " DIR ,P?DOWN " to the relay are open.">)
              (T <TELL "The relay steps " DIR ,P?DOWN " are closed.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE MD-SORTING-LOFT-F (CTX)
 <COND (<EQUAL? .CTX ,M-ENTER> <MD-ARM-COAT-VOICES> <RFALSE>)
       (<EQUAL? .CTX ,M-LOOK>
        <TELL "In the coat loft, a wet clothesline drips onto the boards. Return clips hang in the hatch where people claim their coats. The quay is " DIR ,P?EAST "." CR>)>>

<ROUTINE MD-CRADLE-ROOM-F (CTX)
 <COND (<EQUAL? .CTX ,M-LOOK>
        <COND (,MD-CAGE-LOW <TELL "The cradle rests at the lower sill. ">)
              (,MD-CAGE-HIGH <TELL "The cradle rests below the upper beam. ">)
              (T <TELL "The cradle hums along its track. ">)>
        <TELL "The travel handle stands beside the brass keeper. The relay is " DIR ,P?NORTH "." CR>)>>

<ROUTINE MD-CRADLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,PSEUDO-OBJECT>> <RFALSE>)
       (<AND <VERB? RAISE> ,MD-CAGE-HIGH> <TELL "The cradle is already at the upper sill." CR>)
       (<AND <VERB? LOWER> ,MD-CAGE-LOW> <TELL "The cradle is already at the lower sill." CR>)
       (<VERB? USE MOVE RAISE LOWER>
        <PERFORM ,V?USE ,MD-CAGE-CONTROL> <RTRUE>)
       (T <TELL "The cradle carries tools under the beam. A travel handle controls the hoist. The relay hall is north." CR>)>>

<ROUTINE MD-DOOR-LIGHT-F ()
 <TELL "Light spills through the doorway from the relay hall to the north. The lamp pivots on the hall wall, out of reach from here." CR>>

<ROUTINE MD-HANDWHEEL-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Under the bridge, the equipment hatch and rescue cot share a narrow track. ">
        <COND (,MD-UNDERBRIDGE-OPEN <TELL "River crew voices carry through the open service door. ">)
              (T <TELL "A square stem projects from the barred service door. ">)>
        <TELL "The handover porch is " DIR ,P?WEST "." CR>)>>

<ROUTINE MD-SIGNAL-CABIN-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (<EQUAL? ,MD-CREW 1> <TELL "The clinic lever stands thrown. ">)
              (<EQUAL? ,MD-CREW 2> <TELL "The market lever stands thrown. ">)
              (T <TELL "The clinic and market levers share a single signal wire. ">)>
        <TELL "The ferry landing is " DIR ,P?EAST " and the quay shelter " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-QUAY-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-MANIFEST-READ <TELL "The crew's marked manifest lies open. ">)
              (,MD-FERRY <TELL "Inez's signature is fresh on the quay manifest. ">)
              (T <TELL "The quay manifest lies open to an empty line. ">)>
        <TELL "The signal cabin is " DIR ,P?NORTH ", Triage Junction " DIR ,P?EAST ", the sorting loft " DIR ,P?WEST ", and the turn arch " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-MARKET-ROOF-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL CTHE ,MD-ROOF-BEACON " faces the Heights. ">
        <COND (,MD-MARKET-REPORT <TELL "Its light is flashing. ">)
              (,MD-MARKET <TELL "The stallholders crowd around its dark lamp. ">)
              (T <TELL "Its lamp is dark. ">)>
        <TELL "The market hall is " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-HEIGHTS-STEPS-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "The last warm air rises past " A ,MD-CIRCUIT-LEDGER ". The gallery is " DIR ,P?NORTH " and the junction " DIR ,P?DOWN "." CR>)>>

<ROUTINE MD-BOOSTER-GALLERY-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-LINK <TELL "A ring of light surrounds the booster mount. ">)
              (T <TELL "The booster mount has an empty slot marked CLINIC. ">)>
        <TELL "Accumulator Hall is " DIR ,P?NORTH ", the lookout " DIR ,P?EAST " and the Heights steps " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-ACCUMULATOR-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-BUFFER <TELL "The buffer socket shines steadily. ">)
              (T <TELL "The empty buffer socket flickers. MARKET is stamped above it. ">)>
        <TELL "Wind blows in from the lookout to the " DIR ,P?NORTH ". The hall narrows " DIR ,P?SOUTH " toward the booster." CR>)>>

<ROUTINE MD-LOOKOUT-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-HORN <TELL "Two short tones repeat in the crossover horn. ">)
              (<AND ,MD-LINK ,MD-BUFFER> <TELL "Voices break through the static in the crossover horn. ">)
              (T <TELL "Wind whistles through the silent crossover horn. ">)>
        <TELL "Accumulator Hall is " DIR ,P?SOUTH ", Booster Gallery " DIR ,P?WEST " and Transfer House " DIR ,P?NORTH "." CR>)>>

<ROUTINE MD-TRANSFER-HOUSE-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "The floor vibrates beneath " A ,MD-TRANSFER-DRUM ". The lookout is " DIR ,P?SOUTH " and Line Walk " DIR ,P?EAST "." CR>)>>

<ROUTINE MD-LINE-WALK-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-LATCH <TELL "The raised inspection latch leaves a clear path to ">)
              (,MD-TRANSFER <TELL "A green light shines above the loose inspection latch at the gate to ">)
              (T <TELL "A locked inspection latch bars the way to ">)>
        <TELL "Feeder Landing " DIR ,P?EAST ". Transfer House is " DIR ,P?WEST "." CR>)>>

<ROUTINE MD-X-TIDE-ARCADE-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A chain ticks against a mooring bollard below the landing. The steps lead back " DIR ,P?UP ", the old reading room lies " DIR ,P?NORTH ", and the turn arch opens " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-X-DROWNED-READING-ROOM-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A tide slate hangs above the drowned library shelves. A metal walkway " DIR ,P?EAST " leads to the ferry pumps. The tide arcade is " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-X-PUMP-WALK-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-X-RIVER-OPEN <TELL "The red foot bolt stands raised above the draining pump bay. ">)
              (T <TELL "The red foot bolt pins the pump gate above backed-up water. ">)>
        <TELL "A wicker basket hangs above the spray. The reading room is " DIR ,P?WEST " and the quay shelter " DIR ,P?EAST "." CR>)>>

<ROUTINE MD-BELL-BENCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A vise holds a bell mould in this clinic workshop. The ambulance bay is " DIR ,P?WEST ". A ramp leads " DIR ,P?NORTH " to the rehearsal landing." CR>)>>

<ROUTINE MD-COMMON-LANDING-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A rehearsal curtain cuts the echo from this clinic landing. The handrail ends beside a low bell hook. The ramp returns " DIR ,P?SOUTH " to the bell bench." CR>)>>

<ROUTINE MD-TURN-ARCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <COND (,MD-LOW-WALK-OPEN <TELL "The turn gate stands open onto the ferry crew's low step. ">)
              (T <TELL "The turn gate bars the ferry crew's low step. ">)>
        <TELL "A signal arm reaches past the pier stone. The quay is " DIR ,P?NORTH ", the tide arcade " DIR ,P?SOUTH "." CR>)>>

<ROUTINE MD-HANDOVER-PORCH-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A handover slate hangs where the crew receives passengers beneath the bridge. The stair leads " DIR ,P?UP " to the span. The handwheel arch is " DIR ,P?EAST "." CR>)>>
