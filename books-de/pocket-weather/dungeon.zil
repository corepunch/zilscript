<ROOM DISPATCH (DESC "Wetterpost") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (NORTH TO TERRACE) (WEST TO KITCHEN) (EAST TO BROADCAST) (SOUTH TO ARCHIVE)
 (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE) (ACTION DISPATCH-F)>

<ROOM TERRACE (DESC "Warme Ziegelterrasse") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO DISPATCH) (UP TO VANE-DECK) (EAST TO GARDEN) (NORTH TO ARCH)
 (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE LADDER) (ACTION TERRACE-F)>

<OBJECT TERRACE-TILES (IN TERRACE) (DESC "warme Ziegel")
 (SYNONYM TILE TILES ROOF ZIEGEL DACHZIEGEL) (ADJECTIVE WARM RED WARME)
 (INTERACTIONS "") (FLAGS NDESCBIT PLURALBIT)
    (ACTION TERRACE-TILES-F)>

<ROOM VANE-DECK (DESC "Wetterhahnsteg") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (DOWN TO TERRACE) (WEST TO ROOKERY) (EAST TO PW-CUT-HEM)
 (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE LADDER) (ACTION VANE-DECK-F)>

<ROOM ROOKERY (DESC "Knopfkrähennest") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (EAST TO VANE-DECK) (SOUTH TO LAUNDRY)
 (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE) (ACTION ROOKERY-F)
      (UP TO PW-GUTTER-CROWN)>

<ROOM LAUNDRY (DESC "Kleine Wäscherei") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (EAST TO KITCHEN) (NORTH TO ROOKERY) (DOWN TO PW-RINSE-LANDING) (ACTION LAUNDRY-F)>

<ROOM KITCHEN (DESC "Dampfküche") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (EAST TO DISPATCH) (WEST TO LAUNDRY)
 (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE) (ACTION KITCHEN-F)
      (DOWN TO PW-CINDER-VESTIBULE)>

<ROOM GARDEN (DESC "Fingerhut-Regengarten") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO TERRACE) (EAST TO SHED) (NORTH TO PW-GUTTER-CROSSING) (ACTION GARDEN-F)
      (DOWN TO PW-SILL-OF-TWELVE-SAUCERS)>

<ROOM SHED (DESC "Samenschuppen") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO GARDEN) (NORTH TO PW-POTLIP) (ACTION SHED-F)>

<ROOM ARCH (DESC "Flüsterbogen") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO TERRACE) (EAST TO HOLLOW) (ACTION ARCH-F)>

<ROOM HOLLOW (DESC "Wolkenmulde") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO ARCH) (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE) (ACTION HOLLOW-F)
      (UP TO PW-HUSH-WALK)>

<ROOM ARCHIVE (DESC "Archiv des gefalteten Gestern") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (NORTH TO DISPATCH) (ACTION ARCHIVE-F)
      (UP TO PW-INTAKE-RAIL)>

<ROOM BROADCAST (DESC "Vorhersagebalkon") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO DISPATCH) (GLOBAL FORECAST PROMISE PAUSE YESTERDAY JOKE) (ACTION BROADCAST-F)>


<OBJECT BELL (IN DISPATCH) (DESC "Postglocke") (SYNONYM BELL CHIME POSTGLOCKE GLOCKE) (ADJECTIVE DISPATCH BRASS SMALL SOLID MESSING)
 (INTERACTIONS "push,search")
 (FLAGS NDESCBIT) (ACTION BELL-F)>

<OBJECT CARD (IN DISPATCH) (DESC "Wetterkarte") (SYNONYM CARD KARTE) (ADJECTIVE WEATHER FORECAST BLANK SOFT WRITTEN APPROVED APPRENTICE)
 (INTERACTIONS "smell;GIVE:MICA;SHOW:MICA;PUT:SLOT;PUT-ON:SLOT") (FLAGS TAKEBIT) (FDESC "Neben der Glocke liegt eine unbeschriebene Wetterkarte.") (ACTION CARD-F)>

<OBJECT MICA (IN DISPATCH) (DESC "Postmeisterin Mica") (SYNONYM MICA POSTMASTER POSTMEISTERIN) (ADJECTIVE POSTMASTER MICA)
 (INTERACTIONS "TELL:FORECAST,PROMISE,PAUSE,YESTERDAY;GIVE:CARD;SHOW:CARD,REPORT")
 (FLAGS ACTORBIT NDESCBIT) (ACTION MICA-F)>

<OBJECT VANE (IN VANE-DECK) (DESC "Wetterfahne") (SYNONYM VANE WEATHERCOCK COUNTERWEIGHT ROOSTER ARROW POLE WETTERFAHNE FAHNE WETTERHAHN) (ADJECTIVE WEATHER BRASS LONG)
 (INTERACTIONS "")
 (FLAGS NDESCBIT TURNBIT) (ACTION VANE-F)>

<OBJECT VANE-CATCH (IN VANE-DECK) (DESC "Federklinke") (SYNONYM CATCH SPRING FEDERKLINKE KLINKE) (ADJECTIVE SPRING BRASS MESSING)
 (FLAGS NDESCBIT) (ACTION VANE-CATCH-F)>

<OBJECT ROOK (IN ROOKERY) (DESC "Krähe Aster") (SYNONYM ROOK BIRD ASTER KRÄHE KRAEHE) (ADJECTIVE ASTER ROOK BIRD)
 (INTERACTIONS "TELL:FORECAST,PROMISE,JOKE;GIVE:BUTTON;SHOW:BUTTON")
 (FLAGS ACTORBIT NDESCBIT) (ACTION ROOK-F)>

<OBJECT APRON (IN LAUNDRY) (DESC "Waschschürze") (SYNONYM APRON POCKET POCKETS SCHÜRZE SCHUERZE TASCHE WASCHSCHÜRZE WASCHSCHUERZE) (ADJECTIVE LAUNDRY)
 (INTERACTIONS "")
 (FLAGS NDESCBIT) (ACTION APRON-F)>

<OBJECT BUTTON (IN LAUNDRY) (DESC "Messingknopf") (SYNONYM BUTTON BRASS-BUTTON SUN KNOPF MESSINGKNOPF) (ADJECTIVE BRASS SMALL SHINY BRIGHT)
 (INTERACTIONS "GIVE:ROOK;SHOW:ROOK")
 (FLAGS NDESCBIT TAKEBIT INVISIBLE) (ACTION BUTTON-F)>

<OBJECT RIBBON (IN LAUNDRY) (DESC "weiches Band") (SYNONYM RIBBON WOOL STRIP CLOTH BAND WOLLBAND) (ADJECTIVE SOFT WOOL WOOLLEN WOOLEN LONG WEICHES)
 (INTERACTIONS "wave,wear;TIE:CHIME;UNTIE:CHIME")
 (FLAGS NDESCBIT TAKEBIT INVISIBLE) (ACTION RIBBON-F)>

<OBJECT PIP (IN KITCHEN) (DESC "Bäcker Pip") (SYNONYM PIP BAKER BÄCKER BAECKER) (ADJECTIVE BAKER PIP)
 (INTERACTIONS "TELL:FORECAST,YESTERDAY,PROMISE,PAUSE;SHOW:REPORT,PW-SEED-HUSK")
 (FLAGS ACTORBIT NDESCBIT) (ACTION PIP-F)>

<OBJECT SPOON (IN KITCHEN) (DESC "schmaler Löffel") (SYNONYM SPOON SCOOP LÖFFEL LOEFFEL) (ADJECTIVE NARROW BAKING SMALL KITCHEN SCHMALER)
 (INTERACTIONS "wave")
 (FLAGS TAKEBIT TOOLBIT) (FDESC "Auf einer mehlbestäubten Untertasse liegt ein schmaler Löffel.") (ACTION SPOON-F)>

<OBJECT KETTLE (IN KITCHEN) (DESC "dampfender Kessel") (SYNONYM KETTLE STEAM KESSEL DAMPF) (ADJECTIVE STEAMING HOT METAL WARM DAMPFENDER)
 (INTERACTIONS "")
 (FLAGS NDESCBIT) (ACTION KETTLE-F)>

<OBJECT WEATHERBOX (IN ARCHIVE) (DESC "Wetterkiste") (SYNONYM WEATHERBOX BOX CHEST KISTE) (ADJECTIVE BRASS WEATHER ARCHIVE)
 (INTERACTIONS "")
 (FLAGS NDESCBIT CONTBIT SEARCHBIT) (CAPACITY 30) (ACTION WEATHERBOX-F)>

<OBJECT REPORT (IN WEATHERBOX) (DESC "gefalteter Bericht") (SYNONYM REPORT FOLD PAPER PAPERWORK BERICHT PAPIER) (ADJECTIVE FOLDED OLD TIGHTLY-FOLDED DRY SOFT GEFALTETER)
 (INTERACTIONS "STEAM:KETTLE,SPOON;SHOW:PIP,CLOUD,MICA")
 (FLAGS TAKEBIT CONTBIT SEARCHBIT) (CAPACITY 3) (ACTION REPORT-F)>

<OBJECT FLOWER (IN REPORT) (DESC "gepresste Blume") (SYNONYM FLOWER BLOSSOM BLOOM BLUME BLÜTE BLUETE) (ADJECTIVE PRESSED BLUE FLAT GEPRESST GEPRESSTE)
 (INTERACTIONS "SHOW:CLOUD")
 (FLAGS TAKEBIT INVISIBLE) (ACTION FLOWER-F)>

<OBJECT GUTTER (IN GARDEN) (DESC "Gartenrinne") (SYNONYM GUTTER CHANNEL CRUST RINNE GARTENRINNE) (ADJECTIVE GARDEN DRY SHALLOW LITTLE NARROW WINDING CLEAR)
 (INTERACTIONS "DIG:SPOON,RIBBON")
 (FLAGS NDESCBIT) (ACTION GUTTER-F)>

<OBJECT SEEDLINGS (IN GARDEN) (DESC "Setzlinge") (SYNONYM SEEDLINGS PLANTS ROOTS SOIL SEEDLING PLANT ROOT LEAVES LEAF EARTH SETZLINGE SETZLING ERDE PFLANZEN WURZELN BLÄTTER BLAETTER) (ADJECTIVE SMALL GROWING)
 (INTERACTIONS "")
 (FLAGS NDESCBIT PLURALBIT) (ACTION SEEDLINGS-F)>

<OBJECT CHART (IN SHED) (DESC "Regentafel") (SYNONYM CHART DIAGRAM REGENTAFEL TAFEL) (ADJECTIVE RAIN GARDEN)
 (INTERACTIONS "")
 (FLAGS NDESCBIT READBIT) (ACTION CHART-F)>

<OBJECT CHIME (IN ARCH) (DESC "Windspiel") (SYNONYM CHIME BELL TUBES TUBE WINDSPIEL) (ADJECTIVE WIND HARD LOUD METAL)
 (INTERACTIONS "TIE:RIBBON;UNTIE:RIBBON")
 (FLAGS NDESCBIT OPENBIT) (ACTION CHIME-F)>

<OBJECT CLOUD (IN HOLLOW) (DESC "Wolke Nimbus") (SYNONYM CLOUD NIMBUS RAIN WOLKE) (ADJECTIVE NIMBUS RAIN FULL)
 (INTERACTIONS "TELL:FORECAST,YESTERDAY,PROMISE,PAUSE;SHOW:REPORT,FLOWER")
 (FLAGS ACTORBIT NDESCBIT) (ACTION CLOUD-F)>

<OBJECT SLOT (IN BROADCAST) (DESC "Sendeschlitz") (SYNONYM SLOT BROADCAST OPENING SCHLITZ SENDESCHLITZ) (ADJECTIVE BROADCAST)
 (INTERACTIONS "")
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 10) (ACTION SLOT-F)>

<OBJECT FORECAST (IN LOCAL-GLOBALS) (DESC "Vorhersage") (SYNONYM FORECAST INSTRUCTIONS INSTRUCTION VORHERSAGE) (ADJECTIVE OFFICIAL NEW)
 (INTERACTIONS "")
 (FLAGS NDESCBIT READBIT) (ACTION FORECAST-F)>

<OBJECT PROMISE (IN LOCAL-GLOBALS) (DESC "Versprechen") (SYNONYM PROMISE AGREEMENT PACT VERSPRECHEN)
 (INTERACTIONS "")
 (FLAGS NDESCBIT) (ACTION TOPIC-F)>

<OBJECT PAUSE (IN LOCAL-GLOBALS) (DESC "Pausenregel") (SYNONYM RULE PAUSE STOP PAUSENREGEL REGEL) (ADJECTIVE PAUSE)
 (INTERACTIONS "")
 (FLAGS NDESCBIT) (ACTION TOPIC-F)>

<OBJECT YESTERDAY (IN LOCAL-GLOBALS) (DESC "gestern") (SYNONYM YESTERDAY PAST HISTORY GESTERN)
 (INTERACTIONS "")
 (FLAGS NDESCBIT) (ACTION TOPIC-F)>

<OBJECT JOKE (IN LOCAL-GLOBALS) (DESC "Wetterwitz") (SYNONYM JOKE PUN WETTERWITZ WITZ) (ADJECTIVE WEATHER)
 (INTERACTIONS "")
 (FLAGS NDESCBIT) (ACTION TOPIC-F)>

<OBJECT TILES-BELOW (IN VANE-DECK) (DESC "Ziegel darunter")
    (SYNONYM TILES TILE ROOF SCALES ZIEGEL) (ADJECTIVE WARM RED FISH)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Von oben sehen die Ziegel wie überlappende Fischschuppen aus. Der Regen kann von einem zum nächsten bis zum Garten gleiten.")>

<OBJECT ROOKERY-SOAP (IN ROOKERY) (DESC "Waschseife")
    (SYNONYM SOAP SUDS WASCHSEIFE SEIFE) (ADJECTIVE LAUNDRY LEMON)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Kleine Blasen bleiben am Steg hängen, wenn ein warmer Luftstoß aus der Wäscherei aufsteigt. Sie riechen nach Zitronenschale.")
    (ACTION ROOKERY-SOAP-F)>

<OBJECT HOLLOW-BREEZE (IN TERRACE) (DESC "Wind aus der Mulde")
    (SYNONYM BREEZE WIND BRISE) (ADJECTIVE STEADY HOLLOW)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Auf ihrem Weg von der Mulde zum Garten streift die Luft deine Wange. So würde auch ein Tropfen treiben.")
    (ACTION HOLLOW-BREEZE-F)>

<OBJECT POST-RAIN (IN DISPATCH) (DESC "Regentropfen")
    (SYNONYM RAIN BEADS DROPS REGENTROPFEN TROPFEN) (ADJECTIVE COLD BRASS)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Jeder Tropfen zittert, wenn die Glocke läutet. Zwei kleine laufen zusammen und bilden einen dicken am Rand.")
    (ACTION POST-RAIN-F)>

<OBJECT HOLLOW-SCENT (IN HOLLOW) (DESC "Regenduft")
    (SYNONYM SCENT RAIN REGENDUFT DUFT) (ADJECTIVE DAMP EARTHY)
    (FLAGS NDESCBIT INVISIBLE) (INTERACTIONS "")
    (TEXT "Die Mulde riecht wie ein frisch gegossener Blumentopf. Der Duft bleibt, auch nachdem die Wolke weitergezogen ist.")
    (ACTION HOLLOW-SCENT-F)>

<OBJECT VANE-ABOVE (IN TERRACE) (DESC "Wetterfahne über dir")
    (SYNONYM VANE WEATHERCOCK ARROW WETTERFAHNE FAHNE) (ADJECTIVE OVERHEAD WEATHER)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION OVERHEAD-VANE-F)>

<OBJECT ROOK-WEIGHT (IN ROOKERY) (DESC "Gegengewicht der Wetterfahne")
    (SYNONYM COUNTERWEIGHT WEIGHT GEGENGEWICHT GEWICHT) (ADJECTIVE VANE BRASS)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION ROOK-WEIGHT-F)>

<OBJECT COMMA-BISCUITS (IN KITCHEN) (DESC "Kommakekse")
    (SYNONYM BISCUITS BISCUIT COMMAS KOMMAKEKSE KEKSE KEKS) (ADJECTIVE PLANNED COMMA)
    (FLAGS NDESCBIT INVISIBLE PLURALBIT) (INTERACTIONS "")
    (TEXT "Pip zeichnet eine kleine Hakenform ins Mehl. Ein Ende wird genau richtig sein, um es in Tee zu tunken.")
    (ACTION COMMA-BISCUITS-F)>

<OBJECT DETAIL-BRASS-PEAR (IN ROOKERY) (DESC "Messingbirne")
    (SYNONYM PEAR WEIGHT MESSINGBIRNE BIRNE) (ADJECTIVE BRASS MESSING)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Sie hat sogar einen kleinen Messingstiel. Er ist in den Arm geschraubt, damit die Birne kopfüber hängen kann, ohne herunterzufallen.")
    (ACTION DETAIL-BRASS-PEAR-F)>

<OBJECT DETAIL-BUBBLES (IN ROOKERY) (DESC "Seifenblasen")
    (SYNONYM BUBBLES BUBBLE SEIFENBLASEN BLASEN BLASE) (ADJECTIVE SOAP LITTLE)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Eine Blase legt sich über eine Krallenspur im Holz. Für einen Augenblick sieht der winzige Kratzer so groß wie ein Graben aus.")
    (ACTION DETAIL-BUBBLES-F)>

<OBJECT DETAIL-PICTURE (IN SHED) (DESC "Bild")
    (SYNONYM PICTURE HAND DRAWING BILD BILDNIS) (ADJECTIVE RAISED SMALL)
    (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (ACTION PICTURE-F)
    (TEXT "Zwischen der erhobenen Handfläche und dem nächsten Tropfen ließ der Maler einen Streifen Papier frei. Die Hand bleibt trocken.")>

<OBJECT DETAIL-PLUME (IN KITCHEN) (DESC "Dampfwolke")
    (SYNONYM PLUME STEAM VAPOUR DAMPFWOLKE DAMPF) (ADJECTIVE GENTLE WARM)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Direkt über der Tülle ist der Dampf fast unsichtbar. Weiter oben blüht er weiß auf und macht die Luft an deiner Wange feucht.")
    (ACTION DETAIL-PLUME-F)>

<OBJECT DETAIL-BRASS-LIP (IN ARCHIVE) (DESC "Messingrand")
    (SYNONYM LIP RIM BRIM MESSINGRAND RAND) (ADJECTIVE BRASS LITTLE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Ein Wassertropfen folgt dem Rand bis zu einer niedrigen Ecke und tropft außerhalb der Kiste ab.")
    (ACTION DETAIL-BRASS-LIP-F)>

<OBJECT DETAIL-WOOL-THREAD (DESC "Wollfaden")
    (SYNONYM THREAD SEAM WOLLFADEN FADEN) (ADJECTIVE LOOSE WOOL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Der Faden hat die Farbe der Tasche. Er führt zurück in eine Reihe winziger Stiche, die viele Waschtage überstanden hat.")
    (ACTION DETAIL-WOOL-THREAD-F)>

<OBJECT LIGHT-DRIZZLE (DESC "Nieselregen")
    (SYNONYM DRIZZLE NIESELREGEN NIESEL) (ADJECTIVE LIGHT LEICHT LEICHTER)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Nimbus streckt einen zarten Rand aus. Einige kleine Tropfen hängen weit auseinander, mit Platz für den Wind dazwischen.")>

<OBJECT PUDDLE-SHOWER (DESC "Regenschauer")
    (SYNONYM SHOWER REGENSCHAUER SCHAUER) (ADJECTIVE SHORT KURZ KURZER)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Nimbus schiebt eine Ecke zusammen. Dort drängen sich schwere Tropfen, genug, um eine kleine Mulde im Boden zu füllen.")>

<OBJECT CHIME-CLAPPER (IN ARCH) (DESC "Klöppel")
    (SYNONYM CLAPPER TONGUE KLÖPPEL KLOEPPEL) (ADJECTIVE HARD METAL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION CLAPPER-F)>

<OBJECT PIGEONHOLES (IN DISPATCH) (DESC "Postfächer")
    (SYNONYM PIGEONHOLES OFFICE WALLS WALL COUNTER SLOTS POSTFÄCHER POSTFAECHER FÄCHER FAECHER FACH) (ADJECTIVE LETTER ROUND SNUG)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Reihen kleiner Holzfächer füllen die Wände über dem Tresen, eines für jede Straße der Stadt. In den meisten warten gefaltete Vorhersagen.")
    (ACTION PIGEONHOLES-F)>

<OBJECT LADDER (IN LOCAL-GLOBALS) (DESC "Leiter")
    (SYNONYM LADDER RUNGS RUNG LEITER SPROSSEN) (ADJECTIVE SHORT IRON)
    (FLAGS NDESCBIT CLIMBBIT) (INTERACTIONS "climb")
    (TEXT "Eine kurze Eisenleiter ist an der Wand der Wetterpost befestigt und verbindet die Terrasse mit dem Wetterhahnsteg.")
    (ACTION LADDER-F)>

<OBJECT PERCH-RAIL (IN VANE-DECK) (DESC "Sims mit Geländer")
    (SYNONYM RAIL RAILING LEDGE PERCH SIMS GELÄNDER GELAENDER) (ADJECTIVE RAILED LITTLE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Der Sims ist gerade breit genug für einen Lehrling und eine Krähe. Sein Geländer reicht dir bis zur Brust, sicher hoch.")
    (ACTION PERCH-RAIL-F)>

<OBJECT NESTS (IN ROOKERY) (DESC "Nester")
    (SYNONYM NESTS NEST LOFT TOPS THIMBLES TREASURES TWIGS HAIRPIN NESTER) (ADJECTIVE UNTIDY BOTTLE)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Zweige und Schnur sind fest verflochten. In den Seiten stecken die Schätze der Krähen: Kronkorken, Fingerhüte und eine verbogene Haarnadel.")
    (ACTION NESTS-F)>

<OBJECT LAUNDRY-LINES (IN LAUNDRY) (DESC "Wäscheleinen")
    (SYNONYM LINES LINE PEGS PEG WASHING TUB SUDS HOOK SOCKS TOWELS WÄSCHELEINEN WAESCHELEINEN LEINEN LEINE) (ADJECTIVE DRYING CLOTHES LEMON)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Geschirrtücher und Socken hängen in Reihen an Holzklammern. Darunter setzt sich langsam der Zitronenschaum in einem Bottich.")
    (ACTION LINES-F)>

<OBJECT FLOUR (IN KITCHEN) (DESC "Mehl")
    (SYNONYM FLOUR DUST MEHL) (ADJECTIVE FINE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Mehl bedeckt den Tisch, den Herd und Pips Augenbrauenspitzen. Jemand hat mit einem Finger eine lächelnde Sonne hineingemalt.")
    (ACTION FLOUR-F)>

<OBJECT SEED-SACKS (IN SHED) (DESC "Samensäcke")
    (SYNONYM SACKS SACK SACKING SEEDS HUT WALL WALLS EARTH SAMENSÄCKE SAMENSAECKE SÄCKE SAECKE) (ADJECTIVE SEED WOODEN)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Dicke Samensäcke lehnen an den Wänden, jeder am Hals mit Gartenschnur zugebunden.")
    (ACTION SACKS-F)>

<OBJECT ARCH-STONE (IN ARCH) (DESC "Steinbogen")
    (SYNONYM IVY ARCH GATEWAY STONES KEYSTONE STEINBOGEN BOGEN STEINE) (ADJECTIVE STONE CURVED WHISPER)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Alte graue Steine wölben sich über dir, und Efeu füllt jede Ritze. Geräusche scheinen an der Innenseite des Bogens entlangzulaufen und zu dir zurückzukehren.")
    (ACTION ARCH-STONE-F)>

<OBJECT MOSS (IN HOLLOW) (DESC "Moos")
    (SYNONYM MOSS HILLSIDE HILL DIP MOOS) (ADJECTIVE SOFT GREEN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Dichtes grünes Moos bedeckt die Mulde wie ein Kissen. Winzige Tropfen sitzen darauf, als hätte die Mulde ein wenig geweint.")
    (ACTION MOSS-F)>

<OBJECT DRIP (IN ARCHIVE) (DESC "Wassertropfen")
    (SYNONYM DRIP CELLAR STRING STONE PUDDLE WASSERTROPFEN TROPFEN) (ADJECTIVE DAMP OLD COOL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Hoch in einer Ecke sammelt sich Wasser am Stein und fällt in eine kleine Pfütze, regelmäßig wie eine Uhr.")
    (ACTION DRIP-F)>

<OBJECT BUNTING (IN BROADCAST) (DESC "Wimpelkette")
    (SYNONYM BUNTING SQUARE STREET PARADE ROOFTOPS TOWN FLAGS LEDGE RAILING WIMPELKETTE WIMPEL FAHNEN) (ADJECTIVE PAPER TOWN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Papierfahnen in allen Farben spannen sich im Zickzack über die Straße, und unten stellen Menschen Stühle für den Umzug auf. Von hier oben wirkt die ganze Stadt klein genug, um sie zu tragen.")
    (ACTION BUNTING-F)>

; === BUREAU FIELD ROUTES ===

; === ROOF DISPATCH ===

<ROOM PW-GUTTER-CROWN (IN ROOMS) (DESC "Rinnenkrone") (FLAGS RLANDBIT ONBIT)
 (LDESC "Dachschiefer hebt und senkt sich unter einem verdrehten Wimpel aus Blech. Die Sternwarte liegt im Norden, das Nadelhaus im Osten, der Signaltisch im Süden und der Schwalbenabsatz im Westen. Das Krähennest liegt darunter.")
 (NORTH TO PW-EAVES-OBSERVATORY) (EAST TO PW-VANE-NEEDLEHOUSE) (SOUTH TO PW-ROOF-SIGNAL-DESK) (WEST TO PW-SWALLOW-LANDING) (DOWN TO ROOKERY)>

<ROOM PW-EAVES-OBSERVATORY (IN ROOMS) (DESC "Traufensternwarte") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Regen hat ein münzgroßes Fenster im Ruß blank poliert. Ein Dachfernrohr ruht auf einem Fingerhut und zeigt schräg zum Festzug. Der Weg verzweigt sich nach Süden zur Rinnenkrone und nach Norden zur Taubenpost. Das Schürzenregal liegt im Westen.")
 (SOUTH TO PW-GUTTER-CROWN) (NORTH TO PW-PIGEON-POST) (WEST TO PW-APRON-SHELF)>

<ROOM PW-PIGEON-POST (IN ROOMS) (DESC "Taubenpost") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Putz ist hier vom Schornstein warm. Ein Weidenbeutel hängt auf der richtigen Höhe für eine Taube, einen ganzen Kopf höher als die übrigen. Die Traufensternwarte liegt im Süden, das Echogesims im Osten.")
 (SOUTH TO PW-EAVES-OBSERVATORY) (EAST TO PW-ECHO-CORNICE)>

<ROOM PW-ECHO-CORNICE (IN ROOMS) (DESC "Echogesims") (FLAGS RLANDBIT ONBIT)
 (LDESC "Drei Häuser entfernt scharrt ein Stiefel, so deutlich wie ein Kiesel im Schuh. Eine Kupferschale zeigt auf die offenen Dächer. Die Taubenpost liegt im Westen, das Fahnen-Nadelhaus im Süden.")
 (WEST TO PW-PIGEON-POST) (SOUTH TO PW-VANE-NEEDLEHOUSE)>

<ROOM PW-VANE-NEEDLEHOUSE (IN ROOMS) (DESC "Fahnen-Nadelhaus") (FLAGS RLANDBIT ONBIT)
 (LDESC "Dünnes Sonnenlicht wärmt abwechselnde Streifen der Dielen. Am Ende eines Fadenbündels steht ein Doppelzeiger. Das Echogesims liegt im Norden, die Rinnenkrone im Westen und die Dachfensterbiegung im Osten.")
 (NORTH TO PW-ECHO-CORNICE) (WEST TO PW-GUTTER-CROWN) (EAST TO PW-SKYLIGHT-TURN)>

<ROOM PW-SKYLIGHT-TURN (IN ROOMS) (DESC "Dachfensterbiegung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Rechteck warmen Lichts aus der Wäscherei wandert langsam über den Schiefer. Jemand hat einen Holzkeil neben das klappernde Fenster gelegt. Das Fahnen-Nadelhaus liegt im Westen, der Drachenboden im Süden.")
 (WEST TO PW-VANE-NEEDLEHOUSE) (SOUTH TO PW-KITE-LOFT)>

<ROOM PW-KITE-LOFT (IN ROOMS) (DESC "Drachenboden") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ausgefranste Drachenschwänze streifen deinen Hals. Ein oranges Zaumseil hängt lose herab; unter dem Gestell liegt eine zusammengeklappte Leiter. Die Dachfensterbiegung liegt im Norden, der Signaltisch im Westen und der Drachensims im Osten.")
 (NORTH TO PW-SKYLIGHT-TURN) (WEST TO PW-ROOF-SIGNAL-DESK) (EAST TO PW-KITE-LEDGE) (DOWN PER PW-BRIDLE-DOWN) (GLOBAL PW-RACK-LADDER)>

<ROOM PW-ROOF-SIGNAL-DESK (IN ROOMS) (DESC "Dachsignaltisch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das wetterfeste Papier auf dem Tisch rollt sich nur am linken Rand ein. Ein grüner Stempel steht in seiner eigenen flachen Schale. Der Drachenboden liegt im Osten, die Rinnenkrone im Norden und die Möwenstufe im Süden.")
 (EAST TO PW-KITE-LOFT) (NORTH TO PW-GUTTER-CROWN) (SOUTH TO PW-GULL-STEP)>

<ROOM PW-GULL-STEP (IN ROOMS) (DESC "Möwenstufe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Schwanzfeder klebt flach am Stein. Am unteren Rand einer Bleischwelle hat sich Salz gesammelt. Der Weg verzweigt sich nach Norden zum Dachsignaltisch und nach Westen zum stillen Wartungsweg.")
 (NORTH TO PW-ROOF-SIGNAL-DESK) (WEST TO PW-QUIET-SERVICE-WALK)>

<ROOM PW-QUIET-SERVICE-WALK (IN ROOMS) (DESC "Stiller Wartungsweg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine unbenutzte Regenkette zittert bei jedem Schlag vom Platz. Ein schwarzes Glied ist dicker und schwerer als die anderen. Die Möwenstufe liegt im Osten, der Schwalbenabsatz im Norden.")
 (EAST TO PW-GULL-STEP) (NORTH TO PW-SWALLOW-LANDING)>

<ROOM PW-SWALLOW-LANDING (IN ROOMS) (DESC "Schwalbenabsatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein loses Scharnier unterbricht das Flügelflattern. Neben einem verkürzten Geländer liegt eine Schilfmatte unter dem Holzlauf. Der Weg verzweigt sich nach Süden zum stillen Wartungsweg und nach Osten zur Rinnenkrone. Das Schürzenregal liegt im Norden.")
 (SOUTH TO PW-QUIET-SERVICE-WALK) (EAST TO PW-GUTTER-CROWN) (NORTH TO PW-APRON-SHELF)>

<ROOM PW-APRON-SHELF (IN ROOMS) (DESC "Schürzenregal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Wind riecht nach warmem Mehl; alter Ziegelstaub färbt die Schwelle orange. Unter einer losen Klappe liegt ein Filzanschlag. Der Weg verzweigt sich nach Süden zum Schwalbenabsatz und nach Osten zur Traufensternwarte.")
 (SOUTH TO PW-SWALLOW-LANDING) (EAST TO PW-EAVES-OBSERVATORY)>

; === DOWNSTREAM GARDENS ===

<ROOM PW-SILL-OF-TWELVE-SAUCERS (IN ROOMS) (DESC "Schwelle der zwölf Untertassen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwölf nasse Ringe zeichnen sich auf den abgestuften Ziegeln ab. Unter der Öffnung der unteren Rinne wackelt eine gesprungene Untertasse. Die Gusstreppe liegt im Norden, der Bauausguck im Osten und der Biegungshinweis im Nordwesten. Darüber liegt der Fingerhut-Regengarten.")
 (NORTH TO PW-DOWNPOUR-STAIR) (EAST TO PW-BURROW-LOOKOUT) (NW TO PW-BEND-NOTICE) (UP TO GARDEN)>

<ROOM PW-DOWNPOUR-STAIR (IN ROOMS) (DESC "Gusstreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Trockene Erde hat auf jeder Holzstufe ein winziges Flussdelta hinterlassen. Neben der untersten Stufe ist ein geknoteter Griff gespannt. Die Schwelle der zwölf Untertassen liegt im Süden, das Wurzelmaß darüber.")
 (SOUTH TO PW-SILL-OF-TWELVE-SAUCERS) (UP TO PW-ROOT-MEASURE)>

<ROOM PW-ROOT-MEASURE (IN ROOMS) (DESC "Wurzelmaß") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Wurzeln haben die Ziegel zu einem schiefen Grinsen hochgedrückt. Neben der Rinne liegt ein weißer Messstab, bis zu einer scharfen Kante braun verschmiert. Der Flechtensteg liegt im Osten, die Gusstreppe führt weiter hinunter.")
 (DOWN TO PW-DOWNPOUR-STAIR) (EAST TO PW-LICHEN-DOCK)>

<ROOM PW-LICHEN-DOCK (IN ROOMS) (DESC "Flechtensteg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Moos zieht eine grüne Linie um den kleinen Anleger. Ein Holzschwimmer ist durch einen Schlitz in den Planken festgebunden. Das Wurzelmaß liegt im Westen, die Rinnenverzweigung darunter.")
 (WEST TO PW-ROOT-MEASURE) (DOWN TO PW-RUNNEL-FORK)>

<ROOM PW-RUNNEL-FORK (IN ROOMS) (DESC "Rinnenverzweigung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Rostfleck teilt sich auf einer Kalksteinplatte in zwei Streifen. Ein Kupferverteiler kippt steif an der Stelle, wo sie sich trennen. Der Schneckenrand liegt im Osten, der Flechtensteg darüber.")
 (UP TO PW-LICHEN-DOCK) (EAST TO PW-SLUG-VERGE)>

<ROOM PW-SLUG-VERGE (IN ROOMS) (DESC "Schneckenrand") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der abkühlende Stein treibt feuchten Geruch aus dem Unterholz. Ein Scherbensteg hält sich gerade über einer glänzenden Spur. Die Rinnenverzweigung liegt im Westen, der Bauausguck im Süden.")
 (WEST TO PW-RUNNEL-FORK) (SOUTH TO PW-BURROW-LOOKOUT)>

<ROOM PW-BURROW-LOOKOUT (IN ROOMS) (DESC "Bauausguck") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier tropft kein Wasser, doch eine milchige Gezeitenlinie zieht sich um den Stamm. Zwischen zwei Holzrippen ragt ein Schilfschnorchel hervor. Der Schneckenrand liegt im Norden, der Tropfenofen im Süden und die Schwelle der zwölf Untertassen im Westen.")
 (NORTH TO PW-SLUG-VERGE) (SOUTH TO PW-DROPLET-KILN) (WEST TO PW-SILL-OF-TWELVE-SAUCERS)>

<ROOM PW-DROPLET-KILN (IN ROOMS) (DESC "Tropfenofen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Regal mit Nebeltöpfen hinterlässt silberne Punkte auf dem kalten Putz. Ein unglasierter Becher ist noch hell genug, um hindurchzusehen. Der Bauausguck liegt im Norden, der Netzsteg im Westen.")
 (NORTH TO PW-BURROW-LOOKOUT) (WEST TO PW-WEB-TOLL)>

<ROOM PW-WEB-TOLL (IN ROOMS) (DESC "Netzsteg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jedes Brett zittert, wenn der Wind die Seite trifft. Eine Spinnenleiter steigt von unten zu einem dunklen Knoten im Geländer. Der Tropfenofen liegt im Osten, der Fluttisch im Norden.")
 (EAST TO PW-DROPLET-KILN) (NORTH TO PW-FLOOD-TABLE)>

<ROOM PW-FLOOD-TABLE (IN ROOMS) (DESC "Fluttisch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Sandschicht passt genau zwischen abgerundete Ränder. Die geschnitzte Trennwand bildet im oberen Teil eine gewölbte Linie. Der Netzsteg liegt im Süden, der Biegungshinweis im Westen.")
 (SOUTH TO PW-WEB-TOLL) (WEST TO PW-BEND-NOTICE)>

<ROOM PW-BEND-NOTICE (IN ROOMS) (DESC "Biegungshinweis") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Blechschild ragt über dem zusammengeschrumpften Schlamm auf. Der Fluttisch liegt im Osten, das Sonnentaubecken im Süden. Die Schwelle der zwölf Untertassen liegt im Südosten.")
 (EAST TO PW-FLOOD-TABLE) (SOUTH TO PW-SUNDEW-BASIN) (SE TO PW-SILL-OF-TWELVE-SAUCERS)>

<ROOM PW-SUNDEW-BASIN (IN ROOMS) (DESC "Sonnentaubecken") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein hakenförmiges Blatt schnellt zurück, als ein Windstoß die Wand erschüttert. Daneben klickt ein winziger Wasserspeicher zwischen Sonne und Schatten. Der Biegungshinweis liegt im Norden.")
 (NORTH TO PW-BEND-NOTICE)>

; === STEAM WORKS ===

<ROOM PW-CINDER-VESTIBULE (IN ROOMS) (DESC "Aschevorraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Schürhaken lehnt neben einer warmen Tontür. Von einer niedrigen Treppe im Süden steigt Zugluft auf. Die Teigrampe liegt im Westen, die Dampfwaage im Norden und der Knetsims im Osten. Darüber liegt die Küche.")
 (WEST TO PW-DOUGH-RAMP) (NORTH TO PW-STEAM-BALANCE) (EAST TO PW-KNEADING-LEDGE) (UP TO KITCHEN) (SOUTH TO PW-WARM-STEP)>

<ROOM PW-DOUGH-RAMP (IN ROOMS) (DESC "Teigrampe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Verstreutes Mehl verbirgt die Schräge, bis ein Körnchen zu rollen beginnt. Unter dem Geländer dreht sich ein geöltes Rad in einer verbogenen Schiene. Der Aschevorraum liegt im Osten, das Brotlabor im Westen.")
 (EAST TO PW-CINDER-VESTIBULE) (WEST TO PW-LOAF-LABORATORY)>

<ROOM PW-LOAF-LABORATORY (IN ROOMS) (DESC "Brotlabor") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei Brote sind unter einem alten Drahtgestell unterschiedlich hoch aufgegangen. Auf einer Kühlplatte stehen Notizen in die eingebrannte Mehlschicht gekreidet. Die Teigrampe liegt im Osten, die Rauchgabel im Norden.")
 (EAST TO PW-DOUGH-RAMP) (NORTH TO PW-FLUE-FORK)>

<ROOM PW-FLUE-FORK (IN ROOMS) (DESC "Rauchgabel") (FLAGS RLANDBIT ONBIT)
 (LDESC "An einem Abzweig perlt Wasser; der andere trocknet vor deinen Augen. Im Winkel sitzt ein Bronzeventil, zu kühl, um dich zu verbrennen. Das Brotlabor liegt im Süden, der Butterschlupf im Norden.")
 (SOUTH TO PW-LOAF-LABORATORY) (NORTH TO PW-BUTTER-SHELTER)>

<ROOM PW-BUTTER-SHELTER (IN ROOMS) (DESC "Butterschlupf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Warmes gelbes Licht erfüllt eine behagliche Nische. Ein Leinenvorhang riecht schwach nach Butter, selbst wenn nichts dahintersteht. Die Rauchgabel liegt im Süden, die Dampfwaage im Osten.")
 (SOUTH TO PW-FLUE-FORK) (EAST TO PW-STEAM-BALANCE)>

<ROOM PW-STEAM-BALANCE (IN ROOMS) (DESC "Dampfwaage") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Waage flüstert, während sich ihr Glaskörper bewegt. Der Butterschlupf liegt im Westen, die Krümelrutsche im Osten, der Kessellauschplatz im Norden und der Aschevorraum im Süden.")
 (WEST TO PW-BUTTER-SHELTER) (EAST TO PW-CRUMB-CHUTE) (NORTH TO PW-KETTLE-LISTENING-STOP) (SOUTH TO PW-CINDER-VESTIBULE)>

<ROOM PW-CRUMB-CHUTE (IN ROOMS) (DESC "Krümelrutsche") (FLAGS RLANDBIT ONBIT)
 (LDESC "Schräge Bretter klappern wie trockener Reis. In einem Drahtsieb unten stecken zwei verschüttete Samen fest. Die Dampfwaage liegt im Westen, die Gehgalerie im Süden.")
 (WEST TO PW-STEAM-BALANCE) (SOUTH TO PW-PROOFING-GALLERY)>

<ROOM PW-PROOFING-GALLERY (IN ROOMS) (DESC "Gehgalerie") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Handlauf vibriert, bis du ihn loslässt. Eine Gummidichtung liegt teilweise vom stillen Rauchzug gelöst. Die Krümelrutsche liegt im Norden, der Knetsims im Süden.")
 (NORTH TO PW-CRUMB-CHUTE) (SOUTH TO PW-KNEADING-LEDGE)>

<ROOM PW-KNEADING-LEDGE (IN ROOMS) (DESC "Knetsims") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Schwelle trägt den matten Glanz vieler sauberer Handflächen. Ein eingekerbtes Schaufelbrett liegt flach genug, um einer Person als Bank zu dienen. Der Weg verzweigt sich nach Norden zur Gehgalerie und nach Osten zur Silberspirale. Der Aschevorraum liegt im Westen.")
 (NORTH TO PW-PROOFING-GALLERY) (EAST TO PW-SILVER-COIL) (WEST TO PW-CINDER-VESTIBULE)>

<ROOM PW-SILVER-COIL (IN ROOMS) (DESC "Silberspirale") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Rohr klingt genau wie ein Kessel, der vom Feuer genommen wird. Die Silberspirale ist so kalt, dass deine Finger kribbeln. Der Knetsims liegt im Westen, der Versuchsofen im Norden.")
 (WEST TO PW-KNEADING-LEDGE) (NORTH TO PW-TEST-OVEN)>

<ROOM PW-TEST-OVEN (IN ROOMS) (DESC "Versuchsofen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die vorderen Ziegel fühlen sich im Dunkeln noch weich an. Eine gestreifte Ofentür hat zwei kleine Verschlüsse: einen zum Backen und einen zum Lüften. Die Silberspirale liegt im Süden, der Kessellauschplatz im Nordwesten.")
 (SOUTH TO PW-SILVER-COIL) (NW TO PW-KETTLE-LISTENING-STOP)>

<ROOM PW-KETTLE-LISTENING-STOP (IN ROOMS) (DESC "Kessellauschplatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein entfernter Kessel erwärmt den Handlauf Stück für Stück. Ein umgedrehter Holzbecher über einem winzigen Rohr fängt ein Rasseln auf. Der Weg verzweigt sich nach Südosten zum Versuchsofen und nach Süden zur Dampfwaage.")
 (SE TO PW-TEST-OVEN) (SOUTH TO PW-STEAM-BALANCE)>

; === WRONG FORECASTS ARCHIVE ===

<ROOM PW-INTAKE-RAIL (IN ROOMS) (DESC "Annahmegeländer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Messinggeländer ist auf Kinderhöhe fettig. Daneben liegt ein gefaltetes Annahmeformular. Die Ablage für unversandte Schreiben liegt im Osten, das Register im Nordwesten, die Presse im Süden und die Korrekturbank im Südwesten. Das Archiv liegt darunter.")
 (EAST TO PW-UNMAILED-TRAY) (NW TO PW-QUIET-INDEX) (SOUTH TO PW-FOOTNOTE-PRESS) (SW TO PW-PROOF-BENCH) (DOWN TO ARCHIVE)>

<ROOM PW-UNMAILED-TRAY (IN ROOMS) (DESC "Ablage unversandter Schreiben") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein verrosteter Schlüssel hat einen Ring im Holz hinterlassen. Drei abgelehnte Zettel biegen sich darum in einer Ablage für unversandte Schreiben. Das Annahmegeländer liegt im Westen, die Kohletreppe im Norden.")
 (WEST TO PW-INTAKE-RAIL) (NORTH TO PW-CARBON-STAIR)>

<ROOM PW-CARBON-STAIR (IN ROOMS) (DESC "Kohletreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Schwarzer Staub färbt den Rand deiner Manschette. Ein Wachsdurchschlag klebt an der Unterseite der Treppe. Die Ablage unversandter Schreiben liegt im Süden, der Wasserzeichenschacht im Osten.")
 (SOUTH TO PW-UNMAILED-TRAY) (EAST TO PW-WATERMARK-WELL)>

<ROOM PW-WATERMARK-WELL (IN ROOMS) (DESC "Wasserzeichenschacht") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Hängelampe lässt das Fensterbrett viel näher erscheinen, als es ist. Unter dem schrägen Boden schimmert eine matte Sichtscheibe. Die Kohletreppe liegt im Westen, das Gewichtsregal darüber.")
 (WEST TO PW-CARBON-STAIR) (UP TO PW-WEIGHT-SHELF)>

<ROOM PW-WEIGHT-SHELF (IN ROOMS) (DESC "Gewichtsregal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das ungestützte Ende eines Holzregals hängt wie eine Lippe nach unten. Ein Briefbeschwerer aus Ton hat die Form einer winzigen Gewitterwolke. Der Satzkäfig liegt im Westen, der Wasserzeichenschacht darunter.")
 (DOWN TO PW-WATERMARK-WELL) (WEST TO PW-TYPESET-CAGE)>

<ROOM PW-TYPESET-CAGE (IN ROOMS) (DESC "Satzkäfig") (FLAGS RLANDBIT ONBIT)
 (LDESC "Bei jedem Windwechsel klopfen Stahlbuchstaben gegen den kleinen Käfig. Ein schiefer Buchstabe liegt mit dem Gesicht nach unten auf farblosem Filz. Das Gewichtsregal liegt im Osten, das ungedruckte Regal im Westen.")
 (EAST TO PW-WEIGHT-SHELF) (WEST TO PW-UNISSUED-SHELF)>

<ROOM PW-UNISSUED-SHELF (IN ROOMS) (DESC "Ungedrucktes Regal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwischen den Buchdeckeln liegt der meiste Staub. Ein unbeschrifteter Buchrücken trägt nicht einmal eine Jahreszahl. Der Satzkäfig liegt im Osten, das stille Register darunter.")
 (EAST TO PW-TYPESET-CAGE) (DOWN TO PW-QUIET-INDEX)>

<ROOM PW-QUIET-INDEX (IN ROOMS) (DESC "Stilles Register") (FLAGS RLANDBIT ONBIT)
 (LDESC "Papierlaschen rascheln im Dunkeln leise aneinander. Eine Registerkarte mit Fransen hat oben eine neue Kerbe. Das hohe Zeugenregal liegt im Süden, das Annahmegeländer im Südosten und das ungedruckte Regal darüber.")
 (UP TO PW-UNISSUED-SHELF) (SOUTH TO PW-HIGH-WITNESS-SHELF) (SE TO PW-INTAKE-RAIL)>

<ROOM PW-HIGH-WITNESS-SHELF (IN ROOMS) (DESC "Hohes Zeugenregal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Kiste wurde oberhalb der Augenhöhe an die ferne Wand geschoben. Ein Lesezeichen aus Kinderwolle hängt gerade weit genug herunter, um es zu erreichen. Das stille Register liegt im Norden, die Fußnotenpresse im Westen.")
 (NORTH TO PW-QUIET-INDEX) (WEST TO PW-FOOTNOTE-PRESS)>

<ROOM PW-FOOTNOTE-PRESS (IN ROOMS) (DESC "Fußnotenpresse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Druckplatte ist fast eine Handbreit kälter als der Tisch. Eine kleine Farbwalze liegt quer über einer Korkauflage. Das hohe Zeugenregal liegt im Osten, das Annahmegeländer im Norden und der Korrekturschlitz darüber.")
 (EAST TO PW-HIGH-WITNESS-SHELF) (UP TO PW-CORRECTION-SLOT) (NORTH TO PW-INTAKE-RAIL)>

<ROOM PW-CORRECTION-SLOT (IN ROOMS) (DESC "Korrekturschlitz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein schmaler Schlitz haucht kühle Luft auf die Handflächen der Menschen davor. Sein Messingverschluss ist halbmondförmig abgenutzt. Die Korrekturbank liegt im Westen, die Fußnotenpresse darunter.")
 (DOWN TO PW-FOOTNOTE-PRESS) (WEST TO PW-PROOF-BENCH)>

<ROOM PW-PROOF-BENCH (IN ROOMS) (DESC "Korrekturbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Sitzkante ist von einem Kamm aus Splittern durchzogen. Ein feuchtes Großblatt trocknet; in seiner Mitte bleiben zwei Zoll unbedruckt. Der Korrekturschlitz liegt im Osten, das Annahmegeländer im Nordosten.")
 (EAST TO PW-CORRECTION-SLOT) (NE TO PW-INTAKE-RAIL)>

; === QUIET AIR GROUNDS ===

<ROOM PW-HUSH-WALK (IN ROOMS) (DESC "Stiller Weg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Wollleine grenzt einen warmen Unterstand ab. Das Schlafgeländer liegt im Süden, die Teeküche im Norden, der Bogen im Osten und der Deckenplatz im Westen. Eine Leiter führt über die Leine. Die Wolkenmulde liegt darunter.")
 (SOUTH TO PW-SLEEPING-RAIL) (NORTH TO PW-SHELTER-KITCHENETTE) (EAST TO PW-CAESURA-ARCH) (WEST TO PW-WEST-BLANKET-STOP) (DOWN TO HOLLOW) (UP TO PW-THUMB-LADDER)>

<ROOM PW-SLEEPING-RAIL (IN ROOMS) (DESC "Schlafgeländer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Unterseite des Geländers ist von altem Dampf dunkel, doch oben ist es trocken. Ein flacher Lauschbecher daran hat einen doppelten Boden. Der stille Weg führt nach Norden, die Bettnische liegt im Osten.")
 (NORTH TO PW-HUSH-WALK) (EAST TO PW-COT-ALCOVE)>

<ROOM PW-COT-ALCOVE (IN ROOMS) (DESC "Bettnische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine ärmelgroße Gestalt sieht wie ein schlafender Mensch aus, bis sie sich im Wind dreht. In ein niedriges Geländer ist eine Deckenzählung gestickt. Das Schlafgeländer liegt im Westen, das Papierwettertheater darüber.")
 (WEST TO PW-SLEEPING-RAIL) (UP TO PW-PAPER-WEATHER-THEATER)>

<ROOM PW-PAPER-WEATHER-THEATER (IN ROOMS) (DESC "Papierwettertheater") (FLAGS RLANDBIT ONBIT)
 (LDESC "Schatten bewegen sich, wenn sich die Papierkulissen einrollen, nicht wenn die Sonne wandert. Unter einer Bühne ist eine winzige Trommel festgebunden. Der Schattenrahmen liegt im Westen, die Bettnische darunter.")
 (DOWN TO PW-COT-ALCOVE) (WEST TO PW-SHADE-FRAME)>

<ROOM PW-SHADE-FRAME (IN ROOMS) (DESC "Schattenrahmen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Blätter schicken ein Zittern über den Boden. Ein stilles Dach faltet sich an der eckigen Kante seines Rahmens zusammen. Das Papierwettertheater liegt im Osten, der leise Klopfplatz im Norden.")
 (EAST TO PW-PAPER-WEATHER-THEATER) (NORTH TO PW-SOFT-KNOCK-STOP)>

<ROOM PW-SOFT-KNOCK-STOP (IN ROOMS) (DESC "Leiser Klopfplatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Weg gibt unter einem feuchten Schritt ein wenig nach. Ein Korkklopfer hängt dort, wo ein großes Kind ihn erreichen kann. Der Weg verzweigt sich nach Süden zum Schattenrahmen und nach Osten zum Regenvorsprung.")
 (SOUTH TO PW-SHADE-FRAME) (EAST TO PW-RAIN-MANTEL)>

<ROOM PW-RAIN-MANTEL (IN ROOMS) (DESC "Regenvorsprung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kühle Luft fällt wie eine Flüssigkeit von einer überhängenden Platte. Ein trockener Spiegel spiegelt gerade nicht genug, um dein Gesicht zu zeigen. Der leise Klopfplatz liegt im Westen, der Pausenbogen darunter.")
 (WEST TO PW-SOFT-KNOCK-STOP) (DOWN TO PW-CAESURA-ARCH)>

<ROOM PW-CAESURA-ARCH (IN ROOMS) (DESC "Pausenbogen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine nasse Stufe ist durch einen weißen Kreidestrich von den übrigen getrennt. Eine Kreidemarke liegt gerade auf der trockenen Seite. Der Begegnungsplatz liegt im Norden, der stille Weg im Westen und der Regenvorsprung darüber.")
 (UP TO PW-RAIN-MANTEL) (NORTH TO PW-PAIRING-PLACE) (WEST TO PW-HUSH-WALK)>

<ROOM PW-PAIRING-PLACE (IN ROOMS) (DESC "Begegnungsplatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Auf dem Hügel quietscht etwas einmal und kommt zur Ruhe. Der Eichenschieber am Fenster lässt sich mit zwei Händen bewegen, nicht mit einer großen. Der Pausenbogen liegt im Süden, die Unterstandsküche im Westen.")
 (SOUTH TO PW-CAESURA-ARCH) (WEST TO PW-SHELTER-KITCHENETTE)>

<ROOM PW-SHELTER-KITCHENETTE (IN ROOMS) (DESC "Unterstandsküche") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Reihe leerer Haken fühlt sich an deinem Handgelenk warm an. Eine angeschlagene Teekanne schaukelt in einem kleinen rußdunklen Kreis. Der Begegnungsplatz liegt im Osten, die Einverständnistafel im Westen und der stille Weg im Süden.")
 (EAST TO PW-PAIRING-PLACE) (WEST TO PW-CONSENT-BOARD) (SOUTH TO PW-HUSH-WALK)>

<ROOM PW-CONSENT-BOARD (IN ROOMS) (DESC "Einverständnistafel") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei Wolkenzeichnungen sehen einander über eine Lücke hinweg an. Der grüne Namenspflock auf dem Sims hat kein zugewiesenes Loch. Die Unterstandsküche liegt im Osten, der westliche Deckenplatz im Süden.")
 (EAST TO PW-SHELTER-KITCHENETTE) (SOUTH TO PW-WEST-BLANKET-STOP)>

<ROOM PW-WEST-BLANKET-STOP (IN ROOMS) (DESC "Westlicher Deckenplatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Du spürst, wie sich Menschen im Gras bewegen, bevor du ihre Sitzplätze siehst. Eine geflickte Decke hat einen Ausschnitt für einen kleinen Baum. Die Einverständnistafel liegt im Norden, der stille Weg im Osten.")
 (NORTH TO PW-CONSENT-BOARD) (EAST TO PW-HUSH-WALK)>


;"Keep the additional rooms together before the fixture bank. Native TO exits and room GLOBAL properties have byte-sized targets."

; === LAUNDRY RINSE ===

<ROOM PW-RINSE-LANDING (IN ROOMS) (DESC "Spülabsatz") (FLAGS RLANDBIT ONBIT)
 (UP TO LAUNDRY) (WEST TO PW-SPAN-WALK) (NORTH TO PW-RINSE-TRAY) (ACTION PW-RINSE-LANDING-F)>

<ROOM PW-SPAN-WALK (IN ROOMS) (DESC "Ärmelweg") (FLAGS RLANDBIT ONBIT)
 (EAST TO PW-RINSE-LANDING) (NORTH TO PW-RINSE-TRAY) (ACTION PW-SPAN-WALK-F)>

<ROOM PW-RINSE-TRAY (IN ROOMS) (DESC "Zweitspülschale") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO PW-RINSE-LANDING) (WEST TO PW-SPAN-WALK) (ACTION PW-RINSE-TRAY-F)>

; === SHADE WALK ===

<ROOM PW-CUT-HEM (IN ROOMS) (DESC "Schlitzsaum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine nasse Fahne klopft gegen das Geländer. Die Schlitze im grauen Stoff lassen Luft hindurch, ohne dass er reißt. Im Westen steht der Wetterhahn auf seinem Steg. Der Spulenanleger liegt im Osten; eine Treppe führt nach Süden zur Nähstube.")
 (WEST TO VANE-DECK) (EAST TO PW-SPOOL-DOCK) (SOUTH TO PW-STITCH-ROOM)>

<ROOM PW-SPOOL-DOCK (IN ROOMS) (DESC "Spulenanleger") (FLAGS RLANDBIT ONBIT)
 (LDESC "Am Ende der Oberleitung hängt ein oranger Bremsstift. Der Schlitzsaum liegt im Westen, die Nähstube im Süden.")
 (WEST TO PW-CUT-HEM) (SOUTH TO PW-STITCH-ROOM) (IN PER PW-SHADE-BOARD)>

<ROOM PW-STITCH-ROOM (IN ROOMS) (DESC "Windnähstube") (FLAGS RLANDBIT ONBIT)
 (LDESC "Tansy fädelt graue Wolle über einem Schnittmusterkissen ein. Der Schlitzsaum liegt im Norden, der Anleger darüber. Der Schattenweg führt nach Osten, und eine Nahtbrücke überquert die warme Luft im Süden.")
 (NORTH TO PW-CUT-HEM) (UP TO PW-SPOOL-DOCK) (EAST TO PW-SHADOW-WALK) (SOUTH TO PW-SEAM-BRIDGE) (GLOBAL FORECAST)>

<ROOM PW-SHADOW-WALK (IN ROOMS) (DESC "Schattenweg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Dachziegel sind blass geworden, wo der Schatten jahrelang darübergeweht ist. Durch eine Lücke im Geländer siehst du die Schornsteine der Stadt. Die Nähstube liegt im Westen, der Glockenanleger im Osten; eine Leiter führt nach Norden zur Mittelhalterung.")
 (WEST TO PW-STITCH-ROOM) (EAST TO PW-BELL-DOCK) (NORTH TO PW-HALFWAY-BRACKET)>

<ROOM PW-BELL-DOCK (IN ROOMS) (DESC "Glockenanleger") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier biegt die Oberleitung um eine Glocke ohne Klöppel. Der Schattenwagen bringt sie zum Klingen, wenn seine Räder diese Seite erreichen. Zu Fuß geht es nach Westen über den Schattenweg zurück. Du kannst einsteigen, wenn der Wagen hier hält.")
 (WEST TO PW-SHADOW-WALK) (IN PER PW-SHADE-BOARD)>

<ROOM PW-HALFWAY-BRACKET (IN ROOMS) (DESC "Mittelhalterung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei dicke Filzbacken warten unter der Mitte der Leitung. Eine Senke in der Schiene bietet einem langsamen Wagen einen Halteplatz. Du kannst einsteigen, wenn der Schattenwagen neben dir hält, oder nach Süden zum Schattenweg zurücksteigen.")
 (SOUTH TO PW-SHADOW-WALK) (IN PER PW-SHADE-BOARD)>

<ROOM PW-SHADE-CABIN (IN ROOMS) (DESC "Fahrender Schatten") (FLAGS RLANDBIT ONBIT)
 (OUT PER PW-SHADE-EXIT) (ACTION PW-SHADE-CABIN-F)>

; === LISTENING CORNER ===

<ROOM PW-THUMB-LADDER (IN ROOMS) (DESC "Daumenleiter") (FLAGS RLANDBIT ONBIT)
 (LDESC "Daumenabdrücke haben die Seiten der Sprossen abgenutzt. Unten liegt die Wollleine still über dem stillen Weg. Die Bretter führen nach Osten zur Handschuhbank; ein Teppich alter Socken verläuft nach Norden zum Stopfregal.")
 (DOWN TO PW-HUSH-WALK) (EAST TO PW-GLOVE-BENCH) (NORTH TO PW-DARNING-SHELF)>

<ROOM PW-GLOVE-BENCH (IN ROOMS) (DESC "Handschuhbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Neri flickt Fausthandschuhdaumen an einer niedrigen Bank. Neben ihrem Ellenbogen steht ein flacher Daumenbecher. Im Westen ist die Leiter. Ein krummes Sprachrohr ragt im Osten durch den Wollvorhang.")
 (WEST TO PW-THUMB-LADDER) (EAST TO PW-LISTEN-POCKET) (GLOBAL PAUSE)>

<ROOM PW-LISTEN-POCKET (IN ROOMS) (DESC "Lauschwinkel") (FLAGS RLANDBIT ONBIT)
 (LDESC "Du bist nah genug am Vorhang, um jeden losen Stich zu sehen. Ein krummes Sprachrohr öffnet sich auf Ohrhöhe; sein anderes Ende biegt sich zum Schornstein. Im Westen geht es zurück zu Neri, im Norden zum anderen Ende des Rohrs.")
 (WEST TO PW-GLOVE-BENCH) (NORTH TO PW-CHIMNEY-EAR)>

<ROOM PW-CHIMNEY-EAR (IN ROOMS) (DESC "Schornsteinohr") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hinter dem Schornstein endet das Sprachrohr an einem gespaltenen Schornsteindraht. Hier könnte ein winziger Becher stehen, ohne die Öffnung zu verdecken. Der Lauschwinkel liegt im Süden; im Westen führen Regale unter die Traufe zurück.")
 (SOUTH TO PW-LISTEN-POCKET) (WEST TO PW-DARNING-SHELF)>

<ROOM PW-DARNING-SHELF (IN ROOMS) (DESC "Stopfregal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Alte Socken dienen hier als Regalbezüge. Vor dem dunklen Handlauf rollt sich eine Filznaht dort auf, wo einst ein Daumen daran zog. Der Schornstein liegt im Osten, die Leiter im Süden.")
 (EAST TO PW-CHIMNEY-EAR) (SOUTH TO PW-THUMB-LADDER)>

; === KITE RACK ===

<ROOM PW-KITE-LEDGE (IN ROOMS) (DESC "Drachensims") (FLAGS RLANDBIT ONBIT)
 (WEST TO PW-KITE-LOFT) (EAST TO PW-HOOK-RAILING) (NORTH TO PW-BREAD-TIN-ROOF) (DOWN TO PW-RAFTER-RUN)
 (ACTION PW-KITE-LEDGE-F)>

<ROOM PW-HOOK-RAILING (IN ROOMS) (DESC "Hakengeländer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Von dieser Seite des Sims ist das Eisenwerk niedrig genug, um es zu erreichen. Die Leine fällt nach Osten zu einer Blechflöte ab. Hinter dir liegt im Westen der Drachensims.")
 (WEST TO PW-KITE-LEDGE) (EAST TO PW-TIN-FLUTE)>

<ROOM PW-BREAD-TIN-ROOF (IN ROOMS) (DESC "Brotdosendach") (FLAGS RLANDBIT ONBIT)
 (LDESC "Moss stellt winzige Fensterläden auf einer Brotdose zum Trocknen auf. Sie klopfen im Wind eine ungleichmäßige Melodie. Der Drachensims liegt im Süden, die Sattelecke im Osten.")
 (SOUTH TO PW-KITE-LEDGE) (EAST TO PW-SADDLE-CORNER) (GLOBAL FORECAST)>

<ROOM PW-SADDLE-CORNER (IN ROOMS) (DESC "Sattelecke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wo zwei Ziegelreihen zusammentreffen, kann ein angelehntes Brett die Leine hinunter zu den Sparren versperren. Das Brotdosendach liegt im Westen, die Blechflöte im Süden.")
 (WEST TO PW-BREAD-TIN-ROOF) (SOUTH TO PW-TIN-FLUTE)>

<ROOM PW-TIN-FLUTE (IN ROOMS) (DESC "Blechflöte") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Gestellleine läuft über einen Schlitz im Schornsteinblech, wo sie durch ein Gitter sichtbar, aber nicht erreichbar ist. Im Westen liegt das niedrige Geländer, im Norden der Sattel und im Süden die Fangbank.")
 (WEST TO PW-HOOK-RAILING) (NORTH TO PW-SADDLE-CORNER) (SOUTH TO PW-CATCH-BENCH)>

<ROOM PW-CATCH-BENCH (IN ROOMS) (DESC "Fangbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Über der Bank hängt eine durchhängende Lampenschlinge. Eine Steinkante lenkt größere Dinge zu den Sparren. Die Blechflöte liegt im Norden, der Weg führt im Westen unter dem Gestell hindurch.")
 (NORTH TO PW-TIN-FLUTE) (WEST TO PW-RAFTER-RUN)>

<ROOM PW-RAFTER-RUN (IN ROOMS) (DESC "Sparrengang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Leiter hängt vom Drachenboden über einem ungestrichenen Sparren. Sie erreicht den Boden nur, wenn jemand das orange Zaumseil offen hält. Eine niedrige Treppe im Norden erreicht den freien Sims; die Lampenschlinge liegt im Osten.")
 (NORTH TO PW-KITE-LEDGE) (EAST TO PW-CATCH-BENCH) (UP PER PW-BRIDLE-UP) (GLOBAL PW-RACK-LADDER)>

; === CURL’S GARDEN ===

<ROOM PW-POTLIP (IN ROOMS) (DESC "Topfrand") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Blumentöpfe stehen hier auf Ziegeln. Am Rand kannst du nach Osten zum Kieselregal oder nach Westen unter die Wurzeln gehen. Der Samenschuppen liegt im Süden.")
 (SOUTH TO SHED) (EAST TO PW-PEBBLE-SHELF) (WEST TO PW-PAPER-ROOT-DEN)>

<ROOM PW-PEBBLE-SHELF (IN ROOMS) (DESC "Kieselregal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kiesel bedecken kaum die Lücke zwischen den Töpfen. Ein Brett führt nach Norden zu den Samenschalen. Der Topfrand liegt im Westen, die Rinnenquerung im Süden.")
 (WEST TO PW-POTLIP) (NORTH TO PW-SEED-COAT-TABLE) (SOUTH TO PW-GUTTER-CROSSING)>

<ROOM PW-SEED-COAT-TABLE (IN ROOMS) (DESC "Samenschalentisch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jemand hat die Hüllen vom Pflanzen in einem Samensieb zurückgelassen. Das Brett zurück zum Kieselregal liegt im Süden; eine Bohnenfadenleine führt nach Westen.")
 (SOUTH TO PW-PEBBLE-SHELF) (WEST TO PW-BEAN-SCREEN-ROOM)>

<ROOM PW-PAPER-ROOT-DEN (IN ROOMS) (DESC "Papierwurzelbau") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter den Töpfen hat sich eine alte Samentüte aus Papier zu einem Dach gerollt. Von oben würde dich hier niemand sehen. Stufen führen nach Osten zum Topfrand und nach Norden zu einem Bohnenfadenschirm.")
 (EAST TO PW-POTLIP) (NORTH TO PW-BEAN-SCREEN-ROOM)>

<ROOM PW-BEAN-SCREEN-ROOM (IN ROOMS) (DESC "Bohnenfadenschirm") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein klappbarer Bohnenfadenschirm kann eine kleine Futterschale beschatten. Der Samentisch liegt im Osten, der Papierwurzelbau im Süden.")
 (EAST TO PW-SEED-COAT-TABLE) (SOUTH TO PW-PAPER-ROOT-DEN) (ACTION PW-BEAN-SCREEN-ROOM-F)>

<ROOM PW-GUTTER-CROSSING (IN ROOMS) (DESC "Rinnenquerung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein langer Trittstein hält deine Füße von den Wurzeln entlang des flachen Wasserlaufs fern. Der Garten liegt im Süden, das Kieselregal im Norden.")
 (SOUTH TO GARDEN) (NORTH TO PW-PEBBLE-SHELF)>


; === THE BREATH LOFT ===

<ROOM PW-WARM-STEP (IN ROOMS) (DESC "Warme Stufe") (FLAGS RLANDBIT ONBIT)
 (NORTH TO PW-CINDER-VESTIBULE) (EAST TO PW-BELLOWS-LANDING) (WEST TO PW-DOUGH-NOOK)
 (ACTION PW-WARM-STEP-F)>

<ROOM PW-BELLOWS-LANDING (IN ROOMS) (DESC "Blasebalgabsatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein weißer Blasebalg hängt unter einem Stapel warmer Ofensteine. Daran zu ziehen würde die Luft bewegen, nicht das Feuer. Die warme Treppe liegt im Westen, der Regler im Norden.")
 (WEST TO PW-WARM-STEP) (NORTH TO PW-AIR-DIAL)>

<ROOM PW-DOUGH-NOOK (IN ROOMS) (DESC "Teignische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein abgedecktes Stück Teig wartet auf einer Gehplatte. Es soll aufgehen, bevor jemand es wieder in den Ofen schiebt. Die warme Treppe liegt im Osten; ein Weg unter der Luftleitung führt nach Norden.")
 (EAST TO PW-WARM-STEP) (NORTH TO PW-COLD-CRAWL)>

<ROOM PW-COLD-CRAWL (IN ROOMS) (DESC "Kalter Kriechgang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Tonrohre biegen sich tief über einen schmalen Zweig zum Teig und einen breiten zum Segel. Die Nische liegt im Süden, der Regler im Osten. Eine niedrige Öffnung im Norden führt zum Stoffboden.")
 (SOUTH TO PW-DOUGH-NOOK) (EAST TO PW-AIR-DIAL) (NORTH TO PW-CLOTH-LOFT)>

<ROOM PW-AIR-DIAL (IN ROOMS) (DESC "Luftregler") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine gegabelte Messingklappe leitet warme Luft durch das jeweils offene Tonrohr. Vom Absatz aus siehst du den Abzweig zum Teig und den zum Stoffboden. Stufen führen nach Süden zum Blasebalg, nach Westen unter die Rohre und nach Norden zum Boden.")
 (SOUTH TO PW-BELLOWS-LANDING) (WEST TO PW-COLD-CRAWL) (NORTH TO PW-CLOTH-LOFT)>

<ROOM PW-CLOTH-LOFT (IN ROOMS) (DESC "Stoffboden") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein feuchtes Segelfutter hängt über einem offenen Rahmen. Der hohe Fensterladen lässt Feuchtigkeit entweichen, ohne den Stoff fortzutragen. Der Regler liegt im Süden, der niedrige Kriechgang im Westen und die Nahtbrücke im Norden.")
 (SOUTH TO PW-AIR-DIAL) (WEST TO PW-COLD-CRAWL) (NORTH TO PW-SEAM-BRIDGE)>

<ROOM PW-SEAM-BRIDGE (IN ROOMS) (DESC "Nahtbrücke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Brücke besteht aus Stichen, die zwischen Brettern festgenagelt sind. Ihr nördliches Ende führt zu Tansys Nähstube, das südliche zu ihrem Trockenboden. Du hörst Pips Küche deutlich genug, um zu erkennen, wann er eine Schüssel abstellt.")
 (NORTH TO PW-STITCH-ROOM) (SOUTH TO PW-CLOTH-LOFT)>

; === FIXTURES: BUREAU FIELD ROUTES ===

; === ROOF DISPATCH FIXTURES ===

;"A shared rack ladder needs an early object ID for both rooms’ GLOBAL properties."
<OBJECT PW-RACK-LADDER (IN LOCAL-GLOBALS) (DESC "Gestellleiter")
 (SYNONYM LADDER RUNGS GESTELLLEITER LEITER) 
 (FLAGS CLIMBBIT NDESCBIT) (ACTION PW-RACK-LADDER-F)>

<OBJECT PW-TIN-PENNANT (IN PW-GUTTER-CROWN) (DESC "Blechwimpel")
 (SYNONYM FLAG PENNANT STREAMER BLECHWIMPEL WIMPEL) (ADJECTIVE BLECH)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-TIN-PENNANT-F)>

<OBJECT PW-ROOF-SPYGLASS (IN PW-EAVES-OBSERVATORY) (DESC "Dachfernrohr")
 (SYNONYM SCOPE SPYGLASS TELESCOPE DACHFERNROHR FERNROHR) 
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-ROOF-SPYGLASS-F)>

<OBJECT PW-WICKER-POUCH (IN PW-PIGEON-POST) (DESC "Weidenbeutel")
 (SYNONYM BAG POUCH SATCHEL WEIDENBEUTEL BEUTEL) 
 (FLAGS NDESCBIT) (INTERACTIONS "search") (ACTION PW-WICKER-POUCH-F)>

<OBJECT PW-COPPER-DISH (IN PW-ECHO-CORNICE) (DESC "Kupferschale")
 (SYNONYM BOWL DISH EAR KUPFERSCHALE SCHALE) (ADJECTIVE KUPFER)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION PW-COPPER-DISH-F)>

<OBJECT PW-DOUBLE-POINTER (IN PW-VANE-NEEDLEHOUSE) (DESC "Doppelzeiger")
 (SYNONYM MARKER POINTER DOPPELZEIGER ZEIGER) 
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-DOUBLE-POINTER-F)>

<OBJECT PW-WOODEN-WEDGE (IN PW-SKYLIGHT-TURN) (DESC "Holzkeil")
 (SYNONYM CHOCK SHIM WEDGE HOLZKEIL KEIL) (ADJECTIVE HOLZ)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION PW-WOODEN-WEDGE-F)>

<OBJECT PW-ORANGE-BRIDLE (IN PW-KITE-LOFT) (DESC "oranges Zaumseil")
 (SYNONYM BRIDLE HARNESS LOOP ZAUMSEIL SEIL) (ADJECTIVE ORANGE ORANGES)
 (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT) (CAPACITY 12) (INTERACTIONS "pull") (ACTION PW-ORANGE-BRIDLE-F)>

<OBJECT PW-GREEN-STAMP (IN PW-ROOF-SIGNAL-DESK) (DESC "grüner Stempel")
 (SYNONYM SEAL STAMP STEMPEL SIEGEL) (ADJECTIVE GRÜN GRUEN GRÜNER GRUENER)
 (FLAGS NDESCBIT) (INTERACTIONS "press") (ACTION PW-GREEN-STAMP-F)>

<OBJECT PW-LEAD-SILL (IN PW-GULL-STEP) (DESC "Bleischwelle")
 (SYNONYM LEDGE SILL THRESHOLD BLEISCHWELLE SCHWELLE) (ADJECTIVE BLEI)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION PW-LEAD-SILL-F)>

<OBJECT PW-BLACK-LINK (IN PW-QUIET-SERVICE-WALK) (DESC "schwarzes Kettenglied")
 (SYNONYM CHAIN LINK RING KETTENGLIED GLIED) (ADJECTIVE SCHWARZ SCHWARZES)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION PW-BLACK-LINK-F)>

<OBJECT PW-REED-MAT (IN PW-SWALLOW-LANDING) (DESC "Schilfmatte")
 (SYNONYM MAT PAD RUG SCHILFMATTE MATTE) 
 (FLAGS NDESCBIT) (INTERACTIONS "move") (ACTION PW-REED-MAT-F)>

<OBJECT PW-FELT-STOP (IN PW-APRON-SHELF) (DESC "Filzanschlag")
 (SYNONYM BUFFER CUSHION STOP FILZANSCHLAG ANSCHLAG) 
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION PW-FELT-STOP-F)>

; === DOWNSTREAM GARDENS FIXTURES ===

<OBJECT PW-CRACKED-SAUCER (IN PW-SILL-OF-TWELVE-SAUCERS) (DESC "gesprungene Untertasse")
 (SYNONYM BOWL DISH PLATE SAUCER UNTERTASSE TASSE) (ADJECTIVE GESPRUNGEN GESPRUNGENE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn,search,push") (ACTION PW-CRACKED-SAUCER-F)>

<OBJECT PW-KNOTTED-GRIP (IN PW-DOWNPOUR-STAIR) (DESC "geknoteter Griff")
 (SYNONYM CORD GRIP ROPE GRIFF) (ADJECTIVE GEKNOTET GEKNOTETER)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION PW-KNOTTED-GRIP-F)>

<OBJECT PW-WHITE-DIPSTICK (IN PW-ROOT-MEASURE) (DESC "weißer Messstab")
 (SYNONYM DIPSTICK GAUGE RULE MESSSTAB STAB) (ADJECTIVE WEISS WEISSER WEIßER)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION PW-WHITE-DIPSTICK-F)>

<OBJECT PW-WOODEN-FLOAT (IN PW-LICHEN-DOCK) (DESC "Holzschwimmer")
 (SYNONYM BUOY CORK FLOAT HOLZSCHWIMMER SCHWIMMER) (ADJECTIVE HOLZ)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION PW-WOODEN-FLOAT-F)>

<OBJECT PW-COPPER-DIVERTER (IN PW-RUNNEL-FORK) (DESC "Kupferverteiler")
 (SYNONYM BAFFLE DIVERTER SCOOP KUPFERVERTEILER VERTEILER) (ADJECTIVE KUPFER)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-COPPER-DIVERTER-F)>

<OBJECT PW-SHARD-FOOTBRIDGE (IN PW-SLUG-VERGE) (DESC "Scherbensteg")
 (SYNONYM BRIDGE FOOTBRIDGE TILE SCHERBENSTEG STEG) 
 (FLAGS NDESCBIT) (INTERACTIONS "touch,cross") (ACTION PW-SHARD-FOOTBRIDGE-F)>

<OBJECT PW-REED-SNORKEL (IN PW-BURROW-LOOKOUT) (DESC "Schilfschnorchel")
 (SYNONYM PIPE SNORKEL TUBE SCHILFSCHNORCHEL SCHNORCHEL) 
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION PW-REED-SNORKEL-F)>

<OBJECT PW-UNGLAZED-CUP (IN PW-DROPLET-KILN) (DESC "unglasierter Becher")
 (SYNONYM CUP JAR BECHER) (ADJECTIVE UNGLASIERT UNGLASIERTER)
 (FLAGS NDESCBIT) (INTERACTIONS "smell") (ACTION PW-UNGLAZED-CUP-F)>

<OBJECT PW-SPIDER-LADDER (IN PW-WEB-TOLL) (DESC "Spinnenleiter")
 (SYNONYM LADDER RUNGS WEB SPINNENLEITER LEITER) 
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION PW-SPIDER-LADDER-F)>

<OBJECT PW-CARVED-DIVIDER (IN PW-FLOOD-TABLE) (DESC "geschnitzte Trennwand")
 (SYNONYM BANK DAM DIVIDER TRENNWAND) (ADJECTIVE GESCHNITZT GESCHNITZTE)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION PW-CARVED-DIVIDER-F)>

<OBJECT PW-TIN-NOTICE (IN PW-BEND-NOTICE) (DESC "Blechschild")
 (SYNONYM BOARD NOTICE PLACARD SIGN BLECHSCHILD SCHILD) (ADJECTIVE BLECH)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "raise,read") (ACTION PW-TIN-NOTICE-F)>

<OBJECT PW-TINY-RESERVOIR (IN PW-SUNDEW-BASIN) (DESC "winziger Wasserspeicher")
 (SYNONYM BARREL RESERVOIR TANK WASSERSPEICHER SPEICHER) (ADJECTIVE WINZIG WINZIGER)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION PW-TINY-RESERVOIR-F)>

; === STEAM WORKS FIXTURES ===

<OBJECT PW-ASH-POKER (IN PW-CINDER-VESTIBULE) (DESC "Schürhaken")
 (SYNONYM IRON POKER ROD SCHÜRHAKEN SCHUERHAKEN HAKEN) 
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION PW-ASH-POKER-F)>

<OBJECT PW-OILED-WHEEL (IN PW-DOUGH-RAMP) (DESC "geöltes Rad")
 (SYNONYM CASTER ROLLER WHEEL RAD) (ADJECTIVE GEÖLT GEOELT GEÖLTES GEOELTES)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-OILED-WHEEL-F)>

<OBJECT PW-COOLING-PLATE (IN PW-LOAF-LABORATORY) (DESC "Kühlplatte")
 (SYNONYM PLAQUE PLATE TRAY KÜHLPLATTE KUEHLPLATTE PLATTE) 
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION PW-COOLING-PLATE-F)>

<OBJECT PW-BRONZE-VALVE (IN PW-FLUE-FORK) (DESC "Bronzeventil")
 (SYNONYM LEVER STOPCOCK VALVE BRONZEVENTIL VENTIL) (ADJECTIVE BRONZE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-BRONZE-VALVE-F)>

<OBJECT PW-LINEN-CURTAIN (IN PW-BUTTER-SHELTER) (DESC "Leinenvorhang")
 (SYNONYM CURTAIN DRAPE SCREEN LEINENVORHANG VORHANG) 
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION PW-LINEN-CURTAIN-F)>

<OBJECT PW-GLASS-BOB (IN PW-STEAM-BALANCE) (DESC "Glaskörper")
 (SYNONYM BOB PLUMB WEIGHT GLASKÖRPER GLASKOERPER KÖRPER KOERPER) (ADJECTIVE GLAS)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-GLASS-BOB-F)>

<OBJECT PW-WIRE-SIEVE (IN PW-CRUMB-CHUTE) (DESC "Drahtsieb")
 (SYNONYM MESH SIEVE STRAINER DRAHTSIEB SIEB) 
 (FLAGS NDESCBIT) (INTERACTIONS "move") (ACTION PW-WIRE-SIEVE-F)>

<OBJECT PW-RUBBER-GASKET (IN PW-PROOFING-GALLERY) (DESC "Gummidichtung")
 (SYNONYM GASKET SEAL WASHER GUMMIDICHTUNG DICHTUNG) 
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION PW-RUBBER-GASKET-F)>

<OBJECT PW-NOTCHED-PADDLE (IN PW-KNEADING-LEDGE) (DESC "eingekerbtes Schaufelbrett")
 (SYNONYM BLADE PADDLE SPATULA SCHAUFELBRETT BRETT) (ADJECTIVE EINGEKERBT EINGEKERBTES)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION PW-NOTCHED-PADDLE-F)>

<OBJECT PW-SILVER-COIL-FIXTURE (IN PW-SILVER-COIL) (DESC "Silberspirale")
 (SYNONYM COIL HELIX SPRING SILBERSPIRALE SPIRALE) (ADJECTIVE SILBER)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION PW-SILVER-COIL-FIXTURE-F)>

<OBJECT PW-STRIPED-OVEN-DOOR (IN PW-TEST-OVEN) (DESC "gestreifte Ofentür")
 (SYNONYM DOOR HATCH OVEN OFENTÜR OFENTUER TÜR TUER) (ADJECTIVE GESTREIFT GESTREIFTE)
 (FLAGS NDESCBIT DOORBIT) (INTERACTIONS "open") (ACTION PW-STRIPED-OVEN-DOOR-F)>

<OBJECT PW-WOODEN-CUP (IN PW-KETTLE-LISTENING-STOP) (DESC "Holzbecher")
 (SYNONYM CUP MUG VESSEL HOLZBECHER BECHER) (ADJECTIVE HOLZ)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION PW-WOODEN-CUP-F)>

; === WRONG FORECASTS ARCHIVE FIXTURES ===

<OBJECT PW-FOLDED-INTAKE-FORM (IN PW-INTAKE-RAIL) (DESC "gefaltetes Annahmeformular")
 (SYNONYM FORM SHEET ANNAHMEFORMULAR FORMULAR) (ADJECTIVE GEFALTET GEFALTETES)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION PW-FOLDED-INTAKE-FORM-F)>

<OBJECT PW-UNMAILED-TRAY-FIXTURE (IN PW-UNMAILED-TRAY) (DESC "Ablage unversandter Schreiben")
 (SYNONYM BASKET SORTER TRAY ABLAGE SCHALE) 
 (FLAGS NDESCBIT) (INTERACTIONS "search") (ACTION PW-UNMAILED-TRAY-FIXTURE-F)>

<OBJECT PW-WAX-CARBON-SHEET (IN PW-CARBON-STAIR) (DESC "Wachsdurchschlag")
 (SYNONYM CARBON PAGE SHEET WACHSDURCHSCHLAG DURCHSCHLAG) 
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION PW-WAX-CARBON-SHEET-F)>

<OBJECT PW-FROSTED-VIEWING-PANE (IN PW-WATERMARK-WELL) (DESC "matte Sichtscheibe")
 (SYNONYM GLASS PANE SCREEN SICHTSCHEIBE SCHEIBE) (ADJECTIVE MATT MATTE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-FROSTED-VIEWING-PANE-F)>

<OBJECT PW-CLAY-PAPERWEIGHT (IN PW-WEIGHT-SHELF) (DESC "Briefbeschwerer aus Ton")
 (SYNONYM PAPERWEIGHT WEIGHT BRIEFBESCHWERER) (ADJECTIVE TON)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION PW-CLAY-PAPERWEIGHT-F)>

<OBJECT PW-CROOKED-LETTER (IN PW-TYPESET-CAGE) (DESC "schiefer Buchstabe")
 (SYNONYM LETTER SORT TYPE BUCHSTABE) (ADJECTIVE SCHIEF SCHIEFER)
 (FLAGS NDESCBIT) (INTERACTIONS "press") (ACTION PW-CROOKED-LETTER-F)>

<OBJECT PW-BLANK-SPINE (IN PW-UNISSUED-SHELF) (DESC "unbeschrifteter Buchrücken")
 (SYNONYM BINDER LEDGER SPINE BUCHRÜCKEN BUCHRUECKEN RÜCKEN RUECKEN) (ADJECTIVE UNBESCHRIFTET UNBESCHRIFTETER)
 (FLAGS NDESCBIT DOORBIT) (INTERACTIONS "open") (ACTION PW-BLANK-SPINE-F)>

<OBJECT PW-FRINGE-INDEX-CARD (IN PW-QUIET-INDEX) (DESC "Registerkarte mit Fransen")
 (SYNONYM CARD INDEX TAB REGISTERKARTE KARTE FRANSEN) 
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION PW-FRINGE-INDEX-CARD-F)>

<OBJECT PW-WOOL-BOOKMARK (IN PW-HIGH-WITNESS-SHELF) (DESC "Lesezeichen aus Wolle")
 (SYNONYM BOOKMARK RIBBON TASSEL LESEZEICHEN) (ADJECTIVE WOLLE)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION PW-WOOL-BOOKMARK-F)>

<OBJECT PW-INK-ROLLER (IN PW-FOOTNOTE-PRESS) (DESC "Farbwalze")
 (SYNONYM BRAYER CYLINDER ROLLER FARBWALZE WALZE) 
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-INK-ROLLER-F)>

<OBJECT PW-BRASS-CATCH (IN PW-CORRECTION-SLOT) (DESC "Messingverschluss")
 (SYNONYM CATCH LATCH SLOT MESSINGVERSCHLUSS VERSCHLUSS) (ADJECTIVE MESSING)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION PW-BRASS-CATCH-F)>

<OBJECT PW-DAMP-BROADSHEET (IN PW-PROOF-BENCH) (DESC "feuchtes Großblatt")
 (SYNONYM BROADSHEET NEWSPAPER PRINT GROSSBLATT BLATT GROßBLATT) (ADJECTIVE FEUCHT FEUCHTES)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION PW-DAMP-BROADSHEET-F)>

; === QUIET AIR GROUNDS FIXTURES ===

<OBJECT PW-WOOL-LINE (IN PW-HUSH-WALK) (DESC "Wollleine")
 (SYNONYM BARRIER CORD LINE WOLLLEINE LEINE) 
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION PW-WOOL-LINE-F)>

<OBJECT PW-SHALLOW-HUSH-CUP (IN PW-SLEEPING-RAIL) (DESC "flacher Lauschbecher")
 (SYNONYM CUP SAUCER LAUSCHBECHER BECHER) (ADJECTIVE FLACH FLACHER)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION PW-SHALLOW-HUSH-CUP-F)>

<OBJECT PW-QUILT-TALLY (IN PW-COT-ALCOVE) (DESC "Deckenzählung")
 (SYNONYM PATCH QUILT TALLY DECKENZÄHLUNG DECKENZAEHLUNG ZÄHLUNG ZAEHLUNG) 
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION PW-QUILT-TALLY-F)>

<OBJECT PW-MINIATURE-DRUM (IN PW-PAPER-WEATHER-THEATER) (DESC "winzige Trommel")
 (SYNONYM DRUM HIDE TROMMEL) (ADJECTIVE WINZIG WINZIGE)
 (FLAGS NDESCBIT) (INTERACTIONS "knock") (ACTION PW-MINIATURE-DRUM-F)>

<OBJECT PW-QUIET-CANOPY (IN PW-SHADE-FRAME) (DESC "stilles Schutzdach")
 (SYNONYM AWNING CANOPY SHADE SCHUTZDACH DACH) (ADJECTIVE STILL STILLES)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION PW-QUIET-CANOPY-F)>

<OBJECT PW-CORK-KNOCKER (IN PW-SOFT-KNOCK-STOP) (DESC "Korkklopfer")
 (SYNONYM KNOCKER STRIKER KORKKLOPFER KLOPFER) (ADJECTIVE KORK)
 (FLAGS NDESCBIT) (INTERACTIONS "knock") (ACTION PW-CORK-KNOCKER-F)>

<OBJECT PW-DRY-MIRROR (IN PW-RAIN-MANTEL) (DESC "trockener Spiegel")
 (SYNONYM MIRROR REFLECTOR SPIEGEL) (ADJECTIVE TROCKEN TROCKENER)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION PW-DRY-MIRROR-F)>

<OBJECT PW-CHALK-MARK (IN PW-CAESURA-ARCH) (DESC "Kreidemarke")
 (SYNONYM MARK PAUSE STRIPE KREIDEMARKE MARKE) (ADJECTIVE KREIDE)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION PW-CHALK-MARK-F)>

<OBJECT PW-OAK-SLIDER (IN PW-PAIRING-PLACE) (DESC "Eichenschieber")
 (SYNONYM SHUTTER SLIDER EICHENSCHIEBER SCHIEBER) 
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION PW-OAK-SLIDER-F)>

<OBJECT PW-CHIPPED-TEAPOT (IN PW-SHELTER-KITCHENETTE) (DESC "angeschlagene Teekanne")
 (SYNONYM KETTLE POT TEAPOT TEEKANNE KANNE) (ADJECTIVE ANGESCHLAGEN ANGESCHLAGENE)
 (FLAGS NDESCBIT) (INTERACTIONS "smell") (ACTION PW-CHIPPED-TEAPOT-F)>

<OBJECT PW-GREEN-NAME-PEG (IN PW-CONSENT-BOARD) (DESC "grüner Namenspflock")
 (SYNONYM PEG PIN NAMENSPFLOCK PFLOCK) (ADJECTIVE GRÜN GRUEN GRÜNER GRUENER)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION PW-GREEN-NAME-PEG-F)>

<OBJECT PW-PATCHED-BLANKET (IN PW-WEST-BLANKET-STOP) (DESC "geflickte Decke")
 (SYNONYM BLANKET COVER THROW DECKE) (ADJECTIVE GEFLICKT GEFLICKTE)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION PW-PATCHED-BLANKET-F)>

; === LAUNDRY RINSE FIXTURES ===

<OBJECT PW-RINSE-MAT (IN PW-RINSE-LANDING) (DESC "gestreifte Spülmatte")
 (SYNONYM MAT RUG SPÜLMATTE SPUELMATTE MATTE) (ADJECTIVE GESTREIFT GESTREIFTE)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 20)
 (INTERACTIONS "look under,look on,walk across") (ACTION PW-RINSE-MAT-F)>

<OBJECT PW-MAT-UNDERSIDE (IN PW-RINSE-LANDING) (DESC "Unterseite") (SYNONYM UNDERSIDE UNTERSEITE)
 (FLAGS INVISIBLE NDESCBIT CONTBIT OPENBIT)>

<OBJECT PW-CORNER-TILE (IN PW-MAT-UNDERSIDE) (DESC "eingekerbter Eckziegel")
 (SYNONYM TILE WEIGHT STONE ECKZIEGEL ZIEGEL) (ADJECTIVE EINGEKERBT EINGEKERBTER)
 (FLAGS TAKEBIT INVISIBLE) (INTERACTIONS "PUT-ON:PW-RINSE-MAT;PUT-UNDER:PW-RINSE-MAT") (ACTION PW-CORNER-TILE-F)>

<OBJECT PW-SLEEVE-WIRE (IN PW-SPAN-WALK) (DESC "abschüssiger Ärmeldraht")
 (SYNONYM WIRE RUNNEL ÄRMELDRAHT AERMELDRAHT DRAHT) (ADJECTIVE ABSCHÜSSIG ABSCHUESSIG ABSCHÜSSIGER ABSCHUESSIGER)
 (FLAGS NDESCBIT) (INTERACTIONS "touch,listen") (ACTION PW-SLEEVE-WIRE-F)>

<OBJECT PW-SECOND-TRAY (IN PW-RINSE-TRAY) (DESC "flache Spülschale")
 (SYNONYM TRAY PAN SPÜLSCHALE SPUELSCHALE SCHALE) (ADJECTIVE FLACH FLACHE)
 (FLAGS NDESCBIT) (INTERACTIONS "search,listen") (ACTION PW-SECOND-TRAY-F)>

<OBJECT PW-LINEN-TAG (IN PW-RINSE-TRAY) (DESC "besticktes Leinenetikett")
 (SYNONYM TAG LABEL LEINENETIKETT ETIKETT) (ADJECTIVE BESTICKT BESTICKTES)
 (FLAGS NDESCBIT) (INTERACTIONS "read,touch") (ACTION PW-LINEN-TAG-F)>

; === SHADE WALK FIXTURES ===

<OBJECT PW-HEM-FLAG (IN PW-CUT-HEM) (DESC "geschlitzte Windfahne")
 (SYNONYM FLAG PENNANT WINDFAHNE FAHNE) (ADJECTIVE GESCHLITZT GESCHLITZTE) (FLAGS NDESCBIT) (ACTION PW-HEM-FLAG-F)>

<OBJECT PW-BRAKE-SPOOL (IN PW-SPOOL-DOCK) (DESC "hölzerne Bremsspule")
 (SYNONYM SPOOL DRUM SPULE) (ADJECTIVE HÖLZERN HÖLZERNE) (FLAGS NDESCBIT) (ACTION PW-BRAKE-SPOOL-F)>

<OBJECT PW-BRAKE-PEG (IN PW-SPOOL-DOCK) (DESC "oranger Bremsstift")
 (SYNONYM PEG HANDLE STIFT) (ADJECTIVE ORANGE ORANGER) (FLAGS NDESCBIT) (ACTION PW-BRAKE-PEG-F)>

<OBJECT PW-TANSY (IN PW-STITCH-ROOM) (DESC "Tansy, die Schneiderin")
 (SYNONYM TANSY MENDER SCHNEIDERIN)  (FLAGS ACTORBIT NDESCBIT) (ACTION PW-TANSY-F)>

<OBJECT PW-PATTERN-CUSHION (IN PW-STITCH-ROOM) (DESC "Schnittmusterkissen")
 (SYNONYM CUSHION PILLOW PATTERN SCHNITTMUSTERKISSEN KISSEN)  (FLAGS NDESCBIT) (ACTION PW-PATTERN-CUSHION-F)>

<OBJECT PW-SHADOW-RAIL (IN PW-SHADOW-WALK) (DESC "Schattengeländer")
 (SYNONYM RAIL RAILING SCHATTENGELÄNDER SCHATTENGELAENDER GELÄNDER GELAENDER)  (FLAGS NDESCBIT) (ACTION PW-SHADOW-RAIL-F)>

<OBJECT PW-DOCK-BELL (IN PW-BELL-DOCK) (DESC "Glocke ohne Klöppel")
 (SYNONYM BELL CUP GLOCKE)  (FLAGS NDESCBIT) (ACTION PW-DOCK-BELL-F)>

<OBJECT PW-FELT-JAWS (IN PW-HALFWAY-BRACKET) (DESC "Filzbacken")
 (SYNONYM JAWS STOP FILZBACKEN BACKEN)  (FLAGS PLURALBIT NDESCBIT) (ACTION PW-FELT-JAWS-F)>

<OBJECT PW-SHADE-BODY (IN PW-SPOOL-DOCK) (DESC "Schattenwagen")
 (SYNONYM SHADE CARRIAGE CABIN SCHATTENWAGEN WAGEN)  (FLAGS VEHBIT) (DESCFCN PW-SHADE-DESC) (ACTION PW-SHADE-BODY-F)>

<OBJECT PW-CANVAS-SAIL (IN PW-SHADE-CABIN) (DESC "wendbares Segeltuch")
 (SYNONYM SAIL CANVAS SEGELTUCH SEGEL) (ADJECTIVE WENDBAR WENDBARES) (FLAGS NDESCBIT OPENBIT TURNBIT) (ACTION PW-CANVAS-SAIL-F)>

<OBJECT PW-SHADE-RELEASE (IN PW-SHADE-CABIN) (DESC "graue Startleine")
 (SYNONYM CORD LINE RELEASE STARTLEINE LEINE) (ADJECTIVE GRAU GRAUE) (FLAGS NDESCBIT) (ACTION PW-SHADE-RELEASE-F)>

<OBJECT PW-SEAT-SLIT (IN PW-SHADE-CABIN) (DESC "Sitzschlitz")
 (SYNONYM SLIT WINDOW SITZSCHLITZ SCHLITZ)  (FLAGS NDESCBIT) (ACTION PW-SEAT-SLIT-F)>

; === LISTENING CORNER FIXTURES ===

<OBJECT PW-THUMB-RAIL (IN PW-THUMB-LADDER) (DESC "daumenabgenutzter Handlauf")
 (ADJECTIVE DAUMENABGENUTZTER) (SYNONYM RAIL HANDRAIL HANDLAUF GELÄNDER GELAENDER) 
 (FLAGS NDESCBIT) (ACTION PW-THUMB-RAIL-F)>

<OBJECT PW-NERI (IN PW-GLOVE-BENCH) (DESC "Neri")
 (SYNONYM NERI MENDER) (FLAGS ACTORBIT NDESCBIT)
 (INTERACTIONS "SHOW:PW-WORK-THIMBLE;GIVE:PW-WORK-THIMBLE") (ACTION PW-NERI-F)>

<OBJECT PW-THUMB-CUP (IN PW-GLOVE-BENCH) (DESC "Daumenbecher")
 (SYNONYM CUP DISH DAUMENBECHER BECHER) 
 (FLAGS CONTBIT OPENBIT SURFACEBIT NDESCBIT) (CAPACITY 10) (ACTION PW-THUMB-CUP-F)>

<OBJECT PW-CROOKED-TUBE (IN PW-LISTEN-POCKET) (DESC "krummes Sprachrohr")
 (SYNONYM TUBE HORN SPRACHROHR ROHR) (ADJECTIVE KRUMM KRUMMES)
 (FLAGS NDESCBIT) (ACTION PW-CROOKED-TUBE-F)>

<OBJECT PW-CHIMNEY-WIRE (IN PW-CHIMNEY-EAR) (DESC "gespaltener Schornsteindraht")
 (SYNONYM WIRE SPLIT SCHORNSTEINDRAHT DRAHT) (ADJECTIVE GESPALTEN GESPALTENER)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 10) (ACTION PW-CHIMNEY-WIRE-F)>

<OBJECT PW-FELT-SEAM (IN PW-DARNING-SHELF) (DESC "aufgerollte Filznaht")
 (SYNONYM SEAM FELT COVER FILZNAHT NAHT) (ADJECTIVE AUFGEROLLT AUFGEROLLTE)
 (FLAGS NDESCBIT) (ACTION PW-FELT-SEAM-F)>

<OBJECT PW-WORK-THIMBLE (IN PW-DARNING-SHELF) (DESC "blauer Arbeitsfingerhut")
 (SYNONYM THIMBLE CAP ARBEITSFINGERHUT FINGERHUT) (ADJECTIVE BLAU BLAUER)
 (FLAGS TAKEBIT INVISIBLE) (INTERACTIONS "PUT-ON:PW-CHIMNEY-WIRE;SHOW:PW-NERI;GIVE:PW-NERI") (ACTION PW-WORK-THIMBLE-F)>

; === KITE RACK FIXTURES ===

<OBJECT PW-HOOK-GLINT (IN PW-KITE-LEDGE) (DESC "entfernter Messinghaken")
 (SYNONYM HOOK GLINT MESSINGHAKEN HAKEN) (ADJECTIVE ENTFERNT ENTFERNTER) (FLAGS NDESCBIT) (ACTION PW-HOOK-GLINT-F)>

<OBJECT PW-SNAG-POST (IN PW-HOOK-RAILING) (DESC "niedriger Eisenpfosten")
 (SYNONYM POST RAILING EISENPFOSTEN PFOSTEN) (ADJECTIVE NIEDRIG NIEDRIGER) (FLAGS NDESCBIT) (ACTION PW-SNAG-POST-F)>

<OBJECT PW-BRASS-HOOK (IN PW-HOOK-RAILING) (DESC "kleiner Messinghaken")
 (SYNONYM HOOK CLIP MESSINGHAKEN HAKEN) (ADJECTIVE KLEIN KLEINER) (FLAGS TAKEBIT)
 (INTERACTIONS "PUT-ON:PW-ORANGE-BRIDLE;SHOW:PW-MOSS") (ACTION PW-BRASS-HOOK-F)>

<OBJECT PW-MOSS (IN PW-BREAD-TIN-ROOF) (DESC "Moss")
 (SYNONYM MOSS KITEMAKER) (FLAGS NDESCBIT ACTORBIT) (INTERACTIONS "SHOW:PW-BRASS-HOOK") (ACTION PW-MOSS-F)>

<OBJECT PW-DRYING-SHUTTERS (IN PW-BREAD-TIN-ROOF) (DESC "trocknende Fensterläden")
 (SYNONYM SHUTTERS SLATS FENSTERLÄDEN FENSTERLAEDEN LÄDEN LAEDEN) (ADJECTIVE TROCKNEND TROCKNENDE) (FLAGS PLURALBIT NDESCBIT) (ACTION PW-DRYING-SHUTTERS-F)>

<OBJECT PW-LEANING-BOARD (IN PW-SADDLE-CORNER) (DESC "angelehntes Brett")
 (SYNONYM BOARD DEFLECTOR BRETT) (ADJECTIVE ANGELEHNT ANGELEHNTES) (FLAGS NDESCBIT) (ACTION PW-LEANING-BOARD-F)>

<OBJECT PW-FLUTE-GRILLE (IN PW-TIN-FLUTE) (DESC "Schlitzgitter")
 (SYNONYM GRILLE SLIT SCHLITZGITTER GITTER)  (FLAGS NDESCBIT) (ACTION PW-FLUTE-GRILLE-F)>

<OBJECT PW-LAMP-SLING (IN PW-CATCH-BENCH) (DESC "Lampenschlinge")
 (SYNONYM SLING BAG POUCH LAMPENSCHLINGE SCHLINGE)  (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 15) (ACTION PW-LAMP-SLING-F)>

<OBJECT PW-BARE-RAFTER (IN PW-RAFTER-RUN) (DESC "unverkleideter Sparren")
 (SYNONYM RAFTER BEAM SPARREN) (ADJECTIVE UNVERKLEIDET UNVERKLEIDETER) (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 15) (ACTION PW-BARE-RAFTER-F)>

; === CURL’S GARDEN FIXTURES ===

<OBJECT PW-POTTED-BRICKS (IN PW-POTLIP) (DESC "Ziegel unter den Töpfen")
 (SYNONYM BRICKS BLOCKS ZIEGEL)  (FLAGS NDESCBIT PLURALBIT) (ACTION PW-POTTED-BRICKS-F)>

<OBJECT PW-CURL (IN PW-PEBBLE-SHELF) (DESC "Rollassel Curl")
 (SYNONYM CURL BUG PILLBUG WOODLOUSE ROLLASSEL ASSEL) 
 (FLAGS ACTORBIT) (INTERACTIONS "GIVE:PW-SEED-HUSK;SHOW:PW-SEED-HUSK")
 (DESCFCN PW-CURL-DESC) (ACTION PW-CURL-F)>

<OBJECT PW-PEBBLE-PATTERNS (IN PW-PEBBLE-SHELF) (DESC "Kiesel mit weißen Seiten")
 (SYNONYM PEBBLES STONES KIESEL STEINE) (ADJECTIVE WEISS WEISSE) (FLAGS NDESCBIT PLURALBIT) (ACTION PW-PEBBLE-PATTERNS-F)>

<OBJECT PW-SEED-SIEVE (IN PW-SEED-COAT-TABLE) (DESC "Samensieb")
 (SYNONYM SIEVE SCREEN SAMENSIEB SIEB)  (FLAGS NDESCBIT) (ACTION PW-SEED-SIEVE-F)>

<OBJECT PW-SEED-HUSK (IN PW-SEED-COAT-TABLE) (DESC "weiche Samenhülse")
 (SYNONYM HUSK COAT WRAPPER SAMENHÜLSE SAMENHUELSE HÜLSE HUELSE) (ADJECTIVE WEICH WEICHE)
 (FLAGS TAKEBIT INVISIBLE) (INTERACTIONS "PUT-ON:PW-FEEDING-SAUCER;SHOW:PIP,PW-CURL;GIVE:PW-CURL") (ACTION PW-SEED-HUSK-F)>

<OBJECT PW-PAPER-ROOF (IN PW-PAPER-ROOT-DEN) (DESC "Dach aus Samentütenpapier")
 (SYNONYM ROOF PACKET COVER PAPIERDACH DACH)  (FLAGS NDESCBIT) (ACTION PW-PAPER-ROOF-F)>

<OBJECT PW-BEAN-THREAD (IN PW-BEAN-SCREEN-ROOM) (DESC "Bohnenfadenschirm")
 (SYNONYM SCREEN SHADE BOHNENFADENSCHIRM SCHIRM) 
 (FLAGS NDESCBIT TURNBIT) (ACTION PW-BEAN-THREAD-F)>

<OBJECT PW-FEEDING-SAUCER (IN PW-BEAN-SCREEN-ROOM) (DESC "Futteruntertasse")
 (SYNONYM SAUCER PLATE FUTTERUNTERTASSE UNTERTASSE) 
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 12) (ACTION PW-FEEDING-SAUCER-F)>

<OBJECT PW-STEPPING-STONE (IN PW-GUTTER-CROSSING) (DESC "langer Trittstein")
 (SYNONYM STONE STEP TRITTSTEIN STEIN) (ADJECTIVE LANG LANGER) (FLAGS NDESCBIT) (ACTION PW-STEPPING-STONE-F)>

; === BREATH LOFT FIXTURES ===

<OBJECT PW-WARM-STONES (IN PW-WARM-STEP) (DESC "warme Treppensteine")
 (SYNONYM STONES STEPS TREPPENSTEINE STEINE) (ADJECTIVE WARM WARME) (FLAGS PLURALBIT NDESCBIT) (ACTION PW-WARM-STONES-F)>

<OBJECT PW-WHITE-BELLOWS (IN PW-BELLOWS-LANDING) (DESC "weißer Blasebalg")
 (SYNONYM BELLOWS PUMP BLASEBALG) (ADJECTIVE WEISS WEISSER WEIßER) (FLAGS PLURALBIT NDESCBIT) (ACTION PW-WHITE-BELLOWS-F)>

<OBJECT PW-PROOFING-SLATE (IN PW-DOUGH-NOOK) (DESC "Gehplatte")
 (SYNONYM SLATE DOUGH GEHPLATTE PLATTE)  (FLAGS NDESCBIT) (ACTION PW-PROOFING-SLATE-F)>

<OBJECT PW-CLAY-PIPE (IN PW-COLD-CRAWL) (DESC "gebogenes Tonrohr")
 (SYNONYM PIPE LINE TONROHR ROHR) (ADJECTIVE GEBOGEN GEBOGENES) (FLAGS NDESCBIT) (ACTION PW-CLAY-PIPE-F)>

<OBJECT PW-FORKED-DAMPER (IN PW-AIR-DIAL) (DESC "gegabelte Messingklappe")
 (SYNONYM DAMPER FORK DIAL MESSINGKLAPPE KLAPPE) (ADJECTIVE GEGABELT GEGABELTE) (FLAGS NDESCBIT TURNBIT) (ACTION PW-FORKED-DAMPER-F)>

<OBJECT PW-HIGH-SHUTTER (IN PW-CLOTH-LOFT) (DESC "hoher Fensterladen")
 (SYNONYM SHUTTER WINDOW FENSTERLADEN LADEN) (ADJECTIVE HOCH HOHER) (FLAGS NDESCBIT) (ACTION PW-HIGH-SHUTTER-F)>

<OBJECT PW-SAIL-LINING (IN PW-CLOTH-LOFT) (DESC "feuchtes Segelfutter")
 (SYNONYM LINING CLOTH SEGELFUTTER FUTTER) (ADJECTIVE FEUCHT FEUCHTES) (FLAGS NDESCBIT) (ACTION PW-SAIL-LINING-F)>

<OBJECT PW-THREAD-BRIDGE (IN PW-SEAM-BRIDGE) (DESC "genähte Brücke")
 (SYNONYM BRIDGE STITCHES BRÜCKE BRUECKE NAHTBRÜCKE NAHTBRUECKE) (ADJECTIVE GENÄHT GENAEHT GENÄHTE GENAEHTE) (FLAGS NDESCBIT) (ACTION PW-THREAD-BRIDGE-F)>


<OBJECT PW-STOVE (IN KITCHEN) (DESC "eiserner Herd")
 (SYNONYM STOVE OVEN HERD OFEN) (ADJECTIVE EISERN EISERNER)
 (FLAGS NDESCBIT) (ACTION PW-STOVE-F)>
