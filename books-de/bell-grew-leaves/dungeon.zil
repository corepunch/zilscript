<ROOM COURT (DESC "Glockenhof") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (EAST TO STORE) (NORTH TO SPRING)
 (SOUTH "Der Weg hinunter ins Dorf liegt hinter dir. Heute ist die Glocke deine Aufgabe, also bleibst du oben im Hof.")
 (GLOBAL FOG HOLLOW) (ACTION COURT-F)
      (DOWN TO BL-LOWER-GATE)
      (UP TO BL-FROST-TRELLIS)>
<ROOM STORE (DESC "Schilflager") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO COURT) (ACTION STORE-F)
      (DOWN TO BL-DAMP-STORE-FOOT)
      (UP TO BL-SHELF-HATCH)>
<ROOM SPRING (DESC "Quellweg") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO COURT) (EAST TO LANDING) (GLOBAL FOG) (ACTION SPRING-F)
      (UP TO BL-WARMING-HUT)>
<ROOM LANDING (DESC "Ladenabsatz") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO SPRING)
 (EAST "Hinter der Mauer fällt der Hang steil in den Nebel ab. Du bleibst sicher auf dem Absatz.")
 (GLOBAL FOG HOLLOW) (ACTION LANDING-F)
      (UP TO BL-SHARDS-OF-LIGHT)>


<OBJECT BELL (IN COURT) (DESC "Wurzelglocke") (SYNONYM WURZELGLOCKE GLOCKE WURZEL WURZELN FASSUNG HOLZ RAND LOCH BALKEN BLATT BLÄTTER)
 (ADJECTIVE ALT DÜNN HÖLZERN)
 (FLAGS NDESCBIT CONTBIT SEARCHBIT OPENBIT SURFACEBIT) (CAPACITY 20)
 (INTERACTIONS "ring,listen,rub,smell,knock") (ACTION BELL-F)>

<OBJECT WICK (IN STORE) (DESC "Schilfdocht") (SYNONYM DOCHT SCHILFDOCHT)
 (ADJECTIVE TROCKEN NASS FEUCHT)
 (FDESC "Ein Schilfdocht liegt auf dem Regal.")
 (FLAGS TAKEBIT) (SIZE 4)
 (INTERACTIONS "wave,smell;PUT:TROUGH,BELL") (ACTION WICK-F)>

<OBJECT TILE (IN STORE) (DESC "Signaltafel") (SYNONYM TAFEL SIGNALTAFEL BILD BILDER)
 (ADJECTIVE BEMALT ALT)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read,rub,knock") (ACTION TILE-F)>

<OBJECT SPOUT (IN SPRING) (DESC "Drehauslauf") (SYNONYM AUSLAUF DREHAUSLAUF HAHN ROHR)
 (ADJECTIVE MESSING)
 (FLAGS NDESCBIT) (INTERACTIONS "turn,listen,rub") (ACTION SPOUT-F)>

<OBJECT TROUGH (IN SPRING) (DESC "Einweichschale") (SYNONYM SCHALE EINWEICHSCHALE BECKEN RISS)
 (ADJECTIVE STEIN LEER VOLL)
 (FLAGS NDESCBIT CONTBIT SEARCHBIT OPENBIT SURFACEBIT) (CAPACITY 20)
 (INTERACTIONS "listen,drink") (ACTION TROUGH-F)>

<OBJECT SHUTTER (IN LANDING) (DESC "Frostladen") (SYNONYM LADEN FROSTLADEN KLAPPE RIEGEL)
 (ADJECTIVE ALT ECKIG)
 (FLAGS NDESCBIT DOORBIT)
 (INTERACTIONS "open,close,listen,knock") (ACTION SHUTTER-F)>

<OBJECT BUNDLES (IN STORE) (DESC "Schilfbündel") (SYNONYM BÜNDEL SCHILFBÜNDEL SCHILF)
 (ADJECTIVE GEBUNDEN)
 (FLAGS NDESCBIT PLURALBIT) (ACTION BUNDLES-F)>

<OBJECT FOG (IN LOCAL-GLOBALS) (DESC "Nebel") (SYNONYM NEBEL LUFTZUG HIMMEL)
 (ADJECTIVE WEISS KALT)
 (FLAGS NDESCBIT) (INTERACTIONS "listen,smell,rub") (ACTION FOG-F)>

<OBJECT HOLLOW (IN LOCAL-GLOBALS) (DESC "Senke") (SYNONYM SENKE DORF NACHBARN LAMPE)
 (ADJECTIVE ANDER)
 (FLAGS NDESCBIT) (ACTION HOLLOW-F)>

<OBJECT COURT-YARD (IN COURT) (DESC "Pflasterhof") (SYNONYM PFLASTERHOF HOF PFLASTER MAUER MOOS DURCHGANG)
 (ADJECTIVE GEPFLASTERT NIEDRIG MOOSIG)
 (FLAGS NDESCBIT) (ACTION COURT-YARD-F)>

<OBJECT STORE-SHED (IN STORE) (DESC "Schuppen") (SYNONYM SCHUPPEN REGAL ECKEN WAND GRAS DACH)
 (ADJECTIVE SCHMAL STAUBIG TROCKEN)
 (FLAGS NDESCBIT) (ACTION STORE-SHED-F)>

<OBJECT SPRING-LEDGE (IN SPRING) (DESC "Moosabsatz") (SYNONYM MOOSABSATZ ABSATZ HANG FELS STEINE STUFEN MOOS)
 (ADJECTIVE MOOSIG STEIN)
 (FLAGS NDESCBIT) (ACTION SPRING-LEDGE-F)>

<OBJECT WATER (IN SPRING) (DESC "Quellwasser") (SYNONYM QUELLWASSER WASSER QUELLE BACH)
 (ADJECTIVE KALT FLIESSEND)
 (FLAGS NDESCBIT) (ACTION WATER-F)>

<OBJECT PLATFORM (IN LANDING) (DESC "Steinabsatz") (SYNONYM STEINABSATZ ABSATZ KANTE STUFEN MAUER ECKEN)
 (ADJECTIVE STEIN KLEIN)
 (FLAGS NDESCBIT) (ACTION PLATFORM-F)>

;"End of world data."

; === VILLAGES OF THE HOLLOW ===

; === LAMPS OF THE NEAR VILLAGE ===

<ROOM BL-LOWER-GATE (IN ROOMS) (DESC "Unteres Tor") (FLAGS RLANDBIT ONBIT)
 (LDESC "Nebel sammelt sich um den Seilgriff des Tors. Warme Asche weht aus der Backstube im Norden. Der Schatten des Juweliers liegt im Osten, die Mauer biegt nach Süden, und die Handlampenbrücke führt nach Westen. Der Glockenhof liegt bergauf.")
 (NORTH TO BL-ASH-BAKEHOUSE) (EAST TO BL-SHADED-JEWELER) (SOUTH TO BL-ELBOW-WALL) (WEST TO BL-HAND-LAMP-BRIDGE) (UP TO COURT)>

<ROOM BL-ASH-BAKEHOUSE (IN ROOMS) (DESC "Aschenbackstube") (FLAGS RLANDBIT ONBIT)
 (LDESC "Warme Asche duftet süßer als Brot. Ein eiserner Brotschieber liegt quer über dem Ofen, und im Westen arbeitet deine Mutter. Der Weg führt nach Süden zum unteren Tor und nach Norden zur abgenutzten Treppe.")
 (SOUTH TO BL-LOWER-GATE) (NORTH TO BL-NOTCHES-IN-THE-STAIR) (WEST TO BL-KNEADING-ROOM)>

<ROOM BL-NOTCHES-IN-THE-STAIR (IN ROOMS) (DESC "Kerben in der Treppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Stein ist unten an drei Stellen blank gerieben. Eine weiße Grenztafel steht bündig mit der letzten Stufe. Die Aschenbackstube liegt im Süden, die erste Lampenstufe im Osten.")
 (SOUTH TO BL-ASH-BAKEHOUSE) (EAST TO BL-FIRST-LAMP-STEP)>

<ROOM BL-FIRST-LAMP-STEP (IN ROOMS) (DESC "Erste Lampenstufe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Wind wärmt einen Knöchel und kühlt den anderen. Eine niedrige Lampenschale sitzt in einer ausgeschabten Halterung, in die eine große Flamme nicht passen würde. Die Treppenkerben liegen im Westen, der schattige Juwelier im Süden.")
 (WEST TO BL-NOTCHES-IN-THE-STAIR) (SOUTH TO BL-SHADED-JEWELER)>

<ROOM BL-SHADED-JEWELER (IN ROOMS) (DESC "Schattiger Juwelier") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein loser Faden glänzt neben einer Laternenhaube aus Blech. Der schattige Weg trifft im Norden auf die Lampenstufe und im Westen auf das untere Tor. Im Osten beginnt der Kreidegang.")
 (NORTH TO BL-FIRST-LAMP-STEP) (WEST TO BL-LOWER-GATE) (EAST TO BL-CHALK-CRAWL)>

<ROOM BL-CHALK-CRAWL (IN ROOMS) (DESC "Kreidegang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Boden ist warm genug, um nach nasser Kreide zu riechen. Eine gewachste Spannleine liegt an der schwammigen Wand. Der schattige Juwelier liegt im Westen, die Brückennische im Süden.")
 (WEST TO BL-SHADED-JEWELER) (SOUTH TO BL-BRIDGE-ALCOVE)>

<ROOM BL-BRIDGE-ALCOVE (IN ROOMS) (DESC "Brückennische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jemand hat eine fußgroße Mulde gehauen, um windgeschützt darin zu stehen. Eine quadratische Blende deckt einen Teil einer quadratischen Öffnung ab. Der Kreidegang liegt im Norden, die Ellbogenmauer im Westen.")
 (NORTH TO BL-CHALK-CRAWL) (WEST TO BL-ELBOW-WALL)>

<ROOM BL-ELBOW-WALL (IN ROOMS) (DESC "Ellbogenmauer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Stein ragt wie ein gebeugter Ellbogen in den Weg. Ein Ersatzring aus Messing ist noch warm vom letzten Tageslicht. Der Weg gabelt sich nach Osten zur Brückennische und nach Norden zum unteren Tor. Im Süden liegt der Ruheplatz.")
 (EAST TO BL-BRIDGE-ALCOVE) (NORTH TO BL-LOWER-GATE) (SOUTH TO BL-REST-SEAT)>

<ROOM BL-REST-SEAT (IN ROOMS) (DESC "Ruheplatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Sitz steht weit genug vom Weg zurück, damit zwei Füße einander begegnen können, ohne sich zu berühren. Eine schwere Filzauflage hält einen Streifen Stein trocken. Der Weg gabelt sich nach Norden zur Ellbogenmauer und nach Westen zur Wächternische.")
 (NORTH TO BL-ELBOW-WALL) (WEST TO BL-WATCHMAN-S-NOOK)>

<ROOM BL-WATCHMAN-S-NOOK (IN ROOMS) (DESC "Wächternische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Feuchte Ringe breiten sich um eine Reihe kleiner Zapfenlöcher aus. Eine dunkle Rassel enthält drei trockene Kiesel. Der Ruheplatz liegt im Osten, die Handlampenbrücke im Norden.")
 (EAST TO BL-REST-SEAT) (NORTH TO BL-HAND-LAMP-BRIDGE)>

<ROOM BL-HAND-LAMP-BRIDGE (IN ROOMS) (DESC "Handlampenbrücke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Brückengeländer ist grün gesprenkelt, wo alle mit nassen Ärmeln vorbeigekommen sind. Eine Abdeckung mit drei Fenstern liegt auf der nahen brennenden Lampe. Eine kleine Rampe führt im Norden unter dem Geländer hindurch. Der Weg gabelt sich nach Süden zur Wächternische und nach Osten zum unteren Tor.")
 (SOUTH TO BL-WATCHMAN-S-NOOK) (EAST TO BL-LOWER-GATE) (NORTH TO BL-SLOPING-RAMP)>

; === ROOF GARDENS ===

<ROOM BL-FROST-TRELLIS (IN ROOMS) (DESC "Frostspalier") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine biegsame Rippe hat sich aus dem Spalier gelöst. Das grüne Fliesenbrett liegt im Norden und das Becken im Osten. Das Dachbeet liegt im Nordwesten, der Glockenhof darunter.")
 (NORTH TO BL-GREEN-TILE-SHELF) (EAST TO BL-GARDEN-SINK) (NW TO BL-ROOF-BED-SIGNAL) (DOWN TO COURT)>

<ROOM BL-GREEN-TILE-SHELF (IN ROOMS) (DESC "Grünes Fliesenbrett") (FLAGS RLANDBIT ONBIT)
 (LDESC "Auf der schattigen Seite des Bretts ist der Frost weiß, in der Sonne durchscheinend. Eine grüne Fliese lehnt am lebenden Ast. Das Frostspalier liegt im Süden, der Schattenhocker darüber.")
 (SOUTH TO BL-FROST-TRELLIS) (UP TO BL-SHADOW-STOOL)>

<ROOM BL-SHADOW-STOOL (IN ROOMS) (DESC "Schattenhocker") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jedes Bein berührt eine andere trockene Markierung. Ein schmaler Drehteller hebt den Hocker eine Latte höher als den Rest des Dachs. Der Wirrgang führt nach Osten, das grüne Fliesenbrett liegt darunter.")
 (DOWN TO BL-GREEN-TILE-SHELF) (EAST TO BL-PASSAGE-OF-TANGLES)>

<ROOM BL-PASSAGE-OF-TANGLES (IN ROOMS) (DESC "Wirrgang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Welle feuchten Grases nimmt die Form des Gangs an. Eine ausgefranste Quaste spannt sich hüfthoch hindurch. Der Schattenhocker liegt im Westen, die ummauerten Töpfe darunter.")
 (WEST TO BL-SHADOW-STOOL) (DOWN TO BL-WALLED-POTS)>

<ROOM BL-WALLED-POTS (IN ROOMS) (DESC "Ummauerte Töpfe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kiesel klappern selbst im leisesten Wind. Ein unglasierter Trog sitzt in einer flachen Rille und ist wärmer als die Wand. Die Übungsblattschiene liegt im Osten, der Wirrgang darüber.")
 (UP TO BL-PASSAGE-OF-TANGLES) (EAST TO BL-PRACTICE-LEAF-RAIL)>

<ROOM BL-PRACTICE-LEAF-RAIL (IN ROOMS) (DESC "Übungsblattschiene") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Schiene ist gerade feucht genug, einen Ärmel dunkel zu färben. Ein gefaltetes Probeblatt liegt unter der dünnsten von drei Klammern. Der Weg gabelt sich nach Westen zu den ummauerten Töpfen und nach Süden zum Gartenbecken. Die Schiene führt nach Osten durch einen Dachschlitz.")
 (WEST TO BL-WALLED-POTS) (SOUTH TO BL-GARDEN-SINK) (EAST TO BL-WIND-SLOT)>

<ROOM BL-GARDEN-SINK (IN ROOMS) (DESC "Gartenbecken") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Steinrohr ist am Ende warm, weiter oben eisig. Ein schwergängiger Brausehahn bewegt sich gegen ein Filzkissen. Die Übungsblattschiene liegt im Norden, die helle Leeseite im Süden und das Frostspalier im Westen.")
 (NORTH TO BL-PRACTICE-LEAF-RAIL) (SOUTH TO BL-PALE-LEEWARD) (WEST TO BL-FROST-TRELLIS)>

<ROOM BL-PALE-LEEWARD (IN ROOMS) (DESC "Helle Leeseite") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Nebel verlässt die Mauerkrone und zieht langsam zu den Pflanzen zurück. Eine Glasblende hält ihn vom untersten zarten Stängel fern. Das Gartenbecken liegt im Norden, der Blattfänger im Westen.")
 (NORTH TO BL-GARDEN-SINK) (WEST TO BL-LEAF-CATCHER)>

<ROOM BL-LEAF-CATCHER (IN ROOMS) (DESC "Blattfänger") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwischen zwei niedrigen Topfreihen wird die Luft still. Ein gestricktes Fangnetz trägt oben einen weißen Faden. Die helle Leeseite liegt im Osten, die Tauwarte im Norden. Hinter dem Netz führt eine schmale Treppe hinab.")
 (EAST TO BL-PALE-LEEWARD) (NORTH TO BL-DEW-WATCH) (DOWN TO BL-KNITTER-STEP)>

<ROOM BL-DEW-WATCH (IN ROOMS) (DESC "Tauwarte") (FLAGS RLANDBIT ONBIT)
 (LDESC "Tropfen stehen in einer Reihe auf einem schmalen Holzgrat. Eine silberne Rinne läuft an der ersten Seite zur Senke hinaus. Der Blattfänger liegt im Süden, das Dachbeetsignal im Westen.")
 (SOUTH TO BL-LEAF-CATCHER) (WEST TO BL-ROOF-BED-SIGNAL)>

<ROOM BL-ROOF-BED-SIGNAL (IN ROOMS) (DESC "Dachbeetsignal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine verblasste Rille im Boden folgt der Form eines S. Ein geflochtenes Zeichen zeigt nur auf einer Seite eine helle Fadenwindung. Die Tauwarte liegt im Osten, das Frostspalier im Südosten.")
 (EAST TO BL-DEW-WATCH) (SE TO BL-FROST-TRELLIS)>

; === CANAL REEDS ===

<ROOM BL-DAMP-STORE-FOOT (IN ROOMS) (DESC "Feuchter Lagerfuß") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Stufen riechen nach Flusswasser. An ihrem Ende steht ein Stiefelkratzer. Das Wehr liegt im Westen, das Hülsengestell im Norden und das Biegepedal im Osten. Darüber liegt das Schilflager.")
 (WEST TO BL-TILE-WEIR) (NORTH TO BL-SLEEVE-RACK) (EAST TO BL-BEND-PEDAL) (UP TO STORE)>

<ROOM BL-TILE-WEIR (IN ROOMS) (DESC "Fliesenwehr") (FLAGS RLANDBIT ONBIT)
 (LDESC "Flusssand kreist leise auf dem Grundgestein. Eine abgerundete Tormarkierung bewegt sich, wenn ein starker Wirbel auf den Uferfuß trifft. Der feuchte Lagerfuß liegt im Osten, das Schilfregister im Westen.")
 (EAST TO BL-DAMP-STORE-FOOT) (WEST TO BL-REED-LEDGER)>

<ROOM BL-REED-LEDGER (IN ROOMS) (DESC "Schilfregister") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Buchdeckel hat einen schwachen steifen Wulst, wo er einmal nass wurde. Ein Bretterregister ruht in einem geschnitzten Schlitz oberhalb der Wasserlinie. Das Fliesenwehr liegt im Osten, das stille Sonar im Norden.")
 (EAST TO BL-TILE-WEIR) (NORTH TO BL-QUIET-SONAR)>

<ROOM BL-QUIET-SONAR (IN ROOMS) (DESC "Stilles Sonar") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Sprung eines Steins kehrt als tiefer hohler Ton zurück. Das kleine Senkblei an seiner Schnur ruht an einem flachen Kratzer. Das Schilfregister liegt im Süden, der Schilfspalter im Norden.")
 (SOUTH TO BL-REED-LEDGER) (NORTH TO BL-REED-SPLITTER)>

<ROOM BL-REED-SPLITTER (IN ROOMS) (DESC "Schilfspalter") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Bett langer Späne hält Füße auf dem feuchten Stein trocken. Ein Knochenspalter liegt flach auf einer warmen Jutehülle. Das stille Sonar liegt im Süden, das Hülsengestell im Osten.")
 (SOUTH TO BL-QUIET-SONAR) (EAST TO BL-SLEEVE-RACK)>

<ROOM BL-SLEEVE-RACK (IN ROOMS) (DESC "Hülsengestell") (FLAGS RLANDBIT ONBIT)
 (LDESC "Bündel klicken so leise wie Regen auf einem fernen Dach. Eine braune Bindung liegt zusammengerollt neben einem schlanken geraden Halm. Der Weg gabelt sich nach Westen zum Schilfspalter und nach Osten zum Nassprüfstuhl. Der feuchte Lagerfuß liegt im Süden.")
 (WEST TO BL-REED-SPLITTER) (EAST TO BL-WET-TEST-CHAIR) (SOUTH TO BL-DAMP-STORE-FOOT)>

<ROOM BL-WET-TEST-CHAIR (IN ROOMS) (DESC "Nassprüfstuhl") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein abgenutzter Sitz bleibt nur entlang der inneren Naht trocken. Ein Blechbecken steht dort, wo der nächste Tropfen am meisten Sonne einfängt. Das Hülsengestell liegt im Westen, die vertäute Skizze im Süden.")
 (WEST TO BL-SLEEVE-RACK) (SOUTH TO BL-MOORED-SKETCH)>

<ROOM BL-MOORED-SKETCH (IN ROOMS) (DESC "Vertäute Skizze") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Papier riecht wie ein im Fluss verlorener Handschuh. Eine Schieferkontur wurde überall dort nachgezeichnet, wo das Horn nachgab. Der Nassprüfstuhl liegt im Norden, das Biegepedal im Süden.")
 (NORTH TO BL-WET-TEST-CHAIR) (SOUTH TO BL-BEND-PEDAL)>

<ROOM BL-BEND-PEDAL (IN ROOMS) (DESC "Biegepedal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Bretter glänzen, wo Füße nicht trocknen können. Ein Buchentritt lehnt an einem Halteknochen, den Bindungen glatt gerieben haben. Die vertäute Skizze liegt im Norden, die Halterung am Fernpfosten im Osten und der feuchte Lagerfuß im Westen.")
 (NORTH TO BL-MOORED-SKETCH) (EAST TO BL-FAR-POST-CRADLE) (WEST TO BL-DAMP-STORE-FOOT)>

<ROOM BL-FAR-POST-CRADLE (IN ROOMS) (DESC "Halterung am Fernpfosten") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die dunklen Wicklungen hinterlassen rote Schatten in der Biegung der weißen Schnur. Eine gebogene Halterung kann sich drehen, ohne am Ufer zu ziehen. Das Biegepedal liegt im Westen, die Stange der Schilfhüter im Norden.")
 (WEST TO BL-BEND-PEDAL) (NORTH TO BL-REEDKEEPER-S-POLE)>

<ROOM BL-REEDKEEPER-S-POLE (IN ROOMS) (DESC "Stange der Schilfhüter") (FLAGS RLANDBIT ONBIT)
 (LDESC "Trockene Splitter machen die Halterung an ihrer hohen Seite rau. Ein Fersenriegel hält das Signal der Schilfhüter unter ihrem Deck. Die Halterung am Fernpfosten liegt im Süden.")
 (SOUTH TO BL-FAR-POST-CRADLE)>

; === UPPER REED WALK ===

<ROOM BL-SHELF-HATCH (IN ROOMS) (DESC "Regalluke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Schilfstaub setzt sich auf einer geschlitzten Luke über dem Lager ab. Die Wickelkreuzung liegt im Osten, der Schutztisch im Nordwesten und die umgedrehte Fliese im Süden. Die Leiter führt ins Lager hinab.")
 (EAST TO BL-WRAP-CROSSING) (NW TO BL-SHELTER-TABLE) (SOUTH TO BL-UPTURNED-TILE) (DOWN TO STORE)>

<ROOM BL-WRAP-CROSSING (IN ROOMS) (DESC "Wickelkreuzung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Bündel rutscht wie ein Aal, wann immer der Boden atmet. Eine Wollbindung kreuzt die losen Enden, ohne eines zu knicken. Die Regalluke liegt im Westen, die Losmarken im Norden.")
 (WEST TO BL-SHELF-HATCH) (NORTH TO BL-LOT-MARKS)>

<ROOM BL-LOT-MARKS (IN ROOMS) (DESC "Losmarken") (FLAGS RLANDBIT ONBIT)
 (LDESC "Namen sind in ein ungewöhnlich niedriges Brett geritzt. Ein taubengraues Schild hängt unter dem Wort SCHUTZ, nicht unter den nummerierten Marken. Die Wickelkreuzung liegt im Süden, der Trockenbalken im Osten.")
 (SOUTH TO BL-WRAP-CROSSING) (EAST TO BL-DRYING-BEAM)>

<ROOM BL-DRYING-BEAM (IN ROOMS) (DESC "Trockenbalken") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Reihe Halme trocknet schneller als der Rest, wenn der Wind darunterfährt. Ein flacher Winkelpflock ragt unter dem dünnsten hervor. Die Losmarken liegen im Westen, das Rippenbett darüber.")
 (WEST TO BL-LOT-MARKS) (UP TO BL-RIB-BED)>

<ROOM BL-RIB-BED (IN ROOMS) (DESC "Rippenbett") (FLAGS RLANDBIT ONBIT)
 (LDESC "Würde man hier fegen, begrübe der Staub die winzigen Triebe. Ein gerilltes Rippenbett trägt Markierungen für kleine Finger. Der Filzdeckelkasten liegt im Westen, der Trockenbalken darunter.")
 (DOWN TO BL-DRYING-BEAM) (WEST TO BL-FELT-LID-CASE)>

<ROOM BL-FELT-LID-CASE (IN ROOMS) (DESC "Filzdeckelkasten") (FLAGS RLANDBIT ONBIT)
 (LDESC "Alter Leim hinterlässt einen Streifen unter dem Filz. Ein genähter Blasebalg sitzt in einer höchstens handgelenkbreiten Lücke. Das Rippenbett liegt im Osten, die Regenseide im Westen.")
 (EAST TO BL-RIB-BED) (WEST TO BL-RAIN-SILK)>

<ROOM BL-RAIN-SILK (IN ROOMS) (DESC "Regenseide") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Vorhang lässt genug Wasser für lange Tropfen herein, ohne dass sie jemanden treffen. Ein Saumgewicht ist auf seiner trockenen Seite glatt. Der Filzdeckelkasten liegt im Osten, der Schutztisch darunter.")
 (EAST TO BL-FELT-LID-CASE) (DOWN TO BL-SHELTER-TABLE)>

<ROOM BL-SHELTER-TABLE (IN ROOMS) (DESC "Schutztisch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Drei winzige Schalen halten den Tisch davon ab, zur Wand zu ziehen. Ein gekerbter Schilfkamm steht in der flachsten aufrecht. Der weiße Vorhang liegt im Süden, die Regalluke im Südosten und die Regenseide darüber.")
 (UP TO BL-RAIN-SILK) (SOUTH TO BL-WHITE-CURTAIN) (SE TO BL-SHELF-HATCH)>

<ROOM BL-WHITE-CURTAIN (IN ROOMS) (DESC "Weißer Vorhang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Quadrat aus nicht verschnürtem Stoff ist in der geschützten Luft warm wie eine Wange. Ein loses Weberschiffchen hängt zwischen zwei Schlaufen. Der Schutztisch liegt im Norden, die umgedrehte Fliese im Westen.")
 (NORTH TO BL-SHELTER-TABLE) (WEST TO BL-UPTURNED-TILE)>

<ROOM BL-UPTURNED-TILE (IN ROOMS) (DESC "Umgedrehte Fliese") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine graue Fliese drückt ihre bemalte Seite ins warme Holz. Ein dreizinkiger Rechen liegt in ihrer flachen Rille. Der weiße Vorhang liegt im Osten, die Regalluke im Norden und der Wartebogen darüber.")
 (EAST TO BL-WHITE-CURTAIN) (UP TO BL-WAITING-ARCH) (NORTH TO BL-SHELF-HATCH)>

<ROOM BL-WAITING-ARCH (IN ROOMS) (DESC "Wartebogen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Klang erreicht dich hier sanft, als spräche jemand ganz leise. Ein weiches Gestell hält auf der trockenen Seite drei Bänder offen. Die umgedrehte Fliese liegt darunter.")
 (DOWN TO BL-UPTURNED-TILE)>

; === SPRING HOUSES ===

<ROOM BL-WARMING-HUT (IN ROOMS) (DESC "Wärmhütte") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Fels der Hütte bewahrt noch die Wärme der Sonne. Daneben hängt ein kleines Thermometer. Der Häuserwasserlauf führt nach Osten, zwischen der Tagessiegelgasse im Norden und dem Quellgeheimnis im Süden. Der Quellweg liegt darunter.")
 (SOUTH TO BL-SPRING-SECRET) (NORTH TO BL-DAY-SEAL-LANE) (EAST TO BL-COTTAGE-THREAD) (DOWN TO SPRING)>

<ROOM BL-SPRING-SECRET (IN ROOMS) (DESC "Quellgeheimnis") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein zweiter Wasserfaden verschwindet unter einem trockenen Absatz. Ein geriffeltes Rohr trägt eine unleserliche Reihe winziger Punkte. Die Wärmhütte liegt im Norden, die Tropfkammer im Osten.")
 (NORTH TO BL-WARMING-HUT) (EAST TO BL-DROP-CELL)>

<ROOM BL-DROP-CELL (IN ROOMS) (DESC "Tropfkammer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Steinplatte schwitzt in die klare Luft. Eine Tropfwanne liegt auf einer Seite um genau einen Tonklumpen tiefer. Das Quellgeheimnis liegt im Westen, der Trittstein darüber.")
 (WEST TO BL-SPRING-SECRET) (UP TO BL-STEPPING-STONE)>

<ROOM BL-STEPPING-STONE (IN ROOMS) (DESC "Trittstein") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Mitte des Steins ist wärmer als beide Ränder. Eine Birkenschiene keilt das nahe Ende vom schwammigen Boden weg. Die Rundhausanzeige liegt im Westen, die Tropfkammer darunter.")
 (DOWN TO BL-DROP-CELL) (WEST TO BL-ROUNDHOUSE-GAUGE)>

<ROOM BL-ROUNDHOUSE-GAUGE (IN ROOMS) (DESC "Rundhausanzeige") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Innenwand leuchtet ein wenig, wo mittags die Sonne auf sie traf. Eine Zweiwegschraube gehört zum Abzweig über die Senke. Der Trittstein liegt im Osten, der Eisschraubenhof im Norden.")
 (EAST TO BL-STEPPING-STONE) (NORTH TO BL-ICE-SCREW-YARD)>

<ROOM BL-ICE-SCREW-YARD (IN ROOMS) (DESC "Eisschraubenhof") (FLAGS RLANDBIT ONBIT)
 (LDESC "Klare Körner alten Eises sehen aus wie Zucker. Ein Korkring sitzt locker um einen festsitzenden Pflock. Die Rundhausanzeige liegt im Süden, die Schleusenstufen im Osten.")
 (SOUTH TO BL-ROUNDHOUSE-GAUGE) (EAST TO BL-SLUICE-STEPS)>

<ROOM BL-SLUICE-STEPS (IN ROOMS) (DESC "Schleusenstufen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Geräusch fließenden Wassers wird lauter, je tiefer die Stufen führen. Ein Winkelstopfen trägt auf seiner nassen Seite eine Kreuzrille. Der Eisschraubenhof liegt im Westen, der Häuserwasserlauf darunter.")
 (WEST TO BL-ICE-SCREW-YARD) (DOWN TO BL-COTTAGE-THREAD)>

<ROOM BL-COTTAGE-THREAD (IN ROOMS) (DESC "Häuserwasserlauf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wasser fließt an einem Ziegel mit trockener Rückseite und einem gerillten Hebel vorbei. Der Nassfußbecher liegt im Norden, die Hütte im Westen. Neben dem Wasser steigen die Schleusenstufen auf.")
 (UP TO BL-SLUICE-STEPS) (NORTH TO BL-WET-FOOT-CUP) (WEST TO BL-WARMING-HUT)>

<ROOM BL-WET-FOOT-CUP (IN ROOMS) (DESC "Nassfußbecher") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wasser hinterlässt kleine Wellen im Holz, denen eine Hand folgen kann. Ein brauner Schöpfbecher steht auf der trockenen Hälfte. Der Häuserwasserlauf liegt im Süden, die Tagessiegelgasse im Westen.")
 (SOUTH TO BL-COTTAGE-THREAD) (WEST TO BL-DAY-SEAL-LANE)>

<ROOM BL-DAY-SEAL-LANE (IN ROOMS) (DESC "Tagessiegelgasse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Drei rote Fliesen markieren das alte Häusertor. Ein kleiner Siegelstempel liegt in der Nähe. Der Nassfußbecher liegt im Osten, das Ventil der Häuser im Westen und die Wärmhütte im Süden.")
 (EAST TO BL-WET-FOOT-CUP) (WEST TO BL-FAR-COTTAGE-VALVE) (SOUTH TO BL-WARMING-HUT)>

<ROOM BL-FAR-COTTAGE-VALVE (IN ROOMS) (DESC "Ventil der fernen Häuser") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Reihe kleiner Wellen erreicht den Rand des trockenen Landes. Ein letztes Ausgleichsventil hält die Abzweige auf beiden Seiten der Senke gleichmäßig. Die Tagessiegelgasse führt nach Osten.")
 (EAST TO BL-DAY-SEAL-LANE)>

; === RIDGE OF LISTENING ===

<ROOM BL-SHARDS-OF-LIGHT (IN ROOMS) (DESC "Lichtscherben") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kies klickt durch die Ritzen um eine Seilklemme. Der Echokasten liegt im Westen, die stille Kehre im Osten, das Lauschgeländer im Norden. Der Ladenabsatz liegt darunter.")
 (WEST TO BL-DOUBLE-ECHO-CASE) (EAST TO BL-QUIET-TURN) (NORTH TO BL-RIDGE-LISTENING-RAIL) (DOWN TO LANDING)>

<ROOM BL-DOUBLE-ECHO-CASE (IN ROOMS) (DESC "Doppelecho-Kasten") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Luft ist klar genug, um die Maserung im Holz zu hören. Eine Kupferklangplatte steht am Ende des windärmsten Wegs. Die Lichtscherben liegen im Osten, der Hängegriff darüber.")
 (EAST TO BL-SHARDS-OF-LIGHT) (UP TO BL-HANGING-GRIP)>

<ROOM BL-HANGING-GRIP (IN ROOMS) (DESC "Hängegriff") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Leiter riecht nach Flachs, nachdem die feuchte Luft hineingelangt ist. Eine lose Handschlaufe liegt flach unter der rutschigsten Stufe. Der Wettersitz liegt im Osten, der Doppelecho-Kasten darunter.")
 (DOWN TO BL-DOUBLE-ECHO-CASE) (EAST TO BL-WEATHER-SEAT)>

<ROOM BL-WEATHER-SEAT (IN ROOMS) (DESC "Wettersitz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Klappsitz schwingt bis zur kalten Seite des Geländers. Ein Scharnierstift ist niedrig genug, um ihn von der Stufe aus zu berühren. Der Weg gabelt sich nach Westen zum Hängegriff und nach Norden zum Zweitklangrahmen.")
 (WEST TO BL-HANGING-GRIP) (NORTH TO BL-SECOND-SOUND-FRAME)>

<ROOM BL-SECOND-SOUND-FRAME (IN ROOMS) (DESC "Zweitklangrahmen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein helles Fenster öffnet sich jeweils nur einen Atemzug lang durch den Nebel. Ein Horndrehpunkt zeigt hinab zu deiner Glocke. Der Wettersitz liegt im Süden, die Zählmauer darüber.")
 (SOUTH TO BL-WEATHER-SEAT) (UP TO BL-COUNTING-WALL)>

<ROOM BL-COUNTING-WALL (IN ROOMS) (DESC "Zählmauer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Steinstaub versüßt die Luft wie ein angespitztes Stück Kreide. Ein geritztes Brett hat links eine tiefe Rinne. Die Hängehülse liegt im Osten, der Zweitklangrahmen darunter.")
 (DOWN TO BL-SECOND-SOUND-FRAME) (EAST TO BL-HANGING-SLEEVE)>

<ROOM BL-HANGING-SLEEVE (IN ROOMS) (DESC "Hängehülse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Gratluft kommt mit leisem Schnarchen durch eine Hülse. Eine schwarze Dichtung umschließt ihre Öffnung wie ein abgenutzter Kragen. Die Zählmauer liegt im Westen, der Wächtersitz im Süden.")
 (WEST TO BL-COUNTING-WALL) (SOUTH TO BL-WATCHER-SEAT)>

<ROOM BL-WATCHER-SEAT (IN ROOMS) (DESC "Wächtersitz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei glatte Stufen führen zu einem Sitz außerhalb der weißen Luft. Eine Weidenblende schützt die ferne Seite, ohne sie zu schließen. Die Hängehülse liegt im Norden, die Schutzmantelstange darunter.")
 (NORTH TO BL-HANGING-SLEEVE) (DOWN TO BL-SHELTER-COAT-RAIL)>

<ROOM BL-SHELTER-COAT-RAIL (IN ROOMS) (DESC "Schutzmantelstange") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Stein hält den Regen von der Innenkante der Stange fern. Ein Filzflicken ist noch dort befestigt, wo kein Mantel hängt. Die stille Kehre liegt im Westen, der Wächtersitz darüber.")
 (UP TO BL-WATCHER-SEAT) (WEST TO BL-QUIET-TURN)>

<ROOM BL-QUIET-TURN (IN ROOMS) (DESC "Stille Kehre") (FLAGS RLANDBIT ONBIT)
 (LDESC "Nasse Fußspuren wenden sich gemeinsam von der steilsten Kante ab. Eine rote Haube liegt zusammengefallen auf trockenem Holz. Die Schutzmantelstange liegt im Osten, das Grat-Lauschgeländer im Süden und die Lichtscherben im Westen.")
 (EAST TO BL-SHELTER-COAT-RAIL) (SOUTH TO BL-RIDGE-LISTENING-RAIL) (WEST TO BL-SHARDS-OF-LIGHT)>

<ROOM BL-RIDGE-LISTENING-RAIL (IN ROOMS) (DESC "Grat-Lauschgeländer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein gerillter Lauschhalm ruht auf dem geschützten Geländer. Der Filzweg folgt der niedrigen Mauer nach Osten. Die stille Kehre liegt im Norden, die Lichtscherben im Süden.")
 (NORTH TO BL-QUIET-TURN) (SOUTH TO BL-SHARDS-OF-LIGHT) (EAST TO BL-FELT-WALK)>


; === FIXTURES: VILLAGES OF THE HOLLOW ===

; === LAMPS OF THE NEAR VILLAGE FIXTURES ===

<OBJECT BL-ROPE-HANDLE (IN BL-LOWER-GATE) (DESC "Seilgriff")
 (SYNONYM SEILGRIFF GRIFF) (ADJECTIVE SEIL)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-ROPE-HANDLE-F)>

<OBJECT BL-IRON-PEEL (IN BL-ASH-BAKEHOUSE) (DESC "Brotschieber")
 (SYNONYM BROTSCHIEBER SCHIEBER) (ADJECTIVE EISERN)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION BL-IRON-PEEL-F)>

<OBJECT BL-WHITE-BOUNDARY-TABLET (IN BL-NOTCHES-IN-THE-STAIR) (DESC "Grenztafel")
 (SYNONYM GRENZTAFEL TAFEL) (ADJECTIVE WEISS)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION BL-WHITE-BOUNDARY-TABLET-F)>

<OBJECT BL-LOW-LAMP-CUP (IN BL-FIRST-LAMP-STEP) (DESC "Lampenschale")
 (SYNONYM LAMPENSCHALE SCHALE) (ADJECTIVE NIEDRIG)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-LOW-LAMP-CUP-F)>

<OBJECT BL-TIN-LANTERN-HOOD (IN BL-SHADED-JEWELER) (DESC "Laternenhaube")
 (SYNONYM LATERNENHAUBE HAUBE) (ADJECTIVE BLECHERN)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-TIN-LANTERN-HOOD-F)>

<OBJECT BL-WAX-SPAN-LINE (IN BL-CHALK-CRAWL) (DESC "Spannleine")
 (SYNONYM SPANNLEINE LEINE) (ADJECTIVE GEWACHST)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-WAX-SPAN-LINE-F)>

<OBJECT BL-SQUARE-MASK (IN BL-BRIDGE-ALCOVE) (DESC "Blende")
 (SYNONYM BLENDE) (ADJECTIVE QUADRATISCH)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION BL-SQUARE-MASK-F)>

<OBJECT BL-BRASS-COLLAR (IN BL-ELBOW-WALL) (DESC "Messingring")
 (SYNONYM MESSINGRING RING) (ADJECTIVE MESSING)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-BRASS-COLLAR-F)>

<OBJECT BL-FELT-FOOTPAD (IN BL-REST-SEAT) (DESC "Filzauflage")
 (SYNONYM FILZAUFLAGE AUFLAGE) (ADJECTIVE FILZ)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-FELT-FOOTPAD-F)>

<OBJECT BL-DARK-RATTLE (IN BL-WATCHMAN-S-NOOK) (DESC "Rassel")
 (SYNONYM RASSEL) (ADJECTIVE DUNKEL)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION BL-DARK-RATTLE-F)>

<OBJECT BL-THREE-WINDOW-COVER (IN BL-HAND-LAMP-BRIDGE) (DESC "Fensterabdeckung")
 (SYNONYM FENSTERABDECKUNG ABDECKUNG) (ADJECTIVE DREI)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-THREE-WINDOW-COVER-F)>

; === ROOF GARDENS FIXTURES ===

<OBJECT BL-PLIANT-RIB (IN BL-FROST-TRELLIS) (DESC "biegsame Rippe")
 (SYNONYM RIPPE) (ADJECTIVE BIEGSAM BIEGSAME)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-PLIANT-RIB-F)>

<OBJECT BL-GREEN-TILE (IN BL-GREEN-TILE-SHELF) (DESC "grüne Fliese")
 (SYNONYM FLIESE) (ADJECTIVE GRÜN GRÜNE)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION BL-GREEN-TILE-F)>

<OBJECT BL-NARROW-TURNTABLE (IN BL-SHADOW-STOOL) (DESC "schmaler Drehteller")
 (SYNONYM DREHTELLER TELLER) (ADJECTIVE SCHMAL SCHMALER)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-NARROW-TURNTABLE-F)>

<OBJECT BL-FRAYED-TASSEL (IN BL-PASSAGE-OF-TANGLES) (DESC "ausgefranste Quaste")
 (SYNONYM QUASTE) (ADJECTIVE AUSGEFRANST AUSGEFRANSTE)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-FRAYED-TASSEL-F)>

<OBJECT BL-UNGLAZED-TROUGH (IN BL-WALLED-POTS) (DESC "unglasierter Trog")
 (SYNONYM TROG) (ADJECTIVE UNGLASIERT UNGLASIERTER)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-UNGLAZED-TROUGH-F)>

<OBJECT BL-PRACTICE-RAIL (IN BL-PRACTICE-LEAF-RAIL) (DESC "Übungsschiene")
 (SYNONYM ÜBUNGSSCHIENE SCHIENE KLAMMER KLAMMERN) (ADJECTIVE DÜNN LOS)
 (FLAGS NDESCBIT) (ACTION BL-PRACTICE-RAIL-F)>

<OBJECT BL-FOLDED-TEST-LEAF (IN BL-PRACTICE-LEAF-RAIL) (DESC "gefaltetes Probeblatt")
 (SYNONYM PROBEBLATT BLATT) (ADJECTIVE GEFALTET GEFALTETES)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-FOLDED-TEST-LEAF-F)>

<OBJECT BL-STIFF-ROSE-TAP (IN BL-GARDEN-SINK) (DESC "schwergängiger Brausehahn")
 (SYNONYM BRAUSEHAHN HAHN) (ADJECTIVE SCHWERGÄNGIG SCHWERGÄNGIGER)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-STIFF-ROSE-TAP-F)>

<OBJECT BL-GLASS-BAFFLE (IN BL-PALE-LEEWARD) (DESC "Glasblende")
 (SYNONYM GLASBLENDE BLENDE) (ADJECTIVE GLAS)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-GLASS-BAFFLE-F)>

<OBJECT BL-KNIT-LANDING-NET (IN BL-LEAF-CATCHER) (DESC "gestricktes Fangnetz")
 (SYNONYM FANGNETZ NETZ FADEN) (ADJECTIVE GESTRICKT WEISS GESTRICKTES)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 20) (INTERACTIONS "raise") (ACTION BL-KNIT-LANDING-NET-F)>

<OBJECT BL-SILVER-GUTTER (IN BL-DEW-WATCH) (DESC "silberne Rinne")
 (SYNONYM RINNE) (ADJECTIVE SILBERN SILBERNE)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION BL-SILVER-GUTTER-F)>

<OBJECT BL-WOVEN-MARKER (IN BL-ROOF-BED-SIGNAL) (DESC "geflochtenes Zeichen")
 (SYNONYM ZEICHEN) (ADJECTIVE GEFLOCHTEN GEFLOCHTENES)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-WOVEN-MARKER-F)>

; === CANAL REEDS FIXTURES ===

<OBJECT BL-BOOT-SCRAPER (IN BL-DAMP-STORE-FOOT) (DESC "Stiefelkratzer")
 (SYNONYM STIEFELKRATZER KRATZER) (ADJECTIVE STIEFEL)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-BOOT-SCRAPER-F)>

<OBJECT BL-ROUNDED-GATE-MARKER (IN BL-TILE-WEIR) (DESC "abgerundete Tormarkierung")
 (SYNONYM TORMARKIERUNG MARKIERUNG) (ADJECTIVE ABGERUNDET ABGERUNDETE)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-ROUNDED-GATE-MARKER-F)>

<OBJECT BL-PLANK-LEDGER (IN BL-REED-LEDGER) (DESC "Bretterregister")
 (SYNONYM BRETTERREGISTER REGISTER) (ADJECTIVE BRETTERN)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION BL-PLANK-LEDGER-F)>

<OBJECT BL-SMALL-PLUMB-BOB (IN BL-QUIET-SONAR) (DESC "kleines Senkblei")
 (SYNONYM SENKBLEI BLEI) (ADJECTIVE KLEIN KLEINES)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION BL-SMALL-PLUMB-BOB-F)>

<OBJECT BL-BONE-SEPARATOR (IN BL-REED-SPLITTER) (DESC "Knochenspalter")
 (SYNONYM KNOCHENSPALTER SPALTER) (ADJECTIVE KNOCHEN)
 (FLAGS NDESCBIT) (INTERACTIONS "raise") (ACTION BL-BONE-SEPARATOR-F)>

<OBJECT BL-BROWN-BINDING (IN BL-SLEEVE-RACK) (DESC "braune Bindung")
 (SYNONYM BINDUNG HÜLSE) (ADJECTIVE BRAUN BRAUNE)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-BROWN-BINDING-F)>

<OBJECT BL-TIN-BASIN (IN BL-WET-TEST-CHAIR) (DESC "Blechbecken")
 (SYNONYM BLECHBECKEN BECKEN) (ADJECTIVE BLECHERN)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-TIN-BASIN-F)>

<OBJECT BL-SLATE-OUTLINE (IN BL-MOORED-SKETCH) (DESC "Schieferkontur")
 (SYNONYM SCHIEFERKONTUR KONTUR) (ADJECTIVE SCHIEFER)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-SLATE-OUTLINE-F)>

<OBJECT BL-BEECH-TREADLE (IN BL-BEND-PEDAL) (DESC "Buchentritt")
 (SYNONYM BUCHENTRITT TRITT PEDAL) (ADJECTIVE BUCHEN)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-BEECH-TREADLE-F)>

<OBJECT BL-CURVED-HOLDER (IN BL-FAR-POST-CRADLE) (DESC "gebogene Halterung")
 (SYNONYM HALTERUNG) (ADJECTIVE GEBOGEN GEBOGENE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-CURVED-HOLDER-F)>

<OBJECT BL-HEEL-LATCH (IN BL-REEDKEEPER-S-POLE) (DESC "Fersenriegel")
 (SYNONYM FERSENRIEGEL RIEGEL) (ADJECTIVE FERSEN)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION BL-HEEL-LATCH-F)>

; === UPPER REED WALK FIXTURES ===

<OBJECT BL-SLOTTED-HATCH (IN BL-SHELF-HATCH) (DESC "geschlitzte Luke")
 (SYNONYM LUKE) (ADJECTIVE GESCHLITZT GESCHLITZTE)
 (FLAGS NDESCBIT DOORBIT) (INTERACTIONS "open") (ACTION BL-SLOTTED-HATCH-F)>

<OBJECT BL-WOOL-BINDING (IN BL-WRAP-CROSSING) (DESC "Wollbindung")
 (SYNONYM WOLLBINDUNG BINDUNG) (ADJECTIVE WOLLE)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-WOOL-BINDING-F)>

<OBJECT BL-DOVE-GREY-TAG (IN BL-LOT-MARKS) (DESC "taubengraues Schild")
 (SYNONYM SCHILD) (ADJECTIVE TAUBENGRAU TAUBENGRAUES)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION BL-DOVE-GREY-TAG-F)>

<OBJECT BL-FLAT-ELBOW-PEG (IN BL-DRYING-BEAM) (DESC "flacher Winkelpflock")
 (SYNONYM WINKELPFLOCK PFLOCK) (ADJECTIVE FLACH FLACHER)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-FLAT-ELBOW-PEG-F)>

<OBJECT BL-GROOVED-RIB-BED (IN BL-RIB-BED) (DESC "gerilltes Rippenbett")
 (SYNONYM RIPPENBETT BETT) (ADJECTIVE GERILLT GERILLTES)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-GROOVED-RIB-BED-F)>

<OBJECT BL-SEWN-BELLOWS (IN BL-FELT-LID-CASE) (DESC "genähter Blasebalg")
 (SYNONYM BLASEBALG) (ADJECTIVE GENÄHT GENÄHTER)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-SEWN-BELLOWS-F)>

<OBJECT BL-HEM-WEIGHT (IN BL-RAIN-SILK) (DESC "Saumgewicht")
 (SYNONYM SAUMGEWICHT GEWICHT) (ADJECTIVE SAUM)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION BL-HEM-WEIGHT-F)>

<OBJECT BL-NOTCHED-REED-COMB (IN BL-SHELTER-TABLE) (DESC "gekerbter Schilfkamm")
 (SYNONYM SCHILFKAMM KAMM) (ADJECTIVE GEKERBT GEKERBTER)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-NOTCHED-REED-COMB-F)>

<OBJECT BL-LOOSE-SHUTTLE (IN BL-WHITE-CURTAIN) (DESC "loses Weberschiffchen")
 (SYNONYM WEBERSCHIFFCHEN SCHIFFCHEN) (ADJECTIVE LOS LOSES)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-LOOSE-SHUTTLE-F)>

<OBJECT BL-THREE-TOOTHED-RAKE (IN BL-UPTURNED-TILE) (DESC "dreizinkiger Rechen")
 (SYNONYM RECHEN) (ADJECTIVE DREIZINKIG DREIZINKIGER)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-THREE-TOOTHED-RAKE-F)>

<OBJECT BL-SOFT-ARMATURE (IN BL-WAITING-ARCH) (DESC "weiches Gestell")
 (SYNONYM GESTELL) (ADJECTIVE WEICH WEICHES)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-SOFT-ARMATURE-F)>

; === SPRING HOUSES FIXTURES ===

<OBJECT BL-SMALL-THERMOMETER (IN BL-WARMING-HUT) (DESC "kleines Thermometer")
 (SYNONYM THERMOMETER) (ADJECTIVE KLEIN KLEINES)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION BL-SMALL-THERMOMETER-F)>

<OBJECT BL-FLUTED-PIPE (IN BL-SPRING-SECRET) (DESC "geriffeltes Rohr")
 (SYNONYM ROHR) (ADJECTIVE GERIFFELT GERIFFELTES)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION BL-FLUTED-PIPE-F)>

<OBJECT BL-DRIP-PAN (IN BL-DROP-CELL) (DESC "Tropfwanne")
 (SYNONYM TROPFWANNE WANNE) (ADJECTIVE TROPF)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-DRIP-PAN-F)>

<OBJECT BL-BIRCH-SPLINT (IN BL-STEPPING-STONE) (DESC "Birkenschiene")
 (SYNONYM BIRKENSCHIENE SCHIENE) (ADJECTIVE BIRKEN)
 (FLAGS NDESCBIT) (INTERACTIONS "raise") (ACTION BL-BIRCH-SPLINT-F)>

<OBJECT BL-TWO-WAY-SCREW (IN BL-ROUNDHOUSE-GAUGE) (DESC "Zweiwegschraube")
 (SYNONYM ZWEIWEGSCHRAUBE SCHRAUBE) (ADJECTIVE ZWEIWEG)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-TWO-WAY-SCREW-F)>

<OBJECT BL-CORK-COLLAR (IN BL-ICE-SCREW-YARD) (DESC "Korkring")
 (SYNONYM KORKRING RING) (ADJECTIVE KORK)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-CORK-COLLAR-F)>

<OBJECT BL-ELBOW-STOPPER (IN BL-SLUICE-STEPS) (DESC "Winkelstopfen")
 (SYNONYM WINKELSTOPFEN STOPFEN) (ADJECTIVE WINKEL)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-ELBOW-STOPPER-F)>

<OBJECT BL-GROOVED-LEVER (IN BL-COTTAGE-THREAD) (DESC "gerillter Hebel")
 (SYNONYM HEBEL) (ADJECTIVE GERILLT GERILLTER)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-GROOVED-LEVER-F)>

<OBJECT BL-BROWN-DIPPING-CUP (IN BL-WET-FOOT-CUP) (DESC "brauner Schöpfbecher")
 (SYNONYM SCHÖPFBECHER BECHER) (ADJECTIVE BRAUN BRAUNER)
 (FLAGS NDESCBIT) (INTERACTIONS "smell") (ACTION BL-BROWN-DIPPING-CUP-F)>

<OBJECT BL-SMALL-SEALING-STAMP (IN BL-DAY-SEAL-LANE) (DESC "kleiner Siegelstempel")
 (SYNONYM SIEGELSTEMPEL STEMPEL) (ADJECTIVE KLEIN KLEINER)
 (FLAGS NDESCBIT) (INTERACTIONS "press") (ACTION BL-SMALL-SEALING-STAMP-F)>

<OBJECT BL-FINAL-BALANCE-VALVE (IN BL-FAR-COTTAGE-VALVE) (DESC "letztes Ausgleichsventil")
 (SYNONYM AUSGLEICHSVENTIL VENTIL) (ADJECTIVE LETZT LETZTES)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-FINAL-BALANCE-VALVE-F)>

; === RIDGE OF LISTENING FIXTURES ===

<OBJECT BL-ROPE-CLEAT (IN BL-SHARDS-OF-LIGHT) (DESC "Seilklemme")
 (SYNONYM SEILKLEMME KLEMME) (ADJECTIVE SEIL)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-ROPE-CLEAT-F)>

<OBJECT BL-COPPER-SOUNDING-PLATE (IN BL-DOUBLE-ECHO-CASE) (DESC "Kupferklangplatte")
 (SYNONYM KUPFERKLANGPLATTE KLANGPLATTE) (ADJECTIVE KUPFER)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION BL-COPPER-SOUNDING-PLATE-F)>

<OBJECT BL-LOOSE-HAND-LOOP (IN BL-HANGING-GRIP) (DESC "lose Handschlaufe")
 (SYNONYM HANDSCHLAUFE SCHLAUFE) (ADJECTIVE LOS LOSE)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION BL-LOOSE-HAND-LOOP-F)>

<OBJECT BL-HINGE-PIN (IN BL-WEATHER-SEAT) (DESC "Scharnierstift")
 (SYNONYM SCHARNIERSTIFT STIFT) (ADJECTIVE SCHARNIER)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION BL-HINGE-PIN-F)>

<OBJECT BL-HORN-PIVOT (IN BL-SECOND-SOUND-FRAME) (DESC "Horndrehpunkt")
 (SYNONYM HORNDREHPUNKT HORN) (ADJECTIVE HORN)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-HORN-PIVOT-F)>

<OBJECT BL-SCORED-BOARD (IN BL-COUNTING-WALL) (DESC "geritztes Brett")
 (SYNONYM BRETT) (ADJECTIVE GERITZT GERITZTES)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION BL-SCORED-BOARD-F)>

<OBJECT BL-BLACK-GASKET (IN BL-HANGING-SLEEVE) (DESC "schwarze Dichtung")
 (SYNONYM DICHTUNG) (ADJECTIVE SCHWARZ SCHWARZE)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION BL-BLACK-GASKET-F)>

<OBJECT BL-WILLOW-BAFFLE (IN BL-WATCHER-SEAT) (DESC "Weidenblende")
 (SYNONYM WEIDENBLENDE BLENDE) (ADJECTIVE WEIDEN)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION BL-WILLOW-BAFFLE-F)>

<OBJECT BL-FELT-COAT-PATCH (IN BL-SHELTER-COAT-RAIL) (DESC "Filzflicken")
 (SYNONYM FILZFLICKEN FLICKEN) (ADJECTIVE FILZ)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION BL-FELT-COAT-PATCH-F)>

<OBJECT BL-RED-HOOD (IN BL-QUIET-TURN) (DESC "rote Haube")
 (SYNONYM HAUBE) (ADJECTIVE ROT ROTE)
 (FLAGS NDESCBIT) (INTERACTIONS "raise") (ACTION BL-RED-HOOD-F)>

<OBJECT BL-GROOVED-LISTENING-REED (IN BL-RIDGE-LISTENING-RAIL) (DESC "gerillter Lauschhalm")
 (SYNONYM LAUSCHHALM HALM) (ADJECTIVE GERILLT GERILLTER)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION BL-GROOVED-LISTENING-REED-F)>

;"The roof's small, walkable test range."

<ROOM BL-WIND-SLOT (IN ROOMS) (DESC "Windschlitz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wind strömt durch einen Schlitz, der für Vögel zu schmal ist. Ein gebogener Holzriegel hält das Startbrett. Die Schiene führt nach Westen, die Strickertreppe über das Dach nach Süden.")
 (WEST TO BL-PRACTICE-LEAF-RAIL) (SOUTH TO BL-KNITTER-STEP)>

<ROOM BL-KNITTER-STEP (IN ROOMS) (DESC "Strickerstufe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei Schnüre laufen durch einen geteilten Ring. Die weiße steigt zum Fangnetz, die graubraune fällt zum Fangbrett. Der Windschlitz liegt im Norden.")
 (UP TO BL-LEAF-CATCHER) (DOWN TO BL-SNAG-SHELF) (NORTH TO BL-WIND-SLOT)>

<ROOM BL-SNAG-SHELF (IN ROOMS) (DESC "Fangbrett") (FLAGS RLANDBIT ONBIT)
 (LDESC "Du bist unter dem Rand der Töpfe. Von hier sieht das Dach weniger wie ein Garten aus als wie ein Regal schlammiger Böden. Strickschnur liegt locker neben der unteren Stufe, wo verwehte Blätter hängen bleiben. Die Strickerstufe liegt oben.")
 (UP TO BL-KNITTER-STEP)>

<OBJECT BL-LAUNCH-BOARD (IN BL-WIND-SLOT) (DESC "Startbrett")
 (SYNONYM STARTBRETT BRETT) (ADJECTIVE HOLZ)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 20) (ACTION BL-LAUNCH-BOARD-F)>

<OBJECT BL-THUMB-CATCH (IN BL-WIND-SLOT) (DESC "Holzriegel")
 (SYNONYM HOLZRIEGEL RIEGEL) (ADJECTIVE HOLZ GEBOGEN)
 (FLAGS NDESCBIT) (ACTION BL-THUMB-CATCH-F)>

<OBJECT BL-RUSSET-LEAF (IN BL-LAUNCH-BOARD) (DESC "rotbraunes Übungsblatt")
 (SYNONYM ÜBUNGSBLATT BLATT) (ADJECTIVE ROTBRAUN PAPIER ROTBRAUNES)
 (FLAGS TAKEBIT) (INTERACTIONS "PUT-ON:BL-LAUNCH-BOARD") (ACTION BL-RUSSET-LEAF-F)>

<OBJECT BL-SPLIT-RING (IN BL-KNITTER-STEP) (DESC "geteilter Ring")
 (SYNONYM RING) (ADJECTIVE GETEILT GETEILTER)
 (FLAGS NDESCBIT) (ACTION BL-SPLIT-RING-F)>

<OBJECT BL-WHITE-LINE (IN BL-KNITTER-STEP) (DESC "weiße Schnur")
 (SYNONYM SCHNUR LEINE) (ADJECTIVE WEISS WEISSE WEIßE OBER)
 (FLAGS NDESCBIT) (ACTION BL-KNITTER-LINE-F)>

<OBJECT BL-DUN-LINE (IN BL-KNITTER-STEP) (DESC "graubraune Schnur")
 (SYNONYM SCHNUR LEINE) (ADJECTIVE GRAUBRAUN GRAUBRAUNE UNTER)
 (FLAGS NDESCBIT) (ACTION BL-KNITTER-LINE-F)>

<OBJECT BL-SNAG-CORD (IN BL-SNAG-SHELF) (DESC "graubraune Fangschnur")
 (SYNONYM FANGSCHNUR SCHNUR) (ADJECTIVE GRAUBRAUN GRAUBRAUNE)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 20) (ACTION BL-SNAG-CORD-F)>

;"The tapping walk. No new barriers between these paths."

<ROOM BL-FELT-WALK (IN ROOMS) (DESC "Filzweg") (FLAGS RLANDBIT ONBIT)
 (WEST TO BL-RIDGE-LISTENING-RAIL) (EAST TO BL-KNOCKING-ARCH) (NORTH TO BL-DRY-CUBBY)
 (LDESC "Die gepolsterte Schutzwand reicht dir bis zur Schulter; ein Fersenstein liegt auf dem Weg. Das Lauschgeländer liegt im Westen, der Klopfbogen im Osten und eine Trockennische öffnet sich im Norden.")>

<OBJECT BL-HEEL-STONE (IN BL-FELT-WALK) (DESC "Fersenstein")
 (SYNONYM FERSENSTEIN STEIN) (ADJECTIVE FLACH)
 (FLAGS NDESCBIT) (ACTION BL-HEEL-STONE-F)>

<ROOM BL-DRY-CUBBY (IN ROOMS) (DESC "Trockennische") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BL-FELT-WALK) (EAST TO BL-WAITERS-LEDGE)
 (LDESC "Eine genähte Filzzunge liegt auf einem Trockenpflock, weit genug unter der niedrigen Decke, um vor Regen geschützt zu sein. Der Weg zum Filzweg führt nach Süden; eine flache Stufe führt nach Osten zum Warteabsatz.")>

<OBJECT BL-FELT-TONGUE (IN BL-DRY-CUBBY) (DESC "Filzzunge")
 (SYNONYM FILZZUNGE ZUNGE) (ADJECTIVE FILZ GENÄHT TROCKEN)
 (FLAGS NDESCBIT TAKEBIT) (SIZE 2)
 (INTERACTIONS "PUT:BL-TAP-BLOCK") (ACTION BL-FELT-TONGUE-F)>

<ROOM BL-KNOCKING-ARCH (IN ROOMS) (DESC "Klopfbogen") (FLAGS RLANDBIT ONBIT)
 (WEST TO BL-FELT-WALK) (EAST TO BL-REED-MOUTH) (NORTH TO BL-WAITERS-LEDGE)
 (LDESC "Ein Klopfblock sitzt in der Rundung dieses kindergroßen Bogens. Die Schilfmündung liegt im Osten, der Warteabsatz im Norden, und die Filzwand führt nach Westen weiter.")>

<OBJECT BL-TAP-BLOCK (IN BL-KNOCKING-ARCH) (DESC "Klopfblock")
 (SYNONYM KLOPFBLOCK BLOCK FASSUNG) (ADJECTIVE KLOPF)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 6) (ACTION BL-TAP-BLOCK-F)>

<ROOM BL-REED-MOUTH (IN ROOMS) (DESC "Schilfmündung") (FLAGS RLANDBIT ONBIT)
 (WEST TO BL-KNOCKING-ARCH) (NORTH TO BL-SLEEPERS-WINDOW)
 (LDESC "Ein Bündel befestigter Halme zeigt hinaus und hinab, höchstens eine Handbreit über den Stein hinaus. Der alte Bogen liegt im Westen. Im Norden, hinter einer Ecke des Schutzbaus, zeigt ein Fenster mit Laden zum nahen Dorf.")>

<OBJECT BL-FIXED-REEDS (IN BL-REED-MOUTH) (DESC "befestigte Halme")
 (SYNONYM HALME SCHILF) (ADJECTIVE BEFESTIGT BEFESTIGTE)
 (FLAGS NDESCBIT PLURALBIT) (ACTION BL-FIXED-REEDS-F)>

<ROOM BL-SLEEPERS-WINDOW (IN ROOMS) (DESC "Fenster der Schlafenden") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BL-REED-MOUTH) (WEST TO BL-WAITERS-LEDGE)
 (LDESC "Die untere Hälfte dieses kleinen Fensters ist innen von jemandes Atem beschlagen. Ein gefaltetes Tuch hält die obere Scheibe vom Klappern ab. Die Schilfmündung liegt im Süden, der Warteabsatz im Westen.")>

<OBJECT BL-SLEEPERS-PANE (IN BL-SLEEPERS-WINDOW) (DESC "beschlagene Scheibe")
 (SYNONYM SCHEIBE FENSTER GLAS) (ADJECTIVE BESCHLAGEN UNTER BESCHLAGENE)
 (FLAGS NDESCBIT) (ACTION BL-SLEEPERS-PANE-F)>

<ROOM BL-WAITERS-LEDGE (IN ROOMS) (DESC "Warteabsatz") (FLAGS RLANDBIT ONBIT)
 (WEST TO BL-DRY-CUBBY) (SOUTH TO BL-KNOCKING-ARCH) (EAST TO BL-SLEEPERS-WINDOW)
 (LDESC "Gerade genug Platz, um mit den Händen in den Ärmeln stillzustehen. Jemand hat eine kleine Klangschale auf die Mauer gestellt, ihren Rand über die Senke gerichtet. Die Trockennische liegt im Westen, der Klopfbogen im Süden und das Fenster der Schlafenden im Osten.")>

<OBJECT BL-SOUNDING-BOWL (IN BL-WAITERS-LEDGE) (DESC "Klangschale")
 (SYNONYM KLANGSCHALE SCHALE) (ADJECTIVE KLEIN)
 (FLAGS NDESCBIT) (ACTION BL-SOUNDING-BOWL-F)>

;"The corner where bread cools slowly."

<ROOM BL-KNEADING-ROOM (IN ROOMS) (DESC "Knetstube") (FLAGS RLANDBIT ONBIT)
 (EAST TO BL-ASH-BAKEHOUSE) (WEST TO BL-FLOUR-THRESHOLD)
 (LDESC "Deine Mutter wischt Mehl vom Knettisch. Das heutige Brot hinterließ eine kaum untertellergroße Spur. Wärme zieht aus der Backstube im Osten herein. Eine mehlige Schwelle führt nach Westen.")>

<ROOM BL-FLOUR-THRESHOLD (IN ROOMS) (DESC "Mehlschwelle") (FLAGS RLANDBIT ONBIT)
 (EAST TO BL-KNEADING-ROOM) (WEST TO BL-PANTRY-WINDOW) (DOWN TO BL-LOW-BENCH)
 (LDESC "Kleine Fußspuren im Mehl führen halb zur Fensterbank und kehren dann zu den warmen Brettern zurück. Die Knetstube liegt im Osten, eine Fensternische im Westen. Zwei flache Stufen führen zu einer Bank hinab.")>

<ROOM BL-PANTRY-WINDOW (IN ROOMS) (DESC "Speisekammerfenster") (FLAGS RLANDBIT ONBIT)
 (EAST TO BL-FLOUR-THRESHOLD) (GLOBAL BL-GRAN BL-SUPPER-SPARROW BL-SUPPER-CRUMBS) (ACTION BL-GRAN-VIEW-F)>

<ROOM BL-LOW-BENCH (IN ROOMS) (DESC "Niedrige Bank") (FLAGS RLANDBIT ONBIT)
 (UP TO BL-FLOUR-THRESHOLD) (SOUTH TO BL-SLOPING-RAMP)
 (GLOBAL BL-SUPPER-SPARROW BL-SUPPER-CRUMBS) (ACTION BL-GRAN-VIEW-F)>

<ROOM BL-SLOPING-RAMP (IN ROOMS) (DESC "Schräge Rampe") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BL-LOW-BENCH) (SOUTH TO BL-HAND-LAMP-BRIDGE)
 (LDESC "Zwei Dielen wurden mit der rauen Seite nach oben verlegt, damit nasse Stiefel Halt finden, ohne dass jemand um eine Hand bitten muss. Die niedrige Bank liegt im Norden, die Handlampenbrücke den Hang hinab im Süden.")>

<OBJECT BL-MOTHER (IN BL-KNEADING-ROOM) (DESC "Mutter")
 (SYNONYM MUTTER MAMA BÄCKERIN) (FLAGS ACTORBIT NDESCBIT) (ACTION BL-MOTHER-F)>

<OBJECT BL-GRAN (IN BL-LOW-BENCH) (DESC "Oma")
 (SYNONYM OMA GROSSMUTTER)
 (FLAGS ACTORBIT NDESCBIT) (INTERACTIONS "GIVE:BL-SUPPER-LOAF,BL-LOAF-HEEL,BL-LOAF-HEART")
 (ACTION BL-GRAN-F)>

<OBJECT BL-SILL-WICKET (IN BL-PANTRY-WINDOW) (DESC "offene Klappe")
 (SYNONYM KLAPPE FENSTERBANK) (ADJECTIVE OFFEN KLEIN OFFENE)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 30) (ACTION BL-SILL-WICKET-F)>

<OBJECT BL-SUPPER-LOAF (IN BL-KNEADING-ROOM) (DESC "kleines Brot")
 (SYNONYM BROT LAIB) (ADJECTIVE KLEIN WARM KLEINES)
 (FDESC "Ein kleines Brot kühlt neben der Narbe ab.")
 (FLAGS TAKEBIT FOODBIT) (ACTION BL-SUPPER-LOAF-F)>

<OBJECT BL-LOAF-HEEL (DESC "knuspriges Endstück")
 (SYNONYM KRUSTE ENDSTÜCK) (ADJECTIVE HART KNUSPRIG KNUSPRIGES)
 (FLAGS TAKEBIT FOODBIT) (ACTION BL-LOAF-HEEL-F)>

<OBJECT BL-LOAF-HEART (DESC "weiche Mitte")
 (SYNONYM MITTE) (ADJECTIVE WEICH WEICHE)
 (FLAGS TAKEBIT FOODBIT) (ACTION BL-LOAF-HEART-F)>

;"BREAD first names an actual loaf. When it is divided, the topic becomes available to ASK without entering physical scope."
<OBJECT BL-BREAD-TOPIC (DESC "Brot") (SYNONYM BROT) (FLAGS NDESCBIT)>

<OBJECT BL-SUPPER-SPARROW (IN LOCAL-GLOBALS) (DESC "Spatz")
 (SYNONYM SPATZ VOGEL) (ADJECTIVE KLEIN)
 (FLAGS NDESCBIT INVISIBLE) (ACTION BL-SUPPER-SPARROW-F)>

<OBJECT BL-SUPPER-CRUMBS (IN LOCAL-GLOBALS) (DESC "Brotkrümel")
 (SYNONYM BROTKRÜMEL KRÜMEL) (ADJECTIVE KLEIN)
 (FLAGS NDESCBIT INVISIBLE PLURALBIT) (ACTION BL-SUPPER-CRUMBS-F)>
