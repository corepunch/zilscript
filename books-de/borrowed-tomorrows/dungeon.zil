<ROOM LENDING (DOWN TO BT-FLOUR-STAIR) (WEST TO BT-WITNESS-PORCH) (DESC "Ausleihhalle") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (EAST TO FOLDING) (NORTH TO BASIN) (ACTION LENDING-F)>
<ROOM FOLDING (SOUTH TO BT-SCRAP-STEPS) (EAST TO BT-SECOND-FLOOR) (DESC "Faltzimmer") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO LENDING) (NORTH TO TERRACE) (ACTION FOLDING-F)>
<ROOM BASIN (NORTH TO BT-WATER-STAIR) (DESC "Trockenes Becken") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO LENDING) (EAST TO TERRACE) (GLOBAL MARKET) (ACTION BASIN-F)>
<ROOM TERRACE (EAST TO BT-MOON-TURN) (DESC "Leseterrasse") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO FOLDING) (WEST TO BASIN) (GLOBAL MARKET) (ACTION TERRACE-F)>


<OBJECT CASE (IN LENDING) (DESC "Ausleihschrank") (SYNONYM CABINET CASE CUPBOARD LABEL DOOR AUSLEIHSCHRANK SCHRANK SCHRANKTÜR)
 (ADJECTIVE LENDING GLASS)
 (FLAGS NDESCBIT CONTBIT SEARCHBIT) (CAPACITY 20)
 (ACTION CASE-F)>

<OBJECT LEAF (IN CASE) (DESC "Morgenblatt") (SYNONYM LEAF PAGE PAPER SHEET CORNERS NAME BOX FOLDS MORGENBLATT BLATT SEITE PAPIER)
 (ADJECTIVE TOMORROW TINY GOLD SHARED WIDE)
 (FLAGS TAKEBIT READBIT TRYTAKEBIT) (SIZE 5)
 (INTERACTIONS "PUT:CASE,BOARD,FRAME;PUT-ON:BOARD,FRAME") (ACTION LEAF-F)>

<OBJECT BOARD (IN FOLDING) (DESC "Faltbrett") (SYNONYM BOARD TABLE GUIDE EDGES MIDDLE FALTBRETT BRETT TISCH)
 (ADJECTIVE FOLDING WOODEN)
 (FLAGS NDESCBIT READBIT CONTBIT SEARCHBIT OPENBIT SURFACEBIT) (CAPACITY 20)
 (INTERACTIONS "read") (ACTION BOARD-F)>

<OBJECT RECEIPT (IN BASIN) (DESC "Leihschein") (SYNONYM RECEIPT SLIP LEIHSCHEIN ZETTEL QUITTUNG)
 (ADJECTIVE LOAN OLD)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION RECEIPT-F)>

<OBJECT RILL (IN BASIN) (DESC "Steinrinne") (SYNONYM TROUGH BASIN RILL WATER STREAM TRICKLE STEINRINNE RINNE WASSER TROG)
 (ADJECTIVE STONE DRY)
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION RILL-F)>

<OBJECT FRAME (IN TERRACE) (DESC "Leserahmen") (SYNONYM FRAME STAND LESERAHMEN RAHMEN GESTELL)
 (ADJECTIVE READING EMPTY BRASS)
 (FLAGS NDESCBIT CONTBIT SEARCHBIT OPENBIT READBIT SURFACEBIT) (CAPACITY 20)
 (INTERACTIONS "read") (ACTION FRAME-F)>

<OBJECT STRIPES (IN LENDING) (DESC "Sonnenlicht") (SYNONYM SUNLIGHT STRIPES STRIPE WINDOW SUN SONNENLICHT SONNE LICHT FENSTER)
 (ADJECTIVE GOLDEN NARROW BIG)
 (FLAGS NDESCBIT) (ACTION STRIPES-F)>

<OBJECT MARKET (IN LOCAL-GLOBALS) (DESC "Marktplatz") (SYNONYM MARKET STALLS STALL SQUARE BAKERY SHADOWS PEOPLE BAKER CHAIR HILLS APPLES PIGEON MARKTPLATZ MARKT STÄNDE BÄCKERIN)
 (ADJECTIVE BUSY CROWDED)
 (FLAGS NDESCBIT) (ACTION MARKET-F)>

<OBJECT HALL-ROOM (IN LENDING) (DESC "Ausleihhalle") (SYNONYM HALL ROOM LIBRARY FLOOR BOARDS ARCH PASSAGE SHELVES DUST CLOCK HALLE REGAL REGALBRETT BODEN)
 (ADJECTIVE LENDING TALL WOODEN POLISHED)
 (FLAGS NDESCBIT) (ACTION HALL-ROOM-F)>

<OBJECT FOLDING-ROOM (IN FOLDING) (DESC "Faltzimmer") (SYNONYM ROOM ARCH STAIRCASE STAIRS FALTZIMMER TREPPE BOGEN)
 (ADJECTIVE FOLDING BRIGHT SMALL)
 (FLAGS NDESCBIT) (ACTION FOLDING-ROOM-F)>

<OBJECT BASIN-ROOM (IN BASIN) (DESC "Steinkammer") (SYNONYM ROOM WALL GAP DOORWAY KAMMER WAND LÜCKE TÜR)
 (ADJECTIVE STONE COOL)
 (FLAGS NDESCBIT) (ACTION BASIN-ROOM-F)>

<OBJECT TERRACE-ROOM (IN TERRACE) (DESC "Balkon") (SYNONYM BALCONY TERRACE RAILING TOWN ROOFS STAIRS DOORWAY BALKON LESETERRASSE BRÜSTUNG GELÄNDER)
 (ADJECTIVE WIDE BRASS)
 (FLAGS NDESCBIT) (ACTION TERRACE-ROOM-F)>

;"Witness desks."


<ROOM BT-WITNESS-PORCH (IN ROOMS) (DESC "Zeugenvorhalle") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BT-COPYING-ALCOVE)  (WEST TO BT-PETITION-NICHE)  (EAST TO LENDING)
 (ACTION BT-WITNESS-PORCH-F)>

<OBJECT BT-NAME-RACK (IN BT-WITNESS-PORCH) (DESC "Namensgestell") (SYNONYM RACK NAMENSGESTELL GESTELL) (ADJECTIVE NAME WAIST-HIGH)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 4) (ACTION BT-NAME-RACK-F)>

<ROOM BT-COPYING-ALCOVE (IN ROOMS) (DESC "Abschreibnische") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-WITNESS-PORCH)  (SOUTH TO BT-SCRIBES-STEP)  (WEST TO BT-WITNESS-RAIL)
 (LDESC "Ein Durchschreibebuch liegt mit dem Deckel nach unten. Der Gebrauch hat es ganz flach gedrückt. Die Zeugenvorhalle ist nördlich, die Schreiberstufe südlich und die Zeugenleiste westlich.")>

<OBJECT BT-CARBON-BOOK (IN BT-COPYING-ALCOVE) (DESC "Durchschreibebuch") (SYNONYM BOOK DURCHSCHREIBEBUCH BUCH) (ADJECTIVE CARBON)
 (FLAGS NDESCBIT) (ACTION BT-CARBON-BOOK-F)>

<ROOM BT-SCRIBES-STEP (IN ROOMS) (DESC "Schreiberstufe") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-COPYING-ALCOVE)  (SOUTH TO BT-INDEX-BRIDGE)  (WEST TO BT-PAGE-TURN)
 (ACTION BT-SCRIBES-STEP-F)>

<OBJECT BT-SHORT-STOOL (IN BT-SCRIBES-STEP) (DESC "Kinderhocker") (SYNONYM STOOL KINDERHOCKER HOCKER) (ADJECTIVE SHORT)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (ACTION BT-SHORT-STOOL-F)>

<OBJECT BT-OPEN-TAG (IN BT-SHORT-STOOL) (DESC "Ahornschild")
 (SYNONYM TAG SHIM AHORNSCHILD SCHILD) (ADJECTIVE BLANK MAPLE) (FLAGS TAKEBIT INVISIBLE READBIT) (SIZE 1)
 (ACTION BT-OPEN-TAG-F)>

<OBJECT BT-IVO (IN BT-SCRIBES-STEP) (DESC "Ivo")
 (SYNONYM IVO CHILD BOY SCRIBE) (ADJECTIVE YOUNG) (FLAGS NDESCBIT ACTORBIT) (ACTION BT-IVO-F)>

<ROOM BT-INDEX-BRIDGE (IN ROOMS) (DESC "Registerbrücke") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-SCRIBES-STEP)  (WEST TO BT-APPEALS-SEAT)
 (LDESC "Ein Doppelregister spannt sich über den schmalen Gang. Jede Hälfte kann sich für sich drehen. Im Norden ist die Schreiberstufe, im Westen die Wartebank.")>

<OBJECT BT-SPLIT-INDEX (IN BT-INDEX-BRIDGE) (DESC "Doppelregister") (SYNONYM INDEX DOPPELREGISTER REGISTER) (ADJECTIVE SPLIT)
 (FLAGS NDESCBIT TURNBIT) (ACTION BT-SPLIT-INDEX-F)>

<ROOM BT-PETITION-NICHE (IN ROOMS) (DESC "Antragsnische") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-WITNESS-PORCH)  (SOUTH TO BT-WITNESS-RAIL)  (WEST TO BT-SEAL-PASSAGE)
 (LDESC "Die gefaltete Bittschrift liegt in einer Nische. Vorbeistreifende Hände lassen dort keinen Staub liegen. Östlich ist die Zeugenvorhalle, südlich die Zeugenleiste. Der Siegelgang führt nach Westen.")>

<OBJECT BT-FOLDED-PETITION (IN BT-PETITION-NICHE) (DESC "Bittschrift") (SYNONYM PETITION BITTSCHRIFT ANTRAG) (ADJECTIVE FOLDED)
 (FLAGS NDESCBIT READBIT) (ACTION BT-FOLDED-PETITION-F)>

<ROOM BT-WITNESS-RAIL (IN ROOMS) (DESC "Zeugenleiste") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-COPYING-ALCOVE)  (NORTH TO BT-PETITION-NICHE)  (SOUTH TO BT-PAGE-TURN)  (WEST TO BT-WITNESS-DESK)
 (LDESC "Zählperlen laufen über eine Schiene ohne letzte Markierung. Östlich liegt die Abschreibnische, nördlich die Antragsnische, südlich die Blattkehre und westlich der Zeugentisch.")>

<OBJECT BT-COUNTING-BEADS (IN BT-WITNESS-RAIL) (DESC "Zählperlen") (SYNONYM BEADS ZÄHLPERLEN ZAEHLPERLEN PERLEN) (ADJECTIVE COUNTING)
 (FLAGS NDESCBIT) (ACTION BT-COUNTING-BEADS-F)>

<ROOM BT-PAGE-TURN (IN ROOMS) (DESC "Blattkehre") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-SCRIBES-STEP)  (NORTH TO BT-WITNESS-RAIL)  (SOUTH TO BT-APPEALS-SEAT)  (WEST TO BT-SEAL-LANDING)
 (LDESC "Die Klappablage hat auf der einen Seite einen schmalen Anschlag und auf der anderen einen breiten. Im Osten liegt die Schreiberstufe, im Norden die Zeugenleiste, im Süden die Wartebank und im Westen der Siegelabsatz.")>

<OBJECT BT-HINGED-LEAFREST (IN BT-PAGE-TURN) (DESC "Klappablage") (SYNONYM LEAFREST KLAPPABLAGE ABLAGE) (ADJECTIVE HINGED)
 (FLAGS NDESCBIT) (ACTION BT-HINGED-LEAFREST-F)>

<ROOM BT-APPEALS-SEAT (IN ROOMS) (DESC "Wartebank") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-INDEX-BRIDGE)  (NORTH TO BT-PAGE-TURN)  (SOUTH TO BT-FITTING-DOOR)
 (ACTION BT-APPEALS-SEAT-F)>

<OBJECT BT-WAITING-CUSHION (IN BT-APPEALS-SEAT) (DESC "Sitzkissen") (SYNONYM CUSHION SITZKISSEN KISSEN) (ADJECTIVE WAITING)
 (SIZE 2) (FLAGS NDESCBIT TAKEBIT) (ACTION BT-WAITING-CUSHION-F)>

<ROOM BT-SEAL-PASSAGE (IN ROOMS) (DESC "Siegelgang") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-PETITION-NICHE)  (SOUTH TO BT-WITNESS-DESK)
 (LDESC "Am Ende des Gangs hält ein Holzrahmen den Siegelrohling. Der bewegliche Bügel ragt heraus wie der Henkel einer Brotdose. Östlich ist die Antragsnische, südlich der Zeugentisch.")>

<OBJECT BT-UNCUT-DIE (IN BT-SEAL-PASSAGE) (DESC "Siegelrohling") (SYNONYM DIE BAIL HANDLE SIEGELROHLING ROHLING GRIFF) (ADJECTIVE UNCUT)
 (FLAGS NDESCBIT) (ACTION BT-UNCUT-DIE-F)>

<ROOM BT-WITNESS-DESK (IN ROOMS) (DESC "Zeugentisch") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-WITNESS-RAIL)  (NORTH TO BT-SEAL-PASSAGE)  (SOUTH TO BT-SEAL-LANDING)
 (LDESC "Der Blindstempel hängt über einem leeren Papierstreifen, gerade breit genug für einen Handabdruck. Östlich liegt die Zeugenleiste, nördlich der Siegelgang und südlich der Siegelabsatz.")>

<OBJECT BT-BLANK-STAMP (IN BT-WITNESS-DESK) (DESC "Blindstempel") (SYNONYM STAMP BLINDSTEMPEL STEMPEL) (ADJECTIVE BLANK)
 (FLAGS NDESCBIT) (ACTION BT-BLANK-STAMP-F)>

<ROOM BT-SEAL-LANDING (IN ROOMS) (DESC "Siegelabsatz") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-PAGE-TURN)  (NORTH TO BT-WITNESS-DESK)  (UP TO BT-DAY-DRUM IF BT-WITNESS-DONE ELSE "Der Blindstempel hat noch keinen Abdruck hinterlassen. Die Betriebstreppe bleibt geschlossen.")
 (LDESC "Das Rückgabeschild hängt so niedrig, dass sich Erwachsene zum Lesen bücken müssen. Im Osten liegt die Blattkehre, im Norden der Zeugentisch. Eine Betriebstreppe führt zur Tagestrommel hinauf. Ob sie offen ist, siehst du von hier nicht.")>

<OBJECT BT-RETURN-PLACARD (IN BT-SEAL-LANDING) (DESC "Rückgabeschild") (SYNONYM PLACARD RÜCKGABESCHILD RUECKGABESCHILD PLAKAT) (ADJECTIVE RETURN)
 (FLAGS NDESCBIT READBIT) (ACTION BT-RETURN-PLACARD-F)>


;"Bakery undercroft."


<ROOM BT-FLOUR-STAIR (IN ROOMS) (DESC "Mehltreppe") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-DOUGH-ROOM)  (SOUTH TO BT-EMBER-SHELF)  (UP TO LENDING)
 (LDESC "Wer mit dem Ärmel die Innenseite des Geländers streift, trägt einen hellen Mehlstreifen davon. Im Osten liegt die Teigkammer, im Süden die Glutablage. Oben liegt die Ausleihhalle.")>

<OBJECT BT-FLOUR-RAIL (IN BT-FLOUR-STAIR) (DESC "Mehlgeländer") (SYNONYM RAIL MEHLGELÄNDER MEHLGELAENDER GELÄNDER) (ADJECTIVE FLOUR)
 (FLAGS NDESCBIT) (ACTION BT-FLOUR-RAIL-F)>

<ROOM BT-DOUGH-ROOM (IN ROOMS) (DESC "Teigkammer") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-FLOUR-STAIR)  (EAST TO BT-TILE-LOCKER)  (SOUTH TO BT-LOAF-WALK)
 (LDESC "Die leere Teigschüssel ist halb zu der Stelle gedreht, an der es einmal warm war. Die Mehltreppe liegt im Westen, der Fliesenschrank im Osten. Der Brotgang führt nach Süden.")>

<OBJECT BT-RISING-BOWL (IN BT-DOUGH-ROOM) (DESC "Teigschüssel") (SYNONYM BOWL TEIGSCHÜSSEL TEIGSCHUESSEL SCHÜSSEL) (ADJECTIVE RISING)
 (FLAGS NDESCBIT) (ACTION BT-RISING-BOWL-F)>

<ROOM BT-EMBER-SHELF (IN ROOMS) (DESC "Glutablage") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-FLOUR-STAIR)  (EAST TO BT-LOAF-WALK)  (SOUTH TO BT-OVERBURNT-OVEN)  (WEST TO BT-AWL-TURN)
 (LDESC "Der Glutrechen liegt gerade jenseits der warmen Kante. Nördlich ist die Mehltreppe, östlich der Brotgang und südlich der ausgebrannte Ofen. Der Absatz eines alten Stiefels markiert den Gang zur Anprobe im Westen.")>

<OBJECT BT-EMBER-RAKE (IN BT-EMBER-SHELF) (DESC "Glutrechen") (SYNONYM RAKE GLUTRECHEN RECHEN) (ADJECTIVE EMBER)
 (FLAGS NDESCBIT) (ACTION BT-EMBER-RAKE-F)>

<ROOM BT-TILE-LOCKER (IN ROOMS) (DESC "Fliesenschrank") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-DOUGH-ROOM)  (SOUTH TO BT-PROOF-LANDING)
 (ACTION BT-TILE-LOCKER-F)>

<OBJECT BT-PROOF-TILE (IN BT-TILE-LOCKER) (DESC "Gärfliese") (SYNONYM TILE GÄRFLIESE GAERFLIESE FLIESE) (ADJECTIVE PROOF)
 (FLAGS NDESCBIT TAKEBIT) (INTERACTIONS "PUT-ON:BT-COMMUNAL-TRIVET") (ACTION BT-PROOF-TILE-F)>

<ROOM BT-LOAF-WALK (IN ROOMS) (DESC "Brotgang") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-DOUGH-ROOM)  (WEST TO BT-EMBER-SHELF)  (EAST TO BT-PROOF-LANDING)  (SOUTH TO BT-COMMON-OVEN)
 (LDESC "Ein Brotschieber liegt quer über einem Spalt, etwas breiter als ein Teller. Nördlich liegt die Teigkammer, westlich die Glutablage, östlich der Gärabsatz und südlich der Gemeinschaftsofen.")>

<OBJECT BT-LOAF-PADDLE (IN BT-LOAF-WALK) (DESC "Brotschieber") (SYNONYM PADDLE BROTSCHIEBER SCHIEBER) (ADJECTIVE LOAF BROAD)
 (FLAGS NDESCBIT) (ACTION BT-LOAF-PADDLE-F)>

<ROOM BT-OVERBURNT-OVEN (IN ROOMS) (DESC "Ausgebrannter Ofen") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-EMBER-SHELF)  (EAST TO BT-COMMON-OVEN)
 (LDESC "Eine Seite des verkohlten Rosts ist so sauber, dass ihn wohl noch immer jemand poliert. Im Norden liegt die Glutablage, im Osten der Gemeinschaftsofen.")>

<OBJECT BT-CHARRED-GRATE (IN BT-OVERBURNT-OVEN) (DESC "Ofenrost") (SYNONYM GRATE OFENROST ROST) (ADJECTIVE CHARRED)
 (FLAGS NDESCBIT) (ACTION BT-CHARRED-GRATE-F)>

<ROOM BT-PROOF-LANDING (IN ROOMS) (DESC "Gärabsatz") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-TILE-LOCKER)  (WEST TO BT-LOAF-WALK)  (SOUTH TO BT-OVEN-LEDGER)  (EAST TO BT-BREAD-COURT)
 (LDESC "Das hängende Gärtuch bewegt sich kaum merklich, wenn die warme Luft ihren Weg ändert. Nördlich ist der Fliesenschrank, westlich der Brotgang, südlich das Ofenbuch und östlich der Brothof.")>

<OBJECT BT-HANGING-CLOTH (IN BT-PROOF-LANDING) (DESC "Gärtuch") (SYNONYM CLOTH GÄRTUCH GAERTUCH TUCH) (ADJECTIVE HANGING)
 (FLAGS NDESCBIT) (ACTION BT-HANGING-CLOTH-F)>

<ROOM BT-COMMON-OVEN (IN ROOMS) (DESC "Gemeinschaftsofen") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-LOAF-WALK)  (WEST TO BT-OVERBURNT-OVEN)  (EAST TO BT-OVEN-LEDGER)
 (LDESC "Ein gemeinsamer Topfuntersetzer hält die Ablage auf ganzer Breite auf gleicher Höhe. Der Brotgang führt nach Norden, der ausgebrannte Ofen liegt im Westen und das Ofenbuch im Osten.")>

<OBJECT BT-COMMUNAL-TRIVET (IN BT-COMMON-OVEN) (DESC "Topfuntersetzer") (SYNONYM TRIVET TOPFUNTERSETZER UNTERSETZER) (ADJECTIVE COMMUNAL)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 12) (ACTION BT-COMMUNAL-TRIVET-F)>

<ROOM BT-OVEN-LEDGER (IN ROOMS) (DESC "Ofenbuch") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-PROOF-LANDING)  (WEST TO BT-COMMON-OVEN)  (EAST TO BT-PANNING-WINDOW)
 (LDESC "Das Wärmebuch hängt so, dass jemand beim Umblättern den Ofen im Blick behalten kann. Nördlich ist der Gärabsatz, westlich der Gemeinschaftsofen und östlich das Siebfenster.")>

<OBJECT BT-HEAT-REGISTER (IN BT-OVEN-LEDGER) (DESC "Wärmebuch") (SYNONYM REGISTER WÄRMEBUCH WAERMEBUCH REGISTER) (ADJECTIVE HEAT)
 (FLAGS NDESCBIT READBIT) (ACTION BT-HEAT-REGISTER-F)>

<ROOM BT-PANNING-WINDOW (IN ROOMS) (DESC "Siebfenster") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-OVEN-LEDGER)  (NORTH TO BT-BREAD-COURT)
 (LDESC "Das Licht fällt durchs Mehlsieb. Die Punkte stehen zur Wand hin immer weiter auseinander. Im Westen ist das Ofenbuch, im Norden der Brothof.")>

<OBJECT BT-SIFT-SCREEN (IN BT-PANNING-WINDOW) (DESC "Mehlsieb") (SYNONYM SCREEN MEHLSIEB SIEB) (ADJECTIVE SIFT)
 (FLAGS NDESCBIT) (ACTION BT-SIFT-SCREEN-F)>

<ROOM BT-BREAD-COURT (IN ROOMS) (DESC "Brothof") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BT-PANNING-WINDOW)  (WEST TO BT-PROOF-LANDING)  (UP TO BT-ROOF-OUTLET IF BT-HEAT-DONE ELSE "Der Durchgang öffnet sich erst, wenn der Topfuntersetzer an beiden Seiten warm ist.")
 (LDESC "Ein Brotblech steht mitten zwischen zwei Bänken, gerade so, dass man es von beiden Seiten erreicht. Das Siebfenster liegt im Süden, der Gärabsatz im Westen. Eine Betriebstreppe führt zum Dachauslauf hinauf. Vielleicht ist sie noch versperrt.")>

<OBJECT BT-BREAD-TRAY (IN BT-BREAD-COURT) (DESC "Brotblech") (SYNONYM TRAY BROTBLECH BLECH) (ADJECTIVE BREAD)
 (FLAGS NDESCBIT) (ACTION BT-BREAD-TRAY-F)>


;"Seed terraces."


<ROOM BT-WATER-STAIR (IN ROOMS) (DESC "Wassertreppe") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-STRAINER-COURT)  (SOUTH TO BASIN)
 (LDESC "Der Pegelstab steht über einem dunklen Streifen im Mörtel. Östlich liegt der Siebhof, südlich das trockene Becken.")>

<OBJECT BT-WASH-GAUGE (IN BT-WATER-STAIR) (DESC "Pegelstab") (SYNONYM GAUGE PEGELSTAB PEGEL) (ADJECTIVE WASH)
 (FLAGS NDESCBIT READBIT) (ACTION BT-WASH-GAUGE-F)>

<ROOM BT-STRAINER-COURT (IN ROOMS) (DESC "Siebhof") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-WATER-STAIR)  (EAST TO BT-GREENHOUSE-FOLD)  (SOUTH TO BT-SEED-KITCHEN)
 (LDESC "Das Saatgutsieb hängt halb in der Sonne. Du kannst durch alle Löcher bis auf eines sehen. Im Westen liegt die Wassertreppe, im Osten der Gewächshauswinkel und im Süden die Saatgutküche.")>

<OBJECT BT-SEED-SIEVE (IN BT-STRAINER-COURT) (DESC "Saatgutsieb") (SYNONYM SIEVE SAATGUTSIEB SIEB) (ADJECTIVE SEED)
 (FLAGS NDESCBIT) (ACTION BT-SEED-SIEVE-F)>

<ROOM BT-GREENHOUSE-FOLD (IN ROOMS) (DESC "Gewächshauswinkel") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-STRAINER-COURT)  (EAST TO BT-FIRST-PLOT)
 (LDESC "Unten an der Rückseite des Frostbretts ist noch ein schmaler Streifen trocken. Der Siebhof liegt westlich, das erste Beet östlich.")>

<OBJECT BT-FROST-BOARD (IN BT-GREENHOUSE-FOLD) (DESC "Frostbrett") (SYNONYM BOARD FROSTBRETT BRETT) (ADJECTIVE FROST)
 (FLAGS NDESCBIT) (ACTION BT-FROST-BOARD-F)>

<ROOM BT-FIRST-PLOT (IN ROOMS) (DESC "Erstes Beet") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-GREENHOUSE-FOLD)  (SOUTH TO BT-VALVE-STEP)
 (LDESC "Sobald du den Rand berührst, gleitet die Saatgutschublade von allein auf. Der Gewächshauswinkel liegt im Westen, die Ventilstufe im Süden.")>

<OBJECT BT-SEED-DRAWER (IN BT-FIRST-PLOT) (DESC "Saatgutschublade") (SYNONYM DRAWER SAATGUTSCHUBLADE SCHUBLADE) (ADJECTIVE SEED)
 (FLAGS NDESCBIT) (ACTION BT-SEED-DRAWER-F)>

<ROOM BT-VALVE-STEP (IN ROOMS) (DESC "Ventilstufe") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-FIRST-PLOT)  (WEST TO BT-TAILRACE)
 (LDESC "Die Körnerschraube windet sich durch eine Rinne im Stein nach unten. Das erste Beet liegt im Norden, der Ablaufkanal im Westen.")>

<OBJECT BT-GRAIN-SCREW (IN BT-VALVE-STEP) (DESC "Körnerschraube") (SYNONYM SCREW KÖRNERSCHRAUBE KOERNERSCHRAUBE SCHRAUBE) (ADJECTIVE GRAIN)
 (FLAGS NDESCBIT TURNBIT) (ACTION BT-GRAIN-SCREW-F)>

<ROOM BT-TAILRACE (IN ROOMS) (DESC "Ablaufkanal") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-VALVE-STEP)  (WEST TO BT-SEED-KITCHEN)
 (LDESC "Jemand hat den Wachspfropfen dort in die Rinne gedrückt, wo der Stein seine Farbe wechselt. Östlich ist die Ventilstufe, westlich die Saatgutküche.")>

<OBJECT BT-WAX-CORK (IN BT-TAILRACE) (DESC "Wachspfropfen") (SYNONYM CORK WACHSPFROPFEN PFROPFEN KORKEN) (ADJECTIVE WAX)
 (FLAGS NDESCBIT) (ACTION BT-WAX-CORK-F)>

<ROOM BT-SEED-KITCHEN (IN ROOMS) (DESC "Saatgutküche") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-TAILRACE)  (NORTH TO BT-STRAINER-COURT)  (SOUTH TO BT-PARALLEL-RILL)
 (LDESC "In der warmen Biegung der Steinwand steht ein Quellglas. Es ist offen und nicht ganz leer. Der Ablaufkanal liegt im Osten, der Siebhof im Norden und die Doppelrinne im Süden.")>

<OBJECT BT-STEEPING-JAR (IN BT-SEED-KITCHEN) (DESC "Quellglas") (SYNONYM JAR QUELLGLAS GLAS) (ADJECTIVE STEEPING)
 (FLAGS NDESCBIT) (ACTION BT-STEEPING-JAR-F)>

<ROOM BT-PARALLEL-RILL (IN ROOMS) (DESC "Doppelrinne") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-SEED-KITCHEN)  (WEST TO BT-NETTLE-WALK)  (SOUTH TO BT-ROOF-OUTLET)
 (LDESC "Wo sich die Rinne verzweigt, sitzt ein Steinverteiler. Nördlich liegt die Saatgutküche, westlich der Nesselgang und südlich der Dachauslauf.")>

<OBJECT BT-STONE-SPLITTER (IN BT-PARALLEL-RILL) (DESC "Steinverteiler") (SYNONYM SPLITTER STEINVERTEILER VERTEILER) (ADJECTIVE STONE)
 (FLAGS NDESCBIT) (ACTION BT-STONE-SPLITTER-F)>

<ROOM BT-NETTLE-WALK (IN ROOMS) (DESC "Nesselgang") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-PARALLEL-RILL)  (SOUTH TO BT-RAIN-SHELF)
 (LDESC "Der Wurzelkamm lehnt dort, wo die Brennnesseln kräftig genug sind, um sich selbst zu tragen. Im Osten liegt die Doppelrinne, im Süden die Regenablage.")>

<OBJECT BT-ROOT-COMB (IN BT-NETTLE-WALK) (DESC "Wurzelkamm") (SYNONYM COMB WURZELKAMM KAMM) (ADJECTIVE ROOT)
 (FLAGS NDESCBIT) (ACTION BT-ROOT-COMB-F)>

<ROOM BT-RAIN-SHELF (IN ROOMS) (DESC "Regenablage") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-NETTLE-WALK)  (EAST TO BT-ROOF-OUTLET)
 (LDESC "Der Lamellenzug hängt genau da, wo der erste Regen an die Wand träfe. Der Nesselgang führt nach Norden, der Dachauslauf liegt im Osten.")>

<OBJECT BT-LOUVER-CORD (IN BT-RAIN-SHELF) (DESC "Lamellenzug") (SYNONYM CORD LAMELLENZUG ZUG SCHNUR) (ADJECTIVE LOUVER)
 (FLAGS NDESCBIT) (ACTION BT-LOUVER-CORD-F)>

<ROOM BT-ROOF-OUTLET (IN ROOMS) (DESC "Dachauslauf") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-RAIN-SHELF)  (NORTH TO BT-PARALLEL-RILL)  (DOWN TO BT-BREAD-COURT IF BT-HEAT-DONE ELSE "Der Durchgang öffnet sich erst, wenn der Topfuntersetzer an beiden Seiten warm ist.")
 (LDESC "Eine Kupfertülle ragt über die Kante. Im Westen liegt die Regenablage, im Norden die Doppelrinne. Der Weg hinunter zum Brothof könnte versperrt sein.")>

<OBJECT BT-COPPER-SPOUT (IN BT-ROOF-OUTLET) (DESC "Kupfertülle") (SYNONYM SPOUT KUPFERTÜLLE KUPFERTUELLE TÜLLE) (ADJECTIVE COPPER)
 (FLAGS NDESCBIT) (ACTION BT-COPPER-SPOUT-F)>


;"Clockworks."


<ROOM BT-SECOND-FLOOR (IN ROOMS) (DESC "Obergeschoss") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BT-HALF-LANDING)  (EAST TO BT-WEIGHT-STAIR)  (WEST TO FOLDING)
 (LDESC "Ein Sekundenpendel schwingt langsam genug vor der Treppenöffnung, dass man es mit den Augen verfolgen kann. Im Süden ist der Zwischenabsatz, im Osten die Gewichtstreppe und im Westen das Faltzimmer.")>

<OBJECT BT-SECOND-PENDULUM (IN BT-SECOND-FLOOR) (DESC "Sekundenpendel") (SYNONYM PENDULUM SEKUNDENPENDEL PENDEL) (ADJECTIVE SECOND)
 (FLAGS NDESCBIT) (ACTION BT-SECOND-PENDULUM-F)>

<ROOM BT-HALF-LANDING (IN ROOMS) (DESC "Zwischenabsatz") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-SECOND-FLOOR)  (SOUTH TO BT-WEIGH-BEAM)  (EAST TO BT-SLOW-SEAT)
 (LDESC "Ein Halbminutenglas steht auf dem breiten Sims des Absatzes. Nördlich ist das Obergeschoss, südlich der Waagebalken und östlich der Warteplatz.")>

<OBJECT BT-HALF-MINUTE-GLASS (IN BT-HALF-LANDING) (DESC "Halbminutenglas") (SYNONYM GLASS HALBMINUTENGLAS SANDUHR) (ADJECTIVE HALF-MINUTE)
 (FLAGS NDESCBIT TURNBIT) (ACTION BT-HALF-MINUTE-GLASS-F)>

<ROOM BT-WEIGHT-STAIR (IN ROOMS) (DESC "Gewichtstreppe") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-SECOND-FLOOR)  (SOUTH TO BT-SLOW-SEAT)
 (LDESC "Die Schattenkurbel sitzt über einer Rille. Die Hand, die ihren Schatten hineinwirft, trifft ihn nicht ganz. Das Obergeschoss liegt im Westen und der Warteplatz im Süden.")>

<OBJECT BT-SHADOW-CRANK (IN BT-WEIGHT-STAIR) (DESC "Schattenkurbel") (SYNONYM CRANK SCHATTENKURBEL KURBEL) (ADJECTIVE SHADOW)
 (FLAGS NDESCBIT TURNBIT) (ACTION BT-SHADOW-CRANK-F)>

<ROOM BT-WEIGH-BEAM (IN ROOMS) (DESC "Waagebalken") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-HALF-LANDING)  (EAST TO BT-KEY-SHELF)
 (LDESC "Die Kette des Gegengewichts tritt aus einem Spalt hervor, durch den ihre Glieder passen, aber keine Hand. Der Zwischenabsatz liegt im Norden, die Schlüsselablage im Osten.")>

<OBJECT BT-COUNTERWEIGHT-CHAIN (IN BT-WEIGH-BEAM) (DESC "Gegengewichtskette") (SYNONYM CHAIN GEGENGEWICHTSKETTE KETTE) (ADJECTIVE COUNTERWEIGHT)
 (FLAGS NDESCBIT) (ACTION BT-COUNTERWEIGHT-CHAIN-F)>

<ROOM BT-SLOW-SEAT (IN ROOMS) (DESC "Warteplatz") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-HALF-LANDING)  (NORTH TO BT-WEIGHT-STAIR)  (SOUTH TO BT-KEY-SHELF)  (EAST TO BT-PRACTICE-FACE)
 (LDESC "Jemand hat den Uhrensessel bis an die leiseste Stelle geschoben. Im Westen liegt der Zwischenabsatz, im Norden die Gewichtstreppe, im Süden die Schlüsselablage und im Osten die Übungsuhr.")>

<OBJECT BT-CLOCK-CHAIR (IN BT-SLOW-SEAT) (DESC "Uhrensessel") (SYNONYM CHAIR UHRENSESSEL SESSEL) (ADJECTIVE CLOCK)
 (FLAGS NDESCBIT) (ACTION BT-CLOCK-CHAIR-F)>

<ROOM BT-KEY-SHELF (IN ROOMS) (DESC "Schlüsselablage") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-WEIGH-BEAM)  (NORTH TO BT-SLOW-SEAT)  (SOUTH TO BT-MINUTE-FRAME)  (EAST TO BT-DAY-DRUM)
 (LDESC "Das Merkzahnrad steht aufrecht. Seine abgenutzten Zähne zeigen nach oben. Der Waagebalken liegt westlich, der Warteplatz nördlich, der Minutenrahmen südlich und die Tagestrommel östlich.")>

<OBJECT BT-INSTRUCTION-COG (IN BT-KEY-SHELF) (DESC "Merkzahnrad") (SYNONYM COG MERKZAHNRAD ZAHNRAD) (ADJECTIVE INSTRUCTION)
 (FLAGS NDESCBIT) (ACTION BT-INSTRUCTION-COG-F)>

<ROOM BT-PRACTICE-FACE (IN ROOMS) (DESC "Übungsuhr") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-SLOW-SEAT)  (SOUTH TO BT-DAY-DRUM)
 (LDESC "Auf der leeren Übungsuhr steht der Zeiger irgendwo, nur nicht auf sechs. Westlich liegt der Warteplatz, südlich die Tagestrommel.")>

<OBJECT BT-PRACTICE-HAND (IN BT-PRACTICE-FACE) (DESC "Übungszeiger") (SYNONYM HAND ÜBUNGSZEIGER UEBUNGSZEIGER ZEIGER) (ADJECTIVE PRACTICE)
 (FLAGS NDESCBIT TURNBIT) (ACTION BT-PRACTICE-HAND-F)>

<ROOM BT-MINUTE-FRAME (IN ROOMS) (DESC "Minutenrahmen") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-KEY-SHELF)  (EAST TO BT-WIND-ROOM)
 (LDESC "Der Pausenhebel ist in der Mitte seiner Bahn eingefettet und an beiden Enden trocken. Im Norden liegt die Schlüsselablage, im Osten die Aufziehkammer.")>

<OBJECT BT-PAUSE-LEVER (IN BT-MINUTE-FRAME) (DESC "Pausenhebel") (SYNONYM LEVER PAUSENHEBEL HEBEL) (ADJECTIVE PAUSE)
 (FLAGS NDESCBIT) (ACTION BT-PAUSE-LEVER-F)>

<ROOM BT-DAY-DRUM (IN ROOMS) (DESC "Tagestrommel") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-KEY-SHELF)  (NORTH TO BT-PRACTICE-FACE)  (SOUTH TO BT-WIND-ROOM)  (DOWN TO BT-SEAL-LANDING IF BT-WITNESS-DONE ELSE "Der Blindstempel hat noch keinen Abdruck hinterlassen. Die Betriebstreppe bleibt geschlossen.")
 (LDESC "Eine Holztrommel schluckt das Echo des dahinterliegenden Gangs. Westlich liegt die Schlüsselablage, nördlich die Übungsuhr und südlich die Aufziehkammer. Ein Betriebsweg führt hinunter zum Siegelabsatz. Vielleicht ist er noch geschlossen.")>

<OBJECT BT-WOODEN-DRUM (IN BT-DAY-DRUM) (DESC "Holztrommel") (SYNONYM DRUM HOLZTROMMEL TROMMEL) (ADJECTIVE WOODEN)
 (FLAGS NDESCBIT) (ACTION BT-WOODEN-DRUM-F)>

<ROOM BT-WIND-ROOM (IN ROOMS) (DESC "Aufziehkammer") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-MINUTE-FRAME)  (NORTH TO BT-DAY-DRUM)  (EAST TO BT-OPEN-DIALS)
 (LDESC "Die Rückholfeder liegt in einem lockeren Bogen, als wäre ihr die letzte Drehung erspart geblieben. Im Westen liegt der Minutenrahmen, im Norden die Tagestrommel und im Osten die offenen Zifferblätter.")>

<OBJECT BT-RETURN-SPRING (IN BT-WIND-ROOM) (DESC "Rückholfeder") (SYNONYM SPRING RÜCKHOLFEDER RUECKHOLFEDER FEDER) (ADJECTIVE RETURN)
 (FLAGS NDESCBIT) (ACTION BT-RETURN-SPRING-F)>

<ROOM BT-OPEN-DIALS (IN ROOMS) (DESC "Offene Zifferblätter") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-WIND-ROOM)
 (LDESC "Zwei unterschiedlich lange Zeiger am Doppelzifferblatt weisen auf dieselbe blanke Stelle. Die Aufziehkammer liegt westlich.")>

<OBJECT BT-DOUBLE-DIAL (IN BT-OPEN-DIALS) (DESC "Doppelzifferblatt") (SYNONYM DIAL DOPPELZIFFERBLATT ZIFFERBLATT) (ADJECTIVE DOUBLE)
 (FLAGS NDESCBIT READBIT) (ACTION BT-DOUBLE-DIAL-F)>


;"Menders' wing."


<ROOM BT-SCRAP-STEPS (IN ROOMS) (DESC "Papierstufen") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-RAG-TABLE)  (NORTH TO FOLDING)
 (LDESC "Der Resteimer steht mit dem gebrochenen Henkel zur Wand. Der Lumpentisch liegt im Osten, das Faltzimmer im Norden.")>

<OBJECT BT-SCRAP-BUCKET (IN BT-SCRAP-STEPS) (DESC "Resteimer") (SYNONYM BUCKET RESTEIMER EIMER) (ADJECTIVE SCRAP)
 (FLAGS NDESCBIT) (ACTION BT-SCRAP-BUCKET-F)>

<ROOM BT-RAG-TABLE (IN ROOMS) (DESC "Lumpentisch") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-SCRAP-STEPS)  (EAST TO BT-THREAD-ARCH)  (SOUTH TO BT-MENDERS-SEAT)
 (ACTION BT-RAG-TABLE-F)>

<OBJECT BT-LINEN-RIBBON (IN BT-RAG-TABLE) (DESC "Leinenband") (SYNONYM RIBBON LEINENBAND BAND) (ADJECTIVE LINEN)
 (FLAGS NDESCBIT TAKEBIT) (INTERACTIONS "PUT-ON:BT-MENDING-COMB") (ACTION BT-LINEN-RIBBON-F)>

<ROOM BT-THREAD-ARCH (IN ROOMS) (DESC "Fadenbogen") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-RAG-TABLE)  (SOUTH TO BT-PASTE-CORNER)
 (LDESC "Die Fadenführung folgt dem niedrigen Bogen in die Flickräume. Westlich liegt der Lumpentisch, südlich die Kleisterecke.")>

<OBJECT BT-THREAD-GUIDE (IN BT-THREAD-ARCH) (DESC "Fadenführung") (SYNONYM GUIDE FADENFÜHRUNG FADENFUEHRUNG FÜHRUNG) (ADJECTIVE THREAD)
 (FLAGS NDESCBIT) (ACTION BT-THREAD-GUIDE-F)>

<ROOM BT-PASTE-CORNER (IN ROOMS) (DESC "Kleisterecke") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-THREAD-ARCH)  (EAST TO BT-NARROW-PRESS)  (SOUTH TO BT-MAP-DARN)
 (LDESC "Auf dem Kleisterstein ist schwach ein Handabdruck zu sehen. Im Norden liegt der Fadenbogen, im Osten die schmale Presse und im Süden die Kartenflickerei.")>

<OBJECT BT-PASTE-STONE (IN BT-PASTE-CORNER) (DESC "Kleisterstein") (SYNONYM STONE KLEISTERSTEIN STEIN) (ADJECTIVE PASTE)
 (FLAGS NDESCBIT) (ACTION BT-PASTE-STONE-F)>

<ROOM BT-NARROW-PRESS (IN ROOMS) (DESC "Schmale Presse") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-PASTE-CORNER)  (SOUTH TO BT-DARNING-BAY)
 (LDESC "Der Griff der Flickpresse ist lang genug, dass er von beiden Seiten der Bank zu erreichen ist. Die Kleisterecke liegt im Westen, die Stopfnische im Süden.")>

<OBJECT BT-REPAIR-PRESS (IN BT-NARROW-PRESS) (DESC "Flickpresse") (SYNONYM PRESS FLICKPRESSE PRESSE) (ADJECTIVE REPAIR)
 (FLAGS NDESCBIT) (ACTION BT-REPAIR-PRESS-F)>

<ROOM BT-DARNING-BAY (IN ROOMS) (DESC "Stopfnische") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-NARROW-PRESS)  (WEST TO BT-MAP-DARN)
 (LDESC "Der Stopfkamm steckt nahe am Rand, wo ihn beide Hände erreichen. Die schmale Presse liegt nördlich, die Kartenflickerei westlich.")>

<OBJECT BT-MENDING-COMB (IN BT-DARNING-BAY) (DESC "Stopfkamm") (SYNONYM COMB STOPFKAMM KAMM) (ADJECTIVE MENDING)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 12) (ACTION BT-MENDING-COMB-F)>

<ROOM BT-MAP-DARN (IN ROOMS) (DESC "Kartenflickerei") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-DARNING-BAY)  (NORTH TO BT-PASTE-CORNER)  (WEST TO BT-YARN-TURN)
 (LDESC "Die Stickkarte hängt seitlich, damit die unfertige Kante nach unten zeigt. Im Osten liegt die Stopfnische, im Norden die Kleisterecke und im Westen die Garnkehre.")>

<OBJECT BT-STREET-SAMPLER (IN BT-MAP-DARN) (DESC "Stickkarte") (SYNONYM SAMPLER STICKKARTE KARTE) (ADJECTIVE STREET)
 (FLAGS NDESCBIT READBIT) (ACTION BT-STREET-SAMPLER-F)>

<ROOM BT-YARN-TURN (IN ROOMS) (DESC "Garnkehre") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-MAP-DARN)  (NORTH TO BT-MENDERS-SEAT)  (WEST TO BT-CABINET-LEDGE)
 (LDESC "Eine Seite der Garnspule ist flach geworden, weil sie zu lange an derselben Stelle lag. Im Osten ist die Kartenflickerei, im Norden die Flickbank und im Westen der Schranksims.")>

<OBJECT BT-LOOSE-BOBBIN (IN BT-YARN-TURN) (DESC "Garnspule") (SYNONYM BOBBIN GARNSPULE SPULE) (ADJECTIVE LOOSE)
 (FLAGS NDESCBIT) (ACTION BT-LOOSE-BOBBIN-F)>

<ROOM BT-MENDERS-SEAT (IN ROOMS) (DESC "Flickbank") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BT-YARN-TURN)  (WEST TO BT-LAST-SEAM)  (NORTH TO BT-RAG-TABLE)
 (LDESC "Das Nähkissen senkt sich nach innen gerade so weit, dass eine fallende Nadel darauf liegen bleibt. Im Süden liegt die Garnkehre, im Westen die letzte Naht und im Norden der Lumpentisch.")>

<OBJECT BT-TWO-HAND-CUSHION (IN BT-MENDERS-SEAT) (DESC "Nähkissen") (SYNONYM CUSHION NÄHKISSEN NAEHKISSEN KISSEN) (ADJECTIVE TWO-HAND)
 (FLAGS NDESCBIT) (ACTION BT-TWO-HAND-CUSHION-F)>

<ROOM BT-LAST-SEAM (IN ROOMS) (DESC "Letzte Naht") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-MENDERS-SEAT)  (SOUTH TO BT-CABINET-LEDGE)
 (LDESC "Ein leerer Einband liegt flach auf der letzten Werkbank. Jemand hat ihn sorgfältig hingelegt, statt ihn wegzuräumen. Die Flickbank liegt im Osten, der Schranksims im Süden.")>

<OBJECT BT-EMPTY-BINDING (IN BT-LAST-SEAM) (DESC "Bucheinband") (SYNONYM BINDING BUCHEINBAND EINBAND) (ADJECTIVE EMPTY)
 (FLAGS NDESCBIT DOORBIT) (ACTION BT-EMPTY-BINDING-F)>

<ROOM BT-CABINET-LEDGE (IN ROOMS) (DESC "Schranksims") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-LAST-SEAM)  (EAST TO BT-YARN-TURN)  (UP TO BT-LAST-LEDGE IF BT-MEND-DONE ELSE "Die Naht am Einband muss erst geflickt sein, ehe du die Luke benutzen kannst.")
 (LDESC "An der Flickliste hängt ein Bleistift an einer Schnur. Er hängt niedrig genug, dass jeder drankommt. Die letzte Naht liegt im Norden, die Garnkehre im Osten. Oben ist der letzte Sims, falls der Betriebsweg offen ist.")>

<OBJECT BT-REPAIR-TALLY (IN BT-CABINET-LEDGE) (DESC "Flickliste") (SYNONYM TALLY FLICKLISTE LISTE) (ADJECTIVE REPAIR)
 (FLAGS NDESCBIT READBIT) (ACTION BT-REPAIR-TALLY-F)>


;"Roof and night reading."


<ROOM BT-MOON-TURN (IN ROOMS) (DESC "Mondkehre") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BT-ROOF-SHELTER)  (WEST TO TERRACE)
 (LDESC "An der hellen Seite der Biegung ragt der Mondhaken weit über dem Handlauf hervor. Südlich liegt der Dachunterstand, westlich die Leseterrasse.")>

<OBJECT BT-MOON-HOOK (IN BT-MOON-TURN) (DESC "Mondhaken") (SYNONYM HOOK MONDHAKEN HAKEN) (ADJECTIVE MOON)
 (FLAGS NDESCBIT) (ACTION BT-MOON-HOOK-F)>

<ROOM BT-ROOF-SHELTER (IN ROOMS) (DESC "Dachunterstand") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-MOON-TURN)  (EAST TO BT-HIGH-VENT)  (SOUTH TO BT-PARAPET-CORNER)
 (LDESC "Die Lampenhaube ist über einen leeren Kasten geneigt. Im Norden ist die Mondkehre, im Osten die Dachlüftung und im Süden die Brüstungsecke.")>

<OBJECT BT-LAMP-HOOD (IN BT-ROOF-SHELTER) (DESC "Lampenhaube") (SYNONYM HOOD LAMPENHAUBE HAUBE) (ADJECTIVE LAMP)
 (FLAGS NDESCBIT DOORBIT) (ACTION BT-LAMP-HOOD-F)>

<ROOM BT-HIGH-VENT (IN ROOMS) (DESC "Dachlüftung") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-ROOF-SHELTER)  (EAST TO BT-DUSK-WATCH)
 (LDESC "Das Fenstergewicht zittert in seinem Rohr, sooft das Dach ausatmet. Westlich liegt der Dachunterstand, östlich die Abendwache.")>

<OBJECT BT-SASH-WEIGHT (IN BT-HIGH-VENT) (DESC "Fenstergewicht") (SYNONYM WEIGHT FENSTERGEWICHT GEWICHT) (ADJECTIVE SASH)
 (FLAGS NDESCBIT) (ACTION BT-SASH-WEIGHT-F)>

<ROOM BT-DUSK-WATCH (IN ROOMS) (DESC "Abendwache") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-HIGH-VENT)  (SOUTH TO BT-BELL-WALK)
 (LDESC "Auf dem linken Tritt liegt der Wachblock aufgeschlagen. Die Dachlüftung liegt im Westen, der Glockengang im Süden.")>

<OBJECT BT-WATCHMANS-PAD (IN BT-DUSK-WATCH) (DESC "Wachblock") (SYNONYM PAD WACHBLOCK BLOCK) (ADJECTIVE WATCHMANS WATCHMAN)
 (FLAGS NDESCBIT READBIT) (ACTION BT-WATCHMANS-PAD-F)>

<ROOM BT-BELL-WALK (IN ROOMS) (DESC "Glockengang") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-DUSK-WATCH)  (WEST TO BT-GUARD-COT)  (SOUTH TO BT-STORY-WALL)
 (LDESC "Auf der Glocke ist ein matter Fleck, wo eine Hand den Klang dämpfen kann, ehe er zu laut wird. Im Norden ist die Abendwache, im Westen die Wachkoje und im Süden die Geschichtenwand.")>

<OBJECT BT-LOUVER-BELL (IN BT-BELL-WALK) (DESC "Lamellenglocke") (SYNONYM BELL LAMELLENGLOCKE GLOCKE) (ADJECTIVE LOUVER)
 (FLAGS NDESCBIT) (ACTION BT-LOUVER-BELL-F)>

<ROOM BT-GUARD-COT (IN ROOMS) (DESC "Wachkoje") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-BELL-WALK)  (WEST TO BT-PARAPET-CORNER)
 (LDESC "Der Glockenschutz ist ein mit dickem Filz gepolsterter Deckel am klingenden Rand. Östlich verläuft der Glockengang, westlich liegt die Brüstungsecke.")>

<OBJECT BT-BELL-GUARD (IN BT-GUARD-COT) (DESC "Glockenschutz") (SYNONYM GUARD GLOCKENSCHUTZ SCHUTZ) (ADJECTIVE BELL)
 (FLAGS NDESCBIT) (ACTION BT-BELL-GUARD-F)>

<ROOM BT-PARAPET-CORNER (IN ROOMS) (DESC "Brüstungsecke") (FLAGS RLANDBIT ONBIT)
 (EAST TO BT-GUARD-COT)  (NORTH TO BT-ROOF-SHELTER)  (SOUTH TO BT-WHOLE-SKY-COURT)
 (LDESC "Das Nachtgeländer biegt sich an der Ecke nach innen, den kleineren Händen entgegen, die sich daran festhalten. Die Wachkoje liegt im Osten, der Dachunterstand im Norden und der Himmelshof im Süden.")>

<OBJECT BT-NIGHT-RAIL (IN BT-PARAPET-CORNER) (DESC "Nachtgeländer") (SYNONYM RAIL NACHTGELÄNDER NACHTGELAENDER GELÄNDER) (ADJECTIVE NIGHT)
 (FLAGS NDESCBIT) (ACTION BT-NIGHT-RAIL-F)>

<ROOM BT-WHOLE-SKY-COURT (IN ROOMS) (DESC "Himmelshof") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-PARAPET-CORNER)  (EAST TO BT-STAR-SHELF)
 (LDESC "Über einer Öffnung in der Mauerkrone hängt die Himmelsklappe an einem Scharnier. Im Norden liegt die Brüstungsecke, im Osten die Sternenablage.")>

<OBJECT BT-SKY-SHUTTER (IN BT-WHOLE-SKY-COURT) (DESC "Himmelsklappe") (SYNONYM SHUTTER HIMMELSKLAPPE KLAPPE) (ADJECTIVE SKY)
 (FLAGS NDESCBIT DOORBIT) (ACTION BT-SKY-SHUTTER-F)>

<ROOM BT-STAR-SHELF (IN ROOMS) (DESC "Sternenablage") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-WHOLE-SKY-COURT)  (EAST TO BT-STORY-WALL)
 (LDESC "Kratzer auf der blanken Schiefertafel werden nur im schrägen Licht sichtbar. Westlich liegt der Himmelshof, östlich die Geschichtenwand.")>

<OBJECT BT-CLEAR-SLATE (IN BT-STAR-SHELF) (DESC "Schiefertafel") (SYNONYM SLATE SCHIEFERTAFEL TAFEL) (ADJECTIVE CLEAR)
 (FLAGS NDESCBIT) (ACTION BT-CLEAR-SLATE-F)>

<ROOM BT-STORY-WALL (IN ROOMS) (DESC "Geschichtenwand") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-STAR-SHELF)  (NORTH TO BT-BELL-WALK)  (SOUTH TO BT-LAST-LEDGE)
 (DOWN TO BT-PAPER-CUT)
 (LDESC "Der bewegliche Wandspiegel ist auf ein tieferes Fenster gerichtet. Nördlich verläuft der Glockengang, westlich liegt die Sternenablage und südlich der letzte Sims. Drei Stufen führen zum Scherenschnittabsatz hinunter.")>

<OBJECT BT-WALL-MIRROR (IN BT-STORY-WALL) (DESC "Wandspiegel") (SYNONYM MIRROR WANDSPIEGEL SPIEGEL) (ADJECTIVE WALL)
 (FLAGS NDESCBIT TURNBIT) (ACTION BT-WALL-MIRROR-F)>

<ROOM BT-LAST-LEDGE (IN ROOMS) (DESC "Letzter Sims") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-STORY-WALL)  (EAST TO BT-BOOK-BRIDGE)
 (DOWN TO BT-CABINET-LEDGE IF BT-MEND-DONE ELSE "Die Naht am Einband muss erst geflickt sein, ehe du die Luke benutzen kannst.")
 (LDESC "Die Nachtliste endet am Falz der letzten Seite. Eine Zeile hätte noch Platz. Im Norden steht die Geschichtenwand. Nach unten führt, falls offen, ein Betriebsweg zum Schranksims. Die kleine Bücherbrücke führt nach Osten.")>

<OBJECT BT-NIGHT-LIST (IN BT-LAST-LEDGE) (DESC "Nachtliste") (SYNONYM LIST NACHTLISTE LISTE) (ADJECTIVE NIGHT)
 (FLAGS NDESCBIT READBIT) (ACTION BT-NIGHT-LIST-F)>

;"A signal for keeping a page open across the alley."

<ROOM BT-PAPER-CUT (IN ROOMS) (DESC "Scherenschnittabsatz") (FLAGS RLANDBIT ONBIT)
 (UP TO BT-STORY-WALL) (EAST TO BT-LOAN-WINDOW)
 (LDESC "Papierschnitte hängen an tief sitzenden Trockenklammern. Die Stufen führen zur Geschichtenwand hinauf. Im Osten liegt das niedrige Leihfenster.")>

<OBJECT BT-DRYING-PEGS (IN BT-PAPER-CUT) (DESC "Trockenklammern")
 (SYNONYM PEGS CLIPS TROCKENKLAMMERN KLAMMERN) (ADJECTIVE WOODEN DRYING) (FLAGS NDESCBIT PLURALBIT) (ACTION BT-DRYING-PEGS-F)>

<OBJECT BT-WAIT-MASK (IN BT-PAPER-CUT) (DESC "Mondschablone")
 (SYNONYM STENCIL MASK CARD MONDSCHABLONE SCHABLONE) (ADJECTIVE TWO-MOON PAPER TWO MOON)
 (FLAGS TAKEBIT READBIT) (FDESC "Auf der Stufe liegt eine steife Karte mit zwei mondförmigen Löchern.")
 (ACTION BT-WAIT-MASK-F)>

<ROOM BT-LOAN-WINDOW (IN ROOMS) (DESC "Niedriges Leihfenster") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-PAPER-CUT) (SOUTH TO BT-BOOK-BRIDGE)
 (ACTION BT-LOAN-WINDOW-F)>

<OBJECT BT-LOW-PANE (IN BT-LOAN-WINDOW) (DESC "Fensterscheibe")
 (SYNONYM PANE WINDOW FENSTERSCHEIBE SCHEIBE FENSTER) (ADJECTIVE LOW) (FLAGS NDESCBIT) (ACTION BT-LOW-PANE-F)>

<OBJECT BT-LOW-BLIND (IN BT-LOAN-WINDOW) (DESC "Fensterrollo")
 (SYNONYM BLIND SHADE FENSTERROLLO ROLLO) (ADJECTIVE GREEN) (FLAGS NDESCBIT DOORBIT) (ACTION BT-LOW-BLIND-F)>

<OBJECT BT-MASK-SLOT (IN BT-LOAN-WINDOW) (DESC "Fensterschlitz")
 (SYNONYM SLOT FRAME GROOVE FENSTERSCHLITZ SCHLITZ) (ADJECTIVE WINDOW LITTLE)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION BT-MASK-SLOT-F)>

<ROOM BT-BOOK-BRIDGE (IN ROOMS) (DESC "Kleine Bücherbrücke") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-LOAN-WINDOW) (WEST TO BT-LAST-LEDGE)
 (LDESC "Die Brücke ist gerade breit genug, um aneinander vorbeizukommen. An einer Leine quer über die Gasse hängt tief der Rückgabekorb. Im Norden ist das niedrige Leihfenster, im Westen der letzte Sims.")>

<OBJECT BT-RETURN-BASKET (IN BT-BOOK-BRIDGE) (DESC "Rückgabekorb")
 (SYNONYM BASKET WIRE RÜCKGABEKORB RUECKGABEKORB KORB) (ADJECTIVE RETURN WICKER)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION BT-RETURN-BASKET-F)>

<OBJECT BT-LOW-REPLY (IN BT-RETURN-BASKET) (DESC "Antwortzettel")
 (SYNONYM SLIP REPLY NOTE ANTWORTZETTEL ANTWORT ZETTEL) (ADJECTIVE LITTLE REPLY PENCIL)
 (FLAGS TAKEBIT READBIT INVISIBLE) (ACTION BT-LOW-REPLY-F)>

;"The old fittings passage joins the appeals bench to the bakery stairs."

<ROOM BT-FITTING-DOOR (IN ROOMS) (DESC "Terminstufe") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-APPEALS-SEAT) (EAST TO BT-LAST-FITTING) (SOUTH TO BT-GLUE-SHELF)
 (LDESC "Auf einer Hälfte der Stufe ist der Anstrich durchgescheuert. Die Leute warteten immer auf derselben Seite, solange ihnen niemand Platz machte. Im Osten steht die Schusterbank, im Süden die Leimablage, im Norden die Wartebank.")>

<OBJECT BT-FITTING-SLATE (IN BT-FITTING-DOOR) (DESC "Termintafel")
 (SYNONYM SLATE APPOINTMENT TERMINTAFEL TAFEL) (ADJECTIVE APPOINTMENT CHALK)
 (FLAGS NDESCBIT READBIT) (ACTION BT-FITTING-SLATE-F)>

<ROOM BT-LAST-FITTING (IN ROOMS) (DESC "Letzte Anprobe") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-FITTING-DOOR) (EAST TO BT-AWL-TURN) (SOUTH TO BT-QUIET-END)
 (ACTION BT-LAST-FITTING-F)>

<OBJECT BT-FIT-BENCH (IN BT-LAST-FITTING) (DESC "Schusterbank")
 (SYNONYM BENCH SEAT SCHUSTERBANK BANK) (ADJECTIVE FITTING LONG SHORT WOODEN)
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 5)
 (ACTION BT-FIT-BENCH-F)>

<OBJECT BT-FIT-FOOT (IN BT-LAST-FITTING) (DESC "Bankbein")
 (SYNONYM LEG FOOT BANKBEIN BEIN) (ADJECTIVE SHORT BENCH)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 3) (ACTION BT-FIT-FOOT-F)>

<OBJECT BT-EDDA (IN BT-LAST-FITTING) (DESC "Edda")
 (SYNONYM EDDA COBBLER REPAIRER) (ADJECTIVE PATIENT)
 (FLAGS NDESCBIT ACTORBIT OPENBIT) (ACTION BT-EDDA-F)>

<OBJECT BT-RED-BOOT (IN BT-FIT-BENCH) (DESC "roter Stiefel")
 (SYNONYM BOOT SHOE STIEFEL SCHUH) (ADJECTIVE RED CHILD'S SMALL)
 (FLAGS NDESCBIT) (ACTION BT-RED-BOOT-F)>

<ROOM BT-GLUE-SHELF (IN ROOMS) (DESC "Leimablage") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-FITTING-DOOR) (EAST TO BT-QUIET-END)
 (LDESC "Der Leimtopf steht auf einem Untersetzer aus dem Boden einer zerbrochenen Tasse. Die Terminstufe liegt im Norden, das stille Ende des Gangs im Osten.")>

<OBJECT BT-FIT-GLUE (IN BT-GLUE-SHELF) (DESC "Leimtopf")
 (SYNONYM GLUE POT SAUCER LEIMTOPF TOPF LEIM) (ADJECTIVE GLUE)
 (FLAGS NDESCBIT) (ACTION BT-FIT-GLUE-F)>

<ROOM BT-QUIET-END (IN ROOMS) (DESC "Stilles Ende") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BT-LAST-FITTING) (WEST TO BT-GLUE-SHELF) (EAST TO BT-BRUSH-RAIL)
 (LDESC "Ein Quadrat alten Filzes hängt unter dem offenen Oberlicht. Es dämpft das Klappern der Arbeit und lässt die leisen Alltagsgeräusche durch. Die Schusterbank liegt im Norden, die Leimablage im Westen und die Bürstenleiste im Osten.")>

<OBJECT BT-FIT-FELT (IN BT-QUIET-END) (DESC "Filzvorhang")
 (SYNONYM FELT CURTAIN FILZVORHANG VORHANG FILZ) (ADJECTIVE OLD FELT)
 (FLAGS NDESCBIT) (ACTION BT-FIT-FELT-F)>

<ROOM BT-BRUSH-RAIL (IN ROOMS) (DESC "Bürstenleiste") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-QUIET-END) (NORTH TO BT-AWL-TURN)
 (LDESC "Die Stiefelbürste ist an ein Brett geschraubt. Selbst mit einer Tasche in der Hand kann man sie mit dem Fuß benutzen. In der Mitte sind die Borsten fast weg. Im Westen liegt das stille Ende. Nach Norden biegt der Gang um den Ahlenständer.")>

<OBJECT BT-FIT-BRUSH (IN BT-BRUSH-RAIL) (DESC "Stiefelbürste")
 (SYNONYM BRUSH BRISTLES STIEFELBÜRSTE STIEFELBUERSTE BÜRSTE) (ADJECTIVE BOOT)
 (FLAGS NDESCBIT) (ACTION BT-FIT-BRUSH-F)>

<ROOM BT-AWL-TURN (IN ROOMS) (DESC "Ahlenkehre") (FLAGS RLANDBIT ONBIT)
 (WEST TO BT-LAST-FITTING) (EAST TO BT-EMBER-SHELF) (SOUTH TO BT-BRUSH-RAIL)
 (ACTION BT-AWL-TURN-F)>

<OBJECT BT-FIT-AWL-STAND (IN BT-AWL-TURN) (DESC "Ahlenständer")
 (SYNONYM STAND AWL AHLENSTÄNDER AHLENSTAENDER STÄNDER AHLE) (ADJECTIVE AWL WOODEN)
 (FLAGS NDESCBIT) (ACTION BT-FIT-AWL-STAND-F)>
