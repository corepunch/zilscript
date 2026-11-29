;"River route: room topology and parser vocabulary."

<ROOM MD-X-TIDE-ARCADE (IN ROOMS)
 (DESC "Tide Arcade") (FLAGS RLANDBIT ONBIT)
 (LDESC "At the bottom of the stairs, arch bricks hold the last of the day's warmth. A chain ticks against a mooring bollard every time the river lifts. Paths lead east to Net Loft; north to Drowned Reading Room; up to the river stairs.")
 (EAST TO MD-X-NET-LOFT)
 (NORTH TO MD-X-DROWNED-READING-ROOM)
 (UP TO MD-RIVER-STAIRS)>

<OBJECT MD-X-BOLLARD (IN MD-X-TIDE-ARCADE) (DESC "mooring bollard")
 (SYNONYM BOLLARD POST) (ADJECTIVE MOORING)
 (FLAGS NDESCBIT) (ACTION MD-X-BOLLARD-F)>

<OBJECT MD-X-CHAIN (IN MD-X-TIDE-ARCADE) (DESC "mooring chain")
 (SYNONYM CHAIN LINKS) (ADJECTIVE MOORING)
 (FLAGS NDESCBIT) (ACTION MD-X-CHAIN-F)>

<ROOM MD-X-NET-LOFT (IN ROOMS)
 (DESC "Net Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "Nets dry badly in a room full of river air. Tonight the knot frame and a salt scoop are doing their best. Paths lead west to Tide Arcade; north to Eel Steps.")
 (WEST TO MD-X-TIDE-ARCADE)
 (NORTH TO MD-X-EEL-STEPS)>

<OBJECT MD-X-FRAME (IN MD-X-NET-LOFT) (DESC "knot frame")
 (SYNONYM FRAME RACK) (ADJECTIVE KNOT)
 (FLAGS NDESCBIT) (ACTION MD-X-FRAME-F)>

<OBJECT MD-X-SCOOP (IN MD-X-NET-LOFT) (DESC "salt scoop")
 (SYNONYM SCOOP LADLE) (ADJECTIVE SALT)
 (FLAGS NDESCBIT) (ACTION MD-X-SCOOP-F)>

<ROOM MD-X-DROWNED-READING-ROOM (IN ROOMS)
 (DESC "Drowned Reading Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The reading room used to lend books to people waiting for the ferry. Scratches on a tide slate show what the librarian keeps track of now. Paths lead south to Tide Arcade; east to Eel Steps; north to Ropewalk.")
 (SOUTH TO MD-X-TIDE-ARCADE)
 (EAST TO MD-X-EEL-STEPS)
 (NORTH TO MD-X-ROPEWALK)>

<OBJECT MD-X-SLATE (IN MD-X-DROWNED-READING-ROOM) (DESC "tide slate")
 (SYNONYM SLATE TABLET) (ADJECTIVE TIDE)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SLATE-F)>

<OBJECT MD-X-STAMP (IN MD-X-DROWNED-READING-ROOM) (DESC "return stamp")
 (SYNONYM STAMP DATER) (ADJECTIVE RETURN)
 (FLAGS TAKEBIT) (INTERACTIONS "PUT-ON:MD-X-TALLY")
 (ACTION MD-X-STAMP-F)>

<ROOM MD-X-EEL-STEPS (IN ROOMS)
 (DESC "Eel Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "Black water climbs the steps in little gulps. Someone bolted a depth pointer and an iron ladder to the wall. Paths lead south to Net Loft; west to Drowned Reading Room; north to Sluice Kitchen.")
 (SOUTH TO MD-X-NET-LOFT)
 (WEST TO MD-X-DROWNED-READING-ROOM)
 (NORTH TO MD-X-SLUICE-KITCHEN)>

<OBJECT MD-X-POINTER (IN MD-X-EEL-STEPS) (DESC "depth pointer")
 (SYNONYM POINTER NEEDLE) (ADJECTIVE DEPTH)
 (FLAGS NDESCBIT) (ACTION MD-X-POINTER-F)>

<OBJECT MD-X-LADDER (IN MD-X-EEL-STEPS) (DESC "iron ladder")
 (SYNONYM LADDER RUNGS) (ADJECTIVE IRON)
 (FLAGS NDESCBIT) (ACTION MD-X-LADDER-F)>

<ROOM MD-X-ROPEWALK (IN ROOMS)
 (DESC "Ropewalk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Twine lies in loose curls under a bobbin cradle. Rain blows in far enough to darken one end of a tar mat. Paths lead south to Drowned Reading Room; east to Sluice Kitchen; north to Marker Balcony.")
 (SOUTH TO MD-X-DROWNED-READING-ROOM)
 (EAST TO MD-X-SLUICE-KITCHEN)
 (NORTH TO MD-X-MARKER-BALCONY)>

<OBJECT MD-X-CRADLE (IN MD-X-ROPEWALK) (DESC "bobbin cradle")
 (SYNONYM CRADLE SPOOL) (ADJECTIVE BOBBIN)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-CRADLE-F)>

<OBJECT MD-X-MAT (IN MD-X-ROPEWALK) (DESC "tar mat")
 (SYNONYM MAT DOORMAT) (ADJECTIVE TAR)
 (FLAGS NDESCBIT) (ACTION MD-X-MAT-F)>

<ROOM MD-X-SLUICE-KITCHEN (IN ROOMS)
 (DESC "Sluice Kitchen") (FLAGS RLANDBIT ONBIT)
 (LDESC "The shift ate here before the rains. The tin kettle is still warm; a biscuit tin has been pushed away from the window. Paths lead south to Eel Steps; west to Ropewalk; north to Pump Walk.")
 (SOUTH TO MD-X-EEL-STEPS)
 (WEST TO MD-X-ROPEWALK)
 (NORTH TO MD-X-PUMP-WALK)>

<OBJECT MD-X-KETTLE (IN MD-X-SLUICE-KITCHEN) (DESC "tin kettle")
 (SYNONYM KETTLE TEAPOT) (ADJECTIVE TIN)
 (FLAGS NDESCBIT) (ACTION MD-X-KETTLE-F)>

<OBJECT MD-X-TIN (IN MD-X-SLUICE-KITCHEN) (DESC "biscuit tin")
 (SYNONYM TIN CANISTER) (ADJECTIVE BISCUIT)
 (FLAGS NDESCBIT CONTBIT DOORBIT) (ACTION MD-X-TIN-F)>

<ROOM MD-X-MARKER-BALCONY (IN ROOMS)
 (DESC "Marker Balcony") (FLAGS RLANDBIT ONBIT)
 (LDESC "A painted sight vane cuts a red line through the rain. Beneath it a low clapper hangs inside a wooden sounding box. Paths lead south to Ropewalk; east to Pump Walk.")
 (SOUTH TO MD-X-ROPEWALK)
 (EAST TO MD-X-PUMP-WALK)>

<OBJECT MD-X-VANE (IN MD-X-MARKER-BALCONY) (DESC "sight vane")
 (SYNONYM VANE FIN) (ADJECTIVE SIGHT)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-VANE-F)>

<OBJECT MD-X-CLAPPER (IN MD-X-MARKER-BALCONY) (DESC "wooden clapper")
 (SYNONYM CLAPPER KNOCKER) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (ACTION MD-X-CLAPPER-F)>

<ROOM MD-X-PUMP-WALK (IN ROOMS)
 (DESC "Pump Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The last span springs gently under your boots. A red footbolt secures the gate toward the pump store; a wicker basket hangs above the spray. Paths lead south to Sluice Kitchen; west to Marker Balcony. The crossing north leads back to the pump store when open.")
 (SOUTH TO MD-X-SLUICE-KITCHEN)
 (WEST TO MD-X-MARKER-BALCONY)
 (NORTH TO MD-PUMP-STORE IF MD-X-RIVER-OPEN ELSE "The red footbolt still holds the pump walk.")>

<OBJECT MD-X-FOOTBOLT (IN MD-X-PUMP-WALK) (DESC "red footbolt")
 (SYNONYM FOOTBOLT BOLT) (ADJECTIVE RED)
 (FLAGS NDESCBIT) (ACTION MD-X-FOOTBOLT-F)>

<OBJECT MD-X-BASKET (IN MD-X-PUMP-WALK) (DESC "wicker basket")
 (SYNONYM BASKET HAMPER) (ADJECTIVE WICKER)
 (FLAGS NDESCBIT) (ACTION MD-X-BASKET-F)>
