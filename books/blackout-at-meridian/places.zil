;"Locations, exits, room descriptions and room hooks."

;"Rooms and objects for Blackout at Meridian."

;"Dispatch, bridge and relay station."
<ROOM DISPATCH (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN DISTANT-TRAM) (ACTION DISPATCH-F)
 (DESC "Dispatch")
 (NORTH TO BRIDGE)
 (OUT TO BRIDGE)>

<ROOM BRIDGE (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR MD-PASSENGER-TOPIC) (ACTION BRIDGE-F)
 (DESC "Meridian Bridge")
 (SOUTH TO DISPATCH)
 (EAST TO RELAY IF RESCUED ELSE "Not while the passengers are hanging over the river. Rescue them first.")
 (DOWN TO MD-FOIL-LANDING IF RESCUED ELSE "The crew has the riverbank. The passengers need you up here.")
 (WEST TO MD-RIVER-STAIRS IF MD-RELAY ELSE "Ask the relay console to clear the river stairs first.")>

<ROOM RELAY (IN ROOMS) (FLAGS RLANDBIT ONBIT) (GLOBAL RAIN CITY RIVER BRIDGE-SPAN STATION STATION-DOOR) (ACTION RELAY-F)
 (DESC "Relay Station")
 (SOUTH TO MD-CRADLE-FOOT)
 (WEST TO BRIDGE)
 (OUT TO BRIDGE)
 (UP TO MD-FEEDER-LANDING IF MD-CLEAR ELSE "The feeder stairs open after the Heights sends clearance.")>

;"Riverbank."
<ROOM MD-RIVER-STAIRS (IN ROOMS) (DESC "River Stairs") (FLAGS RLANDBIT ONBIT)
 (GLOBAL MD-UNDERBRIDGE-DOOR)
 (LDESC "Water carries a paper cup across the bottom step. Look at the flood gauge to see how high it has come. The bridge is east, the quay west and the floodgate yard north. Down, under the stairs, you can reach the tide arcade. A small door east of the quay steps leads southeast beneath the bridge.")
 (EAST TO BRIDGE)
 (WEST TO MD-QUAY)
 (NORTH TO MD-FLOOD-YARD)
 (SE TO MD-HANDWHEEL-ARCH IF MD-UNDERBRIDGE-OPEN ELSE "The heavy underbridge door is still held from the far side.")
 (DOWN TO MD-X-TIDE-ARCADE)>

<ROOM MD-FLOOD-YARD (IN ROOMS) (DESC "Floodgate Yard") (FLAGS RLANDBIT ONBIT)
 (LDESC "The yard wheel is at shoulder height above the wash. The ferry landing is north beyond the platform, the pump store west and the stairs south.")
 (SOUTH TO MD-RIVER-STAIRS)
 (WEST TO MD-PUMP-STORE)
 (NORTH TO MD-FERRY-LANDING IF MD-PLATFORM ELSE "The platform is too low. Check the flood gauge and turn the yard wheel.")>

<ROOM MD-PUMP-STORE (IN ROOMS) (DESC "Pump Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "You are under the quay road. A pump chest sits where the ceiling is highest. Each passing surge makes it knock against the floor. The yard is east. The pump walk is south, beyond the maintenance gate.")
 (EAST TO MD-FLOOD-YARD)
 (SOUTH TO MD-X-PUMP-WALK IF MD-X-RIVER-OPEN ELSE "The red footbolt still holds the pump walk.")>

<ROOM MD-FERRY-LANDING (IN ROOMS) (DESC "Ferry Landing") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-FERRY-LOOK-F)
 (SOUTH TO MD-FLOOD-YARD IF MD-PLATFORM ELSE "The platform is still down. Return by the signal cabin and quay.")
 (WEST TO MD-SIGNAL-CABIN)>

<ROOM MD-SIGNAL-CABIN (IN ROOMS) (DESC "Signal Cabin") (FLAGS RLANDBIT ONBIT)
 (LDESC "The signal cabin faces two dark districts. Red and white tabs on the two levers spell CLINIC and MARKET. The ferry landing is east and the quay shelter south.")
 (EAST TO MD-FERRY-LANDING)
 (SOUTH TO MD-QUAY)>

<ROOM MD-QUAY (IN ROOMS) (DESC "Quay Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "Rain ticks on the roof of the quay shelter. A quay manifest is clipped up out of the spray. The cabin is north, the stairs east and the footway west.")
 (NORTH TO MD-SIGNAL-CABIN)
 (EAST TO MD-RIVER-STAIRS)
 (WEST TO MD-FOOTWAY)>

<ROOM MD-FOOTWAY (IN ROOMS) (DESC "Footway Arch") (FLAGS RLANDBIT ONBIT)
 (LDESC "The footway arch is just high enough to walk under. A detour board is propped where the paving starts to tilt. The shelter is east and the triage junction west. A stair goes down to a covered cut.")
 (EAST TO MD-QUAY)
 (WEST TO MD-TRIAGE)
 (DOWN TO MD-X-COVERED-CUT)>

<ROOM MD-TRIAGE (IN ROOMS) (DESC "Triage Junction") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-TRIAGE-LOOK-F)
 (EAST TO MD-FOOTWAY)
 (NORTH TO MD-AMBULANCE-BAY)
 (WEST TO MD-MARKET-ARCADE)
 (UP TO MD-HEIGHTS-STEPS IF MD-ROOFS ELSE "The Heights crew needs reports from the clinic and market roofs.")
 (SOUTH TO MD-X-JUNCTION-SHELTER IF MD-X-CIVIC-OPEN ELSE "The shelter bar is still down.")>

;"City districts."
<ROOM MD-AMBULANCE-BAY (IN ROOMS) (DESC "Ambulance Bay") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-BAY-LOOK-F)
 (SOUTH TO MD-TRIAGE)
 (NORTH TO MD-RECEIVING-RAMP IF MD-RAMP ELSE "The receiving ramp is down. Try the intercom or the hand pump.")
 (EAST TO MD-X-RAIN-PORCH)>

<ROOM MD-RECEIVING-RAMP (IN ROOMS) (DESC "Receiving Ramp") (FLAGS RLANDBIT ONBIT)
 (LDESC "The receiving ramp is wide enough for two stretchers to pass. The ramp rail rattles whenever someone steps on it. The switch hall is north and the bay south.")
 (SOUTH TO MD-AMBULANCE-BAY)
 (NORTH TO MD-SWITCH-HALL)>

<ROOM MD-SWITCH-HALL (IN ROOMS) (DESC "Switch Hall") (FLAGS RLANDBIT ONBIT)
 (LDESC "Emergency light pools on a ward card pinned low on the wall. The linen store is west, the ward north and the receiving ramp south.")
 (SOUTH TO MD-RECEIVING-RAMP)
 (WEST TO MD-LINEN-STORE)
 (NORTH TO MD-CLINIC-WARD)>

<ROOM MD-LINEN-STORE (IN ROOMS) (DESC "Linen Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "You are where the clinic keeps its clean linen and emergency spares. A locked supply cabinet is raised clear of the floor. The switch hall is east.")
 (EAST TO MD-SWITCH-HALL)>

<ROOM MD-CLINIC-WARD (IN ROOMS) (DESC "Isolation Ward") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-WARD-LOOK-F)
 (SOUTH TO MD-SWITCH-HALL)
 (NORTH TO MD-CLINIC-STAIRS)>

<ROOM MD-CLINIC-STAIRS (IN ROOMS) (DESC "Clinic Roof Stairs") (FLAGS RLANDBIT ONBIT)
 (LDESC "The ward repeater is halfway up the stairs, where the old pulse of the ward bell could once reach it. The clinic roof is north and the ward south.")
 (SOUTH TO MD-CLINIC-WARD)
 (NORTH TO MD-CLINIC-ROOF)>

<ROOM MD-CLINIC-ROOF (IN ROOMS) (DESC "Clinic Roof") (FLAGS RLANDBIT ONBIT)
 (LDESC "The city drops away behind a roof plate bolted to the parapet. From here the market looks as close as the clinic's other wing. The stairs are south. The roof annex is west, beyond the crossing.")
 (SOUTH TO MD-CLINIC-STAIRS)
 (WEST TO MD-X-ROOF-ANNEX IF MD-X-CLINIC-OPEN ELSE "The roof slider still holds the crossing shut.")>

<ROOM MD-MARKET-ARCADE (IN ROOMS) (DESC "Market Arcade") (FLAGS RLANDBIT ONBIT)
 (LDESC "Each gust shakes water off the market roofs. A load board hangs near the doorway to the service court north. The junction is east. A flight runs up to the sign rail.")
 (EAST TO MD-TRIAGE)
 (NORTH TO MD-SERVICE-COURT)
 (UP TO MD-X-SIGN-RAIL)>

<ROOM MD-SERVICE-COURT (IN ROOMS) (DESC "Service Court") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-COURT-LOOK-F)
 (SOUTH TO MD-MARKET-ARCADE)
 (WEST TO MD-TOOL-STALL)
 (NORTH TO MD-STOCK-PASSAGE IF MD-CART ELSE "The cart blocks the passage. Pull its brake when the crew or a chock holds the load.")>

<ROOM MD-TOOL-STALL (IN ROOMS) (DESC "Tool Stall") (FLAGS RLANDBIT ONBIT)
 (LDESC "This stall used to sharpen garden tools. A wheel chock is in the one dry corner. The service court is east.")
 (EAST TO MD-SERVICE-COURT)>

<ROOM MD-STOCK-PASSAGE (IN ROOMS) (DESC "Stock Passage") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-STOCK-LOOK-F)
 (SOUTH TO MD-SERVICE-COURT)
 (NORTH TO MD-MARKET-HALL)>

<ROOM MD-MARKET-HALL (IN ROOMS) (DESC "Market Hall") (FLAGS RLANDBIT ONBIT)
 (ACTION MD-MARKET-LOOK-F)
 (SOUTH TO MD-STOCK-PASSAGE)
 (WEST TO MD-COLD-STORE)
 (NORTH TO MD-MARKET-ROOF)>

<ROOM MD-COLD-STORE (IN ROOMS) (DESC "Cold Store") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ice has begun to soften in the corners. A battery locker gives off the faint warmth of a sleeping animal. The market hall is east. A cold gallery lies south, beyond the painted catch.")
 (EAST TO MD-MARKET-HALL)
 (SOUTH TO MD-X-COLD-GALLERY IF MD-X-MARKET-OPEN ELSE "The painted catch still holds the cold-store crossing.")>

<ROOM MD-MARKET-ROOF (IN ROOMS) (DESC "Market Roof") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is room to crouch behind the roof beacon. Across the junction the clinic roof is at the same height. The market hall is south.")
 (SOUTH TO MD-MARKET-HALL)>

;"Meridian Heights."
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

;"River route."
<ROOM MD-X-TIDE-ARCADE (IN ROOMS)
 (DESC "Tide Arcade") (FLAGS RLANDBIT ONBIT)
 (LDESC "At the bottom of the stairs, arch bricks hold the last of the day's warmth. A chain ticks against a mooring bollard every time the river lifts. Paths lead east to Net Loft; north to Drowned Reading Room; up to the river stairs.")
 (EAST TO MD-X-NET-LOFT)
 (NORTH TO MD-X-DROWNED-READING-ROOM)
 (UP TO MD-RIVER-STAIRS)>

<ROOM MD-X-NET-LOFT (IN ROOMS)
 (DESC "Net Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "Nets dry badly in a room full of river air. Tonight the knot frame and a salt scoop are doing their best. Paths lead west to Tide Arcade; north to Eel Steps.")
 (WEST TO MD-X-TIDE-ARCADE)
 (NORTH TO MD-X-EEL-STEPS)>

<ROOM MD-X-DROWNED-READING-ROOM (IN ROOMS)
 (DESC "Drowned Reading Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "The reading room used to lend books to people waiting for the ferry. Scratches on a tide slate show what the librarian keeps track of now. Paths lead south to Tide Arcade; east to Eel Steps; north to Ropewalk.")
 (SOUTH TO MD-X-TIDE-ARCADE)
 (EAST TO MD-X-EEL-STEPS)
 (NORTH TO MD-X-ROPEWALK)>

<ROOM MD-X-EEL-STEPS (IN ROOMS)
 (DESC "Eel Steps") (FLAGS RLANDBIT ONBIT)
 (LDESC "Black water climbs the steps in little gulps. Someone bolted a depth pointer and an iron ladder to the wall. Net Loft is south, Drowned Reading Room west and Sluice Kitchen north. A flood-rail walk branches east.")
 (SOUTH TO MD-X-NET-LOFT)
 (WEST TO MD-X-DROWNED-READING-ROOM)
 (NORTH TO MD-X-SLUICE-KITCHEN) (EAST TO MD-FLOOD-RAIL)>

<ROOM MD-X-ROPEWALK (IN ROOMS)
 (DESC "Ropewalk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Twine lies in loose curls under a bobbin cradle. Rain blows in far enough to darken one end of a tar mat. Paths lead south to Drowned Reading Room; east to Sluice Kitchen; north to Marker Balcony.")
 (SOUTH TO MD-X-DROWNED-READING-ROOM)
 (EAST TO MD-X-SLUICE-KITCHEN)
 (NORTH TO MD-X-MARKER-BALCONY)>

<ROOM MD-X-SLUICE-KITCHEN (IN ROOMS)
 (DESC "Sluice Kitchen") (FLAGS RLANDBIT ONBIT)
 (LDESC "The shift ate here before the rains. The tin kettle is still warm; a biscuit tin has been pushed away from the window. Eel Steps is south, Ropewalk west, Pump Walk north. The mason’s stoop leads east on a dry step.")
 (SOUTH TO MD-X-EEL-STEPS)
 (WEST TO MD-X-ROPEWALK)
 (NORTH TO MD-X-PUMP-WALK) (EAST TO MD-MASONS-STOOP)>

<ROOM MD-X-MARKER-BALCONY (IN ROOMS)
 (DESC "Marker Balcony") (FLAGS RLANDBIT ONBIT)
 (LDESC "A painted sight vane cuts a red line through the rain. Beneath it a low clapper hangs inside a wooden sounding box. Paths lead south to Ropewalk; east to Pump Walk.")
 (SOUTH TO MD-X-ROPEWALK)
 (EAST TO MD-X-PUMP-WALK)>

<ROOM MD-X-PUMP-WALK (IN ROOMS)
 (DESC "Pump Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The last span springs gently under your boots. A red footbolt secures the gate toward the pump store; a wicker basket hangs above the spray. Paths lead south to Sluice Kitchen; west to Marker Balcony. The crossing north leads back to the pump store when open.")
 (SOUTH TO MD-X-SLUICE-KITCHEN)
 (WEST TO MD-X-MARKER-BALCONY)
 (NORTH TO MD-PUMP-STORE IF MD-X-RIVER-OPEN ELSE "The red footbolt still holds the pump walk.")>

;"Clinic route."
<ROOM MD-X-RAIN-PORCH (IN ROOMS)
 (DESC "Rain Porch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Boot marks lead under the porch instead of into the rain. A dosing bowl and a boot scraper have both caught more water than intended. Paths lead east to Night Pharmacy; north to Children's Hall; west to the ambulance bay.")
 (EAST TO MD-X-NIGHT-PHARMACY)
 (NORTH TO MD-X-CHILDRENS-HALL)
 (WEST TO MD-AMBULANCE-BAY)>

<ROOM MD-X-NIGHT-PHARMACY (IN ROOMS)
 (DESC "Night Pharmacy") (FLAGS RLANDBIT ONBIT)
 (LDESC "The room behind the shutters is brighter than the street. A supply stamp sits beside a box of sealed orders. Paths lead west to Rain Porch; north to Toy Repair Room.")
 (WEST TO MD-X-RAIN-PORCH)
 (NORTH TO MD-X-TOY-REPAIR-ROOM)>

<ROOM MD-X-CHILDRENS-HALL (IN ROOMS)
 (DESC "Children's Hall") (FLAGS RLANDBIT ONBIT)
 (LDESC "Someone painted the height marks low enough for children to compare. A call button sits below the shortest mark. Paths lead south to Rain Porch; east to Toy Repair Room; north to Quiet Stair.")
 (SOUTH TO MD-X-RAIN-PORCH)
 (EAST TO MD-X-TOY-REPAIR-ROOM)
 (NORTH TO MD-X-QUIET-STAIR)>

<ROOM MD-X-TOY-REPAIR-ROOM (IN ROOMS)
 (DESC "Toy Repair Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Broken playthings come here instead of the bin. A wooden tram and a spring tin stand side by side on a clean patch of bench. Night Pharmacy is south, Children's Hall west, Recovery Nook north, and the peg landing east.")
 (SOUTH TO MD-X-NIGHT-PHARMACY)
 (WEST TO MD-X-CHILDRENS-HALL)
 (NORTH TO MD-X-RECOVERY-NOOK) (EAST TO MD-PEG-LANDING)>

<ROOM MD-X-QUIET-STAIR (IN ROOMS)
 (DESC "Quiet Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "The stair holds one long breath between the busy floors. An evacuation plan is fixed beneath a hooded lamp. Paths lead south to Children's Hall; east to Recovery Nook; north to Boiler Walk.")
 (SOUTH TO MD-X-CHILDRENS-HALL)
 (EAST TO MD-X-RECOVERY-NOOK)
 (NORTH TO MD-X-BOILER-WALK)>

<ROOM MD-X-RECOVERY-NOOK (IN ROOMS)
 (DESC "Recovery Nook") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bedroll stand is almost empty. A humming mug sits beside it with the pleasant smell of something that is not disinfectant. Toy Repair Room is south, Quiet Stair west, and the roof annex north. A short stair goes down to the rehearsal landing.")
 (SOUTH TO MD-X-TOY-REPAIR-ROOM)
 (WEST TO MD-X-QUIET-STAIR)
 (NORTH TO MD-X-ROOF-ANNEX) (DOWN TO MD-COMMON-LANDING)>

<ROOM MD-X-BOILER-WALK (IN ROOMS)
 (DESC "Boiler Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hot bricks take the chill off the narrow walk. A spill gong and a pressure ribbon hang where anybody climbing the stairs can reach them. Paths lead south to Quiet Stair; east to Roof Annex.")
 (SOUTH TO MD-X-QUIET-STAIR)
 (EAST TO MD-X-ROOF-ANNEX)>

<ROOM MD-X-ROOF-ANNEX (IN ROOMS)
 (DESC "Roof Annex") (FLAGS RLANDBIT ONBIT)
 (LDESC "The annex stands at the back of the roof where the wind is weakest. The roof slider and a folded stretcher wait by the crossing east. Paths lead south to Recovery Nook; west to Boiler Walk. The crossing east leads back to the clinic roof when open.")
 (SOUTH TO MD-X-RECOVERY-NOOK)
 (WEST TO MD-X-BOILER-WALK)
 (EAST TO MD-CLINIC-ROOF IF MD-X-CLINIC-OPEN ELSE "The roof slider still holds the crossing shut.")>

;"Market route."
<ROOM MD-X-SIGN-RAIL (IN ROOMS)
 (DESC "Sign Rail") (FLAGS RLANDBIT ONBIT)
 (LDESC "A narrow rail runs above the arcade. The old price wheel and a shop sign still turn when the wind leans on them. Paths lead east to Dyer's Balcony; north to Invoice Bridge; down to the market arcade.")
 (EAST TO MD-X-DYERS-BALCONY)
 (NORTH TO MD-X-INVOICE-BRIDGE)
 (DOWN TO MD-MARKET-ARCADE)>

<ROOM MD-X-DYERS-BALCONY (IN ROOMS)
 (DESC "Dyer's Balcony") (FLAGS RLANDBIT ONBIT)
 (LDESC "The balcony smells like wet wool. Two strips of different colors hang from a dye rack above a cork tray. Paths lead west to Sign Rail; north to Pigeon Eaves.")
 (WEST TO MD-X-SIGN-RAIL)
 (NORTH TO MD-X-PIGEON-EAVES)>

<ROOM MD-X-INVOICE-BRIDGE (IN ROOMS)
 (DESC "Invoice Bridge") (FLAGS RLANDBIT ONBIT)
 (LDESC "The counting loft used to make people walk its length to settle a bill. A carbon book is chained to a post. Paths lead south to Sign Rail; east to Pigeon Eaves; north to Packing Nursery.")
 (SOUTH TO MD-X-SIGN-RAIL)
 (EAST TO MD-X-PIGEON-EAVES)
 (NORTH TO MD-X-PACKING-NURSERY)>

<ROOM MD-X-PIGEON-EAVES (IN ROOMS)
 (DESC "Pigeon Eaves") (FLAGS RLANDBIT ONBIT)
 (LDESC "The flue ledge has been claimed by birds. A bird bowl is braced against a funny little rain flute. Paths lead south to Dyer's Balcony; west to Invoice Bridge; north to Bakery Flue.")
 (SOUTH TO MD-X-DYERS-BALCONY)
 (WEST TO MD-X-INVOICE-BRIDGE)
 (NORTH TO MD-X-BAKERY-FLUE)>

<ROOM MD-X-PACKING-NURSERY (IN ROOMS)
 (DESC "Packing Nursery") (FLAGS RLANDBIT ONBIT)
 (LDESC "Small crates lined with paper are stacked where the seedlings used to grow. A seed sieve and a twine reel still have the best light. Paths lead south to Invoice Bridge; east to Bakery Flue; north to Broker's Landing.")
 (SOUTH TO MD-X-INVOICE-BRIDGE)
 (EAST TO MD-X-BAKERY-FLUE)
 (NORTH TO MD-X-BROKERS-LANDING)>

<ROOM MD-X-BAKERY-FLUE (IN ROOMS)
 (DESC "Bakery Flue") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bakery's old heat lingers up here. A cooling peel sticks out from beneath a brick timer. Paths lead south to Pigeon Eaves; west to Packing Nursery; north to Cold Gallery.")
 (SOUTH TO MD-X-PIGEON-EAVES)
 (WEST TO MD-X-PACKING-NURSERY)
 (NORTH TO MD-X-COLD-GALLERY)>

<ROOM MD-X-BROKERS-LANDING (IN ROOMS)
 (DESC "Broker's Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two flights meet at the top of the counting loft. On this landing a whistle hangs over an empty fruit barrow. Paths lead south to Packing Nursery; east to Cold Gallery.")
 (SOUTH TO MD-X-PACKING-NURSERY)
 (EAST TO MD-X-COLD-GALLERY)>

<ROOM MD-X-COLD-GALLERY (IN ROOMS)
 (DESC "Cold Gallery") (FLAGS RLANDBIT ONBIT)
 (LDESC "The cold gallery gets its name from the door, not the wind. A painted catch beside it is reachable above the stack of frost cloth. Paths lead south to Bakery Flue; west to Broker's Landing. The crossing north leads back to the cold store when open.")
 (SOUTH TO MD-X-BAKERY-FLUE)
 (WEST TO MD-X-BROKERS-LANDING)
 (NORTH TO MD-COLD-STORE IF MD-X-MARKET-OPEN ELSE "The painted catch still holds the cold-store crossing.")>

;"Civic route."
<ROOM MD-X-COVERED-CUT (IN ROOMS)
 (DESC "Covered Cut") (FLAGS RLANDBIT ONBIT)
 (LDESC "An old road runs under the footway. A wall chart keeps it from looking abandoned, though the drip can beneath it does its best in the other direction. Paths lead east to Notice Vault; north to Listening Post; up to the footway.")
 (EAST TO MD-X-NOTICE-VAULT)
 (NORTH TO MD-X-LISTENING-POST)
 (UP TO MD-FOOTWAY)>

<ROOM MD-X-NOTICE-VAULT (IN ROOMS)
 (DESC "Notice Vault") (FLAGS RLANDBIT ONBIT)
 (LDESC "Water has reached only the first brick inside the vault. A pledge board and a magnifier stand above the mark. Paths lead west to Covered Cut; north to Pocket Garden.")
 (WEST TO MD-X-COVERED-CUT)
 (NORTH TO MD-X-POCKET-GARDEN)>

<ROOM MD-X-LISTENING-POST (IN ROOMS)
 (DESC "Listening Post") (FLAGS RLANDBIT ONBIT)
 (LDESC "The steps curve under the neighboring road. An ear trumpet and a gauge drum are clamped to opposite walls. Paths lead south to Covered Cut; east to Pocket Garden; north to Tea Corner.")
 (SOUTH TO MD-X-COVERED-CUT)
 (EAST TO MD-X-POCKET-GARDEN)
 (NORTH TO MD-X-TEA-CORNER)>

<ROOM MD-X-POCKET-GARDEN (IN ROOMS)
 (DESC "Pocket Garden") (FLAGS RLANDBIT ONBIT)
 (LDESC "Under a rectangle of sky, rain has found a small garden. The stone planter almost hides the colors on a pottery pinwheel. Paths lead south to Notice Vault; west to Listening Post; north to Coat Ramp.")
 (SOUTH TO MD-X-NOTICE-VAULT)
 (WEST TO MD-X-LISTENING-POST)
 (NORTH TO MD-X-COAT-RAMP)>

<ROOM MD-X-TEA-CORNER (IN ROOMS)
 (DESC "Tea Corner") (FLAGS RLANDBIT ONBIT)
 (LDESC "A dry window alcove makes a passable tea stand. A thermos and a chalk cup are set out for anyone coming off the wet route. Paths lead south to Listening Post; east to Coat Ramp; north to Junction Shelter.")
 (SOUTH TO MD-X-LISTENING-POST)
 (EAST TO MD-X-COAT-RAMP)
 (NORTH TO MD-X-JUNCTION-SHELTER)>

<ROOM MD-X-COAT-RAMP (IN ROOMS)
 (DESC "Coat Ramp") (FLAGS RLANDBIT ONBIT) (ACTION MD-COAT-RAMP-F)
 (SOUTH TO MD-X-POCKET-GARDEN)
 (WEST TO MD-X-TEA-CORNER)
 (EAST TO MD-SORTING-LOFT)
 (DOWN TO MD-RETURN-NOOK)>

<ROOM MD-SORTING-LOFT (IN ROOMS) (DESC "Sorting Loft")
 (FLAGS RLANDBIT ONBIT) (ACTION MD-SORTING-LOFT-F)
 (WEST TO MD-X-COAT-RAMP)
 (SOUTH TO MD-DRYING-BRIDGE)>

<ROOM MD-DRYING-BRIDGE (IN ROOMS) (DESC "Drying Bridge")
 (FLAGS RLANDBIT ONBIT)
 (LDESC "Narrow boards carry you above the shelter's laundry well. People below hang their coats with the sleeves inside out, so the water drains without running down their wrists. A clothesline sags over the rail. The loft is north; the return nook is west.")
 (NORTH TO MD-SORTING-LOFT)
 (WEST TO MD-RETURN-NOOK)>

<ROOM MD-RETURN-NOOK (IN ROOMS) (DESC "Return Nook")
 (FLAGS RLANDBIT ONBIT)
 (LDESC "The coat hatch has been taken out of the wall so somebody can pass a bundle with both hands. Brass clips hold claims at the height of the opening. The drying bridge is east. The steps go up to the coat ramp.")
 (EAST TO MD-DRYING-BRIDGE)
 (UP TO MD-X-COAT-RAMP)>

<ROOM MD-X-JUNCTION-SHELTER (IN ROOMS)
 (DESC "Junction Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "The exit bar here is painted yellow, a useful color in the dark. A tally tray stands underneath to catch people's arrival slips. Paths lead south to Tea Corner. The crossing north leads back to the triage when open.")
 (SOUTH TO MD-X-TEA-CORNER)
 (NORTH TO MD-TRIAGE IF MD-X-CIVIC-OPEN ELSE "The shelter bar is still down.")>

;"Heights route."
<ROOM MD-X-BELL-SHELF (IN ROOMS)
 (DESC "Bell Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "The Heights used to rely on sound to carry a warning downhill. Here a peg bell and a baffle fit closely under a roof too low for any crew to stand. Paths lead east to Survey Loft; north to Insulator Maze; down to the heights steps.")
 (EAST TO MD-X-SURVEY-LOFT)
 (NORTH TO MD-X-INSULATOR-MAZE)
 (DOWN TO MD-HEIGHTS-STEPS)>

<ROOM MD-X-SURVEY-LOFT (IN ROOMS)
 (DESC "Survey Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "Old stepladders stand in the rafters. A wind prism and a typeset survey tablet sit at the only window that will open. Paths lead west to Bell Shelf; north to Watch Alcove.")
 (WEST TO MD-X-BELL-SHELF)
 (NORTH TO MD-X-WATCH-ALCOVE)>

<ROOM MD-X-INSULATOR-MAZE (IN ROOMS)
 (DESC "Insulator Maze") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is not much of a maze now. The ceramic comb and spark jar are the only things left in their original places. Paths lead south to Bell Shelf; east to Watch Alcove; north to Lightning Cloister.")
 (SOUTH TO MD-X-BELL-SHELF)
 (EAST TO MD-X-WATCH-ALCOVE)
 (NORTH TO MD-X-LIGHTNING-CLOISTER)>

<ROOM MD-X-WATCH-ALCOVE (IN ROOMS)
 (DESC "Watch Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "The watch alcove is deep enough to shelter two people in a squall. A rain chronometer hangs above an upside-down signal cup. Paths lead south to Survey Loft; west to Insulator Maze; north to Siren Landing.")
 (SOUTH TO MD-X-SURVEY-LOFT)
 (WEST TO MD-X-INSULATOR-MAZE)
 (NORTH TO MD-X-SIREN-LANDING)>

<ROOM MD-X-LIGHTNING-CLOISTER (IN ROOMS)
 (DESC "Lightning Cloister") (FLAGS RLANDBIT ONBIT)
 (LDESC "A walkway curves deep under the Heights roof. A crack monitor stands inside an old thunder shield. Paths lead south to Insulator Maze; east to Siren Landing; north to Counter Landing.")
 (SOUTH TO MD-X-INSULATOR-MAZE)
 (EAST TO MD-X-SIREN-LANDING)
 (NORTH TO MD-X-COUNTER-LANDING)>

<ROOM MD-X-SIREN-LANDING (IN ROOMS)
 (DESC "Siren Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "On the landing, reflections from two roofs cross each other. The watch uses a shutter flag and a tuning reed to tell which is which. Paths lead south to Watch Alcove; west to Lightning Cloister.")
 (SOUTH TO MD-X-WATCH-ALCOVE)
 (WEST TO MD-X-LIGHTNING-CLOISTER)>

<ROOM MD-X-COUNTER-LANDING (IN ROOMS)
 (DESC "Counter Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "This landing shares a wall with the line walk. A gate dog holds its shortcut closed; a spare capstan is stowed where it cannot move. Paths lead south to Lightning Cloister. The crossing down leads back to the line walk when open.")
 (SOUTH TO MD-X-LIGHTNING-CLOISTER)
 (DOWN TO MD-LINE-WALK IF MD-X-HEIGHTS-OPEN ELSE "The gate dog still holds the line-walk shortcut shut.")>

<ROUTINE ROOM-BEG ()
 <COND (<SCENE-REACTION> <RTRUE>) (<AND <VERB? LEAP> <NOT ,PRSO>>
        <COND (<EQUAL? ,HERE ,BRIDGE> <MSG-LEAP-BRIDGE>)
              (T <MSG-LEAP-IDLE>)>)
       (<AND <VERB? SWIM> <NOT ,PRSO>> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)>>

<ROUTINE DISPATCH-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG> <ROOM-BEG>)
       (<EQUAL? .RARG ,M-LOOK>
        <MSG-DISPATCH-LOOK>
        <CRLF>)>>

<ROUTINE BRIDGE-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG> <ROOM-BEG>)
       (<EQUAL? .RARG ,M-ENTER>
        <COND (<AND <MD-BRIDGE-CALL-AVAILABLE?> <0? ,MD-BRIDGE-CALL>>
               <ENABLE <QUEUE I-MD-BRIDGE-CALL 3>>)>
        <RFALSE>)
       (<EQUAL? .RARG ,M-LOOK>
        <MSG-BRIDGE-LOOK-START>
        <COND (,RESCUED <MSG-BRIDGE-LOOK-RESCUED>)
              (T <MSG-BRIDGE-LOOK-HANGING>)>
        <MSG-BRIDGE-STRAP>
        <MSG-BRIDGE-LOOK-END>
        <COND (,RESCUED <TELL "You can go down the crew's stair under the bridge." CR>)>
        <RTRUE>)>>

<ROUTINE RELAY-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG> <ROOM-BEG>)
       (<EQUAL? .RARG ,M-LOOK>
        <MSG-RELAY-LOOK-START>
        <COND (,DISABLED <MSG-RELAY-LOOK-DRONE-DOWN>)
              (T <MSG-RELAY-LOOK-DRONE-UP>)>
        <TELL "A hinged inspection lamp juts out beside the door. A maintenance passage leads south to the lower hoist landing. ">
        <COND (,BOOSTED <MSG-RELAY-LOOK-KIT-EMPTY>)
              (T <MSG-RELAY-LOOK-KIT-FULL>)>)>>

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

<ROUTINE MSG-DISPATCH-LOOK ()
 <TELL "In Meridian's emergency dispatch office, a fresh red pencil mark on the duty board circles the bridge. Every other building you can see through the window is dark. The street door leads north to Meridian Bridge.">>

<ROUTINE MSG-BRIDGE-LOOK-START ()
 <TELL "You are on Meridian Bridge, in the full force of the rain. ">>

<ROUTINE MSG-BRIDGE-LOOK-RESCUED ()
 <TELL "The empty tram still hangs through the broken rails from its overhead cable, but its passengers are safe with the rescue crew below. The relay station stands at the east end of the bridge, its door forced open, and the way east is clear.">>

<ROUTINE MSG-BRIDGE-LOOK-HANGING ()
 <TELL "The front carriage of a tram hangs through the broken rails. ">
 <COND (<MD-STRAP-TAUT?> <TELL "The cable is no longer jerking. ">)
       (T <TELL "Every time it swings, the overhead cable pulls a little straighter. ">)>
 <TELL "Faces crowd the high end of the tram. Far below, the rescue crew holds a net over the river. Their chief keeps looking from the overhead cable to the rails. The relay station stands at the east end of the bridge, but the passengers come first.">>

<ROUTINE MSG-BRIDGE-STRAP ()
 <COND (<MD-STRAP-TAUT?>
        <TELL " The orange strap holds the tram steady.">)
       (<AND <NOT ,RESCUED> <IN? ,MD-RESCUE-STRAP ,BRIDGE>>
        <TELL " A bright orange rescue strap lies by the nearest rail.">)>>

<ROUTINE MSG-BRIDGE-LOOK-END ()
 <COND (,MD-RELAY <TELL " The river stairs are open to the west.">)>
 <TELL " Dispatch is back to the south." CR>>

<ROUTINE MSG-RELAY-LOOK-START ()
 <TELL "You are inside the relay station, a concrete hall warm enough to fog your wet sleeves. The relay console at the far end is lit brighter than anything left on the skyline. ">>

<ROUTINE MSG-RELAY-LOOK-DRONE-DOWN ()
 <TELL "The guard drone lies dark on the floor in front of it. ">>

<ROUTINE MSG-RELAY-LOOK-DRONE-UP ()
 <COND (<MD-DRONE-WATCHING-WALL?>
        <TELL "At the far wall, the guard drone sweeps its red eye across an oval of light. ">)
       (T <TELL "A guard drone hovers in front of it, its red eye following you. ">)>>

<ROUTINE MSG-RELAY-LOOK-KIT-EMPTY ()
 <TELL "The emergency kit hangs open and empty beside the door, which leads back west to the bridge." CR>>

<ROUTINE MSG-RELAY-LOOK-KIT-FULL ()
 <TELL "An emergency kit is clipped to the wall beside the door, which leads back west to the bridge." CR>>

<ROUTINE MD-COAT-RAMP-F (CTX)
 <COND (<EQUAL? .CTX ,M-ENTER> <MD-ARM-COAT-VOICES> <RFALSE>)
       (<EQUAL? .CTX ,M-LOOK>
        <TELL "Coats hang where the ramp draws a little warm air. A tag rail and a drip rug keep things in order, more or less.">
        <COND (,MD-DRIP-RUG-UP <TELL " The clipped-back rug leaves the warm grille clear.">)>
        <TELL " Paths lead south to Pocket Garden; west to Tea Corner. The Sorting Loft is east, and steps lead down to the Return Nook." CR>)>>

<ROUTINE MD-SORTING-LOFT-F (CTX)
 <COND (<EQUAL? .CTX ,M-ENTER> <MD-ARM-COAT-VOICES> <RFALSE>)
       (<EQUAL? .CTX ,M-LOOK>
        <TELL "A slanted sorting table would shed everything onto the floor if Jude did not keep the hooks at the bottom. He will talk while he sorts. The coat ramp is west and the drying bridge is south." CR>)>>

;"The old inspection hoist is a real moving place, not a second parser."
<ROOM MD-CRADLE-FOOT (IN ROOMS) (DESC "Lower Hoist Landing") (FLAGS RLANDBIT ONBIT)
 (NORTH TO RELAY) (EAST TO MD-PIN-LOCKER) (DOWN TO MD-CABLE-WELL)
 (IN TO MD-INSPECTION-CRADLE IF MD-CAGE-LOW ELSE "There is no cradle against this landing. Pull the call chain.")
 (ACTION MD-CRADLE-FOOT-F)>

<ROOM MD-PIN-LOCKER (IN ROOMS) (DESC "Pin Locker") (FLAGS RLANDBIT ONBIT)
 (WEST TO MD-CRADLE-FOOT) (DOWN TO MD-CABLE-WELL)
 (LDESC "Three pins are painted on the backboard for apprentices to remember their sizes. One pin hangs in front of its own outline. The lower landing is west; a ladder goes down to the cable well.")>

<ROOM MD-CABLE-WELL (IN ROOMS) (DESC "Cable Well") (FLAGS RLANDBIT ONBIT)
 (UP TO MD-CRADLE-FOOT) (NE TO MD-PIN-LOCKER) (WEST TO MD-HOIST-STAIR)
 (LDESC "The floor is just wide enough for the old grease marks that lead away from the sheave. A brass sight mark is cut into its guard. The lower landing is up, the pin locker northeast, and a narrow foot stair goes west.")>

<ROOM MD-HOIST-STAIR (IN ROOMS) (DESC "Counterweight Stair") (FLAGS RLANDBIT ONBIT)
 (EAST TO MD-CABLE-WELL) (UP TO MD-SIGHT-SHELF)
 (LDESC "The stairs turn around a slot deep enough to hide the counterweight. A short handrail warms under your palm where the painters have worn all the iron smooth. The cable well is east, the sight shelf up.")>

<ROOM MD-INSPECTION-CRADLE (IN ROOMS) (DESC "Inspection Cradle") (FLAGS RLANDBIT ONBIT)
 (WEST TO MD-CRADLE-FOOT IF MD-CAGE-LOW ELSE "The lower landing is not level with the cradle.")
 (EAST TO MD-CRADLE-HEAD IF MD-CAGE-HIGH ELSE "The upper landing is not level with the cradle.")
 (OUT PER MD-CRADLE-OUT)
 (ACTION MD-CRADLE-ROOM-F)>

<ROOM MD-CRADLE-HEAD (IN ROOMS) (DESC "Upper Hoist Landing") (FLAGS RLANDBIT ONBIT)
 (EAST TO MD-BEAM-WALK) (NORTH TO MD-SIGHT-SHELF)
 (IN TO MD-INSPECTION-CRADLE IF MD-CAGE-HIGH ELSE "Nothing is docked here. Pull the return chain to call the cradle.")
 (ACTION MD-CRADLE-HEAD-F)>

<ROOM MD-BEAM-WALK (IN ROOMS) (DESC "Beam Walk") (FLAGS RLANDBIT ONBIT)
 (WEST TO MD-CRADLE-HEAD) (NORTH TO MD-SIGNAL-BALCONY)
 (LDESC "There is just room to turn sideways and still see the river past your elbow. A loop of tarred rope holds the outer rail to the beam. The hoist is west; the signal balcony is north.")>

<ROOM MD-SIGNAL-BALCONY (IN ROOMS) (DESC "Signal Balcony") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MD-BEAM-WALK) (WEST TO MD-SIGHT-SHELF)
 (LDESC "A crack in the wall takes in the wind like a swallow's nest turned inside out. A hand bell hangs above a narrow survey bench. The beam is south, the sight shelf west.")>

<ROOM MD-SIGHT-SHELF (IN ROOMS) (DESC "Sight Shelf") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MD-CRADLE-HEAD) (EAST TO MD-SIGNAL-BALCONY) (DOWN TO MD-HOIST-STAIR)
 (LDESC "A low sight plate keeps your eyes level with the cradle track. At the upper landing you can see the whole cage at once. The landing is south, the signal balcony east, and a foot stair winds down around the counterweight.")>

<ROUTINE MD-CRADLE-FOOT-F (CTX)
 <COND (<EQUAL? .CTX ,M-LOOK>
        <TELL "A call chain curls against the brick, just above the empty line where the cradle comes down.">
        <COND (,MD-CAGE-LOW <TELL " The cradle stands flush with the landing; you can go in.">)
              (,MD-CAGE-PHASE <TELL " The hoist is moving somewhere above you.">)>
        <TELL " The relay is north, the pin locker east and the cable well down." CR>)>>

<ROUTINE MD-CRADLE-HEAD-F (CTX)
 <COND (<EQUAL? .CTX ,M-LOOK>
        <TELL "The hoist track stops a boot's length beyond the return chain.">
        <COND (,MD-CAGE-HIGH <TELL " The cradle is alongside, and the sill is clear to step in.">)
              (T <TELL " The slot is empty; there is nothing to step into.">)>
        <TELL " The beam walk is east and the sight shelf north." CR>)>>

<ROUTINE MD-CRADLE-ROOM-F (CTX)
 <COND (<EQUAL? .CTX ,M-LOOK>
        <TELL "The cradle is barely wider than your shoulders. A brass keeper beside the tool cup is marked SECURE BEFORE MOVING. Salma keeps one boot over a loose floorboard.">
        <COND (,MD-CAGE-LOW <TELL " The lower sill is west.">)
              (,MD-CAGE-HIGH <TELL " The upper sill is east.">)
              (T <TELL " Both sides are open to moving stone. Neither sill is level with your feet.">)>
        <TELL " A travel handle is within reach." CR>)>>

<ROUTINE MD-CRADLE-OUT ()
 <COND (,MD-CAGE-LOW ,MD-CRADLE-FOOT)
       (,MD-CAGE-HIGH ,MD-CRADLE-HEAD)
       (T <TELL "Not until one of the sills is level with your feet." CR> <RFALSE>)>>

;"The rehearsal has a quiet way through on either side of the bell bench."
<ROOM MD-PEG-LANDING (IN ROOMS) (DESC "Peg Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "The row of peg hooks slopes down to child height. Only the lowest one has been worn smooth. The toy workshop is west and the bell bench east.")
 (EAST TO MD-BELL-BENCH) (WEST TO MD-X-TOY-REPAIR-ROOM)>

<ROOM MD-BELL-BENCH (IN ROOMS) (DESC "Bell Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "A vise holds an empty bell mould. Someone has stuffed the jaws with felt so the screw won't shriek. The peg landing is west, the felt cupboard north, the washing alcove east, and the ramp gallery south.")
 (WEST TO MD-PEG-LANDING) (NORTH TO MD-FELT-CUPBOARD)
 (EAST TO MD-ECHO-WASH) (SOUTH TO MD-RAMP-GALLERY)>

<ROOM MD-FELT-CUPBOARD (IN ROOMS) (DESC "Felt Cupboard") (FLAGS RLANDBIT ONBIT)
 (LDESC "Long rolls of grey felt lean in the corner like umbrellas in a school. A cutting board with a crescent notch stands under the smallest roll. The bell bench is south.")
 (SOUTH TO MD-BELL-BENCH)>

<ROOM MD-ECHO-WASH (IN ROOMS) (DESC "Washing Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "The lip of a cracked enamel sink goes right through a painted fish. When water hits it the fish seems to be trying to say something. The bell bench is west and the rehearsal turn south.")
 (WEST TO MD-BELL-BENCH) (SOUTH TO MD-REHEARSAL-TURN)>

<ROOM MD-RAMP-GALLERY (IN ROOMS) (DESC "Ramp Gallery") (FLAGS RLANDBIT ONBIT)
 (LDESC "A ramp with no stairs and no handrail would normally be an odd place to practise leaving. Here, a broad green stripe already points your feet at the turn. The bell bench is north and the turn east.")
 (NORTH TO MD-BELL-BENCH) (EAST TO MD-REHEARSAL-TURN)>

<ROOM MD-REHEARSAL-TURN (IN ROOMS) (DESC "Rehearsal Turn") (FLAGS RLANDBIT ONBIT)
 (LDESC "The green stripe turns behind a heavy curtain. The curtain brushes your sleeve, but a chalk line keeps the route wide enough for two people side by side. The ramp gallery is west, the washing alcove north, and the rehearsal landing south.")
 (WEST TO MD-RAMP-GALLERY) (NORTH TO MD-ECHO-WASH) (SOUTH TO MD-COMMON-LANDING)>

<ROOM MD-COMMON-LANDING (IN ROOMS) (DESC "Rehearsal Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "The handrail ends in a tin bird, just where a small hand would need to let go. A bell hook hangs low beside it. The rehearsal turn is north and the recovery nook is up.")
 (NORTH TO MD-REHEARSAL-TURN) (UP TO MD-X-RECOVERY-NOOK)>

;"The wall and drainage route are continuous even if the player follows them on foot."
<ROOM MD-FLOOD-RAIL (IN ROOMS) (DESC "Flood-Rail Walk") (FLAGS RLANDBIT ONBIT)
 (WEST TO MD-X-EEL-STEPS) (EAST TO MD-REACH-GALLERY) (SOUTH TO MD-STICK-RACK)
 (LDESC "The last town rail goes on past the last town lamp. Someone has tied a length of red cord to the safe side, where your hand can find it. Eel Steps is west, the reach gallery east and the stick rack down a shallow step south.")>

<ROOM MD-STICK-RACK (IN ROOMS) (DESC "Stick Rack") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MD-FLOOD-RAIL) (EAST TO MD-COUNTERPOOL)
 (LDESC "The rack was made for poles taller than this ceiling. Each hole is high on one side and low on the other, so the poles can be slid in like letters. Flood-Rail Walk is north and the counterpool steps east.")>

<ROOM MD-REACH-GALLERY (IN ROOMS) (DESC "Reach Gallery") (FLAGS RLANDBIT ONBIT)
 (WEST TO MD-FLOOD-RAIL) (SOUTH TO MD-COUNTERPOOL) (NORTH TO MD-MASONS-STOOP)
 (ACTION MD-REACH-GALLERY-F)>

<ROOM MD-COUNTERPOOL (IN ROOMS) (DESC "Counterpool Steps") (FLAGS RLANDBIT ONBIT)
 (WEST TO MD-STICK-RACK) (NORTH TO MD-REACH-GALLERY) (SOUTH TO MD-BASKET-PIER)
 (LDESC "A backflow under the steps travels in the opposite direction from the main river. Old leaves turn the corner one by one. The gallery is north, the stick rack west, and a basket pier a little lower south.")>

<ROOM MD-BASKET-PIER (IN ROOMS) (DESC "Basket Pier") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MD-COUNTERPOOL) (EAST TO MD-SILT-GARDEN)
 (LDESC "A wire basket hangs under the wall's outlet, tied by both its top corners. Its bottom is dry. Steps lead north to the counterpool and east to the silt garden.")>

<ROOM MD-SILT-GARDEN (IN ROOMS) (DESC "Silt Garden") (FLAGS RLANDBIT ONBIT)
 (WEST TO MD-BASKET-PIER) (NORTH TO MD-SIGNAL-APRON)
 (LDESC "The first planters on this street were old boots. Now they hold only coarse silt and a single onion shoot. The pier is west; the ground rises a little toward the signal apron north.")>

<ROOM MD-SIGNAL-APRON (IN ROOMS) (DESC "Signal Apron") (FLAGS RLANDBIT ONBIT)
 (GLOBAL MD-TURN-GATE)
 (SOUTH TO MD-SILT-GARDEN)
 (NORTH TO MD-TURN-ARCH IF MD-LOW-WALK-OPEN ELSE "The turn gate is latched from the far side. Use the signal arm to tell the warden someone is here.")
 (LDESC "A shoulder-high signal arm bends out over a white pier stone. The silt garden is south; north, through the turn gate, you can see the old arch.")>

<ROOM MD-TURN-ARCH (IN ROOMS) (DESC "Turn Arch") (FLAGS RLANDBIT ONBIT)
 (WEST TO MD-MASONS-STOOP)
 (SOUTH TO MD-SIGNAL-APRON IF MD-LOW-WALK-OPEN ELSE "The warden has left the gate latched for now. The mason's stoop is west.")
 (LDESC "The old arch narrows enough for one person to keep a hand on either side. On the south side a turn gate holds the higher path. The mason's stoop is west.")>

<ROOM MD-MASONS-STOOP (IN ROOMS) (DESC "Mason's Stoop") (FLAGS RLANDBIT ONBIT)
 (WEST TO MD-X-SLUICE-KITCHEN) (SOUTH TO MD-REACH-GALLERY) (EAST TO MD-TURN-ARCH)
 (LDESC "The mason set his last stone thumbprint-high, right where a person rounds the corner. From here, the reach gallery is south, the old turn arch east and Sluice Kitchen west.")>

<ROUTINE MD-REACH-GALLERY-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "The outer wall cuts the rain in two: straight rain on this side, pale spray beyond it. The rail keeps you above the main current. Flood-Rail Walk is west, the counterpool south and the mason's stoop north." CR>
        <RTRUE>)
       (<EQUAL? .CONTEXT ,M-ENTER>
        <MD-START-DRIFT> <RFALSE>)>>

;"The dry way below the bridge. It never bypasses clearing the relay."
<ROOM MD-FOIL-LANDING (IN ROOMS) (DESC "Foil Landing") (FLAGS RLANDBIT ONBIT)
 (UP TO BRIDGE) (EAST TO MD-HANDOVER-PORCH)
 (LDESC "Here the storm is mostly a sound over your head. A used square of foil is tucked under the lowest rung so it won't blow away. The bridge is up; the handover porch is east.")>

<ROOM MD-HANDOVER-PORCH (IN ROOMS) (DESC "Handover Porch") (FLAGS RLANDBIT ONBIT)
 (GLOBAL DISTANT-TRAM)
 (WEST TO MD-FOIL-LANDING) (NORTH TO MD-COT-ROOM) (SOUTH TO MD-SILL-BALCONY)
 (LDESC "One side of the porch has been used for names, the other for wet coats. Someone has wiped the chalk clean for whoever comes after you. The cot room is north, the sill balcony south and Foil Landing west.")>

<ROOM MD-COT-ROOM (IN ROOMS) (DESC "Cot Room") (FLAGS RLANDBIT ONBIT)
 (WEST TO MD-WOOL-STORE) (EAST TO MD-PUMP-SHELF) (SOUTH TO MD-HANDOVER-PORCH)
 (ACTION MD-COT-LOOK-F)>

<ROOM MD-WOOL-STORE (IN ROOMS) (DESC "Wool Store") (FLAGS RLANDBIT ONBIT)
 (EAST TO MD-COT-ROOM) (NORTH TO MD-NARROW-STEPS)
 (LDESC "Blankets are folded with their rough edges in so a stranger can pull one out without sorting the pile. The cot room is east. Narrow steps rise toward the old knee wall north.")>

<ROOM MD-NARROW-STEPS (IN ROOMS) (DESC "Narrow Steps") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MD-WOOL-STORE) (SE TO MD-PUMP-SHELF) (NORTH TO MD-TRESTLE-NOOK)
 (LDESC "In the narrowest spot, a pair of white shoeprints faces both ways. Someone has made a place to turn around. Wool Store is south, the pump shelf southeast and the trestle nook north.")>

<ROOM MD-PUMP-SHELF (IN ROOMS) (DESC "Pump Shelf") (FLAGS RLANDBIT ONBIT)
 (WEST TO MD-COT-ROOM) (NW TO MD-NARROW-STEPS)
 (NORTH TO MD-VALVE-PORCH)
 (LDESC "The pump is built into the underside of the bridge here. Beside it is half a pencil tied to a grease card. The cot room is west, the narrow steps northwest and the valve porch north.")>

<ROOM MD-SILL-BALCONY (IN ROOMS) (DESC "Sill Balcony") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MD-HANDOVER-PORCH) (EAST TO MD-REFLECTION-RUN)
 (LDESC "The line of the old wall is low enough for a child to see over. A bright square has been fastened where a hand would touch first. Handover Porch is north and the reflection run east.")>

<ROOM MD-REFLECTION-RUN (IN ROOMS) (DESC "Reflection Run") (FLAGS RLANDBIT ONBIT)
 (WEST TO MD-SILL-BALCONY) (NORTH TO MD-CANVAS-WALL)
 (LDESC "Water throws bands of light onto the underside of the span. As you walk they break on a slate set flat against the wall. The sill balcony is west; the canvas wall begins north.")>

<ROOM MD-CANVAS-WALL (IN ROOMS) (DESC "Canvas Wall") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MD-REFLECTION-RUN) (WEST TO MD-VALVE-PORCH) (NW TO MD-BOOT-END)
 (LDESC "A hanging canvas takes some of the wind out of the passage. You can see someone thought to sew a high handhold and then came back to sew a low one. The valve porch is west, the reflection run south and Boot End northwest.")>

<ROOM MD-VALVE-PORCH (IN ROOMS) (DESC "Valve Porch") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MD-PUMP-SHELF) (EAST TO MD-CANVAS-WALL) (NORTH TO MD-BOOT-END)
 (LDESC "The lower valve has spent its life in one position. Someone painted the stem white to be sure it stayed there. The pump shelf is south, the canvas wall east and Boot End north.")>

<ROOM MD-BOOT-END (IN ROOMS) (DESC "Boot End") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MD-VALVE-PORCH) (SE TO MD-CANVAS-WALL) (WEST TO MD-TRESTLE-NOOK)
 (EAST TO MD-HANDWHEEL-ARCH)
 (LDESC "Many pairs of boots have left wet outlines on the boards. A single dry print shows where someone stopped just before the low doorway. The valve porch is south, the canvas wall southeast, the trestle nook west and the handwheel arch east.")>

<ROOM MD-TRESTLE-NOOK (IN ROOMS) (DESC "Trestle Nook") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MD-NARROW-STEPS) (EAST TO MD-BOOT-END)
 (LDESC "One of the bridge legs divides the room neatly in two; the bench has room on both sides. Here the water under the span sounds farther away than it is. Narrow Steps is south and Boot End east.")>

<ROOM MD-HANDWHEEL-ARCH (IN ROOMS) (DESC "Handwheel Arch") (FLAGS RLANDBIT ONBIT)
 (GLOBAL DISTANT-TRAM)
 (WEST TO MD-BOOT-END)
 (NW TO MD-RIVER-STAIRS IF MD-UNDERBRIDGE-OPEN ELSE "The dry escape still has its bar across. Read the square stem if you're looking for the release.")
 (ACTION MD-HANDWHEEL-LOOK-F)>

<ROUTINE MD-HANDWHEEL-LOOK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "The underbridge door is held open against the wall. Through it you can see the river stairs northwest. ">)
              (T <TELL "A barred door keeps the route closed toward River Stairs northwest. ">)>
        <TELL "A square stem comes through at knee height, in a circle someone scrubbed with a rag. Boot End is west." CR>
        <RTRUE>)>>

<ROUTINE MD-COT-LOOK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A rescue cot stands on old railway casters. In the floor nearby is a recessed hatch. ">
        <COND (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL> <TELL "The cot is parked across the recess. ">)
              (T <TELL "The cot is out of the way and you can see all of the recessed hatch. ">)>
        <COND (<IN? ,WINNER ,MD-RESCUE-COT>
               <TELL "The canvas takes your weight. You are on the cot, not on the floor. ">)>
        <TELL "Wool Store is west, the pump shelf east, and the handover porch south." CR> <RTRUE>)>>
