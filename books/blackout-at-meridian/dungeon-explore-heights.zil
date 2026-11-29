;"Heights lofts: room topology and parser vocabulary."

<ROOM MD-X-BELL-SHELF (IN ROOMS)
 (DESC "Bell Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "The Heights used to rely on sound to carry a warning downhill. Here a peg bell and a baffle fit closely under a roof too low for any crew to stand. Paths lead east to Survey Loft; north to Insulator Maze; down to the heights steps.")
 (EAST TO MD-X-SURVEY-LOFT)
 (NORTH TO MD-X-INSULATOR-MAZE)
 (DOWN TO MD-HEIGHTS-STEPS)>

<OBJECT MD-X-PEGBELL (IN MD-X-BELL-SHELF) (DESC "peg bell")
 (SYNONYM BELL CHIME) (ADJECTIVE PEG)
 (FLAGS NDESCBIT) (ACTION MD-X-PEGBELL-F)>

<OBJECT MD-X-BAFFLE (IN MD-X-BELL-SHELF) (DESC "felt baffle")
 (SYNONYM BAFFLE PAD) (ADJECTIVE FELT)
 (FLAGS NDESCBIT) (ACTION MD-X-BAFFLE-F)>

<ROOM MD-X-SURVEY-LOFT (IN ROOMS)
 (DESC "Survey Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "Old stepladders stand in the rafters. A wind prism and a typeset survey tablet sit at the only window that will open. Paths lead west to Bell Shelf; north to Watch Alcove.")
 (WEST TO MD-X-BELL-SHELF)
 (NORTH TO MD-X-WATCH-ALCOVE)>

<OBJECT MD-X-SURVEYTAB (IN MD-X-SURVEY-LOFT) (DESC "survey tablet")
 (SYNONYM TABLET) (ADJECTIVE SURVEY)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SURVEYTAB-F)>

<OBJECT MD-X-PRISM (IN MD-X-SURVEY-LOFT) (DESC "wind prism")
 (SYNONYM PRISM CRYSTAL) (ADJECTIVE WIND)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-PRISM-F)>

<ROOM MD-X-INSULATOR-MAZE (IN ROOMS)
 (DESC "Insulator Maze") (FLAGS RLANDBIT ONBIT)
 (LDESC "There is not much of a maze now. The ceramic comb and spark jar are the only things left in their original places. Paths lead south to Bell Shelf; east to Watch Alcove; north to Lightning Cloister.")
 (SOUTH TO MD-X-BELL-SHELF)
 (EAST TO MD-X-WATCH-ALCOVE)
 (NORTH TO MD-X-LIGHTNING-CLOISTER)>

<OBJECT MD-X-COMB (IN MD-X-INSULATOR-MAZE) (DESC "ceramic comb")
 (SYNONYM COMB TEETH) (ADJECTIVE CERAMIC)
 (FLAGS NDESCBIT) (ACTION MD-X-COMB-F)>

<OBJECT MD-X-SPARKJAR (IN MD-X-INSULATOR-MAZE) (DESC "spark jar")
 (SYNONYM JAR GLOBE) (ADJECTIVE SPARK)
 (FLAGS NDESCBIT) (ACTION MD-X-SPARKJAR-F)>

<ROOM MD-X-WATCH-ALCOVE (IN ROOMS)
 (DESC "Watch Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "The watch alcove is deep enough to shelter two people in a squall. A rain chronometer hangs above an upside-down signal cup. Paths lead south to Survey Loft; west to Insulator Maze; north to Siren Landing.")
 (SOUTH TO MD-X-SURVEY-LOFT)
 (WEST TO MD-X-INSULATOR-MAZE)
 (NORTH TO MD-X-SIREN-LANDING)>

<OBJECT MD-X-CHRONOMETER (IN MD-X-WATCH-ALCOVE) (DESC "rain chronometer")
 (SYNONYM CHRONOMETER CLOCK) (ADJECTIVE RAIN)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-CHRONOMETER-F)>

<OBJECT MD-X-SIGNALCUP (IN MD-X-WATCH-ALCOVE) (DESC "signal cup")
 (SYNONYM CUP GOBLET) (ADJECTIVE SIGNAL)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-SIGNALCUP-F)>

<ROOM MD-X-LIGHTNING-CLOISTER (IN ROOMS)
 (DESC "Lightning Cloister") (FLAGS RLANDBIT ONBIT)
 (LDESC "A walkway curves deep under the Heights roof. A crack monitor stands inside an old thunder shield. Paths lead south to Insulator Maze; east to Siren Landing; north to Counter Landing.")
 (SOUTH TO MD-X-INSULATOR-MAZE)
 (EAST TO MD-X-SIREN-LANDING)
 (NORTH TO MD-X-COUNTER-LANDING)>

<OBJECT MD-X-MONITOR (IN MD-X-LIGHTNING-CLOISTER) (DESC "crack monitor")
 (SYNONYM MONITOR STRIP) (ADJECTIVE CRACK)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-MONITOR-F)>

<OBJECT MD-X-SHIELD (IN MD-X-LIGHTNING-CLOISTER) (DESC "thunder shield")
 (SYNONYM SHIELD HOOD) (ADJECTIVE THUNDER)
 (FLAGS NDESCBIT) (ACTION MD-X-SHIELD-F)>

<ROOM MD-X-SIREN-LANDING (IN ROOMS)
 (DESC "Siren Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "On the landing, reflections from two roofs cross each other. The watch uses a shutter flag and a tuning reed to tell which is which. Paths lead south to Watch Alcove; west to Lightning Cloister.")
 (SOUTH TO MD-X-WATCH-ALCOVE)
 (WEST TO MD-X-LIGHTNING-CLOISTER)>

<OBJECT MD-X-SHUTTERFLAG (IN MD-X-SIREN-LANDING) (DESC "shutter flag")
 (SYNONYM FLAG) (ADJECTIVE SHUTTER)
 (FLAGS NDESCBIT READBIT) (ACTION MD-X-SHUTTERFLAG-F)>

<OBJECT MD-X-REED (IN MD-X-SIREN-LANDING) (DESC "tuning reed")
 (SYNONYM REED) (ADJECTIVE TUNING)
 (FLAGS NDESCBIT) (ACTION MD-X-REED-F)>

<ROOM MD-X-COUNTER-LANDING (IN ROOMS)
 (DESC "Counter Landing") (FLAGS RLANDBIT ONBIT)
 (LDESC "This landing shares a wall with the line walk. A gate dog holds its shortcut closed; a spare capstan is stowed where it cannot move. Paths lead south to Lightning Cloister. The crossing down leads back to the line walk when open.")
 (SOUTH TO MD-X-LIGHTNING-CLOISTER)
 (DOWN TO MD-LINE-WALK IF MD-X-HEIGHTS-OPEN ELSE "The gate dog still holds the line-walk shortcut shut.")>

<OBJECT MD-X-DOG (IN MD-X-COUNTER-LANDING) (DESC "gate dog")
 (SYNONYM DOG PAWL) (ADJECTIVE GATE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-DOG-F)>

<OBJECT MD-X-CAPSTAN (IN MD-X-COUNTER-LANDING) (DESC "spare capstan")
 (SYNONYM CAPSTAN WINCH) (ADJECTIVE SPARE)
 (FLAGS NDESCBIT TURNBIT) (ACTION MD-X-CAPSTAN-F)>
