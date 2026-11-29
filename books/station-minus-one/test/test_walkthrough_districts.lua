-- Play the expanded map through the real parser. Traverse each navigable
-- exit and verify its reverse; probe both authored verbs in every new room.
local W = require("tests.story_walk")
local w = W.new("books.station-minus-one.station-minus-one")
local env = w.env
assert(env.require("books.station-minus-one.companion"))
local rooms = {
  ["SN_NOTICE"] = {"examine inspection drum", "The reel carries the reader from the outer entrance to the first platform. Someone has spliced one turn of copper into the usual grey wire.", "turn inspection drum", "The copper turn winds past the shutter. On the old movement counter it registers one extra opening without the shutter moving.", {{"down", "up", "TICKET_HALL"}, {"east", "west", "SN_SIGNAL_SLIP"}, {"south", "north", "SN_LAUNDER"}}},
  ["SN_SIGNAL_SLIP"] = {"examine dispatch slip", "One end of the slip is torn along a row of perforations. The printed end is still legible.", "read dispatch slip", "Tuesday late working: delayed at gauge unless given a call-back. The packet for Station Minus One is signed N. Vale.", {{"west", "east", "SN_NOTICE"}, {"south", "north", "SN_COAT"}}},
  ["SN_COAT"] = {"examine platform coat", "The left sleeve has a grease patch at exactly the height of a winding drum.", "search platform coat", "The pocket contains a paper lining, not a loose note. Someone has embroidered N.V. through both layers, using red signal thread.", {{"north", "south", "SN_SIGNAL_SLIP"}, {"west", "east", "SN_LAUNDER"}, {"ne", "sw", "SN_LENGTH"}}},
  ["SN_LAUNDER"] = {"examine wick basket", "Everything in the basket is carefully sorted by length, except for a new wick bent round the edge.", "look under wick basket", "Under it is a flat burn mark in the shape of a rail key. The wick was being kept as a replacement for the old station's siding lamp.", {{"east", "west", "SN_COAT"}, {"south", "north", "SN_TILE"}, {"north", "south", "SN_NOTICE"}}},
  ["SN_TILE"] = {"examine diagram tile", "The line dividing upper and lower platforms is painted in permanent blue.", "rub diagram tile", "White dust comes off on your thumb. The blue line continues behind the erased stop and joins the old arrival route.", {{"north", "south", "SN_LAUNDER"}, {"east", "west", "SN_HINGE"}, {"south", "north", "SN_TEACARD"}}},
  ["SN_HINGE"] = {"examine iron hinge", "The hinge is well greased but sprung slightly open; the tension comes from the far end of the corridor.", "listen to iron hinge", "The knocks are spaced like the main bell's call, not like a part rattled by the wind.", {{"west", "east", "SN_TILE"}, {"south", "north", "SN_GLOVE"}}},
  ["SN_GLOVE"] = {"examine fabric glove", "A small glove, child's size, with a holdfast loop sewn at the wrist.", "touch fabric glove", "It is warmer inside. Only the fingertips are frozen, as if the glove was pulled off by someone handling an outdoor latch.", {{"north", "south", "SN_HINGE"}, {"west", "east", "SN_TEACARD"}}},
  ["SN_TEACARD"] = {"examine porcelain token", "A painted cup and the initials N.V. show on opposite faces of the token.", "rub porcelain token", "You can make out two chips along its rim. This is the sort of cafe tally staff turned over at the start and end of a shift.", {{"east", "west", "SN_GLOVE"}, {"north", "south", "SN_TILE"}, {"west", "east", "SN_GRIT"}}},
  ["SN_GRATE"] = {"examine floor grate", "The grate is hung on two steel straps, leaving room underneath for the old signalling conduit.", "knock on floor grate", "Three sharp taps go down the straps. Two come back from the right and one, much later, from below.", {{"west", "east", "GAUGE_ROOM"}, {"east", "west", "SN_LENGTH"}}},
  ["SN_LENGTH"] = {"examine wire clamp", "The clamp can pivot to grip either one conductor or both. Setting it across both would short the return path.", "turn wire clamp", "You lift the jaw and swing it onto the bare conductor. The buzz at the desk stops; something unmistakably metallic keeps ringing down the rail.", {{"west", "east", "SN_GRATE"}, {"north", "south", "SN_PROOFTAP"}, {"sw", "ne", "SN_COAT"}, {"east", "west", "SN_CONTACT"}}},
  ["SN_PROOFTAP"] = {"examine proof bell", "The bell has one hammer and two different stop blocks, giving it an alarm and an answer.", "ring proof bell", "One strike. From the metal underfoot comes the two-part answer, separated by time enough to close a switch. No echo could have waited to do that.", {{"south", "north", "SN_LENGTH"}, {"east", "west", "SN_REED"}}},
  ["SN_REED"] = {"examine bent reed", "The reed's own frequency is marked by a pencil line and it keeps crossing the mark without touching.", "listen to bent reed", "Through the mica you hear it beating against a signal almost as strong as its own. One was started on a much warmer rail.", {{"west", "east", "SN_PROOFTAP"}, {"south", "north", "SN_CONTACT"}}},
  ["SN_CONTACT"] = {"examine contact screw", "The screw bears against the outer pickup. Its faint notch identifies the position that isolates the next block.", "turn contact screw", false, {{"north", "south", "SN_REED"}, {"east", "west", "SN_BAFFLE"}, {"west", "east", "SN_LENGTH"}}},
  ["SN_BAFFLE"] = {"examine hinged baffle", "The upper hinge is warmer than the lower; the companion ladder runs right under this wall.", "close hinged baffle", "Against the felt the noise falls away. What remains is pitched too low to travel in air. The passenger signals are being carried by the structure.", {{"west", "east", "SN_CONTACT"}, {"south", "north", "SN_DRIP"}, {"north", "south", "SN_LEDGER"}}},
  ["SN_DRIP"] = {"examine drip pipe", "There is ice on the drain, but none over its calibrated graduation. A hand has warmed the metal there recently.", "rub drip pipe", "The old calibration number appears in brass: one low pulse and then two. The same sequence has been scratched beside the proof bell.", {{"north", "south", "SN_BAFFLE"}, {"west", "east", "SN_OUTLET"}, {"east", "west", "SN_RUNNER"}}},
  ["SN_OUTLET"] = {"examine bus isolator", "The isolator leaves the old fallback wire connected even when the station amplifier is cold.", "pull bus isolator", "With the modern amplifier cut off, the thin line along the rail remains live. This is the circuit for a warning when no valid platform can take the train.", {{"east", "west", "SN_DRIP"}, {"west", "east", "SN_RAMP"}}},
  ["SN_GRIT"] = {"examine grit hopper", "Dry sand gives a wheel something to grip. The hopper has been filled from bags marked for a line south of the colony.", "search grit hopper", "Near the neck the surface has tunnelled in. Someone tested the train brakes recently without leaving any wheel marks this side of the platform.", {{"north", "south", "SN_LAMP"}, {"east", "west", "SN_TEACARD"}, {"ne", "sw", "SN_RAMP"}}},
  ["SN_LAMP"] = {"examine lamp shutter", "The shutter restricts the beam to drivers on the old cross-tunnel. It only needs enough light to show an open siding.", "open lamp shutter", "The beam leaks through three square holes in the shutter and lays out a little ladder on the opposite wall.", {{"south", "north", "SN_GRIT"}, {"west", "east", "SN_JOINT"}}},
  ["SN_JOINT"] = {"examine expansion plate", "Both ends have marks made by a tracking pencil. At rest they should be exactly an inch apart.", "touch expansion plate", "The plate moves a fraction to follow the warmer rail. The return is carrying actual heat, not just the shape of the original transmission.", {{"east", "west", "SN_LAMP"}, {"south", "north", "SN_BRAKE"}, {"ne", "sw", "SN_SLEET"}}},
  ["SN_BRAKE"] = {"examine hand brake", "This lever operated a test bogie. Someone has marked the amount of travel needed to stop it on ice.", "pull hand brake", "The ratchet holds on the fourth tooth, not the third. You would never put passengers on a train that hadn't been tested from this slope.", {{"north", "south", "SN_JOINT"}, {"west", "east", "SN_SLEET"}, {"south", "north", "SN_COATWIRE"}}},
  ["SN_SLEET"] = {"examine vent frame", "A vent for the switch heaters, not the warm-air main. It has only one visible vane.", "look behind vent frame", "A second vane hangs behind it. Its wire runs up to the station's old independent power, not the modern switch heater.", {{"east", "west", "SN_BRAKE"}, {"south", "north", "SN_SLEEPER"}, {"sw", "ne", "SN_JOINT"}}},
  ["SN_SLEEPER"] = {"examine test sleeper", "The split widens across one knot but the solid half stays fast against the mounting.", "knock on test sleeper", "The good half sings. The split half is dead. A rail signal has to cross a connection sound enough to ring, not just a strip of metal in the right place.", {{"north", "south", "SN_SLEET"}, {"east", "west", "SN_COATWIRE"}}},
  ["SN_COATWIRE"] = {"examine ice gauge", "Its working scale is visible through a strip of glass sweating on the inside.", "read ice gauge", "Three different staff hands have written readings for the same hour. Each shows a warm train arrived here without an open station.", {{"east", "west", "LOWER_PLATFORM"}, {"west", "east", "SN_SLEEPER"}, {"south", "north", "SN_DRAINPLUG"}, {"north", "south", "SN_BRAKE"}}},
  ["SN_DRAINPLUG"] = {"examine sump plug", "The handle also throws the drainage bypass, keeping the walking path from icing over.", "pull sump plug", false, {{"north", "south", "SN_COATWIRE"}, {"south", "north", "SN_RADIANT"}}},
  ["SN_RAMP"] = {"examine iron chock", "Heavy enough for a full cage, but small enough to fit between the old gauge rails.", "pull iron chock", "One pull seats it into a fine groove. Someone arranged this ramp to keep a car still while someone below opens its door.", {{"north", "south", "SN_CAGE"}, {"east", "west", "SN_OUTLET"}, {"sw", "ne", "SN_GRIT"}, {"se", "nw", "SN_BYPASS", "SN_BYPASS_OPEN"}}},
  ["SN_CAGE"] = {"examine cargo clasp", "A hinged clasp whose stamping is clearer than the rest of the locker.", "open cargo clasp", "The plate inside says MEDICAL, not FREIGHT. It was made for a container with a port at bed height.", {{"south", "north", "SN_RAMP"}, {"east", "west", "SN_BUNK"}}},
  ["SN_BUNK"] = {"examine leather sling", "Wide enough to support a person's knees. Someone added short wide ties so a porter could move it alone.", "touch leather sling", "Your hand fits the same hollows as earlier hands. There are four sets, not the two a formal crew would have been given.", {{"west", "east", "SN_CAGE"}, {"north", "south", "SN_DOCKET"}, {"east", "west", "SN_TRAY"}}},
  ["SN_DOCKET"] = {"examine late docket", "The paper underneath the glass carries a purple goods stamp and a blank destination field.", "read late docket", "Two patient transfers marked cancelled after departure. The last pencilled instruction says keep the second seat warm.", {{"south", "north", "SN_BUNK"}, {"west", "east", "SN_PULLEY"}, {"east", "west", "SN_STAMP"}}},
  ["SN_PULLEY"] = {"examine rope pulley", "The pulley has two channels of very different widths; the newer one is for a single lift cable.", "turn rope pulley", "One easy turn moves the small carrier below. A human load doesn't need the big gear the freight list calls for.", {{"east", "west", "SN_DOCKET"}, {"north", "south", "SN_BOGIE"}}},
  ["SN_BOGIE"] = {"examine axle label", "The axle label is made for a removable vehicle, stamped in block lettering.", "read axle label", "Tuesday acceptance run: this unit never left the works. Whatever was sent down the line yesterday was another vehicle entirely.", {{"south", "north", "SN_PULLEY"}, {"west", "east", "SN_RUNNER"}, {"ne", "sw", "SN_LEDGER"}}},
  ["SN_RUNNER"] = {"examine brass marker", "Black wax fills the old lettering, obscuring where the return lane was meant to meet the main walk.", "rub brass marker", "The direction comes clear: emergency traffic to the annexe must share a warm siding, not wait for a formal arrival.", {{"east", "west", "SN_BOGIE"}, {"south", "north", "SN_TRAY"}, {"west", "east", "SN_DRIP"}}},
  ["SN_TRAY"] = {"examine hand-off tray", "The upper face has no destination marks. The only writing is a line of notches beneath its lip.", "look under hand-off tray", "A notch for each return trip. The last notch is doubled, like a porter expecting to make the trip in both directions tonight.", {{"north", "south", "SN_RUNNER"}, {"west", "east", "SN_BUNK"}, {"east", "west", "SN_REGISTER"}}},
  ["SN_LEDGER"] = {"examine double ledger", "One spine covers a grey register and a yellow register. There is room for both only because the width of the counter was doubled.", "read double ledger", "The left entry says no departure. The right shows two minor injuries checked by N. Vale after arrival. Both pages are countersigned.", {{"west", "east", "SN_STAMP"}, {"south", "north", "SN_BAFFLE"}, {"sw", "ne", "SN_BOGIE"}, {"east", "west", "SN_MIC"}}},
  ["SN_STAMP"] = {"examine date stamp", "It has two hands like a clock, one for the day of departure, one for receipt. They disagree by one day.", "push date stamp", "The press gives a single sound but its arms come down twice. The test receipt would have identical serial letters on two different dates.", {{"east", "west", "SN_LEDGER"}, {"north", "south", "SN_DRAWER"}, {"west", "east", "SN_DOCKET"}}},
  ["SN_DRAWER"] = {"examine call ticket", "The card was written on soft blue paper, with one signature printed from a different nib than the other.", "read call ticket", "Requested stop cancelled by authority. At the bottom, in fountain pen: 'Please leave the tea things out this time.'", {{"south", "north", "SN_STAMP"}, {"east", "west", "SN_RAILMAP"}}},
  ["SN_RAILMAP"] = {"examine rail map", "Raised brass lines track current signalling into the old emergency bypass. Two pins mark a place that isn't a station anymore.", "touch rail map", "One pin is movable. It slides across the gap when you touch it, showing how a warning can get through without a stop coming into existence.", {{"west", "east", "SN_DRAWER"}, {"east", "west", "SN_CHAIRS"}, {"north", "south", "SN_RADIANT"}}},
  ["SN_CHAIRS"] = {"examine appeal bench", "The shorter side has been packed with card to stop it rocking when somebody stands up.", "look under appeal bench", "The shims are carbon copies of appeals. Half concern remembering a stop that never existed on the current timetable.", {{"west", "east", "SN_RAILMAP"}, {"south", "north", "SN_MIC"}}},
  ["SN_MIC"] = {"examine voice tube", "The tube ends in wax rather than a microphone. It was designed to leave a local record when all the electric cables failed.", "listen to voice tube", "The hiss is air drawn along the tube. A touch of lingering vibration repeats two clipped syllables: 'still Tuesday?'", {{"north", "south", "SN_CHAIRS"}, {"east", "west", "SN_TAGS"}, {"west", "east", "SN_LEDGER"}}},
  ["SN_TAGS"] = {"examine exhibit tag", "The string holds it backwards so yesterday's blue stamp cannot show through the black stamp over it.", "read exhibit tag", "The writing names the driver as Nella Vale. The staff member who received her is listed with today's date but no name.", {{"west", "east", "SN_MIC"}, {"south", "north", "SN_REGISTER"}}},
  ["SN_REGISTER"] = {"examine identity wheel", "The wheel offers three settings: unknown, mechanical copy, or named passenger report.", "turn identity wheel", false, {{"north", "south", "SN_TAGS"}, {"west", "east", "SN_TRAY"}, {"east", "west", "SN_RING"}}},
  ["SN_RADIANT"] = {"examine heater manifold", "One side has been blanked off before the modern gauge was fitted. The casing around the blind end is warm.", "touch heater manifold", "The flow goes into the old manifold and comes out somewhere else. Somebody made it possible to heat the old waiting room without bringing a whole platform back.", {{"east", "west", "SN_SALT"}, {"north", "south", "SN_DRAINPLUG"}, {"south", "north", "SN_RAILMAP"}}},
  ["SN_SALT"] = {"examine blue scoop", "Blue grit marks a walking path intended to refreeze under someone else's feet; it isn't for the track.", "turn blue scoop", "A handful rattles into the gap. The underside of the wall is wet where water has been escaping from the sump.", {{"west", "east", "SN_RADIANT"}, {"south", "north", "SN_LOUVER"}}},
  ["SN_LOUVER"] = {"examine room louver", "The louver admits warm air without letting steam cloud a driver's sight line. The tie holds it during transport.", "open room louver", false, {{"north", "south", "SN_SALT"}, {"west", "east", "SN_HEAT"}}},
  ["SN_HEAT"] = {"examine thermal mirror", "The lining throws heat from one side only. A technician used it to check for leaks without clouding plain glass.", "turn thermal mirror", "The long wall appears cold. The warm outline under the opposite floor fits a train at rest, not a hallucination waiting for you to look at it.", {{"east", "west", "SN_LOUVER"}, {"south", "north", "SN_ROLL"}, {"west", "east", "SN_BYPASS"}}},
  ["SN_ROLL"] = {"examine blanket roll", "The nearest blanket is packed for strangers: a broad red seam makes the fastener easy to find in poor light.", "open blanket roll", "It unrolls far enough to show the work tag. Somebody prepared a double order for a train officially carrying only its driver.", {{"north", "south", "SN_HEAT"}, {"east", "west", "SN_SOCKS"}}},
  ["SN_SOCKS"] = {"examine drying sock", "It is an indoor sock; the heel is rubbed white but won't bear ice underfoot.", "touch drying sock", "It is dry along the sole and damp around the cuff. Whoever owns it can stand right beside a drip without being able to leave.", {{"west", "east", "SN_ROLL"}, {"east", "west", "SN_BASIN"}}},
  ["SN_BASIN"] = {"examine wash basin", "One rim is worn away: it was set up for a person to lean on with one hand while another dresses an injury.", "rub wash basin", "Your thumb finds a groove for a shallow hose. This room could receive a person off a stretcher without asking them to stand first.", {{"west", "east", "SN_SOCKS"}, {"south", "north", "SN_BYPASS"}, {"north", "south", "SN_RING"}}},
  ["SN_BYPASS"] = {"examine bypass hatch", "It is too short to climb through, but long enough to swing out once the sump is draining freely.", "open bypass hatch", false, {{"north", "south", "SN_BASIN"}, {"east", "west", "SN_HEAT"}, {"nw", "se", "SN_RAMP", "SN_BYPASS_OPEN"}}},
  ["SN_RING"] = {"examine signal handle", "A single lead runs to the gauge circuit. Pulling the handle sends a low signal without changing the berth interlock.", "pull signal handle", false, {{"north", "south", "SN_PANEL"}, {"west", "east", "SN_REGISTER"}, {"south", "north", "SN_BASIN"}}},
  ["SN_PANEL"] = {"examine blue plug", "A cross-connection from the new route to the old. It has been braced with a card to prevent contact on both sides.", "pull blue plug", "Removing it proves whoever installed the circuit feared a false arrival notice more than an unanswered call.", {{"south", "north", "SN_RING"}, {"east", "west", "SN_CRYSTAL"}, {"west", "east", "SN_WINDOW"}}},
  ["SN_CRYSTAL"] = {"examine glass resonator", "Two scored marks show notes to check for before reporting that the second stop is real.", "listen to glass resonator", "You hear a low, rough pulse and then a thin one. The uneven pair is not the emergency call. It sounds like a keyed response from the transfer desk.", {{"west", "east", "SN_PANEL"}, {"south", "north", "SN_REWIND"}, {"east", "west", "SN_CODING"}}},
  ["SN_REWIND"] = {"examine loop roller", "There is no recording stock on the spindle. A small contact uses the travel of the roller to measure how long the machine would have been running.", "turn loop roller", "The elapsed counter stops at an hour the line's reconstruction calls impossible. At least one clock kept running responsibly.", {{"north", "south", "SN_CRYSTAL"}, {"east", "west", "SN_DUCK"}}},
  ["SN_DUCK"] = {"examine red mouthpiece", "The red cloth kept wet breath out of the pickup. A wire carries its vibrations down to an older part of the station.", "listen to red mouthpiece", "One word comes through, clipped off after the first half: 'school'. Whatever the line is holding, it has conversations, not just mechanical signals.", {{"west", "east", "SN_REWIND"}, {"north", "south", "SN_CODING"}}},
  ["SN_CODING"] = {"examine coded marker", "Each groove programs a note. Straight cuts are short and a diagonal cut would sound the signal for a confirmed hold.", "read coded marker", "Someone erased the diagonal cut. The safer wording uses two short calls and waits for a reply, without promising a berth.", {{"south", "north", "SN_DUCK"}, {"east", "west", "SN_BOXED"}, {"west", "east", "SN_CRYSTAL"}}},
  ["SN_BOXED"] = {"examine station coin", "The loop holds a coin stamped with this station's founding year. It is not part of the fare system.", "rub station coin", "You polish it bright enough to read a name punched through the edge. Nella has travelled this route a long time.", {{"west", "east", "SN_CODING"}, {"south", "north", "SN_CURRENT"}}},
  ["SN_CURRENT"] = {"examine answer key", "This key replies without granting access to the platforms. It was put there for emergency calls from inside an unstable section.", "push answer key", false, {{"north", "south", "SN_BOXED"}, {"south", "north", "SN_BOOTMARKS"}, {"east", "west", "SN_VIEW"}}},
  ["SN_WINDOW"] = {"examine window catch", "The catch is an old screen control, not a window lock. Someone has set it so a person can speak without lifting anything up.", "pull window catch", "Behind it there is a low gap for talking to someone sitting down. It preserves privacy better than the main ticket wickets.", {{"south", "north", "STAFF_ROOM"}, {"north", "south", "SN_STOOL"}, {"east", "west", "SN_PANEL"}, {"west", "east", "SN_DRAWER2"}}},
  ["SN_STOOL"] = {"examine rotating stool", "The stool was designed to face the door or the desk. In one direction its spindle locks where somebody made a hand stop.", "turn rotating stool", "It stops where the second worker could look directly at the lower platform. This was a watch post for company, not security.", {{"south", "north", "SN_WINDOW"}, {"west", "east", "SN_BADGE"}, {"ne", "sw", "SN_STEPSLIP"}}},
  ["SN_BADGE"] = {"examine relief badge", "The letters are small enough that you have to lift the badge a little to read the type.", "read relief badge", "N. Vale, relief driver. It has two sets of holes; the user moved it from a heavy coat to a light uniform.", {{"east", "west", "SN_STOOL"}, {"north", "south", "SN_BED"}}},
  ["SN_BED"] = {"examine linen strap", "A strap for restraining the bed itself. Its hook can be lowered to make a hand rest for an injured passenger.", "pull linen strap", "Lowered, the hook leaves a place to hold the bed up from underneath. Someone expected to unfold it while the other hand held a person.", {{"south", "north", "SN_BADGE"}, {"east", "west", "SN_DRAWER2"}, {"north", "south", "SN_BOOTMARKS"}}},
  ["SN_DRAWER2"] = {"examine shift tally", "The tally has two columns, duty and relief, and one page folded into its spine.", "read shift tally", "Vale relieved the driver once on her own request; a note asks not to erase the name if yesterday's journey has to be cancelled.", {{"west", "east", "SN_BED"}, {"north", "south", "SN_TRAY2"}, {"east", "west", "SN_WINDOW"}}},
  ["SN_TRAY2"] = {"examine milk jug", "Ordinary kitchen enamel, chipped only on the side nearest the handle.", "touch milk jug", "It was turned upside-down while still warm. Somebody didn't expect a second person to arrive with a message so soon.", {{"south", "north", "SN_DRAWER2"}, {"west", "east", "SN_WATERCASE"}}},
  ["SN_WATERCASE"] = {"examine insulated bottle", "The seal is sound. It is just warm enough inside to have come from the relief quarters.", "turn insulated bottle", "Something heavier slides in the bottle: a stopper in a narrow tube, made so passengers can drink without taking their eyes off the rail.", {{"east", "west", "SN_TRAY2"}, {"north", "south", "SN_STEPSLIP"}}},
  ["SN_STEPSLIP"] = {"examine brass footboard", "The raised end is on the downhill side. An exhausted person would not have their weight sent down the stair.", "look under brass footboard", "A child has scratched an arrow for safe feet into the underside. The arrow points toward the heater manifold, not out into the cold.", {{"south", "north", "SN_WATERCASE"}, {"west", "east", "SN_CHECKCOAT"}, {"sw", "ne", "SN_STOOL"}}},
  ["SN_CHECKCOAT"] = {"examine watch plate", "The light is wired to keep a waiter's place rather than call a train for the platform.", "push watch plate", "You press it and a faint amber reflection settles in the steam. The station at least remembers that somebody is waiting.", {{"east", "west", "SN_STEPSLIP"}, {"south", "north", "SN_VIEW"}, {"west", "east", "SN_SLIPKEEPER"}}},
  ["SN_BOOTMARKS"] = {"examine tread sheet", "The rubber holds impressions from two differently sized pairs of boots. Neither is your own.", "read tread sheet", "One print ends before the edge while its smaller partner presses on across it. The train was an ordinary job for at least two people.", {{"east", "west", "SN_MAIL"}, {"north", "south", "SN_CURRENT"}, {"south", "north", "SN_BED"}}},
  ["SN_MAIL"] = {"examine return envelope", "Blank on the outside except for a smudge where a stamp was peeled off.", "open return envelope", "It is addressed to 'me, the first time I come back late.' The writer did not know whether the post would run in the right order.", {{"west", "east", "SN_BOOTMARKS"}, {"east", "west", "SN_SLOT"}, {"north", "south", "SN_RISERVIEW"}}},
  ["SN_SLOT"] = {"examine warrant slot", "Through the slot you can see an old square of daylight that no longer reaches the new parts of the station.", "look behind warrant slot", "The channel opens onto the old call box. A formal order to stop eventually travels along the very same wire as a quiet answer.", {{"west", "east", "SN_MAIL"}, {"north", "south", "SN_FILM"}}},
  ["SN_FILM"] = {"examine timetable glass", "On the near face the line ends here. Through the loose corner, the paper underneath is warmer in exactly the shape of a missing branch.", "look behind timetable glass", "The discarded route carries a small double check beside Tuesday. It was never just a shipping spur.", {{"south", "north", "SN_SLOT"}, {"west", "east", "SN_RIM"}}},
  ["SN_RIM"] = {"examine edge rim", "The curve is for a hand about to steady someone onto a platform without a step. It was a service approach, not a public entry.", "touch edge rim", "The metal is warm on both faces. A train waiting in the fault must be keeping its doors lit long after an ordinary service would close them.", {{"east", "west", "SN_FILM"}, {"north", "south", "SN_CHAINRISE"}, {"ne", "sw", "SN_VIEW"}}},
  ["SN_CHAINRISE"] = {"examine chain fork", "The two branches let one person signal to the upper deck while keeping the platform gate's separate control untouched.", "pull chain fork", "The upper branch shivers; the gate stays still. You do not need to compromise the platform interlock just to say someone is here.", {{"south", "north", "SN_RIM"}, {"east", "west", "SN_RISERVIEW"}}},
  ["SN_RISERVIEW"] = {"examine condensation lens", "The lens only magnifies outside light falling over the platform track. It could not invent a bright object of its own.", "rub condensation lens", "You clear a paper-thin frost line. A warm reflection flashes inside the ice, as if two winch lights just passed each other.", {{"west", "east", "SN_CHAINRISE"}, {"north", "south", "SN_SLIPKEEPER"}, {"south", "north", "SN_MAIL"}}},
  ["SN_SLIPKEEPER"] = {"examine carbon presser", "Two receipts can travel together. They must not be separated until a waiting driver confirms a signature.", "push carbon presser", "The carbon carries an older shift's words: 'count both, whether or not they get off here.'", {{"south", "north", "SN_RISERVIEW"}, {"west", "east", "SN_VIEW"}, {"east", "west", "SN_CHECKCOAT"}}},
  ["SN_VIEW"] = {"examine handrail tablet", "The plate is worn exactly where fingers linger. It is at the height of an arriving passenger's hand.", "read handrail tablet", "The engraved instruction is not a rule about time: 'Hold until the person behind you has their footing.'", {{"east", "west", "SN_SLIPKEEPER"}, {"west", "east", "SN_CURRENT"}, {"north", "south", "SN_CHECKCOAT"}, {"sw", "ne", "SN_RIM"}}},
}
local visited, edges, cards = {}, 0, 0
local function walk(dir, destination)
  local text = w:command(dir)
  assert(env.HERE == env[destination], destination .. " via " .. dir .. ": " .. text)
end
local function verify(text, expected, command)
  if expected then assert(text:find(expected, 1, true), command .. ": " .. text) end
  for _, rejection in ipairs({"don't know the word", "can't see any", "do you mean", "isn't one I recognize", "Nothing happens.", "have no effect", "not something you can"}) do
    assert(not text:lower():find(rejection:lower(), 1, true), command .. ": " .. text)
  end
end
local function play_card(command)
  local moves = env.MOVES
  local query = env.COMPANION_QUERY()
  assert(query.ok and env.MOVES == moves, "query advanced the scene")
  for _, choice in ipairs(query.choices) do
    if choice.command == command then
      local selected = env.COMPANION_SELECT(choice.id)
      assert(selected.ok and selected.command == command, choice.id)
      cards = cards + 1
      return w:command(selected.command)
    end
  end
  error("No reader action for " .. command)
end
local function visit(id)
  if visited[id] then return end
  visited[id] = true
  local spec = assert(rooms[id])
  verify(play_card(spec[1]), spec[2], spec[1])
  verify(play_card(spec[3]), spec[4], spec[3])
  for _, edge in ipairs(spec[5]) do
    local direction, reverse, to, gate = table.unpack(edge)
    if gate and not env[gate] then
      w:command(direction)
      assert(env.HERE == env[id], "gate did not hold at " .. id)
    else
      walk(direction, to)
      if rooms[to] then visit(to) end
      walk(reverse, id)
      edges = edges + 1
    end
  end
end

walk("up", "SN_NOTICE")
visit("SN_NOTICE")
local count = 0
for _ in pairs(visited) do count = count + 1 end
assert(count == 74, tostring(count) .. " reached")
assert(edges >= count, "must exercise a connected map")
assert(cards == 2 * count)
print(string.format("ok - %d new rooms, %d authored reader interactions, %d bidirectional exit legs", count, cards, edges))

-- Start from a fresh parser state and try the conclusions before their causes.
local function restart()
  w = W.new("books.station-minus-one.station-minus-one")
  env = w.env
end
local original = {["TICKET_HALL"]={"up","down","SN_NOTICE"}, ["STAFF_ROOM"]={"north","south","SN_WINDOW"}, ["GAUGE_ROOM"]={"east","west","SN_GRATE"}, ["LOWER_PLATFORM"]={"west","east","SN_COATWIRE"}}
local function current()
  for id in pairs(rooms) do if env[id] == env.HERE then return id end end
  for id in pairs(original) do if env[id] == env.HERE then return id end end
  error(tostring(env.HERE) .. " isn't on the annex map")
end
local function go(target)
  local first = current()
  local queue, seen = {{first, {}}}, {[first]=true}
  for j, node in ipairs(queue) do
    local id, path = table.unpack(node)
    if id == target then
      for _, leg in ipairs(path) do walk(leg[1], leg[3]) end
      return
    end
    for _, leg in ipairs(rooms[id] and rooms[id][5] or {original[id]}) do
      local other, flag = leg[3], leg[4]
      if not seen[other] and (not flag or env[flag]) then
        seen[other] = true
        local copy = {table.unpack(path)}
        copy[#copy + 1] = leg
        queue[#queue + 1] = {other, copy}
      end
    end
  end
  error("No route from " .. first .. " to " .. target)
end
local function expect(command, phrase)
  local out = w:command(command)
  assert(out:find(phrase, 1, true), command .. ": " .. out)
end
local function choose(id, phrase)
  local query = env.COMPANION_QUERY()
  assert(query.ok)
  for _, choice in ipairs(query.choices) do
    if choice.id == id then
      local parsed = env.COMPANION_SELECT(choice.id)
      assert(parsed.ok and parsed.command == choice.command)
      expect(parsed.command, phrase)
      return
    end
  end
  error("No authored choice in " .. current() .. ": " .. id)
end
local function snapshot_roundtrip(flag, command, phrase)
  local loc = env.HERE
  local path = os.tmpname()
  assert(env.SAVE(path))
  expect(command, phrase)
  assert(env[flag] and env.HERE == loc)
  assert(env.RESTORE(path))
  assert(not env[flag] and env.HERE == loc)
  expect(command, phrase)
  assert(env[flag])
  os.remove(path)
end

restart()
assert(env.require("books.station-minus-one.companion"))
go("SN_NOTICE")
choose("station.annex.notice.shutter", "wind presses it down")
go("SN_CURRENT")
choose("station.annex.current.act", "Old Call Box")
go("SN_RING")
expect("pull signal handle", "real train")
go("SN_REGISTER")
expect("turn identity wheel", "needs a witness")
assert(not env.SN_NAMED)
go("SN_TAGS")
expect("read exhibit tag", "Nella Vale")
go("SN_REGISTER")
expect("turn identity wheel", "carry Nella Vale")
expect("turn identity wheel", "already shows")
go("SN_BYPASS")
expect("open bypass hatch", "sump")
assert(not env.SN_BYPASS_OPEN)
go("SN_DRAINPLUG")
snapshot_roundtrip("SN_DRAINED", "pull sump plug", "pan empties")
go("SN_BYPASS")
expect("open bypass hatch", "northwest")
walk("nw", "SN_RAMP")
walk("se", "SN_BYPASS")
go("SN_LOUVER")
expect("open room louver", "first thing they feel")
go("TICKET_HALL")
walk("west", "STAFF_ROOM")
expect("take puck", "Taken")
walk("east", "TICKET_HALL")
walk("east", "GAUGE_ROOM")
w:command("put puck in cradle")
expect("push stud", "train")
assert(env.LOOP_OBSERVED)
go("SN_RING")
expect("pull signal handle", "contact screw")
go("SN_CONTACT")
expect("turn contact screw", "outer pickup goes quiet")
go("SN_RING")
expect("pull signal handle", "cupped hands")
go("SN_CURRENT")
choose("station.annex.current.act", "two taps")
assert(env.SN_ANSWERED and env.STATION_END == 0)
go("LOWER_PLATFORM")
local ending = w:command("push switch")
assert(ending:find("ENDING: THE EXTRA STOP", 1, true), ending)
assert(ending:find("warmed waiting room", 1, true) and ending:find("Nella", 1, true) and ending:find("little answering signal", 1, true), ending)
print("ok - premature call, isolated circuit, two-way bypass, persistent witness, and prepared rescue ending")
