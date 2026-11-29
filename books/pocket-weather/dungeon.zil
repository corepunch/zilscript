<ROOM DISPATCH (DESC "Dispatch Post") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (NORTH TO TERRACE) (WEST TO KITCHEN) (EAST TO BROADCAST) (SOUTH TO ARCHIVE)
 (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE) (ACTION DISPATCH-F)>

<ROOM TERRACE (DESC "Warm Tile Terrace") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO DISPATCH) (UP TO VANE-DECK) (EAST TO GARDEN) (NORTH TO ARCH)
 (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE LADDER) (ACTION TERRACE-F)>

<OBJECT TERRACE-TILES (IN TERRACE) (DESC "warm tiles")
 (SYNONYM TILE TILES ROOF) (ADJECTIVE WARM RED)
 (INTERACTIONS "") (FLAGS NDESCBIT PLURALBIT)
    (ACTION TERRACE-TILES-F)>

<ROOM VANE-DECK (DESC "Weathercock Perch") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (DOWN TO TERRACE) (WEST TO ROOKERY) (EAST TO PW-CUT-HEM)
 (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE LADDER) (ACTION VANE-DECK-F)>

<ROOM ROOKERY (DESC "Button Rookery") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (EAST TO VANE-DECK) (SOUTH TO LAUNDRY)
 (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE) (ACTION ROOKERY-F)
      (UP TO PW-GUTTER-CROWN)>

<ROOM LAUNDRY (DESC "Pocket Laundry") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (EAST TO KITCHEN) (NORTH TO ROOKERY) (DOWN TO PW-RINSE-LANDING) (ACTION LAUNDRY-F)>

<ROOM KITCHEN (DESC "Steam Kitchen") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (EAST TO DISPATCH) (WEST TO LAUNDRY)
 (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE) (ACTION KITCHEN-F)
      (DOWN TO PW-CINDER-VESTIBULE)>

<ROOM GARDEN (DESC "Thimble Rain Garden") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO TERRACE) (EAST TO SHED) (NORTH TO PW-GUTTER-CROSSING) (ACTION GARDEN-F)
      (DOWN TO PW-SILL-OF-TWELVE-SAUCERS)>

<ROOM SHED (DESC "Seed Shed") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO GARDEN) (NORTH TO PW-POTLIP) (ACTION SHED-F)>

<ROOM ARCH (DESC "Whisper Arch") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO TERRACE) (EAST TO HOLLOW) (ACTION ARCH-F)>

<ROOM HOLLOW (DESC "Cloud Hollow") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO ARCH) (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE) (ACTION HOLLOW-F)
      (UP TO PW-HUSH-WALK)>

<ROOM ARCHIVE (DESC "Folded Yesterday Archive") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (NORTH TO DISPATCH) (ACTION ARCHIVE-F)
      (UP TO PW-INTAKE-RAIL)>

<ROOM BROADCAST (DESC "Forecast Balcony") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO DISPATCH) (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE) (ACTION BROADCAST-F)>


<OBJECT BELL (IN DISPATCH) (DESC "dispatch bell") (SYNONYM BELL CHIME) (ADJECTIVE DISPATCH BRASS SMALL SOLID)
 (INTERACTIONS "push,search")
 (FLAGS NDESCBIT) (ACTION BELL-F)>

<OBJECT CARD (IN DISPATCH) (DESC "weather card") (SYNONYM CARD) (ADJECTIVE WEATHER FORECAST BLANK SOFT WRITTEN APPROVED APPRENTICE)
 (INTERACTIONS "smell;GIVE:MICA;SHOW:MICA;PUT:SLOT;PUT-ON:SLOT") (FLAGS TAKEBIT) (FDESC "An unused weather card waits beside the bell.") (ACTION CARD-F)>

<OBJECT MICA (IN DISPATCH) (DESC "Postmaster Mica") (SYNONYM MICA POSTMASTER) (ADJECTIVE POSTMASTER MICA)
 (INTERACTIONS "TELL:FORECAST,PROMISE,PAUSE,YESTERDAY;GIVE:CARD;SHOW:CARD,REPORT")
 (FLAGS ACTORBIT NDESCBIT) (ACTION MICA-F)>

<OBJECT VANE (IN VANE-DECK) (DESC "weather vane") (SYNONYM VANE WEATHERCOCK COUNTERWEIGHT ROOSTER ARROW POLE) (ADJECTIVE WEATHER BRASS LONG)
 (INTERACTIONS "")
 (FLAGS NDESCBIT TURNBIT) (ACTION VANE-F)>

<OBJECT VANE-CATCH (IN VANE-DECK) (DESC "spring catch") (SYNONYM CATCH SPRING) (ADJECTIVE SPRING BRASS)
 (FLAGS NDESCBIT) (ACTION VANE-CATCH-F)>

<OBJECT ROOK (IN ROOKERY) (DESC "Aster the rook") (SYNONYM ROOK BIRD ASTER) (ADJECTIVE ASTER ROOK BIRD)
 (INTERACTIONS "TELL:FORECAST,PROMISE,JOKE;GIVE:BUTTON;SHOW:BUTTON")
 (FLAGS ACTORBIT NDESCBIT) (ACTION ROOK-F)>

<OBJECT APRON (IN LAUNDRY) (DESC "laundry apron") (SYNONYM APRON POCKET POCKETS) (ADJECTIVE LAUNDRY)
 (INTERACTIONS "")
 (FLAGS NDESCBIT) (ACTION APRON-F)>

<OBJECT BUTTON (IN LAUNDRY) (DESC "brass button") (SYNONYM BUTTON BRASS-BUTTON SUN) (ADJECTIVE BRASS SMALL SHINY BRIGHT)
 (INTERACTIONS "GIVE:ROOK;SHOW:ROOK")
 (FLAGS NDESCBIT TAKEBIT INVISIBLE) (ACTION BUTTON-F)>

<OBJECT RIBBON (IN LAUNDRY) (DESC "soft ribbon") (SYNONYM RIBBON WOOL STRIP) (ADJECTIVE SOFT WOOL WOOLLEN WOOLEN LONG)
 (INTERACTIONS "wave,wear;TIE:CHIME;UNTIE:CHIME")
 (FLAGS NDESCBIT TAKEBIT INVISIBLE) (ACTION RIBBON-F)>

<OBJECT PIP (IN KITCHEN) (DESC "Baker Pip") (SYNONYM PIP BAKER) (ADJECTIVE BAKER PIP)
 (INTERACTIONS "TELL:FORECAST,YESTERDAY,PROMISE,PAUSE;SHOW:REPORT,PW-SEED-HUSK")
 (FLAGS ACTORBIT NDESCBIT) (ACTION PIP-F)>

<OBJECT SPOON (IN KITCHEN) (DESC "narrow spoon") (SYNONYM SPOON SCOOP) (ADJECTIVE NARROW BAKING SMALL KITCHEN)
 (INTERACTIONS "wave")
 (FLAGS TAKEBIT TOOLBIT) (FDESC "A narrow spoon rests on a flour-dusted saucer.") (ACTION SPOON-F)>

<OBJECT KETTLE (IN KITCHEN) (DESC "steaming kettle") (SYNONYM KETTLE STEAM) (ADJECTIVE STEAMING HOT METAL WARM)
 (INTERACTIONS "")
 (FLAGS NDESCBIT) (ACTION KETTLE-F)>

<OBJECT WEATHERBOX (IN ARCHIVE) (DESC "weatherbox") (SYNONYM WEATHERBOX BOX CHEST) (ADJECTIVE BRASS WEATHER ARCHIVE)
 (INTERACTIONS "")
 (FLAGS NDESCBIT CONTBIT SEARCHBIT) (CAPACITY 30) (ACTION WEATHERBOX-F)>

<OBJECT REPORT (IN WEATHERBOX) (DESC "folded report") (SYNONYM REPORT FOLD PAPER PAPERWORK) (ADJECTIVE FOLDED OLD TIGHTLY-FOLDED DRY SOFT)
 (INTERACTIONS "STEAM:KETTLE,SPOON;SHOW:PIP,CLOUD,MICA")
 (FLAGS TAKEBIT CONTBIT SEARCHBIT) (CAPACITY 3) (ACTION REPORT-F)>

<OBJECT FLOWER (IN REPORT) (DESC "pressed flower") (SYNONYM FLOWER BLOSSOM BLOOM) (ADJECTIVE PRESSED BLUE FLAT)
 (INTERACTIONS "SHOW:CLOUD")
 (FLAGS TAKEBIT INVISIBLE) (ACTION FLOWER-F)>

<OBJECT GUTTER (IN GARDEN) (DESC "garden gutter") (SYNONYM GUTTER CHANNEL CRUST) (ADJECTIVE GARDEN DRY SHALLOW LITTLE NARROW WINDING CLEAR)
 (INTERACTIONS "DIG:SPOON,RIBBON")
 (FLAGS NDESCBIT) (ACTION GUTTER-F)>

<OBJECT SEEDLINGS (IN GARDEN) (DESC "seedlings") (SYNONYM SEEDLINGS PLANTS ROOTS SOIL SEEDLING PLANT ROOT LEAVES LEAF EARTH) (ADJECTIVE SMALL GROWING)
 (INTERACTIONS "")
 (FLAGS NDESCBIT PLURALBIT) (ACTION SEEDLINGS-F)>

<OBJECT CHART (IN SHED) (DESC "rain chart") (SYNONYM CHART DIAGRAM) (ADJECTIVE RAIN GARDEN)
 (INTERACTIONS "")
 (FLAGS NDESCBIT READBIT) (ACTION CHART-F)>

<OBJECT CHIME (IN ARCH) (DESC "wind chime") (SYNONYM CHIME BELL TUBES TUBE) (ADJECTIVE WIND HARD LOUD METAL)
 (INTERACTIONS "TIE:RIBBON;UNTIE:RIBBON")
 (FLAGS NDESCBIT OPENBIT) (ACTION CHIME-F)>

<OBJECT CLOUD (IN HOLLOW) (DESC "Nimbus the cloud") (SYNONYM CLOUD NIMBUS RAIN) (ADJECTIVE NIMBUS RAIN FULL)
 (INTERACTIONS "TELL:FORECAST,YESTERDAY,PROMISE,PAUSE;SHOW:REPORT,FLOWER")
 (FLAGS ACTORBIT NDESCBIT) (ACTION CLOUD-F)>

<OBJECT SLOT (IN BROADCAST) (DESC "broadcast slot") (SYNONYM SLOT BROADCAST OPENING) (ADJECTIVE BROADCAST)
 (INTERACTIONS "")
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 10) (ACTION SLOT-F)>

<OBJECT FORECAST (IN LOCAL-GLOBALS) (DESC "forecast") (SYNONYM FORECAST INSTRUCTIONS INSTRUCTION) (ADJECTIVE OFFICIAL NEW)
 (INTERACTIONS "")
 (FLAGS NDESCBIT READBIT) (ACTION FORECAST-F)>

<OBJECT PROMISE (IN LOCAL-GLOBALS) (DESC "promise") (SYNONYM PROMISE AGREEMENT PACT)
 (INTERACTIONS "")
 (FLAGS NDESCBIT) (ACTION TOPIC-F)>

<OBJECT PAUSE (IN LOCAL-GLOBALS) (DESC "pause rule") (SYNONYM RULE PAUSE STOP) (ADJECTIVE PAUSE)
 (INTERACTIONS "")
 (FLAGS NDESCBIT) (ACTION TOPIC-F)>

<OBJECT YESTERDAY (IN LOCAL-GLOBALS) (DESC "yesterday") (SYNONYM YESTERDAY PAST HISTORY)
 (INTERACTIONS "")
 (FLAGS NDESCBIT) (ACTION TOPIC-F)>

<OBJECT JOKE (IN LOCAL-GLOBALS) (DESC "weather joke") (SYNONYM JOKE PUN) (ADJECTIVE WEATHER)
 (INTERACTIONS "")
 (FLAGS NDESCBIT) (ACTION TOPIC-F)>

<OBJECT TILES-BELOW (IN VANE-DECK) (DESC "tiles below")
    (SYNONYM TILES TILE ROOF SCALES) (ADJECTIVE WARM RED FISH)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "From above, the tiles look like overlapping fish scales. Rain can slip from one to the next all the way to the garden.")>

<OBJECT ROOKERY-SOAP (IN ROOKERY) (DESC "laundry soap")
    (SYNONYM SOAP SUDS) (ADJECTIVE LAUNDRY LEMON)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Little bubbles catch on the perch when a warm puff comes up from the laundry. They smell of lemon peel.")
    (ACTION ROOKERY-SOAP-F)>

<OBJECT HOLLOW-BREEZE (IN TERRACE) (DESC "hollow breeze")
    (SYNONYM BREEZE WIND) (ADJECTIVE STEADY HOLLOW)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The air brushes one cheek on its way from the hollow to the garden. That is the way a drop would drift.")
    (ACTION HOLLOW-BREEZE-F)>

<OBJECT POST-RAIN (IN DISPATCH) (DESC "rain beads")
    (SYNONYM RAIN BEADS DROPS) (ADJECTIVE COLD BRASS)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Each bead shivers when the bell rings. Two small ones run together and make a fat one at the rim.")
    (ACTION POST-RAIN-F)>

<OBJECT HOLLOW-SCENT (IN HOLLOW) (DESC "scent of rain")
    (SYNONYM SCENT RAIN) (ADJECTIVE DAMP EARTHY)
    (FLAGS NDESCBIT INVISIBLE) (INTERACTIONS "")
    (TEXT "The hollow smells like a flowerpot just after watering. The scent lingers even after the cloud moves on.")
    (ACTION HOLLOW-SCENT-F)>

<OBJECT VANE-ABOVE (IN TERRACE) (DESC "overhead vane")
    (SYNONYM VANE WEATHERCOCK ARROW) (ADJECTIVE OVERHEAD WEATHER)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION OVERHEAD-VANE-F)>

<OBJECT ROOK-WEIGHT (IN ROOKERY) (DESC "vane counterweight")
    (SYNONYM COUNTERWEIGHT WEIGHT) (ADJECTIVE VANE BRASS)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION ROOK-WEIGHT-F)>

<OBJECT COMMA-BISCUITS (IN KITCHEN) (DESC "comma biscuits")
    (SYNONYM BISCUITS BISCUIT COMMAS) (ADJECTIVE PLANNED COMMA)
    (FLAGS NDESCBIT INVISIBLE PLURALBIT) (INTERACTIONS "")
    (TEXT "Pip traces a little hooked shape in the flour. One end will be just right for dunking in tea.")
    (ACTION COMMA-BISCUITS-F)>

<OBJECT DETAIL-BRASS-PEAR (IN ROOKERY) (DESC "brass pear")
    (SYNONYM PEAR WEIGHT) (ADJECTIVE BRASS)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "It even has a little brass stalk. The stalk is screwed into the arm so the pear can hang upside down without falling.")
    (ACTION DETAIL-BRASS-PEAR-F)>

<OBJECT DETAIL-BUBBLES (IN ROOKERY) (DESC "bubbles")
    (SYNONYM BUBBLES BUBBLE) (ADJECTIVE SOAP LITTLE)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "One bubble settles over a claw mark in the wood. For a moment the tiny scratch looks as big as a ditch.")
    (ACTION DETAIL-BUBBLES-F)>

<OBJECT DETAIL-PICTURE (IN SHED) (DESC "picture")
    (SYNONYM PICTURE HAND DRAWING) (ADJECTIVE RAISED SMALL)
    (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (ACTION PICTURE-F)
    (TEXT "The painter left a strip of bare paper between the raised palm and the nearest drop. The hand stays dry.")>

<OBJECT DETAIL-PLUME (IN KITCHEN) (DESC "plume")
    (SYNONYM PLUME STEAM VAPOUR) (ADJECTIVE GENTLE WARM)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Just above the spout the steam is nearly invisible. Higher up it blooms white and leaves the air damp against your cheek.")
    (ACTION DETAIL-PLUME-F)>

<OBJECT DETAIL-BRASS-LIP (IN ARCHIVE) (DESC "brass lip")
    (SYNONYM LIP RIM BRIM) (ADJECTIVE BRASS LITTLE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "A bead of water follows the rim all the way to a low corner and drips off outside the box.")
    (ACTION DETAIL-BRASS-LIP-F)>

<OBJECT DETAIL-WOOL-THREAD (DESC "wool thread")
    (SYNONYM THREAD SEAM) (ADJECTIVE LOOSE WOOL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The thread is the colour of the pocket. It runs back into a row of tiny stitches that has held through many wash days.")
    (ACTION DETAIL-WOOL-THREAD-F)>

<OBJECT LIGHT-DRIZZLE (DESC "drizzle")
    (SYNONYM DRIZZLE) (ADJECTIVE LIGHT)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Nimbus holds out a wispy edge. A few small drops hang far apart, with room for the breeze between them.")>

<OBJECT PUDDLE-SHOWER (DESC "shower")
    (SYNONYM SHOWER) (ADJECTIVE SHORT)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Nimbus bunches up a corner. Heavy drops crowd together there, enough to fill a little hollow in the soil.")>

<OBJECT CHIME-CLAPPER (IN ARCH) (DESC "clapper")
    (SYNONYM CLAPPER TONGUE) (ADJECTIVE HARD METAL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION CLAPPER-F)>

<OBJECT PIGEONHOLES (IN DISPATCH) (DESC "pigeonholes")
    (SYNONYM PIGEONHOLES OFFICE WALLS WALL COUNTER SLOTS) (ADJECTIVE LETTER ROUND SNUG)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Rows of little wooden slots, one for every street in town, fill the walls above the counter. Folded forecasts wait in most of them.")
    (ACTION PIGEONHOLES-F)>

<OBJECT LADDER (IN LOCAL-GLOBALS) (DESC "ladder")
    (SYNONYM LADDER RUNGS RUNG) (ADJECTIVE SHORT IRON)
    (FLAGS NDESCBIT CLIMBBIT) (INTERACTIONS "climb")
    (TEXT "A short iron ladder bolted to the wall of the post, joining the terrace to the vane perch.")
    (ACTION LADDER-F)>

<OBJECT PERCH-RAIL (IN VANE-DECK) (DESC "railed ledge")
    (SYNONYM RAIL RAILING LEDGE PERCH) (ADJECTIVE RAILED LITTLE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The ledge is just wide enough for an apprentice and a rook. Its rail comes up to your chest, safely high.")
    (ACTION PERCH-RAIL-F)>

<OBJECT NESTS (IN ROOKERY) (DESC "nests")
    (SYNONYM NESTS NEST LOFT TOPS THIMBLES TREASURES TWIGS HAIRPIN) (ADJECTIVE UNTIDY BOTTLE)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Twigs and string, woven tight, with every rook's treasures pressed into the sides: bottle tops, thimbles, a bent hairpin.")
    (ACTION NESTS-F)>

<OBJECT LAUNDRY-LINES (IN LAUNDRY) (DESC "drying lines")
    (SYNONYM LINES LINE PEGS PEG WASHING TUB SUDS HOOK SOCKS TOWELS) (ADJECTIVE DRYING CLOTHES LEMON)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Tea towels and socks hang in rows, held by wooden pegs. Underneath, a tub of lemon suds slowly settles.")
    (ACTION LINES-F)>

<OBJECT FLOUR (IN KITCHEN) (DESC "flour")
    (SYNONYM FLOUR DUST) (ADJECTIVE FINE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Flour dusts the table, the stove and the tips of Pip's eyebrows. Somebody has drawn a smiling sun in it with one finger.")
    (ACTION FLOUR-F)>

<OBJECT SEED-SACKS (IN SHED) (DESC "seed sacks")
    (SYNONYM SACKS SACK SACKING SEEDS HUT WALL WALLS EARTH) (ADJECTIVE SEED WOODEN)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Fat sacks of seed lean against the walls, each one tied at the neck with garden string.")
    (ACTION SACKS-F)>

<OBJECT ARCH-STONE (IN ARCH) (DESC "stone arch")
    (SYNONYM IVY ARCH GATEWAY STONES KEYSTONE) (ADJECTIVE STONE CURVED WHISPER)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Old grey stones curve overhead, and ivy fills every crack. Sounds seem to run round the inside of the arch and come back to you.")
    (ACTION ARCH-STONE-F)>

<OBJECT MOSS (IN HOLLOW) (DESC "moss")
    (SYNONYM MOSS HILLSIDE HILL DIP) (ADJECTIVE SOFT GREEN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Thick green moss covers the hollow like a cushion. It is beaded with tiny drops, as if the hollow had been crying a little.")
    (ACTION MOSS-F)>

<OBJECT DRIP (IN ARCHIVE) (DESC "drip")
    (SYNONYM DRIP CELLAR STRING STONE PUDDLE) (ADJECTIVE DAMP OLD COOL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "High in a corner, water gathers on the stone and falls into a small puddle, regular as a clock.")
    (ACTION DRIP-F)>

<OBJECT BUNTING (IN BROADCAST) (DESC "bunting")
    (SYNONYM BUNTING SQUARE STREET PARADE ROOFTOPS TOWN FLAGS LEDGE RAILING) (ADJECTIVE PAPER TOWN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Paper flags in every colour zigzag across the street, and people below are setting out chairs for the parade. From up here the whole town looks small enough to carry.")
    (ACTION BUNTING-F)>

; === BUREAU FIELD ROUTES ===

; === ROOF DISPATCH ===

<ROOM PW-GUTTER-CROWN (IN ROOMS) (DESC "Gutter Crown") (FLAGS RLANDBIT ONBIT)
 (LDESC "At each creak of the roof, the slates rise a hair and settle again. The tin pennant has twisted itself around its pole. Paths lead north to Eaves Observatory, east to Vane Needlehouse, south to Roof Signal Desk, west to Swallow Landing, and down to Button Rookery.")
 (NORTH TO PW-EAVES-OBSERVATORY) (EAST TO PW-VANE-NEEDLEHOUSE) (SOUTH TO PW-ROOF-SIGNAL-DESK) (WEST TO PW-SWALLOW-LANDING) (DOWN TO ROOKERY)>

<ROOM PW-EAVES-OBSERVATORY (IN ROOMS) (DESC "Eaves Observatory") (FLAGS RLANDBIT ONBIT)
 (LDESC "Rain has polished a coin-size window in the soot. A roof spyglass rests on a thimble base, tilted toward the parade route. Paths lead south to Gutter Crown, north to Pigeon Post, and west to Apron Shelf.")
 (SOUTH TO PW-GUTTER-CROWN) (NORTH TO PW-PIGEON-POST) (WEST TO PW-APRON-SHELF)>

<ROOM PW-PIGEON-POST (IN ROOMS) (DESC "Pigeon Post") (FLAGS RLANDBIT ONBIT)
 (LDESC "The plaster here is warm from the chimney. A wicker pouch hangs at one pigeon's good height, a full head above the others. Paths lead south to Eaves Observatory and east to Echo Cornice.")
 (SOUTH TO PW-EAVES-OBSERVATORY) (EAST TO PW-ECHO-CORNICE)>

<ROOM PW-ECHO-CORNICE (IN ROOMS) (DESC "Echo Cornice") (FLAGS RLANDBIT ONBIT)
 (LDESC "A boot scuffs three houses away, sharp as a pebble in your shoe. A copper dish faces the open roofs. Paths lead west to Pigeon Post and south to Vane Needlehouse.")
 (WEST TO PW-PIGEON-POST) (SOUTH TO PW-VANE-NEEDLEHOUSE)>

<ROOM PW-VANE-NEEDLEHOUSE (IN ROOMS) (DESC "Vane Needlehouse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Thin sunlight makes the floorboards warm on alternate stripes. A double pointer stands at the end of a bundle of threads. Paths lead north to Echo Cornice, west to Gutter Crown, and east to Skylight Turn.")
 (NORTH TO PW-ECHO-CORNICE) (WEST TO PW-GUTTER-CROWN) (EAST TO PW-SKYLIGHT-TURN)>

<ROOM PW-SKYLIGHT-TURN (IN ROOMS) (DESC "Skylight Turn") (FLAGS RLANDBIT ONBIT)
 (LDESC "A rectangle of warm laundry light inches across the slate. Someone has put a wooden wedge beside the rattling window. Paths lead west to Vane Needlehouse and south to Kite Loft.")
 (WEST TO PW-VANE-NEEDLEHOUSE) (SOUTH TO PW-KITE-LOFT)>

<ROOM PW-KITE-LOFT (IN ROOMS) (DESC "Kite Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "Frayed tails brush your neck as you pass beneath the rack. The orange bridle is the only one tied loosely enough to release in a hurry. Paths lead north to Skylight Turn, west to Roof Signal Desk, and east to the Kite Ledge. Below the rack, a folded ladder needs someone to hold its bridle open.")
 (NORTH TO PW-SKYLIGHT-TURN) (WEST TO PW-ROOF-SIGNAL-DESK) (EAST TO PW-KITE-LEDGE) (DOWN PER PW-BRIDLE-DOWN) (GLOBAL PW-RACK-LADDER)>

<ROOM PW-ROOF-SIGNAL-DESK (IN ROOMS) (DESC "Roof Signal Desk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The desk's weatherproof paper curls only at the left edge. A green stamp sits in its own shallow cup. Paths lead east to Kite Loft, north to Gutter Crown, and south to Gull Step.")
 (EAST TO PW-KITE-LOFT) (NORTH TO PW-GUTTER-CROWN) (SOUTH TO PW-GULL-STEP)>

<ROOM PW-GULL-STEP (IN ROOMS) (DESC "Gull Step") (FLAGS RLANDBIT ONBIT)
 (LDESC "A tail feather is plastered flat to the stone. Salt has gathered along the lower edge of a lead sill. Paths lead north to Roof Signal Desk and west to Quiet Service Walk.")
 (NORTH TO PW-ROOF-SIGNAL-DESK) (WEST TO PW-QUIET-SERVICE-WALK)>

<ROOM PW-QUIET-SERVICE-WALK (IN ROOMS) (DESC "Quiet Service Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "An unused rain chain shivers at each beat from the square. One black link is thicker and heavier than the rest. Paths lead east to Gull Step and north to Swallow Landing.")
 (EAST TO PW-GULL-STEP) (NORTH TO PW-SWALLOW-LANDING)>

<ROOM PW-SWALLOW-LANDING (IN ROOMS) (DESC "Swallow Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A loose hinge interrupts the flutter of wings. Beside a shortened railing, a reed mat rests under the wooden rail. Paths lead south to Quiet Service Walk, east to Gutter Crown, and north to Apron Shelf.")
 (SOUTH TO PW-QUIET-SERVICE-WALK) (EAST TO PW-GUTTER-CROWN) (NORTH TO PW-APRON-SHELF)>

<ROOM PW-APRON-SHELF (IN ROOMS) (DESC "Apron Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "The breeze smells of warm flour; the sill is colored orange by old brick dust. A felt stop lies beneath a loose flap. Paths lead south to Swallow Landing and east to Eaves Observatory.")
 (SOUTH TO PW-SWALLOW-LANDING) (EAST TO PW-EAVES-OBSERVATORY)>

; === DOWNSTREAM GARDENS ===

<ROOM PW-SILL-OF-TWELVE-SAUCERS (IN ROOMS) (DESC "Sill of Twelve Saucers") (FLAGS RLANDBIT ONBIT)
 (LDESC "Twelve wet rings stain the stepped brick. A cracked saucer rocks under the mouth of the lower channel. Paths lead north to Downpour Stair, east to Burrow Lookout, northwest to Bend Notice, and up to Thimble Rain Garden.")
 (NORTH TO PW-DOWNPOUR-STAIR) (EAST TO PW-BURROW-LOOKOUT) (NW TO PW-BEND-NOTICE) (UP TO GARDEN)>

<ROOM PW-DOWNPOUR-STAIR (IN ROOMS) (DESC "Downpour Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "Dry soil has left a tiny river delta on each wooden tread. A knotted grip is stretched beside the lowest step. Paths lead south to Sill of Twelve Saucers and up to Root Measure.")
 (SOUTH TO PW-SILL-OF-TWELVE-SAUCERS) (UP TO PW-ROOT-MEASURE)>

<ROOM PW-ROOT-MEASURE (IN ROOMS) (DESC "Root Measure") (FLAGS RLANDBIT ONBIT)
 (LDESC "The roots have pushed the bricks into a crooked grin. A white dipstick lies alongside the channel, smeared with brown to a sharp edge. Paths lead down to Downpour Stair and east to Lichen Dock.")
 (DOWN TO PW-DOWNPOUR-STAIR) (EAST TO PW-LICHEN-DOCK)>

<ROOM PW-LICHEN-DOCK (IN ROOMS) (DESC "Lichen Dock") (FLAGS RLANDBIT ONBIT)
 (LDESC "Moss has drawn a green line around the small landing. A wooden float is tethered through a slit in the planking. Paths lead west to Root Measure and down to Runnel Fork.")
 (WEST TO PW-ROOT-MEASURE) (DOWN TO PW-RUNNEL-FORK)>

<ROOM PW-RUNNEL-FORK (IN ROOMS) (DESC "Runnel Fork") (FLAGS RLANDBIT ONBIT)
 (LDESC "A rusty stain splits in two across a limestone slab. A copper diverter tilts stiffly where the stripes part. Paths lead up to Lichen Dock and east to Slug Verge.")
 (UP TO PW-LICHEN-DOCK) (EAST TO PW-SLUG-VERGE)>

<ROOM PW-SLUG-VERGE (IN ROOMS) (DESC "Slug Verge") (FLAGS RLANDBIT ONBIT)
 (LDESC "Cooling stone pushes a damp smell out of the undergrowth. A shard footbridge holds itself just clear of a glistening trail. Paths lead west to Runnel Fork and south to Burrow Lookout.")
 (WEST TO PW-RUNNEL-FORK) (SOUTH TO PW-BURROW-LOOKOUT)>

<ROOM PW-BURROW-LOOKOUT (IN ROOMS) (DESC "Burrow Lookout") (FLAGS RLANDBIT ONBIT)
 (LDESC "No water drops here, but a milky tide line wraps around the bole. A reed snorkel sticks out between two woody ridges. Paths lead north to Slug Verge, south to Droplet Kiln, and west to Sill of Twelve Saucers.")
 (NORTH TO PW-SLUG-VERGE) (SOUTH TO PW-DROPLET-KILN) (WEST TO PW-SILL-OF-TWELVE-SAUCERS)>

<ROOM PW-DROPLET-KILN (IN ROOMS) (DESC "Droplet Kiln") (FLAGS RLANDBIT ONBIT)
 (LDESC "A shelf of mist pots leaves silver dots on the cold plaster. An unglazed cup is still pale enough to show through. Paths lead north to Burrow Lookout and west to Web Toll.")
 (NORTH TO PW-BURROW-LOOKOUT) (WEST TO PW-WEB-TOLL)>

<ROOM PW-WEB-TOLL (IN ROOMS) (DESC "Web Toll") (FLAGS RLANDBIT ONBIT)
 (LDESC "Every board trembles when the wind hits the side. A spider ladder climbs from below to a dark knot in the railing. Paths lead east to Droplet Kiln and north to Flood Table.")
 (EAST TO PW-DROPLET-KILN) (NORTH TO PW-FLOOD-TABLE)>

<ROOM PW-FLOOD-TABLE (IN ROOMS) (DESC "Flood Table") (FLAGS RLANDBIT ONBIT)
 (LDESC "A layer of sand fits neatly between rounded rims. The carved divider makes a humped line in the upper half. Paths lead south to Web Toll and west to Bend Notice.")
 (SOUTH TO PW-WEB-TOLL) (WEST TO PW-BEND-NOTICE)>

<ROOM PW-BEND-NOTICE (IN ROOMS) (DESC "Bend Notice") (FLAGS RLANDBIT ONBIT)
 (LDESC "During the dry spell, mud sank and left the lowest leaf hanging well above the bank. A tin notice is pegged into the grass. Paths lead east to Flood Table, south to Sundew Basin, and southeast to Sill of Twelve Saucers.")
 (EAST TO PW-FLOOD-TABLE) (SOUTH TO PW-SUNDEW-BASIN) (SE TO PW-SILL-OF-TWELVE-SAUCERS)>

<ROOM PW-SUNDEW-BASIN (IN ROOMS) (DESC "Sundew Basin") (FLAGS RLANDBIT ONBIT)
 (LDESC "A hooked leaf springs back when a breeze shakes the wall. Beside it, a tiny reservoir clicks between sun and shadow. Paths lead north to Bend Notice.")
 (NORTH TO PW-BEND-NOTICE)>

; === STEAM WORKS ===

<ROOM PW-CINDER-VESTIBULE (IN ROOMS) (DESC "Cinder Vestibule") (FLAGS RLANDBIT ONBIT)
 (LDESC "A door-shaped square of baked clay makes the cellar warmer on one side. Beside it an ash poker leans in a thumbprint of soot. Paths lead west to Dough Ramp, north to Steam Balance, east to Kneading Ledge, and up to Steam Kitchen. A warm draft rises through a low stair south.")
 (WEST TO PW-DOUGH-RAMP) (NORTH TO PW-STEAM-BALANCE) (EAST TO PW-KNEADING-LEDGE) (UP TO KITCHEN) (SOUTH TO PW-WARM-STEP)>

<ROOM PW-DOUGH-RAMP (IN ROOMS) (DESC "Dough Ramp") (FLAGS RLANDBIT ONBIT)
 (LDESC "A scatter of flour hides the slope until a fleck begins to roll. An oiled wheel turns in a bent track beneath the railing. Paths lead east to Cinder Vestibule and west to Loaf Laboratory.")
 (EAST TO PW-CINDER-VESTIBULE) (WEST TO PW-LOAF-LABORATORY)>

<ROOM PW-LOAF-LABORATORY (IN ROOMS) (DESC "Loaf Laboratory") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two loaves have risen to different heights under an old wire frame. A cooling plate has notes chalked into the baked-on flour. Paths lead east to Dough Ramp and north to Flue Fork.")
 (EAST TO PW-DOUGH-RAMP) (NORTH TO PW-FLUE-FORK)>

<ROOM PW-FLUE-FORK (IN ROOMS) (DESC "Flue Fork") (FLAGS RLANDBIT ONBIT)
 (LDESC "Water beads on one fork; the other limb dries as you watch. A bronze valve sits in the elbow, too cool to burn. Paths lead south to Loaf Laboratory and north to Butter Shelter.")
 (SOUTH TO PW-LOAF-LABORATORY) (NORTH TO PW-BUTTER-SHELTER)>

<ROOM PW-BUTTER-SHELTER (IN ROOMS) (DESC "Butter Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "Warm yellow light fills a snug recess. A linen curtain smells faintly of butter even when there is nothing behind it. Paths lead south to Flue Fork and east to Steam Balance.")
 (SOUTH TO PW-FLUE-FORK) (EAST TO PW-STEAM-BALANCE)>

<ROOM PW-STEAM-BALANCE (IN ROOMS) (DESC "Steam Balance") (FLAGS RLANDBIT ONBIT)
 (LDESC "A whisper follows every little twitch of the balance arm. Its glass bob is fogged only on one side. Paths lead west to Butter Shelter, east to Crumb Chute, north to Kettle Listening Stop, and south to Cinder Vestibule.")
 (WEST TO PW-BUTTER-SHELTER) (EAST TO PW-CRUMB-CHUTE) (NORTH TO PW-KETTLE-LISTENING-STOP) (SOUTH TO PW-CINDER-VESTIBULE)>

<ROOM PW-CRUMB-CHUTE (IN ROOMS) (DESC "Crumb Chute") (FLAGS RLANDBIT ONBIT)
 (LDESC "Sloping boards rattle like dried rice. Two spilled seeds are held fast in a wire sieve at the bottom. Paths lead west to Steam Balance and south to Proofing Gallery.")
 (WEST TO PW-STEAM-BALANCE) (SOUTH TO PW-PROOFING-GALLERY)>

<ROOM PW-PROOFING-GALLERY (IN ROOMS) (DESC "Proofing Gallery") (FLAGS RLANDBIT ONBIT)
 (LDESC "The handrail vibrates until you let it go. A rubber gasket lies partly separated from the quiet flue. Paths lead north to Crumb Chute and south to Kneading Ledge.")
 (NORTH TO PW-CRUMB-CHUTE) (SOUTH TO PW-KNEADING-LEDGE)>

<ROOM PW-KNEADING-LEDGE (IN ROOMS) (DESC "Kneading Ledge") (FLAGS RLANDBIT ONBIT)
 (LDESC "The sill carries the dull shine of many clean palms. A notched paddle rests flat enough to be a bench for one person. Paths lead north to Proofing Gallery, east to Silver Coil, and west to Cinder Vestibule.")
 (NORTH TO PW-PROOFING-GALLERY) (EAST TO PW-SILVER-COIL) (WEST TO PW-CINDER-VESTIBULE)>

<ROOM PW-SILVER-COIL (IN ROOMS) (DESC "Silver Coil") (FLAGS RLANDBIT ONBIT)
 (LDESC "One pipe sounds exactly like a kettle being taken off the fire. The silver coil is cold enough to make your fingers tingle. Paths lead west to Kneading Ledge and north to Test Oven.")
 (WEST TO PW-KNEADING-LEDGE) (NORTH TO PW-TEST-OVEN)>

<ROOM PW-TEST-OVEN (IN ROOMS) (DESC "Test Oven") (FLAGS RLANDBIT ONBIT)
 (LDESC "The front bricks still feel soft in the dark. A striped oven door has two small catches: one for baking and one for venting. Paths lead south to Silver Coil and northwest to Kettle Listening Stop.")
 (SOUTH TO PW-SILVER-COIL) (NW TO PW-KETTLE-LISTENING-STOP)>

<ROOM PW-KETTLE-LISTENING-STOP (IN ROOMS) (DESC "Kettle Listening Stop") (FLAGS RLANDBIT ONBIT)
 (LDESC "A far kettle warms the rail one inch at a time. A wooden cup, upside down over a tiny pipe, catches a rattle. Paths lead southeast to Test Oven and south to Steam Balance.")
 (SE TO PW-TEST-OVEN) (SOUTH TO PW-STEAM-BALANCE)>

; === WRONG FORECASTS ARCHIVE ===

<ROOM PW-INTAKE-RAIL (IN ROOMS) (DESC "Intake Rail") (FLAGS RLANDBIT ONBIT)
 (LDESC "The brass rail is greasy at the height of a child's hands and sparkling anywhere higher. A folded intake form has nowhere to sign for a cloud. Paths lead east to Unmailed Tray, northwest to Quiet Index, south to Footnote Press, southwest to Proof Bench, and down to Folded Yesterday Archive.")
 (EAST TO PW-UNMAILED-TRAY) (NW TO PW-QUIET-INDEX) (SOUTH TO PW-FOOTNOTE-PRESS) (SW TO PW-PROOF-BENCH) (DOWN TO ARCHIVE)>

<ROOM PW-UNMAILED-TRAY (IN ROOMS) (DESC "Unmailed Tray") (FLAGS RLANDBIT ONBIT)
 (LDESC "A rusted key has stained a ring into the wood. Three rejected slips bow around it in an unmailed tray. Paths lead west to Intake Rail and north to Carbon Stair.")
 (WEST TO PW-INTAKE-RAIL) (NORTH TO PW-CARBON-STAIR)>

<ROOM PW-CARBON-STAIR (IN ROOMS) (DESC "Carbon Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "Black dust comes off on the edge of your cuff. A wax carbon sheet sticks to the underboard of the stair. Paths lead south to Unmailed Tray and east to Watermark Well.")
 (SOUTH TO PW-UNMAILED-TRAY) (EAST TO PW-WATERMARK-WELL)>

<ROOM PW-WATERMARK-WELL (IN ROOMS) (DESC "Watermark Well") (FLAGS RLANDBIT ONBIT)
 (LDESC "A hanging lamp makes the windowsill look much closer than it is. A frosted viewing pane shines from below the sloped floor. Paths lead west to Carbon Stair and up to Weight Shelf.")
 (WEST TO PW-CARBON-STAIR) (UP TO PW-WEIGHT-SHELF)>

<ROOM PW-WEIGHT-SHELF (IN ROOMS) (DESC "Weight Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "The unsupported end of a wooden shelf pulls down like a lip. A clay paperweight is shaped like a tiny thunderhead. Paths lead down to Watermark Well and west to Typeset Cage.")
 (DOWN TO PW-WATERMARK-WELL) (WEST TO PW-TYPESET-CAGE)>

<ROOM PW-TYPESET-CAGE (IN ROOMS) (DESC "Typeset Cage") (FLAGS RLANDBIT ONBIT)
 (LDESC "Steel letters tap the little cage each time the wind changes. A crooked letter lies face down on the inkless felt. Paths lead east to Weight Shelf and west to Unissued Shelf.")
 (EAST TO PW-WEIGHT-SHELF) (WEST TO PW-UNISSUED-SHELF)>

<ROOM PW-UNISSUED-SHELF (IN ROOMS) (DESC "Unissued Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "The shelves are dustiest in the spaces between covers. A blank spine has no corner mark at all, not even a year. Paths lead east to Typeset Cage and down to Quiet Index.")
 (EAST TO PW-TYPESET-CAGE) (DOWN TO PW-QUIET-INDEX)>

<ROOM PW-QUIET-INDEX (IN ROOMS) (DESC "Quiet Index") (FLAGS RLANDBIT ONBIT)
 (LDESC "Paper tabs rasp softly against one another in the dark. A fringe index card has a new notch at the top. Paths lead up to Unissued Shelf, south to High Witness Shelf, and southeast to Intake Rail.")
 (UP TO PW-UNISSUED-SHELF) (SOUTH TO PW-HIGH-WITNESS-SHELF) (SE TO PW-INTAKE-RAIL)>

<ROOM PW-HIGH-WITNESS-SHELF (IN ROOMS) (DESC "High Witness Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "A box has been slid back against the far wall above eye level. A child's wool bookmark hangs just far enough to reach. Paths lead north to Quiet Index and west to Footnote Press.")
 (NORTH TO PW-QUIET-INDEX) (WEST TO PW-FOOTNOTE-PRESS)>

<ROOM PW-FOOTNOTE-PRESS (IN ROOMS) (DESC "Footnote Press") (FLAGS RLANDBIT ONBIT)
 (LDESC "The printing plate is colder than the table by almost a hand. A little ink roller lies across a cork rest. Paths lead east to High Witness Shelf, up to Correction Slot, and north to Intake Rail.")
 (EAST TO PW-HIGH-WITNESS-SHELF) (UP TO PW-CORRECTION-SLOT) (NORTH TO PW-INTAKE-RAIL)>

<ROOM PW-CORRECTION-SLOT (IN ROOMS) (DESC "Correction Slot") (FLAGS RLANDBIT ONBIT)
 (LDESC "A narrow slot breathes cool air onto the palms of anyone standing near it. Its brass catch is worn into a crescent. Paths lead down to Footnote Press and west to Proof Bench.")
 (DOWN TO PW-FOOTNOTE-PRESS) (WEST TO PW-PROOF-BENCH)>

<ROOM PW-PROOF-BENCH (IN ROOMS) (DESC "Proof Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "The edge of the seat is threaded with a comb of splinters. A damp broadsheet dries with two blank inches down the middle. Paths lead east to Correction Slot and northeast to Intake Rail.")
 (EAST TO PW-CORRECTION-SLOT) (NE TO PW-INTAKE-RAIL)>

; === QUIET AIR GROUNDS ===

<ROOM PW-HUSH-WALK (IN ROOMS) (DESC "Hush Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The air at your feet is warmer than the air above your hat. A wool line separates the shallow shelter from the path. Paths lead south to Sleeping Rail, north to Shelter Kitchenette, east to Caesura Arch, west to West Blanket Stop, and down to Cloud Hollow. One thumb-worn ladder climbs above the wool line.")
 (SOUTH TO PW-SLEEPING-RAIL) (NORTH TO PW-SHELTER-KITCHENETTE) (EAST TO PW-CAESURA-ARCH) (WEST TO PW-WEST-BLANKET-STOP) (DOWN TO HOLLOW) (UP TO PW-THUMB-LADDER)>

<ROOM PW-SLEEPING-RAIL (IN ROOMS) (DESC "Sleeping Rail") (FLAGS RLANDBIT ONBIT)
 (LDESC "The underside of the railing is dark with old steam, but the top is dry. A shallow hush cup hanging from it has a false bottom. Paths lead north to Hush Walk and east to Cot Alcove.")
 (NORTH TO PW-HUSH-WALK) (EAST TO PW-COT-ALCOVE)>

<ROOM PW-COT-ALCOVE (IN ROOMS) (DESC "Cot Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "A shape the size of a sleeve looks like a sleeping person until it turns in the breeze. A quilt tally is stitched into a low rail. Paths lead west to Sleeping Rail and up to Paper Weather Theater.")
 (WEST TO PW-SLEEPING-RAIL) (UP TO PW-PAPER-WEATHER-THEATER)>

<ROOM PW-PAPER-WEATHER-THEATER (IN ROOMS) (DESC "Paper Weather Theater") (FLAGS RLANDBIT ONBIT)
 (LDESC "Shadows move when the paper scenery curls, not when the sun does. A miniature drum is tied underneath a stage. Paths lead down to Cot Alcove and west to Shade Frame.")
 (DOWN TO PW-COT-ALCOVE) (WEST TO PW-SHADE-FRAME)>

<ROOM PW-SHADE-FRAME (IN ROOMS) (DESC "Shade Frame") (FLAGS RLANDBIT ONBIT)
 (LDESC "Leaves send a tremor across the ground. A quiet canopy folds against the square edge of its frame. Paths lead east to Paper Weather Theater and north to Soft Knock Stop.")
 (EAST TO PW-PAPER-WEATHER-THEATER) (NORTH TO PW-SOFT-KNOCK-STOP)>

<ROOM PW-SOFT-KNOCK-STOP (IN ROOMS) (DESC "Soft Knock Stop") (FLAGS RLANDBIT ONBIT)
 (LDESC "The path gives a little inward under a damp step. A cork knocker hangs where a tall child can reach it. Paths lead south to Shade Frame and east to Rain Mantel.")
 (SOUTH TO PW-SHADE-FRAME) (EAST TO PW-RAIN-MANTEL)>

<ROOM PW-RAIN-MANTEL (IN ROOMS) (DESC "Rain Mantel") (FLAGS RLANDBIT ONBIT)
 (LDESC "Cool air falls from an overhanging slab as though it were liquid. A dry mirror doesn't quite reflect enough to show your face. Paths lead west to Soft Knock Stop and down to Caesura Arch.")
 (WEST TO PW-SOFT-KNOCK-STOP) (DOWN TO PW-CAESURA-ARCH)>

<ROOM PW-CAESURA-ARCH (IN ROOMS) (DESC "Caesura Arch") (FLAGS RLANDBIT ONBIT)
 (LDESC "One wet step is separated from the rest by a white chalk stripe. A chalk mark rests just on the dry side. Paths lead up to Rain Mantel, north to Pairing Place, and west to Hush Walk.")
 (UP TO PW-RAIN-MANTEL) (NORTH TO PW-PAIRING-PLACE) (WEST TO PW-HUSH-WALK)>

<ROOM PW-PAIRING-PLACE (IN ROOMS) (DESC "Pairing Place") (FLAGS RLANDBIT ONBIT)
 (LDESC "Something on the hill squeals once and settles. The oak slider on a window moves with two hands, not one big hand. Paths lead south to Caesura Arch and west to Shelter Kitchenette.")
 (SOUTH TO PW-CAESURA-ARCH) (WEST TO PW-SHELTER-KITCHENETTE)>

<ROOM PW-SHELTER-KITCHENETTE (IN ROOMS) (DESC "Shelter Kitchenette") (FLAGS RLANDBIT ONBIT)
 (LDESC "A row of empty pegs is warm against the back of your wrist. A chipped teapot rocks in a little soot-dark circle. Paths lead east to Pairing Place, west to Consent Board, and south to Hush Walk.")
 (EAST TO PW-PAIRING-PLACE) (WEST TO PW-CONSENT-BOARD) (SOUTH TO PW-HUSH-WALK)>

<ROOM PW-CONSENT-BOARD (IN ROOMS) (DESC "Consent Board") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two drawings of clouds face each other across a gap. The green name peg on the ledge has no assigned hole. Paths lead east to Shelter Kitchenette and south to West Blanket Stop.")
 (EAST TO PW-SHELTER-KITCHENETTE) (SOUTH TO PW-WEST-BLANKET-STOP)>

<ROOM PW-WEST-BLANKET-STOP (IN ROOMS) (DESC "West Blanket Stop") (FLAGS RLANDBIT ONBIT)
 (LDESC "You can feel people shifting through the grass before you see where they sit. A patched blanket has a space cut to fit around a small tree. Paths lead north to Consent Board and east to Hush Walk.")
 (NORTH TO PW-CONSENT-BOARD) (EAST TO PW-HUSH-WALK)>


;"Keep the additional rooms together before the fixture bank. Native TO exits and room GLOBAL properties have byte-sized targets."

; === LAUNDRY RINSE ===

<ROOM PW-RINSE-LANDING (IN ROOMS) (DESC "Rinse Landing") (FLAGS RLANDBIT ONBIT)
 (UP TO LAUNDRY) (WEST TO PW-SPAN-WALK) (NORTH TO PW-RINSE-TRAY) (ACTION PW-RINSE-LANDING-F)>

<ROOM PW-SPAN-WALK (IN ROOMS) (DESC "Sleeve Walk") (FLAGS RLANDBIT ONBIT)
 (EAST TO PW-RINSE-LANDING) (NORTH TO PW-RINSE-TRAY) (ACTION PW-SPAN-WALK-F)>

<ROOM PW-RINSE-TRAY (IN ROOMS) (DESC "Second-Rinse Tray") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO PW-RINSE-LANDING) (WEST TO PW-SPAN-WALK) (ACTION PW-RINSE-TRAY-F)>

; === SHADE WALK ===

<ROOM PW-CUT-HEM (IN ROOMS) (DESC "Cut Hem") (FLAGS RLANDBIT ONBIT)
 (LDESC "A wet flag taps the rail. The slits in the gray cloth let some air through without letting the cloth tear. West, the weathercock stands on its perch. Spool Dock is east; a stair leads south to the stitching room.")
 (WEST TO VANE-DECK) (EAST TO PW-SPOOL-DOCK) (SOUTH TO PW-STITCH-ROOM)>

<ROOM PW-SPOOL-DOCK (IN ROOMS) (DESC "Spool Dock") (FLAGS RLANDBIT ONBIT)
 (LDESC "A fat wooden spool stands on end at the west stop of an overhead line. An orange brake peg hangs beside it. The boards end at the line, but there is a place to step in if the shade carriage is here. The cut hem is west; the stitching room is south.")
 (WEST TO PW-CUT-HEM) (SOUTH TO PW-STITCH-ROOM) (IN PER PW-SHADE-BOARD)>

<ROOM PW-STITCH-ROOM (IN ROOMS) (DESC "Wind Stitching Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Tansy the mender threads a needle with gray wool. At her feet is an old pattern cushion. The floor stays firmly in place here: the cut hem is north, the dock is up, and the shadow walk runs east. You can go south along a seam bridge over the warm air.")
 (NORTH TO PW-CUT-HEM) (UP TO PW-SPOOL-DOCK) (EAST TO PW-SHADOW-WALK) (SOUTH TO PW-SEAM-BRIDGE) (GLOBAL FORECAST)>

<ROOM PW-SHADOW-WALK (IN ROOMS) (DESC "Shadow Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "The roof tiles have gone pale where the shade has blown across them for years. A break in the rail gives a view of the town’s chimneys. The stitching room is west, Bell Dock is east, and a ladder climbs north to the halfway bracket.")
 (WEST TO PW-STITCH-ROOM) (EAST TO PW-BELL-DOCK) (NORTH TO PW-HALFWAY-BRACKET)>

<ROOM PW-BELL-DOCK (IN ROOMS) (DESC "Bell Dock") (FLAGS RLANDBIT ONBIT)
 (LDESC "Here the overhead line bends around a bell with no clapper. The shade makes it speak when its wheels reach this side. The way back on foot is west along Shadow Walk. You can step in from here when the shade stands alongside.")
 (WEST TO PW-SHADOW-WALK) (IN PER PW-SHADE-BOARD)>

<ROOM PW-HALFWAY-BRACKET (IN ROOMS) (DESC "Halfway Bracket") (FLAGS RLANDBIT ONBIT)
 (LDESC "Two thick felt jaws wait below the center of the line. A sag in the track gives a slow carriage somewhere to stop. You can step in when the shade is beside you, or climb back south to Shadow Walk.")
 (SOUTH TO PW-SHADOW-WALK) (IN PER PW-SHADE-BOARD)>

<ROOM PW-SHADE-CABIN (IN ROOMS) (DESC "Travelling Shade") (FLAGS RLANDBIT ONBIT)
 (OUT PER PW-SHADE-EXIT) (ACTION PW-SHADE-CABIN-F)>

; === LISTENING CORNER ===

<ROOM PW-THUMB-LADDER (IN ROOMS) (DESC "Thumb Ladder") (FLAGS RLANDBIT ONBIT)
 (LDESC "This ladder has thumbprints worn into the sides of its rungs. Below, the wool line lies still above Hush Walk. The boards lead east to the Glove Bench; a carpet of old socks runs north to the Darning Shelf.")
 (DOWN TO PW-HUSH-WALK) (EAST TO PW-GLOVE-BENCH) (NORTH TO PW-DARNING-SHELF)>

<ROOM PW-GLOVE-BENCH (IN ROOMS) (DESC "Glove Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "Neri mends mitten thumbs at a short bench. A shallow thumb cup sits beside her elbow. West is the ladder. A crooked speaking tube pokes through the wool curtain to the east.")
 (WEST TO PW-THUMB-LADDER) (EAST TO PW-LISTEN-POCKET) (GLOBAL PAUSE)>

<ROOM PW-LISTEN-POCKET (IN ROOMS) (DESC "Listen Pocket") (FLAGS RLANDBIT ONBIT)
 (LDESC "You are close enough to the curtain to see each loose stitch. A crooked speaking tube opens at ear height; the other end curls out toward the chimney. West takes you back to Neri; north takes you to the far end of the tube.")
 (WEST TO PW-GLOVE-BENCH) (NORTH TO PW-CHIMNEY-EAR)>

<ROOM PW-CHIMNEY-EAR (IN ROOMS) (DESC "Chimney Ear") (FLAGS RLANDBIT ONBIT)
 (LDESC "Behind the chimney the speaking tube ends in a split chimney wire, where a tiny cup could stand without covering the mouth. Listen Pocket is south; the shelves return west under the eaves.")
 (SOUTH TO PW-LISTEN-POCKET) (WEST TO PW-DARNING-SHELF)>

<ROOM PW-DARNING-SHELF (IN ROOMS) (DESC "Darning Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Old socks here have been turned into shelf covers. In front of the dark handrail, a felt seam curls up where a thumb once pulled at it. The chimney is east, and the ladder is south.")
 (EAST TO PW-CHIMNEY-EAR) (SOUTH TO PW-THUMB-LADDER)>

; === KITE RACK ===

<ROOM PW-KITE-LEDGE (IN ROOMS) (DESC "Kite Ledge") (FLAGS RLANDBIT ONBIT)
 (WEST TO PW-KITE-LOFT) (EAST TO PW-HOOK-RAILING) (NORTH TO PW-BREAD-TIN-ROOF) (DOWN TO PW-RAFTER-RUN)
 (ACTION PW-KITE-LEDGE-F)>

<ROOM PW-HOOK-RAILING (IN ROOMS) (DESC "Snag Railing") (FLAGS RLANDBIT ONBIT)
 (LDESC "From this side of the ledge the ironwork is low enough to reach. The line slopes east toward a tin flute. Over your shoulder, the Kite Ledge is west.")
 (WEST TO PW-KITE-LEDGE) (EAST TO PW-TIN-FLUTE)>

<ROOM PW-BREAD-TIN-ROOF (IN ROOMS) (DESC "Bread-Tin Roof") (FLAGS RLANDBIT ONBIT)
 (LDESC "Moss is setting tiny shutters out to dry on a bread tin. They tap an uneven tune in the wind. The Kite Ledge is south and Saddle Corner is east.")
 (SOUTH TO PW-KITE-LEDGE) (EAST TO PW-SADDLE-CORNER) (GLOBAL FORECAST)>

<ROOM PW-SADDLE-CORNER (IN ROOMS) (DESC "Saddle Corner") (FLAGS RLANDBIT ONBIT)
 (LDESC "Where two runs of tiles meet, a leaning board can block the line down to the rafters. The Bread-Tin Roof is west and Tin Flute is south.")
 (WEST TO PW-BREAD-TIN-ROOF) (SOUTH TO PW-TIN-FLUTE)>

<ROOM PW-TIN-FLUTE (IN ROOMS) (DESC "Tin Flute") (FLAGS RLANDBIT ONBIT)
 (LDESC "The rack line draws across a slit in the chimney tin, where it can be seen through a grille but not reached. Go west to the low railing, north toward the saddle, or south to the catching bench.")
 (WEST TO PW-HOOK-RAILING) (NORTH TO PW-SADDLE-CORNER) (SOUTH TO PW-CATCH-BENCH)>

<ROOM PW-CATCH-BENCH (IN ROOMS) (DESC "Catch Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "A sagging lamp sling hangs above the bench. A stone lip turns anything larger toward the rafters. Tin Flute is north and the path runs west beneath the rack.")
 (NORTH TO PW-TIN-FLUTE) (WEST TO PW-RAFTER-RUN)>

<ROOM PW-RAFTER-RUN (IN ROOMS) (DESC "Rafter Run") (FLAGS RLANDBIT ONBIT)
 (LDESC "A ladder hangs from the kite loft above an unpainted rafter. It reaches the ground only when someone holds the loft’s orange bridle open. A low stair north reaches the exposed ledge, and the lamp sling is east.")
 (NORTH TO PW-KITE-LEDGE) (EAST TO PW-CATCH-BENCH) (UP PER PW-BRIDLE-UP) (GLOBAL PW-RACK-LADDER)>

; === CURL’S GARDEN ===

<ROOM PW-POTLIP (IN ROOMS) (DESC "Potlip") (FLAGS RLANDBIT ONBIT)
 (LDESC "The flowerpots sit up on bricks here. You could go along the rim east to the pebble shelf, or west beneath the roots. The seed shed is south.")
 (SOUTH TO SHED) (EAST TO PW-PEBBLE-SHELF) (WEST TO PW-PAPER-ROOT-DEN)>

<ROOM PW-PEBBLE-SHELF (IN ROOMS) (DESC "Pebble Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pebbles barely cover a foot-wide gap between the pots; the ones with white sides are cold underneath. Potlip is west. A plank leads north to some seed coats, and the gutter crossing is south.")
 (WEST TO PW-POTLIP) (NORTH TO PW-SEED-COAT-TABLE) (SOUTH TO PW-GUTTER-CROSSING)>

<ROOM PW-SEED-COAT-TABLE (IN ROOMS) (DESC "Seed-Coat Table") (FLAGS RLANDBIT ONBIT)
 (LDESC "Someone left the wrappers from planting in a seed sieve. The plank back to the pebble shelf is south; a string of bean thread leads west.")
 (SOUTH TO PW-PEBBLE-SHELF) (WEST TO PW-BEAN-SCREEN-ROOM)>

<ROOM PW-PAPER-ROOT-DEN (IN ROOMS) (DESC "Paper-Root Den") (FLAGS RLANDBIT ONBIT)
 (LDESC "Under the pots an old paper seed packet has curled into a roof. Nobody would see you here from above. Steps go east to Potlip and north to a bean-thread screen.")
 (EAST TO PW-POTLIP) (NORTH TO PW-BEAN-SCREEN-ROOM)>

<ROOM PW-BEAN-SCREEN-ROOM (IN ROOMS) (DESC "Bean-Thread Screen") (FLAGS RLANDBIT ONBIT)
 (LDESC "A hinged bean-thread screen can shade a little feeding saucer. The seed table is east and the paper-root den is south.")
 (EAST TO PW-SEED-COAT-TABLE) (SOUTH TO PW-PAPER-ROOT-DEN) (ACTION PW-BEAN-SCREEN-ROOM-F)>

<ROOM PW-GUTTER-CROSSING (IN ROOMS) (DESC "Gutter Crossing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A long stepping stone keeps your feet away from the roots along the shallow run. The garden is south; the pebble shelf is north.")
 (SOUTH TO GARDEN) (NORTH TO PW-PEBBLE-SHELF)>


; === THE BREATH LOFT ===

<ROOM PW-WARM-STEP (IN ROOMS) (DESC "Warm Step") (FLAGS RLANDBIT ONBIT)
 (NORTH TO PW-CINDER-VESTIBULE) (EAST TO PW-BELLOWS-LANDING) (WEST TO PW-DOUGH-NOOK)
 (ACTION PW-WARM-STEP-F)>

<ROOM PW-BELLOWS-LANDING (IN ROOMS) (DESC "Bellows Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "A white bellows hangs under a stack of warm oven stones. Pulling it would move the air, not the fire. The warm stair is west; the dial is north.")
 (WEST TO PW-WARM-STEP) (NORTH TO PW-AIR-DIAL)>

<ROOM PW-DOUGH-NOOK (IN ROOMS) (DESC "Dough Nook") (FLAGS RLANDBIT ONBIT)
 (LDESC "A covered piece of dough waits on a proofing slate. It is meant to rise before someone puts it back in the oven. The warm stair is east, and a walk under the air line leads north.")
 (EAST TO PW-WARM-STEP) (NORTH TO PW-COLD-CRAWL)>

<ROOM PW-COLD-CRAWL (IN ROOMS) (DESC "Cold Crawl") (FLAGS RLANDBIT ONBIT)
 (LDESC "The clay pipes bend low enough to duck under. You can see where a thin branch leads to the dough, and a wide branch points at the sail above. The nook is south; the dial is east; a low opening goes north to the cloth loft.")
 (SOUTH TO PW-DOUGH-NOOK) (EAST TO PW-AIR-DIAL) (NORTH TO PW-CLOTH-LOFT)>

<ROOM PW-AIR-DIAL (IN ROOMS) (DESC "Air Dial") (FLAGS RLANDBIT ONBIT)
 (LDESC "A forked brass damper sends warm air down whichever clay pipe is open. From the landing you can see the proofing branch and the loft branch. Steps go south to the bellows, west under the pipes, and north to the loft.")
 (SOUTH TO PW-BELLOWS-LANDING) (WEST TO PW-COLD-CRAWL) (NORTH TO PW-CLOTH-LOFT)>

<ROOM PW-CLOTH-LOFT (IN ROOMS) (DESC "Cloth Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "A damp sail lining hangs over an open frame. The high shutter lets damp escape without carrying the cloth away. The dial is south, the low crawl is west, and the seam bridge is north.")
 (SOUTH TO PW-AIR-DIAL) (WEST TO PW-COLD-CRAWL) (NORTH TO PW-SEAM-BRIDGE)>

<ROOM PW-SEAM-BRIDGE (IN ROOMS) (DESC "Seam Bridge") (FLAGS RLANDBIT ONBIT)
 (LDESC "The bridge is made of stitches nailed between boards. Its north end goes to Tansy’s stitching room; the south end leads to her drying loft. You can hear Pip’s kitchen well enough to tell when he sets down a bowl.")
 (NORTH TO PW-STITCH-ROOM) (SOUTH TO PW-CLOTH-LOFT)>

; === FIXTURES: BUREAU FIELD ROUTES ===

; === ROOF DISPATCH FIXTURES ===

;"A shared rack ladder needs an early object ID for both rooms’ GLOBAL properties."
<OBJECT PW-RACK-LADDER (IN LOCAL-GLOBALS) (DESC "rack ladder")
 (SYNONYM LADDER RUNGS) (ADJECTIVE FOLDED RACK)
 (FLAGS CLIMBBIT NDESCBIT) (ACTION PW-RACK-LADDER-F)>

<OBJECT PW-TIN-PENNANT (IN PW-GUTTER-CROWN) (DESC "tin pennant")
 (SYNONYM FLAG PENNANT STREAMER) (ADJECTIVE TIN)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-TIN-PENNANT-F)>

<OBJECT PW-ROOF-SPYGLASS (IN PW-EAVES-OBSERVATORY) (DESC "roof spyglass")
 (SYNONYM SCOPE SPYGLASS TELESCOPE) (ADJECTIVE ROOF)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-ROOF-SPYGLASS-F)>

<OBJECT PW-WICKER-POUCH (IN PW-PIGEON-POST) (DESC "wicker pouch")
 (SYNONYM BAG POUCH SATCHEL) (ADJECTIVE WICKER)
 (FLAGS NDESCBIT) (INTERACTIONS "search") (ACTION PW-WICKER-POUCH-F)>

<OBJECT PW-COPPER-DISH (IN PW-ECHO-CORNICE) (DESC "copper dish")
 (SYNONYM BOWL DISH EAR) (ADJECTIVE COPPER)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION PW-COPPER-DISH-F)>

<OBJECT PW-DOUBLE-POINTER (IN PW-VANE-NEEDLEHOUSE) (DESC "double pointer")
 (SYNONYM MARKER POINTER) (ADJECTIVE DOUBLE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-DOUBLE-POINTER-F)>

<OBJECT PW-WOODEN-WEDGE (IN PW-SKYLIGHT-TURN) (DESC "wooden wedge")
 (SYNONYM CHOCK SHIM WEDGE) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION PW-WOODEN-WEDGE-F)>

<OBJECT PW-ORANGE-BRIDLE (IN PW-KITE-LOFT) (DESC "orange bridle")
 (SYNONYM BRIDLE HARNESS LOOP) (ADJECTIVE ORANGE)
 (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT) (CAPACITY 12) (INTERACTIONS "pull") (ACTION PW-ORANGE-BRIDLE-F)>

<OBJECT PW-GREEN-STAMP (IN PW-ROOF-SIGNAL-DESK) (DESC "green stamp")
 (SYNONYM DIE SEAL STAMP) (ADJECTIVE GREEN)
 (FLAGS NDESCBIT) (INTERACTIONS "press") (ACTION PW-GREEN-STAMP-F)>

<OBJECT PW-LEAD-SILL (IN PW-GULL-STEP) (DESC "lead sill")
 (SYNONYM LEDGE SILL THRESHOLD) (ADJECTIVE LEAD)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION PW-LEAD-SILL-F)>

<OBJECT PW-BLACK-LINK (IN PW-QUIET-SERVICE-WALK) (DESC "black link")
 (SYNONYM CHAIN LINK RING) (ADJECTIVE BLACK)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION PW-BLACK-LINK-F)>

<OBJECT PW-REED-MAT (IN PW-SWALLOW-LANDING) (DESC "reed mat")
 (SYNONYM MAT PAD RUG) (ADJECTIVE REED)
 (FLAGS NDESCBIT) (INTERACTIONS "move") (ACTION PW-REED-MAT-F)>

<OBJECT PW-FELT-STOP (IN PW-APRON-SHELF) (DESC "felt stop")
 (SYNONYM BUFFER CUSHION STOP) (ADJECTIVE FELT)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION PW-FELT-STOP-F)>

; === DOWNSTREAM GARDENS FIXTURES ===

<OBJECT PW-CRACKED-SAUCER (IN PW-SILL-OF-TWELVE-SAUCERS) (DESC "cracked saucer")
 (SYNONYM BOWL DISH PLATE SAUCER) (ADJECTIVE CRACKED WHITE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn,search,push") (ACTION PW-CRACKED-SAUCER-F)>

<OBJECT PW-KNOTTED-GRIP (IN PW-DOWNPOUR-STAIR) (DESC "knotted grip")
 (SYNONYM CORD GRIP ROPE) (ADJECTIVE KNOTTED)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION PW-KNOTTED-GRIP-F)>

<OBJECT PW-WHITE-DIPSTICK (IN PW-ROOT-MEASURE) (DESC "white dipstick")
 (SYNONYM DIPSTICK GAUGE RULE) (ADJECTIVE WHITE)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION PW-WHITE-DIPSTICK-F)>

<OBJECT PW-WOODEN-FLOAT (IN PW-LICHEN-DOCK) (DESC "wooden float")
 (SYNONYM BUOY CORK FLOAT) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION PW-WOODEN-FLOAT-F)>

<OBJECT PW-COPPER-DIVERTER (IN PW-RUNNEL-FORK) (DESC "copper diverter")
 (SYNONYM BAFFLE DIVERTER SCOOP) (ADJECTIVE COPPER)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-COPPER-DIVERTER-F)>

<OBJECT PW-SHARD-FOOTBRIDGE (IN PW-SLUG-VERGE) (DESC "shard footbridge")
 (SYNONYM BRIDGE FOOTBRIDGE TILE) (ADJECTIVE SHARD)
 (FLAGS NDESCBIT) (INTERACTIONS "touch,cross") (ACTION PW-SHARD-FOOTBRIDGE-F)>

<OBJECT PW-REED-SNORKEL (IN PW-BURROW-LOOKOUT) (DESC "reed snorkel")
 (SYNONYM PIPE SNORKEL TUBE) (ADJECTIVE REED)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION PW-REED-SNORKEL-F)>

<OBJECT PW-UNGLAZED-CUP (IN PW-DROPLET-KILN) (DESC "unglazed cup")
 (SYNONYM CUP JAR) (ADJECTIVE UNGLAZED)
 (FLAGS NDESCBIT) (INTERACTIONS "smell") (ACTION PW-UNGLAZED-CUP-F)>

<OBJECT PW-SPIDER-LADDER (IN PW-WEB-TOLL) (DESC "spider ladder")
 (SYNONYM LADDER RUNGS WEB) (ADJECTIVE SPIDER)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION PW-SPIDER-LADDER-F)>

<OBJECT PW-CARVED-DIVIDER (IN PW-FLOOD-TABLE) (DESC "carved divider")
 (SYNONYM BANK DAM DIVIDER) (ADJECTIVE CARVED)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION PW-CARVED-DIVIDER-F)>

<OBJECT PW-TIN-NOTICE (IN PW-BEND-NOTICE) (DESC "tin notice")
 (SYNONYM BOARD NOTICE PLACARD SIGN) (ADJECTIVE TIN)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "raise,read") (ACTION PW-TIN-NOTICE-F)>

<OBJECT PW-TINY-RESERVOIR (IN PW-SUNDEW-BASIN) (DESC "tiny reservoir")
 (SYNONYM BARREL RESERVOIR TANK) (ADJECTIVE TINY)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION PW-TINY-RESERVOIR-F)>

; === STEAM WORKS FIXTURES ===

<OBJECT PW-ASH-POKER (IN PW-CINDER-VESTIBULE) (DESC "ash poker")
 (SYNONYM IRON POKER ROD) (ADJECTIVE ASH)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION PW-ASH-POKER-F)>

<OBJECT PW-OILED-WHEEL (IN PW-DOUGH-RAMP) (DESC "oiled wheel")
 (SYNONYM CASTER ROLLER WHEEL) (ADJECTIVE OILED)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-OILED-WHEEL-F)>

<OBJECT PW-COOLING-PLATE (IN PW-LOAF-LABORATORY) (DESC "cooling plate")
 (SYNONYM PLAQUE PLATE TRAY) (ADJECTIVE COOLING)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION PW-COOLING-PLATE-F)>

<OBJECT PW-BRONZE-VALVE (IN PW-FLUE-FORK) (DESC "bronze valve")
 (SYNONYM LEVER STOPCOCK VALVE) (ADJECTIVE BRONZE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-BRONZE-VALVE-F)>

<OBJECT PW-LINEN-CURTAIN (IN PW-BUTTER-SHELTER) (DESC "linen curtain")
 (SYNONYM CURTAIN DRAPE SCREEN) (ADJECTIVE LINEN)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION PW-LINEN-CURTAIN-F)>

<OBJECT PW-GLASS-BOB (IN PW-STEAM-BALANCE) (DESC "glass bob")
 (SYNONYM BOB PLUMB WEIGHT) (ADJECTIVE GLASS)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-GLASS-BOB-F)>

<OBJECT PW-WIRE-SIEVE (IN PW-CRUMB-CHUTE) (DESC "wire sieve")
 (SYNONYM MESH SIEVE STRAINER) (ADJECTIVE WIRE)
 (FLAGS NDESCBIT) (INTERACTIONS "move") (ACTION PW-WIRE-SIEVE-F)>

<OBJECT PW-RUBBER-GASKET (IN PW-PROOFING-GALLERY) (DESC "rubber gasket")
 (SYNONYM GASKET SEAL WASHER) (ADJECTIVE RUBBER)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION PW-RUBBER-GASKET-F)>

<OBJECT PW-NOTCHED-PADDLE (IN PW-KNEADING-LEDGE) (DESC "notched paddle")
 (SYNONYM BLADE PADDLE SPATULA) (ADJECTIVE NOTCHED)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION PW-NOTCHED-PADDLE-F)>

<OBJECT PW-SILVER-COIL-FIXTURE (IN PW-SILVER-COIL) (DESC "silver coil")
 (SYNONYM COIL HELIX SPRING) (ADJECTIVE SILVER)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION PW-SILVER-COIL-FIXTURE-F)>

<OBJECT PW-STRIPED-OVEN-DOOR (IN PW-TEST-OVEN) (DESC "striped oven door")
 (SYNONYM DOOR HATCH OVEN) (ADJECTIVE OVEN STRIPED)
 (FLAGS NDESCBIT DOORBIT) (INTERACTIONS "open") (ACTION PW-STRIPED-OVEN-DOOR-F)>

<OBJECT PW-WOODEN-CUP (IN PW-KETTLE-LISTENING-STOP) (DESC "wooden cup")
 (SYNONYM CUP MUG VESSEL) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION PW-WOODEN-CUP-F)>

; === WRONG FORECASTS ARCHIVE FIXTURES ===

<OBJECT PW-FOLDED-INTAKE-FORM (IN PW-INTAKE-RAIL) (DESC "folded intake form")
 (SYNONYM FORM SHEET) (ADJECTIVE FOLDED INTAKE)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION PW-FOLDED-INTAKE-FORM-F)>

<OBJECT PW-UNMAILED-TRAY-FIXTURE (IN PW-UNMAILED-TRAY) (DESC "unmailed tray")
 (SYNONYM BASKET SORTER TRAY) (ADJECTIVE UNMAILED)
 (FLAGS NDESCBIT) (INTERACTIONS "search") (ACTION PW-UNMAILED-TRAY-FIXTURE-F)>

<OBJECT PW-WAX-CARBON-SHEET (IN PW-CARBON-STAIR) (DESC "wax carbon sheet")
 (SYNONYM CARBON PAGE SHEET) (ADJECTIVE CARBON WAX)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION PW-WAX-CARBON-SHEET-F)>

<OBJECT PW-FROSTED-VIEWING-PANE (IN PW-WATERMARK-WELL) (DESC "frosted viewing pane")
 (SYNONYM GLASS PANE SCREEN) (ADJECTIVE FROSTED VIEWING)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-FROSTED-VIEWING-PANE-F)>

<OBJECT PW-CLAY-PAPERWEIGHT (IN PW-WEIGHT-SHELF) (DESC "clay paperweight")
 (SYNONYM PAPERWEIGHT WEIGHT) (ADJECTIVE CLAY)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION PW-CLAY-PAPERWEIGHT-F)>

<OBJECT PW-CROOKED-LETTER (IN PW-TYPESET-CAGE) (DESC "crooked letter")
 (SYNONYM LETTER SORT TYPE) (ADJECTIVE CROOKED)
 (FLAGS NDESCBIT) (INTERACTIONS "press") (ACTION PW-CROOKED-LETTER-F)>

<OBJECT PW-BLANK-SPINE (IN PW-UNISSUED-SHELF) (DESC "blank spine")
 (SYNONYM BINDER LEDGER SPINE) (ADJECTIVE BLANK)
 (FLAGS NDESCBIT DOORBIT) (INTERACTIONS "open") (ACTION PW-BLANK-SPINE-F)>

<OBJECT PW-FRINGE-INDEX-CARD (IN PW-QUIET-INDEX) (DESC "fringe index card")
 (SYNONYM CARD INDEX TAB) (ADJECTIVE FRINGE INDEX)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION PW-FRINGE-INDEX-CARD-F)>

<OBJECT PW-WOOL-BOOKMARK (IN PW-HIGH-WITNESS-SHELF) (DESC "wool bookmark")
 (SYNONYM BOOKMARK RIBBON TASSEL) (ADJECTIVE WOOL)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION PW-WOOL-BOOKMARK-F)>

<OBJECT PW-INK-ROLLER (IN PW-FOOTNOTE-PRESS) (DESC "ink roller")
 (SYNONYM BRAYER CYLINDER ROLLER) (ADJECTIVE INK)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-INK-ROLLER-F)>

<OBJECT PW-BRASS-CATCH (IN PW-CORRECTION-SLOT) (DESC "brass catch")
 (SYNONYM CATCH LATCH SLOT) (ADJECTIVE BRASS)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION PW-BRASS-CATCH-F)>

<OBJECT PW-DAMP-BROADSHEET (IN PW-PROOF-BENCH) (DESC "damp broadsheet")
 (SYNONYM BROADSHEET NEWSPAPER PRINT) (ADJECTIVE DAMP)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION PW-DAMP-BROADSHEET-F)>

; === QUIET AIR GROUNDS FIXTURES ===

<OBJECT PW-WOOL-LINE (IN PW-HUSH-WALK) (DESC "wool line")
 (SYNONYM BARRIER CORD LINE) (ADJECTIVE WOOL)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION PW-WOOL-LINE-F)>

<OBJECT PW-SHALLOW-HUSH-CUP (IN PW-SLEEPING-RAIL) (DESC "shallow hush cup")
 (SYNONYM CUP SAUCER) (ADJECTIVE HUSH SHALLOW)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION PW-SHALLOW-HUSH-CUP-F)>

<OBJECT PW-QUILT-TALLY (IN PW-COT-ALCOVE) (DESC "quilt tally")
 (SYNONYM PATCH QUILT TALLY) (ADJECTIVE QUILT)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION PW-QUILT-TALLY-F)>

<OBJECT PW-MINIATURE-DRUM (IN PW-PAPER-WEATHER-THEATER) (DESC "miniature drum")
 (SYNONYM DRUM HIDE) (ADJECTIVE MINIATURE)
 (FLAGS NDESCBIT) (INTERACTIONS "knock") (ACTION PW-MINIATURE-DRUM-F)>

<OBJECT PW-QUIET-CANOPY (IN PW-SHADE-FRAME) (DESC "quiet canopy")
 (SYNONYM AWNING CANOPY SHADE) (ADJECTIVE QUIET)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION PW-QUIET-CANOPY-F)>

<OBJECT PW-CORK-KNOCKER (IN PW-SOFT-KNOCK-STOP) (DESC "cork knocker")
 (SYNONYM KNOCKER STRIKER) (ADJECTIVE CORK)
 (FLAGS NDESCBIT) (INTERACTIONS "knock") (ACTION PW-CORK-KNOCKER-F)>

<OBJECT PW-DRY-MIRROR (IN PW-RAIN-MANTEL) (DESC "dry mirror")
 (SYNONYM MIRROR REFLECTOR) (ADJECTIVE DRY)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION PW-DRY-MIRROR-F)>

<OBJECT PW-CHALK-MARK (IN PW-CAESURA-ARCH) (DESC "chalk mark")
 (SYNONYM MARK PAUSE STRIPE) (ADJECTIVE CHALK)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION PW-CHALK-MARK-F)>

<OBJECT PW-OAK-SLIDER (IN PW-PAIRING-PLACE) (DESC "oak slider")
 (SYNONYM SHUTTER SLIDER) (ADJECTIVE OAK)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION PW-OAK-SLIDER-F)>

<OBJECT PW-CHIPPED-TEAPOT (IN PW-SHELTER-KITCHENETTE) (DESC "chipped teapot")
 (SYNONYM KETTLE POT TEAPOT) (ADJECTIVE CHIPPED)
 (FLAGS NDESCBIT) (INTERACTIONS "smell") (ACTION PW-CHIPPED-TEAPOT-F)>

<OBJECT PW-GREEN-NAME-PEG (IN PW-CONSENT-BOARD) (DESC "green name peg")
 (SYNONYM PEG PIN) (ADJECTIVE GREEN NAME)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-GREEN-NAME-PEG-F)>

<OBJECT PW-PATCHED-BLANKET (IN PW-WEST-BLANKET-STOP) (DESC "patched blanket")
 (SYNONYM BLANKET COVER THROW) (ADJECTIVE PATCHED)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION PW-PATCHED-BLANKET-F)>

; === LAUNDRY RINSE FIXTURES ===

<OBJECT PW-RINSE-MAT (IN PW-RINSE-LANDING) (DESC "striped rinse mat")
 (SYNONYM MAT RUG) (ADJECTIVE STRIPED RINSE WET)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 20)
 (INTERACTIONS "look under,look on,walk across") (ACTION PW-RINSE-MAT-F)>

<OBJECT PW-MAT-UNDERSIDE (IN PW-RINSE-LANDING) (DESC "underside") (SYNONYM UNDERSIDE)
 (FLAGS INVISIBLE NDESCBIT CONTBIT OPENBIT)>

<OBJECT PW-CORNER-TILE (IN PW-MAT-UNDERSIDE) (DESC "notched corner tile")
 (SYNONYM TILE WEIGHT STONE) (ADJECTIVE NOTCHED CORNER)
 (FLAGS TAKEBIT INVISIBLE) (INTERACTIONS "PUT-ON:PW-RINSE-MAT;PUT-UNDER:PW-RINSE-MAT") (ACTION PW-CORNER-TILE-F)>

<OBJECT PW-SLEEVE-WIRE (IN PW-SPAN-WALK) (DESC "sloping sleeve wire")
 (SYNONYM WIRE RUNNEL) (ADJECTIVE SLOPING SLEEVE)
 (FLAGS NDESCBIT) (INTERACTIONS "touch,listen") (ACTION PW-SLEEVE-WIRE-F)>

<OBJECT PW-SECOND-TRAY (IN PW-RINSE-TRAY) (DESC "shallow rinse tray")
 (SYNONYM TRAY PAN) (ADJECTIVE SHALLOW RINSE)
 (FLAGS NDESCBIT) (INTERACTIONS "search,listen") (ACTION PW-SECOND-TRAY-F)>

<OBJECT PW-LINEN-TAG (IN PW-RINSE-TRAY) (DESC "stitched linen tag")
 (SYNONYM TAG LABEL) (ADJECTIVE STITCHED LINEN)
 (FLAGS NDESCBIT) (INTERACTIONS "read,touch") (ACTION PW-LINEN-TAG-F)>

; === SHADE WALK FIXTURES ===

<OBJECT PW-HEM-FLAG (IN PW-CUT-HEM) (DESC "slit wind flag")
 (SYNONYM FLAG PENNANT) (ADJECTIVE SLIT WIND WET) (FLAGS NDESCBIT) (ACTION PW-HEM-FLAG-F)>

<OBJECT PW-BRAKE-SPOOL (IN PW-SPOOL-DOCK) (DESC "wooden brake spool")
 (SYNONYM SPOOL DRUM) (ADJECTIVE WOODEN BRAKE) (FLAGS NDESCBIT) (ACTION PW-BRAKE-SPOOL-F)>

<OBJECT PW-BRAKE-PEG (IN PW-SPOOL-DOCK) (DESC "orange brake peg")
 (SYNONYM PEG HANDLE) (ADJECTIVE ORANGE BRAKE) (FLAGS NDESCBIT) (ACTION PW-BRAKE-PEG-F)>

<OBJECT PW-TANSY (IN PW-STITCH-ROOM) (DESC "Tansy the mender")
 (SYNONYM TANSY MENDER) (ADJECTIVE TANSY) (FLAGS ACTORBIT NDESCBIT) (ACTION PW-TANSY-F)>

<OBJECT PW-PATTERN-CUSHION (IN PW-STITCH-ROOM) (DESC "pattern cushion")
 (SYNONYM CUSHION PILLOW PATTERN) (ADJECTIVE PATTERN OLD) (FLAGS NDESCBIT) (ACTION PW-PATTERN-CUSHION-F)>

<OBJECT PW-SHADOW-RAIL (IN PW-SHADOW-WALK) (DESC "shadow rail")
 (SYNONYM RAIL RAILING) (ADJECTIVE SHADOW) (FLAGS NDESCBIT) (ACTION PW-SHADOW-RAIL-F)>

<OBJECT PW-DOCK-BELL (IN PW-BELL-DOCK) (DESC "clapperless bell")
 (SYNONYM BELL CUP) (ADJECTIVE CLAPPERLESS DOCK) (FLAGS NDESCBIT) (ACTION PW-DOCK-BELL-F)>

<OBJECT PW-FELT-JAWS (IN PW-HALFWAY-BRACKET) (DESC "felt jaws")
 (SYNONYM JAWS STOP) (ADJECTIVE FELT) (FLAGS PLURALBIT NDESCBIT) (ACTION PW-FELT-JAWS-F)>

<OBJECT PW-SHADE-BODY (IN PW-SPOOL-DOCK) (DESC "shade carriage")
 (SYNONYM SHADE CARRIAGE CABIN) (ADJECTIVE TRAVELLING) (FLAGS VEHBIT) (DESCFCN PW-SHADE-DESC) (ACTION PW-SHADE-BODY-F)>

<OBJECT PW-CANVAS-SAIL (IN PW-SHADE-CABIN) (DESC "reversible canvas sail")
 (SYNONYM SAIL CANVAS) (ADJECTIVE REVERSIBLE CANVAS) (FLAGS NDESCBIT OPENBIT TURNBIT) (ACTION PW-CANVAS-SAIL-F)>

<OBJECT PW-SHADE-RELEASE (IN PW-SHADE-CABIN) (DESC "gray launch cord")
 (SYNONYM CORD LINE RELEASE) (ADJECTIVE GRAY GREY LAUNCH) (FLAGS NDESCBIT) (ACTION PW-SHADE-RELEASE-F)>

<OBJECT PW-SEAT-SLIT (IN PW-SHADE-CABIN) (DESC "seat slit")
 (SYNONYM SLIT WINDOW) (ADJECTIVE NARROW SEAT) (FLAGS NDESCBIT) (ACTION PW-SEAT-SLIT-F)>

; === LISTENING CORNER FIXTURES ===

<OBJECT PW-THUMB-RAIL (IN PW-THUMB-LADDER) (DESC "thumb-worn rail")
 (SYNONYM RAIL HANDRAIL) (ADJECTIVE THUMB WORN)
 (FLAGS NDESCBIT) (ACTION PW-THUMB-RAIL-F)>

<OBJECT PW-NERI (IN PW-GLOVE-BENCH) (DESC "Neri")
 (SYNONYM NERI MENDER) (FLAGS ACTORBIT NDESCBIT)
 (INTERACTIONS "SHOW:PW-WORK-THIMBLE;GIVE:PW-WORK-THIMBLE") (ACTION PW-NERI-F)>

<OBJECT PW-THUMB-CUP (IN PW-GLOVE-BENCH) (DESC "thumb cup")
 (SYNONYM CUP DISH) (ADJECTIVE THUMB SHALLOW)
 (FLAGS CONTBIT OPENBIT SURFACEBIT NDESCBIT) (CAPACITY 10) (ACTION PW-THUMB-CUP-F)>

<OBJECT PW-CROOKED-TUBE (IN PW-LISTEN-POCKET) (DESC "crooked speaking tube")
 (SYNONYM TUBE HORN) (ADJECTIVE SPEAKING CROOKED)
 (FLAGS NDESCBIT) (ACTION PW-CROOKED-TUBE-F)>

<OBJECT PW-CHIMNEY-WIRE (IN PW-CHIMNEY-EAR) (DESC "split chimney wire")
 (SYNONYM WIRE SPLIT) (ADJECTIVE CHIMNEY SPLIT)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 10) (ACTION PW-CHIMNEY-WIRE-F)>

<OBJECT PW-FELT-SEAM (IN PW-DARNING-SHELF) (DESC "curled felt seam")
 (SYNONYM SEAM FELT COVER) (ADJECTIVE FELT CURLED)
 (FLAGS NDESCBIT) (ACTION PW-FELT-SEAM-F)>

<OBJECT PW-WORK-THIMBLE (IN PW-DARNING-SHELF) (DESC "blue working thimble")
 (SYNONYM THIMBLE CAP) (ADJECTIVE BLUE WORK WORKING OLD)
 (FLAGS TAKEBIT INVISIBLE) (INTERACTIONS "PUT-ON:PW-CHIMNEY-WIRE;SHOW:PW-NERI;GIVE:PW-NERI") (ACTION PW-WORK-THIMBLE-F)>

; === KITE RACK FIXTURES ===

<OBJECT PW-HOOK-GLINT (IN PW-KITE-LEDGE) (DESC "distant brass hook")
 (SYNONYM HOOK GLINT) (ADJECTIVE DISTANT BRASS) (FLAGS NDESCBIT) (ACTION PW-HOOK-GLINT-F)>

<OBJECT PW-SNAG-POST (IN PW-HOOK-RAILING) (DESC "low iron post")
 (SYNONYM POST RAILING) (ADJECTIVE LOW IRON) (FLAGS NDESCBIT) (ACTION PW-SNAG-POST-F)>

<OBJECT PW-BRASS-HOOK (IN PW-HOOK-RAILING) (DESC "small brass hook")
 (SYNONYM HOOK CLIP) (ADJECTIVE SMALL BRASS KITE) (FLAGS TAKEBIT)
 (INTERACTIONS "PUT-ON:PW-ORANGE-BRIDLE;SHOW:PW-MOSS") (ACTION PW-BRASS-HOOK-F)>

<OBJECT PW-MOSS (IN PW-BREAD-TIN-ROOF) (DESC "Moss")
 (SYNONYM MOSS KITEMAKER) (FLAGS NDESCBIT ACTORBIT) (INTERACTIONS "SHOW:PW-BRASS-HOOK") (ACTION PW-MOSS-F)>

<OBJECT PW-DRYING-SHUTTERS (IN PW-BREAD-TIN-ROOF) (DESC "drying shutters")
 (SYNONYM SHUTTERS SLATS) (ADJECTIVE DRYING TINY) (FLAGS PLURALBIT NDESCBIT) (ACTION PW-DRYING-SHUTTERS-F)>

<OBJECT PW-LEANING-BOARD (IN PW-SADDLE-CORNER) (DESC "leaning board")
 (SYNONYM BOARD DEFLECTOR) (ADJECTIVE LEANING) (FLAGS NDESCBIT) (ACTION PW-LEANING-BOARD-F)>

<OBJECT PW-FLUTE-GRILLE (IN PW-TIN-FLUTE) (DESC "slit grille")
 (SYNONYM GRILLE SLIT) (ADJECTIVE SLIT TIN) (FLAGS NDESCBIT) (ACTION PW-FLUTE-GRILLE-F)>

<OBJECT PW-LAMP-SLING (IN PW-CATCH-BENCH) (DESC "lamp sling")
 (SYNONYM SLING BAG POUCH) (ADJECTIVE LAMP SAGGING) (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 15) (ACTION PW-LAMP-SLING-F)>

<OBJECT PW-BARE-RAFTER (IN PW-RAFTER-RUN) (DESC "bare rafter")
 (SYNONYM RAFTER BEAM) (ADJECTIVE BARE UNPAINTED) (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 15) (ACTION PW-BARE-RAFTER-F)>

; === CURL’S GARDEN FIXTURES ===

<OBJECT PW-POTTED-BRICKS (IN PW-POTLIP) (DESC "potted bricks")
 (SYNONYM BRICKS BLOCKS) (ADJECTIVE POTTED) (FLAGS NDESCBIT PLURALBIT) (ACTION PW-POTTED-BRICKS-F)>

<OBJECT PW-CURL (IN PW-PEBBLE-SHELF) (DESC "Curl the pill bug")
 (SYNONYM CURL BUG PILLBUG WOODLOUSE) (ADJECTIVE PILL GRAY GREY SMALL)
 (FLAGS ACTORBIT) (INTERACTIONS "GIVE:PW-SEED-HUSK;SHOW:PW-SEED-HUSK")
 (DESCFCN PW-CURL-DESC) (ACTION PW-CURL-F)>

<OBJECT PW-PEBBLE-PATTERNS (IN PW-PEBBLE-SHELF) (DESC "white-sided pebbles")
 (SYNONYM PEBBLES STONES) (ADJECTIVE WHITE SIDED COLD) (FLAGS NDESCBIT PLURALBIT) (ACTION PW-PEBBLE-PATTERNS-F)>

<OBJECT PW-SEED-SIEVE (IN PW-SEED-COAT-TABLE) (DESC "seed sieve")
 (SYNONYM SIEVE SCREEN) (ADJECTIVE SEED) (FLAGS NDESCBIT) (ACTION PW-SEED-SIEVE-F)>

<OBJECT PW-SEED-HUSK (IN PW-SEED-COAT-TABLE) (DESC "soft seed husk")
 (SYNONYM HUSK COAT WRAPPER) (ADJECTIVE SOFT SEED)
 (FLAGS TAKEBIT INVISIBLE) (INTERACTIONS "PUT-ON:PW-FEEDING-SAUCER;SHOW:PIP,PW-CURL;GIVE:PW-CURL") (ACTION PW-SEED-HUSK-F)>

<OBJECT PW-PAPER-ROOF (IN PW-PAPER-ROOT-DEN) (DESC "paper packet roof")
 (SYNONYM ROOF PACKET COVER) (ADJECTIVE PAPER PACKET) (FLAGS NDESCBIT) (ACTION PW-PAPER-ROOF-F)>

<OBJECT PW-BEAN-THREAD (IN PW-BEAN-SCREEN-ROOM) (DESC "bean-thread screen")
 (SYNONYM SCREEN SHADE) (ADJECTIVE BEAN THREAD HINGED)
 (FLAGS NDESCBIT TURNBIT) (ACTION PW-BEAN-THREAD-F)>

<OBJECT PW-FEEDING-SAUCER (IN PW-BEAN-SCREEN-ROOM) (DESC "feeding saucer")
 (SYNONYM SAUCER PLATE) (ADJECTIVE FEEDING LITTLE)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 12) (ACTION PW-FEEDING-SAUCER-F)>

<OBJECT PW-STEPPING-STONE (IN PW-GUTTER-CROSSING) (DESC "long stepping stone")
 (SYNONYM STONE STEP) (ADJECTIVE LONG STEPPING) (FLAGS NDESCBIT) (ACTION PW-STEPPING-STONE-F)>

; === BREATH LOFT FIXTURES ===

<OBJECT PW-WARM-STONES (IN PW-WARM-STEP) (DESC "baked stair stones")
 (SYNONYM STONES STEPS) (ADJECTIVE BAKED STAIR) (FLAGS PLURALBIT NDESCBIT) (ACTION PW-WARM-STONES-F)>

<OBJECT PW-WHITE-BELLOWS (IN PW-BELLOWS-LANDING) (DESC "white bellows")
 (SYNONYM BELLOWS PUMP) (ADJECTIVE WHITE) (FLAGS PLURALBIT NDESCBIT) (ACTION PW-WHITE-BELLOWS-F)>

<OBJECT PW-PROOFING-SLATE (IN PW-DOUGH-NOOK) (DESC "proofing slate")
 (SYNONYM SLATE DOUGH) (ADJECTIVE PROOFING COVERED) (FLAGS NDESCBIT) (ACTION PW-PROOFING-SLATE-F)>

<OBJECT PW-CLAY-PIPE (IN PW-COLD-CRAWL) (DESC "bent clay pipe")
 (SYNONYM PIPE LINE) (ADJECTIVE BENT CLAY) (FLAGS NDESCBIT) (ACTION PW-CLAY-PIPE-F)>

<OBJECT PW-FORKED-DAMPER (IN PW-AIR-DIAL) (DESC "forked brass damper")
 (SYNONYM DAMPER FORK DIAL) (ADJECTIVE FORKED BRASS AIR) (FLAGS NDESCBIT TURNBIT) (ACTION PW-FORKED-DAMPER-F)>

<OBJECT PW-HIGH-SHUTTER (IN PW-CLOTH-LOFT) (DESC "high shutter")
 (SYNONYM SHUTTER WINDOW) (ADJECTIVE HIGH) (FLAGS NDESCBIT) (ACTION PW-HIGH-SHUTTER-F)>

<OBJECT PW-SAIL-LINING (IN PW-CLOTH-LOFT) (DESC "damp sail lining")
 (SYNONYM LINING CLOTH) (ADJECTIVE DAMP SAIL) (FLAGS NDESCBIT) (ACTION PW-SAIL-LINING-F)>

<OBJECT PW-THREAD-BRIDGE (IN PW-SEAM-BRIDGE) (DESC "stitched bridge")
 (SYNONYM BRIDGE STITCHES) (ADJECTIVE STITCHED SEAM) (FLAGS NDESCBIT) (ACTION PW-THREAD-BRIDGE-F)>


<OBJECT PW-STOVE (IN KITCHEN) (DESC "iron stove")
 (SYNONYM STOVE OVEN) (ADJECTIVE IRON HOT)
 (FLAGS NDESCBIT) (ACTION PW-STOVE-F)>
