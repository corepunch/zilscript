<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT LAND>

<ROOM TICKET-HALL (IN ROOMS) (DESC "Ticket Hall") (FLAGS RLANDBIT ONBIT)
 (UP TO SN-NOTICE)
 (WEST TO STAFF-ROOM) (EAST TO GAUGE-ROOM) (NORTH TO LOWER-PLATFORM) (DOWN TO LOWER-PLATFORM)
 (LDESC "You stand in the ticket hall, a box of concrete under the ice. The ceiling lamps are off; green glow strips light your breath from below. Above the ticket wickets, the station clock keeps creeping toward midnight. The staff room is to the west and the track instruments are in the gauge room to the east. Steps lead north to the lower platform. Up lies Closed Entrance.")>
<ROOM STAFF-ROOM (IN ROOMS) (DESC "Staff Room") (FLAGS RLANDBIT ONBIT)
 (NORTH TO SN-WINDOW)
 (EAST TO TICKET-HALL)
 (LDESC "This is the staff room, a narrow, warm room that smells of stewed tea. There is a scuffed table, and beside it a little sink, where two cups stand upside down on the drainer, both rinsed, though tonight was a one-person shift. The night operator's logbook lies open on the table. The ticket hall is back to the east. North lies Second Shift Window.")>
<ROOM GAUGE-ROOM (IN ROOMS) (DESC "Gauge Room") (FLAGS RLANDBIT ONBIT)
 (EAST TO SN-GRATE)
 (WEST TO TICKET-HALL)
 (LDESC "This is the gauge room, where the station weighs whatever stands on its track. It is bitterly cold, and the floor hums at the edge of hearing. Frost furs the old dials and pipes. Only two things on the console are clear of it: a round receiver cradle, and a square calibration stud beside it. The ticket hall is back to the west. The cradle and stud offer a way to weigh the caller before you commit the platform controls. East lies Acoustic Walk.")>
<ROOM LOWER-PLATFORM (IN ROOMS) (DESC "Lower Platform") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-COATWIRE)
 (SOUTH TO TICKET-HALL) (UP TO TICKET-HALL)
 (LDESC "You are on the lower platform. The track comes out of one black tunnel and runs into another, and there is no train in sight. Even so, a little warmth rises off the rails, like breath on your wrist. Two controls stand on a post at the platform edge: a red rescue switch and a grey quarantine latch. The steps back up to the ticket hall are to the south. West lies Ice Bridge.")>

<OBJECT STATION-CLOCK (IN TICKET-HALL) (DESC "station clock") (SYNONYM CLOCK HAND CABLE) (ADJECTIVE STATION SECOND FAT GREY)
 (FLAGS NDESCBIT) (ACTION STATION-CLOCK-F)>

<OBJECT SHIFT-LOG (IN STAFF-ROOM) (DESC "logbook") (SYNONYM LOGBOOK LOG BOOK ENTRY PAGE PAGES PENCIL) (ADJECTIVE SHIFT LAST OPERATOR NIGHT)
 (FLAGS NDESCBIT) (ACTION SHIFT-LOG-F)>

<OBJECT TEST-PUCK (IN STAFF-ROOM) (DESC "ceramic puck") (SYNONYM PUCK DISC WEIGHT) (ADJECTIVE CERAMIC TEST WHITE STANDARD)
 (FLAGS TAKEBIT READBIT) (FDESC "A white ceramic puck sits on the table beside the logbook.")
 (LDESC "The ceramic puck is here.") (ACTION TEST-PUCK-F)>

<OBJECT RECEIVER-CRADLE (IN GAUGE-ROOM) (DESC "receiver cradle") (SYNONYM CRADLE RECEIVER) (ADJECTIVE RECEIVER)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (CAPACITY 15) (ACTION RECEIVER-CRADLE-F)>

<OBJECT CALIBRATION-STUD (IN GAUGE-ROOM) (DESC "calibration stud") (SYNONYM STUD BUTTON WINDOW NEEDLE DIGITS) (ADJECTIVE CALIBRATION SQUARE BRASS LITTLE)
 (FLAGS NDESCBIT) (ACTION CALIBRATION-STUD-F)>

<OBJECT RESCUE-SWITCH (IN LOWER-PLATFORM) (DESC "rescue switch") (SYNONYM SWITCH) (ADJECTIVE RESCUE RED EMERGENCY)
 (FLAGS NDESCBIT) (ACTION RESCUE-SWITCH-F)>

<OBJECT QUARANTINE-LATCH (IN LOWER-PLATFORM) (DESC "quarantine latch") (SYNONYM LATCH) (ADJECTIVE QUARANTINE GREY)
 (FLAGS NDESCBIT) (ACTION QUARANTINE-LATCH-F)>

<OBJECT TICKET-WICKETS (IN TICKET-HALL) (DESC "ticket wickets") (SYNONYM WICKETS WICKET GATES GATE SCREENS SCREEN) (ADJECTIVE TICKET STEEL LITTLE)
 (FLAGS NDESCBIT PLURALBIT) (ACTION TICKET-WICKETS-F)>

<OBJECT STAFF-TABLE (IN STAFF-ROOM) (DESC "table") (SYNONYM TABLE) (ADJECTIVE SCUFFED STAFF)
 (FLAGS NDESCBIT) (ACTION STAFF-TABLE-F)>

<OBJECT RINSED-CUPS (IN STAFF-ROOM) (DESC "cups") (SYNONYM CUPS CUP TEA) (ADJECTIVE RINSED STATION PLAIN STEWED)
 (FLAGS NDESCBIT PLURALBIT) (ACTION RINSED-CUPS-F)>

<OBJECT GAUGE-FROST (IN GAUGE-ROOM) (DESC "frost") (SYNONYM FROST ICE) (ADJECTIVE WHITE)
 (FLAGS NDESCBIT) (ACTION GAUGE-FROST-F)>

<OBJECT PLATFORM-TRACK (IN LOWER-PLATFORM) (DESC "track") (SYNONYM TRACK RAILS RAIL SLEEPERS FROST) (ADJECTIVE WARM EMPTY STEEL)
 (FLAGS NDESCBIT) (ACTION PLATFORM-TRACK-F)>

<OBJECT HALL-LIGHTS (IN TICKET-HALL) (DESC "glow strips") (SYNONYM STRIPS LAMPS LIGHTS) (ADJECTIVE GLOW CEILING)
 (FLAGS NDESCBIT PLURALBIT) (ACTION HALL-LIGHTS-F)>

<OBJECT HALL-STEPS (IN TICKET-HALL) (DESC "steps") (SYNONYM STEPS STAIRS) (ADJECTIVE PLATFORM)
 (FLAGS NDESCBIT PLURALBIT) (ACTION STATION-STEPS-F)>

<OBJECT STAFF-SINK (IN STAFF-ROOM) (DESC "sink") (SYNONYM SINK DRAINER TAP) (ADJECTIVE LITTLE)
 (FLAGS NDESCBIT) (ACTION STAFF-SINK-F)>

<OBJECT GAUGE-DIALS (IN GAUGE-ROOM) (DESC "dials") (SYNONYM DIALS DIAL PIPES GAUGES GAUGE INSTRUMENTS) (ADJECTIVE OLD)
 (FLAGS NDESCBIT PLURALBIT) (ACTION GAUGE-DIALS-F)>

<OBJECT GAUGE-CONSOLE (IN GAUGE-ROOM) (DESC "console") (SYNONYM CONSOLE DESK) (ADJECTIVE GAUGE)
 (FLAGS NDESCBIT) (ACTION GAUGE-CONSOLE-F)>

<OBJECT PLATFORM-TUNNEL (IN LOWER-PLATFORM) (DESC "tunnel") (SYNONYM TUNNEL TUNNELS DARK) (ADJECTIVE BLACK)
 (FLAGS NDESCBIT) (ACTION PLATFORM-TUNNEL-F)>

<OBJECT PLATFORM-POST (IN LOWER-PLATFORM) (DESC "post") (SYNONYM POST CONTROLS BELL) (ADJECTIVE CONTROL STEEL PLATFORM SQUAT)
 (FLAGS NDESCBIT) (ACTION PLATFORM-POST-F)>

<OBJECT PLATFORM-STEPS (IN LOWER-PLATFORM) (DESC "stone steps") (SYNONYM STEPS STAIRS) (ADJECTIVE STONE)
 (FLAGS NDESCBIT PLURALBIT) (ACTION STATION-STEPS-F)>

<OBJECT ARRIVALS-BOARD (IN TICKET-HALL) (DESC "arrivals board") (SYNONYM BOARD TIMETABLE) (ADJECTIVE ARRIVALS)
 (FLAGS NDESCBIT READBIT) (ACTION ARRIVALS-BOARD-F)>

<OBJECT STAFF-CHAIR (IN STAFF-ROOM) (DESC "chair") (SYNONYM CHAIR) (ADJECTIVE STAFF)
 (FLAGS NDESCBIT) (ACTION STAFF-CHAIR-F)>

<OBJECT UNSEEN-TRAIN (IN LOWER-PLATFORM) (DESC "train") (SYNONYM TRAIN CARRIAGES DRIVER PASSENGERS) (ADJECTIVE YESTERDAY)
 (FLAGS NDESCBIT ACTORBIT) (ACTION UNSEEN-TRAIN-F)>

<OBJECT PLATFORM-EDGE (IN LOWER-PLATFORM) (DESC "platform") (SYNONYM PLATFORM EDGE CONCRETE) (ADJECTIVE LOWER PLATFORM)
 (FLAGS NDESCBIT) (ACTION PLATFORM-EDGE-F)>

;"End of world inventory."

;"===== Additional authored districts ====="

;"Arrival Annex"

<ROOM SN-NOTICE (IN ROOMS) (DESC "Closed Entrance") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wind presses the outer shutter inward in little bursts. A cable on the inspection drum vanishes into its stone frame. Ways lead down to Ticket Hall, east to Dispatch Booth and south to Drying Cupboard.")
 (DOWN TO TICKET-HALL)
 (EAST TO SN-SIGNAL-SLIP)
 (SOUTH TO SN-LAUNDER)>

<OBJECT SN-NOTICE-PROP (IN SN-NOTICE) (DESC "inspection drum")
 (SYNONYM DRUM SPOOL REEL) (ADJECTIVE INSPECTION)
 (FLAGS NDESCBIT) (ACTION SN-NOTICE-PROP-F)>

<OBJECT SN-OUTER-SHUTTER (IN SN-NOTICE) (DESC "outer shutter")
 (SYNONYM SHUTTER GATE FRAME) (ADJECTIVE OUTER)
 (FLAGS NDESCBIT DOORBIT) (ACTION SN-OUTER-SHUTTER-F)>

<ROOM SN-SIGNAL-SLIP (IN ROOMS) (DESC "Dispatch Booth") (FLAGS RLANDBIT ONBIT)
 (LDESC "The little room is warm enough to dry a sleeve. A folded dispatch slip rests between the rollers of a ticket printer. Ways lead west to Closed Entrance and south to Cloak Gallery.")
 (WEST TO SN-NOTICE)
 (SOUTH TO SN-COAT)>

<OBJECT SN-SIGNAL-SLIP-PROP (IN SN-SIGNAL-SLIP) (DESC "dispatch slip")
 (SYNONYM SLIP DISPATCH PAPER) (ADJECTIVE DISPATCH)
 (FLAGS NDESCBIT READBIT) (ACTION SN-SIGNAL-SLIP-PROP-F)>

<ROOM SN-COAT (IN ROOMS) (DESC "Cloak Gallery") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pegs are sunk directly into the wall. A stiff platform coat hangs by one arm in a current of warm air. Ways lead north to Dispatch Booth, west to Drying Cupboard and northeast to Bell Wire Desk.")
 (NORTH TO SN-SIGNAL-SLIP)
 (WEST TO SN-LAUNDER)
 (NE TO SN-LENGTH)>

<OBJECT SN-COAT-PROP (IN SN-COAT) (DESC "platform coat")
 (SYNONYM COAT SLEEVE JACKET) (ADJECTIVE PLATFORM)
 (FLAGS NDESCBIT) (ACTION SN-COAT-PROP-F)>

<ROOM SN-LAUNDER (IN ROOMS) (DESC "Drying Cupboard") (FLAGS RLANDBIT ONBIT)
 (LDESC "Canvas flaps against the back wall every time a draught comes up the shaft. A wick basket sits in the lowest slot. Ways lead east to Cloak Gallery, south to Old Tile Landing and north to Closed Entrance.")
 (EAST TO SN-COAT)
 (SOUTH TO SN-TILE)
 (NORTH TO SN-NOTICE)>

<OBJECT SN-LAUNDER-PROP (IN SN-LAUNDER) (DESC "wick basket")
 (SYNONYM BASKET WICK SLOT) (ADJECTIVE WICK)
 (FLAGS NDESCBIT) (ACTION SN-LAUNDER-PROP-F)>

<ROOM SN-TILE (IN ROOMS) (DESC "Old Tile Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "The original blue tiles have crazed under layers of white enamel. A diagram tile survives with one corner missing. Ways lead north to Drying Cupboard, east to Shutter Foot and south to Porter's Nook.")
 (NORTH TO SN-LAUNDER)
 (EAST TO SN-HINGE)
 (SOUTH TO SN-TEACARD)>

<OBJECT SN-TILE-PROP (IN SN-TILE) (DESC "diagram tile")
 (SYNONYM TILE DIAGRAM ENAMEL) (ADJECTIVE DIAGRAM)
 (FLAGS NDESCBIT) (ACTION SN-TILE-PROP-F)>

<ROOM SN-HINGE (IN ROOMS) (DESC "Shutter Foot") (FLAGS RLANDBIT ONBIT)
 (LDESC "The big shutter is only as high as your waist on this side. Its iron hinge knocks against the jamb at each tremor. Ways lead west to Old Tile Landing and south to Lost Property Locker.")
 (WEST TO SN-TILE)
 (SOUTH TO SN-GLOVE)>

<OBJECT SN-HINGE-PROP (IN SN-HINGE) (DESC "iron hinge")
 (SYNONYM HINGE JAMB SHUTTER) (ADJECTIVE IRON)
 (FLAGS NDESCBIT) (ACTION SN-HINGE-PROP-F)>

<ROOM SN-GLOVE (IN ROOMS) (DESC "Lost Property Locker") (FLAGS RLANDBIT ONBIT)
 (LDESC "Inside the open grille everything still shines with a rules-room cleanliness. An unmatched fabric glove sits on the sorting shelf. Ways lead north to Shutter Foot and west to Porter's Nook.")
 (NORTH TO SN-HINGE)
 (WEST TO SN-TEACARD)>

<OBJECT SN-GLOVE-PROP (IN SN-GLOVE) (DESC "fabric glove")
 (SYNONYM GLOVE MITTEN FABRIC) (ADJECTIVE FABRIC)
 (FLAGS NDESCBIT) (ACTION SN-GLOVE-PROP-F)>

<ROOM SN-TEACARD (IN ROOMS) (DESC "Porter's Nook") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two dents in the wood mark where a kettle stood. A porcelain token is trapped under the end of the counter. Ways lead east to Lost Property Locker, north to Old Tile Landing and west to Grit Store.")
 (EAST TO SN-GLOVE)
 (NORTH TO SN-TILE)
 (WEST TO SN-GRIT)>

<OBJECT SN-TEACARD-PROP (IN SN-TEACARD) (DESC "porcelain token")
 (SYNONYM TOKEN COUNTER PORCELAIN) (ADJECTIVE PORCELAIN)
 (FLAGS NDESCBIT) (ACTION SN-TEACARD-PROP-F)>


;"The bypass and acoustic circuit"

<ROOM SN-GRATE (IN ROOMS) (DESC "Acoustic Walk") (FLAGS RLANDBIT ONBIT)
 (ACTION SN-GRATE-F)
 (WEST TO GAUGE-ROOM)
 (EAST TO SN-LENGTH)>

<OBJECT SN-GRATE-PROP (IN SN-GRATE) (DESC "floor grate")
 (SYNONYM GRATE GRATING FLOOR) (ADJECTIVE FLOOR)
 (FLAGS NDESCBIT) (ACTION SN-GRATE-PROP-F)>

<ROOM SN-LENGTH (IN ROOMS) (DESC "Bell Wire Desk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Three measured curves are scratched around the wire clamp on the desk. The room smells of graphite and hot solder. Ways lead west to Acoustic Walk, north to Anechoic Stair, southwest to Cloak Gallery and east to Signal Valve.")
 (WEST TO SN-GRATE)
 (NORTH TO SN-PROOFTAP)
 (SW TO SN-COAT)
 (EAST TO SN-CONTACT)>

<OBJECT SN-LENGTH-PROP (IN SN-LENGTH) (DESC "wire clamp")
 (SYNONYM CLAMP CLASP WIRE) (ADJECTIVE WIRE)
 (FLAGS NDESCBIT) (ACTION SN-LENGTH-PROP-F)>

<ROOM SN-PROOFTAP (IN ROOMS) (DESC "Anechoic Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "Felt has been nailed over the stairwell. A proof bell, tiny enough to miss on the way down, is set into the rail junction. Ways lead south to Bell Wire Desk and east to Reed Cabinet.")
 (SOUTH TO SN-LENGTH)
 (EAST TO SN-REED)>

<OBJECT SN-PROOFTAP-PROP (IN SN-PROOFTAP) (DESC "proof bell")
 (SYNONYM BELL RINGER PROOF) (ADJECTIVE PROOF)
 (FLAGS NDESCBIT) (ACTION SN-PROOFTAP-PROP-F)>

<ROOM SN-REED (IN ROOMS) (DESC "Reed Cabinet") (FLAGS RLANDBIT ONBIT)
 (LDESC "The room is narrow enough to brush both sides with your coat. A bent reed vibrates silently behind a mica window. Ways lead west to Anechoic Stair and south to Signal Valve.")
 (WEST TO SN-PROOFTAP)
 (SOUTH TO SN-CONTACT)>

<OBJECT SN-REED-PROP (IN SN-REED) (DESC "bent reed")
 (SYNONYM REED MICA WINDOW) (ADJECTIVE BENT)
 (FLAGS NDESCBIT) (ACTION SN-REED-PROP-F)>

<ROOM SN-CONTACT (IN ROOMS) (DESC "Signal Valve") (FLAGS RLANDBIT ONBIT)
 (LDESC "Green mineral dust gathers around the contact screw. It falls in a new little ring every time the line twitches. Ways lead north to Reed Cabinet, east to Noise Baffle and west to Bell Wire Desk.")
 (NORTH TO SN-REED)
 (EAST TO SN-BAFFLE)
 (WEST TO SN-LENGTH)>

<OBJECT SN-CONTACT-PROP (IN SN-CONTACT) (DESC "contact screw")
 (SYNONYM SCREW CONTACT FITTING) (ADJECTIVE CONTACT)
 (FLAGS NDESCBIT) (ACTION SN-CONTACT-PROP-F)>

<ROOM SN-BAFFLE (IN ROOMS) (DESC "Noise Baffle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Heavy felt parts around a passage in this wall. A hinged baffle leaves a handbreadth of daylight over the control slot. Ways lead west to Signal Valve, south to Calibration Drain and north to Transfer Archive.")
 (WEST TO SN-CONTACT)
 (SOUTH TO SN-DRIP)
 (NORTH TO SN-LEDGER)>

<OBJECT SN-BAFFLE-PROP (IN SN-BAFFLE) (DESC "hinged baffle")
 (SYNONYM BAFFLE PANEL FELT) (ADJECTIVE HINGED)
 (FLAGS NDESCBIT) (ACTION SN-BAFFLE-PROP-F)>

<ROOM SN-DRIP (IN ROOMS) (DESC "Calibration Drain") (FLAGS RLANDBIT ONBIT)
 (LDESC "Water freezes as fast as it drips from the ceiling. The end of a calibrated drip pipe rings as the drops strike it. Ways lead north to Noise Baffle, west to Return Bus and east to Freight Return.")
 (NORTH TO SN-BAFFLE)
 (WEST TO SN-OUTLET)
 (EAST TO SN-RUNNER)>

<OBJECT SN-DRIP-PROP (IN SN-DRIP) (DESC "drip pipe")
 (SYNONYM PIPE DRAIN DRIP) (ADJECTIVE DRIP)
 (FLAGS NDESCBIT) (ACTION SN-DRIP-PROP-F)>

<ROOM SN-OUTLET (IN ROOMS) (DESC "Return Bus") (FLAGS RLANDBIT ONBIT)
 (LDESC "A dry array of ceramic spacers runs behind the desk. You can reach the insulated bus isolator through a hand-sized space. Ways lead east to Calibration Drain and west to Freight Ramp.")
 (EAST TO SN-DRIP)
 (WEST TO SN-RAMP)>

<OBJECT SN-OUTLET-PROP (IN SN-OUTLET) (DESC "bus isolator")
 (SYNONYM ISOLATOR BUS CUTOFF) (ADJECTIVE BUS)
 (FLAGS NDESCBIT) (ACTION SN-OUTLET-PROP-F)>


;"The suspended rail walk"

<ROOM SN-GRIT (IN ROOMS) (DESC "Grit Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "Drifts of old grainy sand slope away from the scoop. The iron grit hopper is far too heavy to tip from here. Ways lead north to Siding Lamp Room, east to Porter's Nook and northeast to Freight Ramp.")
 (NORTH TO SN-LAMP)
 (EAST TO SN-TEACARD)
 (NE TO SN-RAMP)>

<OBJECT SN-GRIT-PROP (IN SN-GRIT) (DESC "grit hopper")
 (SYNONYM HOPPER CHUTE SAND) (ADJECTIVE GRIT)
 (FLAGS NDESCBIT) (ACTION SN-GRIT-PROP-F)>

<ROOM SN-LAMP (IN ROOMS) (DESC "Siding Lamp Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is a faint smell of lamp oil and no light of its own. A lamp shutter screens off the nearest yellow stripe from the crossing. Ways lead south to Grit Store and west to Expansion Joint.")
 (SOUTH TO SN-GRIT)
 (WEST TO SN-JOINT)>

<OBJECT SN-LAMP-PROP (IN SN-LAMP) (DESC "lamp shutter")
 (SYNONYM SHUTTER SCREEN LAMP) (ADJECTIVE LAMP)
 (FLAGS NDESCBIT) (ACTION SN-LAMP-PROP-F)>

<ROOM SN-JOINT (IN ROOMS) (DESC "Expansion Joint") (FLAGS RLANDBIT ONBIT)
 (LDESC "The adjoining rails make two nearly touching ends. A steel expansion plate over the connection is cold enough to sting. Ways lead east to Siding Lamp Room, south to Test Slope and northeast to Sleet Vent.")
 (EAST TO SN-LAMP)
 (SOUTH TO SN-BRAKE)
 (NE TO SN-SLEET)>

<OBJECT SN-JOINT-PROP (IN SN-JOINT) (DESC "expansion plate")
 (SYNONYM PLATE JOINT RAIL) (ADJECTIVE EXPANSION)
 (FLAGS NDESCBIT) (ACTION SN-JOINT-PROP-F)>

<ROOM SN-BRAKE (IN ROOMS) (DESC "Test Slope") (FLAGS RLANDBIT ONBIT)
 (LDESC "A waist-high hand brake sits at the head of a steep, short rail spur. Its teeth have been greased with something that smells of cloves. Ways lead north to Expansion Joint, west to Sleet Vent and south to Ice Bridge.")
 (NORTH TO SN-JOINT)
 (WEST TO SN-SLEET)
 (SOUTH TO SN-COATWIRE)>

<OBJECT SN-BRAKE-PROP (IN SN-BRAKE) (DESC "hand brake")
 (SYNONYM BRAKE LEVER RATCHET) (ADJECTIVE HAND)
 (FLAGS NDESCBIT) (ACTION SN-BRAKE-PROP-F)>

<ROOM SN-SLEET (IN ROOMS) (DESC "Sleet Vent") (FLAGS RLANDBIT ONBIT)
 (LDESC "A puddle of soft white slush fans out from under the vent frame. Tiny flakes spin upward when you get close. Ways lead east to Test Slope, south to Sleeper Bench and southwest to Expansion Joint.")
 (EAST TO SN-BRAKE)
 (SOUTH TO SN-SLEEPER)
 (SW TO SN-JOINT)>

<OBJECT SN-SLEET-PROP (IN SN-SLEET) (DESC "vent frame")
 (SYNONYM FRAME VENT GRILLE) (ADJECTIVE VENT)
 (FLAGS NDESCBIT) (ACTION SN-SLEET-PROP-F)>

<ROOM SN-SLEEPER (IN ROOMS) (DESC "Sleeper Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "The sound of your boots changes, wood replacing stone. A split test sleeper shows rings almost as fine as paper. Ways lead north to Sleet Vent and east to Ice Bridge.")
 (NORTH TO SN-SLEET)
 (EAST TO SN-COATWIRE)>

<OBJECT SN-SLEEPER-PROP (IN SN-SLEEPER) (DESC "test sleeper")
 (SYNONYM SLEEPER TIMBER WOOD) (ADJECTIVE TEST)
 (FLAGS NDESCBIT) (ACTION SN-SLEEPER-PROP-F)>

<ROOM SN-COATWIRE (IN ROOMS) (DESC "Ice Bridge") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bridge has cable strands in place of a handrail. A little ice gauge hangs off the warmer side. Ways lead east to Lower Platform, west to Sleeper Bench, south to Heater Sump and north to Test Slope.")
 (EAST TO LOWER-PLATFORM)
 (WEST TO SN-SLEEPER)
 (SOUTH TO SN-DRAINPLUG)
 (NORTH TO SN-BRAKE)>

<OBJECT SN-COATWIRE-PROP (IN SN-COATWIRE) (DESC "ice gauge")
 (SYNONYM GAUGE SCALE RULER) (ADJECTIVE ICE)
 (FLAGS NDESCBIT READBIT) (ACTION SN-COATWIRE-PROP-F)>

<ROOM SN-DRAINPLUG (IN ROOMS) (DESC "Heater Sump") (FLAGS RLANDBIT ONBIT)
 (LDESC "Below the crossing a shallow iron pan catches a fan of meltwater. The sump plug is a heavy handle with a soft leather seal. Ways lead north to Ice Bridge and south to Heater Manifold. A dry ladder goes down to the thaw cisterns.")
 (NORTH TO SN-COATWIRE)
 (SOUTH TO SN-RADIANT)
 (DOWN TO SN-CISTERN-LANDING)>

<OBJECT SN-DRAINPLUG-PROP (IN SN-DRAINPLUG) (DESC "sump plug")
 (SYNONYM PLUG SEAL HANDLE) (ADJECTIVE SUMP)
 (FLAGS NDESCBIT) (ACTION SN-DRAINPLUG-PROP-F)>


;"Freight decisions"

<ROOM SN-RAMP (IN ROOMS) (DESC "Freight Ramp") (FLAGS RLANDBIT ONBIT)
 (LDESC "Beneath your feet the ramp is scored into tiny steps. An iron chock lies captive under a short length of chain. Ways lead north to Crate Cage, east to Return Bus, southwest to Grit Store and southeast to Low Water Cut.")
 (NORTH TO SN-CAGE)
 (EAST TO SN-OUTLET)
 (SW TO SN-GRIT)
 (SE TO SN-BYPASS IF SN-BYPASS-OPEN ELSE "The bypass hatch is still shut. You can lift it from the Low Water Cut.")>

<OBJECT SN-RAMP-PROP (IN SN-RAMP) (DESC "iron chock")
 (SYNONYM CHOCK WEDGE CHAIN) (ADJECTIVE IRON)
 (FLAGS NDESCBIT) (ACTION SN-RAMP-PROP-F)>

<ROOM SN-CAGE (IN ROOMS) (DESC "Crate Cage") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pallets almost block the way towards the ramp. A numbered cargo clasp stands clear of the wall. Ways lead south to Freight Ramp and east to Stretcher Bay.")
 (SOUTH TO SN-RAMP)
 (EAST TO SN-BUNK)>

<OBJECT SN-CAGE-PROP (IN SN-CAGE) (DESC "cargo clasp")
 (SYNONYM CLASP CARGO SEAL) (ADJECTIVE CARGO)
 (FLAGS NDESCBIT) (ACTION SN-CAGE-PROP-F)>

<ROOM SN-BUNK (IN ROOMS) (DESC "Stretcher Bay") (FLAGS RLANDBIT ONBIT)
 (ACTION SN-BUNK-F)
 (WEST TO SN-CAGE)
 (NORTH TO SN-DOCKET)
 (EAST TO SN-TRAY)
 (SOUTH TO SN-SERVICE-LAUNCH)>

<OBJECT SN-BUNK-PROP (IN SN-BUNK) (DESC "leather sling")
 (SYNONYM SLING HOOK LEATHER) (ADJECTIVE LEATHER)
 (FLAGS TAKEBIT) (FDESC "A leather sling hangs off-center from the low wall hook.") (ACTION SN-BUNK-PROP-F)>

<ROOM SN-DOCKET (IN ROOMS) (DESC "Freight Office") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is no chair behind the office counter. A late docket is held flat under its square glass weight. Ways lead south to Stretcher Bay, west to Cable Loft and east to Date Press. Above the counter, a freight stair leads up to the claim rooms.")
 (SOUTH TO SN-BUNK)
 (WEST TO SN-PULLEY)
 (EAST TO SN-STAMP)
 (UP TO SN-CLAIM-SCALE)>

<OBJECT SN-DOCKET-PROP (IN SN-DOCKET) (DESC "late docket")
 (SYNONYM DOCKET MANIFEST ORDER) (ADJECTIVE LATE)
 (FLAGS NDESCBIT READBIT) (ACTION SN-DOCKET-PROP-F)>

<ROOM SN-PULLEY (IN ROOMS) (DESC "Cable Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "A little loft under the rearmost freight roof. The dry running groove of a rope pulley is the only polished thing here. Ways lead east to Freight Office and north to Bogies on Blocks.")
 (EAST TO SN-DOCKET)
 (NORTH TO SN-BOGIE)>

<OBJECT SN-PULLEY-PROP (IN SN-PULLEY) (DESC "rope pulley")
 (SYNONYM PULLEY GROOVE WHEEL) (ADJECTIVE ROPE)
 (FLAGS NDESCBIT) (ACTION SN-PULLEY-PROP-F)>

<ROOM SN-BOGIE (IN ROOMS) (DESC "Bogies on Blocks") (FLAGS RLANDBIT ONBIT)
 (LDESC "Four old axle blocks keep the wheels of a goods bogie from touching rail. Thin vibration sometimes shivers the riveted axle label. Ways lead south to Cable Loft, west to Freight Return and northeast to Transfer Archive.")
 (SOUTH TO SN-PULLEY)
 (WEST TO SN-RUNNER)
 (NE TO SN-LEDGER)>

<OBJECT SN-BOGIE-PROP (IN SN-BOGIE) (DESC "axle label")
 (SYNONYM LABEL TAG PLATE) (ADJECTIVE AXLE)
 (FLAGS NDESCBIT READBIT) (ACTION SN-BOGIE-PROP-F)>

<ROOM SN-RUNNER (IN ROOMS) (DESC "Freight Return") (FLAGS RLANDBIT ONBIT)
 (LDESC "A brass lane marker projects from the end of a long rail recess. It glows blue in the sharp light. Ways lead east to Bogies on Blocks, south to Porter's Hatch and west to Calibration Drain.")
 (EAST TO SN-BOGIE)
 (SOUTH TO SN-TRAY)
 (WEST TO SN-DRIP)>

<OBJECT SN-RUNNER-PROP (IN SN-RUNNER) (DESC "brass marker")
 (SYNONYM MARKER TAG LANE) (ADJECTIVE BRASS)
 (FLAGS NDESCBIT) (ACTION SN-RUNNER-PROP-F)>

<ROOM SN-TRAY (IN ROOMS) (DESC "Porter's Hatch") (FLAGS RLANDBIT ONBIT)
 (LDESC "A wide tray catches things handed through the hatch. Its edge has one worn notch exactly at the middle of the opening. Ways lead north to Freight Return, west to Stretcher Bay, east to Appeals Desk and south to the Warm Receiving Bay.")
 (NORTH TO SN-RUNNER)
 (WEST TO SN-BUNK)
 (EAST TO SN-REGISTER)
 (SOUTH TO SN-SERVICE-RECEIVE)>

<OBJECT SN-TRAY-PROP (IN SN-TRAY) (DESC "hand-off tray")
 (SYNONYM TRAY HATCH NOTCH) (ADJECTIVE HAND-OFF)
 (FLAGS NDESCBIT) (ACTION SN-TRAY-PROP-F)>


;"The relief line: people could move a parcel without requesting a train."

<ROOM SN-SERVICE-LAUNCH (IN ROOMS) (DESC "Service Brake Gallery") (FLAGS RLANDBIT ONBIT)
 (NORTH TO SN-BUNK) (WEST TO SN-SERVICE-WARM) (EAST TO SN-SERVICE-TRENCH)
 (ACTION SN-SERVICE-LAUNCH-F)>

<ROOM SN-SERVICE-WARM (IN ROOMS) (DESC "Linen and Warming Room") (FLAGS RLANDBIT ONBIT)
 (EAST TO SN-SERVICE-LAUNCH)
 (LDESC "A steam pipe widens here into a cast-iron warming hob. In the folds of the shelf liner someone has left a blue thread. An old work card reads: HEAT THE BRICK FIRST. SLIP THE FLANNEL ON LAST. The gallery is east.")>

<ROOM SN-SERVICE-TRENCH (IN ROOMS) (DESC "Echo Trench") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-SERVICE-LAUNCH) (EAST TO SN-SERVICE-RECEIVE)
 (LDESC "The low rail passes a slit in the wall, so straight that you could draw the other room on the end of a pencil. A spring drags a pointer across a travel board. The gallery is west and the Warm Receiving Bay is east.")>

<ROOM SN-SERVICE-RECEIVE (IN ROOMS) (DESC "Warm Receiving Bay") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-SERVICE-TRENCH) (NORTH TO SN-TRAY)
 (ACTION SN-SERVICE-RECEIVE-F)>

<OBJECT SN-SERVICE-SLED (IN SN-SERVICE-LAUNCH) (DESC "relief sled")
 (SYNONYM SLED TROLLEY CART) (ADJECTIVE RELIEF LOW)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT)
 (ACTION SN-SERVICE-SLED-F)>

<OBJECT SN-SERVICE-LEVER (IN SN-SERVICE-LAUNCH) (DESC "service brake lever")
 (SYNONYM LEVER BRAKE RELEASE) (ADJECTIVE SERVICE BRAKE)
 (FLAGS NDESCBIT) (ACTION SN-SERVICE-LEVER-F)>

<OBJECT SN-WARM-HOB (IN SN-SERVICE-WARM) (DESC "warming hob")
 (SYNONYM HOB PIPE SHELF) (ADJECTIVE WARMING STEAM HOT)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-WARM-HOB-F)>

<OBJECT SN-WARM-BRICK (IN SN-SERVICE-WARM) (DESC "wicker-footed brick")
 (SYNONYM BRICK WARMER) (ADJECTIVE WICKER-FOOTED WARM HEATING)
 (FLAGS TAKEBIT) (FDESC "A brick with wicker feet sits on the shelf liner.")
 (ACTION SN-WARM-BRICK-F)>

<OBJECT SN-WARM-SLEEVE (IN SN-SERVICE-WARM) (DESC "flannel sleeve")
 (SYNONYM SLEEVE FLANNEL POUCH) (ADJECTIVE FLANNEL RED)
 (FLAGS TAKEBIT CONTBIT OPENBIT SEARCHBIT)
 (FDESC "A red flannel sleeve hangs from a nail.")
 (ACTION SN-WARM-SLEEVE-F)>

<OBJECT SN-SERVICE-BOARD (IN SN-SERVICE-TRENCH) (DESC "travel board")
 (SYNONYM BOARD POINTER INDICATOR) (ADJECTIVE TRAVEL)
 (FLAGS NDESCBIT READBIT) (ACTION SN-SERVICE-BOARD-F)>

<OBJECT SN-SERVICE-BUFFER (IN SN-SERVICE-RECEIVE) (DESC "leather buffer")
 (SYNONYM BUFFER CATCH PAD) (ADJECTIVE LEATHER)
 (FLAGS NDESCBIT) (ACTION SN-SERVICE-BUFFER-F)>

<OBJECT SN-SERVICE-CHAIN (IN SN-SERVICE-RECEIVE) (DESC "return chain")
 (SYNONYM CHAIN CORD LOOP) (ADJECTIVE RETURN)
 (FLAGS NDESCBIT) (ACTION SN-SERVICE-CHAIN-F)>

<OBJECT SN-SERVICE-BENCH (IN SN-SERVICE-RECEIVE) (DESC "receiving bench")
 (SYNONYM BENCH SEAT) (ADJECTIVE RECEIVING LOW)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-SERVICE-BENCH-F)>


;"Records and witnesses"

<ROOM SN-LEDGER (IN ROOMS) (DESC "Transfer Archive") (FLAGS RLANDBIT ONBIT)
 (LDESC "Laminated sheets click gently against each other in a rack. The double ledger is too wide to sit open without spanning both slots. Ways lead west to Date Press, south to Noise Baffle, southwest to Bogies on Blocks and east to Recorder's Alcove.")
 (WEST TO SN-STAMP)
 (SOUTH TO SN-BAFFLE)
 (SW TO SN-BOGIE)
 (EAST TO SN-MIC)>

<OBJECT SN-LEDGER-PROP (IN SN-LEDGER) (DESC "double ledger")
 (SYNONYM LEDGER BOOK REGISTER) (ADJECTIVE DOUBLE)
 (FLAGS NDESCBIT READBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-LEDGER-PROP-F)>

<ROOM SN-STAMP (IN ROOMS) (DESC "Date Press") (FLAGS RLANDBIT ONBIT)
 (LDESC "The yellow floor is streaked with faded ink. A date stamp overhangs a card-sized recess in the press bed. Ways lead east to Transfer Archive, north to Shelf of Cancelled Calls and west to Freight Office.")
 (EAST TO SN-LEDGER)
 (NORTH TO SN-DRAWER)
 (WEST TO SN-DOCKET)>

<OBJECT SN-STAMP-PROP (IN SN-STAMP) (DESC "date stamp")
 (SYNONYM STAMP PRESS INK BED) (ADJECTIVE DATE PIVOTING PRESS)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-STAMP-PROP-F)>

<ROOM SN-DRAWER (IN ROOMS) (DESC "Shelf of Cancelled Calls") (FLAGS RLANDBIT ONBIT)
 (LDESC "Rows of curled card crowd a slot marked CLOSED. The brass catch has a thumbprint worn into it. Ways lead south to Date Press and east to Model Cabinet.")
 (SOUTH TO SN-STAMP)
 (EAST TO SN-RAILMAP)>

<OBJECT SN-DRAWER-PROP (IN SN-DRAWER) (DESC "call ticket")
 (SYNONYM TICKET CALL CARD) (ADJECTIVE CALL BLUE CANCELLED)
 (FLAGS READBIT TAKEBIT TRYTAKEBIT) (FDESC "An unfinished blue call ticket is caught by its flap.")
 (ACTION SN-DRAWER-PROP-F)>

<ROOM SN-RAILMAP (IN ROOMS) (DESC "Model Cabinet") (FLAGS RLANDBIT ONBIT)
 (LDESC "A scale rail map curves across the cabinet like a river. The only straight line crosses the arrival berth. Ways lead west to Shelf of Cancelled Calls, east to Appeals Table and north to Heater Manifold.")
 (WEST TO SN-DRAWER)
 (EAST TO SN-CHAIRS)
 (NORTH TO SN-RADIANT)>

<OBJECT SN-RAILMAP-PROP (IN SN-RAILMAP) (DESC "rail map")
 (SYNONYM MAP MODEL DIAGRAM) (ADJECTIVE RAIL)
 (FLAGS NDESCBIT) (ACTION SN-RAILMAP-PROP-F)>

<ROOM SN-CHAIRS (IN ROOMS) (DESC "Appeals Table") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two uneven holes have been drilled in the back of a hearing bench. The near end bends where a nameplate used to be attached. Ways lead west to Model Cabinet and south to Recorder's Alcove.")
 (WEST TO SN-RAILMAP)
 (SOUTH TO SN-MIC)>

<OBJECT SN-CHAIRS-PROP (IN SN-CHAIRS) (DESC "appeal bench")
 (SYNONYM BENCH SEAT HEARING) (ADJECTIVE APPEAL)
 (FLAGS NDESCBIT) (ACTION SN-CHAIRS-PROP-F)>

<ROOM SN-MIC (IN ROOMS) (DESC "Recorder's Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "A padded alcove muffles the rest of the archive. A voice tube bends toward a wax catch tray. Ways lead north to Appeals Table, east to Exhibit Shelf and west to Transfer Archive.")
 (NORTH TO SN-CHAIRS)
 (EAST TO SN-TAGS)
 (WEST TO SN-LEDGER)>

<OBJECT SN-MIC-PROP (IN SN-MIC) (DESC "voice tube")
 (SYNONYM TUBE VOICE RECORDING) (ADJECTIVE VOICE)
 (FLAGS NDESCBIT) (ACTION SN-MIC-PROP-F)>

<ROOM SN-TAGS (IN ROOMS) (DESC "Exhibit Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "The shelves are made of a warm composite that retains pencil marks. A blue exhibit tag hangs upside down from the tallest box. Ways lead west to Recorder's Alcove and south to Appeals Desk.")
 (WEST TO SN-MIC)
 (SOUTH TO SN-REGISTER)>

<OBJECT SN-TAGS-PROP (IN SN-TAGS) (DESC "exhibit tag")
 (SYNONYM TAG TICKET) (ADJECTIVE EXHIBIT)
 (FLAGS NDESCBIT READBIT) (ACTION SN-TAGS-PROP-F)>

<ROOM SN-REGISTER (IN ROOMS) (DESC "Appeals Desk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The work lamp has been taken away but left its outline on the bench. A brass identity wheel is still fitted to the record slot. Ways lead north to Exhibit Shelf, west to Porter's Hatch and east to Old Call Box. An old return stair goes down to Footstep Passage.")
 (NORTH TO SN-TAGS)
 (WEST TO SN-TRAY)
 (EAST TO SN-RING)
 (DOWN TO SN-CLAIM-FOOT)>

<OBJECT SN-REGISTER-PROP (IN SN-REGISTER) (DESC "identity wheel")
 (SYNONYM WHEEL IDENTITY REGISTER) (ADJECTIVE IDENTITY)
 (FLAGS NDESCBIT) (ACTION SN-REGISTER-PROP-F)>


;"The claim rooms: keep the ticket and keep the names."

<ROOM SN-CLAIM-SCALE (IN ROOMS) (DESC "Two-Pan Vestibule") (FLAGS RLANDBIT ONBIT)
 (DOWN TO SN-DOCKET) (NORTH TO SN-CLAIM-GALLERY) (EAST TO SN-CLAIM-BENCH)
 (LDESC "Two shallow pans hang over circles the frost has not quite filled in. The left pan is big enough for a person's knees. A stair goes down to Freight Office. The Receipt Gallery is north and an oil bench is east.")>

<OBJECT SN-CLAIM-PAN (IN SN-CLAIM-SCALE) (DESC "low scale pan")
 (SYNONYM PAN SCALE CIRCLE) (ADJECTIVE LOW SCALE LEFT)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-CLAIM-PAN-F)>

<ROOM SN-CLAIM-BENCH (IN ROOMS) (DESC "Oil Bench") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CLAIM-SCALE) (EAST TO SN-CLAIM-HOOK) (NORTH TO SN-CLAIM-OFFICE)
 (LDESC "A felt blotter sits on a bench that smells like the inside of a tool bag. The white side of the felt is nearly black except at one small rectangle. The vestibule is west, Brass Hook Bay is east and the Claim Window is north.")>

<OBJECT SN-CLAIM-BLOTTER (IN SN-CLAIM-BENCH) (DESC "felt blotter")
 (SYNONYM BLOTTER PAD FELT RECTANGLE) (ADJECTIVE FELT WHITE OIL)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-CLAIM-BLOTTER-F)>

<ROOM SN-CLAIM-HOOK (IN ROOMS) (DESC "Brass Hook Bay") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CLAIM-BENCH) (NORTH TO SN-CLAIM-FOOT)
 (LDESC "A rail hangs empty except for one brass hook. The wall behind it has been rubbed nearly clean in the shape of a pocket. The oil bench is west; Footstep Passage is north.")>

<OBJECT SN-CLAIM-HOOK-PROP (IN SN-CLAIM-HOOK) (DESC "brass hook")
 (SYNONYM HOOK RAIL) (ADJECTIVE BRASS)
 (FLAGS NDESCBIT) (ACTION SN-CLAIM-HOOK-PROP-F)>

<OBJECT SN-CLAIM-TAG (IN SN-CLAIM-HOOK) (DESC "heel tag")
 (SYNONYM TAG TOKEN) (ADJECTIVE HEEL BRASS)
 (FLAGS TAKEBIT READBIT INVISIBLE) (ACTION SN-CLAIM-TAG-F)>

<ROOM SN-CLAIM-GALLERY (IN ROOMS) (DESC "Receipt Gallery") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-CLAIM-SCALE) (EAST TO SN-CLAIM-OFFICE)
 (LDESC "Only the backs of the receipt frames face you. It looks like somebody turned them round to read the writing through the paper. The vestibule is south and the Claim Window is east.")>

<OBJECT SN-CLAIM-RECEIPT (IN SN-CLAIM-GALLERY) (DESC "split receipt")
 (SYNONYM RECEIPT FRAME PAPER) (ADJECTIVE SPLIT)
 (FLAGS NDESCBIT READBIT) (ACTION SN-CLAIM-RECEIPT-F)>

<ROOM SN-CLAIM-OFFICE (IN ROOMS) (DESC "Claim Window") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CLAIM-GALLERY) (SOUTH TO SN-CLAIM-BENCH) (EAST TO SN-CLAIM-FOOT)
 (ACTION SN-CLAIM-OFFICE-F)>

<OBJECT SN-CLAIM-PORTER (IN SN-CLAIM-OFFICE) (DESC "Venn")
 (SYNONYM VENN PORTER KEEPER CLERK) (ADJECTIVE NIGHT CLAIM)
 (FLAGS ACTORBIT INVISIBLE) (DESCFCN SN-VENN-DESC) (ACTION SN-CLAIM-PORTER-F)>

<OBJECT SN-CLAIM-CUBBY (IN SN-CLAIM-OFFICE) (DESC "claim cubby")
 (SYNONYM CUBBY FILE POCKET) (ADJECTIVE CLAIM LOW)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-CLAIM-CUBBY-F)>

<ROOM SN-CLAIM-FOOT (IN ROOMS) (DESC "Footstep Passage") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CLAIM-OFFICE) (SOUTH TO SN-CLAIM-HOOK) (UP TO SN-REGISTER)
 (LDESC "The floor peels back into a shallow step where the feet were meant to slow down before someone took a weight from them. A footplate lies across the worn patch. The Claim Window is west, Brass Hook Bay is south, and a narrow stair runs up to Appeals Desk.")>

<OBJECT SN-CLAIM-STEP (IN SN-CLAIM-FOOT) (DESC "wooden footplate")
 (SYNONYM FOOTPLATE STEP BOARD) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (ACTION SN-CLAIM-STEP-F)>


;"Water, heat, and the practical cost of a stop"

<ROOM SN-RADIANT (IN ROOMS) (DESC "Heater Manifold") (FLAGS RLANDBIT ONBIT)
 (LDESC "Warmth reaches you in uneven waves. The narrow heater manifold has a notch for an older, larger supply pipe. Ways lead east to Runoff Walk, north to Heater Sump and south to Model Cabinet.")
 (EAST TO SN-SALT)
 (NORTH TO SN-DRAINPLUG)
 (SOUTH TO SN-RAILMAP)>

<OBJECT SN-RADIANT-PROP (IN SN-RADIANT) (DESC "heater manifold")
 (SYNONYM MANIFOLD HEATER PIPE) (ADJECTIVE HEATER)
 (FLAGS NDESCBIT) (ACTION SN-RADIANT-PROP-F)>

<ROOM SN-SALT (IN ROOMS) (DESC "Runoff Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Sheets of ice stack against the curve of a retaining wall. A scoop of blue grit rests on its lip. Ways lead west to Heater Manifold and south to Warming Screen. A lower plate runs down to the cisterns when the water is out of the way.")
 (WEST TO SN-RADIANT)
 (SOUTH TO SN-LOUVER)
 (DOWN TO SN-CISTERN-BRIDGE IF SN-CISTERN-DRAINED ELSE "Water covers the bottom plate. Try the dry ladder from Heater Sump.")>

<OBJECT SN-SALT-PROP (IN SN-SALT) (DESC "blue scoop")
 (SYNONYM SCOOP SALT GRIT) (ADJECTIVE BLUE)
 (FLAGS NDESCBIT) (ACTION SN-SALT-PROP-F)>

<ROOM SN-LOUVER (IN ROOMS) (DESC "Warming Screen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Shallow horizontal blades make the whole room breathe. A room louver is still tied shut with a bit of plastic packing. Ways lead north to Runoff Walk and west to Thermal Inspection Bay.")
 (NORTH TO SN-SALT)
 (WEST TO SN-HEAT)>

<OBJECT SN-LOUVER-PROP (IN SN-LOUVER) (DESC "room louver")
 (SYNONYM LOUVER VENT BLADE) (ADJECTIVE ROOM)
 (FLAGS NDESCBIT) (ACTION SN-LOUVER-PROP-F)>

<ROOM SN-HEAT (IN ROOMS) (DESC "Thermal Inspection Bay") (FLAGS RLANDBIT ONBIT)
 (LDESC "The temperature feels like stepping from rain into sun. A thermal mirror faces the wall instead of the path. Ways lead east to Warming Screen, south to Emergency Linen Store and west to Low Water Cut.")
 (EAST TO SN-LOUVER)
 (SOUTH TO SN-ROLL)
 (WEST TO SN-BYPASS)>

<OBJECT SN-HEAT-PROP (IN SN-HEAT) (DESC "thermal mirror")
 (SYNONYM MIRROR REFLECTOR GLASS) (ADJECTIVE THERMAL)
 (FLAGS NDESCBIT) (ACTION SN-HEAT-PROP-F)>

<ROOM SN-ROLL (IN ROOMS) (DESC "Emergency Linen Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "Coarse blankets lean at an angle against a narrow cabinet. A blanket roll has one end stitched in a bright red seam. Ways lead north to Thermal Inspection Bay and east to Wash Closet.")
 (NORTH TO SN-HEAT)
 (EAST TO SN-SOCKS)>

<OBJECT SN-ROLL-PROP (IN SN-ROLL) (DESC "blanket roll")
 (SYNONYM ROLL BLANKET LINEN) (ADJECTIVE BLANKET)
 (FLAGS NDESCBIT) (ACTION SN-ROLL-PROP-F)>

<ROOM SN-SOCKS (IN ROOMS) (DESC "Wash Closet") (FLAGS RLANDBIT ONBIT)
 (LDESC "Cold water hisses up a thin riser. A netted drying sock has been pinned squarely over the drip trough. Ways lead west to Emergency Linen Store and east to First Aid Wash.")
 (WEST TO SN-ROLL)
 (EAST TO SN-BASIN)>

<OBJECT SN-SOCKS-PROP (IN SN-SOCKS) (DESC "drying sock")
 (SYNONYM SOCK NET WOOL) (ADJECTIVE DRYING)
 (FLAGS NDESCBIT) (ACTION SN-SOCKS-PROP-F)>

<ROOM SN-BASIN (IN ROOMS) (DESC "First Aid Wash") (FLAGS RLANDBIT ONBIT)
 (LDESC "A small wash basin is locked into a metal frame. The handle turns without disturbing the basin's silent contents. Ways lead west to Wash Closet, south to Low Water Cut and north to Old Call Box.")
 (WEST TO SN-SOCKS)
 (SOUTH TO SN-BYPASS)
 (NORTH TO SN-RING)>

<OBJECT SN-BASIN-PROP (IN SN-BASIN) (DESC "wash basin")
 (SYNONYM BASIN BOWL SINK) (ADJECTIVE WASH)
 (FLAGS NDESCBIT) (ACTION SN-BASIN-PROP-F)>

<ROOM SN-BYPASS (IN ROOMS) (DESC "Low Water Cut") (FLAGS RLANDBIT ONBIT)
 (LDESC "You can cross here without stepping on metal. A low bypass hatch shakes softly above the meltwater channel. Ways lead north to First Aid Wash, east to Thermal Inspection Bay and northwest to Freight Ramp.")
 (NORTH TO SN-BASIN)
 (EAST TO SN-HEAT)
 (NW TO SN-RAMP IF SN-BYPASS-OPEN ELSE "The bypass hatch is still shut. You can lift it from the Low Water Cut.")>

<OBJECT SN-BYPASS-PROP (IN SN-BYPASS) (DESC "bypass hatch")
 (SYNONYM HATCH TRAP DOOR) (ADJECTIVE BYPASS)
 (FLAGS NDESCBIT) (ACTION SN-BYPASS-PROP-F)>


;"Messages past the fault"

<ROOM SN-RING (IN ROOMS) (DESC "Old Call Box") (FLAGS RLANDBIT ONBIT)
 (LDESC "Gobbet-shaped deposits of solder sit above the old window. The signal handle points toward the tunnel instead of the room. Ways lead north to Double-Route Box, west to Appeals Desk and south to First Aid Wash.")
 (NORTH TO SN-PANEL)
 (WEST TO SN-REGISTER)
 (SOUTH TO SN-BASIN) (GLOBAL SN-CALL-STOP SN-CALL-PASSENGERS)
 (ACTION SN-RING-F)>

<OBJECT SN-RING-PROP (IN SN-RING) (DESC "signal handle")
 (SYNONYM HANDLE CALL SWITCH) (ADJECTIVE SIGNAL)
 (FLAGS NDESCBIT) (ACTION SN-RING-PROP-F)>

;"A voice on the live wire, not a body standing beside the player."
<OBJECT SN-NELLA-VOICE (IN SN-RING) (DESC "Nella's voice")
 (SYNONYM NELLA DRIVER VOICE) (ADJECTIVE NELLA VALE)
 (FLAGS NDESCBIT ACTORBIT INVISIBLE) (ACTION SN-NELLA-VOICE-F)>

<OBJECT SN-CALL-STOP (IN LOCAL-GLOBALS) (DESC "cancelled stop")
 (SYNONYM STOP BERTH) (ADJECTIVE CANCELLED) (FLAGS NDESCBIT)>

<OBJECT SN-CALL-PASSENGERS (IN LOCAL-GLOBALS) (DESC "passengers")
 (SYNONYM PASSENGERS CHILD) (FLAGS NDESCBIT)>

<ROOM SN-PANEL (IN ROOMS) (DESC "Double-Route Box") (FLAGS RLANDBIT ONBIT)
 (LDESC "A line of pencil corrections crosses a panel large enough to be read from the doorway. One blue plug fits the wrong socket. Ways lead south to Old Call Box, east to Pitched Glass and west to Second Shift Window.")
 (SOUTH TO SN-RING)
 (EAST TO SN-CRYSTAL)
 (WEST TO SN-WINDOW)>

<OBJECT SN-PANEL-PROP (IN SN-PANEL) (DESC "blue plug")
 (SYNONYM PLUG BLUE CONNECTOR) (ADJECTIVE BLUE)
 (FLAGS NDESCBIT) (ACTION SN-PANEL-PROP-F)>

<ROOM SN-CRYSTAL (IN ROOMS) (DESC "Pitched Glass") (FLAGS RLANDBIT ONBIT)
 (LDESC "One row of overhead glass has a different colour from the rest. A small glass resonator rattles its copper frame. Ways lead west to Double-Route Box, south to Recorder Walk and east to Marker Rail.")
 (WEST TO SN-PANEL)
 (SOUTH TO SN-REWIND)
 (EAST TO SN-CODING)>

<OBJECT SN-CRYSTAL-PROP (IN SN-CRYSTAL) (DESC "glass resonator")
 (SYNONYM RESONATOR GLASS CRYSTAL) (ADJECTIVE GLASS)
 (FLAGS NDESCBIT) (ACTION SN-CRYSTAL-PROP-F)>

<ROOM SN-REWIND (IN ROOMS) (DESC "Recorder Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "A thin motor turns just enough to turn another motor, without carrying anything along. Its loop roller has a shiny band down the centre. Ways lead north to Pitched Glass and east to Voice Duct.")
 (NORTH TO SN-CRYSTAL)
 (EAST TO SN-DUCK)>

<OBJECT SN-REWIND-PROP (IN SN-REWIND) (DESC "loop roller")
 (SYNONYM ROLLER SPINDLE LOOP) (ADJECTIVE LOOP)
 (FLAGS NDESCBIT) (ACTION SN-REWIND-PROP-F)>

<ROOM SN-DUCK (IN ROOMS) (DESC "Voice Duct") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bend in the voice passage is too shallow to quiet a cough. A mouthpiece holds a ribbon of coarse red cloth. Ways lead west to Recorder Walk and north to Marker Rail.")
 (WEST TO SN-REWIND)
 (NORTH TO SN-CODING)>

<OBJECT SN-DUCK-PROP (IN SN-DUCK) (DESC "red mouthpiece")
 (SYNONYM MOUTHPIECE MOUTH TUBE) (ADJECTIVE RED)
 (FLAGS NDESCBIT) (ACTION SN-DUCK-PROP-F)>

<ROOM SN-CODING (IN ROOMS) (DESC "Marker Rail") (FLAGS RLANDBIT ONBIT)
 (LDESC "Three short strips of steel step up to the far wall. A coded marker shivers, humming only if something else does. Ways lead south to Voice Duct, east to Change Pocket and west to Pitched Glass.")
 (SOUTH TO SN-DUCK)
 (EAST TO SN-BOXED)
 (WEST TO SN-CRYSTAL)>

<OBJECT SN-CODING-PROP (IN SN-CODING) (DESC "coded marker")
 (SYNONYM MARKER STRIP CODE) (ADJECTIVE CODED)
 (FLAGS NDESCBIT READBIT) (ACTION SN-CODING-PROP-F)>

<ROOM SN-BOXED (IN ROOMS) (DESC "Change Pocket") (FLAGS RLANDBIT ONBIT)
 (LDESC "Rows of coin marks speckle a dark shelf. A station coin is jammed in a loop of conductor under the record slot. Ways lead west to Marker Rail and south to Old Signal Room.")
 (WEST TO SN-CODING)
 (SOUTH TO SN-CURRENT)>

<OBJECT SN-BOXED-PROP (IN SN-BOXED) (DESC "station coin")
 (SYNONYM COIN CHANGE METAL) (ADJECTIVE STATION)
 (FLAGS NDESCBIT) (ACTION SN-BOXED-PROP-F)>

<ROOM SN-CURRENT (IN ROOMS) (DESC "Old Signal Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "A big dial runs one gentle inch every time the platform bell sounds. An insulated answer key is set outside its influence. Ways lead north to Change Pocket, south to Upper Return and east to Above the Old Berth. A narrow stair rises to the upper pane.")
 (NORTH TO SN-BOXED)
 (SOUTH TO SN-BOOTMARKS)
 (EAST TO SN-VIEW)
 (UP TO SN-GOODBYE-PANE)>

<OBJECT SN-CURRENT-PROP (IN SN-CURRENT) (DESC "answer key")
 (SYNONYM KEY ANSWER CONTACT) (ADJECTIVE ANSWER)
 (FLAGS NDESCBIT) (ACTION SN-CURRENT-PROP-F)>


;"The staff half of the station"

<ROOM SN-WINDOW (IN ROOMS) (DESC "Second Shift Window") (FLAGS RLANDBIT ONBIT)
 (ACTION SN-WINDOW-F)
 (LDESC "A blind leaves a narrow slot where lamplight ought to show. The window catch looks as if it has been greased with tea. Ways lead south to Staff Room, north to Relief Nook, east to Double-Route Box and west to Relief Desk. Three little stairs go up to Coat Landing.")
 (SOUTH TO STAFF-ROOM)
 (NORTH TO SN-STOOL)
 (EAST TO SN-PANEL)
 (WEST TO SN-DRAWER2)
 (UP TO SN-GOODBYE-LANDING)>

<OBJECT SN-WINDOW-PROP (IN SN-WINDOW) (DESC "window catch")
 (SYNONYM CATCH WINDOW BLIND) (ADJECTIVE WINDOW)
 (FLAGS NDESCBIT) (ACTION SN-WINDOW-PROP-F)>

<ROOM SN-STOOL (IN ROOMS) (DESC "Relief Nook") (FLAGS RLANDBIT ONBIT)
 (LDESC "The floor is marked by the slow orbit of a worn stool. A book rest has been built into the rim at the right height for a child. Ways lead south to Second Shift Window, west to Uniform Cupboard and northeast to Footbridge Seat.")
 (SOUTH TO SN-WINDOW)
 (WEST TO SN-BADGE)
 (NE TO SN-STEPSLIP)>

<OBJECT SN-STOOL-PROP (IN SN-STOOL) (DESC "rotating stool")
 (SYNONYM STOOL CHAIR SEAT) (ADJECTIVE ROTATING)
 (FLAGS NDESCBIT) (ACTION SN-STOOL-PROP-F)>

<ROOM SN-BADGE (IN ROOMS) (DESC "Uniform Cupboard") (FLAGS RLANDBIT ONBIT)
 (LDESC "In the stale air old cloth has the smell of a warm bus. A relief badge is pinned to the left strap of a hanger. Ways lead east to Relief Nook and north to Rest Alcove.")
 (EAST TO SN-STOOL)
 (NORTH TO SN-BED)>

<OBJECT SN-BADGE-PROP (IN SN-BADGE) (DESC "relief badge")
 (SYNONYM BADGE PIN RELIEF) (ADJECTIVE RELIEF)
 (FLAGS NDESCBIT READBIT) (ACTION SN-BADGE-PROP-F)>

<ROOM SN-BED (IN ROOMS) (DESC "Rest Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is a folded bed that takes up nearly the whole wall. One linen strap keeps it from lowering all the way down. Ways lead south to Uniform Cupboard, east to Relief Desk and north to Upper Return.")
 (SOUTH TO SN-BADGE)
 (EAST TO SN-DRAWER2)
 (NORTH TO SN-BOOTMARKS)>

<OBJECT SN-BED-PROP (IN SN-BED) (DESC "linen strap")
 (SYNONYM STRAP LINEN BELT) (ADJECTIVE LINEN)
 (FLAGS NDESCBIT) (ACTION SN-BED-PROP-F)>

<ROOM SN-DRAWER2 (IN ROOMS) (DESC "Relief Desk") (FLAGS RLANDBIT ONBIT)
 (LDESC "An edge of glass overhangs a desk with one corner worn hollow. The glass covers a shift tally. Ways lead west to Rest Alcove, north to Back Office Kitchen and east to Second Shift Window.")
 (WEST TO SN-BED)
 (NORTH TO SN-TRAY2)
 (EAST TO SN-WINDOW)>

<OBJECT SN-DRAWER2-PROP (IN SN-DRAWER2) (DESC "shift tally")
 (SYNONYM TALLY ROSTER SCHEDULE) (ADJECTIVE SHIFT)
 (FLAGS NDESCBIT READBIT) (ACTION SN-DRAWER2-PROP-F)>

<ROOM SN-TRAY2 (IN ROOMS) (DESC "Back Office Kitchen") (FLAGS RLANDBIT ONBIT)
 (LDESC "The room smells of a hotplate long since unplugged. A small milk jug is inverted to dry over an enamel tray. Ways lead south to Relief Desk and west to Upper Wash. A painted stair goes up to the glazing rooms.")
 (SOUTH TO SN-DRAWER2)
 (WEST TO SN-WATERCASE)
 (UP TO SN-GLASS-LANDING)>

<OBJECT SN-TRAY2-PROP (IN SN-TRAY2) (DESC "milk jug")
 (SYNONYM JUG MILK PITCHER) (ADJECTIVE MILK)
 (FLAGS NDESCBIT) (ACTION SN-TRAY2-PROP-F)>

<ROOM SN-WATERCASE (IN ROOMS) (DESC "Upper Wash") (FLAGS RLANDBIT ONBIT)
 (LDESC "A long low shelf supports an old insulated bottle with a bare copper lid. Water beads on it without ever running down. Ways lead east to Back Office Kitchen and north to Footbridge Seat.")
 (EAST TO SN-TRAY2)
 (NORTH TO SN-STEPSLIP)>

<OBJECT SN-WATERCASE-PROP (IN SN-WATERCASE) (DESC "insulated bottle")
 (SYNONYM BOTTLE FLASK LID) (ADJECTIVE INSULATED)
 (FLAGS NDESCBIT) (ACTION SN-WATERCASE-PROP-F)>

<ROOM SN-STEPSLIP (IN ROOMS) (DESC "Footbridge Seat") (FLAGS RLANDBIT ONBIT)
 (LDESC "The landing has a low wooden seat where the stair changes direction. A brass footboard holds it clear of the stone. Ways lead south to Upper Wash, west to Watch Platform and southwest to Relief Nook.")
 (SOUTH TO SN-WATERCASE)
 (WEST TO SN-CHECKCOAT)
 (SW TO SN-STOOL)>

<OBJECT SN-STEPSLIP-PROP (IN SN-STEPSLIP) (DESC "brass footboard")
 (SYNONYM FOOTBOARD SEAT STEP) (ADJECTIVE BRASS)
 (FLAGS NDESCBIT) (ACTION SN-STEPSLIP-PROP-F)>

<ROOM SN-CHECKCOAT (IN ROOMS) (DESC "Watch Platform") (FLAGS RLANDBIT ONBIT)
 (LDESC "Steam rolls up into the footbridge from the mouth of the old shaft. A watch plate in the sill bears an unlit amber lamp. Ways lead east to Footbridge Seat, south to Above the Old Berth and west to Transfer Desk. A narrow gate to the southwest leads into the glazing rooms.")
 (EAST TO SN-STEPSLIP)
 (SOUTH TO SN-VIEW)
 (WEST TO SN-SLIPKEEPER)
 (SW TO SN-GLASS-TURN IF SN-WEDGE-SEATED ELSE "The side gate is held by its spring. There is another stair up from the kitchen.")>

<OBJECT SN-CHECKCOAT-PROP (IN SN-CHECKCOAT) (DESC "watch plate")
 (SYNONYM PLATE LAMP CHECK) (ADJECTIVE WATCH)
 (FLAGS NDESCBIT) (ACTION SN-CHECKCOAT-PROP-F)>


;"Calder's glass round. Her side of each pane is a minute behind yours."

<ROOM SN-GLASS-LANDING (IN ROOMS) (DESC "Glazier's Landing") (FLAGS RLANDBIT ONBIT)
 (DOWN TO SN-TRAY2) (EAST TO SN-GLASS-LOCKER) (NORTH TO SN-GLASS-WATCH)
 (ACTION SN-GLASS-LANDING-F)>

<OBJECT SN-ROUND-CALL (IN SN-GLASS-LANDING) (DESC "work bell")
 (SYNONYM BELL CALL HAMMER) (ADJECTIVE WORK)
 (FLAGS NDESCBIT) (ACTION SN-ROUND-CALL-F)>

<OBJECT SN-CALDER (IN SN-GLASS-LANDING) (DESC "Calder")
 (SYNONYM CALDER FITTER WORKER) (ADJECTIVE RELIEF GLAZING)
 (FLAGS ACTORBIT NDESCBIT INVISIBLE) (ACTION SN-CALDER-F)>

<ROOM SN-GLASS-LOCKER (IN ROOMS) (DESC "Felt Locker") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-GLASS-LANDING) (NORTH TO SN-GLASS-CABINET)
 (LDESC "Rolls of grey felt lean by a low tin. White wires were once sewn into the strips where the wind would lift them. The landing is west and a Bell Cabinet is north.")>

<OBJECT SN-DRAUGHT-TAPE (IN SN-GLASS-LOCKER) (DESC "forked ribbon")
 (SYNONYM RIBBON TAPE THREAD) (ADJECTIVE FORKED FELT)
 (FLAGS TAKEBIT) (FDESC "A grey forked ribbon has been left out on the tin.") (ACTION SN-DRAUGHT-TAPE-F)>

<OBJECT SN-GLASS-FELT (IN SN-GLASS-LOCKER) (DESC "felt rolls")
 (SYNONYM FELT ROLLS) (ADJECTIVE GREY FELT)
 (FLAGS NDESCBIT PLURALBIT) (ACTION SN-GLASS-FELT-F)>

<ROOM SN-GLASS-CABINET (IN ROOMS) (DESC "Bell Cabinet") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-GLASS-LOCKER) (WEST TO SN-GLASS-WATCH) (NORTH TO SN-GLASS-BRIDGE)
 (LDESC "The bell wires end here on a comb of porcelain. Two of the screws have been replaced by milk-bottle tops. West is the Draught Walk, south the Felt Locker and north the Felt Footbridge.")>

<OBJECT SN-BELL-COMB (IN SN-GLASS-CABINET) (DESC "porcelain comb")
 (SYNONYM COMB WIRES SCREWS TOPS) (ADJECTIVE PORCELAIN BELL)
 (FLAGS NDESCBIT) (ACTION SN-BELL-COMB-F)>

<ROOM SN-GLASS-WATCH (IN ROOMS) (DESC "Draught Walk") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-GLASS-LANDING) (EAST TO SN-GLASS-CABINET) (NORTH TO SN-GLASS-PAINT)
 (ACTION SN-GLASS-WATCH-F)>

<OBJECT SN-DRAUGHT-GRILLE (IN SN-GLASS-WATCH) (DESC "test grille")
 (SYNONYM GRILLE FRAME CLIPS) (ADJECTIVE TEST DRAUGHT)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-DRAUGHT-GRILLE-F)>

<ROOM SN-GLASS-PAINT (IN ROOMS) (DESC "Painted Marks") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-GLASS-WATCH) (EAST TO SN-GLASS-BRIDGE) (NE TO SN-GLASS-TURN)
 (LDESC "The people who painted the floor marked the height of a walking stick and then painted a second set of marks for someone much shorter. South is Draught Walk, east the footbridge, northeast the Quiet Crossover.")>

<OBJECT SN-GLASS-PRINT (IN SN-GLASS-PAINT) (DESC "painted line")
 (SYNONYM MARK LINE PAINT STROKE) (ADJECTIVE PAINTED LOWER)
 (FLAGS NDESCBIT READBIT) (ACTION SN-GLASS-PRINT-F)>

<ROOM SN-GLASS-BRIDGE (IN ROOMS) (DESC "Felt Footbridge") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-GLASS-PAINT) (SOUTH TO SN-GLASS-CABINET) (NORTH TO SN-GLASS-TURN)
 (LDESC "Even the rail has felt wrapped around it, with the seam sewn underneath where a small hand would find it. Painted Marks is west, the Bell Cabinet south and the Quiet Crossover north.")>

<OBJECT SN-GLASS-HANDRAIL (IN SN-GLASS-BRIDGE) (DESC "felt handrail")
 (SYNONYM HANDRAIL RAIL SEAM) (ADJECTIVE FELT WRAPPED)
 (FLAGS NDESCBIT) (ACTION SN-GLASS-HANDRAIL-F)>

<OBJECT SN-GLASS-WEDGE (IN SN-GLASS-BRIDGE) (DESC "rubber wedge")
 (SYNONYM WEDGE SHIM STOP) (ADJECTIVE RUBBER BLACK)
 (FLAGS TAKEBIT) (FDESC "A small rubber wedge lies at the end of the handrail.") (ACTION SN-GLASS-WEDGE-F)>

<ROOM SN-GLASS-TURN (IN ROOMS) (DESC "Quiet Crossover") (FLAGS RLANDBIT ONBIT)
 (SW TO SN-GLASS-PAINT) (SOUTH TO SN-GLASS-BRIDGE)
 (NE TO SN-CHECKCOAT IF SN-WEDGE-SEATED ELSE "The tall leaf can fly back across the tread. Set the lower safety notch before taking anyone this way.")
 (ACTION SN-GLASS-TURN-F)>

<OBJECT SN-GLASS-GATE (IN SN-GLASS-TURN) (DESC "swing gate")
 (SYNONYM GATE LEAF DOOR) (ADJECTIVE SWING SPRUNG TALL)
 (FLAGS NDESCBIT DOORBIT) (ACTION SN-GLASS-GATE-F)>

<OBJECT SN-GLASS-NOTCH (IN SN-GLASS-TURN) (DESC "safety notch")
 (SYNONYM NOTCH SLOT RECESS) (ADJECTIVE SAFETY LOWER)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-GLASS-NOTCH-F)>

;"What today's timetable doesn't contain"

<ROOM SN-BOOTMARKS (IN ROOMS) (DESC "Upper Return") (FLAGS RLANDBIT ONBIT)
 (LDESC "The return walk is clear except for a strip of old sheet laid to catch melting snow. A tread sheet still takes the impression of your sole. Ways lead east to Unsent Post, north to Old Signal Room and south to Rest Alcove.")
 (EAST TO SN-MAIL)
 (NORTH TO SN-CURRENT)
 (SOUTH TO SN-BED)>


<ROOM SN-MAIL (IN ROOMS) (DESC "Unsent Post") (FLAGS RLANDBIT ONBIT)
 (LDESC "A short slot above the postal scale is held open with a strip of leather. A return envelope is wedged between it and the wall. Ways lead west to Upper Return, east to Warrant Branch and north to Ice Window.")
 (WEST TO SN-BOOTMARKS)
 (EAST TO SN-SLOT)
 (NORTH TO SN-RISERVIEW)>


<ROOM SN-SLOT (IN ROOMS) (DESC "Warrant Branch") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is fresh white paint where a warrant slot replaced the return window. The slot is carved a little too broadly for a normal ticket. Ways lead west to Unsent Post and north to Glass Timetable.")
 (WEST TO SN-MAIL)
 (NORTH TO SN-FILM)>

<OBJECT SN-SLOT-PROP (IN SN-SLOT) (DESC "warrant slot")
 (SYNONYM SLOT WARRANT WINDOW) (ADJECTIVE WARRANT)
 (FLAGS NDESCBIT) (ACTION SN-SLOT-PROP-F)>

<ROOM SN-FILM (IN ROOMS) (DESC "Glass Timetable") (FLAGS RLANDBIT ONBIT)
 (LDESC "A sheet of translucent glass leans directly against the wall, unstuck along one corner. You can get a finger between it and the paper. Ways lead south to Warrant Branch and west to Old Platform Notch.")
 (SOUTH TO SN-SLOT)
 (WEST TO SN-RIM)>

<OBJECT SN-FILM-PROP (IN SN-FILM) (DESC "timetable glass")
 (SYNONYM GLASS TIMETABLE PANEL) (ADJECTIVE TIMETABLE)
 (FLAGS NDESCBIT) (ACTION SN-FILM-PROP-F)>

<ROOM SN-RIM (IN ROOMS) (DESC "Old Platform Notch") (FLAGS RLANDBIT ONBIT)
 (LDESC "The last stone before the shaft is cut into a rounded hollow. A brass edge rim shines on the fingers of your gloves. Ways lead east to Glass Timetable, north to Counterweight Check and northeast to Above the Old Berth.")
 (EAST TO SN-FILM)
 (NORTH TO SN-CHAINRISE)
 (NE TO SN-VIEW)>


<ROOM SN-CHAINRISE (IN ROOMS) (DESC "Counterweight Check") (FLAGS RLANDBIT ONBIT)
 (LDESC "Loose strands of cable hang above a steel testing box. Its chain fork is the only part that moves under your hand. Ways lead south to Old Platform Notch and east to Ice Window.")
 (SOUTH TO SN-RIM)
 (EAST TO SN-RISERVIEW)>


<ROOM SN-RISERVIEW (IN ROOMS) (DESC "Ice Window") (FLAGS RLANDBIT ONBIT)
 (LDESC "You stand beside clear ice and a strip of polished bench. A bright condensation lens bends the smallest lights into arcs. Ways lead west to Counterweight Check, north to Transfer Desk and south to Unsent Post.")
 (WEST TO SN-CHAINRISE)
 (NORTH TO SN-SLIPKEEPER)
 (SOUTH TO SN-MAIL)>


<ROOM SN-SLIPKEEPER (IN ROOMS) (DESC "Transfer Desk") (FLAGS RLANDBIT ONBIT)
 (LDESC "A heavy wooden shoe backs the desk from the wall. A carbon presser carries a second return receipt beneath the first. Ways lead south to Ice Window, west to Above the Old Berth and east to Watch Platform.")
 (SOUTH TO SN-RISERVIEW)
 (WEST TO SN-VIEW)
 (EAST TO SN-CHECKCOAT)>


<ROOM SN-VIEW (IN ROOMS) (DESC "Above the Old Berth") (FLAGS RLANDBIT ONBIT)
 (LDESC "The sound of the working station rises and falls beneath you, without a trace of train noise. A handrail tablet faces the empty siding. Ways lead east to Transfer Desk, west to Old Signal Room, north to Watch Platform and southwest to Old Platform Notch.")
 (EAST TO SN-SLIPKEEPER)
 (WEST TO SN-CURRENT)
 (NORTH TO SN-CHECKCOAT)
 (SW TO SN-RIM)>


;"Ordinary meltwater keeps its own time."
; Keep new exit destinations before their fixtures: the Zork I exit format stores room IDs in one byte.

<ROOM SN-CISTERN-LANDING (IN ROOMS) (DESC "Warm Pipe Landing") (FLAGS RLANDBIT ONBIT)
 (UP TO SN-DRAINPLUG) (NORTH TO SN-CISTERN-INLET) (EAST TO SN-CISTERN-MARKS)
 (LDESC "A fat copper drum takes the ladder's bottom rung out of the cold. Near your shoe a thin rail slopes in the same direction as the running water. The ladder goes up to Heater Sump; Inlet Walk is north and the Tally Cavity east.")>

<ROOM SN-CISTERN-INLET (IN ROOMS) (DESC "Inlet Walk") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-CISTERN-LANDING) (NORTH TO SN-CISTERN-LIP) (EAST TO SN-CISTERN-GAUGE)
 (ACTION SN-CISTERN-INLET-F)>

<ROOM SN-CISTERN-LIP (IN ROOMS) (DESC "Spill Lip") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-CISTERN-INLET) (EAST TO SN-CISTERN-NET-ROOM)
 (ACTION SN-CISTERN-LIP-F)>

<ROOM SN-CISTERN-MARKS (IN ROOMS) (DESC "Tally Cavity") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CISTERN-LANDING) (NORTH TO SN-CISTERN-GAUGE) (EAST TO SN-CISTERN-BRIDGE)
 (LDESC "The little tunnel runs behind an old tally plate. Only half the writing faces the person who can reach it. The landing is west, Gauge Cut north and Skin Bridge east.")>

<ROOM SN-CISTERN-GAUGE (IN ROOMS) (DESC "Gauge Cut") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CISTERN-INLET) (SOUTH TO SN-CISTERN-MARKS) (EAST TO SN-CISTERN-STEPS) (NORTH TO SN-CISTERN-NET-ROOM)
 (LDESC "A test tap sticks out from a round brown ring on the wall. Whoever drew the ring has left the bottom of it open. Inlet Walk is west, the Tally Cavity south, the Tide Steps east and Recovery Net north.")>

<ROOM SN-CISTERN-BRIDGE (IN ROOMS) (DESC "Skin Bridge") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CISTERN-MARKS) (NORTH TO SN-CISTERN-STEPS)
 (UP TO SN-SALT IF SN-CISTERN-DRAINED ELSE "Grey water covers the plate's upper edge. Leave it until the drain is running.")
 (ACTION SN-CISTERN-BRIDGE-F)>

<ROOM SN-CISTERN-STEPS (IN ROOMS) (DESC "Tide Steps") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CISTERN-GAUGE) (SOUTH TO SN-CISTERN-BRIDGE) (NORTH TO SN-CISTERN-TRAP)
 (LDESC "The stone steps go past a row of pegs. The lowest peg has been tied in twice, as if someone expected a little hand to pull on it. Gauge Cut is west, Skin Bridge south and the Trap Room north.")>

<ROOM SN-CISTERN-NET-ROOM (IN ROOMS) (DESC "Recovery Net") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CISTERN-LIP) (SOUTH TO SN-CISTERN-GAUGE) (EAST TO SN-CISTERN-TRAP)
 (ACTION SN-CISTERN-NET-ROOM-F)>

<ROOM SN-CISTERN-TRAP (IN ROOMS) (DESC "Trap Room") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CISTERN-NET-ROOM) (SOUTH TO SN-CISTERN-STEPS)
 (LDESC "An iron drain spindle points back into the hill, instead of down. Beside it a fork in the floor channel keeps the heater water away from the lower walk. Recovery Net is west and Tide Steps south.")>


;"The upper panes connect places that were never a train route."
<ROOM SN-GOODBYE-LANDING (IN ROOMS) (DESC "Coat Landing") (FLAGS RLANDBIT ONBIT)
 (DOWN TO SN-WINDOW) (NORTH TO SN-GOODBYE-PASSAGE) (EAST TO SN-GOODBYE-SEAT)
 (LDESC "A child's mitten hangs from one of the two low coat hooks. The other hook has been rubbed bright by a bag. Three steps go down to Second Shift Window. The narrow rubber passage is north; the window seats are east.")>

<ROOM SN-GOODBYE-PASSAGE (IN ROOMS) (DESC "Rubber Passage") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-GOODBYE-LANDING) (EAST TO SN-GOODBYE-GALLERY)
 (LDESC "A strip of black tread is pressed down beside the wall. Above it a crack admits the platform bell, but the rubber takes your steps out of its way. Coat Landing is south and the gallery east.")>

<ROOM SN-GOODBYE-SEAT (IN ROOMS) (DESC "Window Seats") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-GOODBYE-LANDING) (NORTH TO SN-GOODBYE-GALLERY)
 (LDESC "A fold-down seat hangs halfway between the high sill and a much lower pane. A small mirror has been glued underneath the high sill. The landing is west and the gallery is north.")>

<ROOM SN-GOODBYE-GALLERY (IN ROOMS) (DESC "Palm Gallery") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-GOODBYE-PASSAGE) (SOUTH TO SN-GOODBYE-SEAT) (EAST TO SN-GOODBYE-PANE)
 (LDESC "You can see two palm marks in the dust, one just above the other. Nobody has touched the far half of their fingers. West is Rubber Passage, south the seats and east is the shared pane.")>

<ROOM SN-GOODBYE-PANE (IN ROOMS) (DESC "Shared Pane") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-GOODBYE-GALLERY) (DOWN TO SN-CURRENT)
 (ACTION SN-GOODBYE-PANE-F)>

<OBJECT SN-CISTERN-DRUM (IN SN-CISTERN-LANDING) (DESC "warm drum")
 (SYNONYM DRUM PIPE RUNG) (ADJECTIVE WARM COPPER)
 (FLAGS NDESCBIT) (ACTION SN-CISTERN-DRUM-F)>

<OBJECT SN-CISTERN-EDDY (IN SN-CISTERN-INLET) (DESC "inlet eddy")
 (SYNONYM EDDY CURRENT WATER FOAM) (ADJECTIVE INLET SLOW)
 (FLAGS NDESCBIT) (ACTION SN-CISTERN-EDDY-F)>

<OBJECT SN-CISTERN-FLOAT (IN SN-CISTERN-INLET) (DESC "birch float")
 (SYNONYM FLOAT BOBBIN KEY FORK) (ADJECTIVE BIRCH BRASS DRAIN FORK)
 (FLAGS NDESCBIT TAKEBIT TRYTAKEBIT) (ACTION SN-CISTERN-FLOAT-F)>

<OBJECT SN-CISTERN-SCREEN (IN SN-CISTERN-LIP) (DESC "spill screen")
 (SYNONYM SCREEN BARS MESH) (ADJECTIVE SPILL FIXED)
 (FLAGS NDESCBIT) (ACTION SN-CISTERN-SCREEN-F)>

<OBJECT SN-CISTERN-TALLY (IN SN-CISTERN-MARKS) (DESC "tally plate")
 (SYNONYM TALLY PLATE NOTICE) (ADJECTIVE TALLY OLD)
 (FLAGS NDESCBIT READBIT) (ACTION SN-CISTERN-TALLY-F)>

<OBJECT SN-CISTERN-PETCOCK (IN SN-CISTERN-GAUGE) (DESC "test tap")
 (SYNONYM TAP COCK PETCOCK VALVE RING) (ADJECTIVE TEST GAUGE)
 (FLAGS NDESCBIT TURNBIT) (ACTION SN-CISTERN-PETCOCK-F)>

<OBJECT SN-CISTERN-BOARD (IN SN-CISTERN-BRIDGE) (DESC "upper plate")
 (SYNONYM PLATE BOARD TREAD) (ADJECTIVE UPPER STEPPING)
 (FLAGS NDESCBIT) (ACTION SN-CISTERN-BOARD-F)>

<OBJECT SN-CISTERN-PEGS (IN SN-CISTERN-STEPS) (DESC "height pegs")
 (SYNONYM PEGS MARKS KNOTS) (ADJECTIVE HEIGHT WATER)
 (FLAGS NDESCBIT PLURALBIT) (ACTION SN-CISTERN-PEGS-F)>

<OBJECT SN-CISTERN-NET (IN SN-CISTERN-NET-ROOM) (DESC "bent wicker net")
 (SYNONYM NET POCKET WICKER) (ADJECTIVE BENT WICKER)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-CISTERN-NET-F)>

<OBJECT SN-CISTERN-SPINDLE (IN SN-CISTERN-TRAP) (DESC "drain spindle")
 (SYNONYM SPINDLE DRAIN SOCKET) (ADJECTIVE DRAIN IRON)
 (FLAGS NDESCBIT TURNBIT) (ACTION SN-CISTERN-SPINDLE-F)>

<OBJECT SN-CISTERN-CHANNEL (IN SN-CISTERN-TRAP) (DESC "forked channel")
 (SYNONYM CHANNEL CUT) (ADJECTIVE FORKED FLOOR)
 (FLAGS NDESCBIT) (ACTION SN-CISTERN-CHANNEL-F)>

;"The walk's fittings follow every exit destination in the byte-addressed map."
<OBJECT SN-GOODBYE-MITTEN (IN SN-GOODBYE-LANDING) (DESC "worn mitten")
 (SYNONYM MITTEN HOOK HOOKS) (ADJECTIVE WORN COAT)
 (FLAGS NDESCBIT) (ACTION SN-GOODBYE-MITTEN-F)>

<OBJECT SN-GOODBYE-TREAD (IN SN-GOODBYE-PASSAGE) (DESC "rubber tread")
 (SYNONYM TREAD STRIP RUBBER) (ADJECTIVE RUBBER BLACK)
 (FLAGS NDESCBIT) (ACTION SN-GOODBYE-TREAD-F)>

<OBJECT SN-GOODBYE-CHAIR (IN SN-GOODBYE-SEAT) (DESC "fold-down seat")
 (SYNONYM SEAT SILL MIRROR) (ADJECTIVE FOLD-DOWN HIGH)
 (FLAGS NDESCBIT VEHBIT) (ACTION SN-GOODBYE-CHAIR-F)>

<OBJECT SN-GOODBYE-PALMS (IN SN-GOODBYE-GALLERY) (DESC "palm marks")
 (SYNONYM MARKS MARK PALM PALMS PRINTS) (ADJECTIVE PALM SMALL)
 (FLAGS NDESCBIT PLURALBIT) (ACTION SN-GOODBYE-PALMS-F)>

<OBJECT SN-GOODBYE-SASH (IN SN-GOODBYE-PANE) (DESC "low sash")
 (SYNONYM SASH PANE GLASS WINDOW) (ADJECTIVE LOW SHARED)
 (FLAGS NDESCBIT DOORBIT) (ACTION SN-GOODBYE-SASH-F)>

<OBJECT SN-GOODBYE-CARD (IN SN-GOODBYE-PANE) (DESC "goodbye card")
 (SYNONYM GOODBYE FAREWELL CARD) (ADJECTIVE SMALL GOODBYE)
 (FLAGS NDESCBIT READBIT) (ACTION SN-GOODBYE-CARD-F)>

<OBJECT SN-GOODBYE-NELLA (IN SN-GOODBYE-PANE) (DESC "Nella")
 (SYNONYM NELLA DRIVER VALE) (ADJECTIVE NELLA RELIEF)
 (FLAGS ACTORBIT INVISIBLE) (DESCFCN SN-NELLA-PANE-DESC) (ACTION SN-GOODBYE-NELLA-F)>

;"These station fittings are paired with their rooms by IN. Moving the
  ordinary fixtures below the rooms keeps every exit target at or below 255."
<OBJECT SN-BOOTMARKS-PROP (IN SN-BOOTMARKS) (DESC "tread sheet")
 (SYNONYM SHEET MAT TREAD) (ADJECTIVE TREAD)
 (FLAGS NDESCBIT READBIT) (ACTION SN-BOOTMARKS-PROP-F)>

<OBJECT SN-MAIL-PROP (IN SN-MAIL) (DESC "return envelope")
 (SYNONYM ENVELOPE POST MAIL) (ADJECTIVE RETURN)
 (FLAGS NDESCBIT) (ACTION SN-MAIL-PROP-F)>

<OBJECT SN-RIM-PROP (IN SN-RIM) (DESC "edge rim")
 (SYNONYM RIM EDGE) (ADJECTIVE EDGE)
 (FLAGS NDESCBIT) (ACTION SN-RIM-PROP-F)>

<OBJECT SN-CHAINRISE-PROP (IN SN-CHAINRISE) (DESC "chain fork")
 (SYNONYM FORK CHAIN YOKE) (ADJECTIVE CHAIN)
 (FLAGS NDESCBIT) (ACTION SN-CHAINRISE-PROP-F)>

<OBJECT SN-RISERVIEW-PROP (IN SN-RISERVIEW) (DESC "condensation lens")
 (SYNONYM LENS GLASS) (ADJECTIVE CONDENSATION)
 (FLAGS NDESCBIT) (ACTION SN-RISERVIEW-PROP-F)>

<OBJECT SN-SLIPKEEPER-PROP (IN SN-SLIPKEEPER) (DESC "carbon presser")
 (SYNONYM PRESSER CARBON RECEIPT) (ADJECTIVE CARBON)
 (FLAGS NDESCBIT) (ACTION SN-SLIPKEEPER-PROP-F)>

<OBJECT SN-VIEW-PROP (IN SN-VIEW) (DESC "handrail tablet")
 (SYNONYM TABLET NOTICE PLATE) (ADJECTIVE HANDRAIL)
 (FLAGS NDESCBIT READBIT) (ACTION SN-VIEW-PROP-F)>

<OBJECT SN-GOODBYE-BAG (IN SN-GOODBYE-PANE) (DESC "schoolbag")
 (SYNONYM BAG SCHOOLBAG BUCKLE ZIPPER) (ADJECTIVE SCHOOL LOOSE)
 (FLAGS NDESCBIT INVISIBLE) (ACTION SN-GOODBYE-BAG-F)>

;"These late declarations are ordinary nouns, not byte-packed exit/global IDs."
<OBJECT SN-BOGIE-FRAME (IN SN-BOGIE) (DESC "goods bogie")
 (SYNONYM BOGIE WAGON FRAME CRADLE) (ADJECTIVE GOODS EMPTY)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 3)
 (ACTION SN-BOGIE-FRAME-F) (CONTFCN SN-BOGIE-CONT-F)>

<OBJECT SN-BOGIE-DRAWBAR (IN SN-BOGIE) (DESC "hanging drawbar")
 (SYNONYM DRAWBAR BAR PAWL) (ADJECTIVE HANGING IRON)
 (FLAGS CONTBIT OPENBIT SURFACEBIT) (DESCFCN SN-DRAWBAR-DESC) (ACTION SN-BOGIE-DRAWBAR-F)>

<OBJECT SN-BOGIE-TWILL (IN SN-BOGIE-FRAME) (DESC "strip of blue twill")
 (SYNONYM TWILL STRIP CLOTH FABRIC) (ADJECTIVE BLUE SPARE)
 (FLAGS TAKEBIT) (SIZE 1) (ACTION SN-BOGIE-TWILL-F)>
