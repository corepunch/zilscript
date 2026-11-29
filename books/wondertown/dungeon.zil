<ROOM WORKSHOP-FLOOR
      (IN ROOMS)
      (DESC "Workshop Floor")
      (ACTION WORKSHOP-FLOOR-FCN)
      (EAST TO TOOL-BENCH)
      (NORTH TO SNOWY-ALLEY)
      (UP TO STORAGE-LOFT IF LADDER-OILED)
      (IN TO TOLLIVER-STUDY IF STUDY-ACCESS)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL WORKSHOP-BUILDING TOPIC-TOLLIVER TOPIC-KEY)>

<ROOM WORKBENCH-TOP
      (IN ROOMS)
      (DESC "Workbench Top")
      (ACTION WORKBENCH-TOP-FCN)
      (DOWN PER WORKBENCH-DOWN-EXIT)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL WORKBENCH TOPIC-TOLLIVER)
      (UP PER WT-BENCH-ROUNDS)>

<ROOM TOOL-BENCH
      (IN ROOMS)
      (DESC "Tool Bench")
      (LDESC "This is Grandfather's tool bench, a long, low ledge of scarred wood that smells sharply of varnish. A wooden tool rack covers the wall, full of tools small enough for Pip's hands, and an open varnish pot stands beneath it. Makeshift steps made from a crate, an old chair and a pile of books climb toward the countertop above. The workshop floor is back to the west.")
      (WEST TO WORKSHOP-FLOOR)
      (UP TO COUNTERTOP IF BERTRAND-WOUND)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL TOPIC-TOLLIVER TOPIC-KEY)>

<ROOM COUNTERTOP
      (IN ROOMS)
      (DESC "Countertop")
      (LDESC "This is the shop countertop, where Grandfather sets out his finest toys for children to admire. Moonlight falls through the frosted shop window and makes the dust sparkle on a glass toy display case. From up here the whole workshop looks small and far away. The makeshift steps lead back down to the tool bench.")
      (DOWN TO TOOL-BENCH)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL WORKSHOP-BUILDING TOPIC-TOLLIVER TOPIC-KEY TOPIC-FOX)>

<ROOM STORAGE-LOFT
      (IN ROOMS) (ACTION STORAGE-LOFT-LOOK)
      (DESC "Storage Loft")
      (LDESC "This is the storage loft, a low, dusty room tucked under the roof beams. Grey cobwebs hang from the rafters like curtains, and the air smells of old cardboard. A dusty cardboard box sits in the middle of the floor. Pip can climb the ladder back down to the workshop floor. A scrap of red curtain hangs overhead. Pip could climb up into the old toy theater.")
      (DOWN TO WORKSHOP-FLOOR)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL TOPIC-TOLLIVER)
      (UP TO WT-RAFTER-NOOK)>

<ROOM SNOWY-ALLEY
      (IN ROOMS)
      (DESC "Snowy Alley")
      (LDESC "This is a narrow alley beside the workshop, deep in fresh snow that sparkles under the moon. A flickering streetlamp, made from an old toy lantern, throws a small circle of warm light. Tiny footprints cross the snow and hurry away to the east, toward the clock square. The workshop and its pet door are back to the south.")
      (SOUTH TO WORKSHOP-FLOOR)
      (EAST TO CLOCK-SQUARE)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL WORKSHOP-BUILDING MOON TOWN TOPIC-FOX)>

<ROOM CLOCK-SQUARE
      (IN ROOMS)
      (DESC "Clock Square")
      (LDESC "This is Clock Square, in the middle of the little town of Wrenfold. A giant clock tower stands over the cobbles, and its great face counts the hours until dawn. Tin toy lamps flicker weakly beside the winding paths, and a wooden baker stands frozen in the window of the old bakery. Paths lead west to the snowy alley, east to the mailbox corner and south to the scrap-yard. The lowest ladder to the streetlamps is within reach. You can climb up into the amber light.")
      (WEST TO SNOWY-ALLEY)
      (EAST TO MAILBOX-CORNER)
      (SOUTH TO SCRAP-YARD)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MOON TOWN TOPIC-FOX TOPIC-TOLLIVER BAKERY)
      (UP TO WT-LADDER-OF-AMBER)>

<ROOM MAILBOX-CORNER
      (IN ROOMS)
      (DESC "Mailbox Corner")
      (LDESC "This is a quiet corner at the east end of the square, where the wind has piled the snow into deep drifts. It is colder here, and the wind whistles softly between the houses. The little fox footprints stop here, turn around and go back the way they came. The old path is west, back to Clock Square. Meltwater goes down into a little sorting place the night post still uses. Pip can follow it. A narrow shop door to the north bears a paw at the height of its latch.")
      (WEST TO CLOCK-SQUARE)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MOON TOWN TOPIC-FOX TOPIC-TOLLIVER FOOTPRINTS CLOCK-TOWER)
      (DOWN TO WT-WARM-POST-STEP)
      (NORTH TO WT-PORTER-WINDOW)>

<ROOM SCRAP-YARD
      (IN ROOMS)
      (DESC "Scrap-Yard")
      (ACTION SCRAP-YARD-FCN)
      (NORTH TO CLOCK-SQUARE)
      (EAST TO FOX-DEN IF CART-MOVED)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MOON TOPIC-FOX)
      (DOWN TO WT-SWARF-STOOP)
      (WEST TO WT-TILTING-STAIR)>

<ROOM FOX-DEN
      (IN ROOMS)
      (DESC "Fox Den")
      (LDESC "This is a snug little den hidden among old crates behind the scrap-yard. Rags and twigs have been pulled together into a cosy bed, and a toy candle gives the only light, small and steady. The den smells of cedar shavings, just like the workshop at home. The narrow entrance leads back west to the scrap-yard.")
      (WEST TO SCRAP-YARD)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL TOPIC-TOLLIVER TOPIC-KEY TOPIC-FOX)>

<ROOM TOLLIVER-STUDY
      (IN ROOMS)
      (DESC "Tolliver's Study")
      (LDESC "This is Grandfather Tolliver's study, a small secret room above the workshop. It smells of lamp oil and peppermint. His wooden chair stands empty at his cluttered desk, as if he has only just stepped away. A faint ticking rises through the floorboards from somewhere down below, and the narrow stairs lead out to the workshop floor.")
      (OUT TO WORKSHOP-FLOOR)
      (DOWN TO WORKSHOP-HEART)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL TOPIC-TOLLIVER TOPIC-KEY)>

<ROOM WORKSHOP-HEART
      (IN ROOMS)
      (DESC "Workshop Heart")
      (ACTION WORKSHOP-HEART-FCN)
      (UP TO TOLLIVER-STUDY)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL TOPIC-TOLLIVER)>

; === OBJECTS: WORKSHOP-FLOOR ===

<OBJECT KEY-HOOK
        (IN WORKSHOP-FLOOR)
        (SYNONYM HOOK)
        (ADJECTIVE KEY BRASS EMPTY COLD)
        (DESC "brass key hook")
        (LDESC "A brass key hook hangs on the wall.")
        (FLAGS NDESCBIT)
        (ACTION KEY-HOOK-F)>

<OBJECT WORKBENCH
        (IN WORKSHOP-FLOOR)
        (SYNONYM BENCH WORKBENCH TABLE GLINT GLINTS SHADOWS)
        (ADJECTIVE ENORMOUS WOODEN WORK GIANT CLUTTERED CARVED TOOL)
        (DESC "enormous workbench")
        (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT SEARCHBIT CLIMBBIT)
        (ACTION WORKBENCH-F)>

<OBJECT OIL-CAN
        (IN WORKSHOP-FLOOR)
        (SYNONYM CAN OILCAN OIL-CAN)
        (ADJECTIVE TINY COPPER OIL SMALL HALF-FULL)
        (DESC "tiny copper oil can")
        (LDESC "A tiny copper oil can lies here.")
        (FLAGS NDESCBIT TAKEBIT INVISIBLE)
        (SIZE 3)
        (ACTION OIL-CAN-F)>

<OBJECT SAWDUST
        (IN WORKSHOP-FLOOR)
        (SYNONYM SAWDUST DUST FLOOR BOARDS)
        (ADJECTIVE SOFT GOLDEN CEDAR)
        (DESC "soft sawdust")
        (LDESC "Soft sawdust covers the floorboards like a golden blanket.")
        (FLAGS NDESCBIT)
        (ACTION SAWDUST-F)>

<OBJECT PET-DOOR
        (IN WORKSHOP-FLOOR)
        (SYNONYM DOOR PET FLAP)
        (ADJECTIVE PET SMALL WOODEN WORKSHOP)
        (DESC "small pet door")
        (INTERACTIONS "")
        (LDESC "A small pet door is cut into the bottom of the workshop's main door.")
        (FLAGS NDESCBIT)
        (ACTION PET-DOOR-F)>

<OBJECT SWEEP-BROOM
        (IN WORKSHOP-FLOOR)
        (SYNONYM BROOM BRUSH)
        (ADJECTIVE TINY SWEEP WORN PIP)
        (DESC "tiny broom")
        (LDESC "Your broom lies here.")
        (FLAGS TAKEBIT NDESCBIT)
        (SIZE 4)
        (ACTION SWEEP-BROOM-F)>

<OBJECT CLOCK-FACE
        (IN WORKSHOP-FLOOR)
        (SYNONYM CLOCK CUCKOO STAIRS STAIRCASE WALL)
        (ADJECTIVE OLD WOODEN WALL CUCKOO TICKING WORKSHOP OPEN)
        (DESC "old cuckoo clock")
        (LDESC "An old cuckoo clock hangs on the wall, ticking softly.")
        (FLAGS NDESCBIT)
        (ACTION CLOCK-FACE-F)>

<OBJECT KEY-STRING
        (IN WORKSHOP-FLOOR)
        (SYNONYM STRING CORD THREAD TWINE)
        (ADJECTIVE FRAYED DANGLING CHEWED)
        (DESC "frayed string")
        (LDESC "A frayed string lies here.")
        (FLAGS TAKEBIT NDESCBIT)
        (SIZE 1)
        (ACTION KEY-STRING-F)>

<OBJECT LOFT-LADDER
        (IN WORKSHOP-FLOOR)
        (SYNONYM LADDER)
        (ADJECTIVE FOLDING LOFT WOODEN BROAD OILED)
        (DESC "folding loft ladder")
        (INTERACTIONS "")
        (LDESC "A folding wooden ladder leads toward the storage loft. Its iron lifting mechanism is rusted solid.")
        (FLAGS NDESCBIT)
        (ACTION LOFT-LADDER-F)>

<OBJECT LADDER-MECH
        (IN WORKSHOP-FLOOR)
        (SYNONYM MECHANISM LIFT WINCH)
        (ADJECTIVE RUSTY IRON LIFTING LADDER RUSTED FROZEN OILED)
        (DESC "rusty ladder mechanism")
        (INTERACTIONS "")
        (LDESC "The rusty iron lifting mechanism that raises the folding loft ladder is frozen solid.")
        (FLAGS TURNBIT NDESCBIT)
        (ACTION LADDER-MECH-F)>

; === OBJECTS: TOOL-BENCH ===

<OBJECT BERTRAND
        (IN TOOL-BENCH)
        (SYNONYM NUTCRACKER BERTRAND SOLDIER CAPTAIN)
        (ADJECTIVE PAINTED POMPOUS WOODEN CAPTAIN FROZEN)
        (DESC "painted wooden nutcracker")
        (INTERACTIONS "TELL:BERTRAND-KEY,KEY-HOOK,KEY-STRING,WORKSHOP-KEY,TOLLIVER-JOURNAL,LETTER,TOLLIVER-COAT,STUDY-JOURNAL")
        (LDESC "A painted wooden nutcracker stands at attention, frozen mid-stride.")
        (DESCFCN BERTRAND-DESC-F)
        (FLAGS ACTORBIT)
        (ACTION BERTRAND-F)>

<OBJECT BERTRAND-KEY
        (IN TOOL-BENCH)
        (SYNONYM KEY)
        (ADJECTIVE WINDING TINY BRASS NUTCRACKER LITTLE)
        (DESC "tiny brass winding key")
        (LDESC "There is a tiny brass winding key on the nutcracker's back.")
        (FLAGS TAKEBIT NDESCBIT)
        (SIZE 2)
        (ACTION BERTRAND-KEY-F)>

<OBJECT VARNISH-POT
        (IN TOOL-BENCH)
        (SYNONYM POT VARNISH CAN)
        (ADJECTIVE STICKY VARNISH UNSETTLED THICK TACKY OPEN)
        (DESC "pot of varnish")
        (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT)
        (ACTION VARNISH-POT-F)>

<OBJECT TOOL-RACK
        (IN TOOL-BENCH)
        (SYNONYM RACK TOOLS WALL)
        (ADJECTIVE WOODEN TOOL TINY)
        (DESC "tool rack")
        (LDESC "A wooden rack of tools hangs on the wall — chisels, files, tiny hammers.")
        (FLAGS NDESCBIT)
        (ACTION TOOL-RACK-F)>

<OBJECT MAKESHIFT-STEPS
        (IN TOOL-BENCH)
        (SYNONYM STEPS STAIRCASE CRATE CHAIR BOOK BOOKS STACK ROUTE SEAT PILE)
        (ADJECTIVE MAKESHIFT LOW OLD REPAIR BROAD CLIMBING PACKING STACKED CHAIR)
        (DESC "makeshift climbing steps")
        (LDESC "A low crate leads to an old chair, where three broad repair books make the final steps to the countertop.")
        (FLAGS NDESCBIT CLIMBBIT PLURALBIT)
        (ACTION MAKESHIFT-STEPS-F)>
; === OBJECTS: WORKBENCH TOP ===

<OBJECT REPAIR-BOOK
        (IN WORKBENCH-TOP)
        (SYNONYM BOOK MANUAL GUIDE ALBUM)
        (ADJECTIVE REPAIR ILLUSTRATED TOLLIVER LEATHER GREEN ENORMOUS BATTERED WOODEN OPEN)
        (DESC "illustrated repair book")
        (INTERACTIONS "")
        (FLAGS CONTBIT OPENABLEBIT READBIT NDESCBIT)
        (ACTION REPAIR-BOOK-F)>

<OBJECT HALF-FINISHED-TOYS
        (IN WORKBENCH-TOP)
        (SYNONYM TOYS INVENTIONS)
        (ADJECTIVE HALF-FINISHED WOODEN TOY UNFINISHED HALF-RIGGED)
        (DESC "half-finished toys")
        (LDESC "A half-rigged sailboat, a wooden train, and a duck with only one wheel wait beneath the work lamp.")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION HALF-FINISHED-TOYS-F)>
; === OBJECTS: COUNTERTOP ===

<OBJECT MARZIPAN
        (IN COUNTERTOP)
        (SYNONYM DOLL RAGDOLL MARZIPAN EYE EYES)
        (ADJECTIVE RAG ONE-EYED PATCHED MENDED HUMMING BUTTON)
        (DESC "one-eyed rag doll")
        (INTERACTIONS "TELL:NUTMEG,FOOTPRINTS,WORKSHOP-KEY,KEY-HOOK,KEY-STRING")
        (LDESC "A rag doll with one button eye sits against the window, humming softly.")
        (DESCFCN MARZIPAN-DESC-F)
        (FLAGS ACTORBIT)
        (ACTION MARZIPAN-F)>

<OBJECT DISPLAY-CASE
        (IN COUNTERTOP)
        (SYNONYM CASE DISPLAY CABINET TOYS DUST)
        (ADJECTIVE DUSTY GLASS DISPLAY BRASS TOY)
        (DESC "dusty glass display case")
        (INTERACTIONS "")
        (FLAGS NDESCBIT CONTBIT OPENABLEBIT TRANSBIT)
        (CAPACITY 20)
        (ACTION DISPLAY-CASE-F)>

<OBJECT TIN-SOLDIER
        (IN DISPLAY-CASE)
        (SYNONYM SOLDIER TIN-FIGURE FIGURE)
        (ADJECTIVE TIN BRAVE RUSTED PAINTED RED BLUE)
        (DESC "tin soldier")
        (LDESC "A brave tin soldier, slightly rusted but still standing.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 5)
        (ACTION TIN-SOLDIER-F)>

<OBJECT MUSIC-BOX
        (IN DISPLAY-CASE)
        (SYNONYM BOX CRANK)
        (ADJECTIVE MUSIC SILVER TINY SMALL WINDING)
        (DESC "silver music box")
        (INTERACTIONS "PUT:DISPLAY-CASE")
        (LDESC "A silver music box with a tiny crank.")
        (FLAGS NDESCBIT TAKEBIT TURNBIT)
        (SIZE 4)
        (ACTION MUSIC-BOX-F)>

<OBJECT SHOP-WINDOW
        (IN COUNTERTOP)
        (SYNONYM WINDOW MOONLIGHT FROST)
        (ADJECTIVE FROSTED GLASS SHOP SNOWY)
        (DESC "frosted shop window")
        (LDESC "Through the frosted window, you can see the snowy street outside.")
        (FLAGS NDESCBIT)
        (ACTION SHOP-WINDOW-F)>

<OBJECT BUTTON
        (IN COUNTERTOP)
        (SYNONYM BUTTON EYE)
        (ADJECTIVE SPARE BLACK SMOOTH WARM)
        (DESC "spare button")
        (INTERACTIONS "GIVE-TO:MARZIPAN;GIVE:MARZIPAN")
        (LDESC "A spare button lies near the rag doll.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 1)
        (ACTION TOY-BUTTON-F)>

; === OBJECTS: STORAGE-LOFT ===

<OBJECT OLD-TICK
        (IN STORAGE-LOFT)
        (SYNONYM CLOCK CUCKOO TICK BIRD LATCH WALL)
        (ADJECTIVE OLD DUSTY CUCKOO WOODEN LOFT FROZEN HIDDEN)
        (DESC "old cuckoo clock")
        (INTERACTIONS "TELL:TOLLIVER-JOURNAL,LETTER,TOLLIVER-COAT,STUDY-JOURNAL")
        (LDESC "An old cuckoo clock, dusty and still, its hands frozen at five to midnight.")
        (DESCFCN OLD-TICK-DESC-F)
        (FLAGS ACTORBIT)
        (ACTION OLD-TICK-F)>

<OBJECT TOY-BOX
        (IN STORAGE-LOFT)
        (SYNONYM BOX CARTON WHEEL SPRINGS PARTS PIECES)
        (ADJECTIVE DUSTY CARDBOARD TOY BROKEN REPAIR)
        (DESC "dusty cardboard box")
        (INTERACTIONS "")
        (FLAGS NDESCBIT CONTBIT OPENABLEBIT)
        (CAPACITY 20)
        (ACTION TOY-BOX-F)>

<OBJECT DOLL-ARM
        (IN TOY-BOX)
        (SYNONYM ARM DOLL-ARM LIMB)
        (ADJECTIVE PORCELAIN DOLL DELICATE BROKEN)
        (DESC "porcelain doll arm")
        (FDESC "A delicate porcelain doll arm rests in the open box, separated from its owner.")
        (LDESC "A delicate porcelain doll arm lies here.")
        (FLAGS TAKEBIT)
        (SIZE 2)
        (ACTION DOLL-ARM-F)>

<OBJECT TOLLIVER-JOURNAL
        (IN STORAGE-LOFT)
        (SYNONYM JOURNAL DIARY NOTEBOOK)
        (ADJECTIVE LEATHER OLD TOLLIVER)
        (DESC "leather journal")
        (INTERACTIONS "")
        (LDESC "A leather journal lies here.")
        (FLAGS NDESCBIT TAKEBIT READBIT)
        (SIZE 5)
        (TEXT "October 14th — The workshop key grows weaker. I must wind it more often now. The magic in this town depends on it. October 20th — Old Tick tells me the heart of the workshop needs attention. I will attend to it tonight. October 21st — I could not reach the heart alone. Something blocks the way. I must find another path. The toys need me. Pip needs me.")
        (ACTION TOLLIVER-JOURNAL-F)>

<OBJECT COBWEBS
        (IN STORAGE-LOFT)
        (SYNONYM COBWEBS WEBS DUST COBWEB WEB RAFTERS BEAMS ROOF)
        (ADJECTIVE DUSTY GREY GRAY)
        (DESC "dusty cobwebs")
        (LDESC "Dusty cobwebs drape the rafters like grey curtains.")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION COBWEBS-F)>

; === OBJECTS: SNOWY-ALLEY ===

<OBJECT FOOTPRINTS
        (IN SNOWY-ALLEY)
        (SYNONYM FOOTPRINTS PRINTS TRACKS PAWPRINTS FOOTPRINT PRINT TRACK PAWPRINT)
        (ADJECTIVE FOX TINY MUDDY TOY-SIZED)
        (DESC "tiny fox footprints")
        (LDESC "Tiny fox footprints lead east through the fresh snow. They are unmistakeably toy-sized.")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION FOOTPRINTS-F)>

<OBJECT STREETLAMP
        (IN SNOWY-ALLEY)
        (SYNONYM STREETLAMP LAMP LIGHT LANTERN)
        (ADJECTIVE FLICKERING TOY REPURPOSED LIT)
        (DESC "toy streetlamp")
        (INTERACTIONS "")
        (LDESC "A streetlamp — actually a repurposed toy lantern — flickers overhead on a pole.")
        (FLAGS LIGHTBIT NDESCBIT)
        (ACTION STREETLAMP-F)>

<OBJECT SNOW
        (IN SNOWY-ALLEY)
        (SYNONYM SNOW BLANKET ALLEY COBBLESTONES)
        (ADJECTIVE FRESH DEEP COLD SPARKLING)
        (DESC "fresh snow")
        (LDESC "Fresh snow blankets the cobblestones. It sparkles in the moonlight.")
        (FLAGS NDESCBIT)
        (ACTION SNOW-F)>

; === OBJECTS: CLOCK-SQUARE ===

<OBJECT CLOCK-TOWER
        (IN CLOCK-SQUARE)
        (SYNONYM TOWER CLOCK BUILDING FACE)
        (ADJECTIVE GIANT STONE CLOCK GREAT TICKING)
        (DESC "giant clock tower")
        (ACTION CLOCK-TOWER-F)
        (FLAGS NDESCBIT)>

<OBJECT CLOCK-WINDING
        (IN CLOCK-SQUARE)
        (SYNONYM MECHANISM WINDING KEYHOLE)
        (ADJECTIVE BRASS WINDING TINY)
        (DESC "brass winding mechanism")
        (INTERACTIONS "")
        (LDESC "A brass winding mechanism sits at the clock tower's base.")
        (DESCFCN CLOCK-WINDING-DESC-F)
        (FLAGS TURNBIT)
        (ACTION CLOCK-WINDING-F)>

<OBJECT BAKER-TOY
        (IN CLOCK-SQUARE)
        (SYNONYM BAKER TOY FIGURE)
        (ADJECTIVE WOODEN BAKER PAINTED FROZEN)
        (DESC "wooden baker toy")
        (LDESC "A wooden baker toy stands in the bakery window, frozen mid-knead.")
        (FLAGS NDESCBIT)
        (ACTION BAKER-TOY-F)>

<OBJECT TOY-LAMPS
        (IN CLOCK-SQUARE)
        (SYNONYM LAMPS LIGHTS LAMP LIGHT)
        (ADJECTIVE TIN TOY DIM WEAK FLICKERING)
        (DESC "tin toy lamps")
        (LDESC "Tin toy lamps dot the cobblestones, their light weak and flickering.")
        (FLAGS LIGHTBIT NDESCBIT PLURALBIT)
        (ACTION TOY-LAMPS-F)>

; === OBJECTS: MAILBOX-CORNER ===

<OBJECT MAILBOX
        (IN MAILBOX-CORNER)
        (SYNONYM MAILBOX BOX POSTBOX FLAP)
        (ADJECTIVE RED TIN TALKING PAINTED SHIVERING)
        (DESC "red tin mailbox")
        (INTERACTIONS "TELL:FOOTPRINTS,NUTMEG,SCARF,LETTER")
        (FDESC "A red mailbox shivers in the snow.")
        (LDESC "A red tin mailbox tilts into the snow, its flap moving occasionally like a mouth.")
        (FLAGS CONTBIT OPENBIT ACTORBIT)
        (ACTION MAILBOX-F)>

<OBJECT LETTER
        (IN MAILBOX-CORNER)
        (SYNONYM LETTER ENVELOPE NOTE)
        (ADJECTIVE CRUMPLED WHITE TOLLIVER)
        (DESC "crumpled letter")
        (INTERACTIONS "")
        (LDESC "A crumpled envelope lies half-buried in the snow.")
        (FLAGS NDESCBIT TAKEBIT READBIT)
        (SIZE 2)
        (TEXT "My dear Pip — The heart is failing. I must go and mend it myself. Do not worry. Take care of the toys while I am gone. Wind the key at midnight if I do not return. — Grandfather Tolliver")
        (ACTION LETTER-F)>

<OBJECT SCARF
        (IN MAILBOX-CORNER)
        (SYNONYM SCARF)
        (ADJECTIVE RED WOOL WARM WOOLEN WOOLLEN)
        (DESC "red wool scarf")
        (INTERACTIONS "GIVE-TO:NUTMEG;GIVE:NUTMEG")
        (LDESC "A wool scarf lies here.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 3)
        (ACTION SCARF-F)>

<OBJECT MAILBOX-LETTERS
        (IN MAILBOX)
        (SYNONYM BUNDLE MAIL)
        (ADJECTIVE UNSENT OLD UNOPENED)
        (DESC "bundle of letters")
        (LDESC "A bundle of unsent letters sits inside the mailbox. They are addressed to toys — invitations to birthday parties, thank-you notes, letters from children long grown up.")
        (FLAGS NDESCBIT)
        (ACTION MAILBOX-LETTERS-F)>

; === OBJECTS: SCRAP-YARD ===

<OBJECT SCRAP-CART
        (IN SCRAP-YARD)
        (SYNONYM CART WAGON)
        (ADJECTIVE SCRAP METAL CREAKING SCRAP-METAL HEAVY RUSTED IRON)
        (DESC "scrap-metal cart")
        (INTERACTIONS "")
        (LDESC "A scrap-metal cart creaks along a track, gathering broken toys into its bed.")
        (DESCFCN SCRAP-CART-DESC-F)
        (FLAGS CONTBIT OPENBIT SURFACEBIT)
        (CAPACITY 40)
        (ACTION SCRAP-CART-F)>

<OBJECT HEADLESS-DOLL
        (IN SCRAP-CART)
        (SYNONYM DOLL BODY)
        (ADJECTIVE HEADLESS PORCELAIN BROKEN TORN)
        (DESC "headless doll")
        (LDESC "A headless porcelain doll lies in the scrap cart. Its dress is torn, but someone has folded its hands neatly.")
        (SIZE 4)
        (ACTION HEADLESS-DOLL-F)>

<OBJECT DOLL-HEAD
        (IN SCRAP-YARD)
        (SYNONYM HEAD)
        (ADJECTIVE DOLL PORCELAIN PAINTED BLUE)
        (DESC "porcelain doll head")
        (INTERACTIONS "GIVE-TO:SCRAP-CART,HEADLESS-DOLL;GIVE:SCRAP-CART,HEADLESS-DOLL;PUT:SCRAP-CART")
        (LDESC "A porcelain doll head lies here.")
        (FLAGS NDESCBIT TAKEBIT INVISIBLE)
        (SIZE 2)
        (ACTION DOLL-HEAD-F)>

<OBJECT SCRAP-PILES
        (IN SCRAP-YARD)
        (SYNONYM PILES PILE SCRAP PLAYTHINGS HEAP TOYS TIN RIBBON SNOW WOOD RUST)
        (ADJECTIVE BROKEN DISCARDED SNOWY TOY FROZEN)
        (DESC "piles of broken toys")
        (INTERACTIONS "")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION SCRAP-PILES-F)>

<OBJECT TOY-HORSE
        (IN SCRAP-YARD)
        (SYNONYM HORSE PONY)
        (ADJECTIVE TOY THREE-LEGGED WOODEN CHIPPED MISSING)
        (DESC "three-legged horse")
        (LDESC "A toy horse, one leg missing, lies on its side.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 6)
        (ACTION TOY-HORSE-F)>

<OBJECT YARD-GATE
        (IN SCRAP-YARD)
        (SYNONYM GATE GATEWAY)
        (ADJECTIVE IRON EAST BLOCKED)
        (DESC "iron gate")
        (LDESC "An iron gate leads east, but the scrap cart blocks the way.")
        (FLAGS NDESCBIT)
        (ACTION YARD-GATE-F)>

; === OBJECTS: FOX-DEN ===

<OBJECT NUTMEG
        (IN FOX-DEN)
        (SYNONYM FOX NUTMEG VIXEN TOY EYES)
        (ADJECTIVE PATCHY STUFFED ORANGE FOX FOX-SHAPED LOPSIDED)
        (DESC "patchy fox toy")
        (INTERACTIONS "TELL:WORKSHOP-KEY,TOLLIVER-JOURNAL,LETTER,TOLLIVER-COAT,STUDY-JOURNAL")
        (LDESC "A fox-shaped toy with patchy fur curls in the den, watching you with button eyes.")
        (DESCFCN NUTMEG-DESC-F)
        (FLAGS ACTORBIT)
        (ACTION NUTMEG-F)>

<OBJECT WORKSHOP-KEY
        (IN FOX-DEN)
        (SYNONYM KEY)
        (ADJECTIVE WORKSHOP BRASS TICKING WARM CARVED)
        (DESC "workshop key")
        (LDESC "The workshop key hangs from a string around the fox's neck, ticking faintly.")
        (FLAGS TAKEBIT NDESCBIT)
        (SIZE 3)
        (ACTION WORKSHOP-KEY-F)>

<OBJECT RAG-BED
        (IN FOX-DEN)
        (SYNONYM BED NEST RAGS TWIGS SHAVINGS)
        (ADJECTIVE COSY RAG COZY CEDAR)
        (DESC "cosy rag bed")
        (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT)
        (CAPACITY 20)
        (ACTION RAG-BED-F)>

<OBJECT TOY-CANDLE
        (IN FOX-DEN)
        (SYNONYM CANDLE FLAME LIGHT)
        (ADJECTIVE TOY WAX TINY SMALL WARM STEADY)
        (DESC "toy candle")
        (LDESC "A tiny toy candle burns with a warm, steady flame. It is the only light in the den.")
        (FLAGS LIGHTBIT FLAMEBIT NDESCBIT)
        (ACTION TOY-CANDLE-F)>

<OBJECT STRING-BALL
        (IN FOX-DEN)
        (SYNONYM BALL YARN STRING)
        (ADJECTIVE RED YARN FRAYED)
        (DESC "ball of yarn")
        (INTERACTIONS "GIVE-TO:NUTMEG;GIVE:NUTMEG")
        (LDESC "A ball of red yarn sits here.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 2)
        (ACTION STRING-BALL-F)>

; === OBJECTS: TOLLIVER-STUDY ===

<OBJECT TOLLIVER-COAT
        (IN TOLLIVER-STUDY)
        (SYNONYM COAT JACKET)
        (ADJECTIVE WORN OLD TOLLIVER TWEED GRANDFATHER WARM)
        (DESC "worn coat")
        (LDESC "Grandfather's coat lies here.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 8)
        (ACTION TOLLIVER-COAT-F)>

<OBJECT TEA-CUP
        (IN TOLLIVER-STUDY)
        (SYNONYM CUP TEA MUG)
        (ADJECTIVE COLD STONE DUSTY BITTER)
        (DESC "cold cup of tea")
        (LDESC "A cup of tea sits here.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 2)
        (ACTION TEA-CUP-F)>

<OBJECT STUDY-DESK
        (IN TOLLIVER-STUDY)
        (SYNONYM DESK TABLE PAPERS)
        (ADJECTIVE WOODEN CLUTTERED STUDY)
        (DESC "cluttered wooden desk")
        (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT)
        (CAPACITY 40)
        (ACTION STUDY-DESK-F)>

<OBJECT DIAGRAM
        (IN STUDY-DESK)
        (SYNONYM DIAGRAM DRAWING PAPER PLAN)
        (ADJECTIVE WINDING HAND-DRAWN PENCILLED)
        (DESC "winding diagram")
        (INTERACTIONS "")
        (LDESC "A hand-drawn diagram of the workshop's inner workings lies here.")
        (FLAGS NDESCBIT TAKEBIT READBIT)
        (SIZE 3)
        (ACTION DIAGRAM-F)>

<OBJECT STUDY-JOURNAL
        (IN STUDY-DESK)
        (SYNONYM JOURNAL DIARY NOTEBOOK)
        (ADJECTIVE FINAL OPEN TOLLIVER GRANDFATHER)
        (DESC "open journal")
        (INTERACTIONS "")
        (LDESC "Tolliver's journal lies open to the final entry.")
        (FLAGS NDESCBIT TAKEBIT READBIT)
        (SIZE 5)
        (TEXT "I cannot wind the heart alone. The magic has grown weak, and I am old. But Pip — dear Pip — is still small enough to reach the heart chamber. If the key is found, and if Pip has made friends along the way, then perhaps the heart can beat again. I have left the key in the workshop. I only hope it is enough. — G.T.")
        (ACTION STUDY-JOURNAL-F)>

<OBJECT STUDY-CHR
        (IN TOLLIVER-STUDY)
        (SYNONYM CHAIR SEAT)
        (ADJECTIVE WOODEN OLD)
        (DESC "wooden chair")
        (LDESC "An old wooden chair sits behind the desk. Tolliver's coat hangs on its back.")
        (FLAGS NDESCBIT)
        (ACTION STUDY-CHR-F)>

; === OBJECTS: WORKSHOP-HEART ===

<OBJECT HEART-MECH
        (IN WORKSHOP-HEART)
        (SYNONYM MECHANISM HEART CLOCKWORK GEARS MACHINE)
        (ADJECTIVE GIANT CENTRAL BRASS CLOCKWORK WORKSHOP VAST SILENT STILL)
        (DESC "workshop heart")
        (INTERACTIONS "WIND:WORKSHOP-KEY")
        (DESCFCN HEART-DESC-F)
        (ACTION HEART-MECH-F)>

;"The keyhole stands in the room, not inside the heart: the heart is no
  container, so the parser could not see into it."
<OBJECT KEY-SLOT
        (IN WORKSHOP-HEART)
        (SYNONYM SLOT KEYHOLE HOLE)
        (ADJECTIVE BRASS KEY HEART)
        (DESC "brass keyhole")
        (LDESC "A brass keyhole gleams at the heart mechanism's centre. It is exactly the right size for the workshop key.")
        (FLAGS NDESCBIT)
        (ACTION KEY-SLOT-F)>

<OBJECT SILENT-TOYS
        (IN WORKSHOP-HEART)
        (SYNONYM TOYS FIGURES WITNESSES SOLDIERS DOLLS ANIMALS)
        (ADJECTIVE SILENT MOTIONLESS FROZEN TOY WOODEN PAINTED DULL)
        (DESC "silent toys")
        (LDESC "Dozens of toys stand motionless around the heart, waiting for the magic to return.")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION SILENT-TOYS-F)>

; === LOCAL-GLOBALS ===

<OBJECT BAKERY
    (IN LOCAL-GLOBALS)
    (SYNONYM BAKERY SHOP SHOPFRONT WINDOW)
    (ADJECTIVE ABANDONED OLD FROSTED)
    (DESC "bakery")
    (FLAGS NDESCBIT)
    (ACTION BAKERY-F)>

<OBJECT WORKSHOP-BUILDING
    (IN LOCAL-GLOBALS)
    (SYNONYM BUILDING WORKSHOP SHOP)
    (ADJECTIVE OLD COSY TOY TOLLIVER FROSTED)
    (DESC "workshop building")
    (FLAGS NDESCBIT)
    (ACTION WORKSHOP-BUILDING-F)>

<OBJECT MOON
    (IN LOCAL-GLOBALS)
    (SYNONYM MOON SKY)
    (ADJECTIVE WINTER BRIGHT PALE)
    (DESC "winter moon")
    (FLAGS NDESCBIT)
    (ACTION MOON-F)>

<OBJECT COBBLER
    (IN LOCAL-GLOBALS)
    (SYNONYM COBBLER SHOP SHOPFRONT SHOES BOOTS SLIPPERS)
    (ADJECTIVE OLD ABANDONED COBBLERS DUSTY)
    (DESC "cobbler's shop")
    (FLAGS NDESCBIT)
    (ACTION COBBLER-F)>

; === TOPIC OBJECTS (for ASK/TELL interaction) ===

<OBJECT TOPIC-TOLLIVER
    (IN LOCAL-GLOBALS)
    (SYNONYM TOLLIVER GRANDFATHER MAKER TOYMAKER)
    (ADJECTIVE OLD KIND GRANDFATHER)
    (DESC "Grandfather Tolliver")
    (FLAGS NDESCBIT)>

<OBJECT TOPIC-KEY
    (IN LOCAL-GLOBALS)
    (SYNONYM KEY)
    (ADJECTIVE WORKSHOP MAGIC)
    (DESC "workshop key")
    (FLAGS NDESCBIT)>

<OBJECT TOPIC-FOX
    (IN LOCAL-GLOBALS)
    (SYNONYM FOX NUTMEG)
    (ADJECTIVE PATCHY LONELY)
    (DESC "fox")
    (FLAGS NDESCBIT)>

<OBJECT COUNTER-STEPS (IN COUNTERTOP) (DESC "steps down")
    (SYNONYM STEPS STAIRS CRATE) (ADJECTIVE MAKESHIFT WOODEN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "From up here Pip can see the three landings: a stack of books, a chair seat, then a crate. The crate looks very small indeed.")
    (ACTION COUNTER-STEPS-F)>

<OBJECT LOFT-RUNGS (IN STORAGE-LOFT) (DESC "loft ladder")
    (SYNONYM LADDER RUNGS) (ADJECTIVE LOFT WOODEN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The top rung is smooth where Tolliver used to hook his thumb to pull himself into the loft.")
    (ACTION LOFT-RUNGS-F)>

<OBJECT SQUARE-PATHS (IN CLOCK-SQUARE) (DESC "cobbled paths")
    (SYNONYM PATHS PATH COBBLES SQUARE) (ADJECTIVE COBBLED WINDING CLOCK)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "The cobbles are tiny wooden blocks set on end. A red paint mark points toward the mailbox.")
    (ACTION SQUARE-PATHS-F)>

<OBJECT MAILBOX-SNOW (IN MAILBOX-CORNER) (DESC "drifted snow")
    (SYNONYM SNOW DRIFT DRIFTS CORNER) (ADJECTIVE DRIFTED FRESH DEEP QUIET)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Snow has banked up on the windy side of the corner, higher than Pip's hat. The fox tracks keep close to it, out of the wind.")
    (ACTION MAILBOX-SNOW-F)>

<OBJECT CART-TRACK (IN SCRAP-YARD) (DESC "rusted track")
    (SYNONYM TRACK RAIL RAILS) (ADJECTIVE RUSTED IRON)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Two rails curve under the cart. There is just enough room beyond the gate for all four wheels.")>

<OBJECT DEN-ENTRANCE (IN FOX-DEN) (DESC "den entrance")
    (SYNONYM ENTRANCE OPENING CRATES CRATE) (ADJECTIVE DEN NARROW OLD)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The den is tucked between old wooden crates. Rusty wire ends have been bent away from the opening, so a patch of fur can slip through without snagging.")
    (ACTION DEN-ENTRANCE-F)>

<OBJECT STUDY-STAIRS (IN TOLLIVER-STUDY) (DESC "study stairs")
    (SYNONYM STAIRS STAIRCASE STEPS) (ADJECTIVE STUDY NARROW)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "The treads fit Pip’s boots. At the far end the clock case hides them from anyone looking up from the workshop.")
    (ACTION STUDY-STAIRS-F)>

<OBJECT DISTANT-TICK (IN TOLLIVER-STUDY) (DESC "distant ticking")
    (SYNONYM TICKING TICK SOUND FLOORBOARDS BOARDS FLOOR) (ADJECTIVE DISTANT FAINT)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Pip puts an ear to the floor. This tick comes up through the boards from below the desk.")
    (ACTION DISTANT-TICK-F)>

<OBJECT HEART-PASSAGE (IN WORKSHOP-HEART) (DESC "heart passage")
    (SYNONYM PASSAGE TUNNEL) (ADJECTIVE NARROW BRASS HEART)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Brass pipes run along both sides of the passage. Pip can follow them uphill to Grandfather’s study.")>

<OBJECT DETAIL-SAILBOAT (IN WORKBENCH-TOP) (DESC "sailboat")
    (SYNONYM SAILBOAT BOAT HULL MAST) (ADJECTIVE WOODEN UNFINISHED)
    (FLAGS NDESCBIT) (INTERACTIONS "play,push,rub")
    (TEXT "Pip tips the hull. A round hole goes right through the deck for a mast, and Grandfather has already tied a sail small enough to fit.")
    (ACTION DETAIL-SAILBOAT-F)>

<OBJECT DETAIL-WOODEN-TRAIN (IN WORKBENCH-TOP) (DESC "wooden train")
    (SYNONYM TRAIN ENGINE WHEELS) (ADJECTIVE WOODEN RED)
    (FLAGS NDESCBIT) (INTERACTIONS "play,push,listen")
    (TEXT "All the red wheels turn together except the last one. A pencil cross marks the axle Grandfather still meant to fix.")
    (ACTION DETAIL-WOODEN-TRAIN-F)>

<OBJECT DETAIL-WOODEN-DUCK (IN WORKBENCH-TOP) (DESC "wooden duck")
    (SYNONYM DUCK AXLE WHEEL) (ADJECTIVE WOODEN MISSING)
    (FLAGS NDESCBIT) (INTERACTIONS "play,push,knock")
    (TEXT "Under the tilted wing, a stub of axle pokes out. The duck’s good wheel is painted orange, just like its beak.")
    (ACTION DETAIL-WOODEN-DUCK-F)>

<OBJECT DETAIL-HAMMER (IN TOOL-BENCH) (DESC "hammer")
    (SYNONYM HAMMER MALLET HAMMERS) (ADJECTIVE TINY JEWELLER'S)
    (FLAGS NDESCBIT TAKEBIT) (INTERACTIONS "")
    (TEXT "One end of the head is round as a bead. The other is flat and small enough to tap a nail into a toy shoe.") (ACTION RACK-TOOL-F)>

<OBJECT DETAIL-BRASS-LATCH (IN COUNTERTOP) (DESC "brass latch")
    (SYNONYM LATCH TONGUE) (ADJECTIVE BRASS SMALL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION LATCH-F)
    (TEXT "A thin tongue of brass hooks over the edge of the glass. A crescent worn into its end fits Pip’s thumb.")>

<OBJECT DETAIL-PAINT-MARK (IN CLOCK-SQUARE) (DESC "paint mark")
    (SYNONYM MARK PAINT ARROW) (ADJECTIVE RED PAINT)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Two brushstrokes make an arrow. The second stroke skids across a crack between the cobbles.")
    (ACTION DETAIL-PAINT-MARK-F)>

<OBJECT DETAIL-AXLES (IN SCRAP-YARD) (DESC "axles")
    (SYNONYM AXLES AXLE GREASE) (ADJECTIVE OILED CART)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "The ends shine through the old rust. Whoever looks after this cart put one neat drop of oil on each end.")>

<OBJECT MUSIC-TOOTH (DESC "brass tooth")
    (SYNONYM TOOTH TINE COMB) (ADJECTIVE BRASS LITTLE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "A pin lifts the tooth and lets go. Pip can feel it trembling for a moment after the note has died away.")
    (ACTION MUSIC-TOOTH-F)>

<OBJECT CART-WHEELS (IN SCRAP-YARD) (DESC "cart wheels")
    (SYNONYM WHEELS WHEEL RIMS RIM) (ADJECTIVE CART IRON RUSTED)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (ACTION CART-WHEELS-F)>

<OBJECT TOY-CHISELS (IN TOOL-BENCH) (DESC "chisels")
    (SYNONYM CHISELS CHISEL) (ADJECTIVE TINY)
    (FLAGS NDESCBIT TAKEBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "The widest blade is only as wide as Pip’s little fingernail. A curl of wood still clings to the narrowest one.") (ACTION RACK-TOOL-F)>

<OBJECT TOY-FILES (IN TOOL-BENCH) (DESC "needle-files")
    (SYNONYM NEEDLE-FILES FILES FILE NEEDLE-FILE) (ADJECTIVE FINE)
    (FLAGS NDESCBIT TAKEBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Pip runs a nail down the handles. One has a round end for smoothing holes, one a flat end for the space between two gear teeth.") (ACTION RACK-TOOL-F)>

<OBJECT TOWN
    (IN LOCAL-GLOBALS)
    (SYNONYM TOWN WRENFOLD HOUSES ROOFTOPS)
    (ADJECTIVE LITTLE SLEEPING SNOWY)
    (DESC "town of Wrenfold")
    (FLAGS NDESCBIT)
    (ACTION TOWN-F)>

<OBJECT BENCH-SHAVINGS (IN WORKBENCH-TOP) (DESC "cedar shavings")
    (SYNONYM SHAVINGS CURLS CURL) (ADJECTIVE CEDAR CURLY)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Pale curls of cedar lie everywhere, each one as long as Pip's arm. Grandfather's plane made them, one smooth stroke at a time.")
    (ACTION BENCH-SHAVINGS-F)>

<OBJECT WORK-LAMP (IN WORKBENCH-TOP) (DESC "work lamp")
    (SYNONYM LAMP) (ADJECTIVE WORK BRASS)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "A brass work lamp bends over the bench on a jointed arm. Its glow is low and golden, the way Grandfather leaves it when he means to come back soon.")
    (ACTION WORK-LAMP-F)>

<OBJECT HEART-CHAMBER (IN WORKSHOP-HEART) (DESC "heart chamber")
    (SYNONYM CHAMBER PIPES PIPE WALLS) (ADJECTIVE HEART BRASS ROUND)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The chamber is round, like the inside of a great pocket watch. Brass pipes climb the walls and disappear into the ceiling, carrying the heart's beat up into every corner of the workshop.")
    (ACTION HEART-CHAMBER-F)>

<OBJECT BENCH-SHELF (IN TOOL-BENCH) (DESC "tool bench")
    (SYNONYM BENCH SHELF LEDGE) (ADJECTIVE TOOL LONG LOW)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The tool bench is a long, low ledge of scarred wood, nicked by a thousand slips of the chisel. Grandfather keeps all his smallest tools here, where Pip can reach them.")
    (ACTION BENCH-SHELF-F)>

<OBJECT COUNTER-TOP (IN COUNTERTOP) (DESC "countertop")
    (SYNONYM COUNTERTOP COUNTER TOP) (ADJECTIVE SHOP POLISHED)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "The countertop is polished smooth and dark, with a ring where Grandfather always sets his teacup. From its edge Pip can see right across the moonlit workshop.")
    (ACTION COUNTER-TOP-F)>


; === THE PORTER'S BENCH ===

<ROOM WT-TILTING-STAIR (IN ROOMS) (DESC "Tilting Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "One step is cut the right size for Pip; the others are broad enough for someone with boots instead of paws. The scrap-yard is east. The tilting bench is north, and a square opening goes west to the spool shelf. The wide steps go up around the bench to the spare apron.")
 (EAST TO SCRAP-YARD) (NORTH TO WT-PORTER-BENCH) (WEST TO WT-REEL-SHELF) (UP TO WT-SPARE-APRON)>

<ROOM WT-REEL-SHELF (IN ROOMS) (DESC "Reel Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Three empty spools stand where smaller things won't roll off the shelf. One brass reel still has its old cord around it. East is the tilting stair; north is a low passage beside the bench.")
 (EAST TO WT-TILTING-STAIR) (NORTH TO WT-PAW-PASSAGE)>

<ROOM WT-PAW-PASSAGE (IN ROOMS) (DESC "Paw Passage") (FLAGS RLANDBIT ONBIT)
 (LDESC "A trail of paw prints has worn two smooth ridges along the floor. The reel shelf is south; a narrow door leads east to the bench. The ground-level rest lies north.")
 (SOUTH TO WT-REEL-SHELF) (EAST TO WT-PORTER-BENCH) (NORTH TO WT-GROUND-REST)>

<ROOM WT-GROUND-REST (IN ROOMS) (DESC "Ground Rest") (FLAGS RLANDBIT ONBIT)
 (LDESC "An old carpet off the street lies right on the ground. A coat peg is short enough for a paper hare to reach. The paw passage is south. The floor joins the bench west only when the bench is low.")
 (SOUTH TO WT-PAW-PASSAGE) (WEST PER WT-REST-TO-BENCH)>

<ROOM WT-PORTER-BENCH (IN ROOMS) (DESC "Porter's Bench") (FLAGS RLANDBIT ONBIT)
 (ACTION WT-PORTER-BENCH-F)
 (SOUTH TO WT-TILTING-STAIR) (WEST TO WT-PAW-PASSAGE)
 (NE PER WT-BENCH-TO-WINDOW) (EAST PER WT-BENCH-TO-REST)>

<ROOM WT-PORTER-WINDOW (IN ROOMS) (DESC "Porter Window") (FLAGS RLANDBIT ONBIT)
 (LDESC "A small delivery window looks onto the snow at Mailbox Corner, south. The high sill leads southwest to the tilting bench only when its near end rises. A short stair east leads to a spare apron.")
 (SOUTH TO MAILBOX-CORNER) (SW PER WT-WINDOW-TO-BENCH) (EAST TO WT-SPARE-APRON)>

<ROOM WT-SPARE-APRON (IN ROOMS) (DESC "Spare Apron") (FLAGS RLANDBIT ONBIT)
 (LDESC "A clean apron stretches across an empty chair. It is high enough to hide somebody sitting underneath. The window is west. The side door south goes down around the bench to the tilting stair.")
 (WEST TO WT-PORTER-WINDOW) (SOUTH TO WT-TILTING-STAIR)>

; === WRENFOLD NIGHT ROUNDS ===

; === UNFINISHED SHELF ===

<ROOM WT-LAMP-PLATFORM (IN ROOMS) (DESC "Lamp Platform") (FLAGS RLANDBIT ONBIT)
 (LDESC "From up here the work lamp looks like a peach with the skin off. A scarred clamp marks the place Pip can get past without tangling in the wire. Paths lead north to Taper Alley, east to Duck Framing Board, south to Paint Drying Bay, west to Duck Release Bay, and down to Workbench Top.")
 (NORTH TO WT-TAPER-ALLEY) (EAST TO WT-DUCK-FRAMING-BOARD) (SOUTH TO WT-PAINT-DRYING-BAY) (WEST TO WT-DUCK-RELEASE-BAY) (DOWN TO WORKBENCH-TOP)>

<ROOM WT-TAPER-ALLEY (IN ROOMS) (DESC "Taper Alley") (FLAGS RLANDBIT ONBIT)
 (LDESC "A line of curled shavings stops at a crack in the board. A long paint stirrer keeps the first shaving from falling down. Paths lead south to Lamp Platform, north to Wax Impressions, and west to Sanding Pocket.")
 (SOUTH TO WT-LAMP-PLATFORM) (NORTH TO WT-WAX-IMPRESSIONS) (WEST TO WT-SANDING-POCKET)>

<ROOM WT-WAX-IMPRESSIONS (IN ROOMS) (DESC "Wax Impressions") (FLAGS RLANDBIT ONBIT)
 (LDESC "Each thumbprint in the wax has a deep side and a shallow side. A double mould lies half covered by grey dust. Paths lead south to Taper Alley and east to Fingertip Rail.")
 (SOUTH TO WT-TAPER-ALLEY) (EAST TO WT-FINGERTIP-RAIL)>

<ROOM WT-FINGERTIP-RAIL (IN ROOMS) (DESC "Fingertip Rail") (FLAGS RLANDBIT ONBIT)
 (LDESC "Small hammer strokes have made the railing feel like bark. A leather guard folds around one splintered end. Paths lead west to Wax Impressions and south to Duck Framing Board.")
 (WEST TO WT-WAX-IMPRESSIONS) (SOUTH TO WT-DUCK-FRAMING-BOARD)>

<ROOM WT-DUCK-FRAMING-BOARD (IN ROOMS) (DESC "Duck Framing Board") (FLAGS RLANDBIT ONBIT)
 (LDESC "The upright board is printed with a worn outline of a duck's belly. A bent caliper holds the outline by its throat. Paths lead north to Fingertip Rail, west to Lamp Platform, and east to Axle Slot.")
 (NORTH TO WT-FINGERTIP-RAIL) (WEST TO WT-LAMP-PLATFORM) (EAST TO WT-AXLE-SLOT)>

<ROOM WT-AXLE-SLOT (IN ROOMS) (DESC "Axle Slot") (FLAGS RLANDBIT ONBIT)
 (LDESC "A splinter makes the slot look shut until Pip leans low. A peg gauge sits in a second slot with clear edges. Paths lead west to Duck Framing Board and south to Apron Turn.")
 (WEST TO WT-DUCK-FRAMING-BOARD) (SOUTH TO WT-APRON-TURN)>

<ROOM WT-APRON-TURN (IN ROOMS) (DESC "Apron Turn") (FLAGS RLANDBIT ONBIT)
 (LDESC "Dust lies on the sill except for one sharp heel print. A paper pattern has been folded across its toe. Paths lead north to Axle Slot and west to Paint Drying Bay.")
 (NORTH TO WT-AXLE-SLOT) (WEST TO WT-PAINT-DRYING-BAY)>

<ROOM WT-PAINT-DRYING-BAY (IN ROOMS) (DESC "Paint Drying Bay") (FLAGS RLANDBIT ONBIT)
 (LDESC "Tiny strips of reflected light move across the boards. A blue counterweight keeps the drying lines from touching. Paths lead east to Apron Turn, north to Lamp Platform, and south to Duck Test Track.")
 (EAST TO WT-APRON-TURN) (NORTH TO WT-LAMP-PLATFORM) (SOUTH TO WT-DUCK-TEST-TRACK)>

<ROOM WT-DUCK-TEST-TRACK (IN ROOMS) (DESC "Duck Test Track") (FLAGS RLANDBIT ONBIT)
 (LDESC "A dry yellow track circles where a shaving has been rubbed to powder. An adjustable ramp gives the duck its first few inches. Paths lead north to Paint Drying Bay and west to Pattern Cupboard.")
 (NORTH TO WT-PAINT-DRYING-BAY) (WEST TO WT-PATTERN-CUPBOARD)>

<ROOM WT-PATTERN-CUPBOARD (IN ROOMS) (DESC "Pattern Cupboard") (FLAGS RLANDBIT ONBIT)
 (LDESC "A row of pattern cards clicks together when the boards shrink in the cold. A little dividers comb holds the uncut ones apart. Paths lead east to Duck Test Track and north to Duck Release Bay.")
 (EAST TO WT-DUCK-TEST-TRACK) (NORTH TO WT-DUCK-RELEASE-BAY)>

<ROOM WT-DUCK-RELEASE-BAY (IN ROOMS) (DESC "Duck Release Bay") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pip's own shadow flutters across the duck's painted outline. A spring catch holds the yellow test track closed at its top. Paths lead south to Pattern Cupboard, east to Lamp Platform, and north to Sanding Pocket.")
 (SOUTH TO WT-PATTERN-CUPBOARD) (EAST TO WT-LAMP-PLATFORM) (NORTH TO WT-SANDING-POCKET)>

<ROOM WT-SANDING-POCKET (IN ROOMS) (DESC "Sanding Pocket") (FLAGS RLANDBIT ONBIT)
 (LDESC "A pocket of dry cedar holds the smell of breakfast. A felt brush has a flat patch where the newest apprentice stopped short. Paths lead south to Duck Release Bay and east to Taper Alley.")
 (SOUTH TO WT-DUCK-RELEASE-BAY) (EAST TO WT-TAPER-ALLEY)>

; === WRENFOLD LAMPS ===

<ROOM WT-LADDER-OF-AMBER (IN ROOMS) (DESC "Ladder of Amber") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pip can hear the wind before stepping high enough to feel it. A laced rung has bent in front of the unopened lamp. Paths lead north to Painted Lantern Step, east to Blue Wick Box, northwest to Lantern Blessing, and down to Clock Square.")
 (NORTH TO WT-PAINTED-LANTERN-STEP) (EAST TO WT-BLUE-WICK-BOX) (NW TO WT-LANTERN-BLESSING) (DOWN TO CLOCK-SQUARE)>

<ROOM WT-PAINTED-LANTERN-STEP (IN ROOMS) (DESC "Painted Lantern Step") (FLAGS RLANDBIT ONBIT)
 (LDESC "Warm glass smells faintly of dust. A yellow lens lies across one of the old windows like a closed eye. Paths lead south to Ladder of Amber and up to Sparrow Ledge.")
 (SOUTH TO WT-LADDER-OF-AMBER) (UP TO WT-SPARROW-LEDGE)>

<ROOM WT-SPARROW-LEDGE (IN ROOMS) (DESC "Sparrow Ledge") (FLAGS RLANDBIT ONBIT)
 (LDESC "A dirty spoon has collected a thin sheet of clear ice. A seed tray is propped just above it, where feet stay dry. Paths lead down to Painted Lantern Step and east to Keeper's Rest.")
 (DOWN TO WT-PAINTED-LANTERN-STEP) (EAST TO WT-KEEPER-S-REST)>

<ROOM WT-KEEPER-S-REST (IN ROOMS) (DESC "Keeper's Rest") (FLAGS RLANDBIT ONBIT)
 (LDESC "At the bend the draft passes just behind Pip's ears. A wadded keeper log is wedged against the lamp frame. Paths lead west to Sparrow Ledge and down to Stained Pane Gallery.")
 (WEST TO WT-SPARROW-LEDGE) (DOWN TO WT-STAINED-PANE-GALLERY)>

<ROOM WT-STAINED-PANE-GALLERY (IN ROOMS) (DESC "Stained Pane Gallery") (FLAGS RLANDBIT ONBIT)
 (LDESC "Old bubbles in the glass make the snow look as though it floats upward. A milky pane swings loosely from two short pins. Paths lead up to Keeper's Rest and east to Signal Mirror.")
 (UP TO WT-KEEPER-S-REST) (EAST TO WT-SIGNAL-MIRROR)>

<ROOM WT-SIGNAL-MIRROR (IN ROOMS) (DESC "Signal Mirror") (FLAGS RLANDBIT ONBIT)
 (LDESC "The copper handrail warms where the lamp's reflection wanders. A tilted mirror sends it past the houses and into the sky. Paths lead west to Stained Pane Gallery and south to Blue Wick Box.")
 (WEST TO WT-STAINED-PANE-GALLERY) (SOUTH TO WT-BLUE-WICK-BOX)>

<ROOM WT-BLUE-WICK-BOX (IN ROOMS) (DESC "Blue Wick Box") (FLAGS RLANDBIT ONBIT)
 (LDESC "The inside of the beam smells of old candle ends. A wick drum has wound itself too tightly around its centre. Paths lead north to Signal Mirror, south to Cross-Draft Stop, and west to Ladder of Amber.")
 (NORTH TO WT-SIGNAL-MIRROR) (SOUTH TO WT-CROSS-DRAFT-STOP) (WEST TO WT-LADDER-OF-AMBER)>

<ROOM WT-CROSS-DRAFT-STOP (IN ROOMS) (DESC "Cross-Draft Stop") (FLAGS RLANDBIT ONBIT)
 (LDESC "A cold draft presses Pip's jacket flat. A sprung shutter sits across the one gap where warm light could escape. Paths lead north to Blue Wick Box and west to Low Lamp Platform.")
 (NORTH TO WT-BLUE-WICK-BOX) (WEST TO WT-LOW-LAMP-PLATFORM)>

<ROOM WT-LOW-LAMP-PLATFORM (IN ROOMS) (DESC "Low Lamp Platform") (FLAGS RLANDBIT ONBIT)
 (LDESC "One shallow beam hides the wind. A stranded chain keeps the low lamp from dropping into its socket. Paths lead east to Cross-Draft Stop and north to Swallow Glass.")
 (EAST TO WT-CROSS-DRAFT-STOP) (NORTH TO WT-SWALLOW-GLASS)>

<ROOM WT-SWALLOW-GLASS (IN ROOMS) (DESC "Swallow Glass") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wing-shaped gaps in the wood catch light on their bottom edges. A cedar plug covers the oldest one. Paths lead south to Low Lamp Platform and west to Lantern Blessing.")
 (SOUTH TO WT-LOW-LAMP-PLATFORM) (WEST TO WT-LANTERN-BLESSING)>

<ROOM WT-LANTERN-BLESSING (IN ROOMS) (DESC "Lantern Blessing") (FLAGS RLANDBIT ONBIT)
 (LDESC "The sill is warm enough for the first time tonight. A double catch connects the low lamp's belt to the small lamps around the square. Paths lead east to Swallow Glass, south to Gable Cup, and southeast to Ladder of Amber.")
 (EAST TO WT-SWALLOW-GLASS) (SOUTH TO WT-GABLE-CUP) (SE TO WT-LADDER-OF-AMBER)>

<ROOM WT-GABLE-CUP (IN ROOMS) (DESC "Gable Cup") (FLAGS RLANDBIT ONBIT)
 (LDESC "A drop clicks against a white rim. A china cup catches a second drop without disturbing the first one. Paths lead north to Lantern Blessing.")
 (NORTH TO WT-LANTERN-BLESSING)>

; === UNSENT TOY LETTERS ===

<ROOM WT-WARM-POST-STEP (IN ROOMS) (DESC "Warm Post Step") (FLAGS RLANDBIT ONBIT)
 (LDESC "An old stove below the step makes a warm patch exactly Pip-shaped. A hinged slot opens beneath the longest blank on the wall. Paths lead west to Snow Stairs, north to Empty Nameboard, east to Forwarding Clock, and up to Mailbox Corner.")
 (WEST TO WT-SNOW-STAIRS) (NORTH TO WT-EMPTY-NAMEBOARD) (EAST TO WT-FORWARDING-CLOCK) (UP TO MAILBOX-CORNER)>

<ROOM WT-SNOW-STAIRS (IN ROOMS) (DESC "Snow Stairs") (FLAGS RLANDBIT ONBIT)
 (LDESC "Every step here looks freshly powdered. A chalk route is half scuffed away, leading toward a handrail. Paths lead east to Warm Post Step and west to Twine Counter.")
 (EAST TO WT-WARM-POST-STEP) (WEST TO WT-TWINE-COUNTER)>

<ROOM WT-TWINE-COUNTER (IN ROOMS) (DESC "Twine Counter") (FLAGS RLANDBIT ONBIT)
 (LDESC "Linen string smells of peppermint where it has passed through somebody's hand. A red spool has three new turns and a split rim. Paths lead east to Snow Stairs and north to Dead Letter Shelf.")
 (EAST TO WT-SNOW-STAIRS) (NORTH TO WT-DEAD-LETTER-SHELF)>

<ROOM WT-DEAD-LETTER-SHELF (IN ROOMS) (DESC "Dead Letter Shelf") (FLAGS RLANDBIT ONBIT)
 (LDESC "The shelf squares up each envelope except one curled scrap. A blue ledger is weighed open at the page with a torn corner. Paths lead south to Twine Counter and north to Sorting Bench.")
 (SOUTH TO WT-TWINE-COUNTER) (NORTH TO WT-SORTING-BENCH)>

<ROOM WT-SORTING-BENCH (IN ROOMS) (DESC "Sorting Bench") (FLAGS RLANDBIT ONBIT)
 (LDESC "Snow melts to dots along the lip of the bench. One thin flap has been slid under the edge and kept flat by the wood. Paths lead south to Dead Letter Shelf and east to Empty Nameboard.")
 (SOUTH TO WT-DEAD-LETTER-SHELF) (EAST TO WT-EMPTY-NAMEBOARD)>

<ROOM WT-EMPTY-NAMEBOARD (IN ROOMS) (DESC "Empty Nameboard") (FLAGS RLANDBIT ONBIT)
 (LDESC "Little square patches of varnish show where brass names once hung. A blank slider is the only piece still in its groove. Paths lead west to Sorting Bench, east to Reply Stair, north to Paper Mill Sill, and south to Warm Post Step.")
 (WEST TO WT-SORTING-BENCH) (EAST TO WT-REPLY-STAIR) (NORTH TO WT-PAPER-MILL-SILL) (SOUTH TO WT-WARM-POST-STEP)>

<ROOM WT-REPLY-STAIR (IN ROOMS) (DESC "Reply Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "The lowest step has a trace of blue wax in a thumb-sized dent. A stamp pad leans against it at an angle. Paths lead west to Empty Nameboard and south to Parcel Bend.")
 (WEST TO WT-EMPTY-NAMEBOARD) (SOUTH TO WT-PARCEL-BEND)>

<ROOM WT-PARCEL-BEND (IN ROOMS) (DESC "Parcel Bend") (FLAGS RLANDBIT ONBIT)
 (LDESC "Frayed cardboard cushions the corner where each narrow parcel turns. A brass guide keeps the biggest packages out of the post box. Paths lead north to Reply Stair and south to Forwarding Clock.")
 (NORTH TO WT-REPLY-STAIR) (SOUTH TO WT-FORWARDING-CLOCK)>

<ROOM WT-FORWARDING-CLOCK (IN ROOMS) (DESC "Forwarding Clock") (FLAGS RLANDBIT ONBIT)
 (LDESC "The pendulum makes two small knocks for every large one. A red lever redirects letters to their new name before the large knock lands. Paths lead north to Parcel Bend, east to Glue Kitchen, and west to Warm Post Step.")
 (NORTH TO WT-PARCEL-BEND) (EAST TO WT-GLUE-KITCHEN) (WEST TO WT-WARM-POST-STEP)>

<ROOM WT-GLUE-KITCHEN (IN ROOMS) (DESC "Glue Kitchen") (FLAGS RLANDBIT ONBIT)
 (LDESC "The air smells sweet and sticky enough to keep fleas. A cool gluepot rests on a ring of small burn marks. Paths lead west to Forwarding Clock and north to Night Dispatch.")
 (WEST TO WT-FORWARDING-CLOCK) (NORTH TO WT-NIGHT-DISPATCH)>

<ROOM WT-NIGHT-DISPATCH (IN ROOMS) (DESC "Night Dispatch") (FLAGS RLANDBIT ONBIT)
 (LDESC "A muted chime reaches one small filing slot. A wooden mouth faces the dispatch stair, not the square. Paths lead south to Glue Kitchen and northwest to Paper Mill Sill.")
 (SOUTH TO WT-GLUE-KITCHEN) (NW TO WT-PAPER-MILL-SILL)>

<ROOM WT-PAPER-MILL-SILL (IN ROOMS) (DESC "Paper Mill Sill") (FLAGS RLANDBIT ONBIT)
 (LDESC "The forms hang dry in long pale strips. A roller frame squeaks at the screw that keeps them from reaching the floor. Paths lead southeast to Night Dispatch and south to Empty Nameboard.")
 (SE TO WT-NIGHT-DISPATCH) (SOUTH TO WT-EMPTY-NAMEBOARD)>

; === SCRAP MENDERS ===

<ROOM WT-SWARF-STOOP (IN ROOMS) (DESC "Swarf Stoop") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ice tacks bright scraps of tin to the floor like little hand mirrors. A rung cradle divides the big pieces from the sharp ones. Paths lead east to Odd Parts Hook, northwest to Wool Crate, south to First Step Bend, southwest to Brush Rinse, and up to Scrap Yard.")
 (EAST TO WT-ODD-PARTS-HOOK) (NW TO WT-WOOL-CRATE) (SOUTH TO WT-FIRST-STEP-BEND) (SW TO WT-BRUSH-RINSE) (UP TO SCRAP-YARD)>

<ROOM WT-ODD-PARTS-HOOK (IN ROOMS) (DESC "Odd Parts Hook") (FLAGS RLANDBIT ONBIT)
 (LDESC "A dry wooden wheel clatters against a wet one. A whisker brush hooks loosely to a bent nail. Paths lead west to Swarf Stoop and north to Broken Trot Ledger.")
 (WEST TO WT-SWARF-STOOP) (NORTH TO WT-BROKEN-TROT-LEDGER)>

<ROOM WT-BROKEN-TROT-LEDGER (IN ROOMS) (DESC "Broken Trot Ledger") (FLAGS RLANDBIT ONBIT)
 (LDESC "One corner of the paper feels polished rather than soft. A checked ledger records caster sizes in a different pencil for each repair. Paths lead south to Odd Parts Hook and east to Crooked Hoop Alley.")
 (SOUTH TO WT-ODD-PARTS-HOOK) (EAST TO WT-CROOKED-HOOP-ALLEY)>

<ROOM WT-CROOKED-HOOP-ALLEY (IN ROOMS) (DESC "Crooked Hoop Alley") (FLAGS RLANDBIT ONBIT)
 (LDESC "Bent hoops make several almost-doors in the dim. A narrow wobble frame has one shoe sunk into mud. Paths lead west to Broken Trot Ledger and up to Bent Axle Tent.")
 (WEST TO WT-BROKEN-TROT-LEDGER) (UP TO WT-BENT-AXLE-TENT)>

<ROOM WT-BENT-AXLE-TENT (IN ROOMS) (DESC "Bent Axle Tent") (FLAGS RLANDBIT ONBIT)
 (LDESC "Light makes the canvas look warmer than it is. A cast socket waits in the one place with no tracks through the dust. Paths lead down to Crooked Hoop Alley and west to Pivoting Rack.")
 (DOWN TO WT-CROOKED-HOOP-ALLEY) (WEST TO WT-PIVOTING-RACK)>

<ROOM WT-PIVOTING-RACK (IN ROOMS) (DESC "Pivoting Rack") (FLAGS RLANDBIT ONBIT)
 (LDESC "A small shelf swings inward at the slightest touch. A pivot pin balances in a groove with both ends chipped. Paths lead east to Bent Axle Tent and west to Lamp Oil Drain.")
 (EAST TO WT-BENT-AXLE-TENT) (WEST TO WT-LAMP-OIL-DRAIN)>

<ROOM WT-LAMP-OIL-DRAIN (IN ROOMS) (DESC "Lamp Oil Drain") (FLAGS RLANDBIT ONBIT)
 (LDESC "The spill has gone opaque with cold. A felt filter blocks half the mouth where the lamp drains itself. Paths lead east to Pivoting Rack and down to Wool Crate.")
 (EAST TO WT-PIVOTING-RACK) (DOWN TO WT-WOOL-CRATE)>

<ROOM WT-WOOL-CRATE (IN ROOMS) (DESC "Wool Crate") (FLAGS RLANDBIT ONBIT)
 (LDESC "The underside of a slat has stored the smell of dry mittens. A wool pad shows six stitched rectangles and one round patch. Paths lead up to Lamp Oil Drain, south to Mule Trial Pen, and southeast to Swarf Stoop.")
 (UP TO WT-LAMP-OIL-DRAIN) (SOUTH TO WT-MULE-TRIAL-PEN) (SE TO WT-SWARF-STOOP)>

<ROOM WT-MULE-TRIAL-PEN (IN ROOMS) (DESC "Mule Trial Pen") (FLAGS RLANDBIT ONBIT)
 (LDESC "The plank ends lift at different heights. A short jack holds the tin mule off its original legs. Paths lead north to Wool Crate and west to First Step Bend.")
 (NORTH TO WT-WOOL-CRATE) (WEST TO WT-FIRST-STEP-BEND)>

<ROOM WT-FIRST-STEP-BEND (IN ROOMS) (DESC "First Step Bend") (FLAGS RLANDBIT ONBIT)
 (LDESC "A tiny scrap jackknife shines from all sides in the cold. A thin counter mat covers the one big gap that a hoof could snare. Paths lead east to Mule Trial Pen, up to Knee-High Gate, and north to Swarf Stoop.")
 (EAST TO WT-MULE-TRIAL-PEN) (UP TO WT-KNEE-HIGH-GATE) (NORTH TO WT-SWARF-STOOP)>

<ROOM WT-KNEE-HIGH-GATE (IN ROOMS) (DESC "Knee-High Gate") (FLAGS RLANDBIT ONBIT)
 (LDESC "Someone has rubbed the paint off at a mule's shoulder instead of a person's hand. A side bolt has a padded knob on its loose end. Paths lead down to First Step Bend and west to Brush Rinse.")
 (DOWN TO WT-FIRST-STEP-BEND) (WEST TO WT-BRUSH-RINSE)>

<ROOM WT-BRUSH-RINSE (IN ROOMS) (DESC "Brush Rinse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Dirty brush water has gone clear at the surface. A paste jar is warm on its uphill side where one face still sees lamplight. Paths lead east to Knee-High Gate and northeast to Swarf Stoop.")
 (EAST TO WT-KNEE-HIGH-GATE) (NE TO WT-SWARF-STOOP)>

; === MEMORY LOFT ===

<ROOM WT-RAFTER-NOOK (IN ROOMS) (DESC "Rafter Nook") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pip can see the low lights through a slot in the boards. A woven hasp hangs against the shallow side of an old chest. Paths lead south to Costume Sill, north to Roll of Applause, east to Corner Prompt, west to Seat Cushion, and down to Storage Loft.")
 (SOUTH TO WT-COSTUME-SILL) (NORTH TO WT-ROLL-OF-APPLAUSE) (EAST TO WT-CORNER-PROMPT) (WEST TO WT-SEAT-CUSHION) (DOWN TO STORAGE-LOFT)>

<ROOM WT-COSTUME-SILL (IN ROOMS) (DESC "Costume Sill") (FLAGS RLANDBIT ONBIT)
 (LDESC "Faded ribbons move when the roof breathes. A wooden slipper is wedged between one ribbon and the casement. Paths lead north to Rafter Nook and east to Names on the Beam.")
 (NORTH TO WT-RAFTER-NOOK) (EAST TO WT-NAMES-ON-THE-BEAM)>

<ROOM WT-NAMES-ON-THE-BEAM (IN ROOMS) (DESC "Names on the Beam") (FLAGS RLANDBIT ONBIT)
 (LDESC "The old curtain left a strip of vermilion on the wall. A notched cast list hangs at the bright end, written tiny enough for dolls. Paths lead west to Costume Sill and up to Sounding Sill.")
 (WEST TO WT-COSTUME-SILL) (UP TO WT-SOUNDING-SILL)>

<ROOM WT-SOUNDING-SILL (IN ROOMS) (DESC "Sounding Sill") (FLAGS RLANDBIT ONBIT)
 (LDESC "A light knock returns under Pip's heel two ticks late. A paper cone rests pointing toward the thickest curtain. Paths lead down to Names on the Beam and west to Dancer's Hook.")
 (DOWN TO WT-NAMES-ON-THE-BEAM) (WEST TO WT-DANCER-S-HOOK)>

<ROOM WT-DANCER-S-HOOK (IN ROOMS) (DESC "Dancer's Hook") (FLAGS RLANDBIT ONBIT)
 (LDESC "Three thread loops are knotted in the beam. An iron costume hook is smooth in a square no wider than a claw. Paths lead east to Sounding Sill and north to Wing Pulley.")
 (EAST TO WT-SOUNDING-SILL) (NORTH TO WT-WING-PULLEY)>

<ROOM WT-WING-PULLEY (IN ROOMS) (DESC "Wing Pulley") (FLAGS RLANDBIT ONBIT)
 (LDESC "The faded red curtain holds back a little warm air. A hidden pulley shows through one tear, tied wrong way round. Paths lead south to Dancer's Hook and east to Foxtail Mat.")
 (SOUTH TO WT-DANCER-S-HOOK) (EAST TO WT-FOXTAIL-MAT)>

<ROOM WT-FOXTAIL-MAT (IN ROOMS) (DESC "Foxtail Mat") (FLAGS RLANDBIT ONBIT)
 (LDESC "A floor mat is silver where feet haven't rubbed the nap the wrong way. An embroidered tail disappears into its centre. Paths lead west to Wing Pulley and down to Corner Prompt.")
 (WEST TO WT-WING-PULLEY) (DOWN TO WT-CORNER-PROMPT)>

<ROOM WT-CORNER-PROMPT (IN ROOMS) (DESC "Corner Prompt") (FLAGS RLANDBIT ONBIT)
 (LDESC "A stool is heavy enough to keep a page flat when the wind rises. A cloth-backed cue is bent around one leg. Paths lead up to Foxtail Mat, north to Half-Light Stage, and west to Rafter Nook.")
 (UP TO WT-FOXTAIL-MAT) (NORTH TO WT-HALF-LIGHT-STAGE) (WEST TO WT-RAFTER-NOOK)>

<ROOM WT-HALF-LIGHT-STAGE (IN ROOMS) (DESC "Half-Light Stage") (FLAGS RLANDBIT ONBIT)
 (LDESC "A thumbnail of light falls where a careful foot could avoid it. A dimmer tongue holds the reflector half closed. Paths lead south to Corner Prompt and west to Roll of Applause.")
 (SOUTH TO WT-CORNER-PROMPT) (WEST TO WT-ROLL-OF-APPLAUSE)>

<ROOM WT-ROLL-OF-APPLAUSE (IN ROOMS) (DESC "Roll of Applause") (FLAGS RLANDBIT ONBIT)
 (LDESC "A roll of old paper has been weighted to stop it making a bang. A soft stopper rests on the cobble at one end. Paths lead east to Half-Light Stage, west to Curtain Return, and south to Rafter Nook.")
 (EAST TO WT-HALF-LIGHT-STAGE) (WEST TO WT-CURTAIN-RETURN) (SOUTH TO WT-RAFTER-NOOK)>

<ROOM WT-CURTAIN-RETURN (IN ROOMS) (DESC "Curtain Return") (FLAGS RLANDBIT ONBIT)
 (LDESC "Warm air from the floor bends around a knee-height step. A padded cleat supports the return cord with one easy turn. Paths lead east to Roll of Applause and south to Seat Cushion.")
 (EAST TO WT-ROLL-OF-APPLAUSE) (SOUTH TO WT-SEAT-CUSHION)>

<ROOM WT-SEAT-CUSHION (IN ROOMS) (DESC "Seat Cushion") (FLAGS RLANDBIT ONBIT)
 (LDESC "A wrought frame creaks when the wind moves. A velvet scrap fits the one otherwise uncomfortable seat. Paths lead north to Curtain Return and east to Rafter Nook.")
 (NORTH TO WT-CURTAIN-RETURN) (EAST TO WT-RAFTER-NOOK)>


; === FIXTURES: WRENFOLD NIGHT ROUNDS ===

; === UNFINISHED SHELF FIXTURES ===

<OBJECT WT-SCARRED-CLAMP (IN WT-LAMP-PLATFORM) (DESC "scarred clamp")
 (SYNONYM CLAMP GRIP VISE) (ADJECTIVE SCARRED)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-SCARRED-CLAMP-F)>

<OBJECT WT-PAINT-STIRRER (IN WT-TAPER-ALLEY) (DESC "paint stirrer")
 (SYNONYM PADDLE ROD STIRRER) (ADJECTIVE PAINT)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-PAINT-STIRRER-F)>

<OBJECT WT-DOUBLE-MOULD (IN WT-WAX-IMPRESSIONS) (DESC "double mould")
 (SYNONYM IMPRESSION MOLD MOULD) (ADJECTIVE DOUBLE)
 (FLAGS NDESCBIT) (INTERACTIONS "search") (ACTION WT-DOUBLE-MOULD-F)>

<OBJECT WT-LEATHER-GUARD (IN WT-FINGERTIP-RAIL) (DESC "leather guard")
 (SYNONYM GUARD MITT SHIELD) (ADJECTIVE LEATHER)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-LEATHER-GUARD-F)>

<OBJECT WT-BENT-CALIPER (IN WT-DUCK-FRAMING-BOARD) (DESC "bent caliper")
 (SYNONYM CALIPER CALIPERS GAUGE) (ADJECTIVE BENT)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-BENT-CALIPER-F)>

<OBJECT WT-PEG-GAUGE (IN WT-AXLE-SLOT) (DESC "peg gauge")
 (SYNONYM DEPTH GAUGE RULER) (ADJECTIVE PEG)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-PEG-GAUGE-F)>

<OBJECT WT-PAPER-PATTERN (IN WT-APRON-TURN) (DESC "paper pattern")
 (SYNONYM PATTERN SKIRT TEMPLATE) (ADJECTIVE PAPER)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-PAPER-PATTERN-F)>

<OBJECT WT-BLUE-COUNTERWEIGHT (IN WT-PAINT-DRYING-BAY) (DESC "blue counterweight")
 (SYNONYM COBBLER COUNTERWEIGHT WEIGHT) (ADJECTIVE BLUE)
 (FLAGS NDESCBIT) (INTERACTIONS "raise") (ACTION WT-BLUE-COUNTERWEIGHT-F)>

<OBJECT WT-ADJUSTABLE-RAMP (IN WT-DUCK-TEST-TRACK) (DESC "adjustable ramp")
 (SYNONYM RAMP SLOPE) (ADJECTIVE ADJUSTABLE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-ADJUSTABLE-RAMP-F)>

<OBJECT WT-DIVIDERS-COMB (IN WT-PATTERN-CUPBOARD) (DESC "dividers comb")
 (SYNONYM COMB SPACER) (ADJECTIVE DIVIDERS)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-DIVIDERS-COMB-F)>

<OBJECT WT-SPRING-CATCH (IN WT-DUCK-RELEASE-BAY) (DESC "spring catch")
 (SYNONYM CATCH LATCH RELEASE) (ADJECTIVE SPRING)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-SPRING-CATCH-F)>

<OBJECT WT-FELT-BRUSH (IN WT-SANDING-POCKET) (DESC "felt brush")
 (SYNONYM BRISTLES BRUSH SWEEPER) (ADJECTIVE FELT)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-FELT-BRUSH-F)>

; === WRENFOLD LAMPS FIXTURES ===

<OBJECT WT-LACED-RUNG (IN WT-LADDER-OF-AMBER) (DESC "laced rung")
 (SYNONYM BRACE RUNG STEP) (ADJECTIVE LACED)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-LACED-RUNG-F)>

<OBJECT WT-YELLOW-LENS (IN WT-PAINTED-LANTERN-STEP) (DESC "yellow lens")
 (SYNONYM GLASS LENS OPTIC) (ADJECTIVE YELLOW)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-YELLOW-LENS-F)>

<OBJECT WT-SEED-TRAY (IN WT-SPARROW-LEDGE) (DESC "seed tray")
 (SYNONYM HOPPER PAN TRAY) (ADJECTIVE SEED)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-SEED-TRAY-F)>

<OBJECT WT-KEEPER-LOG (IN WT-KEEPER-S-REST) (DESC "keeper log")
 (SYNONYM BOOK LEDGER LOG) (ADJECTIVE KEEPER)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-KEEPER-LOG-F)>

<OBJECT WT-MILKY-PANE (IN WT-STAINED-PANE-GALLERY) (DESC "milky pane")
 (SYNONYM PANE SHEET WINDOW) (ADJECTIVE MILKY)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-MILKY-PANE-F)>

<OBJECT WT-TILTED-MIRROR (IN WT-SIGNAL-MIRROR) (DESC "tilted mirror")
 (SYNONYM GLASS MIRROR REFLECTOR) (ADJECTIVE TILTED)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-TILTED-MIRROR-F)>

<OBJECT WT-WICK-DRUM (IN WT-BLUE-WICK-BOX) (DESC "wick drum")
 (SYNONYM DRUM REEL SPOOL) (ADJECTIVE WICK)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-WICK-DRUM-F)>

<OBJECT WT-SPRUNG-SHUTTER (IN WT-CROSS-DRAFT-STOP) (DESC "sprung shutter")
 (SYNONYM DRAFT LID SHUTTER) (ADJECTIVE SPRUNG)
 (FLAGS NDESCBIT) (INTERACTIONS "close") (ACTION WT-SPRUNG-SHUTTER-F)>

<OBJECT WT-STRANDED-CHAIN (IN WT-LOW-LAMP-PLATFORM) (DESC "stranded chain")
 (SYNONYM CHAIN LAMP LINK) (ADJECTIVE STRANDED)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-STRANDED-CHAIN-F)>

<OBJECT WT-CEDAR-PLUG (IN WT-SWALLOW-GLASS) (DESC "cedar plug")
 (SYNONYM BUNG PLUG WEDGE) (ADJECTIVE CEDAR)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-CEDAR-PLUG-F)>

<OBJECT WT-DOUBLE-CATCH (IN WT-LANTERN-BLESSING) (DESC "double catch")
 (SYNONYM CATCH FASTENER LATCH) (ADJECTIVE DOUBLE)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-DOUBLE-CATCH-F)>

<OBJECT WT-CHINA-CUP (IN WT-GABLE-CUP) (DESC "china cup")
 (SYNONYM BOWL CUP MUG) (ADJECTIVE CHINA)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION WT-CHINA-CUP-F)>

; === UNSENT TOY LETTERS FIXTURES ===

<OBJECT WT-HINGED-SLOT (IN WT-WARM-POST-STEP) (DESC "hinged slot")
 (SYNONYM HATCH INTAKE SLOT) (ADJECTIVE HINGED)
 (FLAGS NDESCBIT DOORBIT) (INTERACTIONS "open") (ACTION WT-HINGED-SLOT-F)>

<OBJECT WT-CHALK-ROUTE (IN WT-SNOW-STAIRS) (DESC "chalk route")
 (SYNONYM ARROW DRAWING ROUTE) (ADJECTIVE CHALK)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-CHALK-ROUTE-F)>

<OBJECT WT-RED-SPOOL (IN WT-TWINE-COUNTER) (DESC "red spool")
 (SYNONYM BOBBIN REEL SPOOL) (ADJECTIVE RED)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-RED-SPOOL-F)>

<OBJECT WT-BLUE-LEDGER (IN WT-DEAD-LETTER-SHELF) (DESC "blue ledger")
 (SYNONYM BOOK LEDGER REGISTER) (ADJECTIVE BLUE)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-BLUE-LEDGER-F)>

<OBJECT WT-THIN-FLAP (IN WT-SORTING-BENCH) (DESC "thin flap")
 (SYNONYM COVER ENVELOPE FLAP) (ADJECTIVE THIN)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION WT-THIN-FLAP-F)>

<OBJECT WT-BLANK-SLIDER (IN WT-EMPTY-NAMEBOARD) (DESC "blank slider")
 (SYNONYM MARKER PLATE SLIDER) (ADJECTIVE BLANK)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-BLANK-SLIDER-F)>

<OBJECT WT-STAMP-PAD (IN WT-REPLY-STAIR) (DESC "stamp pad")
 (SYNONYM INK PAD) (ADJECTIVE STAMP)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION WT-STAMP-PAD-F)>

<OBJECT WT-BRASS-GUIDE (IN WT-PARCEL-BEND) (DESC "brass guide")
 (SYNONYM DIVIDER GUIDE RAIL) (ADJECTIVE BRASS)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-BRASS-GUIDE-F)>

<OBJECT WT-RED-LEVER (IN WT-FORWARDING-CLOCK) (DESC "red lever")
 (SYNONYM HANDLE LEVER SWITCH) (ADJECTIVE RED)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-RED-LEVER-F)>

<OBJECT WT-COOL-GLUEPOT (IN WT-GLUE-KITCHEN) (DESC "cool gluepot")
 (SYNONYM GLUEPOT PASTE POT) (ADJECTIVE COOL)
 (FLAGS NDESCBIT) (INTERACTIONS "smell") (ACTION WT-COOL-GLUEPOT-F)>

<OBJECT WT-WOODEN-MOUTH (IN WT-NIGHT-DISPATCH) (DESC "wooden mouth")
 (SYNONYM LETTERBOX MOUTH SLOT) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-WOODEN-MOUTH-F)>

<OBJECT WT-ROLLER-FRAME (IN WT-PAPER-MILL-SILL) (DESC "roller frame")
 (SYNONYM FRAME ROLLER SPINDLE) (ADJECTIVE ROLLER)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-ROLLER-FRAME-F)>

; === SCRAP MENDERS FIXTURES ===

<OBJECT WT-RUNG-CRADLE (IN WT-SWARF-STOOP) (DESC "rung cradle")
 (SYNONYM CRADLE HOLDER RACK) (ADJECTIVE RUNG)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-RUNG-CRADLE-F)>

<OBJECT WT-WHISKER-BRUSH (IN WT-ODD-PARTS-HOOK) (DESC "whisker brush")
 (SYNONYM BRUSH SCRAPER SCRUBBER) (ADJECTIVE WHISKER)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-WHISKER-BRUSH-F)>

<OBJECT WT-CHECKED-LEDGER (IN WT-BROKEN-TROT-LEDGER) (DESC "checked ledger")
 (SYNONYM BOOK LEDGER TALLY) (ADJECTIVE CHECKED)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-CHECKED-LEDGER-F)>

<OBJECT WT-WOBBLE-FRAME (IN WT-CROOKED-HOOP-ALLEY) (DESC "wobble frame")
 (SYNONYM BRACKET FRAME SUPPORT) (ADJECTIVE WOBBLE)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-WOBBLE-FRAME-F)>

<OBJECT WT-CAST-SOCKET (IN WT-BENT-AXLE-TENT) (DESC "cast socket")
 (SYNONYM COUPLING SOCKET) (ADJECTIVE CAST)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-CAST-SOCKET-F)>

<OBJECT WT-PIVOT-PIN (IN WT-PIVOTING-RACK) (DESC "pivot pin")
 (SYNONYM AXLE DOWEL PIN) (ADJECTIVE PIVOT)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-PIVOT-PIN-F)>

<OBJECT WT-FELT-FILTER (IN WT-LAMP-OIL-DRAIN) (DESC "felt filter")
 (SYNONYM FILTER PLUG STRAINER) (ADJECTIVE FELT)
 (FLAGS NDESCBIT) (INTERACTIONS "raise") (ACTION WT-FELT-FILTER-F)>

<OBJECT WT-WOOL-PAD (IN WT-WOOL-CRATE) (DESC "wool pad")
 (SYNONYM CUSHION PACKING PAD) (ADJECTIVE WOOL)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION WT-WOOL-PAD-F)>

<OBJECT WT-SHORT-JACK (IN WT-MULE-TRIAL-PEN) (DESC "short jack")
 (SYNONYM JACK LIFTER) (ADJECTIVE SHORT)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-SHORT-JACK-F)>

<OBJECT WT-COUNTER-MAT (IN WT-FIRST-STEP-BEND) (DESC "counter mat")
 (SYNONYM MAT RUG TREAD) (ADJECTIVE COUNTER)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-COUNTER-MAT-F)>

<OBJECT WT-SIDE-BOLT (IN WT-KNEE-HIGH-GATE) (DESC "side bolt")
 (SYNONYM BAR BOLT LOCK) (ADJECTIVE SIDE)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-SIDE-BOLT-F)>

<OBJECT WT-PASTE-JAR (IN WT-BRUSH-RINSE) (DESC "paste jar")
 (SYNONYM CUP JAR) (ADJECTIVE PASTE)
 (FLAGS NDESCBIT) (INTERACTIONS "smell") (ACTION WT-PASTE-JAR-F)>

; === MEMORY LOFT FIXTURES ===

<OBJECT WT-WOVEN-HASP (IN WT-RAFTER-NOOK) (DESC "woven hasp")
 (SYNONYM HASP LATCH STRAP) (ADJECTIVE WOVEN)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION WT-WOVEN-HASP-F)>

<OBJECT WT-WOODEN-SLIPPER (IN WT-COSTUME-SILL) (DESC "wooden slipper")
 (SYNONYM CLOG SHOE SLIPPER) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION WT-WOODEN-SLIPPER-F)>

<OBJECT WT-NOTCHED-CAST-LIST (IN WT-NAMES-ON-THE-BEAM) (DESC "notched cast list")
 (SYNONYM LIST ROSTER) (ADJECTIVE CAST NOTCHED)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-NOTCHED-CAST-LIST-F)>

<OBJECT WT-PAPER-CONE (IN WT-SOUNDING-SILL) (DESC "paper cone")
 (SYNONYM CONE FUNNEL HORN) (ADJECTIVE PAPER)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION WT-PAPER-CONE-F)>

<OBJECT WT-IRON-COSTUME-HOOK (IN WT-DANCER-S-HOOK) (DESC "iron costume hook")
 (SYNONYM HANGER HOOK PEG) (ADJECTIVE COSTUME IRON)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-IRON-COSTUME-HOOK-F)>

<OBJECT WT-HIDDEN-PULLEY (IN WT-WING-PULLEY) (DESC "hidden pulley")
 (SYNONYM BLOCK PULLEY SHEAVE) (ADJECTIVE HIDDEN)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-HIDDEN-PULLEY-F)>

<OBJECT WT-EMBROIDERED-TAIL (IN WT-FOXTAIL-MAT) (DESC "embroidered tail")
 (SYNONYM STITCH TAIL) (ADJECTIVE EMBROIDERED)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-EMBROIDERED-TAIL-F)>

<OBJECT WT-BACKED-CUE (IN WT-CORNER-PROMPT) (DESC "backed cue")
 (SYNONYM CARD CUE PROMPT) (ADJECTIVE BACKED)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-BACKED-CUE-F)>

<OBJECT WT-DIMMER-TONGUE (IN WT-HALF-LIGHT-STAGE) (DESC "dimmer tongue")
 (SYNONYM SHADING SWITCH TONGUE) (ADJECTIVE DIMMER)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-DIMMER-TONGUE-F)>

<OBJECT WT-SOFT-STOPPER (IN WT-ROLL-OF-APPLAUSE) (DESC "soft stopper")
 (SYNONYM BUFFER PLUG STOPPER) (ADJECTIVE SOFT)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION WT-SOFT-STOPPER-F)>

<OBJECT WT-PADDED-CLEAT (IN WT-CURTAIN-RETURN) (DESC "padded cleat")
 (SYNONYM CLEAT FASTENER TIE) (ADJECTIVE PADDED)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-PADDED-CLEAT-F)>

<OBJECT WT-VELVET-SCRAP (IN WT-SEAT-CUSHION) (DESC "velvet scrap")
 (SYNONYM CLOTH PATCH SCRAP) (ADJECTIVE VELVET)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION WT-VELVET-SCRAP-F)>

; Toys that still occupy the world after their trials.

<OBJECT WT-TIN-DUCK (IN WT-DUCK-RELEASE-BAY) (DESC "tin test duck")
 (SYNONYM DUCK MODEL) (ADJECTIVE TIN TEST)
 (FDESC "A little tin test duck waits above the track. It is a model of the unfinished wooden duck downstairs.")
 (LDESC "The little tin test duck waits on the track, balanced on both wheels.")
 (INTERACTIONS "push,knock") (ACTION WT-TIN-DUCK-F)>

<OBJECT WT-TIN-MULE (IN WT-MULE-TRIAL-PEN) (DESC "tin mule")
 (SYNONYM MULE TOY) (ADJECTIVE TIN CROOKED)
 (FDESC "A tin mule with a crooked hind leg waits beside the jack.")
 (LDESC "The tin mule braces its own weight on a crooked hind leg.")
 (INTERACTIONS "rub,listen") (ACTION WT-TIN-MULE-F)>


; === PORTER'S BENCH FIXTURES ===

<OBJECT WT-PORTER-TRAY (IN WT-PORTER-BENCH) (DESC "slatted bench tray")
 (SYNONYM BENCH TRAY TRESTLE) (ADJECTIVE SLATTED PORTER)
 (FLAGS NDESCBIT) (ACTION WT-PORTER-TRAY-F)>

<OBJECT WT-COUNTER-CUP (IN WT-PORTER-BENCH) (DESC "counterweight cup")
 (SYNONYM CUP COUNTERWEIGHT PAN) (ADJECTIVE COUNTERWEIGHT)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 20) (ACTION WT-COUNTER-CUP-F)>

<OBJECT WT-BRASS-REEL (IN WT-REEL-SHELF) (DESC "brass reel")
 (SYNONYM REEL SPOOL) (ADJECTIVE BRASS) (FLAGS TAKEBIT)
 (INTERACTIONS "PUT-ON:WT-COUNTER-CUP;SHOW:WT-PURL;GIVE:WT-PURL") (ACTION WT-BRASS-REEL-F)>

<OBJECT WT-PURL (IN WT-PORTER-BENCH) (DESC "Purl the paper hare")
 (SYNONYM PURL HARE RABBIT PORTER) (ADJECTIVE PAPER)
 (FLAGS ACTORBIT) (DESCFCN WT-PURL-DESC) (INTERACTIONS "SHOW:WT-BRASS-REEL;GIVE:WT-BRASS-REEL") (ACTION WT-PURL-F)>

<OBJECT WT-PAW-SILL (IN WT-PORTER-WINDOW) (DESC "paw-height sill")
 (SYNONYM SILL WINDOW) (ADJECTIVE PAW HEIGHT) (FLAGS NDESCBIT) (ACTION WT-PAW-SILL-F)>

<OBJECT WT-COAT-PEG (IN WT-GROUND-REST) (DESC "short coat peg")
 (SYNONYM PEG HOOK) (ADJECTIVE SHORT COAT) (FLAGS NDESCBIT) (ACTION WT-COAT-PEG-F)>

<OBJECT WT-AIRY-APRON (IN WT-SPARE-APRON) (DESC "spare apron")
 (SYNONYM APRON CLOTH) (ADJECTIVE SPARE CLEAN) (FLAGS NDESCBIT) (ACTION WT-AIRY-APRON-F)>

<OBJECT WT-PAW-RIDGES (IN WT-PAW-PASSAGE) (DESC "worn paw ridges")
 (SYNONYM RIDGES PRINTS TRACKS) (ADJECTIVE WORN PAW) (FLAGS NDESCBIT PLURALBIT) (ACTION WT-PAW-RIDGES-F)>

<OBJECT WT-SHORT-STEP (IN WT-TILTING-STAIR) (DESC "short stair step")
 (SYNONYM STAIR STEP) (ADJECTIVE SHORT LOW) (FLAGS NDESCBIT) (ACTION WT-SHORT-STEP-F)>
