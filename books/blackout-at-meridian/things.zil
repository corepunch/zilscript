;"Physical objects, scenery and their actions."

<OBJECT TRAM (IN BRIDGE) (DESCFCN TRAM-F) (ACTION TRAM-F)
 (DESC "tram")
 (SYNONYM TRAM TRAIN CARRIAGE PASSENGERS PEOPLE CHILDREN)
 (ADJECTIVE FRONT DISTANT STRANDED)>

<OBJECT MD-TRAM-WINDOW (IN BRIDGE) (DESC "tram window")
 (SYNONYM WINDOW GLASS PANE) (ADJECTIVE TRAM HIGH)
 (FLAGS NDESCBIT) (ACTION MD-TRAM-WINDOW-F)>

<ROUTINE MD-TRAM-WINDOW-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-TRAM-WINDOW>> <RFALSE>)
       (<VERB? KNOCK> <PERFORM ,V?KNOCK ,TRAM> <RTRUE>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (,RESCUED <TELL "Empty seats. Two small fingerprints are drying at the foot of the pane." CR>)
              (,MD-BOY-TAPPED <TELL "Two clear circles in the steam, just where the boy tapped back." CR>)
              (T <TELL "Breath has fogged the inside. In one clear streak you can see a boy in a yellow coat waiting." CR>)>)
       (<VERB? RUB TOUCH>
        <COND (,RESCUED <TELL "The prints are on the inside of the pane." CR>)
              (T <TELL "A smaller hand meets yours from inside. The glass between you warms." CR>)>)
       (<VERB? OPEN TAKE> <TELL "The pane is fixed in its frame." CR>)>>

<OBJECT RAILS (IN BRIDGE) (FLAGS NDESCBIT PLURALBIT OPENBIT) (ACTION RAILS-F)
 (DESC "rails")
 (SYNONYM RAILS RAIL RAILING TRACKS)
 (ADJECTIVE BENT BROKEN STURDY INTACT FIXED BRIDGE STEEL)>

<OBJECT CABLE (IN BRIDGE) (FLAGS NDESCBIT) (ACTION CABLE-F)
 (DESC "cable")
 (SYNONYM CABLE WIRE)
 (ADJECTIVE OVERHEAD SAGGING)>

<OBJECT CONSOLE (IN RELAY) (FLAGS NDESCBIT) (ACTION CONSOLE-F)
 (DESC "relay console")
 (SYNONYM CONSOLE RELAY LEVER SCREENS PANEL BOARD SWITCH INDICATORS)
 (ADJECTIVE RELAY MANUAL BYPASS DISTRICT)>

<OBJECT MD-RELAY-WALL (IN RELAY) (DESC "far wall")
 (SYNONYM WALL CONCRETE)
 (ADJECTIVE FAR BARE CONCRETE OPPOSITE)
 (FLAGS NDESCBIT) (ACTION MD-RELAY-WALL-F)>

<ROUTINE MD-RELAY-WALL-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-INSPECTION-LAMP> <VERB? TURN MD-AIM USE>>
        <MD-AIM-LAMP>)
       (<NOT <EQUAL? ,PRSO ,MD-RELAY-WALL>> <RFALSE>)
       (,MD-LAMP-AIMED <TELL "A bright oval of lamplight rests on the concrete." CR>)
       (T <TELL "The bare wall is well away from the lever, within the sweep of the lamp." CR>)>>

<OBJECT MD-INSPECTION-LAMP (IN RELAY) (DESC "inspection lamp")
 (SYNONYM LAMP LIGHT SPOTLIGHT BEAM HINGE) (ADJECTIVE INSPECTION HINGED WORK)
 (FLAGS NDESCBIT TURNBIT LIGHTBIT ONBIT) (ACTION MD-INSPECTION-LAMP-F)>

<OBJECT SUPPLIES (IN RELAY) (FLAGS NDESCBIT) (ACTION KIT-F)
 (DESC "emergency kit")
 (SYNONYM KIT)
 (ADJECTIVE EMERGENCY RECOVERY)>

<OBJECT RAIN (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION RAIN-F)
 (DESC "rain")
 (SYNONYM RAIN STORM)>

<OBJECT CITY (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION CITY-F)
 (DESC "city")
 (SYNONYM CITY MERIDIAN SKYLINE POWER)
 (ADJECTIVE DARK)>

<OBJECT RIVER (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION RIVER-F)
 (DESC "river")
 (SYNONYM RIVER CURRENT)>

<OBJECT BRIDGE-SPAN (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION BRIDGE-SPAN-F)
 (DESC "bridge")
 (SYNONYM BRIDGE)
 (ADJECTIVE MERIDIAN)>

<OBJECT STATION (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION STATION-F)
 (DESC "relay station")
 (SYNONYM STATION BUILDING HALL)
 (ADJECTIVE RELAY CONCRETE)>

<OBJECT STATION-DOOR (IN LOCAL-GLOBALS) (FLAGS NDESCBIT) (ACTION STATION-DOOR-F)
 (DESC "station door")
 (SYNONYM DOOR DOORWAY)
 (ADJECTIVE STATION STEEL)>

<OBJECT MD-FERRY-LINE (IN MD-FERRY-LANDING) (DESC "ferry line")
 (SYNONYM LINE ROPE) (ADJECTIVE FERRY)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-FERRY-LINE-F)>

<OBJECT MD-FERRY-HOOK (IN MD-X-PUMP-WALK) (DESC "ferry hook")
 (SYNONYM HOOK) (ADJECTIVE FERRY)
 (FLAGS TAKEBIT) (ACTION MD-FERRY-HOOK-F)>

<OBJECT MD-CLINIC-LEVER (IN MD-SIGNAL-CABIN) (DESC "clinic lever")
 (SYNONYM LEVER SIGNAL) (ADJECTIVE CLINIC RED)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-CLINIC-LEVER-F)>

<OBJECT MD-MARKET-LEVER (IN MD-SIGNAL-CABIN) (DESC "market lever")
 (SYNONYM LEVER SIGNAL) (ADJECTIVE MARKET WHITE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-MARKET-LEVER-F)>

<OBJECT MD-MANIFEST (IN MD-QUAY) (DESC "quay manifest")
 (SYNONYM MANIFEST REGISTER) (ADJECTIVE QUAY)
 (FLAGS NDESCBIT READBIT) (ACTION MD-MANIFEST-F)>

<OBJECT MD-INCIDENT-BOARD (IN MD-TRIAGE) (DESC "incident board")
 (SYNONYM BOARD STATUS) (ADJECTIVE INCIDENT)
 (FLAGS NDESCBIT READBIT) (ACTION MD-INCIDENT-BOARD-F)>

<OBJECT MD-INTERCOM (IN MD-AMBULANCE-BAY) (DESC "bay intercom")
 (SYNONYM INTERCOM SPEAKER RADIO) (ADJECTIVE BAY CLINIC)
 (FLAGS NDESCBIT) (ACTION MD-INTERCOM-F)>

<OBJECT MD-HAND-PUMP (IN MD-AMBULANCE-BAY) (DESC "hand pump")
 (SYNONYM PUMP RAMP) (ADJECTIVE HAND RECEIVING)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-HAND-PUMP-F)>

<OBJECT MD-WARD-TROLLEY (IN MD-CLINIC-WARD) (DESC "ward trolley")
 (SYNONYM TROLLEY STRETCHER CATCH BRAKE) (ADJECTIVE WARD WHEEL)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-WARD-TROLLEY-F)>

<OBJECT MD-INSULATED-LINK (IN MD-CLINIC-WARD) (DESC "insulated link")
 (SYNONYM LINK CONNECTOR) (ADJECTIVE INSULATED CLINIC)
 (FDESC "An insulated link lies on a ward shelf.")
 (FLAGS TAKEBIT) (ACTION MD-INSULATED-LINK-F)>

<OBJECT MD-RESCUE-BENCH (IN MD-MARKET-HALL) (DESC "rescue bench")
 (SYNONYM BENCH SEAT) (ADJECTIVE RESCUE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-RESCUE-BENCH-F)>

<OBJECT MD-LOAD-BOARD (IN MD-MARKET-HALL) (DESC "load board")
 (SYNONYM BOARD CHALK) (ADJECTIVE LOAD MARKET)
 (FLAGS NDESCBIT READBIT) (ACTION MD-LOAD-BOARD-F)>

<OBJECT MD-ROOF-BEACON (IN MD-MARKET-ROOF) (DESC "roof beacon")
 (SYNONYM BEACON LIGHT) (ADJECTIVE ROOF)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-ROOF-BEACON-F)>

<OBJECT MD-BUFFER-CELL (IN MD-MARKET-ROOF) (DESC "buffer cell")
 (SYNONYM CELL BATTERY) (ADJECTIVE BUFFER MARKET)
 (FDESC "A buffer cell rests beside the beacon.")
 (FLAGS TAKEBIT) (ACTION MD-BUFFER-CELL-F)>

<OBJECT MD-CIRCUIT-LEDGER (IN MD-HEIGHTS-STEPS) (DESC "circuit ledger")
 (SYNONYM LEDGER RECORD) (ADJECTIVE CIRCUIT)
 (FLAGS NDESCBIT READBIT) (ACTION MD-CIRCUIT-LEDGER-F)>

<OBJECT MD-BOOSTER-MOUNT (IN MD-BOOSTER-GALLERY) (DESC "booster mount")
 (SYNONYM MOUNT SOCKET BOOSTER) (ADJECTIVE BOOSTER)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-BOOSTER-MOUNT-F)>

<OBJECT MD-BUFFER-SOCKET (IN MD-ACCUMULATOR) (DESC "buffer socket")
 (SYNONYM SOCKET CONTACT ACCUMULATOR) (ADJECTIVE BUFFER)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-BUFFER-SOCKET-F)>

<OBJECT MD-CROSSOVER-HORN (IN MD-LOOKOUT) (DESC "crossover horn")
 (SYNONYM HORN SIGNAL) (ADJECTIVE CROSSOVER)
 (FLAGS NDESCBIT) (ACTION MD-CROSSOVER-HORN-F)>

<OBJECT MD-TRANSFER-DRUM (IN MD-TRANSFER-HOUSE) (DESC "transfer drum")
 (SYNONYM DRUM CONTROL SWITCH) (ADJECTIVE TRANSFER)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-TRANSFER-DRUM-F)>

<OBJECT MD-INSPECTION-LATCH (IN MD-LINE-WALK) (DESC "inspection latch")
 (SYNONYM LATCH CATCH) (ADJECTIVE INSPECTION)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-INSPECTION-LATCH-F)>

<OBJECT MD-FEEDER-HANDSET (IN MD-FEEDER-LANDING) (DESC "feeder handset")
 (SYNONYM HANDSET PHONE RADIO) (ADJECTIVE FEEDER)
 (FLAGS NDESCBIT) (ACTION MD-FEEDER-HANDSET-F)>

<OBJECT MD-INSPECTION-BENCH (IN MD-FEEDER-LANDING) (DESC "inspection bench")
 (SYNONYM BENCH SHELF) (ADJECTIVE INSPECTION)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 5) (ACTION MD-INSPECTION-BENCH-F)>

<OBJECT MD-X-BOLLARD (IN MD-X-TIDE-ARCADE) (DESC "mooring bollard")
 (SYNONYM BOLLARD POST) (ADJECTIVE MOORING)
 (FLAGS NDESCBIT) (ACTION MD-X-BOLLARD-F)>

<OBJECT MD-X-CHAIN (IN MD-X-TIDE-ARCADE) (DESC "mooring chain")
 (SYNONYM CHAIN LINKS) (ADJECTIVE MOORING)
 (FLAGS NDESCBIT) (ACTION MD-X-CHAIN-F)>

<OBJECT MD-X-SLATE (IN MD-X-DROWNED-READING-ROOM) (DESC "tide slate")
 (SYNONYM SLATE TABLET) (ADJECTIVE TIDE)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SLATE-F)>

<OBJECT MD-RIVER-PENNANT (IN MD-X-DROWNED-READING-ROOM) (DESC "ferry pennant")
 (SYNONYM PENNANT FLAG) (ADJECTIVE WHITE FERRY)
 (FLAGS TAKEBIT) (ACTION MD-RIVER-PENNANT-F)>

<OBJECT MD-X-PUMP-GATE (IN MD-X-PUMP-WALK) (DESC "pump gate")
 (SYNONYM GATE SLUICE) (ADJECTIVE PUMP)
 (FLAGS NDESCBIT) (ACTION MD-X-PUMP-GATE-F)>

<ROUTINE MD-X-PUMP-GATE-F ()
 <COND (<VERB? EXAMINE OPEN PUSH MOVE PULL USE>
        <COND (,MD-X-RIVER-OPEN <TELL "Water pours through the open gate. The platform is level with the landing again." CR>)
              (,MD-X-RIVER-READY <TELL "The water presses the gate against its frame. The red foot bolt sits one notch below the mark on the rising-tide diagram." CR>)
              (T <TELL "A red foot bolt holds the gate shut. The marks beside it match the tide slate in the reading room to the west." CR>)>)>>

<OBJECT MD-X-FOOTBOLT (IN MD-X-PUMP-WALK) (DESC "red foot bolt")
 (SYNONYM FOOTBOLT BOLT FOOT) (ADJECTIVE RED)
 (FLAGS NDESCBIT) (ACTION MD-X-FOOTBOLT-F)>

<OBJECT MD-X-BASKET (IN MD-X-PUMP-WALK) (DESC "wicker basket")
 (SYNONYM BASKET HAMPER) (ADJECTIVE WICKER)
 (FLAGS NDESCBIT) (ACTION MD-X-BASKET-F)>

<OBJECT MD-CAGE-CONTROL (IN MD-INSPECTION-CRADLE) (DESC "travel handle")
 (SYNONYM HANDLE LEVER) (ADJECTIVE TRAVEL HOIST)
 (FLAGS NDESCBIT) (ACTION MD-CAGE-CONTROL-F)>

<OBJECT MD-CAGE-KEEPER (IN MD-INSPECTION-CRADLE) (DESC "brass keeper")
 (SYNONYM KEEPER CATCH FASTENER) (ADJECTIVE BRASS TOOL)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 2) (ACTION MD-CAGE-KEEPER-F)>

<OBJECT MD-TOOL-CUP (IN MD-INSPECTION-CRADLE) (DESC "tool cup")
 (SYNONYM CUP HOLDER) (ADJECTIVE TOOL)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 5) (ACTION MD-TOOL-CUP-F)>

<OBJECT MD-CHALK-TUBE (IN MD-TOOL-CUP) (DESC "chalk tube")
 (SYNONYM CHALK TUBE) (ADJECTIVE CHALK)
 (FLAGS TAKEBIT) (ACTION MD-CHALK-TUBE-F)>

<OBJECT MD-CAGE-PIN (IN MD-INSPECTION-CRADLE) (DESC "retaining pin")
 (SYNONYM PIN) (ADJECTIVE RETAINING BRASS)
 (FLAGS TAKEBIT) (ACTION MD-CAGE-PIN-F)>

<OBJECT MD-HOIST-NET (IN MD-INSPECTION-CRADLE) (DESC "safety net")
 (SYNONYM NET MESH) (ADJECTIVE SAFETY)
 (FLAGS CONTBIT OPENBIT) (CAPACITY 8) (DESCFCN MD-HOIST-NET-F)
 (ACTION MD-HOIST-NET-F)>

<OBJECT MD-SORTING-HOOKS (IN MD-SORTING-LOFT) (DESC "coat hooks")
 (SYNONYM HOOK HOOKS PEGS) (ADJECTIVE COAT SORTING)
 (FLAGS PLURALBIT NDESCBIT) (ACTION MD-SORTING-HOOKS-F)>

<OBJECT MD-WET-CLOTHESLINE (IN MD-SORTING-LOFT) (DESC "wet clothesline")
 (SYNONYM CLOTHESLINE LINE COATS) (ADJECTIVE WET)
 (FLAGS NDESCBIT) (ACTION MD-WET-CLOTHESLINE-F)>

<OBJECT MD-COAT-CLAIM (IN MD-SORTING-LOFT) (DESC "coat claim")
 (SYNONYM CLAIM TICKET STUB) (ADJECTIVE COAT BLUE)
 (FLAGS NDESCBIT READBIT TAKEBIT) (ACTION MD-COAT-CLAIM-F)>

<OBJECT MD-RETURN-CLIPS (IN MD-SORTING-LOFT) (DESC "return clips")
 (SYNONYM CLIPS CLIP RACK RETURN) (FLAGS NDESCBIT CONTBIT OPENBIT)
 (CAPACITY 2) (ACTION MD-RETURN-CLIPS-F)>

<OBJECT MD-BELL-MOULD (IN MD-BELL-BENCH) (DESC "bell mould")
 (SYNONYM MOULD MOLD VISE JAWS) (ADJECTIVE BELL EMPTY)
 (FLAGS NDESCBIT) (ACTION MD-BELL-MOULD-F)>

<OBJECT MD-PRACTICE-BELL (IN MD-BELL-BENCH) (DESC "practice bell")
 (SYNONYM BELL) (ADJECTIVE PRACTICE SMALL)
 (FLAGS TAKEBIT CONTBIT OPENBIT) (CAPACITY 2) (ACTION MD-PRACTICE-BELL-F)>

<OBJECT MD-FELT-PAD (IN MD-BELL-BENCH) (DESC "felt pad")
 (SYNONYM PAD FELT) (ADJECTIVE CRESCENT)
 (FLAGS TAKEBIT) (ACTION MD-FELT-PAD-F)>

<OBJECT MD-REHEARSAL-HOOK (IN MD-COMMON-LANDING) (DESC "bell hook")
 (SYNONYM HOOK HANGER) (ADJECTIVE LOW BELL)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 10)
 (ACTION MD-REHEARSAL-HOOK-F)>

<OBJECT MD-REHEARSAL-CURTAIN (IN MD-COMMON-LANDING) (DESC "rehearsal curtain")
 (SYNONYM CURTAIN DRAPE REHEARSAL) (FLAGS NDESCBIT) (ACTION MD-REHEARSAL-CURTAIN-F)>

<OBJECT MD-TURN-GATE (IN MD-TURN-ARCH) (DESC "turn gate")
 (SYNONYM GATE LATCH) (ADJECTIVE TURN LOW)
 (FLAGS NDESCBIT) (ACTION MD-TURN-GATE-F)>

<OBJECT MD-SIGNAL-ARM (IN MD-TURN-ARCH) (DESC "signal arm")
 (SYNONYM ARM SIGNAL BOOM) (ADJECTIVE SIGNAL)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 2) (ACTION MD-SIGNAL-ARM-F)>

<OBJECT MD-HANDOVER-SLATE (IN MD-HANDOVER-PORCH) (DESC "handover slate")
 (SYNONYM SLATE BOARD) (ADJECTIVE HANDOVER CHALK)
 (FLAGS NDESCBIT READBIT) (ACTION MD-HANDOVER-SLATE-F)>

<OBJECT MD-SUPPLY-WELL (IN MD-HANDWHEEL-ARCH) (DESC "equipment hatch")
 (SYNONYM HATCH WELL RECESS) (ADJECTIVE EQUIPMENT) (FLAGS NDESCBIT CONTBIT OPENBIT)
 (CAPACITY 20) (ACTION MD-SUPPLY-WELL-F)>

<OBJECT MD-RESCUE-COT (IN MD-SUPPLY-WELL) (DESC "rescue cot")
 (SYNONYM COT STRETCHER BED) (ADJECTIVE RESCUE CANVAS)
 (FLAGS NDESCBIT VEHBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 16)
 (ACTION MD-RESCUE-COT-F)>

<OBJECT MD-COT-BRAKE (IN MD-RESCUE-COT) (DESC "foot brake")
 (SYNONYM BRAKE PEDAL) (ADJECTIVE FOOT)
 (FLAGS NDESCBIT) (ACTION MD-COT-BRAKE-F)>

<OBJECT MD-DOOR-STEM (IN MD-HANDWHEEL-ARCH) (DESC "square stem")
 (SYNONYM STEM SPINDLE SOCKET SHAFT) (ADJECTIVE SQUARE DOOR)
 (FLAGS NDESCBIT CONTBIT OPENBIT TURNBIT) (CAPACITY 6)
 (ACTION MD-DOOR-STEM-F)>

<OBJECT MD-UNDERBRIDGE-DOOR (IN MD-HANDWHEEL-ARCH) (DESC "underbridge door")
 (SYNONYM DOOR BAR ESCAPE) (ADJECTIVE UNDERBRIDGE BARRED HEAVY LOW SERVICE)
 (FLAGS NDESCBIT DOORBIT) (ACTION MD-UNDERBRIDGE-DOOR-F)>

<ROUTINE MD-RESCUE-STRAP-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL "An orange " D ,MD-RESCUE-STRAP " lies beside a sturdy railing." CR>)
       (.CONTEXT <RFALSE>)
       (<NOT <EQUAL? ,PRSO ,MD-RESCUE-STRAP>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (<MD-STRAP-TAUT?>
               <TELL CTHE ,MD-RESCUE-STRAP " holds " THE ,TRAM " to the rail. " CTHE ,CABLE " no longer jerks when the carriage moves" ,PERIOD>)
              (T <TELL CTHE ,MD-RESCUE-STRAP " has a hook at each end. They're wide enough for the tram's grab rail and the bridge railing" ,PERIOD>)>)
       (<AND <MD-STRAP-TAUT?> <VERB? TAKE UNTIE>>
        <COND (,RESCUED <TELL "Leave the strap in place for the repair crew" ,PERIOD>)
              (<ITAKE> <TELL "You free the strap. The tram swings again" ,PERIOD>)>
        <RTRUE>)
       (<VERB? TAKE>
        <COND (<EQUAL? <ITAKE> T>
               <TELL "You pick up the orange strap. A steel hook swings from each end. Either would fit around the bridge railing" ,PERIOD>)>
        <RTRUE>)
       (<VERB? TIE PUT-ON USE> <MD-SECURE-TRAM ,PRSI>)>>

<ROUTINE MD-SECURE-TRAM (TARGET)
 <COND (,RESCUED <TELL "The passengers are safe. Leave the tram for the repair crew" ,PERIOD>)
       (<MD-STRAP-TAUT?> <TELL "The strap is already holding the tram steady. The passengers need your help getting down" ,PERIOD>)
       (<NOT <HELD? ,MD-RESCUE-STRAP>> <TELL "The orange strap is still lying beside the railing" ,PERIOD>)
       (<NOT .TARGET>
        <TELL "One hook catches the tram's grab rail. A gust nearly pulls you over. You snatch it back. The other end needs something fixed" ,PERIOD>)
       (<NOT <EQUAL? .TARGET ,RAILS ,TRAM>>
        <TELL "The hook slips off. The strap needs something fixed and strong enough to take the strain" ,PERIOD>)
       (T <MOVE ,MD-RESCUE-STRAP ,RAILS>
          <FSET ,MD-RESCUE-STRAP ,NDESCBIT>
          <TELL "You clip one hook to the tram and the other to the bridge railing. The strap snaps taut. The carriage stops swinging." CR
                "The crew slides the net under the door. A boy in a yellow raincoat reaches for your hand." CR
                "\"We're ready!\" the chief calls. \"One at a time!\"" CR>)>>

<ROUTINE TRAM-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (,RESCUED <TELL "The empty " D ,TRAM " still hangs over the river.">)
              (<MD-STRAP-TAUT?> <TELL "The strap holds the stranded " D ,TRAM " steady. A boy reaches out from the doorway.">)
              (T <TELL CA ,TRAM " full of passengers swings clear of their net." CR
                       "\"We need it steady!\" the chief shouts.">)>
        <CRLF> <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<NOT <EQUAL? ,PRSO ,TRAM>> <RFALSE>)
       (<EQUAL? ,HERE ,MD-HANDOVER-PORCH ,MD-HANDWHEEL-ARCH> <MD-TRAM-BELOW>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (,RESCUED <MSG-TRAM-EXAMINE-RESCUED>)
              (T <MSG-TRAM-EXAMINE>)>)
       (<VERB? LISTEN>
        <COND (,RESCUED <MSG-TRAM-LISTEN-RESCUED>)
              (T <MSG-TRAM-LISTEN>)>)
       (<VERB? PUSH> <MSG-TRAM-PUSH>)
       (<VERB? RPG-ATTACK> <MSG-TRAM-ATTACK>)
       (<OR <AND <VERB? TIE> <NOT ,PRSI>>
            <AND <VERB? TIE USE> <EQUAL? ,PRSI ,MD-RESCUE-STRAP ,RAILS>>>
        <MD-SECURE-TRAM ,TRAM>)
       (<VERB? TAKE CLIMB-ON CLIMB-FOO THROUGH USE>
        <COND (,RESCUED <MSG-TRAM-RESCUE-RESCUED>)
              (T <MSG-TRAM-TRY-RESCUE>)>)
       (<AND <VERB? UNTIE> <MD-STRAP-TAUT?>> <PERFORM ,V?UNTIE ,MD-RESCUE-STRAP> <RTRUE>)
       (<VERB? RPG-RESCUE PULL MOVE RAISE LOWER>
        <COND (,RESCUED <MSG-TRAM-RESCUE-RESCUED>)
              (<MD-STRAP-TAUT?>
               <SETG RESCUED T>
               <MOVE ,MD-YELLOW-BOY ,MD-HANDOVER-PORCH>
               <SCORE-UPD 5>
               <MSG-TRAM-RESCUED-NOW>)
              (T <TELL "The tram lurches too wildly to reach the passengers. Every gust takes the carriage further from the net." CR>)>
        <RTRUE>)>>

<ROUTINE RAILS-F ()
 <COND (<VERB? EXAMINE> <MSG-RAILS-EXAMINE>)
       (<AND <EQUAL? ,PRSO ,RAILS> <VERB? KNOCK>>
        <COND (<MD-BRIDGE-CALL-AVAILABLE?>
               <SETG MD-BRIDGE-CALL 2>
               <TELL "You knock twice on the rail. The boy below knocks twice on the rail post, then lets go of his foil blanket long enough to wave. This time you can see him smile" ,PERIOD>)
              (T <TELL "The steel rings once and the wind takes it away" ,PERIOD>)>)
       (<VERB? LEAP> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)
       (<VERB? CLIMB-ON CLIMB-FOO CLIMB-UP> <MSG-RAILS-CLIMB-ON>)
       (<VERB? TAKE PULL MOVE PUSH RAISE> <MSG-RAILS-TAKE>)
       (<VERB? RUB> <MSG-RAILS-RUB>)
       (<VERB? RPG-ATTACK> <MSG-RAILS-ATTACK>)>>

<ROUTINE CABLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,CABLE>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,RESCUED <MSG-CABLE-EXAMINE-RESCUED>)
              (T <MSG-CABLE-EXAMINE>)>)
       (<VERB? LISTEN> <MSG-CABLE-LISTEN>)
       (<VERB? RUB> <MSG-CABLE-RUB>)
       (<VERB? RPG-ATTACK> <MSG-CABLE-ATTACK>)
       (<VERB? TAKE CLIMB-ON CLIMB-FOO CLIMB-UP>
        <COND (,RESCUED <MSG-CABLE-TAKE-RESCUED>)
              (T <MSG-CABLE-TRY-RESCUE>)>)
       (<VERB? PULL MOVE RAISE RPG-RESCUE>
        <COND (,RESCUED <MSG-CABLE-TAKE-RESCUED>)
              (T <PERFORM ,V?RPG-RESCUE ,TRAM>)>
        <RTRUE>)>>

<ROUTINE MD-AIM-LAMP ()
 <COND (,MD-LAMP-AIMED
        <TELL "The beam is already on the far wall.">
        <COND (<NOT ,DISABLED> <TELL " The drone stays with it, leaving the lever clear.">)>)
       (T <SETG MD-LAMP-AIMED T>
          <TELL "You swing the lamp to the far wall. The bright patch slides across the concrete.">
          <COND (<NOT ,DISABLED>
                 <TELL " The red eye follows it, then stays there, searching the wall. The lever is free.">)>)>
 <CRLF> <RTRUE>>

<ROUTINE MD-INSPECTION-LAMP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-INSPECTION-LAMP>> <RFALSE>)
       (<VERB? LAMP-OFF> <TELL "The lamp is wired straight into the emergency supply. Only its hinge moves." CR>)
       (<VERB? EXAMINE LOOK-BEHIND LAMP-ON>
        <COND (,MD-LAMP-AIMED
               <TELL "Its bright oval sits on the far wall. The hinge can swing it back to the door" ,PERIOD>)
              (,DISABLED <TELL "The hinged lamp casts a bright oval across the threshold." CR>)
              (T <TELL "It throws a sharp oval across the threshold. The drone's red eye flicks to the beam at every raindrop. The lamp turns on a hinge" ,PERIOD>)>)
       (<AND <VERB? MOVE PUSH TURN PULL> <NOT ,PRSI> ,MD-LAMP-AIMED>
        <SETG MD-LAMP-AIMED <>>
        <TELL "You swing the lamp back to the door.">
        <COND (<NOT ,DISABLED> <TELL " The drone leaves the wall and hangs before the lever again.">)>
        <CRLF> <RTRUE>)
       (<VERB? MOVE PUSH TURN PULL MD-AIM USE>
        <COND (<OR <NOT ,PRSI> <EQUAL? ,PRSI ,DRONE>> <MD-AIM-LAMP>)
              (T <TELL "The hinge runs from the doorway to the bare wall opposite the lever." CR>)>
        <RTRUE>)
       (<VERB? TAKE>
        <TELL "The base is fixed to the wall. The lamp swivels under your fingers.">
        <COND (<NOT ,DISABLED> <TELL " The drone turns with the beam.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE CONSOLE-F ("AUX" DISTRACTED)
 <COND (<NOT <EQUAL? ,PRSO ,CONSOLE>> <RFALSE>)
       (<VERB? EXAMINE OPEN LOOK-INSIDE SEARCH READ>
        <MSG-CONSOLE-EXAMINE>
        <COND (<MD-DRONE-WATCHING-WALL?>
               <TELL " The drone is watching the light on the far wall. You can reach the lever while it looks away" ,PERIOD>)
              (<NOT ,DISABLED> <MSG-CONSOLE-EXAMINE-NOT-DISABLED> <CRLF>)
              (T <CRLF>)>)
       (<VERB? RUB LISTEN> <MSG-CONSOLE-RUB>)
       (<VERB? TAKE> <MSG-CONSOLE-TAKE>)
       (<VERB? RPG-ATTACK> <MSG-CONSOLE-ATTACK>)
       (<VERB? RPG-DISABLE PULL MOVE PUSH TURN USE LAMP-ON>
        <COND (,MD-CLEAR
               <MD-CITY-ENDING>
               <MSG-CONSOLE-WIN>
               <FINISH>)
              (,MD-RELAY
               <TELL "The relay is waiting for city clearance. "><MSG-CONSOLE-EXAMINE> <CRLF>)
              (<OR ,DISABLED <SET DISTRACTED <MD-DRONE-WATCHING-WALL?>>>
               <COND (.DISTRACTED
                      <TELL "You reach the lever while the drone searches the wall. As the bypass takes the load, it folds its rotors and sits down without a shot" ,PERIOD>)>
               <SETG DISABLED T>
               <SETG MD-RELAY T>
               <SCORE-UPD 5>
               <TELL "The console wakes. Two district lines still show red on the board. A call breaks through from the ferry landing, west across the bridge." CR
                     "\"Our deckhand's still aboard! We can't send a crew without her.\"" CR>
               <RTRUE>)
              (T <TELL "The drone blocks your hand. Its stun beam fires and you stagger back onto the bridge. Its eye follows the lamp beam across the doorway." CR>
                 <WALK-TO-BRIDGE>)>
        <RTRUE>)>>

<ROUTINE KIT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,SUPPLIES>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,BOOSTED <MSG-KIT-EXAMINE-BOOSTED>)
              (T <MSG-KIT-EXAMINE>)>)
       (<VERB? OPEN LOOK-INSIDE SEARCH>
        <COND (,BOOSTED <MSG-KIT-EXAMINE-BOOSTED>)
              (T <MSG-KIT-OPEN>)>)
       (<VERB? TAKE> <MSG-KIT-TAKE>)
       (<VERB? RPG-ATTACK> <MSG-KIT-ATTACK>)
       (<VERB? RPG-POWER USE>
        <COND (,BOOSTED <MSG-KIT-POWER-BOOSTED>)
              (T <SETG BOOSTED T>
                 <SCORE-UPD 3>
                 <TELL "You open the kit and press the dressing against your ribs. The sting fades and your hands stop shaking." CR>)>
        <RTRUE>)>>

<ROUTINE RAIN-F ()
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? ,HERE ,BRIDGE> <MSG-RAIN-BRIDGE>)
              (T <MSG-RAIN-EXAMINE>)>)
       (<VERB? LISTEN> <MSG-RAIN-LISTEN>)
       (<VERB? SMELL> <MSG-RAIN-SMELL>)
       (<VERB? TAKE RUB> <MSG-RAIN-TAKE>)>>

<ROUTINE CITY-F ()
 <COND (<VERB? EXAMINE> <MSG-CITY-EXAMINE>)
       (<VERB? LISTEN> <MSG-CITY-LISTEN>)>>

<ROUTINE RIVER-F ()
 <COND (<VERB? EXAMINE> <MSG-RIVER-EXAMINE>)
       (<VERB? SWIM LEAP THROUGH> <MSG-RIVER-SWIM>)
       (<VERB? DRINK> <MSG-RIVER-DRINK>)
       (<VERB? LISTEN> <MSG-RIVER-LISTEN>)>>

<ROUTINE BRIDGE-SPAN-F ()
 <COND (<AND <EQUAL? ,HERE ,BRIDGE> <VERB? LOOK-UNDER>>
        <COND (,RESCUED
               <TELL "The crew's stair goes down beside the bridge. Below, someone has tucked foil under the last rung so it won't blow away." CR>)
              (<MD-STRAP-TAUT?> <TELL "The crew holds the net wide under the open door." CR>)
              (T <TELL "The carriage swings past the edge of the crew's net." CR>)>)
       (<VERB? EXAMINE>
        <COND (<EQUAL? ,HERE ,BRIDGE> <MSG-BRIDGE-SPAN-BRIDGE>)
              (T <MSG-BRIDGE-SPAN-EXAMINE>)>)
       (<VERB? THROUGH CLIMB-ON WALK-TO>
        <COND (<EQUAL? ,HERE ,RELAY> <WALK-TO-BRIDGE>)
              (T <MSG-BRIDGE-SPAN-THROUGH>)>
        <RTRUE>)
       (<VERB? LEAP> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)>>

<ROUTINE MD-TRAM-BELOW ()
 <COND (<VERB? LISTEN>
        <TELL "A wheel ticks overhead. Between ticks, the steel carries the soft slap of an empty seat folding back." CR>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "The bridge deck lies between you and the tram. The last sound of its cable comes through the steel, not through any opening you could climb." CR>)
       (<VERB? RPG-RESCUE> <MSG-TRAM-RESCUE-RESCUED>)
       (T <TELL "The tram is overhead, out of reach. Only the bridge deck would feel that." CR>)>>

<ROUTINE STATION-F ()
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? ,HERE ,RELAY> <MSG-STATION-INSIDE>)
              (T <MSG-STATION-EXAMINE>)>)
       (<VERB? THROUGH WALK-TO>
        <COND (<EQUAL? ,HERE ,RELAY> <MSG-STATION-ALREADY-INSIDE>) (T <WALK-TO-RELAY>)>
        <RTRUE>)
       (<VERB? LISTEN> <MSG-STATION-LISTEN>)>>

<ROUTINE STATION-DOOR-F ()
 <COND (<VERB? EXAMINE> <MSG-STATION-DOOR-EXAMINE>)
       (<VERB? CLOSE LOCK> <MSG-STATION-DOOR-CLOSE>)
       (<VERB? OPEN> <MSG-STATION-DOOR-OPEN>)
       (<VERB? KNOCK> <MSG-STATION-DOOR-KNOCK>)
       (<VERB? THROUGH>
        <COND (<EQUAL? ,HERE ,RELAY> <WALK-TO-BRIDGE>) (T <WALK-TO-RELAY>)>
        <RTRUE>)>>

<ROUTINE MD-FERRY-BOAT-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (,MD-FERRY <TELL "Only the deckhand's wet footprints remain on the ferry." CR>)
              (<NOT ,MD-PLATFORM>
               <TELL "The ferry is afloat, but its deck is a full step below the landing. The submerged platform rides on guides that run down to the pump bay." CR>)
              (,MD-LINE <TELL "The ferry is level and held close. The deckhand has one hand free." CR>)
              (T <TELL "The ferry is level with the platform now. Each swell pulls the boat off again, dragging its loose line." CR>)>)>>

<ROUTINE MD-FERRY-PLATFORM-F ()
 <COND (<VERB? EXAMINE TOUCH>
        <COND (,MD-PLATFORM <TELL "The platform is level with the landing. Water runs between the boards." CR>)
              (T <TELL "Water covers the platform. Its guides disappear below, where the ferry pumps churn." CR>)>)>>

<ROUTINE MD-CATCH-FERRY-LINE ()
 <COND (,MD-LINE <TELL "The hook is already holding the ferry alongside." CR>)
       (<NOT <HELD? ,MD-FERRY-HOOK>>
        <TELL "The loose eye dips into the water each time you reach for it." CR>)
       (T <MOVE ,MD-FERRY-HOOK ,MD-FERRY-LINE>
          <SETG MD-LINE T>
          <SCORE-UPD 3>
          <COND (,MD-PLATFORM
                 <TELL "You catch the loose eye with the hook. The ferry draws alongside. The deckhand reaches for your arm." CR>)
                (T <TELL "You catch the loose eye with the hook. The ferry holds steady below the landing, still too low for the deckhand to step across." CR>)>)>>

<ROUTINE MD-FERRY-LINE-F ()
 <COND (<AND <VERB? PUT PUT-ON TIE USE MD-SNAG>
             <OR <AND <EQUAL? ,PRSO ,MD-FERRY-HOOK> <EQUAL? ,PRSI ,MD-FERRY-LINE>>
                 <AND <EQUAL? ,PRSO ,MD-FERRY-LINE> <EQUAL? ,PRSI <> ,MD-FERRY-HOOK>>>>
        <MD-CATCH-FERRY-LINE>)
       (<AND <VERB? EXAMINE PULL MOVE> <EQUAL? ,PRSO ,MD-FERRY-LINE>>
        <COND (,MD-LINE <TELL "The line is taut. Its iron eye sits snug in the hook." CR>)
              (<VERB? EXAMINE>
               <TELL "The loose end has a spliced iron eye. It skips across the boards whenever the ferry drifts." CR>)
              (T <TELL "The wet line slips through your hands. The iron eye at its end flicks back out of reach." CR>)>)>>

<ROUTINE MD-FERRY-HOOK-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-FERRY-HOOK>> <RFALSE>)
       (<AND <VERB? TAKE UNTIE> <IN? ,MD-FERRY-HOOK ,MD-FERRY-LINE>>
        <TELL "Leave the hook in the line. It is holding the ferry." CR>)
       (<VERB? TAKE>
        <COND (<EQUAL? <ITAKE> T>
               <TELL "You lift the long ferry hook. Its curve is narrow enough to slip through a mooring eye, and the handle has a notch to brace against the landing." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "The hook has a narrow curve and a notched handle long enough to reach over the landing." CR>)
       (<AND <VERB? TIE USE> <NOT ,PRSI> <EQUAL? ,HERE ,MD-FERRY-LANDING>>
        <MD-CATCH-FERRY-LINE>)>>

<ROUTINE MD-CLINIC-LEVER-F ()
 <MD-SEND-CREW 1>>

<ROUTINE MD-MARKET-LEVER-F ()
 <MD-SEND-CREW 2>>

<ROUTINE MD-SEND-CREW (ROUTE)
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? .ROUTE 1> <TELL "The plate reads CLINIC — RAMP CREW.">)
              (T <TELL "The plate reads MARKET — AISLE CREW.">)>
        <COND (<EQUAL? .ROUTE ,MD-CREW> <TELL " The lever is down. Inez answered this call." CR>)
              (,MD-CREW <TELL " The lever is up. The crew answered the other call." CR>)
              (T <TELL " The lever is up. There is only one ferry crew to answer the two calls." CR>)>)
       (<VERB? PULL PUSH MOVE TURN USE>
        <COND (,MD-CREW
               <TELL "The crew already has the ">
               <COND (<EQUAL? ,MD-CREW 1> <TELL "clinic">)
                     (T <TELL "market">)>
               <TELL " call. Their response is marked on the manifest in the quay shelter, south of the cabin." CR>)
              (<NOT ,MD-FERRY>
               <TELL "The lever moves, but no one answers. Through the east window you can still see the deckhand on the ferry." CR>)
              (T
               <MD-DISPATCH-CREW .ROUTE>
               <COND (<EQUAL? .ROUTE 1> <TELL "Inez answers from the quay: 'Clinic. We'll take the ramp.'">)
                     (T <TELL "Inez answers from the quay: 'Market. We'll clear the aisle below the high stalls.'">)>
               <TELL " 'I'll leave the district notes in the manifest, in the shelter south of here.'" CR>)>)>>

<ROUTINE MD-MANIFEST-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,MD-FERRY> <TELL "There is a space for the ferry deckhand. Her boat is still at the landing." CR>)
              (<NOT ,MD-CREW> <TELL "Inez has signed in. Both calls are still open beside her name. Above them is a sketch of the signal cabin, one flight north." CR>)
              (T <COND (<NOT ,MD-MANIFEST-READ> <SCORE-UPD 1>)>
                 <SETG MD-MANIFEST-READ T>
                 <TELL "Inez has signed in. Her notes say Mara is holding the clinic together and Tomas is managing the market. The clinic has its patients on the ward trolley. The market needs something to bridge the last gap under the high stalls. Both entries are marked for Triage Junction, east of the shelter." CR>)>)>>

<ROUTINE MD-INCIDENT-BOARD-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "Crew: ">
        <COND (<EQUAL? ,MD-CREW 1> <TELL "clinic">)
              (<EQUAL? ,MD-CREW 2> <TELL "market">)
              (T <TELL "awaiting a signal">)>
        <COND (<AND ,MD-CREW <L? ,MD-CREW-PHASE 3>>
               <TELL " (en route)">)>
        <TELL "." CR "Clinic: ">
        <COND (,MD-CLINIC-REPORT <TELL "all-clear confirmed">)
              (,MD-CLINIC <TELL "ward evacuated, report pending at the bay intercom">)
              (,MD-RAMP <TELL "ramp raised, patients still in the ward">)
              (T <TELL "ramp down at the ambulance bay">)>
        <TELL "." CR "Market: ">
        <COND (,MD-MARKET-REPORT <TELL "all-clear confirmed">)
              (,MD-MARKET <TELL "stalls evacuated, report pending at the roof beacon">)
              (,MD-BENCH <TELL "bench braced, stallholders still in the hall">)
              (T <TELL "stallholders stranded in the hall">)>
        <TELL "." CR>
        <COND (,MD-ROOFS <TELL "The Heights steps are open." CR>)>
        <RTRUE>)>>

<ROUTINE MD-INTERCOM-F ()
 <COND (<VERB? EXAMINE> <TELL "The speaker is wired to the ramp crew and to the Heights. A call button sits under its grille." CR>)
       (<VERB? LISTEN>
        <COND (,MD-CLINIC-REPORT <TELL "The Heights acknowledges the clinic all-clear over a wash of static." CR>)
              (,MD-CLINIC <TELL "A voice from the Heights keeps asking whether the ward is empty." CR>)
              (T <TELL "You hear Mara and the ramp crew checking in over static." CR>)>)
       (<VERB? USE PUSH TALK RPG-POWER MD-REPORT>
        <COND (<AND ,MD-CLINIC ,MD-RAMP <NOT ,MD-CLINIC-REPORT>>
               <SETG MD-CLINIC-REPORT T>
               <SCORE-UPD 1>
               <TELL "You call in the clinic all-clear. A voice from the Heights repeats it back and asks you to bring the ward's insulated link for their booster." CR>
               <MD-CHECK-ROOFS>)
              (,MD-CLINIC-REPORT <TELL "The clinic has already reported clear. Mara keeps the channel open for the market." CR>)
              (<VERB? MD-REPORT> <TELL "'How many are still in the ward?' asks a voice from the Heights." CR>)
              (,MD-RAMP <TELL "'The ramp is up,' someone answers. 'We're still waiting for the ward to clear.'" CR>)
              (<AND <EQUAL? ,MD-CREW 1> <G=? ,MD-CREW-PHASE 3>>
               <SETG MD-RAMP T>
               <SCORE-UPD 3>
               <TELL "Inez answers through the intercom. The crew lifts the ramp together. You can hear Mara clearing a path for the first trolley." CR>)
              (<EQUAL? ,MD-CREW 1>
               <TELL "Footsteps at the other end. The crew is still on its way. The intercom goes quiet, and the ramp doesn't move." CR>)
              (T <TELL "'Nobody at the ramp yet,' Mara says over the speaker. 'The hand pump here still works.'" CR>)>)>>

<ROUTINE MD-HAND-PUMP-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-RAMP <TELL "The pump's piston is fully extended. The ramp rests level with the ward floor." CR>)
              (T <TELL "The ramp hangs a wheel's width below the ward floor. A piston under it runs to the hand pump." CR>)>)
       (<VERB? TURN USE MOVE PULL PUSH RAISE PUMP>
        <COND (,MD-RAMP <TELL "The ramp is up and holding." CR>)
              (T <SETG MD-RAMP T>
                 <SCORE-UPD 3>
                 <TELL "You work the pump until the ramp sits level with the floor. Mara calls that she can get a trolley over it now." CR>)>)>>

<ROUTINE MD-WARD-TROLLEY-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-TROLLEY <TELL "The catch grips the outer wheel. Water runs around the tyre, but the trolley holds steady." CR>)
              (T <TELL "The trolley slides sideways on the wet tiles. A metal catch stands up over the outer wheel." CR>)>)
       (<VERB? PUSH MOVE TURN USE TIE LOCK>
        <COND (,MD-TROLLEY <TELL "The catch is already down and the wheel is braked." CR>)
              (T <SETG MD-TROLLEY T>
                 <SCORE-UPD 3>
                 <TELL "You press the catch down over the outer wheel. The trolley stops sliding, and Mara lets go of the handle." CR>)>)>>

<ROUTINE MD-INSULATED-LINK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Two brass contacts protrude from a thick rubber sleeve. BOOSTER GALLERY is stamped into the sleeve." CR>)
       (<VERB? MD-FIT USE> <MD-FIT-PART>)
       (<VERB? TAKE>
        <COND (,MD-LINK <TELL "The mount clamps the link in place. The booster is drawing current through it." CR>)
              (<EQUAL? <ITAKE> T>
               <TELL "You take the insulated link by its rubber sleeve. A tag on one contact reads 'Heights booster mount.'" CR>)>
        <RTRUE>)>>

<ROUTINE MD-LOAD-BOARD-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,MD-LOAD> <SCORE-UPD 3>)>
        <SETG MD-LOAD T>
        <TELL "A chalk sketch shows a bench across the gap between the high stalls and the dry aisle. Beside it Tomas has marked the names of people still to be counted." CR>)>>

<ROUTINE MD-RESCUE-BENCH-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-BENCH <TELL "One end of the bench is wedged against the raised stall ledge. Its feet stand on the dry tiles." CR>)
              (T <TELL "The bench has broad feet and a long seat. It looks wide enough to span the gap from the raised stalls to the dry aisle." CR>)>)
       (<VERB? MOVE PUSH PULL TURN USE>
        <COND (,MD-BENCH <TELL "The bench is already braced under the stalls." CR>)
              (T <SETG MD-BENCH T>
                 <SCORE-UPD 2>
                 <TELL "You shove the bench until its far end wedges against the stall ledge. The first stallholder tests it with one foot." CR>)>)>>

<ROUTINE MD-BUFFER-CELL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The cell's charge needle rests in the green. Two wide terminals flank a label that reads ACCUMULATOR HALL." CR>)
       (<VERB? MD-FIT USE> <MD-FIT-PART>)
       (<VERB? TAKE>
        <COND (,MD-BUFFER <TELL "The buffer socket grips both terminals. Current is flowing through them." CR>)
              (<EQUAL? <ITAKE> T>
               <TELL "You lift the charged buffer cell by its handle. A label beside the terminals reads 'Accumulator Hall, Heights.'" CR>)>
        <RTRUE>)>>

<ROUTINE MD-ROOF-BEACON-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-MARKET-REPORT <TELL "The lamp flashes toward the Heights. An answering light blinks across the roofs." CR>)
              (T <TELL "The unlit lamp faces the Heights. MARKET ALL CLEAR is stamped above its stiff handle." CR>)>)
       (<VERB? MOVE PULL PUSH TURN USE MD-REPORT>
        <COND (,MD-MARKET-REPORT <TELL "The beacon signals the market as clear." CR>)
              (<NOT ,MD-MARKET> <TELL "Tomas calls from the hall below. 'People still down here!' The beacon stays dark." CR>)
              (T <SETG MD-MARKET-REPORT T>
                 <SCORE-UPD 1>
                 <TELL "The beacon flashes across the roofs. An answering lamp blinks in the Heights. Tomas says 'all' quietly, as if he has just reached that number. He asks you to bring the buffer cell to Accumulator Hall." CR>
                 <MD-CHECK-ROOFS>)>)>>

<ROUTINE MD-CIRCUIT-LEDGER-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,MD-LEDGER> <SCORE-UPD 1>)>
        <SETG MD-LEDGER T>
        <TELL "Two circuits feed the lookout horn. The clinic link fits the booster mount. The market cell fits the socket in Accumulator Hall." CR>
        <COND (<AND <NOT ,MD-LINK> <NOT <HELD? ,MD-INSULATED-LINK>>>
               <TELL "Link last seen at " D <LOC ,MD-INSULATED-LINK> "." CR>)>
        <COND (<AND <NOT ,MD-BUFFER> <NOT <HELD? ,MD-BUFFER-CELL>>>
               <TELL "Cell last seen at " D <LOC ,MD-BUFFER-CELL> "." CR>)>
        <RTRUE>)>>

<ROUTINE MD-BOOSTER-MOUNT-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,MD-BOOSTER-MOUNT>>
        <COND (<EQUAL? ,PRSO ,MD-BUFFER-CELL> <TELL "The buffer cell belongs in Accumulator Hall to the north. This mount takes " THE ,MD-INSULATED-LINK ,PERIOD>)
              (<NOT <EQUAL? ,PRSO ,MD-INSULATED-LINK>> <TELL "The mount only takes the clinic's insulated link." CR>)
              (,MD-LINK <TELL "The clinic link is already seated." CR>)
              (<NOT ,MD-LEDGER> <TELL "Check the circuit ledger at the Heights steps before fitting the link." CR>)
              (T <SETG MD-LINK T>
                 <SCORE-UPD 3>
                 <MOVE ,MD-INSULATED-LINK ,MD-BOOSTER-MOUNT>
                 <TELL "The clinic link seats in its mount. Warm light spreads toward the clinic roof." CR>)>)
       (<AND <VERB? USE> <EQUAL? ,PRSO ,MD-BOOSTER-MOUNT> <HELD? ,MD-INSULATED-LINK>>
        <PERFORM ,V?PUT ,MD-INSULATED-LINK ,MD-BOOSTER-MOUNT> <RTRUE>)
       (<AND <VERB? EXAMINE USE> <EQUAL? ,PRSO ,MD-BOOSTER-MOUNT>>
        <COND (,MD-LINK <TELL "The clinic link is seated. A steady light frames the mount." CR>)
              (T <TELL "Someone has cleaned a bright circle around the empty socket. It takes the clinic's insulated link." CR>)>)>>

<ROUTINE MD-BUFFER-SOCKET-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,MD-BUFFER-SOCKET>>
        <COND (<EQUAL? ,PRSO ,MD-INSULATED-LINK> <TELL "The insulated link belongs in the booster gallery to the south. This socket takes " THE ,MD-BUFFER-CELL ,PERIOD>)
              (<NOT <EQUAL? ,PRSO ,MD-BUFFER-CELL>> <TELL "The socket only takes the market's buffer cell." CR>)
              (,MD-BUFFER <TELL "The market cell is already seated." CR>)
              (<NOT ,MD-LEDGER> <TELL "Check the circuit ledger at the Heights steps before fitting the cell." CR>)
              (T <SETG MD-BUFFER T>
                 <SCORE-UPD 3>
                 <MOVE ,MD-BUFFER-CELL ,MD-BUFFER-SOCKET>
                 <TELL "The buffer cell drops into the socket and takes the load. The hall holds its light through the next gust." CR>
                 <COND (,MD-LINK <TELL "A voice crackles from the lookout to the north." CR>)>
                 <RTRUE>)>)
       (<AND <VERB? USE> <EQUAL? ,PRSO ,MD-BUFFER-SOCKET> <HELD? ,MD-BUFFER-CELL>>
        <PERFORM ,V?PUT ,MD-BUFFER-CELL ,MD-BUFFER-SOCKET> <RTRUE>)
       (<AND <VERB? EXAMINE USE> <EQUAL? ,PRSO ,MD-BUFFER-SOCKET>>
        <COND (,MD-BUFFER <TELL "The market's buffer cell keeps it steady through the gusts." CR>)
              (T <TELL "The socket flickers with each gust. It takes the charged buffer cell from the market." CR>)>)>>

<ROUTINE MD-CROSSOVER-HORN-F ()
 <COND (<VERB? LISTEN EXAMINE USE>
        <COND (,MD-HORN <TELL "The two short tones repeat. Both crews are clear." CR>)
              (<NOT <AND ,MD-LINK ,MD-BUFFER>>
               <TELL "You hear wind and a thin whistle. The horn carries the crews' answers once the booster and accumulator are ready." CR>)
              (T <SETG MD-HORN T>
                 <SCORE-UPD 3>
                 <COND (<EQUAL? ,MD-CREW 1>
                        <TELL "Mara comes through first. She has Inez's radio. 'Clinic is clear. Stand by for Tomas.' A second voice answers from the market. Both roofs are ready." CR>)
                       (T <TELL "Tomas comes through first on Inez's radio. 'Market is clear. Give Mara a moment.' Then the clinic answers. Both roofs are ready." CR>)>
                 <TELL "Two short tones sound. In Transfer House to the north, the drum clicks free." CR>)>)>>

<ROUTINE MD-TRANSFER-DRUM-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-TRANSFER <TELL "The feeder needle holds steady. The drum is locked in place." CR>)
              (,MD-HORN <TELL "The catch has lifted. A worn handle fits your palm." CR>)
              (T <TELL "The drum is locked. Two crews must answer over the lookout horn before the feeder can take the load." CR>)>)
       (<VERB? TURN MOVE PULL PUSH USE>
        <COND (,MD-TRANSFER <TELL "The main feeder is holding steady." CR>)
              (<NOT ,MD-HORN> <TELL "The drum won't budge. The lookout horn to the south carries the crews' ready signal." CR>)
              (T <SETG MD-TRANSFER T>
                 <SCORE-UPD 3>
                 <TELL "The drum engages on the second tone. The feeder holds under load. A green light comes on above the inspection latch to the east." CR>)>)>>

<ROUTINE MD-INSPECTION-LATCH-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-LATCH <TELL "The latch is up. Nothing blocks the path east." CR>)
              (,MD-TRANSFER <TELL "The pin is free. The latch lifts a little under your fingers." CR>)
              (T <TELL "A steel pin holds the latch down. A red light reads FEEDER UNTESTED." CR>)>)
       (<VERB? OPEN MOVE PUSH PULL USE RAISE TURN>
        <COND (,MD-LATCH <TELL "The feeder path is already clear." CR>)
              (<NOT ,MD-TRANSFER> <TELL "The pin holds fast. The feeder test drum is in Transfer House, to the west." CR>)
              (T <SETG MD-LATCH T>
                 <SCORE-UPD 3>
                 <TELL "The latch rises. The feeder path is completely clear to the landing." CR>)>)>>

<ROUTINE MD-FEEDER-HANDSET-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,MD-CLEAR <TELL "The exchange has cleared the stairs down to the relay." CR>)
              (T <TELL "A voice crackles through the handset. 'Exchange here. Still waiting for your feeder report before we unlock the stairs.'" CR>)>)
       (<VERB? USE TALK PUSH TAKE TELL MD-REPORT>
        <COND (,MD-CLEAR <TELL "The transfer station is ready for you. The stair down to the console is open." CR>)
              (T <SETG MD-CLEAR T>
                 <SCORE-UPD 3>
                 <TELL "'Both districts safe, feeder stable,' you report to the exchange. The stairs down to the relay open. Far below, the bypass lever lights up." CR>)>)>>

<ROUTINE MD-INSPECTION-BENCH-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-INSPECTION-BENCH> <VERB? PUT PUT-ON>>
        <COND (<AND <EQUAL? ,PRSO ,MD-CHALK-TUBE> <HELD? ,PRSO>>
               <MOVE ,PRSO ,PRSI>
               <TELL "You lay the chalk tube flat-side-down on the bench. The next inspector won't need to lean over the beam to find it." CR>)
              (<EQUAL? ,PRSO ,MD-CHALK-TUBE>
               <TELL "Pick up the tube before trying to lay it here." CR>)
              (T <RFALSE>)>)
       (<AND <EQUAL? ,PRSO ,MD-INSPECTION-BENCH> <VERB? EXAMINE SEARCH>>
        <TELL "The bench is level enough for an open chalk tube. An older white line begins at the end and runs along the beam." CR>)>>

<ROUTINE MD-X-BOLLARD-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BOLLARD>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A bronze cap protects an old wooden post with a hollow side." CR>)
       (<VERB? PUSH> <TELL "The cap doesn't move; the ferry has been trying all night." CR>)
       (<VERB? LISTEN> <TELL "The loose chain taps in pairs. A single hard knock comes from further north." CR>)>>

<ROUTINE MD-X-CHAIN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CHAIN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The chain runs under the paving, not into the river." CR>)
       (<VERB? MOVE PULL> <TELL "You lift a handful of chain. The bollard's tapping stops until you put it back." CR>)
       (<VERB? RUB> <TELL "Black grease stays on your glove. Someone oiled this before the rain." CR>)>>

<ROUTINE MD-X-SLATE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SLATE>> <RFALSE>)
       (<VERB? EXAMINE READ>
        <SETG MD-X-RIVER-READY T>
        <SETG MD-GAUGE T>
        <TELL "The rising-water diagram shows the red bolt drawn up and the pump gate open. With the bay drained, the ferry platform rides high on its guides." CR>)
       (<VERB? RUB> <TELL "The rain has washed off everything except the deep lines in the stone." CR>)>>

<ROUTINE MD-TAKE-TOOL (DETAIL)
 <COND (<EQUAL? <ITAKE> T> <TELL .DETAIL CR>)>
 <RTRUE>>

<ROUTINE MD-RIVER-PENNANT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-RIVER-PENNANT>> <RFALSE>)
       (<VERB? TAKE> <MD-TAKE-TOOL "You lift the white pennant by its loop. Even in the mist it stands out against the stone.">)
       (<VERB? EXAMINE>
        <TELL "A white ferry pennant with a small blue repair and a single hanging loop. The white still shows through the river mist." CR>)
       (<VERB? RUB TOUCH>
        <TELL "The white cloth is still damp. The blue darn is old, in a tighter weave than the original." CR>)>>

<ROUTINE MD-X-FOOTBOLT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-FOOTBOLT>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,MD-X-RIVER-OPEN <TELL "The bolt rests in its upper notch. The pump gate is open and the platform is level with the landing." CR>)
              (T <TELL "The red bolt pins the pump gate under pressure. The tide marks on its casing match the slate in the reading room to the west." CR>)>)
       (<VERB? MOVE PULL USE RAISE>
        <COND (,MD-X-RIVER-OPEN
               <TELL "The red bolt is already in its upper notch. The ferry platform is level at the landing, up from the tide arcade." CR>)
              (<NOT ,MD-X-RIVER-READY>
               <TELL "The bolt shifts a fraction under the water pressure. The marks on its casing match the tide slate in the reading room to the west." CR>)
              (T <SETG MD-PLATFORM T>
                 <SETG MD-X-RIVER-OPEN T>
                 <SCORE-UPD 3>
                 <TELL "The red foot bolt catches in its upper notch. The pump bay drains and the ferry platform lifts level with the landing, up from the tide arcade." CR>)>)
       (<VERB? LISTEN>
        <COND (,MD-X-RIVER-OPEN <TELL "The water falls steadily through the open gate." CR>)
              (T <TELL "Water hammers against the closed gate." CR>)>)>>

<ROUTINE MD-X-BASKET-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BASKET>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "An old line holds the basket clear of the smaller waves." CR>)
       (<VERB? SEARCH> <TELL "Inside are loose feathers and a single wooden peg. Nothing useful unless you are a bird." CR>)
       (<VERB? MOVE PULL> <TELL "You haul it out of the spray; the line runs back as soon as you let go." CR>)>>

<ROUTINE MD-CHECK-ROOFS ()
 <COND (<AND ,MD-CLINIC-REPORT ,MD-MARKET-REPORT <NOT ,MD-ROOFS>>
        <SETG MD-ROOFS T>
        <SCORE-UPD 2>
        <TELL "Both roofs have reported. The steps up from Triage Junction are clear." CR>)>
 <RTRUE>>

<ROUTINE MD-EXTRA-ENDING ()
 <COND (,MD-X-RIVER-OPEN <TELL "Under the bridge, the ferry crew hangs blankets along the whole dry pump walk." CR>)>
 <COND (,MD-X-CLINIC-OPEN <TELL "At the roof passage, a parent calls a child by the only name loud enough to carry over the rain." CR>)>
 <COND (,MD-X-MARKET-OPEN <TELL "On the cold-store passage, someone carries bread high. From here it looks like a lantern." CR>)>
 <COND (,MD-X-CIVIC-OPEN <TELL "A row of small chalk suns leads the shelter volunteers to the junction." CR>)>
 <COND (,MD-X-HEIGHTS-OPEN <TELL "The signal warden answers from the closed line walk; she never had to cross the exposed bridge." CR>)>>

<ROUTINE MD-CHALK-TUBE-F ()
 <COND (<VERB? TAKE> <MD-TAKE-TOOL "The chalk tube rolls in your palm until it settles on a flat, worn side.">)
       (<VERB? EXAMINE>
        <TELL "A chalk tube with a flat side worn smooth from resting on a bench. Its cap keeps the chalk dry." CR>)>>

<ROUTINE MD-CAGE-PIN-F ()
 <COND (<VERB? TAKE> <MD-TAKE-TOOL "You pick up the pin. Two bright rings on the shank are as far apart as the keeper's lugs.">)
       (<VERB? EXAMINE>
        <TELL "A small brass retaining pin with a bright wear mark where it passes between two lugs." CR>)>>

<ROUTINE MD-PRACTICE-BELL-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-PRACTICE-BELL> <VERB? PUT PUT-ON USE>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-FELT-PAD>>
               <TELL "That presses against the clapper. The narrow groove around the rim stays empty." CR>)
              (<IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>
               <TELL "The felt crescent already circles the rim." CR>)
              (<NOT <HELD? ,PRSO>>
               <TELL "The felt is out of your hand and the bell's groove is still empty." CR>)
              (T <MOVE ,MD-FELT-PAD ,MD-PRACTICE-BELL>
                 <TELL "The felt crescent flexes around the rim, leaving the clapper free to move." CR>)>)
       (<NOT <EQUAL? ,PRSO ,MD-PRACTICE-BELL>> <RFALSE>)
       (<VERB? TAKE>
        <MD-NOTICE-PRACTICE-BELL>
        <COND (<IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>
               <MD-TAKE-TOOL "You lift the bell by its handle. The felt muffles the clapper's first tap.">)
              (T <MD-TAKE-TOOL "You lift the bell by its handle. Your thumb finds a crescent groove in the rim.">)>)
       (<VERB? EXAMINE>
        <COND (<IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>
               <TELL "A small practice bell. A felt crescent sits snug around the rim, clear of the clapper." CR>)
              (T <TELL "A small practice bell with a smooth handle. A crescent groove follows the bare metal rim." CR>)>
        <MD-NOTICE-PRACTICE-BELL>)
       (<VERB? LISTEN>
        <TELL "The clapper is still." CR>)
       (<VERB? RING KNOCK>
        <MD-NOTICE-PRACTICE-BELL>
        <COND (<NOT <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
               <TELL "The bare rim gives a thin, sharp note. It covers even the sound of your shoes." CR>)
              (<NOT <EQUAL? ,HERE ,MD-COMMON-LANDING>>
               <TELL "The felt softens the note. It dies before it reaches the landing." CR>)
              (T <SETG MD-PRACTICE-HEARD T>
                 <TELL "You give the bell one low note. Behind it comes the scuff of Mina's shoes. 'I can hear my feet,' she says." CR>)>)>>

<ROUTINE MD-FELT-PAD-F ()
 <COND (<VERB? TAKE> <MD-TAKE-TOOL "You pinch the felt between two fingers. It springs back into a crescent.">)
       (<VERB? EXAMINE>
        <TELL "A crescent of thick felt, bevelled along its outer edge. It bends under your thumb and springs back." CR>)>>

<ROUTINE MD-SORTING-HOOKS-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Every hook has two slips: a number for the coat and a name for the person. One empty hook still has a blue thread around its neck." CR>)
       (<VERB? PULL MOVE>
        <TELL "The empty hook rocks, and Jude catches it without looking. He has been doing that all night." CR>)>>

<ROUTINE MD-WET-CLOTHESLINE-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "The cuffs drain onto a single wet plank.">
        <COND (<IN? ,MD-COAT-CLAIM ,HERE> <TELL " Something flat and blue is stuck to the boards below: a coat claim.">)
              (T <TELL " The damp outline of a rectangular slip is still visible.">)>
        <CRLF>)
       (<VERB? PULL MOVE>
        <COND (<IN? ,MD-COAT-CLAIM ,HERE>
               <TELL "The line shudders. Its shadow briefly lifts from the coat claim." CR>)
              (T <TELL "The line shudders and flicks a single drop into your sleeve." CR>)>)>>

<ROUTINE MD-COAT-CLAIM-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-COAT-CLAIM>> <RFALSE>)
       (<AND <VERB? TAKE> <IN? ,MD-COAT-CLAIM ,MD-SORTING-LOFT> <NOT ,MD-CLAIM-DRY>>
        <COND (<EQUAL? <ITAKE> T>
               <TELL "You peel a wet blue ticket from the boards. The ink shows through in patches." CR>)>
        <RTRUE>)
       (<VERB? READ EXAMINE>
        <COND (,MD-CLAIM-DRY
               <TELL "The coat claim reads: coat number 14. ONE RED BUTTON." CR>)
              (<NOT <HELD? ,MD-COAT-CLAIM>>
               <TELL "Water blurs the ink where the blue claim lies flat." CR>)
              (T <SETG MD-CLAIM-DRY T>
                 <SCORE-UPD 1>
                 <TELL "You blot the claim on your dry cuff. The letters come clear: coat number 14. ONE RED BUTTON." CR>)>)>>

<ROUTINE MD-RETURN-CLIPS-F ()
 <COND (<EQUAL? ,PRSI ,MD-RETURN-CLIPS>
        <COND (<VERB? PUT PUT-ON USE>
               <COND (<NOT <EQUAL? ,PRSO ,MD-COAT-CLAIM>>
                      <TELL "Only paper claims are kept here; anything else would fall through." CR>)
                     (<NOT ,MD-CLAIM-DRY>
                      <TELL "The clip would tear the wet paper. A bead of water trembles right over the ink." CR>)
                     (<IN? ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
                      <TELL "The blue claim already faces the queue." CR>)
                     (<NOT <HELD? ,MD-COAT-CLAIM>>
                      <TELL "Pick up the claim before hanging it on the clips." CR>)
                     (T <MOVE ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
                        <TELL "You clip the old claim beside the gap in the wall, with ONE RED BUTTON facing the queue." CR>)>)>)
       (<NOT <EQUAL? ,PRSO ,MD-RETURN-CLIPS>> <RFALSE>)
       (<VERB? EXAMINE SEARCH LOOK-ON>
        <COND (<IN? ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
               <TELL "Only the dry blue claim is here. Its red button note faces the queue." CR>)
              (T <TELL "Every clip holds a dry claim that someone can read from both sides of the hatch. The last clip is empty." CR>)>)>>

<ROUTINE MD-LOW-CALL-F () <MD-HOIST-CALL <>>>
<ROUTINE MD-HIGH-CALL-F () <MD-HOIST-CALL T>>

<ROUTINE MD-HOIST-CALL (HIGH)
 <COND (<VERB? EXAMINE>
        <TELL "The chain is linked to the latch, not the motor. A pull requests this platform when the cradle is stopped." CR>)
       (<VERB? PULL MOVE USE>
        <COND (<NOT <0? ,MD-CAGE-PHASE>>
               <TELL "The chain jerks back against your hand. A request is already running; wait for the cradle to stop." CR>)
              (<OR <AND .HIGH ,MD-CAGE-HIGH> <AND <NOT .HIGH> ,MD-CAGE-LOW>>
               <TELL "The cradle is already level with this sill." CR>)
              (T <MD-HOIST-START .HIGH>
                 <TELL "You pull. Far below on the guide track, a latch rises from its hook." CR>)>)>>

<ROUTINE MD-CAGE-CONTROL-F ()
 <COND (<VERB? EXAMINE>
        <COND (<0? ,MD-CAGE-PHASE>
               <TELL "A spring lifts the travel handle clear of its notch. A stamped arrow shows which way it travels in its slot." CR>)
              (T <TELL "The travel handle sits flush in its slot while the cradle moves." CR>)>)
       (<VERB? PUSH>
        <TELL "The slot ends under the handle. Only the other side of it is worn smooth." CR>)
       (<VERB? PULL MOVE USE>
        <COND (<0? ,MD-CAGE-PHASE>
               <TELL "Salma lifts her boot from the board. 'Go. Fingers in, please.'" CR>
               <MD-HOIST-START ,MD-CAGE-LOW>)
              (T <TELL "The handle is held until the hoist docks." CR>)>)>>

<ROUTINE MD-CAGE-KEEPER-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-CAGE-KEEPER> <VERB? PUT PUT-ON USE>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-CAGE-PIN>>
               <TELL "The two holes need a pin, not something balanced on top." CR>)
              (<IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>
               <TELL "The pin is already through both holes." CR>)
              (<NOT <0? ,MD-CAGE-PHASE>>
               <TELL "Brass knocks brass. Wait for the toggle to stop before fitting the pin." CR>)
              (<NOT <HELD? ,PRSO>>
               <TELL "You need to hold the pin first." CR>)
              (T <MOVE ,PRSO ,PRSI>
                 <TELL "The pin goes through both holes. The keeper closes over the end of the tool cup." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-CAGE-KEEPER> <VERB? EXAMINE SEARCH>>
        <COND (<IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>
               <TELL "You can see steel through both brass holes. The keeper holds the tool cup's contents." CR>)
              (T <TELL "SECURE BEFORE MOVING is stamped into the brass keeper. Two empty holes align over the cup. Without a pin, nothing stops the keeper opening in the curve." CR>)>)>>

<ROUTINE MD-TOOL-CUP-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-TOOL-CUP> <VERB? EXAMINE SEARCH>>
        <COND (<IN? ,MD-CHALK-TUBE ,MD-TOOL-CUP>
               <TELL "The chalk tube lies flat-side-out in the cup. A hinged keeper crosses the open end." CR>)
              (T <TELL "A chalk line marks the edge where the tube used to lie." CR>)>)>>

<ROUTINE MD-HOIST-NET-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,MD-CHALK-TUBE ,MD-HOIST-NET>
               <TELL CA ,MD-CHALK-TUBE " is caught in " THE ,MD-HOIST-NET "." CR>
               <THIS-IS-IT ,MD-CHALK-TUBE>)
              (T <TELL CTHE ,MD-HOIST-NET " hangs loose." CR>)>
        <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-HOIST-NET> <VERB? EXAMINE SEARCH LOOK-INSIDE>>
        <COND (<IN? ,MD-CHALK-TUBE ,MD-HOIST-NET>
               <TELL "In the lower corner of the safety net the chalk tube is tangled in its cap. You can reach it from the cradle." CR>)
              (T <TELL "The wind lifts the net. In its lowest corner a knot forms a small cup. Nothing is in it now." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-HOIST-NET> <VERB? TAKE MOVE>>
        <TELL "If you untie the net, the next thing it catches will drop straight into the river." CR>)>>

<ROUTINE MD-HOIST-BELL-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <TELL "A slot in the wall carries the bell's tone down the run. It is narrow enough for someone in the cage to hear without startling the people below." CR>)
       (<VERB? RING KNOCK>
        <COND (,MD-CAGE-HIGH <TELL "Salma raises an open hand from the docked cage. No signal, just an answer." CR>)
              (T <TELL "The tone goes through the slot down. No hand appears above the sill." CR>)>)>>

<ROUTINE MD-HOIST-SIGHT-F ()
 <COND (<VERB? EXAMINE READ LOOK-INSIDE>
        <COND (,MD-CAGE-HIGH <TELL "The two painted lines meet: sill and cage are level." CR>)
              (,MD-CAGE-LOW <TELL "The upper line is empty. Looking past it down, you can see the cage at the lower sill." CR>)
              (T <TELL "The cage mark moves past the fixed one. They have not met." CR>)>)>>

<ROUTINE MD-SHEAVE-MARK-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,MD-CAGE-LOW <TELL "The rotating seam meets the brass mark. The hoist rests at the lower platform level." CR>)
              (,MD-CAGE-HIGH <TELL "The seam is in the other half of the guard. From here you can tell the cradle has stopped at the top." CR>)
              (T <TELL "A thread of grease creeps toward the brass mark as the cradle moves." CR>)>)>>

<ROUTINE MD-STAIR-RAIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The rail has bright arc-marks on the inside, one for every place a painter could stop without looking down." CR>)
       (<VERB? TOUCH RUB>
        <TELL "The outside is cold. The inside keeps just enough warmth from the pipe below to hold your hand on it." CR>)
       (<VERB? LISTEN>
        <COND (<0? ,MD-CAGE-PHASE>
               <TELL "Even the rail has stopped humming; the cradle is docked." CR>)
              (T <TELL "The rail hums back as the counterweight passes your feet's height." CR>)>)>>

<ROUTINE MD-BELL-MOULD-F ()
 <COND (<VERB? EXAMINE TOUCH>
        <TELL "A small circle is cut into the mould. Edda has lined the vise jaws with pale felt where bare metal would meet metal." CR>)
       (<VERB? OPEN PULL>
        <TELL "The screw makes a quarter turn and stops on its pin. It closes as quietly as before." CR>)>>

<ROUTINE MD-FELT-CUTTER-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "Someone has cut a crescent against the grain. It fits under a rounded edge and leaves the centre free to move." CR>)
       (<VERB? TOUCH RUB>
        <TELL "The cut is as thin as an eyelid. Pieces that small are easier to pick up than to sweep." CR>)>>

<ROUTINE MD-ENAMEL-SINK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The crack runs across the fish's mouth. All the other enamels are smooth; someone borrowed it to test how sounds spread toward the curtain." CR>)
       (<VERB? LISTEN KNOCK TOUCH>
        <TELL "You hear a hollow tick, and then the old drain repeats it from a distance, so neatly that you turn to see who answered." CR>)>>

<ROUTINE MD-REHEARSAL-CURTAIN-F ()
 <COND (<VERB? EXAMINE LOOK-BEHIND>
        <TELL "Nothing is hidden behind the curtain except a section where your footsteps don't echo. It brushes one shoulder; the other half of the way is wide open." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Under the outer layer you can feel the seams of old sleeves, thick enough to stop two notes from becoming four." CR>)
       (<VERB? LISTEN>
        <COND (,MD-PRACTICE-HEARD
               <TELL "You hear Mina repositioning her feet on the platform. The bell has stopped and nobody needs to raise their voice." CR>)
              (T <TELL "On this side of the curtain you can just make out the creak of the drain. The sound doesn't follow you." CR>)>)>>

<ROUTINE MD-REHEARSAL-HOOK-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-REHEARSAL-HOOK> <VERB? PUT PUT-ON USE>>
        <COND (<EQUAL? ,PRSO ,MD-PRACTICE-BELL> <MD-HANG-PRACTICE-BELL>)
              (T <TELL "This hook takes a bell by its handle. Everything else would land where feet go." CR>)>)
       (<VERB? EXAMINE SEARCH>
        <COND (<IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
               <TELL "The practice bell hangs just within Mina's reach. The hook leaves room for her knuckles." CR>)
              (T <TELL "The empty hook is low enough for Mina's hand without stretching. There is room to hang a bell by its handle." CR>)>)>>

<ROUTINE MD-HANG-PRACTICE-BELL ()
 <COND (<IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
        <TELL "The bell already hangs where Mina can reach it." CR>)
       (<NOT <HELD? ,MD-PRACTICE-BELL>>
        <TELL "Mina holds up both hands for the bell." CR>)
       (<NOT <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
        <TELL "Mina flinches when the bare rim clicks against the hook. She lets you keep the bell." CR>)
       (<NOT ,MD-PRACTICE-HEARD>
        <TELL "Mina cups a hand under the bell without taking it. 'My feet sound different here. I want to hear them after the bell.'" CR>)
       (T <MOVE ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
          <TELL "Mina takes it in both hands and hangs it where she can reach it. She taps the hook, just to check she will find it without a light." CR>)>
 <RTRUE>>

<ROUTINE MD-RAIL-CORD-F ()
 <COND (<VERB? EXAMINE TOUCH RUB>
        <TELL "The knot holds a loop free, just large enough for two wet fingers. It marks the side of the rail where there is still stone underfoot." CR>)
       (<VERB? PULL MOVE>
        <TELL "The loop draws tight against the rail. Whoever tied it meant someone heavier than you to trust it." CR>)>>

<ROUTINE MD-POLE-RACK-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Long poles would catch the ceiling. A shorter hook can be drawn out along the slope. Someone has chalked the word CLOTH beside its slot." CR>)
       (<VERB? TOUCH RUB>
        <TELL "The inside of the slot is polished smooth by people in a hurry." CR>)>>

<ROUTINE MD-SIGNAL-ARM-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-SIGNAL-ARM> <VERB? PUT PUT-ON USE>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-RIVER-PENNANT>>
               <TELL "The slot is too shallow to hold " THE ,PRSO ". It is just deep enough to catch a loop." CR>)
              (<IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>
               <TELL "The pennant is already flying over the pier stone." CR>)
              (<NOT <HELD? ,PRSO>>
               <TELL "The pennant is out of your hand and the slot is still empty." CR>)
              (T <MOVE ,PRSO ,PRSI>
                 <TELL "The wet loop lies close along the boom. The wind pulls the white cloth over the pier stone, so someone beyond the gate can see it." CR>
                 <MD-ARM-LOW-WALK> <RTRUE>)>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>
               <TELL "The white cloth is the only bright thing beyond the pier stone. Its blue repair is too small for anyone beyond the arch to see." CR>)
              (T <TELL "The empty arm reaches above the pier stone. A slot at the tip has been polished smooth where a loop once rubbed." CR>)>)
       (<VERB? PUSH PULL TURN>
        <TELL "The arm is fixed to the stone. Its tip is the only part clear of the arch's shadow." CR>)>>

<ROUTINE MD-TURN-GATE-F ()
 <COND (<VERB? EXAMINE OPEN PULL PUSH CROSS THROUGH>
        <COND (,MD-LOW-WALK-OPEN
               <TELL "Nabil has tied the open gate to the wall. The low step beyond it serves the people coming ashore. The tide arcade has its own passage south." CR>)
              (<VERB? EXAMINE>
               <TELL "A latch on Nabil's side pins the gate shut above a flooded step. The arm is high enough for him to see over the pier stone." CR>)
              (T <TELL "The gate jerks against its latch. Beyond it, river water washes over the landing step." CR>)>)>>

<ROUTINE MD-MASONS-STONE-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "The mark is a thumbprint, down to its ridges. Below it a second row of worn places belongs to people smaller than the mason." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Your thumb finds the lower edge of the print, but the stone stays just a little colder than a hand." CR>)>>

<ROUTINE MD-WARM-FOIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The foil has kept the shape of a small shoulder. The lowest rung has just enough weight on it to hold the square in place." CR>)
       (<VERB? RUB TOUCH>
        <TELL "It crinkles once, then lies still. On this side you do not need it to keep the rain off." CR>)
       (<VERB? TAKE PULL MOVE>
        <TELL "The rung holds one corner. Someone coming down will see the light catch it before they can see where to put a foot." CR>)>>

<ROUTINE MD-HANDOVER-SLATE-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Under the passenger tally: COT PARKED OVER HATCH TO KEEP HANDWHEEL DRY. RIVER CREW WAITING AT SERVICE DOOR." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Chalk dust sticks thicker where someone wrote a name in large letters." CR>)>>

<ROUTINE MD-SUPPLY-WELL-CONT ()
 ;"Zork invokes this on a direct object inside the hatch."
 <COND (<AND <IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
             <NOT <EQUAL? ,PRSO ,MD-RESCUE-COT>>>
        <COND (<VERB? EXAMINE>
               <TELL "Between the cot's rails you can see three spokes. No room for a hand." CR>)
              (T <TELL "Your wrist catches between the cot rail and the lip of the hatch." CR>)>
        <RTRUE>)>>

<ROUTINE MD-SUPPLY-WELL-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-SUPPLY-WELL> <VERB? PUT PUT-ON>>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <TELL "The cot covers the hatch opening. There is no room between the rails." CR>)
              (<AND <EQUAL? ,PRSO ,MD-ESCAPE-WHEEL> <HELD? ,PRSO>>
               <MOVE ,PRSO ,PRSI>
               <TELL "The handwheel sits in its three old marks. It will be there when someone else needs it." CR>)
              (T <TELL "This is a narrow tool recess, not a place for loose equipment." CR>)>)
       (<VERB? OPEN CLOSE>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <TELL "There is no lid to lift or lower. The cot is the only thing covering the recess." CR>)
              (T <TELL "The recess is open to the drip from the arch. It has no lid." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                      <TELL "The cot lies across the hatch. The rear edge shows a red iron spoke, but you cannot reach it from above." CR>)
                     (T <TELL "The cot covers the hatch. At the rear edge you can see the empty shelf where the handwheel had been." CR>)>)
              (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
               <TELL "The open hatch is shallower than it looks. A red handwheel lies inside." CR>)
              (T <TELL "The recess is empty. Its three dents mark where the wheel used to rest." CR>)>)>>

<ROUTINE MD-RESCUE-COT-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-BEG>
        <COND (<VERB? WALK>
               <TELL "Get off the cot before moving to the next room." CR> <RTRUE>)>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSI ,MD-RESCUE-COT> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,ADVENTURER>
               <TELL "You can stand directly on the cot." CR>)
              (T <RFALSE>)>)
       (<VERB? OPEN CLOSE>
        <TELL "This cot rolls as it is. A foot brake holds the next castor to the track." CR>)
       (<VERB? EXAMINE>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <TELL "The folded canvas edge reaches over the sharp lip of the hatch. ">)
              (T <TELL "The cot is free of the hatch. The wheels line up on the dry track leading back to it. ">)>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT>
               <TELL "The foot brake is up, clear of the castor." CR>)
              (T <TELL "A foot brake presses hard against one of the iron castors." CR>)>)
       (<VERB? LOOK-UNDER LOOK-BEHIND>
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                      <TELL "From this side you can see a red spoke through the frame. The cot is flush with the hatch and your hand won't fit." CR>)
                     (T <TELL "Through the frame you can see an empty corner of the hatch. The cot covers the rest of it." CR>)>)
              (T <TELL "The space under the canvas is completely empty and unexpectedly warm." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RESCUE-COT> <VERB? MD-MOUNT BOARD CLIMB-ON>>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <TELL "You are already on the cot." CR>)
              (T <MOVE ,WINNER ,MD-RESCUE-COT>
                 <TELL "You put one foot on the rail and climb up. The canvas slowly stops shaking." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RESCUE-COT> <VERB? EXIT DISEMBARK>>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <MOVE ,WINNER ,HERE> <TELL "You step onto the dry boards." CR>)
              (T <TELL "Both feet are already on the boards." CR>)>)
       (<VERB? CROSS>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <TELL "You make two careful steps and the canvas barely gives. You are still on the cot." CR>)
              (T <TELL "You step over the low side of the cot and back onto the boards without disturbing it." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RESCUE-COT> <VERB? PUSH PULL MOVE>>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <TELL "You cannot move the cot while standing on it. Step off first." CR>)
              (<NOT <FSET? ,MD-COT-BRAKE ,OPENBIT>>
               <TELL "The next wheel tries to turn and the foot brake stops it." CR>)
              (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
               <MOVE ,MD-RESCUE-COT ,HERE>
               <TELL "The castors follow their grooves and the old hatch is free.">
               <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                      <FSET ,MD-ESCAPE-WHEEL ,TAKEBIT>
                      <FCLEAR ,MD-ESCAPE-WHEEL ,NDESCBIT>
                      <TELL " A red handwheel lies in the recess.">)>
               <CRLF> <RTRUE>)
              (T <MOVE ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
                 <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
                        <FCLEAR ,MD-ESCAPE-WHEEL ,TAKEBIT>
                        <FSET ,MD-ESCAPE-WHEEL ,NDESCBIT>)>
                 <TELL "The cot slides back to its place over the hatch, where the canvas keeps the water out." CR>)>)
       (<VERB? TAKE>
        <TELL "The cot is too bulky to carry. Its wheels run in grooves in the boards." CR>)>>

<ROUTINE MD-COT-BRAKE-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT> <TELL "The pedal is up. The wheel is free." CR>)
              (T <TELL "The pedal is down. Its pad grips the iron castor." CR>)>)
       (<VERB? PUSH>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT>
               <FCLEAR ,MD-COT-BRAKE ,OPENBIT>
               <TELL "The pedal clicks onto the wheel." CR>)
              (T <TELL "The pedal is already down; the wheel cannot turn." CR>)>)
       (<VERB? PULL MOVE RAISE USE>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT>
               <TELL "The pedal is already up. The cot can roll." CR>)
              (T <FSET ,MD-COT-BRAKE ,OPENBIT>
                 <TELL "The pedal comes up with a hard click. The cot is ready to roll." CR>)>)>>

<ROUTINE MD-ESCAPE-WHEEL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-ESCAPE-WHEEL>> <RFALSE>)
       (<AND <VERB? TAKE> <IN? ,MD-ESCAPE-WHEEL ,MD-SUPPLY-WELL>
             <IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>>
        <TELL "The cot rail stops your wrist short of the wheel." CR>)
       (<VERB? TAKE>
        <MD-TAKE-TOOL "You lift the red handwheel. Its square socket has four polished faces.">)
       (<AND <VERB? TURN MOVE> <IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM>>
        <MD-TURN-ESCAPE-STEM>)
       (<VERB? TURN MOVE>
        <TELL "The wheel turns freely. Nothing grips its square socket." CR>)
       (<VERB? EXAMINE>
        <TELL "A red iron handwheel. Four flat sides inside its socket are worn smooth." CR>)>>

<ROUTINE MD-FOLDED-BLANKETS-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Some blankets have been folded into small squares, others long enough for sharing. The stack waits for the people coming down the stairs." CR>)
       (<VERB? RUB TOUCH>
        <TELL "The wool is rough when you rub it and soft when you stay still." CR>)>>

<ROUTINE MD-WHITE-FOOTPRINTS-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "The white soles begin where the steps go blind and the next wall leaves a hand free." CR>)
       (<VERB? CROSS>
        <TELL "You walk over the painted prints. Your feet are larger, but the turning place still works." CR>)>>

<ROUTINE MD-GREASE-CARD-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Someone has written in thick pencil: IF THE TOP RELAY STILL SHOWS RED, KEEP THE UNDERBRIDGE DOOR SHUT. THEY WILL WORK AT THE QUAY IN THE DARK." CR>)
       (<VERB? PULL TAKE>
        <TELL "It needs to be readable here in the storm. Whoever attached the pencil wants it to stay with the card." CR>)>>

<ROUTINE MD-BALCONY-TILE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The tile is rough at one edge. You can find this edge along the parapet without needing to look at the river." CR>)
       (<VERB? RUB TOUCH>
        <TELL "You find the rough edge exactly where your fingers expect the corner. After that the boards under your feet feel less narrow." CR>)>>

<ROUTINE MD-RUN-SLATE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "It is the only place where the moving reflections do not meet. You can keep your eyes on the slate until the feeling that the bridge is moving goes." CR>)
       (<VERB? RUB TOUCH>
        <TELL "It feels just as solid when the reflected river disappears entirely." CR>)>>

<ROUTINE MD-LOW-CANVAS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The low loop is not a scaled-down copy of the high loop. Someone has set it sideways so a smaller person can step around the canvas instead of under it." CR>)
       (<VERB? PULL MOVE RUB TOUCH>
        <TELL "The seam holds. You could find it again even if you dropped it." CR>)>>

<ROUTINE MD-WHITE-VALVE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The paint bridges the gap under the spindle. If the valve had turned, the mark would be broken." CR>)
       (<VERB? TURN MOVE PUSH PULL>
        <TELL "This closed valve protects the dry passage from the main flow. It is the bare square stem at the barred door that needs a separate handwheel." CR>)>>

<ROUTINE MD-DRY-PRINT-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "The next print should have been on the other side of the low door. Whoever wore these boots turned back as soon as they saw the bar." CR>)
       (<VERB? CROSS RUB TOUCH>
        <TELL "The dry part is only a thin outline. You can cover it with a wet bootprint without getting any closer to the quay." CR>)>>

<ROUTINE MD-ROUND-BENCH-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "The whole space under the bench is open. It is the first place under the bridge where you can sit and see both ends of the passage." CR>)
       (<VERB? RUB TOUCH>
        <TELL "The dry side of the bench is just warm enough to tempt you to stay." CR>)>>

<ROUTINE MD-DOOR-STEM-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-DOOR-STEM> <VERB? PUT PUT-ON USE>>
        <COND (<IN? ,PRSO ,MD-DOOR-STEM>
               <TELL "The handwheel is already seated on the stem." CR>)
              (<AND <EQUAL? ,PRSO ,MD-ESCAPE-WHEEL> <HELD? ,PRSO>>
               <MOVE ,PRSO ,PRSI>
               <TELL "The red handwheel fits all four sides of the square stem." CR>)
              (T <TELL "Nothing grips the four flat faces of the square stem." CR>)>)
       (<VERB? EXAMINE READ>
        <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM>
               <TELL "The handwheel covers the stem's four flat sides. Its spokes sit clear of the door." CR>)
              (T <TELL "Someone has scrubbed a clean circle around four flat sides. The square stem is bare." CR>)>)
       (<VERB? TURN MOVE USE>
        <MD-TURN-ESCAPE-STEM>)>>

<ROUTINE MD-TURN-ESCAPE-STEM ()
 <COND (,MD-UNDERBRIDGE-OPEN
        <TELL "The bar is already unlatched; it cannot fall back across the doorway." CR>)
       (<NOT <IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM>>
        <TELL "The bare stem won't turn by hand. The square faces need something to grip." CR>)
       (<NOT ,MD-RELAY>
        <TELL "The bar shifts and stops against its safety catch. The relay's clearance light is dark." CR>)
       (T
        <SETG MD-UNDERBRIDGE-OPEN T>
        <SCORE-UPD 2>
        <FSET ,MD-UNDERBRIDGE-DOOR ,OPENBIT>
        <MOVE ,MD-YELLOW-BOY ,MD-HANDWHEEL-ARCH>
        <TELL "The bar lifts and catches upright. From the service stair, the river crew calls, 'We can bring them through now!'" CR>)>
 <RTRUE>>

<ROUTINE MD-UNDERBRIDGE-DOOR-F ()
 <COND (<VERB? EXAMINE LOOK-AT THROUGH CROSS>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "The bar is pinned upright. The river crew has the doorway clear for the passengers coming up the service stair." CR>)
              (<EQUAL? ,HERE ,MD-HANDWHEEL-ARCH>
               <TELL "The horizontal bar rests in two wall brackets. A short linkage connects it to the square stem." CR>)
              (T <TELL "The bar is on the other side. From here you can only reach the smooth plank." CR>)>)
       (<VERB? OPEN PULL MOVE>
        <COND (,MD-UNDERBRIDGE-OPEN <TELL "It is open and safely pinned to the wall." CR>)
              (<EQUAL? ,HERE ,MD-HANDWHEEL-ARCH>
               <TELL "The door shifts a finger's width before the bar catches in its brackets." CR>)
              (T <TELL "The mechanism is under the bridge. You cannot reach it from the river stair." CR>)>)
       (<VERB? CLOSE>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "The bar stays pinned upright, where shoulders passing through can't knock it down." CR>)
              (T <TELL "The door is already held shut by the bar." CR>)>)
       (<VERB? KNOCK>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "A crew member at the stair answers with two knocks of her own." CR>)
              (T <TELL "The thick bar sends back its own deeper knock." CR>)>)>>

<ROUTINE MSG-TRAM-EXAMINE-RESCUED ()
 <TELL "The empty carriage creaks at its cable. Nobody is inside now." CR>>

<ROUTINE MSG-TRAM-EXAMINE ()
 <TELL "The front carriage hangs nose-down, its weight on " THE ,CABLE ". Faces press against the upper end. ">
 <COND (<MD-STRAP-TAUT?> <TELL "The strap holds the carriage from swinging.">)
       (T <TELL "Every swing draws " THE ,CABLE " a little tighter.">)>
 <CRLF>>

<ROUTINE MSG-TRAM-LISTEN-RESCUED ()
 <TELL "Only the cable, creaking." CR>>

<ROUTINE MSG-TRAM-LISTEN ()
 <TELL "Through the rain you hear a child crying and someone counting loudly to stay calm." CR>>

<ROUTINE MSG-TRAM-PUSH ()
 <COND (,RESCUED <TELL "The carriage shifts just enough to tighten the cable again. Leave it for the repair crew." CR>)
       (T <TELL "Push it and it falls. The passengers need it held, not pushed." CR>)>>

<ROUTINE MSG-TRAM-ATTACK ()
 <COND (,RESCUED <TELL "Nobody is aboard now, but there are still people under the bridge. Leave the carriage hanging." CR>)
       (T <TELL "There are people inside." CR>)>>

<ROUTINE MSG-TRAM-TRY-RESCUE ()
 <COND (<MD-STRAP-TAUT?> <TELL "The passengers are within reach now. Below them the crew holds the net wide." CR>)
       (T <TELL "The whole carriage would lurch under your weight. Another gust swings it clear of the net." CR>)>>

<ROUTINE MSG-TRAM-RESCUE-RESCUED ()
 <TELL "Everyone is already safe." CR>>

<ROUTINE MSG-RAILS-EXAMINE ()
 <COND (<MD-STRAP-TAUT?> <TELL "The railing holds firm under the pull of the strap." CR>)
       (T <TELL "The rails are bent outward at the gap. The railing beside you is still bolted to the bridge. It doesn't budge." CR>)>>

<ROUTINE MSG-RAILS-CLIMB-ON ()
 <TELL "You lean out over the gap. It is a long way down to the river." CR>>

<ROUTINE MSG-RAILS-TAKE ()
 <TELL "The rails are bolted to the bridge and bent past repair." CR>>

<ROUTINE MSG-RAILS-RUB ()
 <TELL "Cold, wet steel, still humming from the weight of the carriage." CR>>

<ROUTINE MSG-RAILS-ATTACK ()
 <TELL "The rails have taken enough damage tonight." CR>>

<ROUTINE MSG-CABLE-EXAMINE-RESCUED ()
 <TELL "Now that the carriage is empty, the overhead cable has stopped singing in the wind." CR>>

<ROUTINE MSG-CABLE-EXAMINE ()
 <COND (<MD-STRAP-TAUT?>
        <TELL "The overhead cable still carries the weight. The orange strap stops the carriage from pulling it sideways" ,PERIOD>)
       (T <TELL "The overhead cable strains under the carriage. As you watch, another strand parts." CR>)>>

<ROUTINE MSG-CABLE-LISTEN ()
 <COND (,RESCUED <TELL "The cable is silent. You can hear the foil blankets rustling below." CR>)
       (<MD-STRAP-TAUT?> <TELL "The cable is no longer singing. A passenger has started counting the children" ,PERIOD>)
       (T <TELL "It creaks and sings in the wind." CR>)>>

<ROUTINE MSG-CABLE-RUB ()
 <TELL "It is dead. No current flows through it tonight, which is the only luck in this storm." CR>>

<ROUTINE MSG-CABLE-ATTACK ()
 <TELL "This cable is all that holds the tram." CR>>

<ROUTINE MSG-CABLE-TRY-RESCUE ()
 <TELL "You do not reach for it. The cable is holding an entire carriage out of the river. The rescue crew can catch the passengers when you lower them." CR>>

<ROUTINE MSG-CABLE-TAKE-RESCUED ()
 <TELL "The cable can hang there until the city has power to repair it." CR>>

<ROUTINE MSG-CONSOLE-EXAMINE ()
 <COND (,MD-CLEAR
        <TELL "Both clinic and market indicators glow green. The distribution panel has reported. The manual bypass lever hums.">)
       (,MD-ROOFS <TELL "Both districts show green. The feeder at the Heights still needs clearance.">)
       (,MD-CLINIC-REPORT <TELL "The clinic shows green. The market line is still red.">)
       (,MD-MARKET-REPORT <TELL "The market shows green. The clinic line is still red.">)
       (,MD-RELAY
        <TELL "The manual bypass lever is live. The clinic and market indicators still show red.">)
       (T <TELL "A ready lamp burns above a single manual bypass lever. The district indicators are dark.">)>>

<ROUTINE MSG-CONSOLE-EXAMINE-NOT-DISABLED ()
 <TELL " The guard drone hovers right where you need to stand. Its eye flicks each time the inspection lamp moves.">>

<ROUTINE MSG-CONSOLE-RUB ()
 <TELL "It is warm and trembling under a load it shouldn't be carrying." CR>>

<ROUTINE MSG-CONSOLE-TAKE ()
 <TELL "It is bolted to the concrete." CR>>

<ROUTINE MSG-CONSOLE-ATTACK ()
 <TELL "Destroy the console and the city stays dark for weeks. The lever will do." CR>>

<ROUTINE MSG-KIT-EXAMINE-BOOSTED ()
 <TELL "The kit hangs open and empty." CR>>

<ROUTINE MSG-KIT-EXAMINE ()
 <TELL "A red emergency kit, fixed to the wall. It works once." CR>>

<ROUTINE MSG-KIT-OPEN ()
 <TELL "Through the clear panel you can see a single dose. You can inspect it without breaking the seal." CR>>

<ROUTINE MSG-KIT-TAKE ()
 <TELL "It is fixed to the wall. Use it where it hangs." CR>>

<ROUTINE MSG-KIT-ATTACK ()
 <TELL "You may need what's inside." CR>>

<ROUTINE MSG-KIT-POWER-BOOSTED ()
 <TELL "The kit is empty." CR>>

<ROUTINE MSG-RAIN-BRIDGE ()
 <TELL "Rain comes sideways across the bridge, cold enough to sting." CR>>

<ROUTINE MSG-RAIN-EXAMINE ()
 <TELL "Rain drums on the concrete roof of the hall." CR>>

<ROUTINE MSG-RAIN-LISTEN ()
 <TELL "A steady roar, broken only by thunder." CR>>

<ROUTINE MSG-RAIN-SMELL ()
 <TELL "Wet stone and the sharp smell of burnt wiring." CR>>

<ROUTINE MSG-RAIN-TAKE ()
 <TELL "It runs through your fingers." CR>>

<ROUTINE MSG-CITY-EXAMINE ()
 <TELL "Meridian is dark from the river to the hills: no street lamps, no lit windows, only the storm." CR>>

<ROUTINE MSG-CITY-LISTEN ()
 <TELL "Car alarms, far off, and nothing but the rain." CR>>

<ROUTINE MSG-RIVER-EXAMINE ()
 <TELL "The river is high and fast, brown with the storm." CR>>

<ROUTINE MSG-RIVER-SWIM ()
 <TELL "The current would drag you under the bridge in seconds. The city needs you dry and alive." CR>>

<ROUTINE MSG-RIVER-DRINK ()
 <TELL "Not tonight, and never." CR>>

<ROUTINE MSG-RIVER-LISTEN ()
 <TELL "It rushes against the bridge piers." CR>>

<ROUTINE MSG-BRIDGE-SPAN-BRIDGE ()
 <TELL "The bridge deck drops away on both sides. The river is wide from here." CR>>

<ROUTINE MSG-BRIDGE-SPAN-EXAMINE ()
 <TELL "A tram bridge across the river, damaged at the east end." CR>>

<ROUTINE MSG-BRIDGE-SPAN-THROUGH ()
 <TELL "You are already on the bridge." CR>>

<ROUTINE MSG-STATION-INSIDE ()
 <TELL "You are inside. All the city's current passes through this hall." CR>>

<ROUTINE MSG-STATION-EXAMINE ()
 <TELL "A squat concrete building at the east end of the bridge, humming with current it shouldn't have. Its steel door has been forced." CR>>

<ROUTINE MSG-STATION-ALREADY-INSIDE ()
 <TELL "You are already inside." CR>>

<ROUTINE MSG-STATION-LISTEN ()
 <TELL "A deep electric hum, louder than the rain." CR>>

<ROUTINE MSG-STATION-DOOR-EXAMINE ()
 <TELL "The relay building's steel door has been forced from inside." CR>>

<ROUTINE MSG-STATION-DOOR-CLOSE ()
 <TELL "It is damaged and won't close." CR>>

<ROUTINE MSG-STATION-DOOR-OPEN ()
 <TELL "It is already open and will stay that way." CR>>

<ROUTINE MSG-STATION-DOOR-KNOCK ()
 <TELL "Nobody inside will answer." CR>>
