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
 (SYNONYM LAMP LAMPS LIGHT LIGHTS MARKER DACHLEUCHTE) (ADJECTIVE ROOF MARKER)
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

<ROOM LX-SPINE (IN ROOMS) (DESC "Beweisnische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Regen läuft die rissige Wand neben einem trockenen Aktenrücken hinab. Im Süden liegt der Schlafraum, im Osten der Versicherungsabsatz, im Westen die Verbindungsstelle, im Südwesten die Werkzeugrückgabe und im Nordosten der stille Gang.")
 (SOUTH TO LB-BUNKROOM)
 (EAST TO LX-TAGSTAMP)
 (WEST TO LX-JOIN)
 (SW TO LX-ROLLUP)
 (NE TO LX-COLDWALK)>
<ROOM LX-TAGSTAMP (IN ROOMS) (DESC "Versicherungsabsatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine hölzerne Waage ragt über den Gang. Ihr Stahlstempel hängt über einer schmalen Plattform, auf der ein Paket angehoben werden könnte. Im Westen liegt die Beweisnische, im Norden der Zeugenstuhl und im Nordosten das Ermittlerregal.")
 (WEST TO LX-SPINE)
 (NORTH TO LX-LIFTBENCH)
 (NE TO LX-BOXSLOT)>
<ROOM LX-LIFTBENCH (IN ROOMS) (DESC "Zeugenstuhl") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Stuhl steht mit Blick zur Wand statt zum Tisch. Ein eingeklappter grüner Handlauf unter dem Sitz ist mit altem Seil gepolstert. Im Süden liegt der Versicherungsabsatz, im Osten die Übergabenische und im Norden die Oberseite des Gestells.")
 (SOUTH TO LX-TAGSTAMP)
 (EAST TO LX-ROPECROSS)
 (NORTH TO LX-SOAK)>
<ROOM LX-ROPECROSS (IN ROOMS) (DESC "Übergabenische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Gang verengt sich um eine Kalksäule. Eine Beweisschnur liegt zwischen zwei Haken auf der Innenseite. Im Westen steht der Zeugenstuhl, im Süden liegt das Ermittlerregal und im Osten der Prüfständer.")
 (WEST TO LX-LIFTBENCH)
 (SOUTH TO LX-BOXSLOT)
 (EAST TO LX-RETURNKEY IF LX-SERVICE-CUT ELSE "Der Prüftrennschalter am Prüfständer hält die trockene Nische verschlossen.")>
<ROOM LX-BOXSLOT (IN ROOMS) (DESC "Ermittlerregal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Bretter halten den nummerierten Siegelkasten trocken. Im Norden liegt die Übergabenische, im Osten der Raum für Sturmberichte, im Westen das Verkaufsbüro und im Südwesten der Versicherungsabsatz.")
 (NORTH TO LX-ROPECROSS)
 (EAST TO LX-SLAT)
 (WEST TO LX-FORM)
 (SW TO LX-TAGSTAMP)>
<ROOM LX-SLAT (IN ROOMS) (DESC "Raum für Sturmberichte") (FLAGS RLANDBIT ONBIT)
 (LDESC "Über drei dünnen Latten anstelle einer Planke klingt der Regen anders. Eine Reihe von Aussagekarten liegt flach unter einer alten Messingstrebe. Im Westen liegt das Ermittlerregal, im Norden der stille Gang und im Süden der Paketraum.")
 (WEST TO LX-BOXSLOT)
 (NORTH TO LX-COLDWALK)
 (SOUTH TO LX-UNIONSEAL)>
<ROOM LX-COLDWALK (IN ROOMS) (DESC "Stiller Gang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier hörst du die Wellen, ohne ihren ersten Aufprall zu hören. Ein schwarzer Schallschutz ragt aus dem Türrahmen. Im Süden liegt der Raum für Sturmberichte, im Osten die Postwinde und im Südwesten die Beweisnische.")
 (SOUTH TO LX-SLAT)
 (EAST TO LX-RAINCHECK)
 (SW TO LX-SPINE)>
<ROOM LX-RAINCHECK (IN ROOMS) (DESC "Postwinde") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wasser tropft in den Schacht. Eine Handwinde hält ein Seil darüber. Im Westen liegt der stille Gang, im Osten der Zusatzlampenschrank.")
 (WEST TO LX-COLDWALK)
 (EAST TO LX-LEVER)>
<ROOM LB-DRIP-STAIR (IN ROOMS) (DESC "Tropftreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Regen tropft von einer Schlaufe im Kupferdraht, bevor er den Sender erreicht. Auf dem Absatz hängt eine Arbeitstafel. Im Süden liegt der überdachte Dachvorsprung, im Norden der Rückleitungsprüfstand.")
 (SOUTH TO LX-WALKFAST) (NORTH TO LB-RETURN-BENCH)>
<ROOM LB-RETURN-BENCH (IN ROOMS) (DESC "Rückleitungsprüfstand") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pike arbeitet an einer Werkbank und schüttelt Feilspäne zwischen zwei Kontakten heraus. Neben ihr steht eine Federkurbel. Im Süden liegt die Treppe, im Norden der Trennschrank und im Osten die Empfängernische.")
 (SOUTH TO LB-DRIP-STAIR) (EAST TO LB-RECEIVER-HOOD) (NORTH TO LB-CUTOUT-CUPBOARD) (GLOBAL LB-BROADCAST)>
<ROOM LB-CUTOUT-CUPBOARD (IN ROOMS) (DESC "Trennschrank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier endet das Rückleitungspaar des Senders an einem hölzernen Trennhebel. Sonst ist nichts daran angeschlossen. Ein Kabel führt durch die Wand zur Werkbank, das andere nach Osten unter den Boden der Empfängernische. Die Werkbank liegt im Süden, die Nische im Südosten.")
 (SOUTH TO LB-RETURN-BENCH) (SE TO LB-RECEIVER-HOOD)>
<ROOM LB-RECEIVER-HOOD (IN ROOMS) (DESC "Empfängernische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Filz bedeckt die Trennwand so gut, dass du Pikes Feilen nicht hören kannst. Zwei Messingglocken stehen über einem Papierstreifen. Die Anschlüsse daneben sind mit CRANK und RETURN beschriftet. Im Westen liegt der Prüfstand, im Nordwesten der Trennschrank.")
 (WEST TO LB-RETURN-BENCH) (NW TO LB-CUTOUT-CUPBOARD)>
<ROOM LB-LOW-SIGHT (IN ROOMS) (DESC "Unterer Ausguck") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Ausschnitt in der Brüstung ist so niedrig, dass du ein Knie auf den Teer setzen musst. Sein schmaler Sichtschlitz blickt über eine Dachkehle, genau dorthin, wo der Wind den Regen hintreibt. Im Süden liegt der Windschutz, im Osten die Wachnische und im Norden der Ablaufsteg.")
 (SOUTH TO LX-LATTICE) (EAST TO LB-WATCH-RECESS) (NORTH TO LB-SCUPPER-STAGE)>
<ROOM LB-WATCH-RECESS (IN ROOMS) (DESC "Wachnische") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-WATCH-RECESS-F)
 (WEST TO LB-LOW-SIGHT) (EAST TO LB-GAUGE-WALK) (NORTH TO LB-HIGH-SIGHT)
 (GLOBAL LB-MARKER-TOPIC)>
<ROOM LB-SCUPPER-STAGE (IN ROOMS) (DESC "Ablaufsteg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei gekreuzte Bretter führen über die Dachkehle, ohne dass deine Stiefel hineintreten müssen. Am fernen Ende sitzt ein Ablaufrad in einer Halterung. Du kannst dich darüberbeugen und auf den Boden der Kehle sehen. Im Süden liegt der untere, im Osten der obere Ausguck.")
 (SOUTH TO LB-LOW-SIGHT) (EAST TO LB-HIGH-SIGHT)>
<ROOM LB-HIGH-SIGHT (IN ROOMS) (DESC "Oberer Ausguck") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Dachkehle liegt unter deinen Füßen statt vor deinen Augen. Ein Visierrahmen ist auf Schulterhöhe am Stein verschraubt. Im Westen liegt der Ablaufsteg, im Süden die Wachnische und im Osten der Lampenboden.")
 (WEST TO LB-SCUPPER-STAGE) (SOUTH TO LB-WATCH-RECESS) (EAST TO LB-MARKER-LOFT)>
<ROOM LB-MARKER-LOFT (IN ROOMS) (DESC "Lampenboden") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Dachlampe steht in einem Schieferrahmen. Ihre klappbare Haube verdunkelt die Dachkehle, ohne die Lampe zu löschen. Im Westen liegt der obere Ausguck, im Süden der Lichtmesssteg.")
 (WEST TO LB-HIGH-SIGHT) (SOUTH TO LB-GAUGE-WALK)>
<ROOM LB-GAUGE-WALK (IN ROOMS) (DESC "Lichtmesssteg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Wand ist hier mit Kreide in Quadrate geteilt. Einer dünnen Lichtmessblende fehlt ein Quadrat; der graue Himmel dahinter zeigt, dass es absichtlich ausgeschnitten wurde. Im Westen liegt die Wachnische, im Norden der Lampenboden und im Südwesten der Antennenanker.")
 (WEST TO LB-WATCH-RECESS) (NORTH TO LB-MARKER-LOFT) (SW TO LX-CONDOR)>
<ROOM LB-OIL-STEPS (IN ROOMS) (DESC "Ölzeugstufen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Stiefel hat auf jeder zweiten Stufe einen weißen Salzhalbmond hinterlassen. Unter einem umgebogenen Blech steckt eine Ausrüstungsliste. Im Westen liegt die Bootshakenablage, im Süden der Garderobenvorraum und im Osten die Flickstube.")
 (WEST TO LX-BOATHOOK) (SOUTH TO LB-PEG-PORCH) (EAST TO LB-SEAM-ROOM)>
<ROOM LB-PEG-PORCH (IN ROOMS) (DESC "Garderobenvorraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Alle Haken sitzen auf Schulterhöhe, bis auf den letzten: Er ist so niedrig, dass ein kleinerer Mensch seinen Mantel selbst nehmen konnte. Im Norden liegen die Ölzeugstufen, im Osten der Salzraum.")
 (NORTH TO LB-OIL-STEPS) (EAST TO LB-SALT-STORE)>
<ROOM LB-SALT-STORE (IN ROOMS) (DESC "Salzraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter der Arbeitskleidung hat sich Salz in einer Schale gesammelt. Im Westen liegt der Garderobenvorraum, im Norden die Flickstube und im Osten die Sturmbank.")
 (WEST TO LB-PEG-PORCH) (NORTH TO LB-SEAM-ROOM) (EAST TO LB-STORM-BENCH)>
<ROOM LB-SEAM-ROOM (IN ROOMS) (DESC "Flickstube") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-SEAM-ROOM-F)
 (WEST TO LB-OIL-STEPS) (SOUTH TO LB-SALT-STORE) (EAST TO LB-ISSUE-LANDING)
 (GLOBAL LB-COAT-TOPIC)>
<ROOM LB-ISSUE-LANDING (IN ROOMS) (DESC "Kleiderausgabe") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-ISSUE-LANDING-F)
 (WEST TO LB-SEAM-ROOM) (SOUTH TO LB-STORM-BENCH)
 (GLOBAL LB-COAT-TOPIC)>
<ROOM LB-STORM-BENCH (IN ROOMS) (DESC "Sturmbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wasser fällt schräg in eine Nische, in der ein geölter Lederriemen gespannt ist. Im Westen liegt der Salzraum, im Norden die Kleiderausgabe und im Südwesten das Pegelhäuschen.")
 (WEST TO LB-SALT-STORE) (NORTH TO LB-ISSUE-LANDING) (SW TO LX-TIDEHOUSE)>

<ROOM LB-SORTING-BAY (IN ROOMS) (DESC "Sortierbucht") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Netzschwimmer wurden danach sortiert, wie weit sie noch außerhalb des Wassers sitzen. Eine Kreidezahl wird auf der höchsten Kiste zerkratzt. Die Spulenstufen sind nach Westen, die Rinnenkante nach Norden und der Werkzeugpflock nach Osten.")
 (WEST TO LX-STEPS) (NORTH TO LB-RUNNEL-LIP) (EAST TO LB-TOOL-PEG)>
<ROOM LB-RUNNEL-LIP (IN ROOMS) (DESC "Rinnenkante") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-RUNNEL-LIP-F)
 (SOUTH TO LB-SORTING-BAY) (EAST TO LB-NEAR-SOCKET)>
<ROOM LB-TOOL-PEG (IN ROOMS) (DESC "Werkzeugpflock") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Nagel in der Wand hat ein sauberes Gesicht, wo die Tür anklopfte. Ein langgezogener Griffhaken wurde dort gelassen. Die Sortierbucht ist im Westen, die Nahe Fassung im Norden und die Lagertreppe im Osten.")
 (WEST TO LB-SORTING-BAY) (NORTH TO LB-NEAR-SOCKET) (EAST TO LB-STORE-STAIRS)>
<ROOM LB-NEAR-SOCKET (IN ROOMS) (DESC "Nahe Fassung") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-SOCKET-LOOK)
 (WEST TO LB-RUNNEL-LIP) (SOUTH TO LB-TOOL-PEG) (EAST PER LB-BOARD-EAST)>
<ROOM LB-STORE-STAIRS (IN ROOMS) (DESC "Lagertreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Auf halbem Weg weiten sich die Treppen so weit, dass sich ein langes Objekt drehen kann. Die Schiene ist mit einer Spannweite geschnitzt, auf der sie früher von Brettern getroffen wurde. Der Werkzeugpflock liegt im Westen, die Ferne Fassung im Norden und der Netzbogen im Osten.")
 (WEST TO LB-TOOL-PEG) (NORTH TO LB-FAR-SOCKET) (EAST TO LB-NET-ARCH)>
<ROOM LB-FAR-SOCKET (IN ROOMS) (DESC "Ferne Fassung") (FLAGS RLANDBIT ONBIT)
 (ACTION LB-SOCKET-LOOK)
 (WEST PER LB-BOARD-WEST) (SOUTH TO LB-STORE-STAIRS) (NORTH TO LB-STRAINER-LANDING)>
<ROOM LB-STRAINER-LANDING (IN ROOMS) (DESC "Siebtreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Wasser geht unter dem Pflaster durch ein gelenkiges Eisensieb. Die Zwischenräume zwischen den Stäben sind schmal genug, um ein Brett zu stoppen, ohne den Strom zu stoppen. Ein Gegengewicht hängt locker. Die Ferne Fassung ist südlich; der Netzbogen ist südöstlich.")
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
<ROOM LB-PEEP-GRILLE (IN ROOMS) (DESC "Spähgitter") (FLAGS RLANDBIT ONBIT)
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
	(SYNONYM PEN BARREL FÜLLFEDERHALTER FUELLFEDERHALTER STIFT) (ADJECTIVE FOUNTAIN BLACK CHAINED)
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
 (LDESC "Hier kannst du stehen, ohne deine eigenen Schritte zu hören. Eine Filzhaube sitzt locker um eine Aufnahmesteuerung. Im Norden liegt der Leitungswählerraum, im Osten der Raum mit der Testpfeife und im Süden der Einlasssumpf.")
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

<ROOM LX-SUMP (IN ROOMS) (DESC "Einlasssumpf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Öl schimmert neben einem verbeulten Sumpfdeckel und einem festgebundenen Scherstift. Der Generatorraum liegt im Westen, der Putzgang im Osten, die stille Mikrofonkammer im Norden und der Muffenschacht im Nordosten.")
 (WEST TO LB-GENERATOR)
 (EAST TO LX-PLASTER)
 (NORTH TO LX-ECHO)
 (NE TO LX-SPLICE)>

<OBJECT LX-SUMP-PROP (IN LX-SUMP) (DESC "Scherstift")
 (SYNONYM PIN SHEAR BOLT SCHERSTIFT) (ADJECTIVE SHEAR)
 (FLAGS NDESCBIT READBIT) (ACTION LX-SUMP-PROP-F)>

<ROOM LX-PLASTER (IN ROOMS) (DESC "Putzgang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Kalksplitter steckt in einer langen Rille in der Wand. Der Sumpf liegt im Westen, der Kabelknick im Norden und die Fischerkehre im Osten.")
 (WEST TO LX-SUMP)
 (NORTH TO LX-LOOP)
 (EAST TO LX-DRYSTEP)>

<OBJECT LX-PLASTER-PROP (IN LX-PLASTER) (DESC "Kalkflocken")
 (SYNONYM FLAKE PLASTER LIME KALK KALKSPLITTER) (ADJECTIVE LIME)
 (FLAGS NDESCBIT) (ACTION LX-PLASTER-PROP-F)>

<ROOM LX-LOOP (IN ROOMS) (DESC "Kabelknick") (FLAGS RLANDBIT ONBIT)
 (LDESC "Über dir führen feuchte Kabelmäntel um ein mechanisches Gelenk. Ein Kabelschuh hat zwei blank polierte und eine rostige Kante. Im Süden liegt der Putzgang, im Westen der Muffenschacht.")
 (SOUTH TO LX-PLASTER)
 (WEST TO LX-SPLICE)>

<OBJECT LX-LOOP-PROP (IN LX-LOOP) (DESC "Kabelschuh")
 (SYNONYM SHOE CABLE JOIN KABELSCHUH) (ADJECTIVE CABLE)
 (FLAGS NDESCBIT) (ACTION LX-LOOP-PROP-F)>

<ROOM LX-SPLICE (IN ROOMS) (DESC "Muffenschacht") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Luft um eine alte Wartungstür und ihre Brandfallzunge riecht bitter. Der Kabelknick liegt im Osten, der trockene Relaisgang im Norden und der Einlasssumpf im Südwesten.")
 (EAST TO LX-LOOP)
 (NORTH TO LX-RACK)
 (SW TO LX-SUMP)>

<OBJECT LX-SPLICE-PROP (IN LX-SPLICE) (DESC "Feuerzunge")
 (SYNONYM TONGUE LEVER TAB BRANDZUNGE) (ADJECTIVE FIRE)
 (FLAGS NDESCBIT) (ACTION LX-SPLICE-PROP-F)>

<ROOM LX-RACK (IN ROOMS) (DESC "trockener Relaisgang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Durch das trockene Mauerwerk hörst du eine Diele zweimal knarren. Ein Kabelanhänger auf Augenhöhe ist an den Ecken eingerollt. Im Süden liegt der Muffenschacht, im Osten die Hohlraumtreppe.")
 (SOUTH TO LX-SPLICE)
 (EAST TO LX-WALLCODE)>

<OBJECT LX-RACK-PROP (IN LX-RACK) (DESC "Kabelanhänger")
 (SYNONYM TAG CABLE LABEL KABELANHÄNGER KABELANHAENGER) (ADJECTIVE CABLE)
 (FLAGS NDESCBIT READBIT) (ACTION LX-RACK-PROP-F)>

<ROOM LX-WALLCODE (IN ROOMS) (DESC "Hohlraumtreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Treppe biegt unter einem Nagel im Handlauf aus dem Blick. Der trockene Relaisgang führt nach Westen, die Werkzeugrückgabe liegt im Norden und das Lohnbüro im Nordosten.")
 (WEST TO LX-RACK)
 (NORTH TO LX-ROLLUP)
 (NE TO LX-CHARTROOM)>

<OBJECT LX-WALLCODE-PROP (IN LX-WALLCODE) (DESC "Messnagel")
 (SYNONYM NAIL PIN WITNESS MESSNAGEL) (ADJECTIVE NAIL)
 (FLAGS NDESCBIT) (ACTION LX-WALLCODE-PROP-F)>

<ROOM LX-ROLLUP (IN ROOMS) (DESC "Werkzeugrückgabe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Trockenes Papier stapelt sich am früheren Gestell. Neben einer leeren rechteckigen Halterung steckt ein Rückgabeschein unter der Reihe. Die Hohlraumtreppe liegt im Süden, der Prüfständer im Westen und die Beweisnische im Nordosten.")
 (SOUTH TO LX-WALLCODE)
 (WEST TO LX-RETURNKEY)
 (NE TO LX-SPINE)>

<OBJECT LX-ROLLUP-PROP (IN LX-ROLLUP) (DESC "Rückgabeschein")
 (SYNONYM SLIP NOTE PEG RÜCKGABESCHEIN RUECKGABESCHEIN) (ADJECTIVE PEG)
 (FLAGS NDESCBIT) (ACTION LX-ROLLUP-PROP-F)>

<ROOM LX-RETURNKEY (IN ROOMS) (DESC "Prüfständer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine braune Lasche sitzt lose in einem Gestell für verlorene Ventile. Ein separater Prüftrennschalter entlastet die Leitung zur Büroluke. Die Werkzeugrückgabe liegt im Osten, die Übergabenische im Westen.")
 (EAST TO LX-ROLLUP)
 (WEST TO LX-ROPECROSS IF LX-SERVICE-CUT ELSE "Der Prüftrennschalter am Prüfständer hält die trockene Nische verschlossen.")>

<OBJECT LX-RETURNKEY-PROP (IN LX-RETURNKEY) (DESC "Prüftrennschalter")
 (SYNONYM CUTOUT KNIFE SWITCH PRÜFTRENNSCHALTER PRUEFTRENNSCHALTER) (ADJECTIVE WITNESS)
 (FLAGS NDESCBIT) (ACTION LX-RETURNKEY-PROP-F)>

;"The workers' second set of books"

<ROOM LX-CHARTROOM (IN ROOMS) (DESC "Lohnbüro") (FLAGS RLANDBIT ONBIT)
 (LDESC "Neben dem Schlitz für das Lohnbuch steht ein Lohnverzeichnis. Die Werkstatt liegt im Westen, die nummerierten Schubladen im Norden. Im Südwesten führt die Hohlraumtreppe hinab, im Süden liegt der Vervielfältigungsraum.")
 (WEST TO LB-WORKSHOP)
 (NORTH TO LX-FLAPDOOR)
 (SW TO LX-WALLCODE)
 (SOUTH TO LX-PLAIN)>

<OBJECT LX-CHARTROOM-PROP (IN LX-CHARTROOM) (DESC "Lohnverzeichnis")
 (SYNONYM INDEX WAGES LIST LOHNVERZEICHNIS) (ADJECTIVE WAGES)
 (FLAGS NDESCBIT READBIT) (ACTION LX-CHARTROOM-PROP-F)>

<ROOM LX-FLAPDOOR (IN ROOMS) (DESC "Nummerierte Schubladen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Schubladenfronten wurden so oft gestrichen, dass nur ihre unteren Ränder gleiten. Eine falsche Schubladenleiste bewegt sich, wenn der Schrank erzittert. Das Lohnbüro liegt im Süden, die Belegnische im Osten.")
 (SOUTH TO LX-CHARTROOM)
 (EAST TO LX-DESKAPRON)>

<OBJECT LX-FLAPDOOR-PROP (IN LX-FLAPDOOR) (DESC "Schubladenleiste")
 (SYNONYM LIP DRAWER EDGE SCHUBLADENLEISTE) (ADJECTIVE DRAWER)
 (FLAGS NDESCBIT) (ACTION LX-FLAPDOOR-PROP-F)>

<ROOM LX-DESKAPRON (IN ROOMS) (DESC "Belegnische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter einer abgenutzten Belegpresse hängt eine Stoffschürze. Im Westen liegen die nummerierten Schubladen, im Süden das Lagerbüro und im Nordosten die Botentreppe.")
 (WEST TO LX-FLAPDOOR)
 (SOUTH TO LX-SACK)
 (NE TO LX-WICKETS)>

<OBJECT LX-DESKAPRON-PROP (IN LX-DESKAPRON) (DESC "Belegpresse")
 (SYNONYM PRESS VICE DOCKET BELEGPRESSE) (ADJECTIVE DOCKET)
 (FLAGS NDESCBIT) (ACTION LX-DESKAPRON-PROP-F)>

<ROOM LX-SACK (IN ROOMS) (DESC "Lagerbüro") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Trennwand aus Segeltuch hält das Wetter nur unvollständig ab. Unter ihrer unteren Rolle liegt die Rechnung eines Küfers als Beschwerung. Die Belegnische liegt im Norden, der Paketraum im Osten.")
 (NORTH TO LX-DESKAPRON)
 (EAST TO LX-UNIONSEAL)>

<OBJECT LX-SACK-PROP (IN LX-SACK) (DESC "Reparaturrechnung")
 (SYNONYM ACCOUNT INVOICE SHEET REPARATURRECHNUNG) (ADJECTIVE REPAIR)
 (FLAGS NDESCBIT READBIT) (ACTION LX-SACK-PROP-F)>

;"Keep REPAIR here after the earlier repair-account adjective, but below the room GLOBAL byte limit."
<OBJECT LB-COAT-TOPIC (IN LOCAL-GLOBALS) (DESC "Landegeräte")
 (SYNONYM GEAR MENDING REPAIR) (ADJECTIVE SHORE SPARE)
 (FLAGS NDESCBIT)>

<ROOM LX-UNIONSEAL (IN ROOMS) (DESC "Paketraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wachskörner sind gegen die Wand gerollt und kleben an einer schmalen Fuge. Ein alter Paketstempel lehnt über dem Tresen. Im Westen liegt das Lagerbüro, im Süden das Verkaufsbüro und im Norden der Raum für Sturmberichte.")
 (WEST TO LX-SACK)
 (SOUTH TO LX-FORM)
 (NORTH TO LX-SLAT)>

<OBJECT LX-UNIONSEAL-PROP (IN LX-UNIONSEAL) (DESC "Paketstempel")
 (SYNONYM STAMP SEAL STEMPEL SIEGEL PAKETSTEMPEL) (ADJECTIVE PARCEL)
 (FLAGS NDESCBIT) (ACTION LX-UNIONSEAL-PROP-F)>

<ROOM LX-FORM (IN ROOMS) (DESC "Verkaufsbüro") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein feiner Luftzug bewegt den Deckel eines Tintenfasses. Eine Flasche hält eine ununterzeichnete Urkunde flach. Im Norden liegt der Paketraum, im Westen die Vorhalle des Kontors und im Osten das Ermittlerregal.")
 (NORTH TO LX-UNIONSEAL)
 (WEST TO LX-ENAMEL)
 (EAST TO LX-BOXSLOT)>

<OBJECT LX-FORM-PROP (IN LX-FORM) (DESC "ununterzeichnete Urkunde")
 (SYNONYM DEED FORM SALE URKUNDE) (ADJECTIVE UNSIGNED)
 (FLAGS NDESCBIT READBIT) (ACTION LX-FORM-PROP-F)>

<ROOM LX-ENAMEL (IN ROOMS) (DESC "Vorhalle des Kontors") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Windschutz hält den Regen von den Haken fern. Auf dem äußeren Fenstersims steht eine weiße Lohnschale aus Emaille. Der Weg führt nach Osten zum Verkaufsbüro und nach Westen zum Vervielfältigungsraum.")
 (EAST TO LX-FORM)
 (WEST TO LX-PLAIN)>

<OBJECT LX-ENAMEL-PROP (IN LX-ENAMEL) (DESC "Lohnschale")
 (SYNONYM TRAY ENAMEL WHITE LOHNSCHALE) (ADJECTIVE PAY)
 (FLAGS NDESCBIT) (ACTION LX-ENAMEL-PROP-F)>

<ROOM LX-PLAIN (IN ROOMS) (DESC "Vervielfältigungsraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kohlepapier riecht nach Metall und altem Rauch. Eine Messingklemme hält den Durchschlag flach an der nächsten Wand. Im Osten liegt die Vorhalle des Kontors, im Norden das Lohnbüro und im Nordosten der Schutzraum Reliance.")
 (EAST TO LX-ENAMEL)
 (NORTH TO LX-CHARTROOM)
 (NE TO LX-CANVAS)>

<OBJECT LX-PLAIN-PROP (IN LX-PLAIN) (DESC "Messingklemme")
 (SYNONYM CLAMP CARBON CLIP MESSINGKLEMME) (ADJECTIVE CARBON)
 (FLAGS NDESCBIT) (ACTION LX-PLAIN-PROP-F)>

;"Island voices"

<ROOM LX-CANVAS (IN ROOMS) (DESC "Schutzraum Reliance") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter der durchhängenden Plane ist ein Sturmladen halb offen verkeilt. Im Süden liegt der Telegrafenraum, im Norden die Telefonzelle, im Osten die trockene Helling und im Südwesten der Vervielfältigungsraum. Filzspuren führen nach Westen.")
 (SOUTH TO LB-TELEGRAPH)
 (NORTH TO LX-QUERY) (WEST TO LB-FELT-LANE)
 (EAST TO LX-DRYSLIP)
 (SW TO LX-PLAIN)>

<OBJECT LX-CANVAS-PROP (IN LX-CANVAS) (DESC "Sturmladen")
 (SYNONYM SHUTTER CANVAS WINDOW STURMLADEN) (ADJECTIVE STORM)
 (FLAGS NDESCBIT) (ACTION LX-CANVAS-PROP-F)>

<ROOM LX-QUERY (IN ROOMS) (DESC "Telefonzelle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein gewöhnliches schwarzes Telefon hängt unter einer übergroßen Tafel. Ein cremefarbener Anfragezettel ist mit einer Kordel daran befestigt. Im Süden liegt der Schutzraum Reliance, im Osten der zweite Teeraum und im Nordosten der überdachte Dachvorsprung.")
 (SOUTH TO LX-CANVAS)
 (EAST TO LX-KETTLE)
 (NE TO LX-WALKFAST)>

<OBJECT LX-QUERY-PROP (IN LX-QUERY) (DESC "Anfragezettel")
 (SYNONYM TICKET INQUIRY CALLER ANFRAGEZETTEL) (ADJECTIVE INQUIRY)
 (FLAGS NDESCBIT READBIT) (ACTION LX-QUERY-PROP-F)>

<ROOM LX-KETTLE (IN ROOMS) (DESC "Zweiter Teeraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier klingt das Dach wie loses Papier. Eine Teetheke aus Blech hat sieben Dellen und keine Kassenschublade. Im Westen liegt die Telefonzelle, im Norden die Sitzgalerie.")
 (WEST TO LX-QUERY)
 (NORTH TO LX-PAD)>

<OBJECT LX-KETTLE-PROP (IN LX-KETTLE) (DESC "Teetheke")
 (SYNONYM COUNTER TIN TEA TEETHEKE) (ADJECTIVE TEA)
 (FLAGS NDESCBIT) (ACTION LX-KETTLE-PROP-F)>

<ROOM LX-PAD (IN ROOMS) (DESC "Sitzgalerie") (FLAGS RLANDBIT ONBIT)
 (LDESC "Um die tief eingelassenen Schraubenköpfe blättert die Farbe ab. Auf dem breitesten Stuhl ist ein fleckiges Sitzkissen festgenäht. Im Süden liegt der zweite Teeraum, im Osten die Botentreppe.")
 (SOUTH TO LX-KETTLE)
 (EAST TO LX-WICKETS)>

<OBJECT LX-PAD-PROP (IN LX-PAD) (DESC "Sitzkissen")
 (SYNONYM PAD SEAT CUSHION SITZKISSEN) (ADJECTIVE SEAT)
 (FLAGS NDESCBIT) (ACTION LX-PAD-PROP-F)>

<ROOM LX-WICKETS (IN ROOMS) (DESC "Botentreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine lange Treppe führt zu einem Absatz, auf dem nur eine Person Platz hat. Ein Botenhaken ragt auf der Seite heraus, die man beim Hinabgehen erreichen kann. Im Westen liegt die Sitzgalerie, im Süden der Tuchraum und im Südwesten die Belegnische.")
 (WEST TO LX-PAD)
 (SOUTH TO LX-WASH)
 (SW TO LX-DESKAPRON)>

<OBJECT LX-WICKETS-PROP (IN LX-WICKETS) (DESC "Botenhaken")
 (SYNONYM HOOK PEG ERRAND BOTENHAKEN) (ADJECTIVE ERRAND)
 (FLAGS NDESCBIT) (ACTION LX-WICKETS-PROP-F)>

<ROOM LX-WASH (IN ROOMS) (DESC "Tuchraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Nasse Tücher liegen flach über einer schmalen Heizung. Ein Gestell für saubere Tücher sieht aus wie ein Handtuchhalter im Krankenhaus. Im Norden liegt die Botentreppe, im Osten das Umschlagregal und im Süden die Oberseite des Gestells.")
 (NORTH TO LX-WICKETS)
 (EAST TO LX-ENVELOPE)
 (SOUTH TO LX-SOAK)>

<OBJECT LX-WASH-PROP (IN LX-WASH) (DESC "Tuchgestell")
 (SYNONYM RACK RAG TOWEL TUCHGESTELL) (ADJECTIVE RAG)
 (FLAGS NDESCBIT) (ACTION LX-WASH-PROP-F)>

<ROOM LX-ENVELOPE (IN ROOMS) (DESC "Umschlagregal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Aus dem Regal ragen Nagelköpfe, an denen früher Mappen hingen. Ein versiegelter Umschlag wurde hinter den letzten Nagel geschoben. Im Westen liegt der Tuchraum, im Süden das Hörerprotokoll.")
 (WEST TO LX-WASH)
 (SOUTH TO LX-WITNESSLIST)>

<OBJECT LX-ENVELOPE-PROP (IN LX-ENVELOPE) (DESC "versiegelter Umschlag")
 (SYNONYM ENVELOPE LETTER SEAL UMSCHLAG) (ADJECTIVE SEALED)
 (FLAGS NDESCBIT) (ACTION LX-ENVELOPE-PROP-F)>

<ROOM LX-WITNESSLIST (IN ROOMS) (DESC "Hörerprotokoll") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier steht ein Hocker statt eines Stuhls. Ein Hörerprotokoll aus Papier liegt bei einem Datum aufgeschlagen, dessen Seite von vielen Fingern abgenutzt ist. Im Norden liegt das Umschlagregal, im Westen die Dachwartungstreppe.")
 (NORTH TO LX-ENVELOPE)
 (WEST TO LX-RISER IF LX-RISER-OPEN ELSE "Der Verschluss der Dachwartung hält die schmale Treppe noch versperrt.")>

<OBJECT LX-WITNESSLIST-PROP (IN LX-WITNESSLIST) (DESC "Hörerprotokoll")
 (SYNONYM LOG PUBLIC LIST HÖRERPROTOKOLL HOERERPROTOKOLL) (ADJECTIVE LISTENER)
 (FLAGS NDESCBIT READBIT) (ACTION LX-WITNESSLIST-PROP-F)>

;"Weather and service ledges"

<ROOM LX-WALKFAST (IN ROOMS) (DESC "Überdachter Dachvorsprung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter dem zitternden Dachvorsprung ist eine Regenklampe mit Blei umwickelt. Im Süden liegt die Antennenplattform, im Osten das Rinnendach, im Westen die Zeugenabhöre und im Südwesten die Telefonzelle. Im Norden führt die Tropftreppe hinab.")
 (SOUTH TO LB-PLATFORM)
 (EAST TO LX-ICECHUTE)
 (WEST TO LX-ECHOPORT)
 (SW TO LX-QUERY)
 (NORTH TO LB-DRIP-STAIR)>

<OBJECT LX-WALKFAST-PROP (IN LX-WALKFAST) (DESC "Regenklampe")
 (SYNONYM CLEAT LEAD HOOK REGENKLAMPE) (ADJECTIVE RAIN)
 (FLAGS NDESCBIT) (ACTION LX-WALKFAST-PROP-F)>

<ROOM LX-ICECHUTE (IN ROOMS) (DESC "Rinnendach") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Wind treibt den Regen über die Rinne hinweg, statt hinein. Unter dem Ende des Rohres ist ein Regenbecher festgebunden. Im Westen liegt der überdachte Dachvorsprung, im Norden der Windschutz und im Nordosten der Zusatzlampenschrank.")
 (WEST TO LX-WALKFAST)
 (NORTH TO LX-LATTICE)
 (NE TO LX-LEVER)>

<OBJECT LX-ICECHUTE-PROP (IN LX-ICECHUTE) (DESC "Regenbecher")
 (SYNONYM CUP WATER GAUGE REGENBECHER) (ADJECTIVE RAIN)
 (FLAGS NDESCBIT READBIT) (ACTION LX-ICECHUTE-PROP-F)>

<ROOM LX-LATTICE (IN ROOMS) (DESC "Windschutz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Bei Böen bewegt sich der Schirm wie eine starre Fläche. Den alten Windstreifen aus Baumwolle auf seiner Innenseite kannst du berühren, ohne nass zu werden. Im Süden liegt das Rinnendach, im Osten der Antennenanker und im Norden der untere Ausguck.")
 (SOUTH TO LX-ICECHUTE)
 (EAST TO LX-CONDOR)
 (NORTH TO LB-LOW-SIGHT)>

<OBJECT LX-LATTICE-PROP (IN LX-LATTICE) (DESC "Windstreifen")
 (SYNONYM STRIP COTTON RIBBON WINDSTREIFEN) (ADJECTIVE WIND)
 (FLAGS NDESCBIT) (ACTION LX-LATTICE-PROP-F)>

<ROOM LX-CONDOR (IN ROOMS) (DESC "Antennenanker") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jenseits des obersten Kabels ist der Himmel ein wenig heller. Eine gespaltene Ankerhülse vibriert am Ende der Leitung. Im Westen liegt der Windschutz, im Süden der Zusatzlampenschrank und im Nordosten der Messsteg.")
 (WEST TO LX-LATTICE)
 (SOUTH TO LX-LEVER)
 (NE TO LB-GAUGE-WALK)>

<OBJECT LX-CONDOR-PROP (IN LX-CONDOR) (DESC "Ankerhülse")
 (SYNONYM SLEEVE ANCHOR FERRULE ANKERHÜLSE ANKERHUELSE) (ADJECTIVE ANCHOR)
 (FLAGS NDESCBIT) (ACTION LX-CONDOR-PROP-F)>

<ROOM LX-LEVER (IN ROOMS) (DESC "Zusatzlampenschrank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein gelber Schrank enthält Glasreflektoren und eine Signalblende. Der Antennenanker liegt im Norden, der Schiefersteg im Osten, die Postwinde im Westen und das Rinnendach im Südwesten.")
 (NORTH TO LX-CONDOR)
 (EAST TO LX-RAINRAIL)
 (WEST TO LX-RAINCHECK)
 (SW TO LX-ICECHUTE)>

<OBJECT LX-LEVER-PROP (IN LX-LEVER) (DESC "Signalblende")
 (SYNONYM GATE SIGNAL ARM SIGNALBLENDE) (ADJECTIVE FLASH)
 (FLAGS NDESCBIT) (ACTION LX-LEVER-PROP-F)>

<ROOM LX-RAINRAIL (IN ROOMS) (DESC "Schiefersteg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wasser läuft zum Rand. Eine Schieferlasche über dem Geländer trägt einen alten, mit Kupferdraht geflickten Bruch. Im Westen liegt der Zusatzlampenschrank, im Süden die Dachwartungstreppe.")
 (WEST TO LX-LEVER)
 (SOUTH TO LX-RISER)>

<OBJECT LX-RAINRAIL-PROP (IN LX-RAINRAIL) (DESC "Schieferlasche")
 (SYNONYM TIE SLATE WIRE SCHIEFERLASCHE) (ADJECTIVE SLATE)
 (FLAGS NDESCBIT) (ACTION LX-RAINRAIL-PROP-F)>

<ROOM LX-RISER (IN ROOMS) (DESC "Dachwartungstreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Um einen Wartungsverschluss riecht abgeplatzte Farbe beißend. Der Schiefersteg führt nach Norden, am Gestell vorbei nach Westen. Im Osten liegt das Hörerprotokoll.")
 (NORTH TO LX-RAINRAIL)
 (WEST TO LX-SOAK)
 (EAST TO LX-WITNESSLIST IF LX-RISER-OPEN ELSE "Der Verschluss der Dachwartung hält die schmale Treppe noch versperrt.")>

<OBJECT LX-RISER-PROP (IN LX-RISER) (DESC "Wartungsverschluss")
 (SYNONYM CATCH SERVICE LATCH WARTUNGSVERSCHLUSS) (ADJECTIVE SERVICE)
 (FLAGS NDESCBIT) (ACTION LX-RISER-PROP-F)>

<ROOM LX-SOAK (IN ROOMS) (DESC "Oberseite des Gestells") (FLAGS RLANDBIT ONBIT)
 (LDESC "Nasse Bretter zwischen geteerten Abschnitten sind an den Enden aufgefasert. Ein Isolierklotz hängt an zwei Haken. Im Osten liegt die Dachwartungstreppe, im Norden der Tuchraum und im Süden der Zeugenstuhl.")
 (EAST TO LX-RISER)
 (NORTH TO LX-WASH)
 (SOUTH TO LX-LIFTBENCH)>

<OBJECT LX-SOAK-PROP (IN LX-SOAK) (DESC "Isolierklotz")
 (SYNONYM BLOCK INSULATOR WOOD ISOLIERKLOTZ) (ADJECTIVE INSULATION)
 (FLAGS NDESCBIT) (ACTION LX-SOAK-PROP-F)>

;"Holding the record"

<OBJECT LX-SPINE-PROP (IN LX-SPINE) (DESC "Aktenrücken")
 (SYNONYM SPINE FILE BINDER AKTENRÜCKEN AKTENRUECKEN) (ADJECTIVE FILE)
 (FLAGS NDESCBIT READBIT) (ACTION LX-SPINE-PROP-F)>

<OBJECT LX-TAGSTAMP-PROP (IN LX-TAGSTAMP) (DESC "Berichtsstempel")
 (SYNONYM STAMP SCALE STEMPEL BERICHTSSTEMPEL) (ADJECTIVE REPORT)
 (FLAGS NDESCBIT) (ACTION LX-TAGSTAMP-PROP-F)>

<OBJECT LX-LIFTBENCH-PROP (IN LX-LIFTBENCH) (DESC "Handlauf")
 (SYNONYM HANDRAIL RAIL ARM HANDLAUF) (ADJECTIVE FOLDED)
 (FLAGS NDESCBIT) (ACTION LX-LIFTBENCH-PROP-F)>

<OBJECT LX-ROPECROSS-PROP (IN LX-ROPECROSS) (DESC "Beweisschnur")
 (SYNONYM CORD PROOF THREAD BEWEISSCHNUR) (ADJECTIVE PROOF)
 (FLAGS NDESCBIT) (ACTION LX-ROPECROSS-PROP-F)>

<OBJECT LX-BOXSLOT-PROP (IN LX-BOXSLOT) (DESC "Siegelkasten")
 (SYNONYM BOX SEAL CONTAINER SIEGELKASTEN) (ADJECTIVE SEAL)
 (FLAGS NDESCBIT) (ACTION LX-BOXSLOT-PROP-F)>

<OBJECT LX-SLAT-PROP (IN LX-SLAT) (DESC "Aussagekarte")
 (SYNONYM CARD STATEMENT OATH AUSSAGEKARTE) (ADJECTIVE STATEMENT)
 (FLAGS NDESCBIT READBIT) (ACTION LX-SLAT-PROP-F)>

<OBJECT LX-COLDWALK-PROP (IN LX-COLDWALK) (DESC "Schallschutz")
 (SYNONYM SHIELD ACOUSTIC LINING SCHALLSCHUTZ) (ADJECTIVE ACOUSTIC)
 (FLAGS NDESCBIT) (ACTION LX-COLDWALK-PROP-F)>

<OBJECT LX-RAINCHECK-PROP (IN LX-RAINCHECK) (DESC "Handwinde")
 (SYNONYM CAPSTAN WINCH CRANK HANDWINDE) (ADJECTIVE HAND)
 (FLAGS NDESCBIT) (ACTION LX-RAINCHECK-PROP-F)>

;"Return-line proving bench"
<OBJECT LB-JOB-BOARD (IN LB-DRIP-STAIR) (DESC "Arbeitstafel")
 (SYNONYM BOARD JOBS INSTRUCTIONS NOTICE ARBEITSTAFEL) (ADJECTIVE JOB WOODEN)
 (FLAGS NDESCBIT READBIT) (ACTION LB-JOB-BOARD-F)>

<OBJECT LB-PIKE (IN LB-RETURN-BENCH) (DESC "Agnes Pike")
 (SYNONYM PIKE AGNES FITTER WOMAN) (ADJECTIVE AGNES STATION)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT)
 (INTERACTIONS "TELL:LB-PROVING-CRANK,LB-BROADCAST") (ACTION LB-PIKE-F)>
<OBJECT LB-PROVING-CRANK (IN LB-RETURN-BENCH) (DESC "Federkurbel")
 (SYNONYM CRANK TIMER HANDLE FEDERKURBEL KURBEL) (ADJECTIVE SPRING PROVING)
 (FLAGS NDESCBIT) (INTERACTIONS "TURN") (ACTION LB-PROVING-CRANK-F)>

<OBJECT LB-RETURN-CUTOUT (IN LB-CUTOUT-CUPBOARD) (DESC "Trennhebel")
 (SYNONYM LEVER CUTOUT SWITCH CONTACT TRENNHEBEL) (ADJECTIVE WOODEN RETURN TEST)
 (FLAGS NDESCBIT) (INTERACTIONS "OPEN;CLOSE") (ACTION LB-RETURN-CUTOUT-F)>

<OBJECT LB-PROOF-BELLS (IN LB-RECEIVER-HOOD) (DESC "Prüfglocken")
 (SYNONYM BELLS BELL TERMINALS GONG PRÜFGLOCKEN PRUEFGLOCKEN GLOCKEN) (ADJECTIVE BRASS TEST RETURN)
 (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "LISTEN") (ACTION LB-PROOF-BELLS-F)>
<OBJECT LB-PROOF-STRIP (IN LB-RECEIVER-HOOD) (DESC "Papierstreifen")
 (SYNONYM STRIP PAPER TRACE MARKS RECORD PAPIERSTREIFEN) (ADJECTIVE PAPER PROOF TEST)
 (FLAGS NDESCBIT READBIT) (ACTION LB-PROOF-STRIP-F)>

;"Roof sightlines: one signal lamp and what rain does to it."

<OBJECT LB-LOW-SLOT (IN LB-LOW-SIGHT) (DESC "Sichtschlitz")
 (SYNONYM SLOT WINDOW SLIT APERTURE SICHTSCHLITZ) (ADJECTIVE BRASS LOW SIGHT)
 (FLAGS NDESCBIT) (ACTION LB-LOW-SLOT-F)>

<OBJECT LB-FEN (IN LB-WATCH-RECESS) (DESC "Mabel Fen")
 (SYNONYM FEN MABEL WATCHER WOMAN) (ADJECTIVE MABEL ROOF)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT)
 (INTERACTIONS "TELL:LB-MARKER-TOPIC,LB-WATCH-SHEET") (ACTION LB-FEN-F)>
<OBJECT LB-WATCH-SHEET (IN LB-WATCH-RECESS) (DESC "Wachblatt")
 (SYNONYM SHEET PAPER REPORT FORM BOX WACHBLATT) (ADJECTIVE WATCH PENCIL)
 (FLAGS NDESCBIT READBIT) (ACTION LB-WATCH-SHEET-F)>

<OBJECT LB-SCUPPER (IN LB-SCUPPER-STAGE) (DESC "Ablaufrad")
 (SYNONYM WHEEL SCUPPER DRAIN SLUICE GRATE ABLAUFRAD) (ADJECTIVE SCUPPER DRAIN IRON)
 (FLAGS NDESCBIT) (INTERACTIONS "OPEN;CLOSE") (ACTION LB-SCUPPER-F)>

<OBJECT LB-HIGH-FRAME (IN LB-HIGH-SIGHT) (DESC "Visierrahmen")
 (SYNONYM FRAME WINDOW SLOT SIGHT VISIERRAHMEN) (ADJECTIVE HIGH IRON SIGHT)
 (FLAGS NDESCBIT) (ACTION LB-HIGH-FRAME-F)>

<OBJECT LB-ROOF-HOOD (IN LB-MARKER-LOFT) (DESC "Lampenhaube")
 (SYNONYM HOOD LAMP MASK SHADE SHUTTER LAMPENHAUBE) (ADJECTIVE SLATE LAMP ROOF)
 (FLAGS NDESCBIT OPENBIT) (INTERACTIONS "OPEN;CLOSE") (ACTION LB-ROOF-HOOD-F)>

<OBJECT LB-BEAM-GAUGE (IN LB-GAUGE-WALK) (DESC "Lichtmessblende")
 (SYNONYM GAUGE BOARD GRID CHALK SQUARE LICHTMESSBLENDE) (ADJECTIVE BEAM CHALKED)
 (FLAGS NDESCBIT READBIT) (ACTION LB-BEAM-GAUGE-F)>

;"Shore crew fixtures and people."

<OBJECT LB-GEAR-ROSTER (IN LB-OIL-STEPS) (DESC "Ausrüstungsliste")
 (SYNONYM ROSTER LIST ROLL GEAR AUSRÜSTUNGSLISTE AUSRUESTUNGSLISTE) (ADJECTIVE WORK GEAR)
 (FLAGS NDESCBIT READBIT) (ACTION LB-GEAR-ROSTER-F)>

<OBJECT LB-COAT-PEG (IN LB-PEG-PORCH) (DESC "Messinghaken")
 (SYNONYM PEG HOOK BRACKET MESSINGHAKEN) (ADJECTIVE BRASS SHORT LOW)
 (FLAGS NDESCBIT) (ACTION LB-COAT-PEG-F)>

<OBJECT LB-OILSKIN (IN LB-PEG-PORCH) (DESC "gelbes Ölzeug")
 (SYNONYM OILSKIN COAT JACKET CUFF PATCH ÖLZEUG OELZEUG REGENMANTEL) (ADJECTIVE YELLOW SALTED SPLIT RAIN)
 (FLAGS TAKEBIT) (SIZE 1)
 (FDESC "Ein gelbes Ölzeug hängt am Kragen am niedrigen Haken.")
 (LDESC "Ein gelbes Ölzeug liegt hier.")
 (INTERACTIONS "SHOW:LB-ELLEN,LB-NOLL;GIVE:LB-ELLEN,LB-NOLL;USE-WITH:LB-SALT-BRUSH")
 (ACTION LB-OILSKIN-F)>

<OBJECT LB-SALT-BRUSH (IN LB-SALT-STORE) (DESC "Rosshaarbürste")
 (SYNONYM BRUSH BRISTLES HORSEHAIR ROSSHAARBÜRSTE ROSSHAARBUERSTE BÜRSTE BUERSTE) (ADJECTIVE SALT HORSEHAIR SOFT)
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
 (SYNONYM BLOCK WOOD REST ANVIL NAHTBLOCK) (ADJECTIVE SEAM OAK)
 (FLAGS NDESCBIT) (ACTION LB-SEAM-BLOCK-F)>

<OBJECT LB-NOLL (IN LB-ISSUE-LANDING) (DESC "Hugh Noll")
 (SYNONYM NOLL HUGH MESSENGER RUNNER MAN) (ADJECTIVE HUGH SHORE)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT)
 (INTERACTIONS "TELL:LB-COAT-TOPIC;SHOW:LB-OILSKIN;GIVE:LB-OILSKIN")
 (ACTION LB-NOLL-F)>

<OBJECT LB-ISSUE-RACK (IN LB-ISSUE-LANDING) (DESC "Ausgabegestell")
 (SYNONYM RACK STAND ISSUE AUSGABEGESTELL) (ADJECTIVE ISSUE WOODEN)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (ACTION LB-ISSUE-RACK-F)>

<OBJECT LB-WEATHER-STRAP (IN LB-STORM-BENCH) (DESC "geölter Lederriemen")
 (SYNONYM STRAP SAMPLE LEATHER LEDERRIEMEN) (ADJECTIVE OILED TEST WEATHER)
 (FLAGS NDESCBIT) (ACTION LB-WEATHER-STRAP-F)>

;"Storm warehouse fixtures and tools."

<OBJECT LB-SORTING-TALLY (IN LB-SORTING-BAY) (DESC "Kreiderechnung")
 (SYNONYM TAFEL RECHNUNG ZAHL KREIDE TALLY CHALK MARK CRATE) (ADJECTIVE CHALK SORTING HIGH)
 (FLAGS NDESCBIT READBIT) (ACTION LB-SORTING-TALLY-F)>

<OBJECT LB-RUNNEL-PROP (IN LB-RUNNEL-LIP) (DESC "Weißer Rinnenkanal")
 (SYNONYM KANAL RINNE WASSER BACH RUNNEL CHANNEL STREAM WATER MOUTH) (ADJECTIVE WHITE FAST RAIN)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (CONTFCN LB-RUNNEL-CONT) (ACTION LB-RUNNEL-PROP-F)>

<OBJECT LB-DRIFT-BOARD (IN LB-RUNNEL-LIP) (DESC "Drifttablett")
 (SYNONYM BRETT TAFEL SCHWIMMER BOARD PLANK FLOAT PANEL GANGBOARD) (ADJECTIVE CORK STRIPED RED LANDING)
 (FLAGS TAKEBIT) (SIZE 2)
 (FDESC "Ein roter Streifen auf einem fetten Korkbrett durchschneidet die blasse Wasserlinie, das Ende ist immer noch in Reichweite.")
 (LDESC "Ein Brett mit einem roten Streifen liegt hier.")
 (INTERACTIONS "PUT:LB-NEAR-SILL,LB-FAR-SILL;USE-WITH:LB-REACH-HOOK")
 (ACTION LB-DRIFT-BOARD-F)>

<OBJECT LB-REACH-HOOK (IN LB-TOOL-PEG) (DESC "Langreifhaken")
 (SYNONYM HAKEN STANGE HOOK POLE GAFF STAVE TOOL) (ADJECTIVE LONG REACH WOODEN)
 (FLAGS TAKEBIT TOOLBIT) (SIZE 1)
 (FDESC "Ein Langreifhaken hängt am Nagel.") (LDESC "Ein Langreifhaken liegt hier.")
 (INTERACTIONS "USE-ON:LB-DRIFT-BOARD") (ACTION LB-REACH-HOOK-F)>

<OBJECT LB-NEAR-SILL (IN LB-NEAR-SOCKET) (DESC "Nahe Steckdose")
 (SYNONYM FASSUNG STECKDOSE SOCKET SILL GAP CUT GROOVE) (ADJECTIVE NEAR RED STONE CROSSING)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (INTERACTIONS "PUT:LB-DRIFT-BOARD") (ACTION LB-SILL-F)>

<OBJECT LB-STAIR-RAIL (IN LB-STORE-STAIRS) (DESC "Lagertreppenschiene")
 (SYNONYM RAIL RAILING HANDSPAN) (ADJECTIVE STAIR STORE CARVED)
 (FLAGS NDESCBIT) (ACTION LB-STAIR-RAIL-F)>

<OBJECT LB-FAR-SILL (IN LB-FAR-SOCKET) (DESC "Ferne Steckdose")
 (SYNONYM FASSUNG STECKDOSE SOCKET SILL GAP CUT GROOVE) (ADJECTIVE FAR RED STONE CROSSING)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT SEARCHBIT) (CAPACITY 8)
 (INTERACTIONS "PUT:LB-DRIFT-BOARD") (ACTION LB-SILL-F)>

<OBJECT LB-DRAIN-STRAINER (IN LB-STRAINER-LANDING) (DESC "Klapprahmen")
 (SYNONYM RAHMEN SIEB GITTER RIEGEL STRAINER GRATING GRILLE BARS WEIGHT) (ADJECTIVE HINGED IRON DRAIN)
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
 (SYNONYM PACKANLEITUNG ANLEITUNG PACKSTUNDEN LESSON INSTRUCTIONS TICKET SIGN) (ADJECTIVE PACKING)
 (FLAGS READBIT NDESCBIT) (ACTION LB-PACKING-LESSON-F)>

<OBJECT LB-RELIEF-SHELF (IN LB-PARCEL-STORE) (DESC "niedriges Regal")
 (SYNONYM SHELF RACK) (ADJECTIVE LOW WOODEN) (CAPACITY 15)
 (FLAGS CONTBIT OPENBIT SURFACEBIT) (DESCFCN LB-RELIEF-SHELF-F) (ACTION LB-RELIEF-SHELF-F)>
<OBJECT LB-WOOL-PARCEL (IN LB-RELIEF-SHELF) (DESC "Wollpaket")
 (SYNONYM PAKET WOLLPAKET BÜNDEL PARCEL BUNDLE BLANKET WOOL) (ADJECTIVE WOOL)
 (SIZE 2) (CAPACITY 4)
 (FLAGS TAKEBIT CONTBIT OPENBIT SEARCHBIT) (ACTION LB-WOOL-PARCEL-F)>
<OBJECT LB-NAME-STRIP (IN LB-WOOL-PARCEL) (DESC "besticktes Band")
 (SYNONYM STREIFEN NAMENSTREIFEN BAND STRIP LABEL EMBROIDERY CLOTH) (ADJECTIVE RED EMBROIDERED)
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
