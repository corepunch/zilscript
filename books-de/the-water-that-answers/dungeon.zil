<ROOM PROFILE-DESK (IN ROOMS) (DESC "Fallakte") (FLAGS RLANDBIT ONBIT) (ACTION PROFILE-DESK-F)>

<OBJECT CARD-DOCTOR (IN PROFILE-DESK) (DESC "Ärztin") (SYNONYM DOCTOR ÄRZTIN AERZTIN ARZT DOKTOR) (FLAGS NDESCBIT) (ACTION CHOOSE-F)>

<OBJECT CARD-REPORTER (IN PROFILE-DESK) (DESC "Reporterin") (SYNONYM REPORTER REPORTERIN) (FLAGS NDESCBIT) (ACTION CHOOSE-F)>

<OBJECT CARD-MECHANIC (IN PROFILE-DESK) (DESC "Mechaniker") (SYNONYM MECHANIC MECHANIKER) (FLAGS NDESCBIT) (ACTION CHOOSE-F)>

<ROOM PUMP-ROOM
 (SOUTH TO WT-SWITCH-BAY) (IN ROOMS) (DESC "Pumpstation") (FLAGS RLANDBIT ONBIT)
  (EAST TO PUMP-LANDING) (ACTION PUMP-ROOM-F)>

<ROOM PUMP-LANDING
 (DOWN TO WT-SURVEY-LANDING)
 (UP TO WT-SIGNAL-SHELTER) (IN ROOMS) (DESC "Treppenabsatz") (FLAGS RLANDBIT ONBIT)
  (WEST TO PUMP-ROOM) (ACTION LANDING-F)>

<OBJECT TAPE (IN PUMP-ROOM) (DESC "Kassette") (SYNONYM TAPE RECORDER RECORDING KASSETTE AUFNAHME) (FLAGS NDESCBIT) (ACTION TAPE-F)>

<OBJECT TRACK (IN PUMP-ROOM) (DESC "zweite Spur") (SYNONYM TRACK SPUR) (ADJECTIVE SECOND ZWEITE)
 (FLAGS NDESCBIT) (ACTION TRACK-F)>

<OBJECT RELAY-BOX (IN PUMP-ROOM) (DESC "Relaisklappe") (SYNONYM COVER KLAPPE) (ADJECTIVE RELAY RELAIS)
 (FLAGS NDESCBIT TOUCHBIT) (ACTION COVER-F)>

<OBJECT TELEPHONE (IN PUMP-LANDING) (DESC "Telefon") (SYNONYM TELEPHONE PHONE TELEFON) (FLAGS NDESCBIT) (ACTION PHONE-F)>

; Ende der Raum- und Objektdeklarationen.

; === Begehbare Erweiterungsbereiche ===

; === SCHALTFELDER ===

<ROOM WT-SWITCH-BAY
 (IN ROOMS) (DESC "Schaltfeld") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine weiße Porzellantafel hängt dort, wo das neue Kabel endet. Die Bedienerkabine liegt im Osten, die Zählerbank im Süden. Die Pumpstation ist im Norden.")
 (EAST TO WT-OPERATOR-BOOTH)
 (SOUTH TO WT-METER-BANK)
 (NORTH TO PUMP-ROOM)>

<OBJECT WT-SWITCH-BAY-PROP
 (IN WT-SWITCH-BAY) (DESC "Schaltplan") (SYNONYM CHART BACKBOARD PLAN TAFEL) (ADJECTIVE WIRING WHITE PORCELAIN WEISS PORZELLAN VERDRAHTUNG)
 (FLAGS NDESCBIT READBIT) (ACTION WT-SWITCH-BAY-PROP-F)>

<ROOM WT-OPERATOR-BOOTH
 (IN ROOMS) (DESC "Bedienerkabine") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein gepolstertes Headset liegt auf einem gefalteten Geschirrtuch, fern der feuchten Wand. Das Schaltfeld liegt im Westen, die Uhrgalerie im Osten. Der Sicherungsraum ist im Süden.")
 (WEST TO WT-SWITCH-BAY)
 (EAST TO WT-CLOCK-GALLERY)
 (SOUTH TO WT-FUSE-ROOM)>

<OBJECT WT-OPERATOR-BOOTH-PROP
 (IN WT-OPERATOR-BOOTH) (DESC "gerissenes Headset") (SYNONYM HEADSET HEADPHONES KOPFHÖRER) (ADJECTIVE CRACKED PADDED GERISSEN GEPOLSTERT)
 (FLAGS NDESCBIT) (ACTION WT-OPERATOR-BOOTH-PROP-F)>

<ROOM WT-CLOCK-GALLERY
 (IN ROOMS) (DESC "Uhrgalerie") (FLAGS RLANDBIT ONBIT)
 (LDESC "Drei Uhren teilen sich eine Kette; die mittlere ist zur Wand gedreht. Die Bedienerkabine liegt im Westen, der Kabelschacht im Süden.")
 (WEST TO WT-OPERATOR-BOOTH)
 (SOUTH TO WT-CABLE-WELL)>

<OBJECT WT-CLOCK-GALLERY-PROP
 (IN WT-CLOCK-GALLERY) (DESC "Messinuhr") (SYNONYM CLOCK CLOCKS UHR UHREN) (ADJECTIVE BRASS MIDDLE MESSING MITTLERE)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-CLOCK-GALLERY-PROP-F)>

<ROOM WT-METER-BANK
 (IN ROOMS) (DESC "Zählerbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Messgerät ragt etwas aus einer Reihe quadratischer Löcher hervor. Der Sicherungsraum liegt im Osten, das Schaltfeld im Norden. Der Patchbalkon ist im Süden.")
 (EAST TO WT-FUSE-ROOM)
 (NORTH TO WT-SWITCH-BAY)
 (SOUTH TO WT-PATCH-BALCONY)>

<OBJECT WT-METER-BANK-PROP
 (IN WT-METER-BANK) (DESC "Ersatzmessgerät") (SYNONYM METER METERS NEEDLE MESSGERÄT ZEIGER) (ADJECTIVE SPARE WHITE ERSATZ WEISS)
 (FLAGS NDESCBIT) (ACTION WT-METER-BANK-PROP-F)>

<ROOM WT-FUSE-ROOM
 (IN ROOMS) (DESC "Sicherungsraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Kabel wurde an einen leeren Sicherungsrahmen gebunden, statt dahinter verlegt. Die Zählerbank liegt im Westen, der Kabelschacht im Osten. Die Bedienerkabine ist im Norden.")
 (WEST TO WT-METER-BANK)
 (EAST TO WT-CABLE-WELL)
 (NORTH TO WT-OPERATOR-BOOTH)>

<OBJECT WT-FUSE-ROOM-PROP
 (IN WT-FUSE-ROOM) (DESC "Brückensicherung") (SYNONYM FUSE FRAME JUMPER SICHERUNG BRÜCKE) (ADJECTIVE BYPASS EMPTY COPPER ÜBERBRÜCKUNG LEER KUPFER)
 (FLAGS NDESCBIT) (ACTION WT-FUSE-ROOM-PROP-F)>

<ROOM WT-CABLE-WELL
 (IN ROOMS) (DESC "Kabelschacht") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Kabelkanäle biegen im gleichen Abstand in den Boden — bis auf einen, der wieder nach oben kommt. Der Sicherungsraum liegt im Westen, die Uhrgalerie im Norden. Der Telefongang führt nach Süden.")
 (WEST TO WT-FUSE-ROOM)
 (NORTH TO WT-CLOCK-GALLERY)
 (SOUTH TO WT-TELEPHONE-WALK)>

<OBJECT WT-CABLE-WELL-PROP
 (IN WT-CABLE-WELL) (DESC "Rückführungskanal") (SYNONYM DUCT CONDUIT DUCTS KANAL LEITUNGSROHR) (ADJECTIVE RETURN BROKEN RÜCKFÜHRUNG GEBROCHEN)
 (FLAGS NDESCBIT) (ACTION WT-CABLE-WELL-PROP-F)>

<ROOM WT-PATCH-BALCONY
 (IN ROOMS) (DESC "Patchbalkon") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Balkon verläuft entlang der Schaltrahmen auf Augenhöhe eines Wahlschalters. Der Gegenrelaisraum liegt im Osten, die Zählerbank im Norden.")
 (EAST TO WT-COUNTER-RELAY)
 (NORTH TO WT-METER-BANK)>

<OBJECT WT-PATCH-BALCONY-PROP
 (IN WT-PATCH-BALCONY) (DESC "Patchhebel") (SYNONYM LEVER SELECTOR HEBEL WAHLSCHALTER) (ADJECTIVE PATCH CHALK KREIDE)
 (FLAGS NDESCBIT) (ACTION WT-PATCH-BALCONY-PROP-F)>

<ROOM WT-COUNTER-RELAY
 (IN ROOMS) (DESC "Gegenrelaisraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Boden summt, ohne zu schwingen. Eine Bakelitwand hält einen Luftspalt zwischen den Schienen. Der Patchbalkon liegt im Westen, der Telefongang im Osten.")
 (WEST TO WT-PATCH-BALCONY)
 (EAST TO WT-TELEPHONE-WALK)>

<OBJECT WT-COUNTER-RELAY-PROP
 (IN WT-COUNTER-RELAY) (DESC "nummerierter Nebenschluss") (SYNONYM SHUNT DIVIDER NEBENSCHLUSS TRENNWAND) (ADJECTIVE NUMBERED BRASS BAKELITE NUMMERIERT MESSING BAKELIT)
 (FDESC "Hier lässt sich ein nummerierter Nebenschluss erreichen.") (FLAGS TAKEBIT) (ACTION WT-COUNTER-RELAY-PROP-F)>

<ROOM WT-TELEPHONE-WALK
 (IN ROOMS) (DESC "Telefongang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine gewachste Schnur läuft hinter einer handgroßen Verkleidungsplatte entlang. Der Gegenrelaisraum liegt im Westen, der Kabelschacht im Norden. Der Abrechnungsraum ist oben.")
 (WEST TO WT-COUNTER-RELAY)
 (NORTH TO WT-CABLE-WELL)
 (UP TO WT-BILLING-ROOM)>

<OBJECT WT-TELEPHONE-WALK-PROP
 (IN WT-TELEPHONE-WALK) (DESC "Inspektionsplatte") (SYNONYM PLATE CORD PLATTE SCHNUR) (ADJECTIVE INSPECTION HAND WAXED INSPEKTION GEWACHST)
 (FLAGS NDESCBIT) (ACTION WT-TELEPHONE-WALK-PROP-F)>

; === VERMESSUNGSGANG ===

<ROOM WT-SURVEY-LANDING
 (IN ROOMS) (DESC "Vermessungsabsatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Treppe mündet in einen Gang, der nach nassem Kreide riecht, mit einem Reliefplan am Geländer. Der Weg gabelt sich — nach Osten zur Hochwassermarke, nach Süden zur Flutschleuse. Der Treppenabsatz liegt oben.")
 (EAST TO WT-HIGH-MARK)
 (SOUTH TO WT-FLOOD-DOOR)
 (UP TO PUMP-LANDING)>

<OBJECT WT-SURVEY-LANDING-PROP
 (IN WT-SURVEY-LANDING) (DESC "Reliefplan") (SYNONYM PLAN MAP KARTE RELIEFKARTE) (ADJECTIVE RAISED RELIEF ERHÖHT)
 (FLAGS NDESCBIT) (ACTION WT-SURVEY-LANDING-PROP-F)>

<ROOM WT-HIGH-MARK
 (IN ROOMS) (DESC "Hochwassermarke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein gemaserter Eichenstab steckt knöcheltief in einer weißen Mineralablagerung. Der Vermessungsabsatz liegt im Westen, die Steinmessung im Osten.")
 (WEST TO WT-SURVEY-LANDING)
 (EAST TO WT-STONE-GAGE)>

<OBJECT WT-HIGH-MARK-PROP
 (IN WT-HIGH-MARK) (DESC "Eichenstab") (SYNONYM STAVE MARK STAFF STAB MESSSTAB) (ADJECTIVE OAK RULED EICHE GEMARKT)
 (FLAGS NDESCBIT READBIT) (ACTION WT-HIGH-MARK-PROP-F)>

<ROOM WT-STONE-GAGE
 (IN ROOMS) (DESC "Steinmessung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Wand ist bis Hüfthöhe blass und darüber schwarz. Auf halber Höhe sitzt eine gerahmte Messkala. Die Hochwassermarke liegt im Westen, der Rissraum im Süden.")
 (WEST TO WT-HIGH-MARK)
 (SOUTH TO WT-CRACK-ROOM)>

<OBJECT WT-STONE-GAGE-PROP
 (IN WT-STONE-GAGE) (DESC "Wandpegel") (SYNONYM GAUGE GAGE FACE PEGEL SKALA) (ADJECTIVE WALL MEASURING BOXED WAND MESSEND GERAHMT)
 (FLAGS NDESCBIT) (ACTION WT-STONE-GAGE-PROP-F)>

<ROOM WT-FLOOD-DOOR
 (IN ROOMS) (DESC "Flutschleuse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier ist die erhöhte Granitschwelle breit genug, um mit beiden Füßen darauf zu stehen. Der Weg gabelt sich — nach Osten zum Vermessungsbett, nach Norden zum Vermessungsabsatz. Die Abflusskurve ist im Süden.")
 (EAST TO WT-SURVEY-BED)
 (NORTH TO WT-SURVEY-LANDING)
 (SOUTH TO WT-OUTFLOW-BEND)>

<OBJECT WT-FLOOD-DOOR-PROP
 (IN WT-FLOOD-DOOR) (DESC "eisernes Sieltürchen") (SYNONYM TIDEGATE DOOR SILL SCHLEUSE SCHWELLE) (ADJECTIVE IRON CAST GRANITE EISEN GEGOSSEN GRANIT)
 (FLAGS NDESCBIT) (ACTION WT-FLOOD-DOOR-PROP-F)>

<ROOM WT-SURVEY-BED
 (IN ROOMS) (DESC "Vermessungsbett") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kupfermarken wurden in die Mündung eines trockenen Kanals geprägt. Die Flutschleuse liegt im Westen, der Rissraum im Osten. Der Horst ist im Süden.")
 (WEST TO WT-FLOOD-DOOR)
 (EAST TO WT-CRACK-ROOM)
 (SOUTH TO WT-ROOST)>

<OBJECT WT-SURVEY-BED-PROP
 (IN WT-SURVEY-BED) (DESC "Festpunktbolzen") (SYNONYM PEG STUD MARKS BOLZEN MARKIERUNG) (ADJECTIVE DATUM COPPER REFERENCE KUPFER REFERENZ)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-SURVEY-BED-PROP-F)>

<ROOM WT-CRACK-ROOM
 (IN ROOMS) (DESC "Rissraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jeder Haarriss führt zu einer Glasscheibe, die über einer Fuge geklemmt ist. Das Vermessungsbett liegt im Westen, die Steinmessung im Norden. Der Kartenschrank ist im Süden. Der Inselzugang liegt oben.")
 (WEST TO WT-SURVEY-BED)
 (NORTH TO WT-STONE-GAGE)
 (SOUTH TO WT-MAP-CABINET)
 (UP TO WT-ISLAND-APPROACH)>

<OBJECT WT-CRACK-ROOM-PROP
 (IN WT-CRACK-ROOM) (DESC "Rissglas") (SYNONYM GLASS GAUGE SHEET GLAS SCHEIBE) (ADJECTIVE TRAVEL MICROMETER MIKROMETER)
 (FLAGS NDESCBIT) (ACTION WT-CRACK-ROOM-PROP-F)>

<ROOM WT-OUTFLOW-BEND
 (IN ROOMS) (DESC "Abflusskurve") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Kanal biegt sich in eine Reihe tiefer Löffelmarken. Ein Gummiblechbalg liegt unter einem Klotz eingeklemmt. Der Horst liegt im Osten, die Flutschleuse im Norden.")
 (EAST TO WT-ROOST)
 (NORTH TO WT-FLOOD-DOOR)>

<OBJECT WT-OUTFLOW-BEND-PROP
 (IN WT-OUTFLOW-BEND) (DESC "Prüfbalg") (SYNONYM BELLOWS PIPE BALG ROHR) (ADJECTIVE TEST RUBBER DRY PRÜF GUMMI TROCKEN)
 (FLAGS NDESCBIT) (ACTION WT-OUTFLOW-BEND-PROP-F)>

<ROOM WT-ROOST
 (IN ROOMS) (DESC "Horst") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hoch am Laufsteg endet eine Reihe kleiner weißer Marken an einer bemalten Sprosse. Die Abflusskurve liegt im Westen, der Kartenschrank im Osten. Das Vermessungsbett ist im Norden.")
 (WEST TO WT-OUTFLOW-BEND)
 (EAST TO WT-MAP-CABINET)
 (NORTH TO WT-SURVEY-BED)>

<OBJECT WT-ROOST-PROP
 (IN WT-ROOST) (DESC "Höhenstreifen") (SYNONYM STRIP MARKS RUNGS STREIFEN MARKIERUNGEN) (ADJECTIVE HEIGHT PAINTED HÖHE BEMALT)
 (FLAGS NDESCBIT READBIT) (ACTION WT-ROOST-PROP-F)>

<ROOM WT-MAP-CABINET
 (IN ROOMS) (DESC "Kartenschrank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein stählerner Kartenschrank steht geschlossen unter einem kleinen emaillierten Pilzlicht. Der Horst liegt im Westen, der Rissraum im Norden. Die Unterweisungshalle ist im Süden.")
 (WEST TO WT-ROOST)
 (NORTH TO WT-CRACK-ROOM)
 (SOUTH TO WT-INSTRUCTION-HALL)>

<OBJECT WT-MAP-CABINET-PROP
 (IN WT-MAP-CABINET) (DESC "Stahlschrank") (SYNONYM CABINET TRACING SCHRANK PAUSE) (ADJECTIVE STEEL MAP STAHL KARTE)
 (FLAGS NDESCBIT) (ACTION WT-MAP-CABINET-PROP-F)>

; === ÜBUNGSBEREICH ===

<ROOM WT-INSTRUCTION-HALL
 (IN ROOMS) (DESC "Unterweisungshalle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Gummifußabdrücke enden an einem hüfthohen Demonstrationsständer. Die Hörbank liegt im Osten, der Rettungsmittelspeicher im Süden. Der Kartenschrank ist im Norden.")
 (EAST TO WT-HEARING-BENCH)
 (SOUTH TO WT-LIFELINE-STORE)
 (NORTH TO WT-MAP-CABINET)>

<OBJECT WT-INSTRUCTION-HALL-PROP
 (IN WT-INSTRUCTION-HALL) (DESC "Demonstrationsständer") (SYNONYM STAND RIG STÄNDER MODELL) (ADJECTIVE DEMONSTRATION MOCK DEMONSTRATIONS ATTRAPPEN)
 (FLAGS NDESCBIT) (ACTION WT-INSTRUCTION-HALL-PROP-F)>

<ROOM WT-HEARING-BENCH
 (IN ROOMS) (DESC "Hörbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Watte ist in den Ohrmuscheln eines Tischgehörprüfgeräts vergilbt. Die Unterweisungshalle liegt im Westen, die Rettungsattrappe im Osten.")
 (WEST TO WT-INSTRUCTION-HALL)
 (EAST TO WT-RESCUE-MOCKUP)>

<OBJECT WT-HEARING-BENCH-PROP
 (IN WT-HEARING-BENCH) (DESC "Stimmgabel") (SYNONYM FORK RIG GABEL PRÜFGERÄT) (ADJECTIVE HEARING TABLETOP TISCH HÖRPRÜF)
 (FLAGS NDESCBIT) (ACTION WT-HEARING-BENCH-PROP-F)>

<ROOM WT-RESCUE-MOCKUP
 (IN ROOMS) (DESC "Rettungsattrappe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein trockener Mannlochdeckel sitzt in einem Sperrholzboden. Daneben liegt ein ausgebreitetes Rettungsgeschirr. Die Hörbank liegt im Westen, der Atemschutzübungsraum im Süden.")
 (WEST TO WT-HEARING-BENCH)
 (SOUTH TO WT-BREATHING-RIG)>

<OBJECT WT-RESCUE-MOCKUP-PROP
 (IN WT-RESCUE-MOCKUP) (DESC "Rettungsgeschirr") (SYNONYM HARNESS WEBBING GESCHIRR GURT) (ADJECTIVE RESCUE RETURN RETTUNGS)
 (FLAGS NDESCBIT) (ACTION WT-RESCUE-MOCKUP-PROP-F)>

<ROOM WT-LIFELINE-STORE
 (IN ROOMS) (DESC "Rettungsmittelspeicher") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine kleine Wickeltrommel steht dort, wo die Leine ohne Türquerung ausgespult werden kann. Die Ausbilderkabine liegt im Osten, die Unterweisungshalle im Norden. Die Absetzhelling ist im Süden.")
 (EAST TO WT-INSTRUCTOR-BOX)
 (NORTH TO WT-INSTRUCTION-HALL)
 (SOUTH TO WT-LAUNCH-GANTRY)>

<OBJECT WT-LIFELINE-STORE-PROP
 (IN WT-LIFELINE-STORE) (DESC "Wickeltrommel") (SYNONYM DRUM CRANK WINCH TROMMEL KURBEL WINDE) (ADJECTIVE WINDING SMALL KLEIN WICKEL)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-LIFELINE-STORE-PROP-F)>

<ROOM WT-INSTRUCTOR-BOX
 (IN ROOMS) (DESC "Ausbilderkabine") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein blecherner Zeigestab ist neben dem Stummel einer beschrifteten Schiefertafel befestigt. Der Rettungsmittelspeicher liegt im Westen, der Atemschutzübungsraum im Osten.")
 (WEST TO WT-LIFELINE-STORE)
 (EAST TO WT-BREATHING-RIG)>

<OBJECT WT-INSTRUCTOR-BOX-PROP
 (IN WT-INSTRUCTOR-BOX) (DESC "Ausbildungstafel") (SYNONYM SLATE POINTER TAFEL ZEIGESTAB) (ADJECTIVE INSTRUCTION TIN MARKED BLECHERN BESCHRIFTET)
 (FLAGS NDESCBIT READBIT) (ACTION WT-INSTRUCTOR-BOX-PROP-F)>

<ROOM WT-BREATHING-RIG
 (IN ROOMS) (DESC "Atemschutzübungsraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Leinwandhaube hängt schlaff neben einem staubbedeckten Messgerät. Die Ausbilderkabine liegt im Westen, die Rettungsattrappe im Norden. Das Bewertungspult ist im Süden.")
 (WEST TO WT-INSTRUCTOR-BOX)
 (NORTH TO WT-RESCUE-MOCKUP)
 (SOUTH TO WT-ASSESSMENT-DESK)>

<OBJECT WT-BREATHING-RIG-PROP
 (IN WT-BREATHING-RIG) (DESC "Leinwandhaube") (SYNONYM HOOD PATCH HAUBE KAPPE) (ADJECTIVE CANVAS LEINWAND)
 (FLAGS NDESCBIT) (ACTION WT-BREATHING-RIG-PROP-F)>

<ROOM WT-LAUNCH-GANTRY
 (IN ROOMS) (DESC "Absetzhelling") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das kleine Bootsübungsgerät hängt an einem Einschienenbahn, die an einer Seite gelb lackiert ist. Das Spülgestell liegt im Osten, der Rettungsmittelspeicher im Norden.")
 (EAST TO WT-WASHDOWN-RACK)
 (NORTH TO WT-LIFELINE-STORE)>

<OBJECT WT-LAUNCH-GANTRY-PROP
 (IN WT-LAUNCH-GANTRY) (DESC "Absetzriegel") (SYNONYM CATCH SPRING RIEGEL FEDER) (ADJECTIVE LAUNCH SPRING ABSETZ)
 (FLAGS NDESCBIT) (ACTION WT-LAUNCH-GANTRY-PROP-F)>

<ROOM WT-WASHDOWN-RACK
 (IN ROOMS) (DESC "Spülgestell") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter gebogenen Sprühköpfen gibt es ein sauberes Quadrat zwischen alten Wasserrändern. Die Absetzhelling liegt im Westen, das Bewertungspult im Osten.")
 (WEST TO WT-LAUNCH-GANTRY)
 (EAST TO WT-ASSESSMENT-DESK)>

<OBJECT WT-WASHDOWN-RACK-PROP
 (IN WT-WASHDOWN-RACK) (DESC "Namenspatch") (SYNONYM PATCH RACK SHELF AUFNÄHER REGAL) (ADJECTIVE NAME WHITE CLOTH WEISS STOFF)
 (FDESC "Hier lässt sich ein Namenspatch erreichen.") (FLAGS TAKEBIT) (ACTION WT-WASHDOWN-RACK-PROP-F)>

<ROOM WT-ASSESSMENT-DESK
 (IN ROOMS) (DESC "Bewertungspult") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Inventarzählung ist in einen eisernen Rahmen geritzt, der direkt an der Wand verschraubt ist. Das Spülgestell liegt im Westen, der Atemschutzübungsraum im Norden.")
 (WEST TO WT-WASHDOWN-RACK)
 (NORTH TO WT-BREATHING-RIG)>

<OBJECT WT-ASSESSMENT-DESK-PROP
 (IN WT-ASSESSMENT-DESK) (DESC "Ausbildungsregister") (SYNONYM REGISTER FRAME REGISTER RAHMEN) (ADJECTIVE TRAINING IRON SAFETY AUSBILDUNGS EISEN SICHERHEIT)
 (FLAGS NDESCBIT READBIT) (ACTION WT-ASSESSMENT-DESK-PROP-F)>

; === KLEINE INSEL ===

<ROOM WT-ISLAND-APPROACH
 (IN ROOMS) (DESC "Inselzugang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Station schrumpft hinter dir durch eine runde Luke. Eine windgespaltene Markierung hängt über der kurzen Überfahrt. Die Schuttrampe liegt im Osten, das Schilfbett im Süden. Der Rissraum ist unten.")
 (EAST TO WT-RUBBLE-SLIP)
 (SOUTH TO WT-REED-BED)
 (DOWN TO WT-CRACK-ROOM)>

<OBJECT WT-ISLAND-APPROACH-PROP
 (IN WT-ISLAND-APPROACH) (DESC "Windmarke") (SYNONYM MARKER PLATE MARKIERUNG SCHILD) (ADJECTIVE SPLIT WIND-SPLIT IRON EISEN GESPALTEN)
 (FLAGS NDESCBIT READBIT) (ACTION WT-ISLAND-APPROACH-PROP-F)>

<ROOM WT-RUBBLE-SLIP
 (IN ROOMS) (DESC "Schuttrampe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kleine Steine wurden von einem schweren Gummischuh aus der Startbahn gestrichen. Der Inselzugang liegt im Westen, die Probentmulde im Osten.")
 (WEST TO WT-ISLAND-APPROACH)
 (EAST TO WT-SAMPLERS-NOOK)>

<OBJECT WT-RUBBLE-SLIP-PROP
 (IN WT-RUBBLE-SLIP) (DESC "Eisenwiege") (SYNONYM CRADLE TRACK WIEGE SCHIENE) (ADJECTIVE IRON SLOPING EISEN GENEIGT)
 (FLAGS NDESCBIT) (ACTION WT-RUBBLE-SLIP-PROP-F)>

<ROOM WT-SAMPLERS-NOOK
 (IN ROOMS) (DESC "Probentmulde") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Probennehmer mit schwarzer Buchse ist an die Schieferwand geklemmt. Die Schuttrampe liegt im Westen, die Glockenbucht im Süden.")
 (WEST TO WT-RUBBLE-SLIP)
 (SOUTH TO WT-HIDE-OF-BELLS)>

<OBJECT WT-SAMPLERS-NOOK-PROP
 (IN WT-SAMPLERS-NOOK) (DESC "Probendrehknopf") (SYNONYM KNOB SOCKET SAMPLER KNOPF BUCHSE PROBENNEHMER) (ADJECTIVE SAMPLER BLACK SCHWARZ)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-SAMPLERS-NOOK-PROP-F)>

<ROOM WT-REED-BED
 (IN ROOMS) (DESC "Schilfbett") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der schilfige Rand eines Kiesvorsprungs bewegt sich ohne Wind von Ost nach West. Die Spannweite liegt im Osten, der Inselzugang im Norden. Die Rettungsrampe ist im Süden.")
 (EAST TO WT-SPAN-FOOTING)
 (NORTH TO WT-ISLAND-APPROACH)
 (SOUTH TO WT-RESCUE-SLIP)>

<OBJECT WT-REED-BED-PROP
 (IN WT-REED-BED) (DESC "Schilfvorhang") (SYNONYM SCREEN TIE REEDS VORHANG SCHILF) (ADJECTIVE REED WILLOW WEIDE)
 (FLAGS NDESCBIT) (ACTION WT-REED-BED-PROP-F)>

<ROOM WT-SPAN-FOOTING
 (IN ROOMS) (DESC "Spannweite") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein messingener Lagerfuß ist von einem fast unsichtbaren Rinnsaal poliert. Das Schilfbett liegt im Westen, die Glockenbucht im Osten.")
 (WEST TO WT-REED-BED)
 (EAST TO WT-HIDE-OF-BELLS)>

<OBJECT WT-SPAN-FOOTING-PROP
 (IN WT-SPAN-FOOTING) (DESC "Lagerfuß") (SYNONYM FOOT BEARING FUSS LAGER) (ADJECTIVE BEARING BRASS MESSING)
 (FLAGS NDESCBIT) (ACTION WT-SPAN-FOOTING-PROP-F)>

<ROOM WT-HIDE-OF-BELLS
 (IN ROOMS) (DESC "Glockenbucht") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein kleines Glasgefäß eines Kindes wurde umgekehrt über eine elektrische Glocke gestülpt. Die Spannweite liegt im Westen, die Probentmulde im Norden. Die Schindelplatform ist im Süden.")
 (WEST TO WT-SPAN-FOOTING)
 (NORTH TO WT-SAMPLERS-NOOK)
 (SOUTH TO WT-SHINGLE-PERCH)>

<OBJECT WT-HIDE-OF-BELLS-PROP
 (IN WT-HIDE-OF-BELLS) (DESC "Glasgefäß") (SYNONYM JAR BELL GLAS GEFÄSS GLOCKE) (ADJECTIVE GLASS ELECTRIC ELEKTRISCH)
 (FLAGS NDESCBIT) (ACTION WT-HIDE-OF-BELLS-PROP-F)>

<ROOM WT-RESCUE-SLIP
 (IN ROOMS) (DESC "Rettungsrampe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Boden neigt sich zu einem schmalen Absatz und trägt eine lange Gummischleifmarke. Die Tauwerkkammer liegt im Osten, das Schilfbett im Norden.")
 (EAST TO WT-ROPE-LOFT)
 (NORTH TO WT-REED-BED)>

<OBJECT WT-RESCUE-SLIP-PROP
 (IN WT-RESCUE-SLIP) (DESC "Rettungsring") (SYNONYM BUOY ROPE RING LEINE) (ADJECTIVE RING LIFEBUOY RETTUNGS)
 (FLAGS NDESCBIT) (ACTION WT-RESCUE-SLIP-PROP-F)>

<ROOM WT-ROPE-LOFT
 (IN ROOMS) (DESC "Tauwerkkammer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier oben ist das erste trockene Seil der Station. Eine gerollte Jacke liegt dort, wo die Schieferplatten zusammentreffen. Die Rettungsrampe liegt im Westen, die Schindelplatform im Osten. Der Nebellausguck ist oben.")
 (WEST TO WT-RESCUE-SLIP)
 (EAST TO WT-SHINGLE-PERCH)
 (UP TO WT-FOG-LOOKOUT)>

<OBJECT WT-ROPE-LOFT-PROP
 (IN WT-ROPE-LOFT) (DESC "gerollte Jacke") (SYNONYM JACKET CUFF JACKE MANSCHETTE) (ADJECTIVE ROLLED GEROLLT)
 (FLAGS NDESCBIT) (ACTION WT-ROPE-LOFT-PROP-F)>

<ROOM WT-SHINGLE-PERCH
 (IN ROOMS) (DESC "Schindelplatform") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kieselsteine klicken unten, ohne unter der Oberfläche zu verschwinden. Eine Wetterfahne streift die Brüstung. Die Tauwerkkammer liegt im Westen, die Glockenbucht im Norden. Die Relaistreppe liegt im Osten.")
 (WEST TO WT-ROPE-LOFT)
 (NORTH TO WT-HIDE-OF-BELLS)
 (EAST TO WT-RELAY-STAIR)>

<OBJECT WT-SHINGLE-PERCH-PROP
 (IN WT-SHINGLE-PERCH) (DESC "Brüstungsfahne") (SYNONYM VANE PLATE FAHNE WETTERFAHNE) (ADJECTIVE PARAPET SHORT KURZ BRÜSTUNG)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-SHINGLE-PERCH-PROP-F)>

; === SIGNALDEPOT ===

<ROOM WT-RELAY-STAIR
 (IN ROOMS) (DESC "Relaistreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Treppenstufennasen sind die ganze Treppe hinauf aus Kupfer. Auf einer Stufe ist eine Reihe kleiner schwarzer Spulen befestigt. Der Meldungsabsatz liegt im Osten, der Verriegelungskäfig im Süden. Die Schindelpaltform liegt im Westen.")
 (EAST TO WT-MESSAGE-LANDING)
 (SOUTH TO WT-INTERLOCK-CAGE)
 (WEST TO WT-SHINGLE-PERCH)>

<OBJECT WT-RELAY-STAIR-PROP
 (IN WT-RELAY-STAIR) (DESC "Induktionsspule") (SYNONYM COIL COILS SPULE SPULEN) (ADJECTIVE INDUCTION BLACK INDUKTIONS SCHWARZ)
 (FLAGS NDESCBIT) (ACTION WT-RELAY-STAIR-PROP-F)>

<ROOM WT-MESSAGE-LANDING
 (IN ROOMS) (DESC "Meldungsabsatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter einem nummerierten Fenster ragt eine blecherne Lippe hervor. Dahinter bewegt sich ein frischer Papierstreifen langsam... oder scheint es zu. Die Relaistreppe liegt im Westen, die Spillkrone im Osten. Das Anrufregister ist im Süden.")
 (WEST TO WT-RELAY-STAIR)
 (EAST TO WT-CAPSTAN-CROWN)
 (SOUTH TO WT-CALL-REGISTER)>

<OBJECT WT-MESSAGE-LANDING-PROP
 (IN WT-MESSAGE-LANDING) (DESC "Fernschreiberzettel") (SYNONYM SLIP STRIP CARRIAGE STREIFEN ZETTEL) (ADJECTIVE TELETYPE PAPER TIN FERNSCHREIBER PAPIER BLECH)
 (FLAGS NDESCBIT READBIT) (ACTION WT-MESSAGE-LANDING-PROP-F)>

<ROOM WT-CAPSTAN-CROWN
 (IN ROOMS) (DESC "Spillkrone") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein flaches Dach öffnet sich gerade weit genug für eine gedrungene Spindel, die an den Ziegeln gerieben hat. Der Weg gabelt sich — nach Westen zum Meldungsabsatz, nach Süden zur Abwasserleitung.")
 (WEST TO WT-MESSAGE-LANDING)
 (SOUTH TO WT-DRAIN-LOOM)>

<OBJECT WT-CAPSTAN-CROWN-PROP
 (IN WT-CAPSTAN-CROWN) (DESC "Dachspill") (SYNONYM CAPSTAN SPINDLE SPILL SPINDEL) (ADJECTIVE ROOF SQUAT DACH GEDRUNGEN)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-CAPSTAN-CROWN-PROP-F)>

<ROOM WT-INTERLOCK-CAGE
 (IN ROOMS) (DESC "Verriegelungskäfig") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Netzwerk aus Bronzestäben endet in einem kurzen Haken, der wie ein krummer Finger wirkt. Das Anrufregister liegt im Osten, die Relaistreppe im Norden. Der Lampenprüfraum ist im Süden.")
 (EAST TO WT-CALL-REGISTER)
 (NORTH TO WT-RELAY-STAIR)
 (SOUTH TO WT-LAMP-TEST)>

<OBJECT WT-INTERLOCK-CAGE-PROP
 (IN WT-INTERLOCK-CAGE) (DESC "Verriegelungsklinke") (SYNONYM PAWL CATCH ROD KLINKE HAKEN STAB) (ADJECTIVE INTERLOCK BRONZE VERRIEGELUNGS)
 (FLAGS NDESCBIT) (ACTION WT-INTERLOCK-CAGE-PROP-F)>

<ROOM WT-CALL-REGISTER
 (IN ROOMS) (DESC "Anrufregister") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine beleuchtete Porzellantafel hat eine gespiegelte Linie, wo jeder Schraubenkopf doppelt wirkt. Der Verriegelungskäfig liegt im Westen, die Abwasserleitung im Osten. Der Meldungsabsatz ist im Norden.")
 (WEST TO WT-INTERLOCK-CAGE)
 (EAST TO WT-DRAIN-LOOM)
 (NORTH TO WT-MESSAGE-LANDING)>

<OBJECT WT-CALL-REGISTER-PROP
 (IN WT-CALL-REGISTER) (DESC "Anrufzähler") (SYNONYM COUNTER PANEL ZÄHLER TAFEL) (ADJECTIVE CALL PORCELAIN LIT PORZELLAN BELEUCHTET)
 (FLAGS NDESCBIT READBIT) (ACTION WT-CALL-REGISTER-PROP-F)>

<ROOM WT-DRAIN-LOOM
 (IN ROOMS) (DESC "Abwasserleitung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier wechselt das Kabel von Grün zu Braun entlang einer Reihe waagerechter Finger. Das Anrufregister liegt im Westen, die Spillkrone im Norden. Die Kupferzisterne ist im Süden.")
 (WEST TO WT-CALL-REGISTER)
 (NORTH TO WT-CAPSTAN-CROWN)
 (SOUTH TO WT-COPPER-CISTERN)>

<OBJECT WT-DRAIN-LOOM-PROP
 (IN WT-DRAIN-LOOM) (DESC "Kupferkamm") (SYNONYM COMB LOOM KAMM LEITUNGSTRÄGER) (ADJECTIVE COPPER KUPFER)
 (FLAGS NDESCBIT) (ACTION WT-DRAIN-LOOM-PROP-F)>

<ROOM WT-LAMP-TEST
 (IN ROOMS) (DESC "Lampenprüfraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine einzelne Notglühbirne steckt in einem zerstörten Sockelgehäuse. Die Aufnahmenische liegt im Osten, der Verriegelungskäfig im Norden.")
 (EAST TO WT-RECORDER-NICHE)
 (NORTH TO WT-INTERLOCK-CAGE)>

<OBJECT WT-LAMP-TEST-PROP
 (IN WT-LAMP-TEST) (DESC "Bernsteinlampe") (SYNONYM LAMP LIGHTBULB SOCKET LAMPE GLÜHBIRNE SOCKEL) (ADJECTIVE AMBER EMERGENCY BERNSTEIN NOTFALL)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-LAMP-TEST-PROP-F)>

<ROOM WT-RECORDER-NICHE
 (IN ROOMS) (DESC "Aufnahmenische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Führungsrolle sitzt außer Linie mit den anderen. Der Lampenprüfraum liegt im Westen, die Kupferzisterne im Osten.")
 (WEST TO WT-LAMP-TEST)
 (EAST TO WT-COPPER-CISTERN)>

<OBJECT WT-RECORDER-NICHE-PROP
 (IN WT-RECORDER-NICHE) (DESC "blauer Vorspann") (SYNONYM LEADER TAPE ROLLER VORSPANN BAND ROLLE) (ADJECTIVE BLUE LOOSE BLAU LOCKER)
 (FDESC "Hier lässt sich ein blauer Vorspann erreichen.") (FLAGS TAKEBIT) (ACTION WT-RECORDER-NICHE-PROP-F)>

<ROOM WT-COPPER-CISTERN
 (IN ROOMS) (DESC "Kupferzisterne") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein abgedecktes Wasserbecken ist mit dünnem gehämmertem Kupfer überdacht. Die Aufnahmenische liegt im Westen, die Abwasserleitung im Norden. Der Schwellenkorridor liegt unten.")
 (WEST TO WT-RECORDER-NICHE)
 (NORTH TO WT-DRAIN-LOOM)
 (DOWN TO WT-SILL-CORRIDOR)>

<OBJECT WT-COPPER-CISTERN-PROP
 (IN WT-COPPER-CISTERN) (DESC "Schwimmerarm") (SYNONYM ARM FLOAT SCHWIMMER HEBEL) (ADJECTIVE FLOAT HAMMERED COPPER GEHÄMMERT KUPFER)
 (FLAGS NDESCBIT) (ACTION WT-COPPER-CISTERN-PROP-F)>

; === SCHLEUSENKAMMERN ===

<ROOM WT-SILL-CORRIDOR
 (IN ROOMS) (DESC "Schwellenkorridor") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der weißgetünchte Gang wird merklich schmaler auf eine breite hölzerne Scheibe zu, die auf Schulterhöhe hängt. Die Ausgleichsgrube liegt im Osten, der Entlastungskanal im Süden. Die Kupferzisterne ist oben.")
 (EAST TO WT-BALANCING-PIT)
 (SOUTH TO WT-RELIEF-CHANNEL)
 (UP TO WT-COPPER-CISTERN)>

<OBJECT WT-SILL-CORRIDOR-PROP
 (IN WT-SILL-CORRIDOR) (DESC "Holzscheibe") (SYNONYM DISK DISC BOARD SCHEIBE BRETT) (ADJECTIVE WOODEN WARNING HOLZ WARNUNG)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-SILL-CORRIDOR-PROP-F)>

<ROOM WT-BALANCING-PIT
 (IN ROOMS) (DESC "Ausgleichsgrube") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Gegengewicht hängt eine Stufe über dem Beton — dort, wo das geschlossene Schiebertor es lassen sollte. Der Schwellenkorridor führt nach Westen, der Handriegel nach Osten.")
 (WEST TO WT-SILL-CORRIDOR)
 (EAST TO WT-HAND-LATCH)>

<OBJECT WT-BALANCING-PIT-PROP
 (IN WT-BALANCING-PIT) (DESC "aufgehängtes Gewicht") (SYNONYM WEIGHT COUNTERWEIGHT GEWICHT GEGENGEWICHT) (ADJECTIVE SUSPENDED CONCRETE AUFGEHÄNGT BETON)
 (FLAGS NDESCBIT) (ACTION WT-BALANCING-PIT-PROP-F)>

<ROOM WT-HAND-LATCH
 (IN ROOMS) (DESC "Handriegel") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei Ringe aus Messingschraubenmarken umgeben einen handbetätigten Riegel. Die Ausgleichsgrube liegt im Westen, der Lagergang im Süden.")
 (WEST TO WT-BALANCING-PIT)
 (SOUTH TO WT-BEARING-WALK)>

<OBJECT WT-HAND-LATCH-PROP
 (IN WT-HAND-LATCH) (DESC "Torverschluss") (SYNONYM LATCH RELEASE RIEGEL VERSCHLUSS) (ADJECTIVE GATE MANUAL TOR MANUELL)
 (FLAGS NDESCBIT) (ACTION WT-HAND-LATCH-PROP-F)>

<ROOM WT-RELIEF-CHANNEL
 (IN ROOMS) (DESC "Entlastungskanal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein kleiner Wasserstrahl hat eine Rille um ein geschlossenes Bypassrad gegraben. Der Schleusendurchgang liegt im Osten, der Schwellenkorridor im Norden. Die Wehrbrücke führt nach Süden.")
 (EAST TO WT-GATE-TUNNEL)
 (NORTH TO WT-SILL-CORRIDOR)
 (SOUTH TO WT-WEIR-BRIDGE)>

<OBJECT WT-RELIEF-CHANNEL-PROP
 (IN WT-RELIEF-CHANNEL) (DESC "Entlastungsrad") (SYNONYM WHEEL BYPASS RAD BYPASSRAD) (ADJECTIVE RELIEF SHUT ENTLASTUNGS GESCHLOSSEN)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-RELIEF-CHANNEL-PROP-F)>

<ROOM WT-GATE-TUNNEL
 (IN ROOMS) (DESC "Schleusendurchgang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Geruch von Flussmatt ist hier so scharf wie ein angeschlagenes Streichholz. Eine dünne Bronzebuchse liegt dort, wo eine Antriebswelle verlief. Der Entlastungskanal liegt im Westen, der Lagergang im Osten. Die Blindöffnung ist im Süden.")
 (WEST TO WT-RELIEF-CHANNEL)
 (EAST TO WT-BEARING-WALK)
 (SOUTH TO WT-BLIND-OPENING)>

<OBJECT WT-GATE-TUNNEL-PROP
 (IN WT-GATE-TUNNEL) (DESC "Bronzebuchse") (SYNONYM COLLAR BUSH SHAFT BUCHSE WELLE) (ADJECTIVE BRONZE DRIVE ANTRIEBS)
 (FLAGS NDESCBIT) (ACTION WT-GATE-TUNNEL-PROP-F)>

<ROOM WT-BEARING-WALK
 (IN ROOMS) (DESC "Lagergang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier schwankt das Gitter knapp über einer Stahlgleitschiene mit alten Emailnummern. Der Schleusendurchgang liegt im Westen, der Handriegel im Norden. Der Pralldamm ist im Süden.")
 (WEST TO WT-GATE-TUNNEL)
 (NORTH TO WT-HAND-LATCH)
 (SOUTH TO WT-BAFFLE-YARD)>

<OBJECT WT-BEARING-WALK-PROP
 (IN WT-BEARING-WALK) (DESC "Lagergleitschiene") (SYNONYM SLIDE GRATING GLEITSCHIENE GITTER) (ADJECTIVE BEARING STEEL LAGER STAHL)
 (FLAGS NDESCBIT) (ACTION WT-BEARING-WALK-PROP-F)>

<ROOM WT-WEIR-BRIDGE
 (IN ROOMS) (DESC "Wehrbrücke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein kurzes Gerüst überquert den versiegten Abfluss. Ein Eimer hängt an einer lockeren Kette. Die Blindöffnung liegt im Osten, der Entlastungskanal im Norden.")
 (EAST TO WT-BLIND-OPENING)
 (NORTH TO WT-RELIEF-CHANNEL)>

<OBJECT WT-WEIR-BRIDGE-PROP
 (IN WT-WEIR-BRIDGE) (DESC "Peileimer") (SYNONYM BUCKET CHAIN EIMER KETTE) (ADJECTIVE SOUNDING LOOSE PEIL LOCKER)
 (FLAGS NDESCBIT) (ACTION WT-WEIR-BRIDGE-PROP-F)>

<ROOM WT-BLIND-OPENING
 (IN ROOMS) (DESC "Blindöffnung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier ist das ursprüngliche Portal fast vollständig zugemauert. Ein kleiner Musterbaustein ragt starr aus dem Mörtel hervor. Die Wehrbrücke führt nach Westen, der Pralldamm nach Osten. Der Schleusendurchgang liegt im Norden.")
 (WEST TO WT-WEIR-BRIDGE)
 (EAST TO WT-BAFFLE-YARD)
 (NORTH TO WT-GATE-TUNNEL)>

<OBJECT WT-BLIND-OPENING-PROP
 (IN WT-BLIND-OPENING) (DESC "Musterbaustein") (SYNONYM BRICK PATCH BAUSTEIN ZIEGEL) (ADJECTIVE SAMPLE MUSTER)
 (FLAGS NDESCBIT) (ACTION WT-BLIND-OPENING-PROP-F)>

<ROOM WT-BAFFLE-YARD
 (IN ROOMS) (DESC "Pralldamm") (FLAGS RLANDBIT ONBIT)
 (LDESC "Strömende Luft drückt nasse Blätter gegen ein niederes Gitter und verstummt dann vollkommen. Die Blindöffnung liegt im Westen, der Lagergang im Norden. Die Bypasstreppe führt weiter nach oben.")
 (WEST TO WT-BLIND-OPENING)
 (NORTH TO WT-BEARING-WALK)
 (UP TO WT-BYPASS-STAIR)>

<OBJECT WT-BAFFLE-YARD-PROP
 (IN WT-BAFFLE-YARD) (DESC "Maschenbaffle") (SYNONYM BAFFLE SCREEN BAFFLE GITTER) (ADJECTIVE MESH LOW MASCHEN NIEDRIG)
 (FLAGS NDESCBIT) (ACTION WT-BAFFLE-YARD-PROP-F)>

; === AUSSENZEUGEN-NETZWERK ===

<ROOM WT-SIGNAL-SHELTER
 (IN ROOMS) (DESC "Signalunterstand") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein mattiertes Unterstandslicht lässt die aufgemalten Zahlen über der Bank zu schweben scheinen. Der Wachweg führt nach Osten, die Fährertreppe nach Süden. Der Treppenabsatz liegt unten.")
 (EAST TO WT-WATCH-WALK)
 (SOUTH TO WT-FERRYMAN-S-STEPS)
 (DOWN TO PUMP-LANDING)>

<OBJECT WT-SIGNAL-SHELTER-PROP
 (IN WT-SIGNAL-SHELTER) (DESC "gesplitterte Bank") (SYNONYM BENCH SHELTER BANK UNTERSTAND) (ADJECTIVE SPLINTERED GESPLITTERT)
 (FLAGS NDESCBIT) (ACTION WT-SIGNAL-SHELTER-PROP-F)>

<ROOM WT-WATCH-WALK
 (IN ROOMS) (DESC "Wachweg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Frischer Draht verläuft über einem alten mechanischen Alarm. Die beiden berühren sich nicht. Der Signalunterstand liegt im Westen, die Nachthütte im Osten.")
 (WEST TO WT-SIGNAL-SHELTER)
 (EAST TO WT-NIGHT-HUT)>

<OBJECT WT-WATCH-WALK-PROP
 (IN WT-WATCH-WALK) (DESC "Alarmkabel") (SYNONYM WIRE BELL ALARM DRAHT KLINGEL) (ADJECTIVE ALARM FRESH MECHANICAL FRISCH MECHANISCH)
 (FLAGS NDESCBIT) (ACTION WT-WATCH-WALK-PROP-F)>

<ROOM WT-NIGHT-HUT
 (IN ROOMS) (DESC "Nachthütte") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Eisenbahnnagel hängt schief unter einem runden Zifferblatt. Der Wachweg führt nach Westen, der Nebelausguck nach Süden.")
 (WEST TO WT-WATCH-WALK)
 (SOUTH TO WT-FOG-LOOKOUT)>

<OBJECT WT-NIGHT-HUT-PROP
 (IN WT-NIGHT-HUT) (DESC "Eisenbahnmütze") (SYNONYM CAP DIAL MÜTZE ZIFFERBLATT) (ADJECTIVE RAILWAY ROUND EISENBAHN RUND)
 (FDESC "Hier lässt sich eine Eisenbahnmütze erreichen.") (FLAGS TAKEBIT) (ACTION WT-NIGHT-HUT-PROP-F)>

<ROOM WT-FERRYMAN-S-STEPS
 (IN ROOMS) (DESC "Fährertreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die unterste Stufe ist trocken. Ein blauer Balken wurde über die obere Stufe gezogen, um Fahrzeuge fernzuhalten. Das Bootskontor liegt im Osten, der Signalunterstand im Norden. Der Stapelplatz ist im Süden.")
 (EAST TO WT-BOAT-OFFICE)
 (NORTH TO WT-SIGNAL-SHELTER)
 (SOUTH TO WT-STAITHE-STORE)>

<OBJECT WT-FERRYMAN-S-STEPS-PROP
 (IN WT-FERRYMAN-S-STEPS) (DESC "Absperrbalken") (SYNONYM BEAM TRACK BALKEN SCHIENE) (ADJECTIVE LAUNCH BLUE BLAU ABSPERR)
 (FLAGS NDESCBIT) (ACTION WT-FERRYMAN-S-STEPS-PROP-F)>

<ROOM WT-BOAT-OFFICE
 (IN ROOMS) (DESC "Bootskontor") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Tonbecher trocknet neben einem schmalen Schalter — dem einzigen Schalterfenster, das noch offen steht. Die Fährertreppe liegt im Westen, der Nebelausguck im Osten. Der Zählvorraum ist im Norden.")
 (WEST TO WT-FERRYMAN-S-STEPS)
 (EAST TO WT-FOG-LOOKOUT) (NORTH TO WT-TALLY-PORCH)>

<OBJECT WT-BOAT-OFFICE-PROP
 (IN WT-BOAT-OFFICE) (DESC "Auftragsdocket") (SYNONYM DOCKET ACCOUNT DOCKET BELEG) (ADJECTIVE JOB RETURN AUFTRAGS RÜCK)
 (FLAGS NDESCBIT READBIT) (ACTION WT-BOAT-OFFICE-PROP-F)>

<ROOM WT-FOG-LOOKOUT
 (IN ROOMS) (DESC "Nebelausguck") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Fensterladen klemmt, wo weiße Farbe in seine Führung gelaufen ist. Das Bootskontor liegt im Westen, die Nachthütte im Norden. Die Expeditionsecke ist im Süden. Die Tauwerkkammer liegt unten.")
 (WEST TO WT-BOAT-OFFICE)
 (NORTH TO WT-NIGHT-HUT)
 (SOUTH TO WT-DISPATCH-ALCOVE)
 (DOWN TO WT-ROPE-LOFT)>

<OBJECT WT-FOG-LOOKOUT-PROP
 (IN WT-FOG-LOOKOUT) (DESC "Ausguckladen") (SYNONYM SHUTTER WINDOW FENSTERLADEN FENSTER) (ADJECTIVE LOOKOUT SMALL KLEIN AUSGUCK)
 (FLAGS NDESCBIT) (ACTION WT-FOG-LOOKOUT-PROP-F)>

<ROOM WT-STAITHE-STORE
 (IN ROOMS) (DESC "Stapelplatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Dach ist zu niedrig zum aufrechten Stehen, aber das Wartungshandlauf setzt sich auf Schulterhöhe fort. Der Weg gabelt sich — nach Osten zum Bootshaus, nach Norden zur Fährertreppe.")
 (EAST TO WT-BOATHOUSE)
 (NORTH TO WT-FERRYMAN-S-STEPS)>

<OBJECT WT-STAITHE-STORE-PROP
 (IN WT-STAITHE-STORE) (DESC "Wartungshandlauf") (SYNONYM HANDRAIL TUBE HANDLAUF ROHR) (ADJECTIVE SERVICE LOW WART NIEDRIG)
 (FLAGS NDESCBIT) (ACTION WT-STAITHE-STORE-PROP-F)>

<ROOM WT-BOATHOUSE
 (IN ROOMS) (DESC "Bootshaus") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Bank trägt eine Teebüchse mit einem alltäglichen Deckel. Wasser klopft irgendwo darunter gegen die Wand. Der Stapelplatz liegt im Westen, die Expeditionsecke im Osten. Die Kelchstufe ist im Norden.")
 (WEST TO WT-STAITHE-STORE)
 (EAST TO WT-DISPATCH-ALCOVE) (NORTH TO WT-CUP-STEP)>

<OBJECT WT-BOATHOUSE-PROP
 (IN WT-BOATHOUSE) (DESC "Teebüchse") (SYNONYM TIN LID DOSE DECKEL) (ADJECTIVE TEA TEE)
 (FLAGS NDESCBIT) (ACTION WT-BOATHOUSE-PROP-F)>

<ROOM WT-DISPATCH-ALCOVE
 (IN ROOMS) (DESC "Expeditionsecke") (FLAGS RLANDBIT ONBIT)
 (LDESC "In der Ecke, wo früher Feuer brannte, sitzt ein emailliertes Mikrofongehäuse. Das Bootshaus liegt im Westen, der Nebelausguck im Norden. Die Quaiwende liegt im Osten. Der öffentliche Verstärker ist oben.")
 (WEST TO WT-BOATHOUSE)
 (NORTH TO WT-FOG-LOOKOUT)
 (UP TO WT-PUBLIC-REPEATER) (EAST TO WT-QUAY-TURN)>

<OBJECT WT-DISPATCH-ALCOVE-PROP
 (IN WT-DISPATCH-ALCOVE) (DESC "Notfallhorn") (SYNONYM HORN HOUSING MICROPHONE HORN MIKROFON GEHÄUSE) (ADJECTIVE EMERGENCY ENAMEL NOTFALL EMAILLIERT)
 (FLAGS NDESCBIT) (ACTION WT-DISPATCH-ALCOVE-PROP-F)>

; === DIE ALTE ÖFFENTLICHE LEITUNG ===

<ROOM WT-BILLING-ROOM
 (IN ROOMS) (DESC "Abrechnungsraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein alter Tresen trennt Kontofenster von einem wetterdicht verschlossenen Kasten an der Wand. Der Postfach liegt im Osten, die Bandkammer im Süden. Der Telefongang liegt unten.")
 (EAST TO WT-MAIL-CACHE)
 (SOUTH TO WT-BAND-CHAMBER)
 (DOWN TO WT-TELEPHONE-WALK)>

<OBJECT WT-BILLING-ROOM-PROP
 (IN WT-BILLING-ROOM) (DESC "Kontobuch") (SYNONYM LEDGER BOX BUCH KASTEN) (ADJECTIVE ACCOUNT WEATHER-STRIPPED KONTO WETTERDICHT)
 (FLAGS NDESCBIT READBIT) (ACTION WT-BILLING-ROOM-PROP-F)>

<ROOM WT-MAIL-CACHE
 (IN ROOMS) (DESC "Postfach") (FLAGS RLANDBIT ONBIT)
 (LDESC "Altes Karbid kratzt eine schwarze Ecke in die Unterseite eines zerschlissenen Postregals. Der Abrechnungsraum liegt im Westen, der öffentliche Verstärker im Osten.")
 (WEST TO WT-BILLING-ROOM)
 (EAST TO WT-PUBLIC-REPEATER)>

<OBJECT WT-MAIL-CACHE-PROP
 (IN WT-MAIL-CACHE) (DESC "Poststempelhülle") (SYNONYM SLEEVE RACK HÜLLE REGAL) (ADJECTIVE POSTMARK POSTAL BATTERED POSTSTEMPEL ZERSCHLISSEN)
 (FLAGS NDESCBIT READBIT) (ACTION WT-MAIL-CACHE-PROP-F)>

<ROOM WT-PUBLIC-REPEATER
 (IN ROOMS) (DESC "Öffentlicher Verstärker") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Verstärker steht in einem Wartungshalter, der ihn von der feuchten Wand fernhält. Das Postfach liegt im Westen, der Prüfraum im Süden. Die Expeditionsecke liegt unten.")
 (WEST TO WT-MAIL-CACHE)
 (SOUTH TO WT-PROVING-ROOM)
 (DOWN TO WT-DISPATCH-ALCOVE)>

<OBJECT WT-PUBLIC-REPEATER-PROP
 (IN WT-PUBLIC-REPEATER) (DESC "öffentlicher Verstärker") (SYNONYM REPEATER BRACKET VERSTÄRKER HALTER) (ADJECTIVE PUBLIC SERVICE ÖFFENTLICH WARTUNGS)
 (FLAGS NDESCBIT) (ACTION WT-PUBLIC-REPEATER-PROP-F)>

<ROOM WT-BAND-CHAMBER
 (IN ROOMS) (DESC "Bandkammer") (FLAGS RLANDBIT ONBIT)
 (LDESC "In der Mitte einer dicken weißen Drahtschlaufe in der Wand ist Stehplatz. Die Leitungswerkstatt liegt im Osten, der Abrechnungsraum im Norden. Der Rückführungsflügel ist im Süden.")
 (EAST TO WT-LINE-SHOP)
 (NORTH TO WT-BILLING-ROOM)
 (SOUTH TO WT-RETURN-VANE)>

<OBJECT WT-BAND-CHAMBER-PROP
 (IN WT-BAND-CHAMBER) (DESC "weiße Drahtschlaufe") (SYNONYM LOOP BAND ANTENNA SCHLAUFE ANTENNE) (ADJECTIVE WHITE INSULATED WEISS ISOLIERT)
 (FLAGS NDESCBIT) (ACTION WT-BAND-CHAMBER-PROP-F)>

<ROOM WT-LINE-SHOP
 (IN ROOMS) (DESC "Leitungswerkstatt") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Werkbank mit alten Hobelmessern hat jetzt ein hohes Gestell zum Kabelschneiden. Die Bandkammer liegt im Westen, der Prüfraum im Osten.")
 (WEST TO WT-BAND-CHAMBER)
 (EAST TO WT-PROVING-ROOM)>

<OBJECT WT-LINE-SHOP-PROP
 (IN WT-LINE-SHOP) (DESC "Kabelschneider") (SYNONYM CUTTER FRAME SCHNEIDER GESTELL) (ADJECTIVE SERVICE CABLE WARTUNGS KABEL)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-LINE-SHOP-PROP-F)>

<ROOM WT-PROVING-ROOM
 (IN ROOMS) (DESC "Prüfraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein runder Verschluss kann über ein Betonprüfloch heruntergeschwenkt werden. Die Leitungswerkstatt liegt im Westen, der öffentliche Verstärker im Norden. Die Bypasstreppe liegt im Süden.")
 (WEST TO WT-LINE-SHOP)
 (NORTH TO WT-PUBLIC-REPEATER)
 (SOUTH TO WT-BYPASS-STAIR)>

<OBJECT WT-PROVING-ROOM-PROP
 (IN WT-PROVING-ROOM) (DESC "Gummidichtung") (SYNONYM SEAL HOLE DICHTUNG LOCH) (ADJECTIVE RUBBER CONCRETE GUMMI BETON)
 (FLAGS NDESCBIT) (ACTION WT-PROVING-ROOM-PROP-F)>

<ROOM WT-RETURN-VANE
 (IN ROOMS) (DESC "Rückführungsflügel") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Wetterbrett des offenen Schuppens wurde von einer dünnen Tasterstange blankgerieben. Die Antwortbank liegt im Osten, die Bandkammer im Norden.")
 (EAST TO WT-ANSWER-BENCH)
 (NORTH TO WT-BAND-CHAMBER)>

<OBJECT WT-RETURN-VANE-PROP
 (IN WT-RETURN-VANE) (DESC "Rückführungsflügel") (SYNONYM VANE ROD FLÜGEL STANGE) (ADJECTIVE RETURN RÜCKFÜHR)
 (FLAGS NDESCBIT TURNBIT) (ACTION WT-RETURN-VANE-PROP-F)>

<ROOM WT-ANSWER-BENCH
 (IN ROOMS) (DESC "Antwortbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Federsitz senkt sich neben einer mit Negativen bedeckten Tonschreibtafel. Der Rückführungsflügel liegt im Westen, die Bypasstreppe im Osten.")
 (WEST TO WT-RETURN-VANE)
 (EAST TO WT-BYPASS-STAIR)>

<OBJECT WT-ANSWER-BENCH-PROP
 (IN WT-ANSWER-BENCH) (DESC "Tonschreibtafel") (SYNONYM TABLET SEAT TAFEL SITZ) (ADJECTIVE CLAY WRITING TON SCHREIB)
 (FLAGS NDESCBIT) (ACTION WT-ANSWER-BENCH-PROP-F)>

<ROOM WT-BYPASS-STAIR
 (IN ROOMS) (DESC "Bypasstreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Am Rande der Plattform liegt eine junge Bleiplatte auf einem alten runden Geländer. Der Weg gabelt sich — nach Westen zur Antwortbank, nach Norden zum Prüfraum. Der Pralldamm liegt unten.")
 (WEST TO WT-ANSWER-BENCH)
 (NORTH TO WT-PROVING-ROOM)
 (DOWN TO WT-BAFFLE-YARD)>

<OBJECT WT-BYPASS-STAIR-PROP
 (IN WT-BYPASS-STAIR) (DESC "Bleiplatte") (SYNONYM PLATE PLATTE) (ADJECTIVE LEAD YOUNG BLEI JUNG)
 (FLAGS NDESCBIT READBIT) (ACTION WT-BYPASS-STAIR-PROP-F)>

;"Die Tallyvorhalle ist optional. Ihre Marken gehören Überquerenden,
  nicht dem Tor-Vier-Arbeitsauftrag oder dem nummerierten Nebenschluss."

<ROOM WT-TALLY-PORCH (IN ROOMS) (DESC "Tallyvorraum") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO WT-BOAT-OFFICE) (NORTH TO WT-PEG-SHELF) (EAST TO WT-CHALK-CORRIDOR)
 (LDESC "Ein trockenes Seil wurde aufgehängt und lässt ein loses Ende auf Handgelenkshöhe hängen. Hier lässt sich die Hand, die es band, leichter vorstellen als das Boot, an dem es befestigt war. Das Bootskontor liegt im Süden, das Pflockreg al im Norden, der Kreidekorridor im Osten.")>

<ROOM WT-PEG-SHELF (IN ROOMS) (DESC "Pflockregal") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO WT-TALLY-PORCH) (EAST TO WT-TALLY-LANDING)
 (LDESC "Ein helles Quadrat auf dem Regal entspricht einem Brett, das auf die Kante gestellt wurde. Jemand hat einen Freiraum gelassen, um einen Finger darunter zu schieben, ohne die Farbe zu kratzen. Der Tallyvorraum liegt im Süden, der Tallyabsatz im Osten.")>

<ROOM WT-CHALK-CORRIDOR (IN ROOMS) (DESC "Kreidekorridor") (FLAGS RLANDBIT ONBIT)
 (WEST TO WT-TALLY-PORCH) (NORTH TO WT-TALLY-LANDING) (EAST TO WT-CUP-STEP)
 (LDESC "Die Wand ist dunkel vor Feuchtigkeit, außer einem Kreidestreifen über der Steiglinie. Der Tallyvorraum liegt im Westen, der Tallyabsatz im Norden, die Kelchstufe im Osten.")>

<ROOM WT-TALLY-LANDING (IN ROOMS) (DESC "Tallyabsatz") (FLAGS RLANDBIT ONBIT)
 (WEST TO WT-PEG-SHELF) (SOUTH TO WT-CHALK-CORRIDOR) (EAST TO WT-VIEWING-SLIT)
 (LDESC "Zwei kurze Haken zeigen von dir weg, zurückgesetzt, damit sie einen nassen Mantel nicht fangen. Das Brett würde hier zum Kai zeigen, auf der anderen Seite des Steins. Das Pflockregal liegt im Westen, der Kreidekorridor im Süden, der Sehschlitz im Osten.")>

<ROOM WT-VIEWING-SLIT (IN ROOMS) (DESC "Sehschlitz") (FLAGS RLANDBIT ONBIT)
 (WEST TO WT-TALLY-LANDING) (SOUTH TO WT-CUP-STEP) (NORTH TO WT-QUAY-TURN)
 (LDESC "Ein dünner Schlitz im Stein öffnet sich auf Augenhöhe einer Person, die in einem festgemachten Boot steht. Der Tallyabsatz liegt im Westen, die Kelchstufe im Süden, die Quaiwende im Norden.")>

<ROOM WT-CUP-STEP (IN ROOMS) (DESC "Kelchstufe") (FLAGS RLANDBIT ONBIT)
 (WEST TO WT-CHALK-CORRIDOR) (NORTH TO WT-VIEWING-SLIT) (SOUTH TO WT-BOATHOUSE)
 (LDESC "Eine kleine Stufe ist breit genug für eine Tasse und schmal genug, um sie behutsam abzustellen. Der Kreidekorridor liegt im Westen, der Schlitz im Norden, das Bootshaus im Süden.")>

<ROOM WT-QUAY-TURN (IN ROOMS) (DESC "Quaiwende") (FLAGS RLANDBIT ONBIT)
 (WEST TO WT-DISPATCH-ALCOVE) (SOUTH TO WT-VIEWING-SLIT)
 (LDESC "Die Mauer trägt hier das Wetter. Von der Wende aus sieht man, wo ein Boot anlegen würde. Die Expeditionsecke liegt im Westen, der Sehschlitz im Süden.")>

<OBJECT WT-QUAY-ROPE (IN WT-TALLY-PORCH) (DESC "trockenes Seil")
 (SYNONYM ROPE LINE SEIL LEINE) (ADJECTIVE DRY TROCKEN) (FLAGS NDESCBIT) (ACTION WT-QUAY-ROPE-F)>
<OBJECT WT-TALLY-BOARD (IN WT-PEG-SHELF) (DESC "Tallybrett")
 (SYNONYM BOARD TALLY SIGN BRETT SCHILD) (ADJECTIVE TALLY PAINTED BEMALT)
 (FLAGS TURNBIT TAKEBIT READBIT) (SIZE 3) (ACTION WT-TALLY-BOARD-F)>
<OBJECT WT-BOARD-SHELF (IN WT-PEG-SHELF) (DESC "Pflockregal")
 (SYNONYM SHELF PEG REGAL PFLOCK) (ADJECTIVE PEG PFLOCK) (FLAGS NDESCBIT) (ACTION WT-BOARD-SHELF-F)>
<OBJECT WT-CHALK-STRIP (IN WT-CHALK-CORRIDOR) (DESC "Kreidestreifen")
 (SYNONYM CHALK STRIP MARKS KREIDE STREIFEN) (ADJECTIVE CHALK KREIDE)
 (FLAGS NDESCBIT READBIT) (ACTION WT-CHALK-STRIP-F)>
<OBJECT WT-TALLY-HOOKS (IN WT-TALLY-LANDING) (DESC "Tallyhaken")
 (SYNONYM HOOK HOOKS CLIP CLIPS HAKEN) (ADJECTIVE TALLY SHORT KURZ)
 (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT) (CAPACITY 6) (ACTION WT-TALLY-HOOKS-F)>
<OBJECT WT-QUAY-SLIT (IN WT-VIEWING-SLIT) (DESC "Sichtschlitz")
 (SYNONYM SLIT SLOT OPENING SCHLITZ ÖFFNUNG) (ADJECTIVE SIGHT THIN DÜNN)
 (FLAGS NDESCBIT) (ACTION WT-QUAY-SLIT-F)>
<OBJECT WT-WAITING-CUP (IN WT-CUP-STEP) (DESC "Wartende Tasse")
 (SYNONYM CUP MUG TASSE BECHER) (ADJECTIVE WAITING CUP EMPTY LEER)
 (FLAGS NDESCBIT) (ACTION WT-WAITING-CUP-F)>
<OBJECT WT-RISA (IN WT-QUAY-TURN) (DESC "Risa")
 (SYNONYM RISA WATCHER WARDEN WÄCHTERIN) (ADJECTIVE QUAY KAI)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN WT-RISA-F) (ACTION WT-RISA-F)>
