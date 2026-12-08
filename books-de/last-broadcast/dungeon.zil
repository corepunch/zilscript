<GLOBAL LX-TIDE-NOTED <>>
<GLOBAL LX-MONITOR-OFF <>>
<GLOBAL LX-MONITOR-HEARD <>>
<GLOBAL LX-SERVICE-CUT <>>
<GLOBAL LX-RISER-OPEN <>>
<GLOBAL LX-MARKED-ACCOUNTS <>>
<GLOBAL LX-AUDITED <>>
<GLOBAL LX-SECOND-WITNESS <>>
<GLOBAL LX-SEALED <>>

<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT>
<GLOBAL LB-WON <>>
<GLOBAL LB-CLOCK <>>
<GLOBAL LB-SOUND <>>
<GLOBAL LB-PROVENANCE <>>
<GLOBAL LB-TRACE <>>
<GLOBAL LB-WEAPON <>>
<GLOBAL LB-ROUTE <>>
<GLOBAL LB-RUTH-CLEARED <>>
<GLOBAL LB-EDITH-CLEARED <>>
<GLOBAL LB-TOMAS-CLEARED <>>
<GLOBAL LB-MOTIVE <>>
<GLOBAL LB-RECONSTRUCTED <>>
<GLOBAL LB-STAIN-SEEN <>>
<GLOBAL LB-LEDGER-SEEN <>>
<GLOBAL LB-DRESSING-SEEN <>>
<GLOBAL LB-RECEIPT-SEEN <>>

<GLOBAL SCORE-MAX 70>
<GLOBAL RANKINGS
    <LTABLE "Neugieriger Besucher"
         "Lehrlingsforscher"
         "Erfahrener Detektiv"
         "Hauptinspektor"
         "Letzter Sender">>

<OBJECT LB-RELIEF-TOPIC (IN LOCAL-GLOBALS) (DESC "Hilfspakete")
 (SYNONYM RELIEF PARCELS AID) (FLAGS NDESCBIT)>
<OBJECT LB-HATCH (IN LOCAL-GLOBALS) (DESC "Wartungsluke") (SYNONYM HATCH TRAPDOOR SPINDLE BOLT SMEAR LUKE WARTUNGSLUKE) (ADJECTIVE SERVICE SQUARE FLUSH OPEN OFFICE IRON) (FLAGS NDESCBIT DOORBIT) (INTERACTIONS "USE-WITH:LB-SPANNER,LB-STYLUS;OPEN:LB-SPANNER;UNLOCK:LB-SPANNER") (ACTION LB-HATCH-F)>
<OBJECT LB-TEA-TOPIC (IN LOCAL-GLOBALS) (DESC "Tee")
 (SYNONYM TEA DRINK) (ADJECTIVE COLD) (FLAGS NDESCBIT)>
<OBJECT LB-VANE (IN LOCAL-GLOBALS) (DESC "Julian Vane") (SYNONYM VANE OWNER JULIAN) (ADJECTIVE JULIAN VANE) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-VANE-F)>
<OBJECT LB-BROADCAST (IN LOCAL-GLOBALS) (DESC "Sendungen") (SYNONYM BROADCAST APPEAL ALIBI VOICE SOUND MURDER RECORDING) (ADJECTIVE APPEAL RECORDED SIX-MINUTE) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-BROADCAST-F)>
<OBJECT LB-COVERED-WALK (IN LOCAL-GLOBALS) (DESC "überdachter Spaziergang")
    (SYNONYM WALK WALKWAY BOARDS) (ADJECTIVE COVERED WOODEN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Ein Wellblechstreifen hält die mittleren Bretter trocken. Regen bläst auf der Luftseite ein.")
    (ACTION LB-COVERED-WALK-F)>
<OBJECT LB-DOORS (IN LOCAL-GLOBALS) (DESC "Tür")
    (SYNONYM DOOR DOORS DOORWAY PANEL) (ADJECTIVE PAINTED GLASS)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Eine gewöhnliche gemalte Tür, angeschwollen von der Feuchtigkeit. Wie jede Tür in der Station steht sie offen, und keine von ihnen hat ein Schloss, das diesen Namen wert ist.")
    (ACTION LB-DOORS-F)>
<OBJECT LB-LADDER (IN LOCAL-GLOBALS) (DESC "Eisenleiter")
    (SYNONYM LADDER RUNGS) (ADJECTIVE IRON)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Eine eiserne Leiter, deren Sprossen hell getragen wurden, wurde an die Wand des Schachtes zwischen der Werkstatt und dem Generatorraum geschraubt.")
    (ACTION LB-LADDER-F)>
<OBJECT LB-MARKER-TOPIC (IN LOCAL-GLOBALS) (DESC "Dachleuchte")
 (SYNONYM LAMP LAMPS LIGHT LIGHTS MARKER) (ADJECTIVE ROOF MARKER)
 (FLAGS NDESCBIT)>

<OBJECT LB-RELIEF-GRILLE (IN LOCAL-GLOBALS) (DESC "Eisengitter")
 (SYNONYM GRILLE GRILL BARS APERTURE) (ADJECTIVE IRON NARROW)
 (FLAGS NDESCBIT) (ACTION LB-RELIEF-GRILLE-F)>

<ROOM LB-LANDING (IN ROOMS) (DESC "Anleger von Saint Bride")
 (EAST TO LX-EBB)
	(LDESC "Regen peitscht über den Anleger und an einer salzverkrusteten Stationsuhr vorbei. In der Stationstür im Norden schwingt ein Licht. Kein Postboot wird kommen. Die Ebbetreppe führt nach Osten hinunter.")
	(NORTH TO LB-HALL) (GLOBAL LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-HALL (IN ROOMS) (DESC "Eingangshalle")
	(LDESC "Nasse Mäntel tropfen unter der Ankündigungstafel. Vanes Büro liegt im Norden, das Studio im Osten und die Küche im Westen. Eine Treppe führt hinauf zu den Schlafräumen; im Süden liegt der Anleger.")
	(NORTH TO LB-OFFICE) (EAST TO LB-STUDIO) (WEST TO LB-KITCHEN) (UP TO LB-BUNKROOM) (SOUTH TO LB-LANDING) (GLOBAL LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-OFFICE (IN ROOMS) (DESC "Büro von Vane")
	(ACTION LB-OFFICE-F)
	(SOUTH TO LB-HALL) (DOWN TO LB-PASSAGE IF LB-HATCH IS OPEN ELSE "Die Luke ist zugeschraubt; seine quadratische Spindel nimmt einen Spannschlüssel.") (GLOBAL LB-HATCH LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-STUDIO (IN ROOMS) (DESC "Sendestudio")
 (NORTH TO LX-DUBBING)
	(LDESC "Brauner Filz dämpft den Sturm. Ruth Bell murmelt neben einer Ablage am Mikrofon. Eine verglaste Tür führt nach Osten in den Kontrollraum, der Überspielgang nach Norden und die Halle nach Westen.")
	(WEST TO LB-HALL) (EAST TO LB-CONTROL) (GLOBAL LB-VANE LB-BROADCAST LB-DOORS LB-TEA-TOPIC) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-CONTROL (IN ROOMS) (ACTION LB-CONTROL-LOOK) (DESC "Kontrollraum")
	(WEST TO LB-STUDIO) (NORTH TO LB-CUTTING) (SOUTH TO LB-WORKSHOP) (GLOBAL LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-CUTTING (IN ROOMS) (ACTION LB-CUTTING-LOOK) (DESC "Scheibenschneideraum")
	(SOUTH TO LB-CONTROL) (EAST TO LB-ARCHIVE) (GLOBAL LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-ARCHIVE (IN ROOMS) (ACTION LB-ARCHIVE-LOOK) (DESC "Archiv")
	(WEST TO LB-CUTTING) (GLOBAL LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-WORKSHOP (IN ROOMS) (DESC "Wartungswerkstatt")
 (EAST TO LX-CHARTROOM)
	(LDESC "Über der Werkbank liegt der Geruch von Lötzinn und Öl in der Luft. Eine Stufe führt nach Norden in den Kontrollraum. Eine Eisenleiter steigt zum Generator hinunter; im Osten liegt das Lohnbüro.")
	(NORTH TO LB-CONTROL) (DOWN TO LB-GENERATOR) (GLOBAL LB-LADDER) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-GENERATOR (IN ROOMS) (DESC "Generatorraum")
 (EAST TO LX-SUMP)
	(LDESC "Der Dieselgenerator hämmert neben einem Trommelschreiber. Eine Eisenleiter führt hinauf zur Werkstatt. Im Norden beginnt der Kabelgang, im Osten liegt der Einlasssumpf.")
	(UP TO LB-WORKSHOP) (NORTH TO LB-PASSAGE) (GLOBAL LB-LADDER) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-PASSAGE (IN ROOMS) (DESC "Kabeldurchführung")
	(ACTION LB-PASSAGE-F)
	(SOUTH TO LB-GENERATOR) (UP TO LB-OFFICE IF LB-HATCH IS OPEN ELSE "Die Luke ist zugeschraubt; eine quadratische Spindel steht dir gegenüber.") (GLOBAL LB-HATCH) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-KITCHEN (IN ROOMS) (ACTION LB-KITCHEN-LOOK) (DESC "Stationsküche")
	(EAST TO LB-HALL) (WEST TO LB-TELEGRAPH) (GLOBAL LB-VANE LB-BROADCAST LB-DOORS) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-TELEGRAPH (IN ROOMS) (DESC "Telegraphenraum")
 (NORTH TO LX-CANVAS)
	(LDESC "Der Messingklopfer klickt zwischen Glasbatterien. Tomas Vale beugt sich über den Telegrafenschlüssel. Eine Eisentreppe führt durch eine Luke zum Dach. Die Küche liegt im Osten, die Unterkunft Reliance Shelter im Norden.")
	(EAST TO LB-KITCHEN) (UP TO LB-PLATFORM) (GLOBAL LB-VANE LB-BROADCAST LB-RELIEF-TOPIC) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-PLATFORM (IN ROOMS) (DESC "Antennenplattform")
 (NORTH TO LX-WALKFAST)
	(LDESC "Der Sturm singt in den Antennendrähten. Eine grüne Signallampe leuchtet auf dem nassen Eisen. Die Eisentreppe führt hinunter in den Telegrafenraum. Ein überdachter Gang verbindet die Plattform im Osten mit dem Schlafraum; im Norden liegt der Dachvorsprung.")
	(DOWN TO LB-TELEGRAPH) (EAST TO LB-BUNKROOM) (GLOBAL LB-COVERED-WALK) (FLAGS RLANDBIT ONBIT)>
<ROOM LB-BUNKROOM (IN ROOMS) (DESC "Schlafraum")
 (NORTH TO LX-SPINE)
	(LDESC "Regen trommelt über vier Eisenkojen. Ada Mercer sitzt unter dem Wartungsplan. Eine Treppe führt hinunter in die Halle, ein überdachter Gang im Westen zur Antennenplattform und im Norden liegt die Beweisnische.")
	(DOWN TO LB-HALL) (WEST TO LB-PLATFORM) (GLOBAL LB-VANE LB-BROADCAST LB-COVERED-WALK LB-DOORS) (FLAGS RLANDBIT ONBIT)>

<ROOM LX-SPINE (IN ROOMS) (DESC "Evidence Recess") (FLAGS RLANDBIT ONBIT)
 (LDESC "Regen läuft die rissige Wand entlang, neben einem trockenen Aktenrücken. Der Stockraum ist südlich, Insurance Landing östlich. Jointing Desk liegt westlich, Tool Return Bay südwestlich und Quiet Cut nordöstlich.")
 (SOUTH TO LB-BUNKROOM)
 (EAST TO LX-TAGSTAMP)
 (WEST TO LX-JOIN)
 (SW TO LX-ROLLUP)
 (NE TO LX-COLDWALK)>
<ROOM LX-TAGSTAMP (IN ROOMS) (DESC "Versicherungslandung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein hölzerner Maßstab ragt über den Durchgang hinaus. Sein Stahl-Berichtsstempel hängt über einer schmalen Plattform, wo ein Paket angehoben werden könnte. Der Weg gabelte sich nach Westen zur Evidenz-Rezession und nach Norden zum Zeugenstuhl. Das Ermittlerregal ist im Nordosten.")
 (WEST TO LX-SPINE)
 (NORTH TO LX-LIFTBENCH)
 (NE TO LX-BOXSLOT)>
<ROOM LX-LIFTBENCH (IN ROOMS) (DESC "Zeugenstuhl") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Stuhl ist eher zur Wand als zum Tisch gerichtet. Ein gefalteter grüner Handlauf unter seinem Sitz ist mit altem Seil gepolstert. Die Insurance Landing ist im Süden, mit der Transfer Recess im Osten. Die Spitze des Racks ist im Norden.")
 (SOUTH TO LX-TAGSTAMP)
 (EAST TO LX-ROPECROSS)
 (NORTH TO LX-SOAK)>
<ROOM LX-ROPECROSS (IN ROOMS) (DESC "Übertragungsausnehmung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Durchgang verengt sich um eine Kalksäule. Eine Probeschnur sitzt zwischen zwei Haken auf der Innenseite. Der Zeugenstuhl befindet sich im Westen, mit dem Untersuchungsregal im Süden. Das Testregal befindet sich im Osten.")
 (WEST TO LX-LIFTBENCH)
 (SOUTH TO LX-BOXSLOT)
 (EAST TO LX-RETURNKEY IF LX-SERVICE-CUT ELSE "Der Zeugenausschnitt im Test-Rack hält die Trockenpause geschlossen.")>
<ROOM LX-BOXSLOT (IN ROOMS) (DESC "Shelf des Ermittlers") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Boards halten den nummerierten Siegelkasten trocken. Die Transfermulde befindet sich nördlich neben dem Kontoauszugsraum östlich. Das Verkaufsbüro liegt im Westen und die Versicherung landet im Südwesten.")
 (NORTH TO LX-ROPECROSS)
 (EAST TO LX-SLAT)
 (WEST TO LX-FORM)
 (SW TO LX-TAGSTAMP)>
<ROOM LX-SLAT (IN ROOMS) (DESC "Sturm-Statement-Raum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Regen klingt anders über drei dünnen Lamellen anstelle einer Planke. Eine Reihe von Aussagekarten ist flach unter einem alten Messingstall. Das Regal des Ermittlers ist im Westen, mit dem Ruhigen Schnitt im Norden. Das Paketzimmer ist im Süden.")
 (WEST TO LX-BOXSLOT)
 (NORTH TO LX-COLDWALK)
 (SOUTH TO LX-UNIONSEAL)>
<ROOM LX-COLDWALK (IN ROOMS) (DESC "Ruhig geschnitten") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier können Sie die Wellen hören, ohne ihren ersten Schlag zu hören. Ein schwarzer akustischer Schild ragt vom Türrahmen. Der Storm Statement Room ist im Süden, mit der Post Capstan im Osten. Die Evidence Recess ist im Südwesten.")
 (SOUTH TO LX-SLAT)
 (EAST TO LX-RAINCHECK)
 (SW TO LX-SPINE)>
<ROOM LX-RAINCHECK (IN ROOMS) (DESC "Mail Capstan") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wasser fällt in den Schacht. Eine Handantriebswelle hält ein Seil darüber. Quiet Cut läuft nach Westen und der Hilfslampenschrank ist nach Osten.")
 (WEST TO LX-COLDWALK)
 (EAST TO LX-LEVER)>
<ROOM LB-DRIP-STAIR (IN ROOMS) (DESC "Tröpfchen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Regen fällt von einer Schleife im Kupferdraht, bevor er die Station erreicht. Eine Jobbörse hängt an der Landung. Der überdeckte Traufe liegt südlich und die Prüfbank nördlich.")
 (SOUTH TO LX-WALKFAST) (NORTH TO LB-RETURN-BENCH)>
<ROOM LB-RETURN-BENCH (IN ROOMS) (DESC "Rücklaufschienenbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pike arbeitet an einer Bank und schüttelt zwischen zwei Kontakten Akten. Eine Federkurbel steht neben ihr. Die Treppe ist nach Süden, eine Tür nach Norden öffnet sich zum ausgeschnittenen Schrank und die Empfängerhaube ist nach Osten.")
 (SOUTH TO LB-DRIP-STAIR) (EAST TO LB-RECEIVER-HOOD) (NORTH TO LB-CUTOUT-CUPBOARD) (GLOBAL LB-BROADCAST)>
<ROOM LB-CUTOUT-CUPBOARD (IN ROOMS) (DESC "Ausgeschnittener Schrank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Rückführungspaar der Station endet hier an einem hölzernen, ausgeschnittenen Hebel. Nichts anderes ist damit verbunden. Ein Kabel läuft durch die Wand der Bank hinunter, das andere verschwindet östlich unter dem Boden des Empfängers. Die Bank ist südlich und die Haube ist südöstlich.")
 (SOUTH TO LB-RETURN-BENCH) (SE TO LB-RECEIVER-HOOD)>
<ROOM LB-RECEIVER-HOOD (IN ROOMS) (DESC "Empfänger Hood") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei Messingglocken stehen über einem einzigen Papierstreifen. Die Terminals daneben sind gestempelt CRANK und RETURN. Die Bank ist westlich und der ausgeschnittene Schrank ist nordwestlich.")
 (WEST TO LB-RETURN-BENCH) (NW TO LB-CUTOUT-CUPBOARD)>
<ROOM LB-LOW-SIGHT (IN ROOMS) (DESC "Niedrige Sicht") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Brüstungsschnitt ist niedrig genug, um ein Knie gegen den Teer zu legen. Sein schmaler Sichtschlitz blickt über ein Dachtal, genau dort, wo der Wind den Regen antreibt. Wind Screen ist südlich; Watch Recess ist östlich; die Scupper Stage ist nördlich.")
 (SOUTH TO LX-LATTICE) (EAST TO LB-WATCH-RECESS) (NORTH TO LB-SCUPPER-STAGE)>
<ROOM LB-WATCH-RECESS (IN ROOMS) (DESC "Bewachung Recess") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-WATCH-RECESS-F)
 (WEST TO LB-LOW-SIGHT) (EAST TO LB-GAUGE-WALK) (NORTH TO LB-HIGH-SIGHT)
 (GLOBAL LB-MARKER-TOPIC)>
<ROOM LB-SCUPPER-STAGE (IN ROOMS) (DESC "Scupper Stage") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei gekreuzte Bretter erreichen das Dachtal, ohne die Stiefel hinein zu nehmen. Ein Speichelrad sitzt am anderen Ende in einer Klemme. Man kann sich darüber lehnen, um den Talboden zu sehen. Low Sight ist südlich; High Sight ist östlich.")
 (SOUTH TO LB-LOW-SIGHT) (EAST TO LB-HIGH-SIGHT)>
<ROOM LB-HIGH-SIGHT (IN ROOMS) (DESC "Hohe Sicht") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Tal liegt unter deinen Füßen statt vor deinen Augen. Ein Sichtrahmen wurde in Schulterhöhe an den Stein geschraubt. Der Speichel ist im Westen, die Watch Recess im Süden und das Marker Loft im Osten.")
 (WEST TO LB-SCUPPER-STAGE) (SOUTH TO LB-WATCH-RECESS) (EAST TO LB-MARKER-LOFT)>
<ROOM LB-MARKER-LOFT (IN ROOMS) (DESC "Marker Loft") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Dachlampe steht in einem Schieferrahmen. Ihre Klapphaube schwärzt aus dem Tal, ohne die Lampe auszuschalten. High Sight ist nach Westen, der Pegelweg ist nach Süden.")
 (WEST TO LB-HIGH-SIGHT) (SOUTH TO LB-GAUGE-WALK)>
<ROOM LB-GAUGE-WALK (IN ROOMS) (DESC "Beam Gauge Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Wand hier ist quadratisch verkreidet. Ein dünnes Lichtstrahlgerät hat ein Quadrat, das fehlt, wobei genug grauer Himmel zeigt, um zu sehen, dass es absichtlich geschnitten wurde.")
 (WEST TO LB-WATCH-RECESS) (NORTH TO LB-MARKER-LOFT) (SW TO LX-CONDOR)>
<ROOM LB-OIL-STEPS (IN ROOMS) (DESC "Ölstufen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Stiefel hat auf jeder zweiten Lauffläche einen weißen Halbmond Salz gedruckt. Ein Gangplan ist unter einer Blechfalte abgeschnitten. Der Bootshaken-Rack liegt im Westen, der Peg Porch im Süden und der Seam Room im Osten.")
 (WEST TO LX-BOATHOOK) (SOUTH TO LB-PEG-PORCH) (EAST TO LB-SEAM-ROOM)>
<ROOM LB-PEG-PORCH (IN ROOMS) (DESC "Peg Porch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Pflocken wurden alle in Schulterhöhe eingetrieben, außer dem letzten, der dort sitzt, wo jemand, der kürzer ist, seinen eigenen Mantel tragen könnte. Die Öltreppe liegt im Norden und der Salzladen im Osten.")
 (NORTH TO LB-OIL-STEPS) (EAST TO LB-SALT-STORE)>
<ROOM LB-SALT-STORE (IN ROOMS) (DESC "Salzlager") (FLAGS RLANDBIT ONBIT)
 (LDESC "Salz hat sich in einem Tablett unter der Arbeitskleidung gestapelt. Peg Porch liegt im Westen, die Nahtkammer im Norden und die Sturmbank im Osten.")
 (WEST TO LB-PEG-PORCH) (NORTH TO LB-SEAM-ROOM) (EAST TO LB-STORM-BENCH)>
<ROOM LB-SEAM-ROOM (IN ROOMS) (DESC "Nahtraum") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-SEAM-ROOM-F)
 (WEST TO LB-OIL-STEPS) (SOUTH TO LB-SALT-STORE) (EAST TO LB-ISSUE-LANDING)
 (GLOBAL LB-COAT-TOPIC)>
<ROOM LB-ISSUE-LANDING (IN ROOMS) (DESC "Ausgabe Landung") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-ISSUE-LANDING-F)
 (WEST TO LB-SEAM-ROOM) (SOUTH TO LB-STORM-BENCH)
 (GLOBAL LB-COAT-TOPIC)>
<ROOM LB-STORM-BENCH (IN ROOMS) (DESC "Sturmbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Wasser neigt sich in eine Aussparung, wo ein geölter Riemen gedehnt wird. Der Salzspeicher befindet sich im Westen, Issue Landing im Norden und das Seeschreiberhaus im Südwesten.")
 (WEST TO LB-SALT-STORE) (NORTH TO LB-ISSUE-LANDING) (SW TO LX-TIDEHOUSE)>

<ROOM LB-SORTING-BAY (IN ROOMS) (DESC "Sortierbucht") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Netzschwimmer wurden danach sortiert, wie weit sie noch außerhalb des Wassers sitzen. Eine Kreidezahl wird auf der höchsten Kiste zerkratzt. Die Coil Steps sind nach Westen, die Runnel Lip nach Norden und die Tool Peg nach Osten.")
 (WEST TO LX-STEPS) (NORTH TO LB-RUNNEL-LIP) (EAST TO LB-TOOL-PEG)>
<ROOM LB-RUNNEL-LIP (IN ROOMS) (DESC "Runnal Lip") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-RUNNEL-LIP-F)
 (SOUTH TO LB-SORTING-BAY) (EAST TO LB-NEAR-SOCKET)>
<ROOM LB-TOOL-PEG (IN ROOMS) (DESC "Werkzeugpfanne") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Nagel in der Wand hat ein sauberes Gesicht, wo die Tür anklopfte. Ein langgezogener Griffhaken wurde dort gelassen. Sorting Bay ist im Westen, die Near Socket im Norden und Store Stairs im Osten.")
 (WEST TO LB-SORTING-BAY) (NORTH TO LB-NEAR-SOCKET) (EAST TO LB-STORE-STAIRS)>
<ROOM LB-NEAR-SOCKET (IN ROOMS) (DESC "In der Nähe von Socket") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-SOCKET-LOOK)
 (WEST TO LB-RUNNEL-LIP) (SOUTH TO LB-TOOL-PEG) (EAST PER LB-BOARD-EAST)>
<ROOM LB-STORE-STAIRS (IN ROOMS) (DESC "Treppen lagern") (FLAGS RLANDBIT ONBIT)
 (LDESC "Auf halbem Weg weiten sich die Treppen so weit, dass sich ein langes Objekt drehen kann. Die Schiene ist mit einer Spannweite geschnitzt, auf der sie früher von Brettern getroffen wurde. Die Werkzeugpfanne liegt im Westen, die Far Socket im Norden und der Netzbogen im Osten.")
 (WEST TO LB-TOOL-PEG) (NORTH TO LB-FAR-SOCKET) (EAST TO LB-NET-ARCH)>
<ROOM LB-FAR-SOCKET (IN ROOMS) (DESC "Far Socket") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-SOCKET-LOOK)
 (WEST PER LB-BOARD-WEST) (SOUTH TO LB-STORE-STAIRS) (NORTH TO LB-STRAINER-LANDING)>
<ROOM LB-STRAINER-LANDING (IN ROOMS) (DESC "Strainer Landung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Wasser geht unter dem Pflaster durch ein gelenkiges Eisensieb. Die Zwischenräume zwischen den Stäben sind schmal genug, um ein Brett zu stoppen, ohne den Strom zu stoppen. Ein Gegengewicht hängt locker. Far Socket ist südlich; Net Arch ist südöstlich.")
 (SOUTH TO LB-FAR-SOCKET) (SE TO LB-NET-ARCH)>
<ROOM LB-NET-ARCH (IN ROOMS) (DESC "Netzbogen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Rollwade wurde mit einem Seemannsknoten an die Unterseite des Bogens gebunden. Von hier aus kann man über das Wasser gelangen, ohne die Kreuzung zu benutzen. Store Stairs sind nach Westen, Strainer Landing nach Nordwesten und Fisherman's Turn nach Norden.")
 (WEST TO LB-STORE-STAIRS) (NW TO LB-STRAINER-LANDING) (NORTH TO LX-DRYSTEP)>

;"New rooms come before fixtures so the native ZIP exits retain byte destinations.
  The shelter relief rooms:"
<ROOM LB-FELT-LANE (IN ROOMS) (DESC "Filzspur") (FLAGS RLANDBIT ONBIT)
 (LDESC "Schmale Abschläge wurden über die Bretter geheftet, um sie weniger rutschig zu machen. Eine schwache Reihe von kleinen Fußabdrücken stoppt an einem Ort, an dem jemand angehoben wurde. Reliance Shelter ist östlich, Exchange Counter West und Washer Steps Süd.")
 (EAST TO LX-CANVAS) (WEST TO LB-EXCHANGE) (SOUTH TO LB-WASHER-STEPS)>
<ROOM LB-EXCHANGE (IN ROOMS) (DESC "Umtauschzähler") (FLAGS RLANDBIT ONBIT) (ACTION LB-EXCHANGE-LOOK)
 (EAST TO LB-FELT-LANE) (WEST TO LB-PEEP-GRILLE) (NORTH TO LB-DRYING-GALLERY) (GLOBAL LB-RELIEF-TOPIC)>
<ROOM LB-PEEP-GRILLE (IN ROOMS) (DESC "Peep Grille") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Reliefspeicher ist durch einen brusthohen Eisengitter sichtbar. Es gibt nur Platz, um eine Karte zu übergeben, kein Handgelenk. Durch sie kann man die weit entfernte Ladentür sehen. Exchange Counter ist östlich und der Side Entry nördlich.")
 (EAST TO LB-EXCHANGE) (NORTH TO LB-SIDE-ENTRY) (GLOBAL LB-RELIEF-GRILLE)>
<ROOM LB-DRYING-GALLERY (IN ROOMS) (DESC "Trockengalerie") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hemden wurden falsch aufgehängt. Sie tropfen in Untertassen, die unter dem Saum liegen, wobei jede Untertasse leise ein anderes Familienwappen zeigt. Exchange Counter ist Süden und der Side Entry Westen.")
 (SOUTH TO LB-EXCHANGE) (WEST TO LB-SIDE-ENTRY)>
<ROOM LB-SIDE-ENTRY (IN ROOMS) (DESC "Seiteneinfahrt") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine kleine Tür öffnet sich zum Parcel Store im Westen. Seine Verriegelung wurde niedrig gelegt, damit die Kinder trockene Decken ausfahren können. Die Drying Gallery liegt östlich und die Peep Grille südlich.")
 (WEST TO LB-PARCEL-STORE) (EAST TO LB-DRYING-GALLERY) (SOUTH TO LB-PEEP-GRILLE)>
<ROOM LB-PARCEL-STORE (IN ROOMS) (DESC "Paketladen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Wechselzähler ist durch ein Gitter in der Südwand sichtbar, außer Reichweite, der Seiteneingang ist nach Osten und die Dachwand nach Westen.")
 (EAST TO LB-SIDE-ENTRY) (WEST TO LB-ATTIC-TURN) (GLOBAL LB-RELIEF-GRILLE)>
<ROOM LB-ATTIC-TURN (IN ROOMS) (DESC "Attikakurve") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Treppe läuft um einen Schornstein, nicht gerade nach oben. An der Wende hat jemand einen zerrissenen Streifen von Messzeichen auf die Ziegel geklebt. Der Parcel Store liegt im Osten und der Loft Hatch im Süden.")
 (EAST TO LB-PARCEL-STORE) (SOUTH TO LB-LOFT-HATCH)>
<ROOM LB-LOFT-HATCH (IN ROOMS) (DESC "Loft Luke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Bodenluke berührt fast den Schornstein, wenn er offen steht. Ein kurzer Flug führt hinunter zum Schleuderboden. Bewegen Sie sich nach Norden zur Attic Turn.")
 (NORTH TO LB-ATTIC-TURN) (DOWN TO LB-SLING-FLOOR)>
<ROOM LB-WASHER-STEPS (IN ROOMS) (DESC "Waschstufen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Stufen waren für Frauen gemacht, die Eimer trugen, nicht Fässer. Es gibt einen kleinen geriebenen Fleck an einer Wand, wo immer eine Schulter geht. Felt Lane ist Norden; der Boiler Walk ist Westen.")
 (NORTH TO LB-FELT-LANE) (WEST TO LB-BOILER-WALK)>
<ROOM LB-BOILER-WALK (IN ROOMS) (DESC "Boiler Walk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Regen aus einer zerbrochenen Rinne fällt in ein Kupferbecken auf der Schwelle. Seine runde Delle macht jeden fünften Tropfen besonders laut. Die Waschstufen sind östlich; der Schleuderboden ist westlich.")
 (EAST TO LB-WASHER-STEPS) (WEST TO LB-SLING-FLOOR)>
<ROOM LB-SLING-FLOOR (IN ROOMS) (DESC "Schleuderboden") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein breites Stockwerk erlaubt es zwei Trägern, eine Trage zu drehen, ohne sie abzustellen. Die Lofttreppe steigt von hier aus. Der Boiler Walk ist östlich und der Boat Room öffnet sich nach Westen.")
 (EAST TO LB-BOILER-WALK) (UP TO LB-LOFT-HATCH) (WEST TO LB-BOAT-ROOM)>
<ROOM LB-BOAT-ROOM (IN ROOMS) (DESC "Bootszimmer") (FLAGS RLANDBIT ONBIT) (ACTION LB-BOAT-ROOM-LOOK)
 (EAST TO LB-SLING-FLOOR) (GLOBAL LB-RELIEF-TOPIC)>

<OBJECT LB-CASEBOOK (IN ADVENTURER) (DESC "Fallbuch") (SYNONYM CASEBOOK NOTEBOOK CASE BOOK NOTE NOTES COLUMNS FALLBUCH NOTIZBUCH) (ADJECTIVE MY) (FLAGS TAKEBIT) (SIZE 0) (INTERACTIONS "") (ACTION LB-CASEBOOK-F)>
<OBJECT LB-STATION-CLOCK (IN LB-LANDING) (DESC "Stationsuhr") (SYNONYM CLOCK TIME SALT POST) (ADJECTIVE STATION SPRING RUNNING SALT-CRUSTED) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-STATION-CLOCK-F)>

<OBJECT LB-BOARD (IN LB-HALL) (DESC "Sendeplan") (SYNONYM BOARD SCHEDULE ENTRY ORDER SENDEPLAN TAFEL) (ADJECTIVE APPEAL) (FLAGS NDESCBIT READBIT) (INTERACTIONS "") (ACTION LB-BOARD-F)>
<OBJECT LB-OFFICE-CLOCK (IN LB-OFFICE) (DESC "Bürouhr") (SYNONYM CLOCK HANDS UHR BÜROUHR) (ADJECTIVE OFFICE ELECTRIC SYNCHRONOUS STOPPED WINDING) (FLAGS NDESCBIT) (INTERACTIONS "COMPARE:LB-CHART") (ACTION LB-OFFICE-CLOCK-F)>
<OBJECT LB-BODY (IN LB-OFFICE) (DESC "Julian Vanes Leiche") (SYNONYM BODY CORPSE JULIAN WOUND EAR VANE BRUISE CHAIR LEICHE KÖRPER) (ADJECTIVE JULIAN VANE DEAD VANES JULIANS STIFF BLUNT HEAD BRASS) (FLAGS NDESCBIT) (INTERACTIONS "COMPARE:LB-WEIGHT") (ACTION LB-BODY-F)>
<OBJECT LB-PEN (IN LB-OFFICE) (DESC "Füllfederhalter")
	(SYNONYM PEN BARREL) (ADJECTIVE FOUNTAIN BLACK CHAINED)
	(FLAGS NDESCBIT) (ACTION LB-PEN-F)>
<OBJECT LB-RUTH (IN LB-STUDIO) (DESC "Ruth Bell") (SYNONYM BELL RUTH ANNOUNCER WOMAN) (ADJECTIVE RUTH BELL) (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (INTERACTIONS "TELL:LB-MICROPHONE,LB-BROADCAST,LB-VANE,LB-DISC,LB-TEA-TOPIC;SHOW:LB-DISC,LB-BLUE-CUP;GIVE:LB-BLUE-CUP") (ACTION LB-RUTH-F)>
<OBJECT LB-MICROPHONE (IN LB-STUDIO) (DESC "Mikrofon") (SYNONYM MICROPHONE MIKE LAMP MIC HEATER MIKROFON) (ADJECTIVE RED STUDIO HEATER WARM SUPPLY TINY) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-MICROPHONE-F)>
<OBJECT LB-PLAYER (IN LB-CONTROL) (DESC "Grammofon") (SYNONYM GRAMOPHONE PLAYER TURNTABLE PHONOGRAPH PICKUP PLATTER GRAMMOFON GRAMMOPHON) (ADJECTIVE SPRING-DRIVEN BROADCAST) (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (CAPACITY 50) (INTERACTIONS "USE-WITH:LB-STYLUS,LB-SPANNER") (ACTION LB-PLAYER-F)>
<OBJECT LB-SWITCH (IN LB-CONTROL) (DESC "Umschalter") (SYNONYM SWITCH ROUTING LEVER GUARD MARK UMSCHALTER SCHALTER) (ADJECTIVE ROUTING MIC DISC WAX WITNESS) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-SWITCH-F)>
<OBJECT LB-CUTTER (IN LB-CUTTING) (DESC "Lackplattenschneider") (SYNONYM CUTTER MACHINE LACQUER COVER CRADLE ARM TURNTABLE SCHNEIDEMASCHINE SCHNEIDER MASCHINE) (ADJECTIVE DISC LACQUER CUTTING INSPECTION) (FLAGS NDESCBIT CONTBIT SEARCHBIT) (CAPACITY 20) (INTERACTIONS "") (ACTION LB-CUTTER-F)>
<OBJECT LB-REGISTER (IN LB-CUTTING) (DESC "Schneideregister") (SYNONYM REGISTER LOG LOGBOOK ENTRY ENTRIES REGISTER SCHNEIDEREGISTER) (ADJECTIVE CUTTER CUTTING) (FLAGS NDESCBIT READBIT) (INTERACTIONS "COMPARE:LB-DISC") (ACTION LB-REGISTER-F)>
<OBJECT LB-SLEEVE (IN LB-ARCHIVE) (DESC "Plattenhülle") (SYNONYM SLEEVE ENVELOPE CARDBOARD FLAP HÜLLE HUELLE PLATTENHÜLLE) (ADJECTIVE CARDBOARD RECORD STIFF REHEARSAL ARCHIVE) (FLAGS NDESCBIT CONTBIT SEARCHBIT) (CAPACITY 30)  (INTERACTIONS "") (ACTION LB-SLEEVE-F)>
<OBJECT LB-DISC (IN LB-SLEEVE) (DESC "Lackplatte") (SYNONYM DISC RECORD GROOVE EDGE BAND LABEL PLATTE LACKPLATTE) (ADJECTIVE LACQUER RECORDED APPEAL ALUMINIUM-BASED ALUMINIUM CHIPPED SIX-MINUTE ARCHIVE) (FLAGS TAKEBIT READBIT) (SIZE 2) (LDESC "Hier liegt eine Lackscheibe.") (INTERACTIONS "PUT:LB-PLAYER,LB-SLEEVE;COMPARE:LB-REGISTER;SHOW:LB-RUTH,LB-ADA") (ACTION LB-DISC-F)>
<OBJECT LB-LEDGER (IN LB-ARCHIVE) (DESC "Lohnbuch") (SYNONYM LEDGER WAGES WAGE ACCOUNTS BOOK FIGURES LOHNBUCH) (ADJECTIVE WAGE) (FLAGS NDESCBIT TAKEBIT READBIT) (SIZE 1) (LDESC "Ein Lohnbuch liegt hier.") (INTERACTIONS "SHOW:LB-ADA") (ACTION LB-LEDGER-F)>
<OBJECT LB-WORKBENCH (IN LB-WORKSHOP) (DESC "Werkbank")
	(SYNONYM WORKBENCH BENCH) (ADJECTIVE SERVICE SOLDER)
	(FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-WORKBENCH-F)>
<OBJECT LB-STYLUS (IN LB-WORKSHOP) (DESC "Abtastnadel") (SYNONYM STYLUS NEEDLE NADEL ABTASTNADEL) (ADJECTIVE PLAYBACK STEEL SAPPHIRE SMALL WORKSHOP) (FLAGS NDESCBIT TAKEBIT) (SIZE 0) (LDESC "Eine Abtastnadel liegt hier.") (INTERACTIONS "USE-ON:LB-PLAYER,LB-HATCH") (ACTION LB-STYLUS-F)>
<OBJECT LB-SPANNER (IN LB-WORKSHOP) (DESC "Wartungsschlüssel") (SYNONYM SPANNER WRENCH TOOL SOCKET SCHLÜSSEL SCHLUESSEL WARTUNGSSCHLÜSSEL) (ADJECTIVE SERVICE SQUARE SQUARE-SOCKET LARGE WORKSHOP) (FLAGS TAKEBIT TOOLBIT) (SIZE 1) (LDESC "Ein Wartungsschlüssel liegt hier.") (INTERACTIONS "USE-ON:LB-HATCH,LB-PLAYER") (ACTION LB-SPANNER-F)>
<OBJECT LB-GENERATOR-MACHINE (IN LB-GENERATOR) (DESC "Beleuchtungsgenerator") (SYNONYM GENERATOR DIESEL MOTOR ENGINE ACCUMULATORS INSTRUMENT RECORDER DRUM) (ADJECTIVE LIGHTING DIESEL MECHANICAL) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-GENERATOR-F)>
<OBJECT LB-CHART (IN LB-GENERATOR) (DESC "Spannungsdiagramm") (SYNONYM CHART TRACE VOLTAGE DIAGRAMM SPANNUNGSDIAGRAMM) (ADJECTIVE VOLTAGE GENERATOR MECHANICAL) (FLAGS TAKEBIT READBIT) (SIZE 0) (LDESC "Hier liegt ein Spannungsdiagramm.") (INTERACTIONS "COMPARE:LB-OFFICE-CLOCK") (ACTION LB-CHART-F)>
<OBJECT LB-STAIN (IN LB-PASSAGE) (DESC "Blutfleck") (SYNONYM STAIN BLOOD PRINT FOOTPRINT HEEL DIAMOND FLECK BLUTFLECK) (ADJECTIVE PASSAGE HEEL BLOODY BLOOD DILUTED) (FLAGS NDESCBIT) (INTERACTIONS "COMPARE:LB-BOOTS") (ACTION LB-STAIN-F)>
<OBJECT LB-EDITH (IN LB-KITCHEN) (DESC "Dr. Edith Shaw") (SYNONYM SHAW EDITH DOCTOR PHYSICIAN) (ADJECTIVE EDITH DR SHAW DOCTOR) (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (INTERACTIONS "TELL:LB-BAG,LB-DRESSING,LB-BROADCAST,LB-VANE,DETAIL-CUPS;SHOW:LB-DRESSING,LB-BLUE-CUP;GIVE:LB-BLUE-CUP") (ACTION LB-EDITH-F)>
<OBJECT LB-TABLE (IN LB-KITCHEN) (DESC "Küchentisch") (SYNONYM TABLE GLASS TUMBLER) (ADJECTIVE KITCHEN BROKEN COLD) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-TABLE-F)>
<OBJECT LB-BAG (IN LB-KITCHEN) (DESC "Arzttasche") (SYNONYM BAG SATCHEL CLASP TASCHE ARZTTASCHE) (ADJECTIVE MEDICAL LEATHER PRIVATE EDITH) (FLAGS NDESCBIT CONTBIT SEARCHBIT) (CAPACITY 20)  (INTERACTIONS "") (ACTION LB-BAG-F)>
<OBJECT LB-DRESSING (IN LB-BAG) (DESC "blutiger Verband") (SYNONYM DRESSING BANDAGE GAUZE FRAGMENTS INITIALS VERBAND) (ADJECTIVE BLOODIED MEDICAL BLOODY RUTH) (FLAGS TAKEBIT READBIT) (SIZE 0) (LDESC "Ein blutiger Verband liegt hier.") (INTERACTIONS "SHOW:LB-EDITH") (ACTION LB-DRESSING-F)>
<OBJECT LB-TOMAS (IN LB-TELEGRAPH) (DESC "Tomas Vale") (SYNONYM VALE TOMAS OPERATOR MAN) (ADJECTIVE TOMAS VALE TELEGRAPH) (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (INTERACTIONS "TELL:LB-RECEIPT,LB-BROADCAST,LB-VANE;SHOW:LB-RECEIPT") (ACTION LB-TOMAS-F)>
<OBJECT LB-TELEGRAPH-MACHINE (IN LB-TELEGRAPH) (DESC "Telegraphen") (SYNONYM TELEGRAPH KEY SOUNDER TAPE LANDLINE) (ADJECTIVE TWO-WAY) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-TELEGRAPH-F)>
<OBJECT LB-RECEIPT (IN LB-TELEGRAPH) (DESC "Telegrafenbeleg") (SYNONYM RECEIPT TRANSMISSION STRIP STAMPS MESSAGE BELEG TELEGRAMM TELEGRAFENBELEG) (ADJECTIVE TELEGRAPH STAMPED MAINLAND OUTGOING) (FLAGS TAKEBIT READBIT) (SIZE 0) (LDESC "Ein Telegraphenbeleg liegt hier.") (INTERACTIONS "SHOW:LB-TOMAS") (ACTION LB-RECEIPT-F)>
<OBJECT LB-AERIAL (IN LB-PLATFORM) (DESC "Antenne") (SYNONYM AERIAL ANTENNA WIRE RAIN) (ADJECTIVE WET IRON) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-AERIAL-F)>
<OBJECT LB-LAMP (IN LB-PLATFORM) (DESC "Signallampe") (SYNONYM LAMP SIGNAL LIGHT) (ADJECTIVE SIGNAL GREEN TRANSMITTER RED) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION LB-LAMP-F)>
<OBJECT LB-ADA (IN LB-BUNKROOM) (DESC "Ada Mercer") (SYNONYM MERCER ADA ENGINEER WOMAN) (ADJECTIVE ADA MERCER) (FLAGS NDESCBIT ACTORBIT ARTICLEBIT) (INTERACTIONS "TELL:LB-BOOTS,LB-ROSTER,LB-DISC,LB-WEIGHT,LB-BROADCAST,LB-VANE,LB-LEDGER,LB-STAIN;SHOW:LB-LEDGER,LB-DISC,LB-BOOTS,LB-WEIGHT") (ACTION LB-ADA-F)>
<OBJECT LB-BOOTS (IN LB-BUNKROOM) (DESC "Lederstiefel") (SYNONYM BOOTS BOOT SOLES PATCH REPAIR PAIR SOLE HEEL STITCHING STIEFEL) (ADJECTIVE LEATHER ADA WORN REPAIRED LEFT SQUARE HEEL) (FLAGS TAKEBIT) (SIZE 1) (LDESC "Ein Paar Lederstiefel steht hier.") (INTERACTIONS "COMPARE:LB-STAIN;SHOW:LB-ADA") (ACTION LB-BOOTS-F)>
<OBJECT LB-ROSTER (IN LB-BUNKROOM) (DESC "Wartungsplan") (SYNONYM ROSTER MAINTENANCE DUTY SCHEDULE WARTUNGSPLAN DIENSTPLAN) (ADJECTIVE MAINTENANCE SIGNED) (FLAGS NDESCBIT READBIT) (INTERACTIONS "") (ACTION LB-ROSTER-F)>

<OBJECT LB-WEIGHT (IN LB-CUTTER) (DESC "Messinggegengewicht") (SYNONYM COUNTERWEIGHT WEIGHT BRASS RIM DUST NOTCH LUG CRESCENT GEWICHT GEGENGEWICHT) (ADJECTIVE BRASS CUTTER LOOSE HEAVY BROKEN NOTCHED RETAINING) (FLAGS TAKEBIT) (SIZE 1) (LDESC "Hier ruht ein Messinggegengewicht.") (INTERACTIONS "COMPARE:LB-BODY;SHOW:LB-ADA") (ACTION LB-WEIGHT-F)>

<OBJECT LB-HALL-LIGHT (IN LB-LANDING) (DESC "Hallenbeleuchtung")
    (SYNONYM LIGHT LAMP BULB) (ADJECTIVE HALL YELLOW)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Die Glühbirne schwingt an ihrer Halterung und sendet einen langsamen Lichtstreifen über die Landung. Sie bleibt zwischen den Schaukeln beleuchtet.")
    (ACTION LB-HALL-LIGHT-F)>

<OBJECT LB-HALL-STAIRS (IN LB-HALL) (DESC "Station Treppe")
    (SYNONYM STAIRS STEPS STAIRCASE) (ADJECTIVE STATION WOODEN)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Die Mitte jeder Trittfläche ist hohl getragen, die Treppe knarrt am deutlichsten an der Kurve unter der Etagenhalle.")
    (ACTION LB-HALL-STAIRS-F)>

<OBJECT LB-CONTROL-LIGHT (IN LB-CONTROL) (DESC "grünes Licht")
    (SYNONYM LIGHT LAMP BULB) (ADJECTIVE GREEN CONTROL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Die kleine Lampe ist mit dem Sender verdrahtet. Sie leuchtet genauso grün, wenn das Mikrofon leise ist.")
    (ACTION LB-CONTROL-LIGHT-F)>

<OBJECT LB-LACQUER-CURL (IN LB-CUTTING) (DESC "Locke des Lackes")
    (SYNONYM CURL SHAVING THREAD) (ADJECTIVE LACQUER THIN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Es ist eine lange, feine Rasur. Die Schneidnadel hebt einen Faden wie diesen an, während sie eine Nut schnitzt.")
    (ACTION LB-LACQUER-CURL-F)>

<OBJECT LB-ARCHIVE-PAPERS (IN LB-ARCHIVE) (DESC "Archivpapiere")
    (SYNONYM PAPERS PAPER DRAUGHT DRAFT) (ADJECTIVE ARCHIVE COLD LOOSE)
    (FLAGS NDESCBIT READBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Die losen Blätter heben sich an einer Ecke an, wenn Luft unter die Schneideraumtür kommt.")
    (ACTION LB-ARCHIVE-PAPERS-F)>

<OBJECT LB-TELEGRAPH-STAIRS (IN LB-TELEGRAPH) (DESC "Bahnsteige")
    (SYNONYM STAIRS STEPS STAIRCASE TRAPDOOR) (ADJECTIVE PLATFORM IRON)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Saubere Tropfen hängen von der niedrigsten Eisenlauffläche. Jemand, der von der Plattform hereinkommt, bringt das Wetter mit sich.")
    (ACTION LB-TELEGRAPH-STAIRS-F)>

<OBJECT DETAIL-BRASS-DUST (IN LB-OFFICE) (DESC "Messingstaub")
    (SYNONYM GRAINS DUST CRESCENT GAP) (ADJECTIVE BRASS NARROW)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Die Körner liegen dick an beiden Enden des Halbmonds, über die kleine Lücke hinweg ist die Haut völlig sauber.")
    (ACTION DETAIL-BRASS-DUST-F)>

<OBJECT DETAIL-WINDING-KNOB (IN LB-OFFICE) (DESC "Wickelknopf")
    (SYNONYM KNOB SPINDLE) (ADJECTIVE WINDING CLOCK)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Der Macher stempelte SET daneben. Der Knopf bewegt die Hände und hat keine Ratsche zum Winden.")
    (ACTION DETAIL-WINDING-KNOB-F)>

<OBJECT DETAIL-HEATER-PLATE (IN LB-STUDIO) (DESC "Heizplatte")
    (SYNONYM PLATE LETTERING) (ADJECTIVE HEATER TINY)
    (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (TEXT "Die Buchstaben sind direkt in das Metall gestanzt. Neben HEATER bleistiftete jemand einen kleinen Pfeil, der auf die Lampe zeigte.")
    (ACTION DETAIL-HEATER-PLATE-F)>

<OBJECT DETAIL-WAX-DAB (IN LB-CONTROL) (DESC "Wachstupfer")
    (SYNONYM DAB WAX SEAL) (ADJECTIVE WAX SWITCH)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Die Hälfte des Wachses hängt an der Schutzeinrichtung und die Hälfte an der Weiche. Ihre Kanten treffen sich beim DISC wie die Hälften eines zerrissenen Tickets.")
    (ACTION DETAIL-WAX-DAB-F)>

<OBJECT DETAIL-CUTTING-NEEDLE (IN LB-CUTTING) (DESC "Schneidnadel")
    (SYNONYM NEEDLE POINT) (ADJECTIVE CUTTING)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Ein feiner bernsteinfarbener Faden klammert sich noch an der Spitze, er kräuselt sich auf die gleiche Weise wie die Rasur auf der Bank.")
    (ACTION DETAIL-CUTTING-NEEDLE-F)>

<OBJECT DETAIL-SQUARE-REPAIR (IN LB-PASSAGE) (DESC "Quadratreparatur")
    (SYNONYM REPAIR PATCH DIAMOND) (ADJECTIVE SQUARE DIAGONAL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION LB-HEEL-REPAIR-F)>

<OBJECT DETAIL-CUPS (IN LB-KITCHEN) (DESC "Becher")
    (SYNONYM CUPS SAUCER SAUCERS TEA) (ADJECTIVE COLD)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Eine Tasse hat immer noch einen Löffel darin, die andere hat drei nassen Ringe hinterlassen, wo ihr Besitzer sie immer wieder anhebt und absetzt.")
    (ACTION DETAIL-CUPS-F)>

<OBJECT DETAIL-BLACK-FELT (IN LB-WORKSHOP) (DESC "Schwarzfilz")
    (SYNONYM FELT CLOTH) (ADJECTIVE BLACK)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Das Nickerchen wird in einer kurzen Nut dünn getragen, und ein dort liegender empfindlicher Punkt bleibt auch dann stehen, wenn die Bank zittert.")
    (ACTION DETAIL-BLACK-FELT-F)>

<OBJECT LB-SEA (IN LB-LANDING) (DESC "Wellenbrecher")
    (SYNONYM BREAKWATER WAVE WAVES SEA SPRAY PLANKS) (ADJECTIVE GREY STONE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Ein langer Arm aus gestapeltem grauem Stein schützt die Landung. Alle paar Wellen kommt man sauber über die Spitze und läuft über die Planken zurück.")
    (ACTION LB-SEA-F)>

<OBJECT LB-COATS (IN LB-HALL) (DESC "Anstrichfarben")
    (SYNONYM COATS COAT PEGS PEG OILSKINS POOL) (ADJECTIVE WET WOOL)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Eine Reihe von Ölfellen und ein guter Wollmantel hängen von Eisenpflocken und tropfen auf den Boden.")
    (ACTION LB-COATS-F)>

<OBJECT LB-CABINETS (IN LB-OFFICE) (DESC "Aktenschränke")
    (SYNONYM CABINETS CABINET BOXES BOX FILES DRAWERS) (ADJECTIVE FILING DEED GREEN)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Grüne Schränke aus Stahl und schwarze gepannte Aktenkästen, jeder von ihnen verschlossen. Vane behielt seine Papiere dort, wo seine Mitarbeiter sie nicht erreichen konnten.")
    (ACTION LB-CABINETS-F)>

<OBJECT LB-FELT (IN LB-STUDIO) (DESC "Studio gefühlt")
    (SYNONYM FELT WALLS WALL) (ADJECTIVE BROWN STUDIO)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Brauner Filz, über jeden Zentimeter Wand geklebt, um Echos zu schlucken. Es ist grau mit Staub an der Spitze.")
    (ACTION LB-FELT-F)>

<OBJECT LB-VALVES (IN LB-CONTROL) (DESC "Ventile")
    (SYNONYM VALVES VALVE RACKS RACK TRANSMITTER) (ADJECTIVE ORANGE STEEL)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Hohe Stahlgestelle mit Ventilen leuchten orange hinter Drahtgitter. Sie erwärmen den Raum wie ein kleines Feuer.")
    (ACTION LB-VALVES-F)>

<OBJECT LB-SHELVES (IN LB-ARCHIVE) (DESC "Archivregale")
    (SYNONYM SHELVES SHELF DISCS RECORDS) (ADJECTIVE ARCHIVE NUMBERED)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Hunderte von Scheiben in braunen Kartenhülsen, jede auf dem Rücken in der gleichen ordentlichen Hand nummeriert. Staub liegt gleichmäßig auf jedem Regal.")
    (ACTION LB-SHELVES-F)>

<OBJECT LB-READING-TABLE (IN LB-ARCHIVE) (DESC "Lesetisch")
    (SYNONYM TABLE) (ADJECTIVE READING DEAL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Ein einfacher Deal-Tisch, der von jahrelangen Ärmeln vernarbt war, rutschte darüber hinweg.")
    (ACTION LB-READING-TABLE-F)>

<OBJECT LB-WORKSHOP-SHELVES (IN LB-WORKSHOP) (DESC "Werkstattregale")
    (SYNONYM SHELVES SHELF RECEIVERS RECEIVER COILS WIRE) (ADJECTIVE WORKSHOP GUTTED)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Drahtspulen, Kästen mit Ersatzventilen und die entkernten Koffer von alten Empfängern, die für Teile aufbewahrt werden, alles in besserer Ordnung, als es aussieht.")
    (ACTION LB-WORKSHOP-SHELVES-F)>

<OBJECT LB-PIPES (IN LB-PASSAGE) (DESC "Rohre")
    (SYNONYM PIPES PIPE CABLES CABLE WIRING TUNNEL) (ADJECTIVE LEAD COLD BRICK)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Bleirohre und gewebeverpackte Kabel verlaufen in Eisenklammern entlang des Mauerwerks und schwitzen unter Kondensation.")
    (ACTION LB-PIPES-F)>

<OBJECT LB-RANGE (IN LB-KITCHEN) (DESC "Küchenbereich")
    (SYNONYM RANGE STOVE KETTLE OVEN) (ADJECTIVE KITCHEN IRON)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Eine schwarze Eisenkette, die für die Nacht niedrig ist. Der Wasserkocher darauf tickt, während er abkühlt.")
    (ACTION LB-RANGE-F)>

<OBJECT LB-KITCHEN-WINDOW (IN LB-KITCHEN) (DESC "Küchenfenster")
    (SYNONYM WINDOW SINK) (ADJECTIVE KITCHEN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Schwarzes Glas mit Regenblättern, man kann draußen nichts sehen, nur Lampenlicht und sein eigenes müdes Gesicht.")
    (ACTION LB-KITCHEN-WINDOW-F)>

<OBJECT LB-BATTERIES (IN LB-TELEGRAPH) (DESC "Glasbatterien")
    (SYNONYM BATTERIES BATTERY JARS COILS WIRE) (ADJECTIVE GLASS)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Reihen von säureglasgläsern, die jeweils ein plattenpaar halten, die miteinander verdrahtet sind, um das festnetz zu fahren.")
    (ACTION LB-BATTERIES-F)>

<OBJECT LB-BUNKS (IN LB-BUNKROOM) (DESC "Eisenkojen")
    (SYNONYM BUNKS BUNK BEDS BED CHAIR) (ADJECTIVE IRON HARD)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Vier eiserne Kojen, die Decken eckig gefaltet im Marineweg. Ein harter Stuhl steht zwischen zwei von ihnen.")
    (ACTION LB-BUNKS-F)>

<OBJECT LB-STATION (IN LB-LANDING) (DESC "Bahnhofsgebäude")
    (SYNONYM STATION BUILDING) (ADJECTIVE WIRELESS)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Die Station Saint Bride ist ein gedrungenes Steinhaus mit einem Antennenmast auf dem Dach, jedes Fenster beleuchtet. Seine Tür steht nach Norden offen und das Hallenlicht schwingt direkt drinnen.")
    (ACTION LB-STATION-F)>

;"===== Additional authored districts ====="

;"Shore works"

<ROOM LX-EBB (IN ROOMS) (DESC "Ebbetreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Stufen führen hinunter zur flachen schwarzen Fläche des Gezeitenwassers. Direkt am unteren Geländer steht eine Pegelmarke, kaum kniehoch. Im Westen liegt der Anleger von Saint Bride, im Osten die Bootshakenablage. Der östliche Wellenbrecher liegt im Süden.")
 (WEST TO LB-LANDING)
 (EAST TO LX-BOATHOOK)
 (SOUTH TO LX-CREEK)>

<OBJECT LX-EBB-PROP (IN LX-EBB) (DESC "Gezeitenmarkierung")
 (SYNONYM MARKER TIDE STAFF GEZEITENMARKIERUNG PEGELMARKE MARKE) (ADJECTIVE TIDE)
 (FLAGS NDESCBIT READBIT) (ACTION LX-EBB-PROP-F)>

<ROOM LX-BOATHOOK (IN ROOMS) (DESC "Bootshakenablage") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein geteerter Bootshaken hängt über den Wellen an einer Ablage. Im Norden liegt die trockene Helling, im Westen die Ebbetreppe. Im Osten steigen die Ölzeugstufen an; nach Süden führt der Lampendurchlass.")
 (WEST TO LX-EBB)
 (NORTH TO LX-DRYSLIP)
 (SOUTH TO LX-MORTAR)
 (EAST TO LB-OIL-STEPS)>

<OBJECT LX-BOATHOOK-PROP (IN LX-BOATHOOK) (DESC "geteerter Bootshaken")
 (SYNONYM HOOK BOAT BOAT-HOOK GAFF BOOTSHAKEN HAKEN) (ADJECTIVE TARRED BOAT)
 (FLAGS NDESCBIT) (ACTION LX-BOATHOOK-PROP-F)>

<ROOM LX-DRYSLIP (IN ROOMS) (DESC "Trockene Helling") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter der Helling riechst du Wasser, das aus dem Sandstein sickert. Ein Lagerblock hält die leeren Laufbahnen auseinander. Die Bootshakenablage liegt im Süden, der östliche Wellenbrecher im Osten und der Schutzraum Reliance im Westen.")
 (SOUTH TO LX-BOATHOOK)
 (EAST TO LX-CREEK)
 (WEST TO LX-CANVAS)>

<OBJECT LX-DRYSLIP-PROP (IN LX-DRYSLIP) (DESC "Lagerblock")
 (SYNONYM BLOCK CRADLE WEDGE LAGERBLOCK) (ADJECTIVE CRADLE)
 (FLAGS NDESCBIT) (ACTION LX-DRYSLIP-PROP-F)>

<ROOM LX-CREEK (IN ROOMS) (DESC "Östlicher Wellenbrecher") (FLAGS RLANDBIT ONBIT)
 (LDESC "Gischt spritzt an einer Sprechöffnung in der Wand vorbei. Im Westen liegt die trockene Helling, im Süden das Haus des Pegelschreibers. Die Ebbetreppe steigt nach Norden an; der Überspielgang führt nach Osten.")
 (WEST TO LX-DRYSLIP)
 (SOUTH TO LX-TIDEHOUSE)
 (NORTH TO LX-EBB)
 (EAST TO LX-DUBBING)>

<OBJECT LX-CREEK-PROP (IN LX-CREEK) (DESC "beschwerte Klappe")
 (SYNONYM FLAP PORT COVER KLAPPE SPRECHÖFFNUNG SPRECHOEFFNUNG ÖFFNUNG OEFFNUNG) (ADJECTIVE WEIGHTED SPEAKING)
 (DESCFCN LX-CREEK-PROP-F) (ACTION LX-CREEK-PROP-F)>

<ROOM LX-TIDEHOUSE (IN ROOMS) (DESC "Haus des Pegelschreibers") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein gelochter Gezeitenstreifen läuft über eine klickende Rolle. Im Norden liegt der Wellenbrecher, im Süden die Spulentreppe und im Nordosten die Sturmbank.")
 (NORTH TO LX-CREEK)
 (SOUTH TO LX-STEPS)
 (NE TO LB-STORM-BENCH)>

<OBJECT LX-TIDEHOUSE-PROP (IN LX-TIDEHOUSE) (DESC "gelochter Gezeitenstreifen")
 (SYNONYM CHART ROLL PRINT GEZEITENSTREIFEN STREIFEN) (ADJECTIVE PUNCHED)
 (FLAGS NDESCBIT READBIT) (ACTION LX-TIDEHOUSE-PROP-F)>

<ROOM LX-STEPS (IN ROOMS) (DESC "Spulentreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Von dieser Treppe aus scheint der Regen fast waagerecht zu fallen. Eine Drahttrommel ist außen am Geländer befestigt, damit das Wasser ablaufen kann. Nach Norden geht es zum Haus des Pegelschreibers, nach Westen zum Lampendurchlass und nach Osten zur Sortierbucht.")
 (NORTH TO LX-TIDEHOUSE)
 (WEST TO LX-MORTAR)
 (EAST TO LB-SORTING-BAY)>

<OBJECT LX-STEPS-PROP (IN LX-STEPS) (DESC "Drahttrommel")
 (SYNONYM DRUM REEL SPINDLE DRAHTTROMMEL TROMMEL) (ADJECTIVE WIRE)
 (FLAGS NDESCBIT) (ACTION LX-STEPS-PROP-F)>

<ROOM LX-MORTAR (IN ROOMS) (DESC "Lampendurchlass") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kalte Luft zieht seitlich durch einen Spalt, der wie ein Gewehrvisier geformt ist. Über der Öffnung einer Lampennische auf halber Höhe ist der Stein dunkel verfärbt. Im Osten liegt die Spulentreppe, im Westen die Fischerkehre und im Norden die Bootshakenablage.")
 (EAST TO LX-STEPS)
 (WEST TO LX-DRYSTEP)
 (NORTH TO LX-BOATHOOK)>

<OBJECT LX-MORTAR-PROP (IN LX-MORTAR) (DESC "Lampennische")
 (SYNONYM NICHE SHELF LAMP LAMPENNISCHE NISCHE) (ADJECTIVE LAMP)
 (FLAGS NDESCBIT) (ACTION LX-MORTAR-PROP-F)>

<ROOM LX-DRYSTEP (IN ROOMS) (DESC "Fischerkehre") (FLAGS RLANDBIT ONBIT)
 (LDESC "Seile haben tiefe graue Schleifen in den Stein geschliffen, wo die Fischer sich über den Rand lehnten. Eine Festmacheröse aus Messing trägt noch einen Fleck grüner Farbe. Im Osten liegt der Lampendurchlass, im Westen der Putzgang und im Süden der Weg unter dem Netzbogen.")
 (EAST TO LX-MORTAR)
 (WEST TO LX-PLASTER)
 (SOUTH TO LB-NET-ARCH)>

<OBJECT LX-DRYSTEP-PROP (IN LX-DRYSTEP) (DESC "Festmacheröse")
 (SYNONYM EYE RING MOORING FESTMACHERÖSE FESTMACHEROESE ÖSE OESE) (ADJECTIVE MOORING)
 (FLAGS NDESCBIT) (ACTION LX-DRYSTEP-PROP-F)>

;"Parts of a borrowed voice"

<ROOM LX-DUBBING (IN ROOMS) (DESC "Überspielgang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter dem Steinboden klopft der Motor. In einer Aussparung sitzt eine Ebonitbuchse. Im Süden liegt das Studio, im Norden der Binsenkorbraum, im Westen der Wellenbrecher und im Osten der Leitungswähler.")
 (SOUTH TO LB-STUDIO)
 (NORTH TO LX-RUSH)
 (WEST TO LX-CREEK)
 (EAST TO LX-SELECTOR)>

<OBJECT LX-DUBBING-PROP (IN LX-DUBBING) (DESC "Ebonitbuchse")
 (SYNONYM JACK SOCKET CONTACT EBONITBUCHSE BUCHSE) (ADJECTIVE EBONITE)
 (FLAGS NDESCBIT) (ACTION LX-DUBBING-PROP-F)>

<ROOM LX-RUSH (IN ROOMS) (DESC "Binsenkorbraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Lampe wirft von einem Dutzend flacher Binsenstücke aufrecht stehende Schatten. Ein geflochtener Schalldämpfer hat an einer Kante seine ganze Füllung verloren. Im Süden liegt der Überspielgang, im Osten die Rillenbank.")
 (SOUTH TO LX-DUBBING)
 (EAST TO LX-SILENCE)>

<OBJECT LX-RUSH-PROP (IN LX-RUSH) (DESC "Weidenschalldämpfer")
 (SYNONYM MUFFLER BASKET MAT SCHALLDÄMPFER SCHALLDAEMPFER DÄMPFER DAEMPFER) (ADJECTIVE WICKER)
 (FLAGS NDESCBIT) (ACTION LX-RUSH-PROP-F)>

<ROOM LX-SILENCE (IN ROOMS) (DESC "Rillenbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Du hörst, wie die Bank beim Abkühlen leise knackt. Unter einem kleinen gefederten Finger liegt ein einfacher Lackrohling fest. Im Westen liegt der Binsenkorbraum, im Süden der Raum mit dem Leitungswähler.")
 (WEST TO LX-RUSH)
 (SOUTH TO LX-SELECTOR)>

<OBJECT LX-SILENCE-PROP (IN LX-SILENCE) (DESC "Lackrohling")
 (SYNONYM COUPON SAMPLE LACQUER LACKROHLING ROHLING) (ADJECTIVE LACQUER)
 (FLAGS NDESCBIT) (ACTION LX-SILENCE-PROP-F)>

<ROOM LX-SELECTOR (IN ROOMS) (DESC "Leitungswählerraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hoch an der feuchten Wand hängt ein blecherner Abhörwähler. Im Westen führt der Überspielgang entlang, zwischen der Rillenbank im Norden und der stillen Mikrofonkammer im Süden.")
 (NORTH TO LX-SILENCE)
 (SOUTH TO LX-ECHO)
 (WEST TO LX-DUBBING)>

<OBJECT LX-SELECTOR-PROP (IN LX-SELECTOR) (DESC "Abhörwähler")
 (SYNONYM SELECTOR DIAL MONITOR ABHÖRWÄHLER ABHOERWAEHLER WÄHLER WAEHLER) (ADJECTIVE MONITOR)
 (FLAGS NDESCBIT) (ACTION LX-SELECTOR-PROP-F)>

<ROOM LX-ECHO (IN ROOMS) (DESC "Stille Mikrofonkammer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier kannst du stehen, ohne deine eigenen Schritte zu hören. Eine Filzhaube sitzt locker um eine Aufnahmesteuerung. Im Norden liegt der Leitungswählerraum, im Osten der Raum mit der Testpfeife und im Süden der Ansaugsumpf.")
 (NORTH TO LX-SELECTOR)
 (EAST TO LX-REED)
 (SOUTH TO LX-SUMP)>

<OBJECT LX-ECHO-PROP (IN LX-ECHO) (DESC "Filzhaube")
 (SYNONYM HOOD FELT COVER FILZHAUBE HAUBE) (ADJECTIVE FELT)
 (FLAGS NDESCBIT) (ACTION LX-ECHO-PROP-F)>

<ROOM LX-REED (IN ROOMS) (DESC "Testpfeifenraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Dort, wo der Boden einen Knick macht, hängt eine Pfeife genau über der Wandhalterung. Ihr Schieber aus Elfenbein ist gelb geworden. Im Westen liegt die stille Mikrofonkammer, im Norden der Verbindungstisch.")
 (WEST TO LX-ECHO)
 (NORTH TO LX-JOIN)>

<OBJECT LX-REED-PROP (IN LX-REED) (DESC "Testpfeife")
 (SYNONYM WHISTLE SLIDE PITCH TESTPFEIFE PFEIFE) (ADJECTIVE TEST)
 (FLAGS NDESCBIT) (ACTION LX-REED-PROP-F)>

<ROOM LX-JOIN (IN ROOMS) (DESC "Verbindungstisch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Lotrest glänzt neben einem Streifen Fettpapier. Im Süden liegt der Testpfeifenraum, im Norden die Zeugenwiedergabe und im Osten die Beweisnische.")
 (SOUTH TO LX-REED)
 (NORTH TO LX-ECHOPORT)
 (EAST TO LX-SPINE)>

<OBJECT LX-JOIN-PROP (IN LX-JOIN) (DESC "Lotrest")
 (SYNONYM STUMP SOLDER BLOB LOTREST LOT) (ADJECTIVE SOLDER)
 (FLAGS NDESCBIT) (ACTION LX-JOIN-PROP-F)>

<ROOM LX-ECHOPORT (IN ROOMS) (DESC "Zeugenwiedergabe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei Hörmuscheln schwingen frei an Haken neben einem weggeschobenen Schnittstuhl. Die linke Hörmuschel zeigt nach außen. Im Süden liegt der Verbindungstisch, im Osten der überdachte Dachvorsprung.")
 (SOUTH TO LX-JOIN)
 (EAST TO LX-WALKFAST)>

<OBJECT LX-ECHOPORT-PROP (IN LX-ECHOPORT) (DESC "Hörmuschel")
 (SYNONYM CUP EARPIECE HEADPHONE HÖRMUSCHEL HOERMUSCHEL MUSCHEL) (ADJECTIVE WITNESS)
 (FLAGS NDESCBIT) (ACTION LX-ECHOPORT-PROP-F)>

;"Cable works"

<ROOM LX-SUMP (IN ROOMS) (DESC "Ansaugsumpf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Generatorraum liegt im Westen, der Gipslauf im Osten, der Mikrofonwinkel im Norden und der Splice Well im Nordosten.")
 (WEST TO LB-GENERATOR)
 (EAST TO LX-PLASTER)
 (NORTH TO LX-ECHO)
 (NE TO LX-SPLICE)>

<OBJECT LX-SUMP-PROP (IN LX-SUMP) (DESC "Scherstift")
 (SYNONYM PIN SHEAR BOLT) (ADJECTIVE SHEAR)
 (FLAGS NDESCBIT READBIT) (ACTION LX-SUMP-PROP-F)>

<ROOM LX-PLASTER (IN ROOMS) (DESC "Gipslauf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Kalkplättchen fängt sich in einer langen Rinne in der Wand ein. Der Sumpf liegt im Westen, Cable Bend im Norden und Fisherman's Turn im Osten.")
 (WEST TO LX-SUMP)
 (NORTH TO LX-LOOP)
 (EAST TO LX-DRYSTEP)>

<OBJECT LX-PLASTER-PROP (IN LX-PLASTER) (DESC "Kalkflocken")
 (SYNONYM FLAKE PLASTER LIME) (ADJECTIVE LIME)
 (FLAGS NDESCBIT) (ACTION LX-PLASTER-PROP-F)>

<ROOM LX-LOOP (IN ROOMS) (DESC "Kabelbeugung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Schwitzmäntel drehen sich über Kopf unter einem mechanischen Gelenk. Ein Kabelschuh hat zwei hellpolierte Ränder und einen einzigen rostigen. Der Gipslauf ist im Süden, mit dem Splice Well im Westen.")
 (SOUTH TO LX-PLASTER)
 (WEST TO LX-SPLICE)>

<OBJECT LX-LOOP-PROP (IN LX-LOOP) (DESC "Kabelschuh")
 (SYNONYM SHOE CABLE JOIN) (ADJECTIVE CABLE)
 (FLAGS NDESCBIT) (ACTION LX-LOOP-PROP-F)>

<ROOM LX-SPLICE (IN ROOMS) (DESC "Splice Well") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Luft riecht bitter um eine alte Servicetür und ihre Feuerzunge. Cable Bend liegt östlich, Dry Relay Cut nördlich und der Einlasssumpf südwestlich.")
 (EAST TO LX-LOOP)
 (NORTH TO LX-RACK)
 (SW TO LX-SUMP)>

<OBJECT LX-SPLICE-PROP (IN LX-SPLICE) (DESC "Feuerzunge")
 (SYNONYM TONGUE LEVER TAB) (ADJECTIVE FIRE)
 (FLAGS NDESCBIT) (ACTION LX-SPLICE-PROP-F)>

<ROOM LX-RACK (IN ROOMS) (DESC "Dry Relay Cut") (FLAGS RLANDBIT ONBIT)
 (LDESC "Sie können eine Diele zweimal durch das trockene Mauerwerk knarren hören. Ein Kabelanhänger auf Augenhöhe ist an den Ecken gekräuselt. Der Splice Well ist im Süden, mit der Cavity Stair im Osten.")
 (SOUTH TO LX-SPLICE)
 (EAST TO LX-WALLCODE)>

<OBJECT LX-RACK-PROP (IN LX-RACK) (DESC "Kabel-Tag")
 (SYNONYM TAG CABLE LABEL) (ADJECTIVE CABLE)
 (FLAGS NDESCBIT READBIT) (ACTION LX-RACK-PROP-F)>

<ROOM LX-WALLCODE (IN ROOMS) (DESC "Höhlentreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Flug krümmt sich außer Sichtweite unter einem Nagel, der in den Handlauf getrieben wird. Dry Relay Cut läuft nach Westen, Tool Return Bay ist nördlich und Pay Desk nordöstlich.")
 (WEST TO LX-RACK)
 (NORTH TO LX-ROLLUP)
 (NE TO LX-CHARTROOM)>

<OBJECT LX-WALLCODE-PROP (IN LX-WALLCODE) (DESC "Nagelzeugnis")
 (SYNONYM NAIL PIN WITNESS) (ADJECTIVE NAIL)
 (FLAGS NDESCBIT) (ACTION LX-WALLCODE-PROP-F)>

<ROOM LX-ROLLUP (IN ROOMS) (DESC "Tool Return Bay") (FLAGS RLANDBIT ONBIT)
 (LDESC "Trockenpapier stapelt sich gegen das ehemalige Rack. Unter der Reihe ist neben einer leeren rechteckigen Steckdose ein Pflockenrutscher versteckt. Die Cavity Stair steht südlich, mit dem Test Rack im Westen. Die Evidence Recess liegt nordöstlich.")
 (SOUTH TO LX-WALLCODE)
 (WEST TO LX-RETURNKEY)
 (NE TO LX-SPINE)>

<OBJECT LX-ROLLUP-PROP (IN LX-ROLLUP) (DESC "Pflocken")
 (SYNONYM SLIP NOTE PEG) (ADJECTIVE PEG)
 (FLAGS NDESCBIT) (ACTION LX-ROLLUP-PROP-F)>

<ROOM LX-RETURNKEY (IN ROOMS) (DESC "Prüfständer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine braune Lasche sitzt lose in einem Gestell für verlorene Ventile. Das Gestell hat einen separaten Zeugenausschnitt, der den Druck von der Büroluke nimmt. Die Tool Return Bay ist im Osten, mit der Transfer Recess im Westen.")
 (EAST TO LX-ROLLUP)
 (WEST TO LX-ROPECROSS IF LX-SERVICE-CUT ELSE "Der Zeugenausschnitt im Test-Rack hält die Trockenpause geschlossen.")>

<OBJECT LX-RETURNKEY-PROP (IN LX-RETURNKEY) (DESC "Zeugenausschnitt")
 (SYNONYM CUTOUT KNIFE SWITCH) (ADJECTIVE WITNESS)
 (FLAGS NDESCBIT) (ACTION LX-RETURNKEY-PROP-F)>

;"The workers' second set of books"

<ROOM LX-CHARTROOM (IN ROOMS) (DESC "Pay Desk") (FLAGS RLANDBIT ONBIT)
 (LDESC "Neben dem Ledger-Slot steht ein Lohnindex. Die Werkstatt liegt westlich und die nummerierten Schubladen nördlich. Die Höhlentreppe steigt südwestlich in der Nähe des Vervielfältigungsraums südlich ab.")
 (WEST TO LB-WORKSHOP)
 (NORTH TO LX-FLAPDOOR)
 (SW TO LX-WALLCODE)
 (SOUTH TO LX-PLAIN)>

<OBJECT LX-CHARTROOM-PROP (IN LX-CHARTROOM) (DESC "Lohnindex")
 (SYNONYM INDEX WAGES LIST) (ADJECTIVE WAGES)
 (FLAGS NDESCBIT READBIT) (ACTION LX-CHARTROOM-PROP-F)>

<ROOM LX-FLAPDOOR (IN ROOMS) (DESC "Nummerierte Schubladen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Schubladengesichter sind so oft gemalt worden, dass nur ihre unteren Ränder rutschen. Eine falsche Schubladenlippe bewegt sich, wenn der Schrank zittert. Der Pay Desk ist im Süden, mit der Docket Alcove im Osten.")
 (SOUTH TO LX-CHARTROOM)
 (EAST TO LX-DESKAPRON)>

<OBJECT LX-FLAPDOOR-PROP (IN LX-FLAPDOOR) (DESC "Schubladenlippe")
 (SYNONYM LIP DRAWER EDGE) (ADJECTIVE DRAWER)
 (FLAGS NDESCBIT) (ACTION LX-FLAPDOOR-PROP-F)>

<ROOM LX-DESKAPRON (IN ROOMS) (DESC "Docket Alcove") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Tuchschürze hängt unter einer abgenutzten Docketpresse. Die nummerierten Schubladen sind nach Westen, die Geschäfte nach Süden und die Besorgungstreppe nach Nordosten.")
 (WEST TO LX-FLAPDOOR)
 (SOUTH TO LX-SACK)
 (NE TO LX-WICKETS)>

<OBJECT LX-DESKAPRON-PROP (IN LX-DESKAPRON) (DESC "Docketpresse")
 (SYNONYM PRESS VICE DOCKET) (ADJECTIVE DOCKET)
 (FLAGS NDESCBIT) (ACTION LX-DESKAPRON-PROP-F)>

<ROOM LX-SACK (IN ROOMS) (DESC "Büro für Lagerhäuser") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Leinwand-Trennwand hält das Wetter nicht ganz fern. Das Konto eines Küfers sitzt unter seiner unteren Rolle, um es still zu halten. Die Docket Alcove liegt im Norden, mit dem Paketraum im Osten.")
 (NORTH TO LX-DESKAPRON)
 (EAST TO LX-UNIONSEAL)>

<OBJECT LX-SACK-PROP (IN LX-SACK) (DESC "Reparaturkonto")
 (SYNONYM ACCOUNT INVOICE SHEET) (ADJECTIVE REPAIR)
 (FLAGS NDESCBIT READBIT) (ACTION LX-SACK-PROP-F)>

;"Keep REPAIR here after the earlier repair-account adjective, but below the room GLOBAL byte limit."
<OBJECT LB-COAT-TOPIC (IN LOCAL-GLOBALS) (DESC "Landegeräte")
 (SYNONYM GEAR MENDING REPAIR) (ADJECTIVE SHORE SPARE)
 (FLAGS NDESCBIT)>

<ROOM LX-UNIONSEAL (IN ROOMS) (DESC "Paketzimmer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wachsgranulat ist gegen die Wand gerollt und entlang einer dünnen Naht geklebt. Ein alter Paketstempel lehnt sich über die Theke. Das Stores Office ist im Westen, mit dem Sale Forms Office im Süden. Der Storm Statement Room ist im Norden.")
 (WEST TO LX-SACK)
 (SOUTH TO LX-FORM)
 (NORTH TO LX-SLAT)>

<OBJECT LX-UNIONSEAL-PROP (IN LX-UNIONSEAL) (DESC "Paketstempel")
 (SYNONYM STAMP SEAL STEMPEL SIEGEL) (ADJECTIVE PARCEL)
 (FLAGS NDESCBIT) (ACTION LX-UNIONSEAL-PROP-F)>

<ROOM LX-FORM (IN ROOMS) (DESC "Sale Forms Office") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein feiner Zug öffnet und schließt einen Tintenschachtdeckel. Eine unsignierte Tat wird von der Flasche flach gehalten. Der Paketsaal ist im Norden, mit der Grafenhausveranda im Westen. Das Ermittlerregal ist im Osten.")
 (NORTH TO LX-UNIONSEAL)
 (WEST TO LX-ENAMEL)
 (EAST TO LX-BOXSLOT)>

<OBJECT LX-FORM-PROP (IN LX-FORM) (DESC "Nicht unterzeichnete Urkunde")
 (SYNONYM DEED FORM SALE) (ADJECTIVE UNSIGNED)
 (FLAGS NDESCBIT READBIT) (ACTION LX-FORM-PROP-F)>

<ROOM LX-ENAMEL (IN ROOMS) (DESC "Counting House Porch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Blende hält Regen von den Nagelhaken ab. Ein weißer Emaill-Pay-Tablett ist auf der Außenbank aufgestellt. Der Weg gabelt sich nach Osten zum Sale Forms Office und nach Westen zum Duplicating Room.")
 (EAST TO LX-FORM)
 (WEST TO LX-PLAIN)>

<OBJECT LX-ENAMEL-PROP (IN LX-ENAMEL) (DESC "Bezahlschale")
 (SYNONYM TRAY ENAMEL WHITE) (ADJECTIVE PAY)
 (FLAGS NDESCBIT) (ACTION LX-ENAMEL-PROP-F)>

<ROOM LX-PLAIN (IN ROOMS) (DESC "Doppelzimmer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kohlepapier riecht nach Metall und altem Rauch. Eine Messingklemme hält das Duplikat flach an der nächsten Wand. Das Counting House Porch ist im Osten, mit dem Pay Desk im Norden. Das Reliance Shelter ist im Nordosten.")
 (EAST TO LX-ENAMEL)
 (NORTH TO LX-CHARTROOM)
 (NE TO LX-CANVAS)>

<OBJECT LX-PLAIN-PROP (IN LX-PLAIN) (DESC "Kohleklemme")
 (SYNONYM CLAMP CARBON CLIP) (ADJECTIVE CARBON)
 (FLAGS NDESCBIT) (ACTION LX-PLAIN-PROP-F)>

;"Island voices"

<ROOM LX-CANVAS (IN ROOMS) (DESC "Reliance Shelter") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Sturmverschluss ist halb offen unter der schlaffernden Leinwand eingeklemmt. Der Telegrafenraum liegt südlich, der Anruferstand nördlich, der Trockenrutscher östlich und der Duplizierraum südwestlich. Gefilzte Fußspuren führen nach Westen.")
 (SOUTH TO LB-TELEGRAPH)
 (NORTH TO LX-QUERY) (WEST TO LB-FELT-LANE)
 (EAST TO LX-DRYSLIP)
 (SW TO LX-PLAIN)>

<OBJECT LX-CANVAS-PROP (IN LX-CANVAS) (DESC "Sturmsperre")
 (SYNONYM SHUTTER CANVAS WINDOW) (ADJECTIVE STORM)
 (FLAGS NDESCBIT) (ACTION LX-CANVAS-PROP-F)>

<ROOM LX-QUERY (IN ROOMS) (DESC "Callers' Booth") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein gewöhnliches schwarzes Telefon hängt unter einem übergroßen Brett. Ein Creme-Anfrageticket sitzt mit einem Zopf an das Brett gebunden. Das Reliance Shelter ist im Süden, mit dem Second Kettle Room im Osten. Das Covered Eave ist im Nordosten.")
 (SOUTH TO LX-CANVAS)
 (EAST TO LX-KETTLE)
 (NE TO LX-WALKFAST)>

<OBJECT LX-QUERY-PROP (IN LX-QUERY) (DESC "Anfrageticket")
 (SYNONYM TICKET INQUIRY CALLER) (ADJECTIVE INQUIRY)
 (FLAGS NDESCBIT READBIT) (ACTION LX-QUERY-PROP-F)>

<ROOM LX-KETTLE (IN ROOMS) (DESC "Zweiter Kesselsaal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier klingt das Dach wie loses Papier. Eine Zinnteetheke hat sieben Dellen und keine Kassenschublade. Der Weg gabelt sich nach Westen zur Callers' Booth und nach Norden zur Seating Gallery.")
 (WEST TO LX-QUERY)
 (NORTH TO LX-PAD)>

<OBJECT LX-KETTLE-PROP (IN LX-KETTLE) (DESC "Teezähler")
 (SYNONYM COUNTER TIN TEA) (ADJECTIVE TEA)
 (FLAGS NDESCBIT) (ACTION LX-KETTLE-PROP-F)>

<ROOM LX-PAD (IN ROOMS) (DESC "Sitzgalerie") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Farbe hat sich von jedem der tiefsitzenden Schraubenköpfe weggezogen, eine befleckte Sitzpolsterung ist in den breitesten Stuhl genäht, der Zweite Kesselraum ist im Süden, die Errandtreppe im Osten.")
 (SOUTH TO LX-KETTLE)
 (EAST TO LX-WICKETS)>

<OBJECT LX-PAD-PROP (IN LX-PAD) (DESC "Sitzpolster")
 (SYNONYM PAD SEAT CUSHION) (ADJECTIVE SEAT)
 (FLAGS NDESCBIT) (ACTION LX-PAD-PROP-F)>

<ROOM LX-WICKETS (IN ROOMS) (DESC "Errand Stair") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine lange Treppe kommt hinunter zu einer Ein-Personen-Landung. Ein Besorgungshaken ragt an der Seite heraus, die eine Person erreichen kann. Die Seating Gallery ist im Westen, mit dem Clean Rag Room im Süden. Die Docket Alcove ist im Südwesten.")
 (WEST TO LX-PAD)
 (SOUTH TO LX-WASH)
 (SW TO LX-DESKAPRON)>

<OBJECT LX-WICKETS-PROP (IN LX-WICKETS) (DESC "Besorgungshaken")
 (SYNONYM HOOK PEG ERRAND) (ADJECTIVE ERRAND)
 (FLAGS NDESCBIT) (ACTION LX-WICKETS-PROP-F)>

<ROOM LX-WASH (IN ROOMS) (DESC "Sauberer Rag Room") (FLAGS RLANDBIT ONBIT)
 (LDESC "Nasses Tuch liegt flach über einer schmalen Heizung. Ein sauberes Lappengestell hat die Form einer Krankenhaustuchschiene. Der Weg gabelt sich nach Norden zur Errandtreppe und nach Osten zum Ungebrauchten Umschlagregal. Die Oberseite des Regals ist nach Süden.")
 (NORTH TO LX-WICKETS)
 (EAST TO LX-ENVELOPE)
 (SOUTH TO LX-SOAK)>

<OBJECT LX-WASH-PROP (IN LX-WASH) (DESC "Lappengestell")
 (SYNONYM RACK RAG TOWEL) (ADJECTIVE RAG)
 (FLAGS NDESCBIT) (ACTION LX-WASH-PROP-F)>

<ROOM LX-ENVELOPE (IN ROOMS) (DESC "Ungenutztes Umschlagregal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Regal hat Nagelköpfe, auf die Ordner fielen. Ein versiegelter Umschlag wurde am letzten Nagel vorbeigeschoben. Der Clean Rag Room ist im Westen, mit dem Public Listener's Log im Süden.")
 (WEST TO LX-WASH)
 (SOUTH TO LX-WITNESSLIST)>

<OBJECT LX-ENVELOPE-PROP (IN LX-ENVELOPE) (DESC "versiegelte Hülle")
 (SYNONYM ENVELOPE LETTER SEAL) (ADJECTIVE SEALED)
 (FLAGS NDESCBIT) (ACTION LX-ENVELOPE-PROP-F)>

<ROOM LX-WITNESSLIST (IN ROOMS) (DESC "Public Listener's Log") (FLAGS RLANDBIT ONBIT)
 (LDESC "Es gibt einen Hocker anstelle eines Stuhls. Ein Papier-Hörerprotokoll liegt offen an einem Datum, an dem die Leute oft genug Fingerabdrücke trugen. Das Ungenutzte Umschlagsregal ist im Norden, mit dem Dach-Service Riser im Westen.")
 (NORTH TO LX-ENVELOPE)
 (WEST TO LX-RISER IF LX-RISER-OPEN ELSE "Der Dachservice Fang hält noch diese schmale Treppe.")>

<OBJECT LX-WITNESSLIST-PROP (IN LX-WITNESSLIST) (DESC "Listener Log")
 (SYNONYM LOG PUBLIC LIST) (ADJECTIVE LISTENER)
 (FLAGS NDESCBIT READBIT) (ACTION LX-WITNESSLIST-PROP-F)>

;"Weather and service ledges"

<ROOM LX-WALKFAST (IN ROOMS) (DESC "Gedeckte Traufe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Regenstreifen ist mit Blei unter dem zitternden Traufen gewickelt. Die Luftplattform ist südlich und Spill Roof östlich. Witness Playback ist Westen, die Anruferkabine südwestlich und die Tropftreppe nördlich.")
 (SOUTH TO LB-PLATFORM)
 (EAST TO LX-ICECHUTE)
 (WEST TO LX-ECHOPORT)
 (SW TO LX-QUERY)
 (NORTH TO LB-DRIP-STAIR)>

<OBJECT LX-WALKFAST-PROP (IN LX-WALKFAST) (DESC "Regenstollen")
 (SYNONYM CLEAT LEAD HOOK) (ADJECTIVE RAIN)
 (FLAGS NDESCBIT) (ACTION LX-WALKFAST-PROP-F)>

<ROOM LX-ICECHUTE (IN ROOMS) (DESC "Spilldach") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wind treibt das Regenwasser über die Rinne und nicht hinein. Ein Regenbecher wurde unter dem Endrohr gebunden. Der Covered Eave ist im Westen, mit dem Windschirm im Norden. Das Hilfslampenkabinett ist im Nordosten.")
 (WEST TO LX-WALKFAST)
 (NORTH TO LX-LATTICE)
 (NE TO LX-LEVER)>

<OBJECT LX-ICECHUTE-PROP (IN LX-ICECHUTE) (DESC "Regentasse")
 (SYNONYM CUP WATER GAUGE) (ADJECTIVE RAIN)
 (FLAGS NDESCBIT READBIT) (ACTION LX-ICECHUTE-PROP-F)>

<ROOM LX-LATTICE (IN ROOMS) (DESC "Windschutzscheibe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Bildschirm bewegt sich in einer starren Ebene unter Böen. Sie können den alten Baumwollwindstreifen innen berühren, ohne nass zu werden. Das Spill-Dach ist im Süden, mit dem Aerial-Anker im Osten. Der Low Sight ist im Norden.")
 (SOUTH TO LX-ICECHUTE)
 (EAST TO LX-CONDOR)
 (NORTH TO LB-LOW-SIGHT)>

<OBJECT LX-LATTICE-PROP (IN LX-LATTICE) (DESC "Windband")
 (SYNONYM STRIP COTTON RIBBON) (ADJECTIVE WIND)
 (FLAGS NDESCBIT) (ACTION LX-LATTICE-PROP-F)>

<ROOM LX-CONDOR (IN ROOMS) (DESC "Antennenanker") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Himmel ist ein Bruchteil heller jenseits des oberen Kabels. Eine geteilte Ankerhülse vibriert am Ende der Leitung. Der Windschirm ist im Westen, mit dem Hilfslampenkabinett im Süden. Der Beam Gauge Walk verläuft nordöstlich.")
 (WEST TO LX-LATTICE)
 (SOUTH TO LX-LEVER)
 (NE TO LB-GAUGE-WALK)>

<OBJECT LX-CONDOR-PROP (IN LX-CONDOR) (DESC "Ankerhülse")
 (SYNONYM SLEEVE ANCHOR FERRULE) (ADJECTIVE ANCHOR)
 (FLAGS NDESCBIT) (ACTION LX-CONDOR-PROP-F)>

<ROOM LX-LEVER (IN ROOMS) (DESC "Hilfslampenschrank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein gelber Schrank hält Glasreflektoren und ein Flash-Gate. Der Luftanker ist Norden, Slate Walk Osten, die Post Capstan Westen und Spill Roof Südwesten.")
 (NORTH TO LX-CONDOR)
 (EAST TO LX-RAINRAIL)
 (WEST TO LX-RAINCHECK)
 (SW TO LX-ICECHUTE)>

<OBJECT LX-LEVER-PROP (IN LX-LEVER) (DESC "Flash-Gate")
 (SYNONYM GATE SIGNAL ARM) (ADJECTIVE FLASH)
 (FLAGS NDESCBIT) (ACTION LX-LEVER-PROP-F)>

<ROOM LX-RAINRAIL (IN ROOMS) (DESC "Schieferlauf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wasser läuft zur Lippe. Ein Schieferband über dem Handlauf trägt einen alten Bruch, der mit Kupferdraht vernäht wurde. Das Hilfslampenkabinett ist im Westen, mit dem Dach Service Riser im Süden.")
 (WEST TO LX-LEVER)
 (SOUTH TO LX-RISER)>

<OBJECT LX-RAINRAIL-PROP (IN LX-RAINRAIL) (DESC "Schieferbinde")
 (SYNONYM TIE SLATE WIRE) (ADJECTIVE SLATE)
 (FLAGS NDESCBIT) (ACTION LX-RAINRAIL-PROP-F)>

<ROOM LX-RISER (IN ROOMS) (DESC "Dachservice Riser") (FLAGS RLANDBIT ONBIT)
 (LDESC "Abgeplatzte Farbe riecht scharf um einen Service-Fang herum. Slate Walk geht weiter nördlich am Rack vorbei im Westen. Das Protokoll des Zuhörers ist östlich.")
 (NORTH TO LX-RAINRAIL)
 (WEST TO LX-SOAK)
 (EAST TO LX-WITNESSLIST IF LX-RISER-OPEN ELSE "Der Dachservice Fang hält noch diese schmale Treppe.")>

<OBJECT LX-RISER-PROP (IN LX-RISER) (DESC "Service-Fang")
 (SYNONYM CATCH SERVICE LATCH) (ADJECTIVE SERVICE)
 (FLAGS NDESCBIT) (ACTION LX-RISER-PROP-F)>

<ROOM LX-SOAK (IN ROOMS) (DESC "Die Spitze des Racks") (FLAGS RLANDBIT ONBIT)
 (LDESC "Nassbretter zwischen Teerabschnitten sind an den Enden unscharf geworden. Ein Isolationsblock hängt an einem Hakenpaar. Der Roof Service Riser ist im Osten, mit dem Clean Rag Room im Norden. Der Witness Chair ist im Süden.")
 (EAST TO LX-RISER)
 (NORTH TO LX-WASH)
 (SOUTH TO LX-LIFTBENCH)>

<OBJECT LX-SOAK-PROP (IN LX-SOAK) (DESC "Isolationsblock")
 (SYNONYM BLOCK INSULATOR WOOD) (ADJECTIVE INSULATION)
 (FLAGS NDESCBIT) (ACTION LX-SOAK-PROP-F)>

;"Holding the record"

<OBJECT LX-SPINE-PROP (IN LX-SPINE) (DESC "File Spine")
 (SYNONYM SPINE FILE BINDER) (ADJECTIVE FILE)
 (FLAGS NDESCBIT READBIT) (ACTION LX-SPINE-PROP-F)>

<OBJECT LX-TAGSTAMP-PROP (IN LX-TAGSTAMP) (DESC "Bericht Die")
 (SYNONYM STAMP SCALE STEMPEL) (ADJECTIVE REPORT)
 (FLAGS NDESCBIT) (ACTION LX-TAGSTAMP-PROP-F)>

<OBJECT LX-LIFTBENCH-PROP (IN LX-LIFTBENCH) (DESC "gefalteter Handgriff")
 (SYNONYM HANDRAIL RAIL ARM) (ADJECTIVE FOLDED)
 (FLAGS NDESCBIT) (ACTION LX-LIFTBENCH-PROP-F)>

<OBJECT LX-ROPECROSS-PROP (IN LX-ROPECROSS) (DESC "Sicherungskabel")
 (SYNONYM CORD PROOF THREAD) (ADJECTIVE PROOF)
 (FLAGS NDESCBIT) (ACTION LX-ROPECROSS-PROP-F)>

<OBJECT LX-BOXSLOT-PROP (IN LX-BOXSLOT) (DESC "Versiegelungsbehälter")
 (SYNONYM BOX SEAL CONTAINER) (ADJECTIVE SEAL)
 (FLAGS NDESCBIT) (ACTION LX-BOXSLOT-PROP-F)>

<OBJECT LX-SLAT-PROP (IN LX-SLAT) (DESC "Kontoauszug")
 (SYNONYM CARD STATEMENT OATH) (ADJECTIVE STATEMENT)
 (FLAGS NDESCBIT READBIT) (ACTION LX-SLAT-PROP-F)>

<OBJECT LX-COLDWALK-PROP (IN LX-COLDWALK) (DESC "Akustische Abschirmung")
 (SYNONYM SHIELD ACOUSTIC LINING) (ADJECTIVE ACOUSTIC)
 (FLAGS NDESCBIT) (ACTION LX-COLDWALK-PROP-F)>

<OBJECT LX-RAINCHECK-PROP (IN LX-RAINCHECK) (DESC "Hand Capstan")
 (SYNONYM CAPSTAN WINCH CRANK) (ADJECTIVE HAND)
 (FLAGS NDESCBIT) (ACTION LX-RAINCHECK-PROP-F)>

;"Return-line proving bench"
<OBJECT LB-JOB-BOARD (IN LB-DRIP-STAIR) (DESC "Jobbörse")
 (SYNONYM BOARD JOBS INSTRUCTIONS NOTICE) (ADJECTIVE JOB WOODEN)
 (FLAGS NDESCBIT READBIT) (ACTION LB-JOB-BOARD-F)>

<OBJECT LB-PIKE (IN LB-RETURN-BENCH) (DESC "Agnes Pike")
 (SYNONYM PIKE AGNES FITTER WOMAN) (ADJECTIVE AGNES STATION)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT)
 (INTERACTIONS "TELL:LB-PROVING-CRANK,LB-BROADCAST") (ACTION LB-PIKE-F)>
<OBJECT LB-PROVING-CRANK (IN LB-RETURN-BENCH) (DESC "Federkurbel")
 (SYNONYM CRANK TIMER HANDLE) (ADJECTIVE SPRING PROVING)
 (FLAGS NDESCBIT) (INTERACTIONS "TURN") (ACTION LB-PROVING-CRANK-F)>

<OBJECT LB-RETURN-CUTOUT (IN LB-CUTOUT-CUPBOARD) (DESC "Holzausschnitthebel")
 (SYNONYM LEVER CUTOUT SWITCH CONTACT) (ADJECTIVE WOODEN RETURN TEST)
 (FLAGS NDESCBIT) (INTERACTIONS "OPEN;CLOSE") (ACTION LB-RETURN-CUTOUT-F)>

<OBJECT LB-PROOF-BELLS (IN LB-RECEIVER-HOOD) (DESC "Messingprüfglocken")
 (SYNONYM BELLS BELL TERMINALS GONG) (ADJECTIVE BRASS TEST RETURN)
 (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "LISTEN") (ACTION LB-PROOF-BELLS-F)>
<OBJECT LB-PROOF-STRIP (IN LB-RECEIVER-HOOD) (DESC "Papierstreifen")
 (SYNONYM STRIP PAPER TRACE MARKS RECORD) (ADJECTIVE PAPER PROOF TEST)
 (FLAGS NDESCBIT READBIT) (ACTION LB-PROOF-STRIP-F)>

;"Roof sightlines: one signal lamp and what rain does to it."

<OBJECT LB-LOW-SLOT (IN LB-LOW-SIGHT) (DESC "Messingsichtschlitz")
 (SYNONYM SLOT WINDOW SLIT APERTURE) (ADJECTIVE BRASS LOW SIGHT)
 (FLAGS NDESCBIT) (ACTION LB-LOW-SLOT-F)>

<OBJECT LB-FEN (IN LB-WATCH-RECESS) (DESC "Mabel Fen")
 (SYNONYM FEN MABEL WATCHER WOMAN) (ADJECTIVE MABEL ROOF)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT)
 (INTERACTIONS "TELL:LB-MARKER-TOPIC,LB-WATCH-SHEET") (ACTION LB-FEN-F)>
<OBJECT LB-WATCH-SHEET (IN LB-WATCH-RECESS) (DESC "Beobachtungsblatt")
 (SYNONYM SHEET PAPER REPORT FORM BOX) (ADJECTIVE WATCH PENCIL)
 (FLAGS NDESCBIT READBIT) (ACTION LB-WATCH-SHEET-F)>

<OBJECT LB-SCUPPER (IN LB-SCUPPER-STAGE) (DESC "Scupperrad")
 (SYNONYM WHEEL SCUPPER DRAIN SLUICE GRATE) (ADJECTIVE SCUPPER DRAIN IRON)
 (FLAGS NDESCBIT) (INTERACTIONS "OPEN;CLOSE") (ACTION LB-SCUPPER-F)>

<OBJECT LB-HIGH-FRAME (IN LB-HIGH-SIGHT) (DESC "Eisenvisierrahmen")
 (SYNONYM FRAME WINDOW SLOT SIGHT) (ADJECTIVE HIGH IRON SIGHT)
 (FLAGS NDESCBIT) (ACTION LB-HIGH-FRAME-F)>

<OBJECT LB-ROOF-HOOD (IN LB-MARKER-LOFT) (DESC "Haube für Schieferlampen")
 (SYNONYM HOOD LAMP MASK SHADE SHUTTER) (ADJECTIVE SLATE LAMP ROOF)
 (FLAGS NDESCBIT OPENBIT) (INTERACTIONS "OPEN;CLOSE") (ACTION LB-ROOF-HOOD-F)>

<OBJECT LB-BEAM-GAUGE (IN LB-GAUGE-WALK) (DESC "Lichtstärke")
 (SYNONYM GAUGE BOARD GRID CHALK SQUARE) (ADJECTIVE BEAM CHALKED)
 (FLAGS NDESCBIT READBIT) (ACTION LB-BEAM-GAUGE-F)>

;"Shore crew fixtures and people."

<OBJECT LB-GEAR-ROSTER (IN LB-OIL-STEPS) (DESC "Getriebeplan")
 (SYNONYM ROSTER LIST ROLL GEAR) (ADJECTIVE WORK GEAR)
 (FLAGS NDESCBIT READBIT) (ACTION LB-GEAR-ROSTER-F)>

<OBJECT LB-COAT-PEG (IN LB-PEG-PORCH) (DESC "kurzer Messingzapfen")
 (SYNONYM PEG HOOK BRACKET) (ADJECTIVE BRASS SHORT LOW)
 (FLAGS NDESCBIT) (ACTION LB-COAT-PEG-F)>

<OBJECT LB-OILSKIN (IN LB-PEG-PORCH) (DESC "gelbes Ölfell")
 (SYNONYM OILSKIN COAT JACKET CUFF PATCH) (ADJECTIVE YELLOW SALTED SPLIT RAIN)
 (FLAGS TAKEBIT) (SIZE 1)
 (FDESC "Ein gelbes Ölfell hängt an seinem Kragen am niedrigen Stift.")
 (LDESC "Ein gelbes Ölfell ist hier.")
 (INTERACTIONS "SHOW:LB-ELLEN,LB-NOLL;GIVE:LB-ELLEN,LB-NOLL;USE-WITH:LB-SALT-BRUSH")
 (ACTION LB-OILSKIN-F)>

<OBJECT LB-SALT-BRUSH (IN LB-SALT-STORE) (DESC "Rosshaarbürste")
 (SYNONYM BRUSH BRISTLES HORSEHAIR) (ADJECTIVE SALT HORSEHAIR SOFT)
 (FLAGS TAKEBIT TOOLBIT) (SIZE 0)
 (LDESC "Neben der Salzschale liegt eine Rosshaarbürste.")
 (INTERACTIONS "USE-ON:LB-OILSKIN")
 (ACTION LB-SALT-BRUSH-F)>

<OBJECT LB-ELLEN (IN LB-SEAM-ROOM) (DESC "Ellen Gill")
 (SYNONYM ELLEN GILL MENDER WOMAN) (ADJECTIVE ELLEN SHORE)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT)
 (INTERACTIONS "TELL:LB-COAT-TOPIC;SHOW:LB-OILSKIN;GIVE:LB-OILSKIN")
 (ACTION LB-ELLEN-F)>

<OBJECT LB-SEAM-BLOCK (IN LB-SEAM-ROOM) (DESC "Nahtblock")
 (SYNONYM BLOCK WOOD REST ANVIL) (ADJECTIVE SEAM OAK)
 (FLAGS NDESCBIT) (ACTION LB-SEAM-BLOCK-F)>

<OBJECT LB-NOLL (IN LB-ISSUE-LANDING) (DESC "Hugh Noll")
 (SYNONYM NOLL HUGH MESSENGER RUNNER MAN) (ADJECTIVE HUGH SHORE)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT)
 (INTERACTIONS "TELL:LB-COAT-TOPIC;SHOW:LB-OILSKIN;GIVE:LB-OILSKIN")
 (ACTION LB-NOLL-F)>

<OBJECT LB-ISSUE-RACK (IN LB-ISSUE-LANDING) (DESC "Emission Rack")
 (SYNONYM RACK STAND ISSUE) (ADJECTIVE ISSUE WOODEN)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (ACTION LB-ISSUE-RACK-F)>

<OBJECT LB-WEATHER-STRAP (IN LB-STORM-BENCH) (DESC "geöltes Prüfband")
 (SYNONYM STRAP SAMPLE LEATHER) (ADJECTIVE OILED TEST WEATHER)
 (FLAGS NDESCBIT) (ACTION LB-WEATHER-STRAP-F)>

;"Storm warehouse fixtures and tools."

<OBJECT LB-SORTING-TALLY (IN LB-SORTING-BAY) (DESC "Tabelle mit Kreide")
 (SYNONYM TALLY CHALK MARK CRATE) (ADJECTIVE CHALK SORTING HIGH)
 (FLAGS NDESCBIT READBIT) (ACTION LB-SORTING-TALLY-F)>

<OBJECT LB-RUNNEL-PROP (IN LB-RUNNEL-LIP) (DESC "Weißer Runnel")
 (SYNONYM RUNNEL CHANNEL STREAM WATER MOUTH) (ADJECTIVE WHITE FAST RAIN)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (CONTFCN LB-RUNNEL-CONT) (ACTION LB-RUNNEL-PROP-F)>

<OBJECT LB-DRIFT-BOARD (IN LB-RUNNEL-LIP) (DESC "Korkplatten")
 (SYNONYM BOARD PLANK FLOAT PANEL GANGBOARD) (ADJECTIVE CORK STRIPED RED LANDING)
 (FLAGS TAKEBIT) (SIZE 2)
 (FDESC "Ein roter Streifen auf einem fetten Korkbrett durchschneidet die blasse Wasserlinie, das Ende ist immer noch in Reichweite.")
 (LDESC "Ein Korkbrett mit einem roten Streifen ist hier.")
 (INTERACTIONS "PUT:LB-NEAR-SILL,LB-FAR-SILL;USE-WITH:LB-REACH-HOOK")
 (ACTION LB-DRIFT-BOARD-F)>

<OBJECT LB-REACH-HOOK (IN LB-TOOL-PEG) (DESC "Langstreckenhaken")
 (SYNONYM HOOK POLE GAFF STAVE TOOL) (ADJECTIVE LONG REACH WOODEN)
 (FLAGS TAKEBIT TOOLBIT) (SIZE 1)
 (FDESC "Ein Reachhaken hängt am Nagel.") (LDESC "Ein Long Reach Haken liegt hier.")
 (INTERACTIONS "USE-ON:LB-DRIFT-BOARD") (ACTION LB-REACH-HOOK-F)>

<OBJECT LB-NEAR-SILL (IN LB-NEAR-SOCKET) (DESC "in der Nähe der Steckdose")
 (SYNONYM SOCKET SILL GAP CUT GROOVE) (ADJECTIVE NEAR RED STONE CROSSING)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (INTERACTIONS "PUT:LB-DRIFT-BOARD") (ACTION LB-SILL-F)>

<OBJECT LB-STAIR-RAIL (IN LB-STORE-STAIRS) (DESC "Lagertreppenschiene")
 (SYNONYM RAIL RAILING HANDSPAN) (ADJECTIVE STAIR STORE CARVED)
 (FLAGS NDESCBIT) (ACTION LB-STAIR-RAIL-F)>

<OBJECT LB-FAR-SILL (IN LB-FAR-SOCKET) (DESC "weite Steckdose")
 (SYNONYM SOCKET SILL GAP CUT GROOVE) (ADJECTIVE FAR RED STONE CROSSING)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (INTERACTIONS "PUT:LB-DRIFT-BOARD") (ACTION LB-SILL-F)>

<OBJECT LB-DRAIN-STRAINER (IN LB-STRAINER-LANDING) (DESC "Gelenksiebe")
 (SYNONYM STRAINER GRATING GRILLE BARS WEIGHT) (ADJECTIVE HINGED IRON DRAIN)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (INTERACTIONS "OPEN;CLOSE") (CONTFCN LB-STRAINER-CONT) (ACTION LB-DRAIN-STRAINER-F)>

<OBJECT LB-SEINE-ROLL (IN LB-NET-ARCH) (DESC "Gerollte Waden")
 (SYNONYM SEINE NET ROLL KNOT) (ADJECTIVE ROLLED HEAVY SALTED)
 (FLAGS NDESCBIT) (ACTION LB-SEINE-ROLL-F)>

;"The cup that belongs to neither column in the casebook."
<OBJECT LB-BLUE-CUP (IN LB-KITCHEN) (DESC "blauer Becher")
 (SYNONYM CUP MUG CHINA HANDLE) (ADJECTIVE BLUE CHIPPED TEA)
 (FLAGS TAKEBIT) (SIZE 0)
 (INTERACTIONS "SHOW:LB-RUTH,LB-EDITH;GIVE:LB-RUTH,LB-EDITH;PUT:LB-STUDIO-LEDGE")
 (DESCFCN LB-BLUE-CUP-F) (ACTION LB-BLUE-CUP-F)>
<OBJECT LB-STUDIO-LEDGE (IN LB-STUDIO) (DESC "Filzleiste")
 (SYNONYM LEDGE SHELF REST) (ADJECTIVE FELT FELT-LINED STUDIO)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (INTERACTIONS "PUT:LB-BLUE-CUP") (ACTION LB-STUDIO-LEDGE-F)>

;"Relief rooms. The family's name strip is a separate piece of cloth."
<OBJECT LB-BESS (IN LB-EXCHANGE) (DESC "Bess Dunn")
 (SYNONYM BESS DUNN SEAMSTRESS WOMAN) (ADJECTIVE BESS)
 (FLAGS ACTORBIT ARTICLEBIT NDESCBIT) (ACTION LB-BESS-F)>
<OBJECT LB-LEN (IN LB-BOAT-ROOM) (DESC "Len Sayer")
 (SYNONYM LEN SAYER CARRIER BOATMAN MAN) (ADJECTIVE LEN)
 (FLAGS ACTORBIT ARTICLEBIT NDESCBIT) (ACTION LB-LEN-F)>
<OBJECT LB-PACKING-LESSON (IN LB-EXCHANGE) (DESC "Packstunden")
 (SYNONYM LESSON INSTRUCTIONS TICKET SIGN) (ADJECTIVE PACKING)
 (FLAGS READBIT NDESCBIT) (ACTION LB-PACKING-LESSON-F)>

<OBJECT LB-RELIEF-SHELF (IN LB-PARCEL-STORE) (DESC "niedriges Regal")
 (SYNONYM SHELF RACK) (ADJECTIVE LOW WOODEN) (CAPACITY 15)
 (FLAGS CONTBIT OPENBIT SURFACEBIT) (DESCFCN LB-RELIEF-SHELF-F) (ACTION LB-RELIEF-SHELF-F)>
<OBJECT LB-WOOL-PARCEL (IN LB-RELIEF-SHELF) (DESC "Wollparzellen")
 (SYNONYM PARCEL BUNDLE BLANKET WOOL) (ADJECTIVE WOOL)
 (SIZE 2) (CAPACITY 4)
 (FLAGS TAKEBIT CONTBIT OPENBIT SEARCHBIT) (ACTION LB-WOOL-PARCEL-F)>
<OBJECT LB-NAME-STRIP (IN LB-WOOL-PARCEL) (DESC "besticktes Band")
 (SYNONYM STRIP LABEL EMBROIDERY CLOTH) (ADJECTIVE RED EMBROIDERED)
 (SIZE 0) (FLAGS TAKEBIT READBIT) (ACTION LB-NAME-STRIP-F)>
<OBJECT LB-LOAD-SLING (IN LB-BOAT-ROOM) (DESC "Trageschlinge")
 (SYNONYM SLING STRAP NET) (ADJECTIVE CARRYING)
 (CAPACITY 6) (FLAGS CONTBIT OPENBIT SURFACEBIT)
 (DESCFCN LB-LOAD-SLING-F) (ACTION LB-LOAD-SLING-F)>
<OBJECT LB-RELIEF-BASIN (IN LB-BOILER-WALK) (DESC "Kupferbecken")
 (SYNONYM BASIN COPPER BOWL) (ADJECTIVE COPPER)
 (FLAGS NDESCBIT) (ACTION LB-RELIEF-BASIN-F)>
<OBJECT LB-RELIEF-HATCH (IN LB-LOFT-HATCH) (DESC "Stehluke")
 (SYNONYM HATCH DOOR TRAPDOOR) (ADJECTIVE STANDING)
 (FLAGS NDESCBIT) (ACTION LB-RELIEF-HATCH-F)>

<OBJECT LB-FELT-FOOTPRINTS (IN LB-FELT-LANE) (DESC "gefühlte Fußspuren")
 (SYNONYM FOOTPRINTS TRACKS FELT OFFCUTS) (FLAGS NDESCBIT PLURALBIT)
 (ACTION LB-FELT-FOOTPRINTS-F)>
<OBJECT LB-DRYING-SAUCERS (IN LB-DRYING-GALLERY) (DESC "Untertassen")
 (SYNONYM SAUCERS DISHES CRESTS CHINA) (FLAGS NDESCBIT PLURALBIT)
 (ACTION LB-DRYING-SAUCERS-F)>
<OBJECT LB-LOW-DOOR (IN LB-SIDE-ENTRY) (DESC "niedrige Tür")
 (SYNONYM DOOR LATCH DOORWAY) (ADJECTIVE LOW)
 (FLAGS NDESCBIT) (ACTION LB-LOW-DOOR-F)>
<OBJECT LB-MEASUREMENTS (IN LB-ATTIC-TURN) (DESC "Bleistiftmarkierungen")
 (SYNONYM MARKS MEASUREMENTS STRIP MEASURES) (ADJECTIVE PENCIL) (FLAGS NDESCBIT READBIT)
 (ACTION LB-MEASUREMENTS-F)>
<OBJECT LB-WASHER-WALL (IN LB-WASHER-STEPS) (DESC "Schultergurt")
 (SYNONYM SHOULDER WALL BRICK) (FLAGS NDESCBIT)
 (ACTION LB-WASHER-WALL-F)>
<OBJECT LB-STRETCHER (IN LB-SLING-FLOOR) (DESC "Krankentrage")
 (SYNONYM STRETCHER LITTER CANVAS) (FLAGS NDESCBIT)
 (ACTION LB-STRETCHER-F)>


<OBJECT LX-BOATHOOK-RACK (IN LX-BOATHOOK) (DESC "Bootshakenablage")
 (SYNONYM RACK UPRIGHT SHELF LASHING ROPE ABLAGE GESTELL SEIL) (ADJECTIVE BOAT-HOOK)
 (FLAGS NDESCBIT) (ACTION LX-BOATHOOK-RACK-F)>
