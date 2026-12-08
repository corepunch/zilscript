;"Räume und Objekte für Die letzte Tür von Kampfwelt."

;"Einrichtungspult, Lager, Brücke, Markt, Werkstatt und Turm."

<ROOM SETUP-DESK (IN ROOMS) (FLAGS RLANDBIT ONBIT) (ACTION BW-SETUP-F)
 (DESC "Signalpult")>

<ROOM CAMP (IN ROOMS) (FLAGS RLANDBIT ONBIT) (NORTH TO SPAN) (SOUTH TO RIDGE)
 (UP TO BWX-GATEHOUSE IF BW-SIGNAL-ROUTE ELSE "Die Torrhausstufen öffnen sich, sobald ein Routensignal gesendet wurde.") (ACTION BW-CAMP-F)
 (DESC "Das Behelfslager")>

<ROOM SPAN (IN ROOMS) (FLAGS RLANDBIT ONBIT) (SOUTH TO CAMP)
 (NORTH PER BW-MARKET-EXIT) (ACTION BW-SPAN-F)
 (DESC "Die Hängebrücke")>

<ROOM MARKET (IN ROOMS) (FLAGS RLANDBIT ONBIT) (SOUTH TO SPAN) (WEST TO VILLAGE) (EAST TO WORKSHOP)
 (NORTH TO TOWER) (UP TO BWX-RECEIVING-HOUSE) (ACTION BW-MARKET-F)
 (DESC "Der Schiefe Markt")>

<ROOM WORKSHOP (IN ROOMS) (FLAGS RLANDBIT ONBIT) (WEST TO MARKET) (NORTH TO BWX-DISPATCH-YARD) (ACTION BW-WORKSHOP-F)
 (DESC "Die Reparaturwerkstatt")>

<ROOM TOWER (IN ROOMS) (FLAGS RLANDBIT ONBIT) (SOUTH TO MARKET) (NORTH TO BW-WORLDSHIP) (ACTION BW-TOWER-F)
 (DESC "Der Webstuhlturm")>

<OBJECT CARD-SPIDER (IN SETUP-DESK) (FLAGS NDESCBIT) (ACTION BW-CARD-F)
 (DESC "Spider-Man-Profil")
 (SYNONYM SPIDER-MAN SPINNE SPIDERMAN MANN)
 (ADJECTIVE SPINNEN)>

<OBJECT CARD-STORM (IN SETUP-DESK) (FLAGS NDESCBIT) (ACTION BW-CARD-F)
 (DESC "Storm-Profil")
 (SYNONYM STORM)>

<OBJECT CARD-IRON (IN SETUP-DESK) (FLAGS NDESCBIT) (ACTION BW-CARD-F)
 (DESC "Iron Man-Profil")
 (SYNONYM IRON MAN IRONMAN)
 (ADJECTIVE EISEN)>

<OBJECT HELPER (IN CAMP) (FLAGS NDESCBIT ACTORBIT) (ACTION BW-HELPER-F)
 (DESC "Ms. Marvel")
 (SYNONYM MARVEL HELFER HELD)
 (ADJECTIVE MS)>

<OBJECT BEACON (IN CAMP) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-BEACON-F)
 (DESC "Messingbake")
 (SYNONYM BAKE FUNK EMPFAENGER)
 (ADJECTIVE MESSING)>

<OBJECT SKIFF (IN SPAN) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-SKIFF-F)
 (DESC "Rettungsboot")
 (SYNONYM BOOT PASSAGIERE ZIVILISTEN)
 (ADJECTIVE RETTUNGS GESTRANDET)>

<OBJECT WINCH (IN SPAN) (FLAGS NDESCBIT TURNBIT TRYTAKEBIT) (ACTION BW-WINCH-F)
 (DESC "Handwinde")
 (SYNONYM WINDE KURBEL TROMMEL GRIFF)
 (ADJECTIVE HAND MANUELL)>

<OBJECT MARKET-TAGS (IN MARKET) (FLAGS NDESCBIT READBIT TRYTAKEBIT) (ACTION BW-TAGS-F)
 (DESC "Marktzettel")
 (SYNONYM ZETTEL ETIKETTEN STAND)
 (ADJECTIVE MARKT)>

<OBJECT MIRROR (IN MARKET) (FLAGS NDESCBIT TURNBIT READBIT TRYTAKEBIT) (ACTION BW-MIRROR-F)
 (DESC "Signalspiegel")
 (SYNONYM SPIEGEL GLAS REFLEKTOR)
 (ADJECTIVE SIGNAL SCHIEF)>

<OBJECT CACHE (IN MARKET) (FLAGS NDESCBIT CONTBIT TRYTAKEBIT) (CAPACITY 12) (ACTION BW-CACHE-F)
 (DESC "Versorgungstruhe")
 (SYNONYM TRUHE KASTEN KISTE)
 (ADJECTIVE VERSORGUNGS)>

<OBJECT CELL (IN CACHE) (FLAGS TAKEBIT) (SIZE 2) (ACTION BW-CELL-F)
 (DESC "Energiezelle")
 (SYNONYM ZELLE BATTERIE)
 (ADJECTIVE ENERGIE KRAFT)>

<OBJECT SOCKET (IN WORKSHOP) (FLAGS NDESCBIT TRYTAKEBIT CONTBIT OPENBIT) (CAPACITY 12) (ACTION BW-SOCKET-F)
 (DESC "Notsteckdose")
 (SYNONYM STECKDOSE ANSCHLUSS)
 (ADJECTIVE NOT ENERGIE)>

<OBJECT LOOM (IN TOWER) (FLAGS NDESCBIT TURNBIT TRYTAKEBIT) (ACTION BW-LOOM-F)
 (DESC "Webstuhl")
 (SYNONYM WEBSTUHL MASCHINE)
 (ADJECTIVE REALITAETS WIRKLICHKEITS)>

<OBJECT BW-HOME-DOOR (IN TOWER) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-HOME-DOOR-F)
 (DESC "letzte Tür")
 (SYNONYM TUER DURCHGANG)
 (ADJECTIVE LETZTE HEIM)>

<OBJECT DOOM (IN TOWER) (FLAGS NDESCBIT ACTORBIT) (ACTION BW-DOOM-F)
 (DESC "Doctor Doom")
 (SYNONYM DOOM PROJEKTION)
 (ADJECTIVE DOKTOR DR)>

;"Landeplatz und Kamm."

<ROOM LANDING (IN ROOMS) (FLAGS RLANDBIT ONBIT) (NORTH TO RIDGE) (ACTION BW-LANDING-F)
 (DESC "Die Heldenebene")>

<ROOM RIDGE (IN ROOMS) (FLAGS RLANDBIT ONBIT) (SOUTH TO LANDING)
 (NORTH PER BW-CAMP-EXIT)
 (EAST TO BWD-HINGE IF BW-SHIELD ELSE "Repariere das Kammschild, bevor du den gefährlichen Pfad nach Osten gehst.") (ACTION BW-RIDGE-F)
 (DESC "Der Kamm")>

<OBJECT MAGNETO (IN LANDING) (FLAGS NDESCBIT ACTORBIT) (ACTION BW-MAGNETO-F)
 (DESC "Magneto")
 (SYNONYM MAGNETO)>

<OBJECT BW-WRECK (IN LANDING) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-WRECK-F)
 (DESC "Wrack")
 (SYNONYM WRACK MASCHINE MASCHINERIE SCHIFF RING KREIS)>

<OBJECT COIL (IN LANDING) (FLAGS TAKEBIT) (SIZE 2) (ACTION BW-COIL-F)
 (DESC "Kupferspule")
 (SYNONYM SPULE DRAHT)
 (ADJECTIVE KUPFER)>

<OBJECT RELAY (IN RIDGE) (FLAGS NDESCBIT TRYTAKEBIT CONTBIT OPENBIT) (CAPACITY 12) (ACTION BW-RELAY-F)
 (DESC "Schildrelais")
 (SYNONYM RELAIS PANEL STECKDOSE)
 (ADJECTIVE SCHILD)>

<OBJECT RIDGE-ATTACK (IN RIDGE) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-ATTACK-F)
 (DESC "Schurken")
 (SYNONYM SCHURKEN KANG ANGRIFF)>

;"Dorf."

<ROOM VILLAGE (IN ROOMS) (FLAGS RLANDBIT ONBIT) (EAST TO MARKET) (NORTH TO BWX-COMMONS) (WEST TO BWD-CHALK) (ACTION BW-VILLAGE-F)
 (DESC "Zsajis Dorf")>

<OBJECT SCALES (IN MARKET) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-SCALES-F)
 (DESC "Marktwaage")
 (ADJECTIVE MARKT)
 (SYNONYM WAAGE SCHALE GEWICHTE)>

<OBJECT CLAPPER (FLAGS TAKEBIT) (SIZE 1) (ACTION BW-CLAPPER-F)
 (DESC "Messing-Klöppel")
 (SYNONYM KLOEPPEL GEWICHT ZUNGE)
 (ADJECTIVE MESSING)>

<OBJECT BELL (IN VILLAGE) (FLAGS NDESCBIT TRYTAKEBIT CONTBIT OPENBIT)
 (CAPACITY 1) (ACTION BW-BELL-F)
 (DESC "Dorfglocke")
 (SYNONYM GLOCKE SEIL)
 (ADJECTIVE DORF)>

<OBJECT ZSAJI (IN VILLAGE) (FLAGS ACTORBIT NDESCBIT) (ACTION BW-HEALER-F)
 (DESC "Zsaji")
 (SYNONYM ZSAJI HEILERIN)>

;"Taa II."

<ROOM BW-WORLDSHIP (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO TOWER) (NORTH TO BW-CONVERTER) (EAST TO BWX-DOCK-LANDING) (UP TO BWD-WAKE) (ACTION BW-WORLDSHIP-F)
 (DESC "Taa II: Klangkammer")>

<ROOM BW-CONVERTER (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO BW-WORLDSHIP) (EAST TO BWX-RETURN-STATION) (ACTION BW-CONVERTER-F)
 (DESC "Taa II: Konverterkammer")>

<OBJECT BW-OFFER (IN TOWER) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-OFFER-F)
 (DESC "Angebot")
 (SYNONYM ANGEBOT HANDEL DEAL ZEICHEN INSCHRIFT)>

<OBJECT BW-KLAW (IN BW-WORLDSHIP) (FLAGS NDESCBIT ACTORBIT) (ACTION BW-KLAW-F)
 (DESC "Klaw")
 (SYNONYM KLAW)>

<OBJECT BW-PRISM (IN BW-WORLDSHIP) (FLAGS NDESCBIT TRYTAKEBIT) (ACTION BW-PRISM-F)
 (DESC "Klangprisma")
 (SYNONYM PRISMA KAEFIG HALTERUNG)
 (ADJECTIVE KLANG)>

<OBJECT BW-PLANS (IN BW-CONVERTER) (FLAGS NDESCBIT READBIT TRYTAKEBIT) (ACTION BW-PLANS-F)
 (DESC "Dooms Pläne")
 (SYNONYM PLAENE PLAN DIAGRAMME DIAGRAMM)
 (ADJECTIVE DOOM UMKEHR)>

<OBJECT BW-REVERSE (IN BW-CONVERTER) (FLAGS NDESCBIT TURNBIT TRYTAKEBIT) (ACTION BW-REVERSE-F)
 (DESC "Umkehrkontrolle")
 (SYNONYM KONTROLLE HEBEL KONVERTER SIPHON)
 (ADJECTIVE UMKEHR)>

;"Evakuierungsbezirke und Weltschiff-Rückweg."

<ROOM BWX-DISPATCH-YARD
 (IN ROOMS) (DESC "Versandhof") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine alte Bushaltestelle steht auf einem Hof mit gebrochenem Pflaster. Die Fahrgasttafel hat eine Spalte für jeden, der Hilfe braucht. Die Zisterne liegt nördlich, die Reparaturwerkstatt südlich. Ein Bogen aus zweierlei Ziegelsteinen führt ostwärts.")
 (NORTH TO BWX-RAIN-CISTERN) (SOUTH TO WORKSHOP) (EAST TO BW-PARCEL-ARCH)>

<ROOM BWX-RAIN-CISTERN
 (IN ROOMS) (DESC "Regenzisterne") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Wasserrad steht halb in einer steinernen Zisterne. Alle paar Sekunden bläst der Wind einen Schleier Regen über den Rand zurück. Die Kreuzung liegt nördlich, der Versandhof südlich.")
 (NORTH TO BWX-DRY-CROSSING) (SOUTH TO BWX-DISPATCH-YARD)>

<ROOM BWX-DRY-CROSSING
 (IN ROOMS) (DESC "Trockene Kreuzung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Gangway steht aufrecht. Jemand hat eine Reihe Stiefel auf die Unterseite gemalt. Die Vermessungsstation liegt nördlich jenseits der Lücke, die Zisterne südlich.")
 (NORTH TO BWX-SURVEY-STATION IF BW-PLANK-DOWN ELSE "Lege die Gangway nieder, bevor du hinübergehst.") (SOUTH TO BWX-RAIN-CISTERN)>

<ROOM BWX-SURVEY-STATION
 (IN ROOMS) (DESC "Vermessungsstation") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das war eine Straßenbahnhaltestelle in einer anderen Welt. Eine Vermessungskarte wurde dort angeheftet, wo früher der Fahrplan hing. Die Leuchtfeuer-Klippe liegt nördlich, die Kreuzung südlich.")
 (NORTH TO BWX-BEACON-BLUFF) (SOUTH TO BWX-DRY-CROSSING)>

<ROOM BWX-BEACON-BLUFF
 (IN ROOMS) (DESC "Leuchtfeuer-Klippe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Auf der Klippe zeigt eine Wetterfahne senkrecht nach unten. Auf dem Schaft befindet sich ein sauberer Handabdruck, wo jemand sie geprüft hat. Der Leuchtraketen-Hof liegt nördlich, die Vermessungsstation südlich.")
 (NORTH TO BWX-FLARE-COURT) (SOUTH TO BWX-SURVEY-STATION)>

<ROOM BWX-FLARE-COURT
 (IN ROOMS) (DESC "Leuchtraketen-Hof") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Sandsteinhof beherbergt einen Leuchtraketen-Spind, mit einer Flagge beschriftet, die von weit unten sichtbar ist. Der Signalboden liegt nördlich, die Klippe südlich.")
 (NORTH TO BWX-SIGNAL-LOFT) (SOUTH TO BWX-BEACON-BLUFF)>

<ROOM BWX-SIGNAL-LOFT
 (IN ROOMS) (DESC "Signalboden") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Signalmast ragt durch das Dach. In dieser Höhe erstirbt ein Ruf, bevor er den nächsten Raum erreicht. Das Torhaus liegt nördlich, der Leuchtraketen-Hof südlich.")
 (NORTH TO BWX-GATEHOUSE) (SOUTH TO BWX-FLARE-COURT)>

<ROOM BWX-GATEHOUSE
 (IN ROOMS) (DESC "Torhaus") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei bemalte Hebel stehen in diesem Torhaus, einer mit KAMM und einer mit KANAL beschriftet. Durch die offene Wand kannst du sehen, wie sich die beiden Pfade unten gabeln. Der Signalboden liegt südlich. Stufen ins Lager öffnen sich, sobald eine Route gesendet wurde.")
 (SOUTH TO BWX-SIGNAL-LOFT) (DOWN TO CAMP IF BW-SIGNAL-ROUTE ELSE "Sende ein Routensignal, bevor du die Lagerstufen nimmst.")>

<ROOM BWX-COMMONS
 (IN ROOMS) (DESC "Die Dorfgemeinschaft") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jemand hat FREMDE von der Familientafel abgerieben. Das Dorf liegt südlich, der Kammpfad nördlich und der Kanalpfad östlich. Eine Lücke hinter der Bank führt westwärts.")
 (SOUTH TO VILLAGE) (NORTH PER BW-RIDGE-PATH) (EAST PER BW-CANAL-PATH) (WEST TO BW-SHORT-BENCH)>

<ROOM BWX-MILL-WALK
 (IN ROOMS) (DESC "Mühlenweg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Windschutz lehnt über einem schmalen Weg am Kamm. Über das Windgeräusch hinweg kannst du die Menschen unten hören. Die Dorfgemeinschaft liegt südlich, die Kornkammer östlich.")
 (SOUTH TO BWX-COMMONS) (EAST TO BWX-GRANARY)>

<ROOM BWX-REED-PATH
 (IN ROOMS) (DESC "Schilfpfad") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wasser plätschert sanft gegen die Fährenkette. Das Schilf hält den Kanal aus dem Wind. Die Dorfgemeinschaft liegt westlich, die Kornkammer nördlich.")
 (WEST TO BWX-COMMONS) (NORTH TO BWX-GRANARY)>

<ROOM BWX-GRANARY
 (IN ROOMS) (DESC "Die Kornkammer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Es riecht nach warmem Getreide. Eine Getreideschaufel hängt tief, wo ein Kind sie erreichen kann. Der Versammlungsraum liegt nördlich. Der Weg zum Kamm liegt westlich und der Schilfpfad südlich.")
 (NORTH TO BWX-ASSEMBLY-ROOM) (WEST PER BW-RIDGE-PATH) (SOUTH PER BW-CANAL-PATH)>

<ROOM BWX-ASSEMBLY-ROOM
 (IN ROOMS) (DESC "Versammlungsraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "In der Mitte dieses Raumes steht eine Rationentruhe, mit Platz für einen Kreis von Menschen darum herum. Der Musterungshof liegt nördlich, die Kornkammer südlich.")
 (NORTH TO BWX-MUSTER-COURT) (SOUTH TO BWX-GRANARY)>

<ROOM BWX-MUSTER-COURT
 (IN ROOMS) (DESC "Musterungshof") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Musterungsrolle liegt auf einer Bank. Am Ende ließ jemand eine leere Zeile für eine Person, die noch nicht entschieden hatte, ob sie bleiben würde. Das Empfangshaus liegt östlich, der Versammlungsraum südlich.")
 (EAST TO BWX-RECEIVING-HOUSE) (SOUTH TO BWX-ASSEMBLY-ROOM)>

<ROOM BWX-RECEIVING-HOUSE
 (IN ROOMS) (DESC "Empfangshaus") (FLAGS RLANDBIT ONBIT)
 (LDESC "Durch das Empfangstor siehst du einen überdachten Sitzplatz. Der Musterungshof liegt westlich und eine Treppe führt hinunter zum Markt.")
 (WEST TO BWX-MUSTER-COURT) (DOWN TO MARKET)>

<ROOM BWX-DOCK-LANDING
 (IN ROOMS) (DESC "Kai-Anlegestelle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Kai-Tafel ist am Anlegegeländer befestigt. Dahinter liegt das Weltschiff unnatürlich still vor dem sich bewegenden Himmel. Der Gegengewichtsweg liegt nördlich, die Klangkammer westlich.")
 (NORTH TO BWX-COUNTERWEIGHT-WALK) (WEST TO BW-WORLDSHIP)>

<ROOM BWX-COUNTERWEIGHT-WALK
 (IN ROOMS) (DESC "Gegengewichtsweg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Brückenbremse ist ins Deck eingebaut. Dahinter schwankt der Boden im Takt eines fernen Pulses. Der Frachtraum liegt nördlich, die Kai-Anlegestelle südlich.")
 (NORTH TO BWX-CARGO-HOLD IF BW-BRAKE-SET ELSE "Das Deck bewegt sich. Stelle zuerst die Brückenbremse ein.") (SOUTH TO BWX-DOCK-LANDING)>

<ROOM BWX-CARGO-HOLD
 (IN ROOMS) (DESC "Der Frachtraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Frachtschublade wurde halb herausgezogen gelassen. Ein Kreisdiagramm auf seiner Vorderseite zeigt ein kleines Stück, das zwei getrennte Leitungen verbinden kann. Das Kartengewölbe liegt nördlich, der Gegengewichtsweg südlich.")
 (NORTH TO BWX-MAP-VAULT) (SOUTH TO BWX-COUNTERWEIGHT-WALK)>

<ROOM BWX-MAP-VAULT
 (IN ROOMS) (DESC "Kartengewölbe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Rückkehrkarte hängt an einer Wand, die zu dünn scheint, um den Himmel draußen zu halten. Die Echohalle liegt nördlich, der Frachtraum südlich.")
 (NORTH TO BWX-ECHO-HALL) (SOUTH TO BWX-CARGO-HOLD)>

<ROOM BWX-ECHO-HALL
 (IN ROOMS) (DESC "Echohalle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Echogitter wiederholt das Geräusch deiner Schuhe einen Schlag zu spät. Der Ballastgang liegt nördlich, das Kartengewölbe südlich.")
 (NORTH TO BWX-BALLAST-WALK) (SOUTH TO BWX-MAP-VAULT)>

<ROOM BWX-BALLAST-WALK
 (IN ROOMS) (DESC "Ballastgang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Ballast-Steckdose endet kurz vor einer hellen Linie. Jemand hat zwei kleine Pfeile zur Lücke hin gezeichnet. Die Rückkehrstation liegt nördlich, die Echohalle südlich.")
 (NORTH TO BWX-RETURN-STATION) (SOUTH TO BWX-ECHO-HALL)>

<ROOM BWX-RETURN-STATION
 (IN ROOMS) (DESC "Rückkehrstation") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Rückkehrzifferblatt hat zwei leere Positionen am Rand einer kleinen Karte. Durch einen westlichen Durchgang kommt das leise Summen des Konverters. Der Ballastgang liegt südlich.")
 (WEST TO BW-CONVERTER)
 (SOUTH TO BWX-BALLAST-WALK IF BW-BRAKE-SET ELSE "Der Laufsteg bewegt sich. Stelle die Brückenbremse zuerst von der Kaianleger-Seite ein.")>

<OBJECT BWX-PASSENGER-BOARD
 (IN BWX-DISPATCH-YARD) (DESC "Fahrgasttafel") (SYNONYM TAFEL) (ADJECTIVE FAHRGAST)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-PASSENGERS-F)>

<OBJECT BWX-WATERWHEEL
 (IN BWX-RAIN-CISTERN) (DESC "Wasserrad") (SYNONYM WASSERRAD RAD) (ADJECTIVE WASSER)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-WATER-F)>

<OBJECT BWX-GANGPLANK
 (IN BWX-DRY-CROSSING) (DESC "Gangway") (SYNONYM GANGWAY PLANKE)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-PLANK-F)>

<OBJECT BWX-SURVEY-CHART
 (IN BWX-SURVEY-STATION) (DESC "Vermessungskarte") (SYNONYM KARTE) (ADJECTIVE VERMESSUNGS)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-SURVEY-F)>

<OBJECT BWX-WEATHER-VANE
 (IN BWX-BEACON-BLUFF) (DESC "Wetterfahne") (SYNONYM FAHNE) (ADJECTIVE WETTER)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-VANE-F)>

<OBJECT BWX-FLARE-LOCKER
 (IN BWX-FLARE-COURT) (DESC "Leuchtraketen-Spind") (SYNONYM SPIND) (ADJECTIVE LEUCHTRAKETEN)
 (FLAGS NDESCBIT CONTBIT) (CAPACITY 4) (ACTION BWX-FLARE-F)>

<OBJECT BWX-SIGNAL-FLAG
 (IN BWX-FLARE-LOCKER) (DESC "Signalflagge") (SYNONYM FLAGGE WIMPEL) (ADJECTIVE SIGNAL)
 (FLAGS TAKEBIT) (ACTION BWX-FLAG-F)>

<OBJECT BWX-SIGNAL-MAST
 (IN BWX-SIGNAL-LOFT) (DESC "Signalmast") (SYNONYM MAST) (ADJECTIVE SIGNAL)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 4) (ACTION BWX-MAST-F)>

<OBJECT BWX-RIDGE-LEVER
 (IN BWX-GATEHOUSE) (DESC "Kammhebel") (SYNONYM HEBEL) (ADJECTIVE KAMM)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-ROUTE-LEVER-F)>

<OBJECT BWX-CANAL-LEVER
 (IN BWX-GATEHOUSE) (DESC "Kanalhebel") (SYNONYM HEBEL) (ADJECTIVE KANAL)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-ROUTE-LEVER-F)>

<OBJECT BWX-FAMILY-BOARD
 (IN BWX-COMMONS) (DESC "Familientafel") (SYNONYM TAFEL) (ADJECTIVE FAMILIEN)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-FAMILY-F)>

<OBJECT BWX-WIND-SCREEN
 (IN BWX-MILL-WALK) (DESC "Windschutz") (SYNONYM SCHUTZ) (ADJECTIVE WIND)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-SCREEN-F)>

<OBJECT BWX-FERRY-CHAIN
 (IN BWX-REED-PATH) (DESC "Fährenkette") (SYNONYM KETTE) (ADJECTIVE FAEHRE)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-FERRY-F)>

<OBJECT BWX-GRAIN-SCOOP
 (IN BWX-GRANARY) (DESC "Getreideschaufel") (SYNONYM SCHAUFEL) (ADJECTIVE GETREIDE)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-GRAIN-F)>

<OBJECT BWX-RATION-CHEST
 (IN BWX-ASSEMBLY-ROOM) (DESC "Rationentruhe") (SYNONYM TRUHE) (ADJECTIVE RATIONEN)
 (FLAGS NDESCBIT CONTBIT) (CAPACITY 4) (ACTION BWX-RATIONS-F)>

<OBJECT BWX-MUSTER-ROLL
 (IN BWX-MUSTER-COURT) (DESC "Musterungsrolle") (SYNONYM ROLLE REGISTER) (ADJECTIVE MUSTERUNGS)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-MUSTER-F)>

<OBJECT BWX-RECEIVING-GATE
 (IN BWX-RECEIVING-HOUSE) (DESC "Empfangstor") (SYNONYM TOR) (ADJECTIVE EMPFANGS)
 (FLAGS NDESCBIT DOORBIT) (ACTION BWX-RECEIVE-F)>

<OBJECT BWX-DOCK-SLATE
 (IN BWX-DOCK-LANDING) (DESC "Kai-Tafel") (SYNONYM TAFEL) (ADJECTIVE KAI)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-DOCK-F)>

<OBJECT BWX-BRIDGE-BRAKE
 (IN BWX-COUNTERWEIGHT-WALK) (DESC "Brückenbremse") (SYNONYM BREMSE) (ADJECTIVE BRUECKEN)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-BRAKE-F)>

<OBJECT BWX-CARGO-DRAWER
 (IN BWX-CARGO-HOLD) (DESC "Frachtschublade") (SYNONYM SCHUBLADE) (ADJECTIVE FRACHT)
 (FLAGS NDESCBIT CONTBIT) (CAPACITY 4) (ACTION BWX-DRAWER-F)>

<OBJECT BWX-BRASS-SHUNT
 (IN BWX-CARGO-DRAWER) (DESC "Messing-Schunt") (SYNONYM SCHUNT) (ADJECTIVE MESSING)
 (FLAGS TAKEBIT) (ACTION BWX-SHUNT-F)>

<OBJECT BWX-RETURN-CHART
 (IN BWX-MAP-VAULT) (DESC "Rückkehrkarte") (SYNONYM KARTE) (ADJECTIVE RUECKKEHR)
 (FLAGS NDESCBIT READBIT) (ACTION BWX-CHART-F)>

<OBJECT BWX-ECHO-GRILLE
 (IN BWX-ECHO-HALL) (DESC "Echogitter") (SYNONYM GITTER) (ADJECTIVE ECHO)
 (FLAGS NDESCBIT) (ACTION BWX-GRILLE-F)>

<OBJECT BWX-BALLAST-SOCKET
 (IN BWX-BALLAST-WALK) (DESC "Ballast-Steckdose") (SYNONYM STECKDOSE) (ADJECTIVE BALLAST)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 4) (ACTION BWX-BALLAST-F)>

<OBJECT BWX-RETURN-DIAL
 (IN BWX-RETURN-STATION) (DESC "Rückkehrzifferblatt") (SYNONYM ZIFFERBLATT) (ADJECTIVE RUECKKEHR)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWX-DIAL-F)>

;"==== Die Kammunterkünfte ===="

<ROOM BWD-HINGE
 (IN ROOMS) (DESC "Scharniertor") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Eisenscharnier klickt im Eingang eines alten Sturmschutzraums. Durch den Spalt kommt Luft, warm genug, um deine Wimpern zu trocknen. Der Nagelkorridor liegt östlich. Stufen führen hinunter zum Entwässerungsschacht, der Kamm liegt westlich.")
 (EAST TO BWD-NAILS)
 (DOWN TO BWD-DRAIN)
 (WEST TO RIDGE)>

<OBJECT BWD-HINGE-PROP
 (IN BWD-HINGE) (DESC "Eisenscharnier") (SYNONYM SCHARNIER) (ADJECTIVE EISEN)
 (FLAGS NDESCBIT) (ACTION BWD-HINGE-F)>

<ROOM BWD-NAILS
 (IN ROOMS) (DESC "Nagelkorridor") (FLAGS RLANDBIT ONBIT)
 (LDESC "Flutnaegel, seitlich in die Wand getrieben, zeigen, wie hoch die letzte Flut stand. Sie klingen leise, jedes Mal wenn das Kammschild getroffen wird. Das Scharnier liegt westlich; nördlich erhebt sich ein Bord oberhalb der Schleuse, die Bank liegt östlich.")
 (WEST TO BWD-HINGE)
 (NORTH TO BWD-SLUICE)
 (EAST TO BWD-BENCH)>

<OBJECT BWD-NAILS-PROP
 (IN BWD-NAILS) (DESC "Flutnaegel") (SYNONYM NAEGEL NAGEL) (ADJECTIVE FLUT)
 (FLAGS NDESCBIT) (ACTION BWD-NAILS-F)>

<ROOM BWD-SLUICE
 (IN ROOMS) (DESC "Schleusenbord") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Schleusenanzeiger hängt nah genug am Stein, um ihn zu kratzen. Eine dünne braune Wasserlinie zeichnet die Wand ab. Der Nagelkorridor liegt südlich. Du kannst östlich zum Alkoven oder westlich zur Einlasstheke gehen.")
 (SOUTH TO BWD-NAILS)
 (EAST TO BWD-MEASURE)
 (WEST TO BWD-COUNTER)
 (ACTION BWD-SLUICE-ROOM)>

<OBJECT BWD-SLUICE-PROP
 (IN BWD-SLUICE) (DESC "Schleusenanzeiger") (SYNONYM ANZEIGER) (ADJECTIVE SCHLEUSEN)
 (FLAGS NDESCBIT) (ACTION BWD-SLUICE-F)>

<ROOM BWD-COUNTER
 (IN ROOMS) (DESC "Einlasstheke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Einlasstheke wurde für jemanden im Sitzen gefertigt. Auf deiner Seite ist die Kante mit Filz gepolstert. Östlich liegt das Schleusenbord; die Stufen südlich führen hinunter zum Entwässerungsschacht.")
 (EAST TO BWD-SLUICE)
 (SOUTH TO BWD-DRAIN)>

<OBJECT BWD-COUNTER-PROP
 (IN BWD-COUNTER) (DESC "Einlasstheke") (SYNONYM THEKE) (ADJECTIVE EINLASS)
 (FLAGS NDESCBIT) (ACTION BWD-COUNTER-F)>

<ROOM BWD-DRAIN
 (IN ROOMS) (DESC "Entwässerungsschacht") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Kolbenpumpe steht im flachen Ende des Entwässerungsschachts. Das Wasser bewegt sich langsam um deine Knöchel. Das Scharnier liegt die Stufen hinauf. Die Einlasstheke steht nördlich von hier.")
 (UP TO BWD-HINGE)
 (NORTH TO BWD-COUNTER)>

<OBJECT BWD-DRAIN-PROP
 (IN BWD-DRAIN) (DESC "Kolbenpumpe") (SYNONYM PUMPE) (ADJECTIVE KOLBEN)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWD-DRAIN-F)>

<ROOM BWD-BENCH
 (IN ROOMS) (DESC "Drahtbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Rille verläuft entlang der Drahtbank. Das Holz ist blau, wo einmal ein dünner Draht es glatt gerieben hat. Der Nagelkorridor liegt westlich, der Messalkoven nördlich. Der Schilfschrank ist in einer Nische östlich von hier.")
 (WEST TO BWD-NAILS)
 (NORTH TO BWD-MEASURE)
 (EAST TO BWD-CABINET)>

<OBJECT BWD-BENCH-PROP
 (IN BWD-BENCH) (DESC "Drahtbank") (SYNONYM BANK) (ADJECTIVE DRAHT)
 (FLAGS NDESCBIT) (ACTION BWD-BENCH-F)>

<ROOM BWD-MEASURE
 (IN ROOMS) (DESC "Messalkoven") (FLAGS RLANDBIT ONBIT)
 (LDESC "Tropfen ticken von einem Tiefenpflock über die Furt. Die niedrige Furt führt nördlich zum Lumpenrost. Das Schleusenbord liegt westlich, die Drahtbank südlich.")
 (WEST TO BWD-SLUICE)
 (SOUTH TO BWD-BENCH)
 (NORTH TO BWD-RAG IF BWD-DRAIN-LOW ELSE "Die nahen Trittstufen sind überschwemmt. Senke das Wasser an der Kolbenpumpe.")
 (ACTION BWD-CROSSING-ROOM)>

<OBJECT BWD-MEASURE-PROP
 (IN BWD-MEASURE) (DESC "Tiefenpflock") (SYNONYM PFLOCK) (ADJECTIVE TIEFEN)
 (FLAGS NDESCBIT) (ACTION BWD-MEASURE-F)>

<ROOM BWD-CABINET
 (IN ROOMS) (DESC "Schilfschrank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Schilfschrank steht in einer flachen Nische. Seine Feder macht einen kleinen gezupften Ton, wenn die Tür sich bewegt. Die Werkbank liegt westlich. Ein Luftzug weht vom Druckmelder im Norden herab.")
 (WEST TO BWD-BENCH)
 (NORTH TO BWD-TELLTALE)>

<OBJECT BWD-CABINET-PROP
 (IN BWD-CABINET) (DESC "Schilfschrank") (SYNONYM SCHRANK) (ADJECTIVE SCHILF)
 (FLAGS NDESCBIT CONTBIT) (ACTION BWD-CABINET-F) (CAPACITY 5)>

<ROOM BWD-TELLTALE
 (IN ROOMS) (DESC "Druckmelder") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein genähter Druckstreifen hebt sich mit einer Reihe von Klicks. Die niedrige Furt führt westlich zum Lumpenrost. Der Schrank liegt südlich, der Rotor nördlich.")
 (SOUTH TO BWD-CABINET)
 (WEST TO BWD-RAG IF BWD-DRAIN-LOW ELSE "Der Übergang ist zu tief. Senke das Wasser an der Kolbenpumpe.")
 (NORTH TO BWD-ROTOR)
 (ACTION BWD-CROSSING-ROOM)>

<OBJECT BWD-TELLTALE-PROP
 (IN BWD-TELLTALE) (DESC "Druckstreifen") (SYNONYM STREIFEN) (ADJECTIVE DRUCK)
 (FLAGS NDESCBIT) (ACTION BWD-TELLTALE-F)>

<ROOM BWD-RAG
 (IN ROOMS) (DESC "Lumpenrost") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Lumpenrost fängt Schmutz im Graben. Die niedrige Furt führt südlich zum Messalkoven und östlich zum Druckmelder. Eine windstille Ausbuchtung liegt nördlich.")
 (SOUTH TO BWD-MEASURE IF BWD-DRAIN-LOW ELSE "Die nahen Trittstufen sind überschwemmt. Senke das Wasser an der Kolbenpumpe.")
 (EAST TO BWD-TELLTALE IF BWD-DRAIN-LOW ELSE "Der Übergang ist zu tief. Senke das Wasser an der Kolbenpumpe.")
 (NORTH TO BWD-WIND)
 (ACTION BWD-CROSSING-ROOM)>

<OBJECT BWD-RAG-PROP
 (IN BWD-RAG) (DESC "Lumpenrost") (SYNONYM ROST GITTER) (ADJECTIVE LUMPEN)
 (FLAGS NDESCBIT) (ACTION BWD-RAG-F)>

<ROOM BWD-ROTOR
 (IN ROOMS) (DESC "Windrotor") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kleine Schlitze im Windrotor fangen das Geräusch des Sturms ein. Der nächste liegt in Reichweite. Westlich ist es ruhig genug zum Lauschen; südlich ist der Druckmelder, nördlich der Aussichtspunkt.")
 (SOUTH TO BWD-TELLTALE)
 (WEST TO BWD-WIND)
 (NORTH TO BWD-LOOKOUT)>

<OBJECT BWD-ROTOR-PROP
 (IN BWD-ROTOR) (DESC "Windrotor") (SYNONYM ROTOR) (ADJECTIVE WIND)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (ACTION BWD-ROTOR-F) (CAPACITY 5)>

<ROOM BWD-WIND
 (IN ROOMS) (DESC "Windstille Ausbuchtung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein kleiner Papierwindsack hängt schlaff in dieser windstillen Nische. Zwei Schritte durch den äußeren Korridor klingen hier wie vier. Der Rost liegt südlich, der Rotor östlich.")
 (SOUTH TO BWD-RAG)
 (EAST TO BWD-ROTOR)>

<OBJECT BWD-WIND-PROP
 (IN BWD-WIND) (DESC "Papierwindsack") (SYNONYM WINDSACK SACK) (ADJECTIVE PAPIER WIND)
 (FLAGS NDESCBIT) (ACTION BWD-WIND-F)>

<ROOM BWD-LOOKOUT
 (IN ROOMS) (DESC "Linienaussicht") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Schutzkurbel zeigt über die Senke im Kamm hinaus. Dahinter liegt das Lager mit Dellen wie Daumenabdrücken. Der Rotor liegt direkt südlich.")
 (SOUTH TO BWD-ROTOR)
 (ACTION BWD-LOOKOUT-ROOM)>

<OBJECT BWD-LOOKOUT-PROP
 (IN BWD-LOOKOUT) (DESC "Schutzkurbel") (SYNONYM KURBEL) (ADJECTIVE SCHUTZ)
 (FLAGS NDESCBIT TURNBIT) (ACTION BWD-LOOKOUT-F)>

<OBJECT BWD-REED
 (IN BWD-CABINET-PROP) (DESC "Keramik-Schilfrohr") (SYNONYM SCHILF SCHILFROHR) (ADJECTIVE KERAMIK)
 (SIZE 1) (FLAGS TAKEBIT) (ACTION BWD-REED-F)>

;"==== Dörflicher Schlafbereich ===="

<ROOM BWD-CHALK
 (IN ROOMS) (DESC "Kreidehof") (FLAGS RLANDBIT ONBIT)
 (LDESC "Nahe dem Dorf liegt eine Kreidetafel über zwei Steinen. Die Kreide liegt, wo ein Kind sie erreichen kann. Das Dorf liegt östlich, die Wärmebank westlich. Die Bettenregistratur liegt nördlich.")
 (WEST TO BWD-WARM)
 (NORTH TO BWD-TALLY)
 (EAST TO VILLAGE)>

<OBJECT BWD-CHALK-PROP
 (IN BWD-CHALK) (DESC "Kreidetafel") (SYNONYM TAFEL) (ADJECTIVE KREIDE)
 (FLAGS NDESCBIT READBIT) (ACTION BWD-CHALK-F)>

<ROOM BWD-WARM
 (IN ROOMS) (DESC "Wärmebank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Steinwärmer unter der Bank hält die Wärme des Brotofens. Du kannst deine Handflächen daran halten. Östlich liegt der Kreidehof. Brotstufen steigen nördlich auf, die Vogelkolonie liegt versteckt westlich.")
 (EAST TO BWD-CHALK)
 (NORTH TO BWD-BREAD)
 (WEST TO BWD-ROOK)>

<OBJECT BWD-WARM-PROP
 (IN BWD-WARM) (DESC "Steinwärmer") (SYNONYM WAERMER) (ADJECTIVE STEIN)
 (FLAGS NDESCBIT) (ACTION BWD-WARM-F)>

<ROOM BWD-TALLY
 (IN ROOMS) (DESC "Bettenregistratur") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Bettenregister hängt neben einer niedrigen Schwelle. Ein Feld auf dem Blatt wurde zweimal markiert. Südlich liegt der Kreidehof. Der Bettenvorrat liegt östlich, die Brotstufen westlich.")
 (SOUTH TO BWD-CHALK)
 (EAST TO BWD-SLEEP)
 (WEST TO BWD-BREAD)>

<OBJECT BWD-TALLY-PROP
 (IN BWD-TALLY) (DESC "Bettenregister") (SYNONYM REGISTER) (ADJECTIVE BETTEN)
 (FLAGS NDESCBIT READBIT) (ACTION BWD-TALLY-F)>

<ROOM BWD-SLEEP
 (IN ROOMS) (DESC "Bettenvorrat") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Rand eines Bettenkorbs zeigt unter einem latten Regal hervor. Der Raum riecht nach Leinen, das mit Seife gelagert wurde. Das Register in der Bettenregistratur liegt westlich. Nördlich liegt das Kinderfenstersims.")
 (WEST TO BWD-TALLY)
 (NORTH TO BWD-SILL)
 (ACTION BWD-SLEEP-ROOM)>

<OBJECT BWD-SLEEP-PROP
 (IN BWD-SLEEP) (DESC "Bettenkorb") (SYNONYM KORB) (ADJECTIVE BETTEN)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (ACTION BWD-SLEEP-F) (CAPACITY 5)>

<ROOM BWD-SILL
 (IN ROOMS) (DESC "Kinderfenstersims") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Messband verläuft an einem südwärtigen Fenstersims hinauf. Ein winziger schmutziger Knoten wurde immer höher verschoben. Die Decken liegen südlich. Eine kurze Treppe führt hinunter zum Spielhof.")
 (SOUTH TO BWD-SLEEP)
 (DOWN TO BWD-PLAY)>

<OBJECT BWD-SILL-PROP
 (IN BWD-SILL) (DESC "Messband") (SYNONYM BAND) (ADJECTIVE MESS)
 (FLAGS NDESCBIT) (ACTION BWD-SILL-F)>

<ROOM BWD-BREAD
 (IN ROOMS) (DESC "Brotstufen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Brotkanten ist an einer Brotklammer über den warmen Stufen befestigt. Jemand ohne freie Hände muss darum gebeten haben. Der Warteschlangen-Unterstand beginnt nördlich. Die Registratur liegt östlich, die Wärmebank südlich.")
 (SOUTH TO BWD-WARM)
 (EAST TO BWD-TALLY)
 (NORTH TO BWD-QUEUE)>

<OBJECT BWD-BREAD-PROP
 (IN BWD-BREAD) (DESC "Brotklammer") (SYNONYM KLAMMER) (ADJECTIVE BROT)
 (FLAGS NDESCBIT) (ACTION BWD-BREAD-F)>

<ROOM BWD-ROOK
 (IN ROOMS) (DESC "Die Vogelkolonie") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Nestkordel baumelt von zwei Haken in einer trockenen Ecke, der untere Schlauf in rotem Faden abgegrenzt. Die Wärmebank liegt östlich, die Regenschürze nördlich.")
 (EAST TO BWD-WARM)
 (NORTH TO BWD-APRON)>

<OBJECT BWD-ROOK-PROP
 (IN BWD-ROOK) (DESC "Nestkordel") (SYNONYM KORDEL) (ADJECTIVE NEST)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (ACTION BWD-ROOK-F) (CAPACITY 5)>

<ROOM BWD-APRON
 (IN ROOMS) (DESC "Regenschürze") (FLAGS RLANDBIT ONBIT)
 (LDESC "Regenwasser läuft eine Schürzenkette hinunter in eine kleine Steinrinne. Durch das Plätschern hindurch kannst du Warteschlangenstimmen vernehmen. Die Vogelkolonie schützt dich südlich, die Warteschlange liegt östlich. Das Fenster nördlich blickt auf den Fluss.")
 (SOUTH TO BWD-ROOK)
 (EAST TO BWD-QUEUE)
 (NORTH TO BWD-RIVER)>

<OBJECT BWD-APRON-PROP
 (IN BWD-APRON) (DESC "Schürzenkette") (SYNONYM KETTE) (ADJECTIVE SCHUERZE)
 (FLAGS NDESCBIT) (ACTION BWD-APRON-F)>

<ROOM BWD-QUEUE
 (IN ROOMS) (DESC "Warteschlangen-Unterstand") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Warteschlangengitter ist auf Kinderhöhe glatt. Niemand wurde gebeten, auf einer Markierung zu stehen. Die Warteschlange erstreckt sich zwischen der Schürze westlich und der Kapelle östlich. Die Brotstufen liegen südlich, der Spielhof nördlich.")
 (SOUTH TO BWD-BREAD)
 (WEST TO BWD-APRON)
 (EAST TO BWD-CHAPEL)
 (NORTH TO BWD-PLAY)>

<OBJECT BWD-QUEUE-PROP
 (IN BWD-QUEUE) (DESC "Warteschlangengitter") (SYNONYM GITTER) (ADJECTIVE WARTE)
 (FLAGS NDESCBIT) (ACTION BWD-QUEUE-F)>

<ROOM BWD-CHAPEL
 (IN ROOMS) (DESC "Flickkapelle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Flicknadel steht aufrecht in einem Korken. Die Kapelle ist ruhig genug, dass der Korken knarrt. Die Warteschlange liegt westlich; der Quilttisch liegt nördlich unter dem gleichen Dach.")
 (WEST TO BWD-QUEUE)
 (NORTH TO BWD-QUILT)>

<OBJECT BWD-CHAPEL-PROP
 (IN BWD-CHAPEL) (DESC "Flicknadel") (SYNONYM NADEL) (ADJECTIVE FLICK)
 (FLAGS NDESCBIT) (ACTION BWD-CHAPEL-F)>

<ROOM BWD-QUILT
 (IN ROOMS) (DESC "Quilttisch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Quiltrahmen ruht über einem gepolsterten Tisch. Das ermöglicht es, auf gleicher Höhe zu flicken und zu reden. Die Kapelle liegt südlich, der Spielhof westlich.")
 (SOUTH TO BWD-CHAPEL)
 (WEST TO BWD-PLAY)
 (ACTION BWD-QUILT-ROOM)>

<OBJECT BWD-QUILT-PROP
 (IN BWD-QUILT) (DESC "Quiltrahmen") (SYNONYM RAHMEN) (ADJECTIVE QUILT)
 (FLAGS NDESCBIT) (ACTION BWD-QUILT-F)>

<ROOM BWD-PLAY
 (IN ROOMS) (DESC "Spielhof") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine flache Hüpfkästchenlinie neigt sich zu einem Abfluss hin. Wer auch immer sie gezeichnet hat, hat die Nummer sieben ausgelassen und später ein neues Feld eingequetscht. Stufen führen zum Kinderfenstersims hinauf. Der Quilttisch liegt östlich, die Warteschlange südlich, das Flussfenster westlich.")
 (UP TO BWD-SILL)
 (SOUTH TO BWD-QUEUE)
 (EAST TO BWD-QUILT)
 (WEST TO BWD-RIVER)>

<OBJECT BWD-PLAY-PROP
 (IN BWD-PLAY) (DESC "Hüpfkästchenlinie") (SYNONYM LINIE HUEPFKAESTCHEN) (ADJECTIVE HUEPFKAESTCHEN)
 (FLAGS NDESCBIT) (ACTION BWD-PLAY-F)>

<ROOM BWD-RIVER
 (IN ROOMS) (DESC "Flussfenster") (FLAGS RLANDBIT ONBIT)
 (LDESC "Vom niedrigen Fenster aus sieht der Fluss flach genug aus, um ihn zu falten. Ein Mannschaftshaken schwingt dort, wo er Leuten aus der Warteschlange signalisieren kann. Die Schürze liegt südlich, der Spielhof östlich.")
 (SOUTH TO BWD-APRON)
 (EAST TO BWD-PLAY)
 (ACTION BWD-RIVER-ROOM)>

<OBJECT BWD-RIVER-PROP
 (IN BWD-RIVER) (DESC "Mannschaftshaken") (SYNONYM HAKEN) (ADJECTIVE MANNSCHAFTS)
 (FLAGS NDESCBIT) (ACTION BWD-RIVER-F)>

<OBJECT BWD-TAG
 (IN BWD-ROOK-PROP) (DESC "roter Vogelanhänger") (SYNONYM ANHAENGER) (ADJECTIVE ROT VOGEL)
 (SIZE 1) (FLAGS TAKEBIT) (ACTION BWD-TAG-F)>

;"==== Taa II Aufzeichnungsdeck ===="

<ROOM BWD-WAKE
 (IN ROOMS) (DESC "Kielwellengang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Oberdeck bebt, dann fängt es sich. Ein Stück Klebeband am Kielwellengeländer löst sich im Takt der Bewegung. Eine Leiter führt hinunter zur Klangkammer. Die Linsentreppe beginnt nördlich; die Versorgungswiege liegt östlich.")
 (NORTH TO BWD-LENS)
 (EAST TO BWD-CHEST)
 (DOWN TO BW-WORLDSHIP)>

<OBJECT BWD-WAKE-PROP
 (IN BWD-WAKE) (DESC "Kielwellengeländer") (SYNONYM GELAENDER SCHIENE) (ADJECTIVE KIELWELLEN)
 (FLAGS NDESCBIT) (ACTION BWD-WAKE-F)>

<ROOM BWD-LENS
 (IN ROOMS) (DESC "Linsentreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Glasauge sitzt an der Treppenbiegung. Es wechselt seine Aufmerksamkeit zwischen der Klangkammer und den Räumen darüber. Der Kielwellengang erstreckt sich südlich. Die Tintenfreie Halle liegt nördlich oben an der Treppe, die Druckwarteschlange östlich.")
 (SOUTH TO BWD-WAKE)
 (NORTH TO BWD-HALL)
 (EAST TO BWD-PRINT)>

<OBJECT BWD-LENS-PROP
 (IN BWD-LENS) (DESC "Glasauge") (SYNONYM AUGE) (ADJECTIVE GLAS)
 (FLAGS NDESCBIT) (ACTION BWD-LENS-F)>

<ROOM BWD-CHEST
 (IN ROOMS) (DESC "Versorgungswiege") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Papierhülle hängt in einer Wiege an der Wand. Viele Lieferungen haben den Rand der Wiege glatt abgenutzt. Der Kielwellengang führt westlich. Die Druckwarteschlange beginnt nördlich.")
 (WEST TO BWD-WAKE)
 (NORTH TO BWD-PRINT)>

<OBJECT BWD-CHEST-PROP
 (IN BWD-CHEST) (DESC "Papierhülle") (SYNONYM HUELLE) (ADJECTIVE PAPIER)
 (FLAGS NDESCBIT CONTBIT) (ACTION BWD-CHEST-F) (CAPACITY 5)>

<ROOM BWD-HALL
 (IN ROOMS) (DESC "Tintenfreie Halle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Reihe von Abdrücken verläuft durch ein Drucklineal, das schwach nach Ozon riecht. Hier wurde keine Tinte verwendet. Die Treppe liegt südlich. Eine Hörkabine öffnet sich östlich, die Verwahrungsschublade liegt nördlich.")
 (SOUTH TO BWD-LENS)
 (EAST TO BWD-WHISPER)
 (NORTH TO BWD-CUSTODY)>

<OBJECT BWD-HALL-PROP
 (IN BWD-HALL) (DESC "Drucklineal") (SYNONYM LINEAL) (ADJECTIVE DRUCK)
 (FLAGS NDESCBIT) (ACTION BWD-HALL-F)>

<ROOM BWD-PRINT
 (IN ROOMS) (DESC "Druckwarteschlange") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Druckregal klickt alle paar Sekunden. Jeder Impuls bewegt eine leere Klammer so ordentlich wie eine echte Lieferung. Die Treppe liegt westlich, die Versorgungswiege südlich. Die Hörkabine liegt nördlich, wo der Schall trägt.")
 (WEST TO BWD-LENS)
 (SOUTH TO BWD-CHEST)
 (NORTH TO BWD-WHISPER)>

<OBJECT BWD-PRINT-PROP
 (IN BWD-PRINT) (DESC "Druckregal") (SYNONYM REGAL) (ADJECTIVE DRUCK)
 (FLAGS NDESCBIT) (ACTION BWD-PRINT-F)>

<ROOM BWD-WHISPER
 (IN ROOMS) (DESC "Hörkabine") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Kupferhörrohr zeigt zurück in seinen eigenen Mund. Es wiederholt ein winziges Klicken nach jedem Klicken im Druckregal. Die Kabine liegt zwischen der Tintenfreien Halle westlich und dem Stimmregister nördlich. Die Druckwarteschlange liegt südlich, die Mantelecke östlich.")
 (WEST TO BWD-HALL)
 (SOUTH TO BWD-PRINT)
 (NORTH TO BWD-REGISTER)
 (EAST TO BWD-CLOAK)>

<OBJECT BWD-WHISPER-PROP
 (IN BWD-WHISPER) (DESC "Kupferhörrohr") (SYNONYM HOERROHR) (ADJECTIVE KUPFER OHR)
 (FLAGS NDESCBIT) (ACTION BWD-WHISPER-F)>

<ROOM BWD-CLOAK
 (IN ROOMS) (DESC "Mantelecke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jemand hat einen Leitungsärmel um einen Haken gewickelt gelassen. Die Luft ist kühl und es ist gerade genug Platz zum Sitzen. Die Hörkabine liegt westlich. Das Druckbett liegt direkt nördlich, geschützt vor dem Luftzug.")
 (WEST TO BWD-WHISPER)
 (NORTH TO BWD-REDACTOR)>

<OBJECT BWD-CLOAK-PROP
 (IN BWD-CLOAK) (DESC "Leitungsärmel") (SYNONYM AERMEL) (ADJECTIVE LEITUNGS)
 (FLAGS NDESCBIT) (ACTION BWD-CLOAK-F)>

<ROOM BWD-CUSTODY
 (IN ROOMS) (DESC "Verwahrungsschublade") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Bolzen hält die gestempelte Verwahrungsplatte halb aus einem Schlitz heraus. Ihre Markierungen liegen gerade noch im Licht. Die Abdrücke beginnen in der Tintenfreien Halle südlich. Westlich ist festes Schott; das Stimmregister liegt östlich, der Kontrollzettelkäfig nördlich.")
 (SOUTH TO BWD-HALL)
 (EAST TO BWD-REGISTER)
 (NORTH TO BWD-COUNTERFOIL)>

<OBJECT BWD-CUSTODY-PROP
 (IN BWD-CUSTODY) (DESC "Verwahrungsplatte") (SYNONYM PLATTE) (ADJECTIVE VERWAHRUNG)
 (FLAGS NDESCBIT READBIT) (ACTION BWD-CUSTODY-F)>

<ROOM BWD-REGISTER
 (IN ROOMS) (DESC "Stimmregister") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Stimmregister wartet unter einer Glasdruckleiste. Die Markierungen am fernen Ende erscheinen genau eine nach der anderen. Die Hörkabine liegt südlich. Originale bleiben in der Verwahrungsschublade westlich, Proben werden am Druckbett östlich erstellt.")
 (SOUTH TO BWD-WHISPER)
 (WEST TO BWD-CUSTODY)
 (EAST TO BWD-REDACTOR)
 (ACTION BWD-REGISTER-ROOM)>

<OBJECT BWD-REGISTER-PROP
 (IN BWD-REGISTER) (DESC "Stimmregister") (SYNONYM REGISTER) (ADJECTIVE STIMM)
 (FLAGS NDESCBIT READBIT) (ACTION BWD-REGISTER-F)>

<ROOM BWD-REDACTOR
 (IN ROOMS) (DESC "Druckbett") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein flaches Druckbett liegt unter einer Presse. Zwei Anschläge markieren, wo ein leerer Streifen liegen sollte. Südlich liegt die Mantelecke, westlich das Register. Die Serviceklappe lässt dich von nördlich zu den Besatzungsmitgliedern hinuntersprechen.")
 (SOUTH TO BWD-CLOAK)
 (WEST TO BWD-REGISTER)
 (NORTH TO BWD-SERVICE)>

<OBJECT BWD-REDACTOR-PROP
 (IN BWD-REDACTOR) (DESC "Druckbett") (SYNONYM BETT PRESSE) (ADJECTIVE DRUCK)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (ACTION BWD-REDACTOR-F) (CAPACITY 5)>

<ROOM BWD-COUNTERFOIL
 (IN ROOMS) (DESC "Kontrollzettelkäfig") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein schmales Fenster lässt dich eine Kontrollzettelspule durch ein Gitter sehen. Die Spule dreht eine saubere Schlaufe auf einmal heraus. Die Verwahrungsschublade liegt südlich des Käfigs; die Serviceklappe liegt östlich.")
 (SOUTH TO BWD-CUSTODY)
 (EAST TO BWD-SERVICE)>

<OBJECT BWD-COUNTERFOIL-PROP
 (IN BWD-COUNTERFOIL) (DESC "Kontrollzettelspule") (SYNONYM SPULE) (ADJECTIVE KONTROLLZETTEL)
 (FLAGS NDESCBIT) (ACTION BWD-COUNTERFOIL-F)>

<ROOM BWD-SERVICE
 (IN ROOMS) (DESC "Serviceklappe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Schlitz unter dem Servicelautsprecher öffnet sich zum Deck unten. Dieser Teil des Schiffs klingt wie ein leerer Raum nach einer Besprechung. Das Bett liegt südlich; jenseits des Schotts westlich sitzt der Kontrollzettelkäfig.")
 (SOUTH TO BWD-REDACTOR)
 (WEST TO BWD-COUNTERFOIL)
 (ACTION BWD-SERVICE-ROOM)>

<OBJECT BWD-SERVICE-PROP
 (IN BWD-SERVICE) (DESC "Servicelautsprecher") (SYNONYM LAUTSPRECHER SCHLITZ) (ADJECTIVE SERVICE)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (ACTION BWD-SERVICE-F) (CAPACITY 5)>

<OBJECT BWD-SAMPLE
 (IN BWD-CHEST-PROP) (DESC "leeres Streifchen") (SYNONYM STREIFEN PROBE) (ADJECTIVE LEER BEDRUCKT)
 (SIZE 1) (FLAGS TAKEBIT READBIT) (DESCFCN BWD-SAMPLE-DESC) (ACTION BWD-SAMPLE-F)>

;"Ein geborgenes Pferd auf dem alten Paketregal."

<ROOM BW-PARCEL-ARCH (IN ROOMS) (DESC "Paketbogen") (FLAGS RLANDBIT ONBIT)
 (WEST TO BWX-DISPATCH-YARD) (EAST TO BW-COUNTER-SHELF) (DOWN TO BW-LOAN-STAIRS)
 (LDESC "Eine Paketwaage sitzt über dem schiefen Verbindungsstück des Bahnhofs. Der Versandhof liegt westlich. Leihtreppen führen hinunter unter das alte Paketregal östlich.")>

<ROOM BW-COUNTER-SHELF (IN ROOMS) (DESC "Tresen-Regal") (FLAGS RLANDBIT ONBIT)
 (WEST TO BW-PARCEL-ARCH) (EAST TO BW-TAG-PASSAGE) (DOWN TO BW-RETURN-TRAY)
 (ACTION BW-COUNTER-SHELF-F)>

<ROOM BW-LOAN-STAIRS (IN ROOMS) (DESC "Leihtreppe") (FLAGS RLANDBIT ONBIT)
 (UP TO BW-PARCEL-ARCH) (EAST TO BW-RETURN-TRAY)
 (LDESC "Die Bahnhofswand stammt aus einer Küstenstadt. Eine Stufe riecht noch nach nassem Salz, obwohl es nicht einmal eine Pfütze im Raum gibt. Ein bemalter Pfeil zeigt ostwärts die Stufen entlang zur Rückgabeschale. Der Paketbogen liegt oben.")>

<ROOM BW-RETURN-TRAY (IN ROOMS) (DESC "Rückgabeschale") (FLAGS RLANDBIT ONBIT)
 (UP TO BW-COUNTER-SHELF) (WEST TO BW-LOAN-STAIRS) (EAST TO BW-SHORT-BENCH)
 (LDESC "Die Unterseite des Regals ist mit Filz verkleidet, um herabfallende Pakete zu dämpfen. Eine Rückgabeschale ragt darunter hervor. An der Wand neben der Schale befindet sich ein dicker Holzgleiter. Das Tresen-Regal liegt oben, die Leihtreppe westlich und die kurze Bank östlich.")>

<ROOM BW-TAG-PASSAGE (IN ROOMS) (DESC "Markengang") (FLAGS RLANDBIT ONBIT)
 (WEST TO BW-COUNTER-SHELF) (SOUTH TO BW-SHORT-BENCH)
 (LDESC "Früher steckten Menschen ihre Abholmarken in eine Reihe von Messing-Klammern. Jetzt hat jemand eine Reihe von Namen hier hinterlassen, damit Familien sie von der Bank aus lesen können. Das Tresen-Regal liegt westlich, die kurze Bank südlich.")>

<ROOM BW-SHORT-BENCH (IN ROOMS) (DESC "Kurze Bank") (FLAGS RLANDBIT ONBIT)
 (NORTH TO BW-TAG-PASSAGE) (WEST TO BW-RETURN-TRAY) (EAST TO BWX-COMMONS)
 (ACTION BW-SHORT-BENCH-F)>

<OBJECT BW-PARCEL-SCALE (IN BW-PARCEL-ARCH) (DESC "Paketwaage")
 (SYNONYM WAAGE SCHALE) (ADJECTIVE PAKET BAHNHOF)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 20) (ACTION BW-PARCEL-SCALE-F)>

<OBJECT BW-PARCEL-WEIGHT (IN BW-PARCEL-SCALE) (DESC "eisernes Paketgewicht")
 (SYNONYM GEWICHT BLOCK) (ADJECTIVE EISEN PAKET)
 (SIZE 2) (FLAGS TAKEBIT)
 (INTERACTIONS "PUT:BW-HATCH-DISH;PUT-ON:BW-HATCH-DISH;PUT-ON:BW-PARCEL-SCALE")
 (ACTION BW-PARCEL-WEIGHT-F)>

<OBJECT BW-PARCEL-HATCH (IN BW-COUNTER-SHELF) (DESC "Paketluke")
 (SYNONYM LUKE GITTER ROST) (ADJECTIVE PAKET VERGITTERT)
 (FLAGS NDESCBIT CONTBIT SEARCHBIT TRANSBIT DOORBIT) (CAPACITY 8)
 (ACTION BW-PARCEL-HATCH-F)>

<OBJECT BW-HATCH-DISH (IN BW-COUNTER-SHELF) (DESC "flache Schale")
 (SYNONYM SCHALE UNTERTASSE) (ADJECTIVE FLACH MESSING)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 10) (ACTION BW-HATCH-DISH-F)>

<OBJECT BW-TIN-HORSE (IN BW-PARCEL-HATCH) (DESC "Blechpferd")
 (SYNONYM PFERD SPIELZEUG PONY) (ADJECTIVE BLECH RAEDERN GELIEHEN)
 (FLAGS TAKEBIT) (SIZE 2) (INTERACTIONS "GIVE:BW-TAVI") (ACTION BW-TIN-HORSE-F)>

<OBJECT BW-PARCEL-TRAY (IN BW-RETURN-TRAY) (DESC "Rückgabeschale")
 (SYNONYM SCHALE) (ADJECTIVE RUECKGABE FILZ)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT SEARCHBIT) (CAPACITY 12)
 (ACTION BW-PARCEL-TRAY-F)>

<OBJECT BW-PARCEL-SLIDER (IN BW-RETURN-TRAY) (DESC "Holzgleiter")
 (SYNONYM GLEITER BRETT) (ADJECTIVE HOLZ RUECKGABE)
 (FLAGS NDESCBIT) (ACTION BW-PARCEL-SLIDER-F)>

<OBJECT BW-LOAN-ARROW (IN BW-LOAN-STAIRS) (DESC "bemalter Pfeil")
 (SYNONYM PFEIL) (ADJECTIVE GEMALT BLAU)
 (FLAGS NDESCBIT READBIT) (ACTION BW-LOAN-ARROW-F)>

<OBJECT BW-CLAIM-CLIPS (IN BW-TAG-PASSAGE) (DESC "Abholklammern")
 (SYNONYM KLAMMERN NAMEN ETIKETTEN) (ADJECTIVE ABHOL MESSING)
 (FLAGS NDESCBIT PLURALBIT READBIT) (ACTION BW-CLAIM-CLIPS-F)>

<OBJECT BW-TAVI (IN BW-SHORT-BENCH) (DESC "Tavi")
 (SYNONYM TAVI KIND JUNGE) (ADJECTIVE WARTEND)
 (FLAGS NDESCBIT ACTORBIT) (INTERACTIONS "GIVE:BW-TIN-HORSE") (ACTION BW-TAVI-F)>

<OBJECT BW-TAVI-BENCH (IN BW-SHORT-BENCH) (DESC "Wartebank")
 (SYNONYM BANK SITZ) (ADJECTIVE WARTE KURZ)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 10) (ACTION BW-TAVI-BENCH-F)>
