;"District locations and their parser nouns."

<ROOM MD-HEIGHTS-STEPS (IN ROOMS) (DESC "Heights Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "The Heights steps rise through the last breath of warmer air. A circuit ledger rests on a stand at the turn. The gallery is north and the junction down. A second flight leads up to the bell shelf.")
 (DOWN TO MD-TRIAGE)
 (NORTH TO MD-BOOSTER-GALLERY)
 (UP TO MD-X-BELL-SHELF)>

<ROOM MD-BOOSTER-GALLERY (IN ROOMS) (DESC "Booster Gallery") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-BOOSTER-LOOK-F)
 (SOUTH TO MD-HEIGHTS-STEPS)
 (NORTH TO MD-ACCUMULATOR)
 (EAST TO MD-LOOKOUT)>

<ROOM MD-ACCUMULATOR (IN ROOMS) (DESC "Accumulator Hall") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-ACCUMULATOR-LOOK-F)
 (SOUTH TO MD-BOOSTER-GALLERY)
 (NORTH TO MD-LOOKOUT)>

<ROOM MD-LOOKOUT (IN ROOMS) (DESC "Heights Lookout") (FLAGS RLANDBIT ONBIT)
 (LDESC "You can see the two roofs from this ledge, even through the rain. A crossover horn is fixed to the wall. The accumulator hall is south, the booster gallery west and the transfer house north.")
 (SOUTH TO MD-ACCUMULATOR)
 (WEST TO MD-BOOSTER-GALLERY)
 (NORTH TO MD-TRANSFER-HOUSE)>

<ROOM MD-TRANSFER-HOUSE (IN ROOMS) (DESC "Transfer House") (FLAGS RLANDBIT ONBIT)
 (LDESC "The transfer drum fills most of the transfer house. Before you touch it you can feel it vibrating through the floor. The lookout is south and the line walk east.")
 (SOUTH TO MD-LOOKOUT)
 (EAST TO MD-LINE-WALK)>

<ROOM MD-LINE-WALK (IN ROOMS) (DESC "Line Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The line walk hangs above the bridge approach. An inspection latch has a tab broad enough for a gloved hand. The transfer house is west and the feeder landing east. Above, a hatch leads to the counter landing.")
 (WEST TO MD-TRANSFER-HOUSE)
 (EAST TO MD-FEEDER-LANDING IF MD-LATCH ELSE "Lift the inspection latch after testing the transfer drum.")
 (UP TO MD-X-COUNTER-LANDING IF MD-X-HEIGHTS-OPEN ELSE "The gate dog still holds the line-walk shortcut shut.")>

<ROOM MD-FEEDER-LANDING (IN ROOMS) (DESC "Feeder Landing") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-FEEDER-LOOK-F)
 (WEST TO MD-LINE-WALK)
 (DOWN TO RELAY IF MD-CLEAR ELSE "Send your clearance on the feeder handset to open the relay steps.")>

<OBJECT MD-CIRCUIT-LEDGER (IN MD-HEIGHTS-STEPS) (DESC "circuit ledger")
 (SYNONYM LEDGER RECORD) (ADJECTIVE CIRCUIT)
 (FLAGS NDESCBIT READBIT) (ACTION MD-CIRCUIT-LEDGER-F)>

<OBJECT MD-BOOSTER-MOUNT (IN MD-BOOSTER-GALLERY) (DESC "booster mount")
 (SYNONYM MOUNT SOCKET) (ADJECTIVE BOOSTER)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-BOOSTER-MOUNT-F)>

<OBJECT MD-BUFFER-SOCKET (IN MD-ACCUMULATOR) (DESC "buffer socket")
 (SYNONYM SOCKET CONTACT) (ADJECTIVE BUFFER)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION MD-BUFFER-SOCKET-F)>

<OBJECT MD-CROSSOVER-HORN (IN MD-LOOKOUT) (DESC "crossover horn")
 (SYNONYM HORN SIGNAL) (ADJECTIVE CROSSOVER)
 (FLAGS NDESCBIT) (ACTION MD-CROSSOVER-HORN-F)>

<OBJECT MD-TRANSFER-DRUM (IN MD-TRANSFER-HOUSE) (DESC "transfer drum")
 (SYNONYM DRUM CONTROL) (ADJECTIVE TRANSFER)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-TRANSFER-DRUM-F)>

<OBJECT MD-INSPECTION-LATCH (IN MD-LINE-WALK) (DESC "inspection latch")
 (SYNONYM LATCH CATCH) (ADJECTIVE INSPECTION)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-INSPECTION-LATCH-F)>

<OBJECT MD-FEEDER-HANDSET (IN MD-FEEDER-LANDING) (DESC "feeder handset")
 (SYNONYM HANDSET PHONE) (ADJECTIVE FEEDER)
 (FLAGS NDESCBIT) (ACTION MD-FEEDER-HANDSET-F)>
