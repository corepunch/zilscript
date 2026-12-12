<ROOM GATEHOUSE (DESC "Pförtnerhaus") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Die Fußbrücke führt nach Norden, das Lager liegt im Westen und der Hof im Osten.")
	(NORTH TO BRIDGE) (WEST TO STORE) (EAST TO YARD) (ACTION GATEHOUSE-F)>

<ROOM STORE (DESC "Werkzeuglager") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Im Regal für die Schleusenteile liegt ein quadratischer Abdruck. Das Pförtnerhaus liegt im Osten. Ein Weg führt an der Mauer entlang nach Norden.")
	(EAST TO GATEHOUSE) (NORTH TO WALL)>

<ROOM WALL (DESC "Mauerweg") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Unterhalb der Mauer schwappt Wasser an die Steine. Im Süden liegt das Lager. Eine Lücke im Geländer führt nach Osten zur Fußbrücke.")
	(SOUTH TO STORE) (EAST TO BRIDGE)>

<ROOM BRIDGE (DESC "Fußbrücke") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Die Fußbrücke überspannt die überflutete Straße. Im Norden liegt der Ausguck, im Süden das Pförtnerhaus. Durch eine Lücke im Westgeländer erreichst du den Mauerweg.")
	(NORTH TO LOOKOUT) (SOUTH TO GATEHOUSE) (WEST TO WALL)>

<ROOM LOOKOUT (DESC "Ausguck") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Die Scheinwerfer eines Busses glänzen auf der Talstraße. Die Fußbrücke führt nach Süden und der Laufsteg nach Osten.")
	(SOUTH TO BRIDGE) (EAST TO MAST IF CROSSING-OPEN ELSE "Die Lücke ist breiter als ein Schritt. Auf der Stationsseite hängt ein Brett im Scharnier.") (GLOBAL BOARD) (ACTION LOOKOUT-F)>

<ROOM YARD (DESC "Funkhof") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Eine Wasserlinie zieht sich über die Wand der Funkstation. Die Werkstatt liegt im Norden, die Laderampe im Osten und das Pförtnerhaus im Westen.")
	(NORTH TO WORKSHOP) (EAST TO LOADING) (WEST TO GATEHOUSE)>

<ROOM WORKSHOP (DESC "Werkstatt") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Die Werkbänke stehen über der Wasserlinie. Die Osttür führt zum Batterieraum. Im Norden liegt das Treppenhaus, im Süden der Hof.")
	(EAST TO BATTERY) (NORTH TO STAIR) (SOUTH TO YARD)>

<ROOM BATTERY (DESC "Batterieraum") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Ein Messgerät tickt noch. Hinter diesem Raum ist der Strom ausgefallen. Im Westen liegt die Werkstatt. Eine Seitentür führt nach Süden zur Laderampe.")
	(WEST TO WORKSHOP) (SOUTH TO LOADING)>

<ROOM LOADING (DESC "Laderampe") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Von der Laderampe tropft Wasser. Eine Leiter führt zum Absatz am Ablauf hinunter. Im Westen liegt der Hof, im Norden der Batterieraum.")
	(WEST TO YARD) (NORTH TO BATTERY) (DOWN TO LANDING)>

<ROOM STAIR (DESC "Treppenhaus") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Die Holzstufen dröhnen unter deinen Füßen. Die Treppe führt hinauf zum oberen Flur und hinunter zum Pumpenraum. Im Süden liegt die Werkstatt, im Osten der Schaltraum.")
	(UP TO HALL) (DOWN TO PUMP) (SOUTH TO WORKSHOP) (EAST TO CONTROL)>

<ROOM LANDING (DESC "Ablauf") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Du stehst auf einem Absatz über dem Kanal. Die Leiter führt zur Laderampe hinauf. Im Westen liegt der Pumpenraum, im Süden der Kanaleingang.")
	(UP TO LOADING) (WEST TO PUMP) (SOUTH TO CULVERT) (ACTION DRAIN-LANDING-F) (DOWN TO SLUICE IF GRILLE IS OPEN ELSE "Das Wartungsgitter versperrt den Schacht.")>

<ROOM CULVERT (DESC "Abflusskanal") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Über dem Wasser bleibt gerade genug Platz, um aufrecht zu gehen. Im Norden liegt der Ablauf. Der Absatz biegt nach Westen zur Schleuse ab.")
	(NORTH TO LANDING) (WEST TO SLUICE)>

<ROOM SLUICE (DESC "Schleuse") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Unter einer Vierkantöffnung sitzt der Ablaufschieber. Nach Osten führt ein Absatz in den Kanal. Die Nordtür führt zum Pumpenraum. Ein Schacht führt zum Ablauf hinauf.")
	(EAST TO CULVERT) (NORTH TO PUMP) (UP TO LANDING IF GRILLE IS OPEN ELSE "Das Wartungsgitter versperrt den Schacht.") (GLOBAL GRILLE)>

<ROOM PUMP (DESC "Pumpenraum") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Der Kabelkeller liegt im Westen, der Ablauf im Osten und die Schleuse im Süden. Stufen führen zum Treppenhaus hinauf.")
	(WEST TO VAULT IF VAULT-DRAINED ELSE "Die Stufen zum Kabelkeller stehen unter Wasser.") (EAST TO LANDING) (SOUTH TO SLUICE) (UP TO STAIR) (ACTION PUMP-F)>

<ROOM VAULT (DESC "Kabelkeller") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "An den Kabelregalen siehst du die Wasserlinie. Der Boden liegt wieder frei. Du kannst zum Schaltraum hochsteigen oder nach Osten zum Pumpenraum gehen.")
	(UP TO CONTROL) (EAST TO PUMP)>

<ROOM CONTROL (DESC "Schaltraum") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Neben der Tür zum Relaisraum im Osten steht eine Schalttafel. Im Norden liegt das Studio, im Westen das Treppenhaus. Die Wartungstreppe führt zum Kabelkeller hinunter.")
	(EAST TO RELAY) (NORTH TO STUDIO) (WEST TO STAIR) (DOWN TO VAULT IF VAULT-DRAINED ELSE "Die Stufen zum Kabelkeller stehen unter Wasser.")>

<ROOM STUDIO (DESC "Funkstudio") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Mina hält einen Stift über die Talkarte. Im Süden liegt der Schaltraum. Durch die Osttür kommst du in den oberen Flur.")
	(SOUTH TO CONTROL) (EAST TO HALL)>

<ROOM HALL (DESC "Oberer Flur") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Der Wind rüttelt an der Tür zum Maststeg im Osten. Im Westen liegt das Studio. Die Treppe führt wieder nach unten.")
	(EAST TO MAST) (WEST TO STUDIO) (DOWN TO STAIR)>

<ROOM MAST (DESC "Maststeg") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Im Westen liegt der Flur, im Osten der Relaisraum. Jenseits der Lücke im Süden liegt der Ausguck.")
	(WEST TO HALL) (EAST TO RELAY) (SOUTH TO LOOKOUT IF CROSSING-OPEN ELSE "Die Lücke ist breiter als ein Schritt. Auf der Stationsseite hängt ein Brett im Scharnier.") (ACTION MAST-F)>

<ROOM RELAY (DESC "Relaisraum") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
	(LDESC "Eine Fassung für die Spule liegt neben dem Antennenkabel. Im Westen liegt der Schaltraum. Die Nordtür führt hinaus auf den Maststeg.")
	(WEST TO CONTROL) (NORTH TO MAST)>

<OBJECT CRANK (IN STORE) (DESC "Kurbel")
	(SYNONYM KURBEL GRIFF) (ADJECTIVE EISERN EISERNE VIERKANT) (FLAGS TAKEBIT TURNBIT)
	(FDESC "Eine eiserne Kurbel hat ein blankes Vierkantende.") (ACTION CRANK-F)>

<OBJECT CHARGE-METER (IN BATTERY) (DESC "Messgerät")
	(SYNONYM MESSGERÄT MESSGERAET MESSER) (FLAGS NDESCBIT) (ACTION METER-F)>

<OBJECT FUSE (IN BATTERY) (DESC "Sicherung")
	(SYNONYM SICHERUNG) (ADJECTIVE KERAMIK ERSATZ) (FLAGS TAKEBIT)
	(FDESC "Neben dem Messgerät liegt eine Ersatzsicherung aus Keramik.")>

<OBJECT TETHER (IN WORKSHOP) (DESC "Seil")
	(SYNONYM SEIL LEINE) (ADJECTIVE LANG LANGE GEFLOCHTEN) (FLAGS TAKEBIT)
	(FDESC "Ein geflochtenes Seil hat an einem Ende eine Schlaufe.") (ACTION TETHER-F)>

<OBJECT COIL (IN VAULT) (DESC "Spule")
	(SYNONYM SPULE) (ADJECTIVE KUPFER TROCKEN TROCKENE) (FLAGS TAKEBIT)
	(FDESC "Auf dem obersten Regal liegt eine trockene Kupferspule.")>

<OBJECT RADIO (IN GATEHOUSE) (DESC "Funkgerät")
	(SYNONYM FUNKGERÄT FUNKGERAET RADIO) (ADJECTIVE STUMM STUMME)
	(FDESC "Aus dem Funkgerät kommen drei leise Klopfzeichen.") (ACTION RADIO-F)>

<OBJECT RECEIVER (IN LOOKOUT) (DESC "Empfänger")
	(SYNONYM EMPFÄNGER EMPFAENGER RADIO) (ADJECTIVE TRAGBAR TRAGBARE)
	(FDESC "Ein tragbarer Empfänger hat Verbindung zum Straßendienst.") (ACTION RECEIVER-F)>

<OBJECT SOCKET (IN SLUICE) (DESC "Vierkantöffnung")
	(SYNONYM VIERKANTÖFFNUNG VIERKANTOEFNUNG ÖFFNUNG OEFFNUNG SCHIEBER SCHLEUSE) (ADJECTIVE VIERKANT) (FLAGS CONTBIT OPENBIT NDESCBIT TURNBIT) (ACTION SOCKET-F)>

<OBJECT PANEL (IN CONTROL) (DESC "Schalttafel")
	(SYNONYM SCHALTTAFEL TAFEL HALTER) (ADJECTIVE SICHERUNG) (FLAGS CONTBIT OPENBIT NDESCBIT) (ACTION PANEL-F)>

<OBJECT RACK (IN RELAY) (DESC "Fassung")
	(SYNONYM FASSUNG HALTER) (ADJECTIVE SPULEN RELAIS) (FLAGS CONTBIT OPENBIT NDESCBIT) (ACTION RACK-F)>

<OBJECT AERIAL (IN MAST) (DESC "Antenne")
	(SYNONYM ANTENNE) (ADJECTIVE LOSE) (FLAGS NDESCBIT) (ACTION AERIAL-F)>

<OBJECT BOARD (IN MAST) (DESC "Brett")
	(SYNONYM BRETT BOHLE) (ADJECTIVE LANG LANGE)
	(FLAGS NDESCBIT) (ACTION BOARD-F)>

<OBJECT SIREN (IN STUDIO) (DESC "Sirenenknopf")
	(SYNONYM SIRENE KNOPF SIRENENKNOPF) (ADJECTIVE SIRENEN)
	(FDESC "Der versenkte Sirenenknopf hat drei fühlbare Punkte.") (ACTION SIREN-F)>

<OBJECT MIC (IN STUDIO) (DESC "Mikrofon")
	(SYNONYM MIKROFON MIKRO) (ADJECTIVE STUDIO)
	(FDESC "Ein Mikrofon hat eine federnde Sprechtaste.") (ACTION MIC-F)>

<OBJECT MINA (IN STUDIO) (DESC "Mina")
	(SYNONYM MINA) (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (ACTION MINA-F)>

<OBJECT SPANNER (IN WORKSHOP) (DESC "flacher Schraubenschlüssel")
	(SYNONYM SCHRAUBENSCHLÜSSEL SCHRAUBENSCHLUESSEL SCHLÜSSEL SCHLUESSEL) (ADJECTIVE FLACH FLACHER FLACHEN RING)
	(FLAGS TAKEBIT TOOLBIT) (FDESC "Ein flacher Schraubenschlüssel liegt in einer Kerbe auf der Werkbank.") (ACTION SPANNER-F)>

<OBJECT GRILLE (IN LANDING) (DESC "Wartungsgitter")
	(SYNONYM WARTUNGSGITTER GITTER KLAPPE) (ADJECTIVE WARTUNGS STAHL)
	(FLAGS DOORBIT NDESCBIT) (ACTION GRILLE-F)>

<OBJECT LAMP-CELL (IN BATTERY) (DESC "Trockenbatterie")
	(SYNONYM TROCKENBATTERIE BATTERIE ZELLE) (ADJECTIVE TROCKEN TROCKENE TROCKENEN ERSATZ)
	(FLAGS TAKEBIT) (FDESC "In einem Kreidekreis liegt eine Trockenbatterie.") (ACTION LAMP-CELL-F)>

<OBJECT SIGNAL-LAMP (IN STORE) (DESC "Handlampe")
	(SYNONYM HANDLAMPE LAMPE LEUCHTE TASCHENLAMPE) (ADJECTIVE SIGNAL HAND)
	(FLAGS TAKEBIT CONTBIT OPENBIT LIGHTBIT) (FDESC "An einem Haken hängt eine Handlampe mit abgeschirmter Linse.") (ACTION SIGNAL-LAMP-F)>

<OBJECT SIGNAL-CARD (IN BRIDGE) (DESC "Signalkarte")
	(SYNONYM SIGNALKARTE KARTE ZETTEL) (ADJECTIVE SIGNAL GEWACHST GEWACHSTE GEWACHSTEN)
	(FLAGS TAKEBIT READBIT) (FDESC "Am Geländer hat sich eine gewachste Signalkarte verfangen.") (ACTION SIGNAL-CARD-F)>

<OBJECT WEDGE (IN WALL) (DESC "Holzkeil")
	(SYNONYM HOLZKEIL KEIL) (ADJECTIVE HOLZ HÖLZERN HÖLZERNER HÖLZERNEN)
	(FLAGS TAKEBIT) (FDESC "Ein Holzkeil ist von der Mauerbrüstung gefallen.") (ACTION WEDGE-F)>

<OBJECT OILCAN (IN PUMP) (DESC "Ölkanne")
	(SYNONYM ÖLKANNE OELKANNE KANNE ÖLER OELER) (ADJECTIVE ÖL OEL ENG SCHMAL SCHMALE SCHMALEN)
	(FLAGS TAKEBIT) (FDESC "Eine verbeulte Ölkanne hat eine schmale Tülle für Ritzen.") (ACTION OILCAN-F)>

<OBJECT HEADSET (IN RELAY) (DESC "Kopfhörer")
	(SYNONYM KOPFHÖRER KOPFHOERER HÖRER HOERER HEADSET) (ADJECTIVE KONTROLL GEPOLSTERT GEPOLSTERTE GEPOLSTERTEN)
	(FLAGS TAKEBIT) (FDESC "Neben dem Relais hängt ein gepolsterter Kopfhörer.") (ACTION HEADSET-F)>

<OBJECT VALLEY-MAP (IN STUDIO) (DESC "Talkarte")
    (SYNONYM TALKARTE LANDKARTE TALSTRASSE SCHOTTERBUCHT KURVE)
    (FLAGS READBIT NDESCBIT) (ACTION VALLEY-MAP-F)>
