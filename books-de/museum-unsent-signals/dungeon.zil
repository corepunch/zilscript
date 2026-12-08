;"Rooms, objects, and exits for the museum."

<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT LAND>

<GLOBAL SCORE-MAX 60>
<GLOBAL RANKINGS
    <LTABLE "Museumsbesucher"
         "Ausstellungsbesucher"
         "Kurator"
         "Signalwart"
         "Letzte Nachtwache">>

<ROOM ADMISSIONS (SOUTH TO MS-NIGHT-ENTRANCE) (UP TO MS-REGISTER-LANDING) (IN ROOMS) (GLOBAL RELAY) (DESC "Empfang") (FLAGS RLANDBIT ONBIT)
 (EAST TO DEAD-LETTERS) (WEST TO QUIET-HALL) (NORTH TO SIGNAL-BOOTH)
 (LDESC "Das letzte Licht fällt auf den Kassenschalter und die Messingtafel. Im Osten liegt der Toter Briefkasten, im Westen der Saal der Stille und im Norden die Signalkabine. Der Nachteingang liegt südlich. Der Registervorplatz ist oben.")>
<ROOM DEAD-LETTERS (NORTH TO MS-WORKERS-GATE) (EAST TO MS-ACCESSION-WALK) (IN ROOMS) (GLOBAL RELAY) (DESC "Toter Briefkasten") (FLAGS RLANDBIT ONBIT)
 (WEST TO ADMISSIONS)
 (LDESC "Die dunklen Vitrinen werfen dein Spiegelbild zurück. Dazwischen steht eine Prüflupe. Im Westen liegt der Empfang, im Osten der Zugangspfad und im Norden das Personaltor.")>
<ROOM QUIET-HALL (WEST TO MS-NIGHT-STAIR) (NORTH TO MS-DOME-FOOT) (IN ROOMS) (GLOBAL RELAY) (DESC "Saal der Stille") (FLAGS RLANDBIT ONBIT)
 (EAST TO ADMISSIONS) (DOWN TO MS-GRILLE-LANDING)
 (LDESC "Im Saal der Stille schluckt der Teppich deine Schritte. Eine Holzbank steht vor einem Schaltplan. Im Osten liegt der Empfang, im Norden der Kuppelfuß und im Westen die Nachttreppe. Flache Stufen führen zum Gitterabsatz hinunter.")>
<ROOM SIGNAL-BOOTH (IN ROOMS) (GLOBAL RELAY) (DESC "Signalkabine") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO ADMISSIONS)
 (LDESC "Unter der verglasten Kabine summt das Relais. Auf dem Pult liegen die Abspielmulde und die Abhörtaste über zwei Sendetasten. Der Gang führt nach Süden zum Empfang zurück.")>

<OBJECT MUSEUM-PLAQUE (IN ADMISSIONS) (DESC "Messingtafel") (SYNONYM PLAQUE NOTE STRIP PAPER LETTERS RULE MESSINGTAFEL TAFEL REGEL) (ADJECTIVE MUSEUM BRASS RAISED CARETAKER)
 (FLAGS NDESCBIT) (ACTION MUSEUM-PLAQUE-F)>

<OBJECT RETURN-LENS (IN DEAD-LETTERS) (DESC "Prüflupe") (SYNONYM LENS COLLAR RIM SCRATCHES PRÜFLUPE PRUEFLUPE LUPE LINSE) (ADJECTIVE INSPECTION BRASS ROUND FINE)
 (FLAGS NDESCBIT) (ACTION RETURN-LENS-F)>

<OBJECT MESSAGE-SPOOL (IN DEAD-LETTERS) (DESC "Holzspule") (SYNONYM SPOOL TAG REEL TAPE CUTS CUT MARKS MARK EDGE HOLZSPULE SPULE TONBAND) (ADJECTIVE WOODEN PAPER RECORDING)
 (FLAGS TAKEBIT) (FDESC "Neben der Prüflupe liegt eine Holzspule.")
 (LDESC "Hier liegt die Holzspule.") (ACTION MESSAGE-SPOOL-F)>

<OBJECT HALL-BENCH (IN QUIET-HALL) (DESC "Holzbank") (SYNONYM BENCH SEAT HOLLOWS HOLZBANK BANK) (ADJECTIVE HALL STRAIGHT PLAIN SHALLOW WOODEN)
 (FLAGS NDESCBIT) (ACTION HALL-BENCH-F)>

<OBJECT SERVICE-DIAGRAM (IN QUIET-HALL) (DESC "Schaltplan") (SYNONYM DIAGRAM LINES LINE WEB SCHALTPLAN PLAN) (ADJECTIVE SERVICE THICK THIN)
 (FLAGS NDESCBIT) (ACTION SERVICE-DIAGRAM-F)>

<OBJECT READING-BASIN (IN SIGNAL-BOOTH) (DESC "Abspielmulde") (SYNONYM BASIN SPOOLS ABSPIELMULDE MULDE) (ADJECTIVE READING)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (CAPACITY 15) (ACTION READING-BASIN-F)>

<OBJECT AUDITION-STUD (IN SIGNAL-BOOTH) (DESC "Abhörtaste") (SYNONYM STUD BUTTON SPEAKER ABHÖRTASTE ABHOERTASTE ABHÖRKNOPF) (ADJECTIVE AUDITION ROUND BRASS)
 (FLAGS NDESCBIT) (ACTION AUDITION-STUD-F)>

<OBJECT RETURN-KEY (IN SIGNAL-BOOTH) (DESC "Antworttaste") (SYNONYM KEY ANTWORTTASTE RÜCKTASTE) (ADJECTIVE RETURN LEFT)
 (FLAGS NDESCBIT) (ACTION RETURN-KEY-F)>

<OBJECT MEMORIAL-KEY (IN SIGNAL-BOOTH) (DESC "Gedenktaste") (SYNONYM KEY GEDENKTASTE) (ADJECTIVE MEMORIAL RIGHT)
 (FLAGS NDESCBIT) (ACTION MEMORIAL-KEY-F)>

<OBJECT TICKET-COUNTER (IN ADMISSIONS) (DESC "Kassenschalter") (SYNONYM COUNTER TICKETS TICKET STACK TILL STAMP INK VARNISH KASSENSCHALTER SCHALTER KASSE) (ADJECTIVE TICKET WOODEN TOP)
 (FLAGS NDESCBIT READBIT) (ACTION TICKET-COUNTER-F)>

<OBJECT GLASS-CASES (IN DEAD-LETTERS) (DESC "Glasvitrinen") (SYNONYM CASES CASE EXHIBITS MESSAGES MESSAGE GLASS CARD CARDS CYLINDER RECORDINGS GLASVITRINEN VITRINEN VITRINE GLAS) (ADJECTIVE GLASS WAX CATALOGUE EMPTY)
 (FLAGS NDESCBIT PLURALBIT) (ACTION GLASS-CASES-F)>

<OBJECT RELAY (IN LOCAL-GLOBALS) (DESC "Relais") (SYNONYM RELAY HUM DOME CABLES CABLE WIRES RELAIS KABEL SUMMEN) (ADJECTIVE OLD)
 (FLAGS NDESCBIT) (ACTION RELAY-F)>

<OBJECT LOBBY (IN ADMISSIONS) (DESC "Eingang") (SYNONYM LOBBY ADMISSIONS LIGHTS DOORWAY CORRIDOR MUSEUM FLOOR DOOR EINGANG TÜR TAGESLICHT) (ADJECTIVE ADMISSIONS SHORT)
 (FLAGS NDESCBIT) (ACTION LOBBY-F)>

<OBJECT GALLERY (IN DEAD-LETTERS) (DESC "Ausstellung") (SYNONYM GALLERY ROOM DOORWAY LETTERS FLOOR AUSSTELLUNG) (ADJECTIVE DEAD DIM LONG)
 (FLAGS NDESCBIT) (ACTION GALLERY-F)>

<OBJECT QUIET-ROOM (IN QUIET-HALL) (DESC "Teppichsaal") (SYNONYM HALL ROOM CARPET WALL HUSH FOOTSTEPS TEPPICHSAAL TEPPICH WAND) (ADJECTIVE QUIET THICK FAR)
 (FLAGS NDESCBIT) (ACTION QUIET-ROOM-F)>

<OBJECT BOOTH (IN SIGNAL-BOOTH) (DESC "Sendepult") (SYNONYM BOOTH ROOM GLASS DESK CORRIDOR KEYS SENDEPULT PULT KABINE) (ADJECTIVE SIGNAL SMALL SENDING)
 (FLAGS NDESCBIT) (ACTION BOOTH-F)>

<OBJECT ADDRESS-INDICATOR (IN SIGNAL-BOOTH) (DESC "Zielanzeige") (SYNONYM INDICATOR COUNTER DISPLAY ZIELANZEIGE ANZEIGE) (ADJECTIVE ADDRESS SMALL)
 (FLAGS NDESCBIT) (ACTION ADDRESS-INDICATOR-F)>

;"Return registry."


<ROOM MS-REGISTER-LANDING (IN ROOMS) (DESC "Registervorplatz") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-INSPECTORS-BENCH)  (SOUTH TO MS-SEAL-BOOTH)  (DOWN TO ADMISSIONS)
 (LDESC "Auf dem Registervorplatz ist das Gestell fast leer; ein Gewicht drückt noch auf es herunter. Die Inspektionsbank liegt im Osten, die Siegelkabine im Süden. Der Empfang ist unten.")>

<OBJECT MS-REGISTER-RACK (IN MS-REGISTER-LANDING) (DESC "Registergestell") (SYNONYM RACK REGISTERGESTELL GESTELL) (ADJECTIVE REGISTER)
 (FLAGS NDESCBIT) (ACTION MS-REGISTER-RACK-F)>

<ROOM MS-INSPECTORS-BENCH (IN ROOMS) (DESC "Inspektionsbank") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-REGISTER-LANDING)  (EAST TO MS-REGISTRY-CAGE)  (SOUTH TO MS-LEAD-LOCKER)
 (LDESC "Auf der Bank liegt genau ein Übungssiegel, auffällig größer als jedes echte. Der Registervorplatz liegt im Westen, der Registrierungskäfig im Osten. Der Bleischrank liegt im Süden.")>

<OBJECT MS-DUMMY-SEAL (IN MS-INSPECTORS-BENCH) (DESC "Übungssiegel") (SYNONYM SEAL ÜBUNGSSIEGEL UEBUNGSSIEGEL SIEGEL) (ADJECTIVE DUMMY)
 (FLAGS NDESCBIT) (ACTION MS-DUMMY-SEAL-F)>

<ROOM MS-REGISTRY-CAGE (IN ROOMS) (DESC "Registrierungskäfig") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-INSPECTORS-BENCH)  (EAST TO MS-WINDING-GALLERY)  (SOUTH TO MS-CIRCUIT-BAY)
 (LDESC "Zwischen dir und einer Zeichnung der alten Adressschränke ist ein Klappgitter stehengeblieben. Die Inspektionsbank liegt im Westen, die Wickelgalerie im Osten. Die Kreisbucht liegt im Süden.")>

<OBJECT MS-HINGED-GRILLE (IN MS-REGISTRY-CAGE) (DESC "Klappgitter") (SYNONYM GRILLE KLAPPGITTER GITTER) (ADJECTIVE HINGED)
 (FLAGS NDESCBIT DOORBIT) (ACTION MS-HINGED-GRILLE-F)>

<ROOM MS-WINDING-GALLERY (IN ROOMS) (DESC "Wickelgalerie") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-REGISTRY-CAGE)  (SOUTH TO MS-COMPARISON-CELL)
 (LDESC "Die Trommelbremse steht neben einem Fass, in dessen Seite ein blasser Kreis eingearbeitet ist. Der Registrierungskäfig liegt im Westen, die Vergleichszelle im Süden.")>

<OBJECT MS-DRUM-BRAKE (IN MS-WINDING-GALLERY) (DESC "Trommelbremse") (SYNONYM BRAKE TROMMELBREMSE BREMSE) (ADJECTIVE DRUM)
 (FLAGS NDESCBIT) (ACTION MS-DRUM-BRAKE-F)>

<ROOM MS-SEAL-BOOTH (IN ROOMS) (DESC "Siegelkabine") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-REGISTER-LANDING)  (EAST TO MS-LEAD-LOCKER)  (SOUTH TO MS-CORK-CORRIDOR)
 (LDESC "Ein Wachszettel hängt über dem alten Siegelschlitz, als hätte jemand gezögert, ihn hineinzuschieben. Der Registervorplatz liegt im Norden, der Bleischrank im Osten. Der Korkgang führt südlich.")>

<OBJECT MS-WAX-SLIP (IN MS-SEAL-BOOTH) (DESC "Wachszettel") (SYNONYM SLIP WACHSZETTEL ZETTEL) (ADJECTIVE WAX)
 (FLAGS NDESCBIT READBIT) (ACTION MS-WAX-SLIP-F)>

<ROOM MS-LEAD-LOCKER (IN ROOMS) (DESC "Bleischrank") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-INSPECTORS-BENCH)  (WEST TO MS-SEAL-BOOTH)  (EAST TO MS-CIRCUIT-BAY)  (SOUTH TO MS-TONE-FOLD)
 (ACTION MS-LEAD-LOCKER-F)>

<OBJECT MS-PRACTICE-LEAD (IN MS-LEAD-LOCKER) (DESC "Übungsblei") (SYNONYM LEAD ÜBUNGSBLEI UEBUNGSBLEI BLEI) (ADJECTIVE PRACTICE)
 (FLAGS NDESCBIT TAKEBIT) (INTERACTIONS "PUT:MS-RETURN-SOCKET") (ACTION MS-PRACTICE-LEAD-F)>

<ROOM MS-CIRCUIT-BAY (IN ROOMS) (DESC "Kreisbucht") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-REGISTRY-CAGE)  (WEST TO MS-LEAD-LOCKER)  (EAST TO MS-COMPARISON-CELL)  (SOUTH TO MS-CLERKS-BALCONY)
 (LDESC "Die Rücklaufbuchse ist in einem gesonderten Vorführschrank montiert. Der Registrierungskäfig liegt im Norden, der Bleischrank im Westen. Die Vergleichszelle liegt im Osten, der Sachbearbeiterbalkon im Süden.")>

<OBJECT MS-RETURN-SOCKET (IN MS-CIRCUIT-BAY) (DESC "Rücklaufbuchse") (SYNONYM SOCKET RÜCKLAUFBUCHSE RUECKLAUFBUCHSE RÜCKGABEBUCHSE RUECKGABEBUCHSE BUCHSE) (ADJECTIVE RETURN)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 12) (ACTION MS-RETURN-SOCKET-F)>

<ROOM MS-COMPARISON-CELL (IN ROOMS) (DESC "Vergleichszelle") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-WINDING-GALLERY)  (WEST TO MS-CIRCUIT-BAY)
 (LDESC "Das Vergleichsglas dreht sich an einer Messigkante, die hoch genug befestigt ist, um keinen Schatten auf die Schiene zu werfen. Der Weg gabelt sich nach Norden zur Wickelgalerie und nach Westen zur Kreisbucht.")>

<OBJECT MS-PARITY-GLASS (IN MS-COMPARISON-CELL) (DESC "Vergleichsglas") (SYNONYM GLASS VERGLEICHSGLAS PARITÄTSGLAS PARITAETSGLAS GLAS) (ADJECTIVE PARITY)
 (FLAGS NDESCBIT TURNBIT) (ACTION MS-PARITY-GLASS-F)>

<ROOM MS-CORK-CORRIDOR (IN ROOMS) (DESC "Korkgang") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-SEAL-BOOTH)  (EAST TO MS-TONE-FOLD) (UP TO MS-FELT-CATCH)
 (LDESC "Eine Korkplatte schluckt deine Schritte, nicht aber das leise Vibrieren an der Schwelle. Die Siegelkabine liegt im Norden, der Tonfalz im Osten. Eine schmale Treppe führt zum Filzfang hinauf.")>

<OBJECT MS-CORK-PANEL (IN MS-CORK-CORRIDOR) (DESC "Korkplatte") (SYNONYM PANEL KORKPLATTE PLATTE) (ADJECTIVE CORK)
 (FLAGS NDESCBIT) (ACTION MS-CORK-PANEL-F)>

<ROOM MS-TONE-FOLD (IN ROOMS) (DESC "Tonfalz") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-LEAD-LOCKER)  (WEST TO MS-CORK-CORRIDOR)  (EAST TO MS-CLERKS-BALCONY)
 (LDESC "Die Prüfglocke ist auf einer Seite abgeflacht, wo ein gescheiterter Versuch sie einst fallen ließ. Der Bleischrank liegt im Norden, der Korkgang im Westen. Der Sachbearbeiterbalkon liegt im Osten.")>

<OBJECT MS-VERIFICATION-BELL (IN MS-TONE-FOLD) (DESC "Prüfglocke") (SYNONYM BELL PRÜFGLOCKE PRUEFGLOCKE GLOCKE) (ADJECTIVE VERIFICATION)
 (FLAGS NDESCBIT) (ACTION MS-VERIFICATION-BELL-F)>

<ROOM MS-CLERKS-BALCONY (IN ROOMS) (DESC "Sachbearbeiterbalkon") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-CIRCUIT-BAY)  (WEST TO MS-TONE-FOLD)  (UP TO MS-GREY-STAIRS IF MS-RETURN-DONE ELSE "Der Registerabkürzungsweg öffnet sich, wenn die Prüfglocke die Prüfschleife bestätigt.")
 (LDESC "Ein leerer Beschriftungsapparat schaut über den Balkonrand hinunter zum Register. Die Kreisbucht liegt im Norden, der Tonfalz im Westen. Ein Serviceweg führt zur Grauen Treppe hinauf, obwohl er möglicherweise nicht offen ist.")>

<OBJECT MS-EMPTY-INSCRIBER (IN MS-CLERKS-BALCONY) (DESC "Beschriftungsapparat") (SYNONYM INSCRIBER BESCHRIFTUNGSAPPARAT BESCHRIFTUNGSGERAET GERÄT) (ADJECTIVE EMPTY)
 (FLAGS NDESCBIT) (ACTION MS-EMPTY-INSCRIBER-F)>


;"Conservation stores."


<ROOM MS-ACCESSION-WALK (IN ROOMS) (DESC "Zugangspfad") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-PACKING-BENCH)  (SOUTH TO MS-LACQUER-ROOM)  (WEST TO DEAD-LETTERS) (NORTH TO MS-RECEIVING-TABLE)
 (LDESC "Eine Transporthülle trägt den neuesten Stempel des Museums. Ein ZURÜCK-Schild weist nördlich zum Annahmetisch. Die Verpackungsbank liegt im Osten, der Lackraum im Süden und der Toter Briefkasten im Westen.")>

<OBJECT MS-TRANSFER-WRAPPER (IN MS-ACCESSION-WALK) (DESC "Transporthülle") (SYNONYM WRAPPER TRANSPORTHÜLLE TRANSPORTHUELLE HÜLLE) (ADJECTIVE TRANSFER)
 (FLAGS NDESCBIT READBIT) (ACTION MS-TRANSFER-WRAPPER-F)>

<ROOM MS-PACKING-BENCH (IN ROOMS) (DESC "Verpackungsbank") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-ACCESSION-WALK)  (EAST TO MS-CABINET-OF-LISTS)  (SOUTH TO MS-LABEL-DRYER)
 (LDESC "Die Schaumstoffwiege passt für nichts, das so groß wie ein menschlicher Kopf ist. Der Zugangspfad führt westlich, der Listenschrank liegt im Osten. Der Etikettentrockner liegt im Süden.")>

<OBJECT MS-FOAM-CRADLE (IN MS-PACKING-BENCH) (DESC "Schaumstoffwiege") (SYNONYM CRADLE SCHAUMSTOFFWIEGE SCHAUMSTOFFBETT WIEGE) (ADJECTIVE FOAM)
 (FLAGS NDESCBIT) (ACTION MS-FOAM-CRADLE-F)>

<ROOM MS-LACQUER-ROOM (IN ROOMS) (DESC "Lackraum") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-ACCESSION-WALK)  (EAST TO MS-LABEL-DRYER)  (SOUTH TO MS-NUMBER-BED)
 (LDESC "Ein Lackpinsel ruht über einer Dose, ohne den Boden zu berühren. Der Zugangspfad führt nördlich, der Etikettentrockner liegt im Osten. Das Nummernbett liegt im Süden.")>

<OBJECT MS-LACQUER-BRUSH (IN MS-LACQUER-ROOM) (DESC "Lackpinsel") (SYNONYM BRUSH LACKPINSEL PINSEL) (ADJECTIVE LACQUER)
 (FLAGS NDESCBIT) (ACTION MS-LACQUER-BRUSH-F)>

<ROOM MS-CABINET-OF-LISTS (IN ROOMS) (DESC "Listenschrank") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-PACKING-BENCH)  (SOUTH TO MS-GLASS-CUPBOARD)
 (LDESC "Die Aussonderungsliste ist hoch genug befestigt, damit ihr leerer unterer Teil nicht flattert. Die Verpackungsbank liegt im Westen, der Glasschrank im Süden.")>

<OBJECT MS-DISPOSAL-LIST (IN MS-CABINET-OF-LISTS) (DESC "Aussonderungsliste") (SYNONYM LIST AUSSONDERUNGSLISTE LISTE) (ADJECTIVE DISPOSAL)
 (FLAGS NDESCBIT READBIT) (ACTION MS-DISPOSAL-LIST-F)>

<ROOM MS-LABEL-DRYER (IN ROOMS) (DESC "Etikettentrockner") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-PACKING-BENCH)  (WEST TO MS-LACQUER-ROOM)  (EAST TO MS-GLASS-CUPBOARD)  (SOUTH TO MS-MASK-BENCH)
 (LDESC "Ein Abziehstreifen fängt das Licht dort auf, wo er sich vom Trockner zurückrollt. Die Verpackungsbank liegt im Norden, der Lackraum im Westen. Der Glasschrank liegt im Osten, die Maskenbank im Süden.")>

<OBJECT MS-PEELING-STRIP (IN MS-LABEL-DRYER) (DESC "Abziehstreifen") (SYNONYM STRIP ABZIEHSTREIFEN ABLÖSESTREIFEN ABLOESESTREIFEN STREIFEN) (ADJECTIVE PEELING)
 (FLAGS NDESCBIT) (ACTION MS-PEELING-STRIP-F)>

<ROOM MS-NUMBER-BED (IN ROOMS) (DESC "Nummernbett") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-LACQUER-ROOM)  (EAST TO MS-MASK-BENCH)
 (LDESC "Die Abdruckschale hat winzige Rechtecke eingesenkt, wie das Negativ einer Häuserreihe. Der Lackraum liegt im Norden, die Maskenbank im Osten.")>

<OBJECT MS-IMPRESSION-TRAY (IN MS-NUMBER-BED) (DESC "Abdruckschale") (SYNONYM TRAY ABDRUCKSCHALE SCHALE) (ADJECTIVE IMPRESSION)
 (FLAGS NDESCBIT) (ACTION MS-IMPRESSION-TRAY-F)>

<ROOM MS-GLASS-CUPBOARD (IN ROOMS) (DESC "Glasschrank") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-CABINET-OF-LISTS)  (WEST TO MS-LABEL-DRYER)  (SOUTH TO MS-RED-STAMP-ROOM)  (EAST TO MS-COLD-STORE)
 (LDESC "Ein unbeschrifteter Block im Schrank ist auf beiden Seiten bis ganz nach unten blass. Der Listenschrank liegt im Norden, der Etikettentrockner im Westen. Der Rotstempelraum liegt im Süden, der Kühlraum im Osten.")>

<OBJECT MS-BLANK-BLOCK (IN MS-GLASS-CUPBOARD) (DESC "Leerblock") (SYNONYM BLOCK LEERBLOCK ROHBLOCK) (ADJECTIVE BLANK)
 (FLAGS NDESCBIT) (ACTION MS-BLANK-BLOCK-F)>

<ROOM MS-MASK-BENCH (IN ROOMS) (DESC "Maskenbank") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-LABEL-DRYER)  (WEST TO MS-NUMBER-BED)  (EAST TO MS-RED-STAMP-ROOM)
 (LDESC "Ein Maskenrahmen hält ein weiteres Stück leeres Tuch knapp über dem darunterliegenden Papier. Der Etikettentrockner liegt im Norden, das Nummernbett im Westen. Der Rotstempelraum liegt im Osten.")>

<OBJECT MS-MASK-FRAME (IN MS-MASK-BENCH) (DESC "Maskenrahmen") (SYNONYM FRAME MASKENRAHMEN RAHMEN) (ADJECTIVE MASK)
 (FLAGS NDESCBIT) (ACTION MS-MASK-FRAME-F)>

<ROOM MS-RED-STAMP-ROOM (IN ROOMS) (DESC "Rotstempelraum") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-GLASS-CUPBOARD)  (WEST TO MS-MASK-BENCH)  (EAST TO MS-SHELVING-TURN)
 (LDESC "Der Fristenhebel ist über einem kleinen, nummernlosen Übungszettel aufgerichtet. Der Glasschrank liegt im Norden, die Maskenbank im Westen. Der Regalgang liegt im Osten.")>

<OBJECT MS-EXPIRY-LEVER (IN MS-RED-STAMP-ROOM) (DESC "Fristenhebel") (SYNONYM LEVER FRISTENHEBEL HEBEL) (ADJECTIVE EXPIRY)
 (FLAGS NDESCBIT) (ACTION MS-EXPIRY-LEVER-F)>

<ROOM MS-SHELVING-TURN (IN ROOMS) (DESC "Regalgang") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-RED-STAMP-ROOM)  (NORTH TO MS-COLD-STORE)
 (LDESC "Ein Durchreicheregal ist von einer kleinen Öffnung an jedem Ende her zugänglich. Der Rotstempelraum liegt im Westen, der Kühlraum im Norden.")>

<OBJECT MS-TWO-WAY-SHELF (IN MS-SHELVING-TURN) (DESC "Durchreicheregal") (SYNONYM SHELF DURCHREICHEREGAL REGAL) (ADJECTIVE TWO-WAY)
 (FLAGS NDESCBIT) (ACTION MS-TWO-WAY-SHELF-F)>

<ROOM MS-COLD-STORE (IN ROOMS) (DESC "Kühlraum") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MS-SHELVING-TURN)  (WEST TO MS-GLASS-CUPBOARD)  (UP TO MS-OFF-DUTY-ROOM IF MS-STORE-DONE ELSE "Die Konservierungsluke ist geschlossen, bis der Übungszettel beiseitegelegt wird.")
 (LDESC "Die Thermometerkugel ragt weit genug aus der Wand hervor, um die danebenliegende Papierumhüllung zu schützen. Der Regalgang liegt im Süden, der Glasschrank im Westen. Ein Serviceweg führt zum Pausenraum hinauf, obwohl er möglicherweise nicht offen ist.")>

<OBJECT MS-THERMOMETER-BULB (IN MS-COLD-STORE) (DESC "Thermometerkugel") (SYNONYM BULB THERMOMETERKUGEL THERMOMETER KUGEL) (ADJECTIVE THERMOMETER)
 (FLAGS NDESCBIT) (ACTION MS-THERMOMETER-BULB-F)>


;"Public sound."


<ROOM MS-DOME-FOOT (IN ROOMS) (DESC "Kuppelfuß") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-PUBLIC-STEPS)  (SOUTH TO QUIET-HALL)
 (LDESC "Die Lautsprecherschürze umgibt eine Steintreppe, ohne ihr Gewicht abzunehmen. Die Besuchertreppe liegt im Osten, der Saal der Stille im Süden.")>

<OBJECT MS-SPEAKER-SKIRT (IN MS-DOME-FOOT) (DESC "Lautsprecherschürze") (SYNONYM SKIRT LAUTSPRECHERSCHÜRZE LAUTSPRECHERSCHUERZE SCHÜRZE) (ADJECTIVE SPEAKER)
 (FLAGS NDESCBIT) (ACTION MS-SPEAKER-SKIRT-F)>

<ROOM MS-PUBLIC-STEPS (IN ROOMS) (DESC "Besuchertreppe") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-DOME-FOOT)  (EAST TO MS-PILLAR-TURN)  (SOUTH TO MS-BLIND-HORN)
 (LDESC "Ein Sendeplan läuft seitwärts an den ersten Stufen hinauf. Der Kuppelfuß liegt im Westen, die Pfeilerkehre im Osten. Der Blindtrichter liegt im Süden.")>

<OBJECT MS-BROADCAST-DIAGRAM (IN MS-PUBLIC-STEPS) (DESC "Sendeplan") (SYNONYM DIAGRAM SENDEPLAN PLAN) (ADJECTIVE BROADCAST)
 (FLAGS NDESCBIT READBIT) (ACTION MS-BROADCAST-DIAGRAM-F)>

<ROOM MS-PILLAR-TURN (IN ROOMS) (DESC "Pfeilerkehre") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-PUBLIC-STEPS)  (EAST TO MS-SOUND-CAGE)
 (LDESC "Der Echoring dreht sich locker um einen Pfeiler, der gelernt hat, in Resonanz mitzuschwingen. Die Besuchertreppe liegt im Westen, der Klangkäfig im Osten.")>

<OBJECT MS-ECHO-COLLAR (IN MS-PILLAR-TURN) (DESC "Echoring") (SYNONYM COLLAR ECHORING RING) (ADJECTIVE ECHO)
 (FLAGS NDESCBIT TURNBIT) (ACTION MS-ECHO-COLLAR-F)>

<ROOM MS-SOUND-CAGE (IN ROOMS) (DESC "Klangkäfig") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-PILLAR-TURN)  (SOUTH TO MS-SPEAKER-STORE)
 (LDESC "Ein trockenes Schilfrohr hängt über einem stillen Konus. Du kannst den Splitter sich bewegen sehen, obwohl er keinen Laut von sich gibt. Die Pfeilerkehre liegt im Westen, das Lautsprecherlager im Süden.")>

<OBJECT MS-DRY-REED (IN MS-SOUND-CAGE) (DESC "Schilfrohr") (SYNONYM REED SCHILFROHR SCHILF ROHR) (ADJECTIVE DRY)
 (FLAGS NDESCBIT) (ACTION MS-DRY-REED-F)>

<ROOM MS-SPEAKER-STORE (IN ROOMS) (DESC "Lautsprecherlager") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-SOUND-CAGE)  (WEST TO MS-WIRE-STAIR)
 (LDESC "Ein Stofflautsprecher wurde in einen Jackärmel gewickelt, der an der Schulter abgeschnitten wurde. Der Klangkäfig liegt im Norden, die Kabeltreppe im Westen.")>

<OBJECT MS-CLOTH-SPEAKER (IN MS-SPEAKER-STORE) (DESC "Stofflautsprecher") (SYNONYM SPEAKER STOFFLAUTSPRECHER LAUTSPRECHER) (ADJECTIVE CLOTH)
 (FLAGS NDESCBIT) (ACTION MS-CLOTH-SPEAKER-F)>

<ROOM MS-WIRE-STAIR (IN ROOMS) (DESC "Kabeltreppe") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-SPEAKER-STORE)  (WEST TO MS-BLIND-HORN)
 (LDESC "Der Kanalumschalter sitzt in einem Kasten mit Platz auf beiden Seiten, um ihn zu erreichen. Das Lautsprecherlager liegt im Osten, der Blindtrichter im Westen.")>

<OBJECT MS-FEED-SWITCH (IN MS-WIRE-STAIR) (DESC "Kanalumschalter") (SYNONYM SWITCH KANALUMSCHALTER UMSCHALTER SCHALTER) (ADJECTIVE FEED)
 (FLAGS NDESCBIT) (ACTION MS-FEED-SWITCH-F)>

<ROOM MS-BLIND-HORN (IN ROOMS) (DESC "Blindtrichter") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-WIRE-STAIR)  (NORTH TO MS-PUBLIC-STEPS)  (SOUTH TO MS-VISITOR-RAIL)
 (LDESC "Der gedämpfte Trichter hat sein Mundstück in eine weiche Wand gedreht. Die Kabeltreppe liegt im Osten, die Besuchertreppe im Norden. Das Besuchergeländer liegt im Süden.")>

<OBJECT MS-MUTED-HORN (IN MS-BLIND-HORN) (DESC "Gedämpfter Trichter") (SYNONYM HORN TRICHTER SCHALLTRICHTER) (ADJECTIVE MUTED)
 (FLAGS NDESCBIT) (ACTION MS-MUTED-HORN-F)>

<ROOM MS-VISITOR-RAIL (IN ROOMS) (DESC "Besuchergeländer") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-BLIND-HORN)  (WEST TO MS-TEST-GALLERY)  (SOUTH TO MS-FAR-DAIS)
 (LDESC "Ein dicker Gurt verbindet ein Lautsprecherregal mit dem Besuchergeländer weit unterhalb der Schulterhöhe. Der Weg gabelt sich nach Norden zum Blindtrichter und nach Westen zur Prüfgalerie. Das Fernpodest liegt im Süden.")>

<OBJECT MS-THICK-STRAP (IN MS-VISITOR-RAIL) (DESC "Haltegurt") (SYNONYM STRAP HALTEGURT GURT) (ADJECTIVE THICK)
 (FLAGS NDESCBIT) (ACTION MS-THICK-STRAP-F)>

<ROOM MS-TEST-GALLERY (IN ROOMS) (DESC "Prüfgalerie") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-VISITOR-RAIL)  (SOUTH TO MS-DOME-SILL)
 (LDESC "Die Trenntaste ist die einzige Steuerung auf einem breiten Paneel aus aufgemalten Kreisen. Das Besuchergeländer liegt im Osten, der Kuppelsims im Süden.")>

<OBJECT MS-ISOLATION-STUD (IN MS-TEST-GALLERY) (DESC "Trenntaste") (SYNONYM STUD TRENNTASTE TASTE) (ADJECTIVE ISOLATION)
 (FLAGS NDESCBIT) (ACTION MS-ISOLATION-STUD-F)>

<ROOM MS-DOME-SILL (IN ROOMS) (DESC "Kuppelsims") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-TEST-GALLERY)  (EAST TO MS-FAR-DAIS)
 (LDESC "Ein Stillezähler wurde dort aufgestellt, wo die letzte Kurve der Kuppel aus dem Blickfeld gerät. Die Prüfgalerie liegt im Norden, das Fernpodest im Osten.")>

<OBJECT MS-SILENCE-COUNTER (IN MS-DOME-SILL) (DESC "Stillezähler") (SYNONYM COUNTER STILLEZÄHLER STILLEZAEHLER ZÄHLER) (ADJECTIVE SILENCE)
 (FLAGS NDESCBIT READBIT) (ACTION MS-SILENCE-COUNTER-F)>

<ROOM MS-FAR-DAIS (IN ROOMS) (DESC "Fernpodest") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-DOME-SILL)  (NORTH TO MS-VISITOR-RAIL)  (UP TO MS-SKY-COURT IF MS-DOME-DONE ELSE "Der Dachabkürzungsweg wartet auf einen stillen Test in der Prüfgalerie.")
 (LDESC "Ein Prüfbogen liegt sauber und fast unleserlich weiß auf dem Podest. Der Kuppelsims liegt im Westen, das Besuchergeländer im Norden. Ein Serviceweg führt zum Himmelshof hinauf, obwohl er möglicherweise nicht offen ist.")>

<OBJECT MS-TEST-SCORECARD (IN MS-FAR-DAIS) (DESC "Prüfbogen") (SYNONYM SCORECARD PRÜFBOGEN PRUEFBOGEN BOGEN) (ADJECTIVE TEST)
 (FLAGS NDESCBIT) (ACTION MS-TEST-SCORECARD-F)>


;"Makers' rooms."


<ROOM MS-WORKERS-GATE (IN ROOMS) (DESC "Personaltor") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-CUTTING-SHELF)  (WEST TO MS-TUNING-CORNER)  (SOUTH TO DEAD-LETTERS)
 (LDESC "Ein Emailleabzeichen hängt an einem niedrigen Haken mit einem markierten Platz zum Zurückhängen. Die Schneideablage liegt im Norden, der Stimmwinkel im Westen. Der Toter Briefkasten liegt im Süden.")>

<OBJECT MS-ENAMEL-BADGE (IN MS-WORKERS-GATE) (DESC "Emailleabzeichen") (SYNONYM BADGE EMAILLEABZEICHEN ABZEICHEN) (ADJECTIVE ENAMEL)
 (FLAGS NDESCBIT READBIT) (ACTION MS-ENAMEL-BADGE-F)>

<ROOM MS-CUTTING-SHELF (IN ROOMS) (DESC "Schneideablage") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MS-WORKERS-GATE)  (NORTH TO MS-PERFORATION-BRIDGE)  (WEST TO MS-FINISHERS-SHOP)
 (LDESC "Eine Schneidlehre hat einen leeren Streifen, wo ihre Maßregel sein sollte. Das Personaltor liegt im Süden, die Lochbrücke im Norden. Die Feinwerkstatt liegt im Westen.")>

<OBJECT MS-CUTTING-JIG (IN MS-CUTTING-SHELF) (DESC "Schneidlehre") (SYNONYM JIG SCHNEIDLEHRE LEHRE) (ADJECTIVE CUTTING)
 (FLAGS NDESCBIT) (ACTION MS-CUTTING-JIG-F)>

<ROOM MS-TUNING-CORNER (IN ROOMS) (DESC "Stimmwinkel") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-WORKERS-GATE)  (NORTH TO MS-FINISHERS-SHOP)
 (LDESC "Die Stimmgabel steht aufrecht auf einem kurzen Tuchlappen. Das Personaltor liegt im Osten, die Feinwerkstatt im Norden.")>

<OBJECT MS-TUNING-FORK (IN MS-TUNING-CORNER) (DESC "Stimmgabel") (SYNONYM FORK STIMMGABEL GABEL) (ADJECTIVE TUNING)
 (FLAGS NDESCBIT) (ACTION MS-TUNING-FORK-F)>

<ROOM MS-PERFORATION-BRIDGE (IN ROOMS) (DESC "Lochbrücke") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MS-CUTTING-SHELF)  (WEST TO MS-PATTERN-WELL)
 (LDESC "Die Lochschablone ist zur Hälfte in einen Schlitz eingesetzt, der vor der Außenwand endet. Die Schneideablage liegt im Süden, der Musterschacht im Westen.")>

<OBJECT MS-PERFORATION-SCREEN (IN MS-PERFORATION-BRIDGE) (DESC "Lochschablone") (SYNONYM SCREEN LOCHSCHABLONE LOCHSIEB SCHABLONE) (ADJECTIVE PERFORATION)
 (FLAGS NDESCBIT READBIT) (ACTION MS-PERFORATION-SCREEN-F)>

<ROOM MS-FINISHERS-SHOP (IN ROOMS) (DESC "Feinwerkstatt") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-CUTTING-SHELF)  (SOUTH TO MS-TUNING-CORNER)  (NORTH TO MS-PATTERN-WELL)  (WEST TO MS-PRACTICE-LOFT)
 (ACTION MS-FINISHERS-SHOP-F)>

<OBJECT MS-HAND-PRISM (IN MS-FINISHERS-SHOP) (DESC "Handprisma") (SYNONYM PRISM HANDPRISMA PRISMA) (ADJECTIVE HAND)
 (FLAGS NDESCBIT TAKEBIT TURNBIT) (INTERACTIONS "PUT:MS-PRISM-HOLDER") (ACTION MS-HAND-PRISM-F)>

<ROOM MS-PATTERN-WELL (IN ROOMS) (DESC "Musterschacht") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-PERFORATION-BRIDGE)  (SOUTH TO MS-FINISHERS-SHOP)  (NORTH TO MS-TOKEN-SHELF)  (WEST TO MS-WORKERS-LANDING)
 (LDESC "Der Prismenhalter ist ein quadratischer Schlitz neben dem Prüferweg. Die Lochbrücke führt östlich, die Feinwerkstatt liegt im Süden. Das Markenregal liegt im Norden, der Personalabsatz im Westen.")>

<OBJECT MS-PRISM-HOLDER (IN MS-PATTERN-WELL) (DESC "Prismenhalter") (SYNONYM HOLDER PRISMENHALTER HALTER) (ADJECTIVE PRISM)
 (FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT) (CAPACITY 12) (ACTION MS-PRISM-HOLDER-F)>

<ROOM MS-PRACTICE-LOFT (IN ROOMS) (DESC "Übungsboden") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-FINISHERS-SHOP)  (NORTH TO MS-WORKERS-LANDING)
 (LDESC "Die Übungskarte ist schwarz bis auf die zwei Löcher am äußersten Rand. Die Feinwerkstatt liegt im Osten, der Personalabsatz im Norden.")>

<OBJECT MS-TRAINING-CARD (IN MS-PRACTICE-LOFT) (DESC "Übungskarte") (SYNONYM CARD ÜBUNGSKARTE UEBUNGSKARTE KARTE) (ADJECTIVE TRAINING)
 (FLAGS NDESCBIT READBIT) (ACTION MS-TRAINING-CARD-F)>

<ROOM MS-TOKEN-SHELF (IN ROOMS) (DESC "Markenregal") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MS-PATTERN-WELL)  (WEST TO MS-OUTPUT-TABLE)
 (LDESC "Ein Kohleblock liegt auf dem Rücken, um die Nutzseite aus dem Licht zu halten. Der Musterschacht liegt im Süden, der Ausgabetisch im Westen.")>

<OBJECT MS-CARBON-PAD (IN MS-TOKEN-SHELF) (DESC "Kohleblock") (SYNONYM PAD KOHLEBLOCK KOHLEPAPIER BLOCK) (ADJECTIVE CARBON)
 (FLAGS NDESCBIT) (ACTION MS-CARBON-PAD-F)>

<ROOM MS-WORKERS-LANDING (IN ROOMS) (DESC "Personalabsatz") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-PATTERN-WELL)  (SOUTH TO MS-PRACTICE-LOFT)  (NORTH TO MS-OUTPUT-TABLE)
 (LDESC "Die Namensschale hat eine saubere Stelle, die fast so lang wie die Schale selbst ist. Der Musterschacht liegt im Osten, der Übungsboden im Süden. Der Ausgabetisch liegt im Norden.")>

<OBJECT MS-NAMEPLATE-TRAY (IN MS-WORKERS-LANDING) (DESC "Namensschale") (SYNONYM TRAY NAMENSSCHALE SCHALE) (ADJECTIVE NAMEPLATE)
 (FLAGS NDESCBIT) (ACTION MS-NAMEPLATE-TRAY-F)>

<ROOM MS-OUTPUT-TABLE (IN ROOMS) (DESC "Ausgabetisch") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-TOKEN-SHELF)  (SOUTH TO MS-WORKERS-LANDING)  (WEST TO MS-GREY-STAIRS)
 (LDESC "Ein Entriegelungsriegel hält den Verschluss der Übungsschablone etwas tiefer als seinen Anschlag. Das Markenregal liegt im Osten, der Personalabsatz im Süden. Die Graue Treppe liegt im Westen.")>

<OBJECT MS-RELEASE-CATCH (IN MS-OUTPUT-TABLE) (DESC "Entriegelungsriegel") (SYNONYM CATCH ENTRIEGELUNGSRIEGEL RIEGEL) (ADJECTIVE RELEASE)
 (FLAGS NDESCBIT) (ACTION MS-RELEASE-CATCH-F)>

<ROOM MS-GREY-STAIRS (IN ROOMS) (DESC "Graue Treppe") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-OUTPUT-TABLE)  (DOWN TO MS-CLERKS-BALCONY IF MS-RETURN-DONE ELSE "Der Registerabkürzungsweg öffnet sich, wenn die Prüfglocke die Prüfschleife bestätigt.")
 (LDESC "Eine Arbeitsschürze hängt über zwei Haken, damit die Tasche nicht zufältig zugefaltet wird. Der Ausgabetisch liegt im Osten. Ein Serviceweg führt zum Sachbearbeiterbalkon hinunter, obwohl er möglicherweise nicht offen ist.")>

<OBJECT MS-WORK-APRON (IN MS-GREY-STAIRS) (DESC "Arbeitsschürze") (SYNONYM APRON ARBEITSSCHÜRZE ARBEITSSCHUERZE SCHÜRZE) (ADJECTIVE WORK)
 (FLAGS NDESCBIT) (ACTION MS-WORK-APRON-F)>


;"Transit galleries."


<ROOM MS-NIGHT-ENTRANCE (IN ROOMS) (DESC "Nachteingang") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-PARCEL-WALK)  (NORTH TO ADMISSIONS)
 (LDESC "Am Nachteingang hängt eine Fahrplanhülle an der ersten Biegung mit einer leeren Zelle in jeder Reihe. Der Paketgang führt östlich, der Empfang liegt im Norden.")>

<OBJECT MS-TIMETABLE-SLEEVE (IN MS-NIGHT-ENTRANCE) (DESC "Fahrplanhülle") (SYNONYM SLEEVE FAHRPLANHÜLLE FAHRPLANHUELLE HÜLLE) (ADJECTIVE TIMETABLE)
 (FLAGS NDESCBIT READBIT) (ACTION MS-TIMETABLE-SLEEVE-F)>

<ROOM MS-PARCEL-WALK (IN ROOMS) (DESC "Paketgang") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-NIGHT-ENTRANCE)  (EAST TO MS-SORTING-STEPS)  (SOUTH TO MS-WAITING-ROOM)
 (LDESC "Die Paketwaage ist groß genug, um alles zu wiegen, das jemand mit beiden Händen tragen könnte. Der Nachteingang liegt im Westen, die Sortierstufen im Osten. Der Warteraum liegt im Süden.")>

<OBJECT MS-PARCEL-SCALE (IN MS-PARCEL-WALK) (DESC "Paketwaage") (SYNONYM SCALE PAKETWAAGE WAAGE) (ADJECTIVE PARCEL)
 (FLAGS NDESCBIT) (ACTION MS-PARCEL-SCALE-F)>

<ROOM MS-SORTING-STEPS (IN ROOMS) (DESC "Sortierstufen") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-PARCEL-WALK)  (SOUTH TO MS-COACH-ALCOVE)
 (LDESC "Die Sortierschale hat einen Rand, der an zwei Ecken hoch und an den anderen zwei niedrig ist. Der Paketgang führt westlich, die Wagennische liegt im Süden.")>

<OBJECT MS-SORTING-TRAY (IN MS-SORTING-STEPS) (DESC "Sortierschale") (SYNONYM TRAY SORTIERSCHALE SCHALE) (ADJECTIVE SORTING)
 (FLAGS NDESCBIT) (ACTION MS-SORTING-TRAY-F)>

<ROOM MS-COACH-ALCOVE (IN ROOMS) (DESC "Wagennische") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-SORTING-STEPS)  (EAST TO MS-TRANSIT-CLOCK)  (SOUTH TO MS-QUIET-CROSSING)
 (LDESC "Eine Fensterblende hängt über einem Rahmen, in dem kein Glas mehr sitzt. Die Sortierstufen liegen im Norden, die Umsteigeuhr im Osten. Der Stille Übergang liegt im Süden.")>

<OBJECT MS-WINDOW-SHADE (IN MS-COACH-ALCOVE) (DESC "Fensterblende") (SYNONYM SHADE FENSTERBLENDE ROLLO BLENDE) (ADJECTIVE WINDOW)
 (FLAGS NDESCBIT) (ACTION MS-WINDOW-SHADE-F)>

<ROOM MS-TRANSIT-CLOCK (IN ROOMS) (DESC "Umsteigeuhr") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-COACH-ALCOVE)  (SOUTH TO MS-LATE-DESK)
 (LDESC "Das Ankunftszifferblatt ist so montiert, dass es auf den Platz zeigt, wo das Gleis früher auf die Wand traf. Die Wagennische liegt im Westen, der Spätschalter im Süden.")>

<OBJECT MS-ARRIVAL-DIAL (IN MS-TRANSIT-CLOCK) (DESC "Ankunftszifferblatt") (SYNONYM DIAL CLOCK ANKUNFTSZIFFERBLATT ZIFFERBLATT SCHEIBE) (ADJECTIVE ARRIVAL TRANSIT)
 (FLAGS NDESCBIT TURNBIT) (ACTION MS-ARRIVAL-DIAL-F)>

<ROOM MS-LATE-DESK (IN ROOMS) (DESC "Spätschalter") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-TRANSIT-CLOCK)  (WEST TO MS-QUIET-CROSSING)
 (LDESC "Ein Verspätungszettel liegt gedruckt mit der Schrift nach unten im Lampenlicht. Die Umsteigeuhr liegt im Norden, der Stille Übergang im Westen.")>

<OBJECT MS-DELAY-TICKET (IN MS-LATE-DESK) (DESC "Verspätungszettel") (SYNONYM TICKET VERSPÄTUNGSZETTEL VERSPAETUNGSZETTEL ZETTEL) (ADJECTIVE DELAY)
 (FLAGS NDESCBIT READBIT) (ACTION MS-DELAY-TICKET-F)>

<ROOM MS-QUIET-CROSSING (IN ROOMS) (DESC "Stiller Übergang") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-LATE-DESK)  (NORTH TO MS-COACH-ALCOVE)  (WEST TO MS-HALL-OF-PLACES)
 (LDESC "Eine Übergangsmatte ist gewebt mit der äußeren Kante unter dem Laufweg eingebogen. Der Spätschalter liegt im Osten, die Wagennische im Norden. Die Halle der Orte liegt im Westen.")>

<OBJECT MS-CROSSING-MAT (IN MS-QUIET-CROSSING) (DESC "Übergangsmatte") (SYNONYM MAT ÜBERGANGSMATTE UEBERGANGSMATTE MATTE) (ADJECTIVE CROSSING)
 (FLAGS NDESCBIT) (ACTION MS-CROSSING-MAT-F)>

<ROOM MS-HALL-OF-PLACES (IN ROOMS) (DESC "Halle der Orte") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-QUIET-CROSSING)  (NORTH TO MS-WAITING-ROOM)  (WEST TO MS-OFF-DUTY-ROOM)
 (LDESC "Die Linien der Streckenkarte sind glatt genug, um mit einem Finger nachzufahren. Der Stille Übergang liegt im Osten, der Warteraum im Norden. Der Pausenraum liegt im Westen.")>

<OBJECT MS-ROUTE-MAP (IN MS-HALL-OF-PLACES) (DESC "Streckenkarte") (SYNONYM MAP STRECKENKARTE KARTE) (ADJECTIVE ROUTE)
 (FLAGS NDESCBIT READBIT) (ACTION MS-ROUTE-MAP-F)>

<ROOM MS-WAITING-ROOM (IN ROOMS) (DESC "Warteraum") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MS-HALL-OF-PLACES)  (WEST TO MS-LAST-PLATFORM)  (NORTH TO MS-PARCEL-WALK)
 (LDESC "Ein Sitzriegel hält einen Lattenrost kaum vom Ruheplatz hoch. Die Halle der Orte liegt im Süden, der Letzte Bahnsteig im Westen. Der Paketgang führt nördlich.")>

<OBJECT MS-SEAT-CATCH (IN MS-WAITING-ROOM) (DESC "Sitzriegel") (SYNONYM CATCH SITZRIEGEL RIEGEL) (ADJECTIVE SEAT)
 (FLAGS NDESCBIT) (ACTION MS-SEAT-CATCH-F)>

<ROOM MS-LAST-PLATFORM (IN ROOMS) (DESC "Letzter Bahnsteig") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-WAITING-ROOM)  (SOUTH TO MS-OFF-DUTY-ROOM)
 (ACTION MS-LAST-PLATFORM-F)>

<OBJECT MS-DISPATCH-SHUTTER (IN MS-LAST-PLATFORM) (DESC "Abfahrtklappe") (SYNONYM SHUTTER ABFAHRTKLAPPE VERSANDVERSCHLUSS VERSCHLUSS KLAPPE) (ADJECTIVE DISPATCH VERSAND)
 (FLAGS NDESCBIT DOORBIT) (ACTION MS-DISPATCH-SHUTTER-F)>

<ROOM MS-OFF-DUTY-ROOM (IN ROOMS) (DESC "Pausenraum") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-LAST-PLATFORM)  (EAST TO MS-HALL-OF-PLACES)  (DOWN TO MS-COLD-STORE IF MS-STORE-DONE ELSE "Die Konservierungsluke ist geschlossen, bis der Übungszettel beiseitegelegt wird.")
 (LDESC "Ein Dienstbecher wurde auf dem saubersten Stück Holzregal im Raum stehengelassen. Der Letzte Bahnsteig liegt im Norden, die Halle der Orte im Osten. Ein Serviceweg führt zum Kühlraum hinunter, obwohl er möglicherweise nicht offen ist.")>

<OBJECT MS-STAFF-MUG (IN MS-OFF-DUTY-ROOM) (DESC "Dienstbecher") (SYNONYM MUG DIENSTBECHER BECHER) (ADJECTIVE STAFF)
 (FLAGS NDESCBIT) (ACTION MS-STAFF-MUG-F)>


;"Roof and final watch."


<ROOM MS-NIGHT-STAIR (IN ROOMS) (DESC "Nachttreppe") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO MS-LAMP-NOOK)  (EAST TO QUIET-HALL)
 (LDESC "Die Nachttreppe – das Geländer durch eine außergewöhnlich glatte Farbschicht kühl. Der Weg gabelt sich nach Süden zur Lampennische und nach Osten zum Saal der Stille.")>

<OBJECT MS-NIGHT-RAIL (IN MS-NIGHT-STAIR) (DESC "Nachtgeländer") (SYNONYM RAIL NACHTGELÄNDER NACHTGELAENDER GELÄNDER) (ADJECTIVE NIGHT)
 (FLAGS NDESCBIT) (ACTION MS-NIGHT-RAIL-F)>

<ROOM MS-LAMP-NOOK (IN ROOMS) (DESC "Lampennische") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-NIGHT-STAIR)  (EAST TO MS-ROOF-CELL)  (SOUTH TO MS-CABLE-REST)
 (LDESC "Die Lampenhaube lässt einen kleinen Sektor jenseits der Treppe hell. Die Nachttreppe liegt im Norden, die Dachkammer im Osten. Die Kabelablage liegt im Süden.")>

<OBJECT MS-LAMP-HOOD (IN MS-LAMP-NOOK) (DESC "Lampenhaube") (SYNONYM HOOD LAMPENHAUBE HAUBE) (ADJECTIVE LAMP)
 (FLAGS OPENBIT NDESCBIT DOORBIT) (ACTION MS-LAMP-HOOD-F)>

<ROOM MS-ROOF-CELL (IN ROOMS) (DESC "Dachkammer") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-LAMP-NOOK)  (EAST TO MS-SIDELINE-WALK)
 (LDESC "Ein Wetterglas steht auf halbem Weg zwischen der warmen Wand und dem Dachrand. Der Weg gabelt sich nach Westen zur Lampennische und nach Osten zum Seitengang.")>

<OBJECT MS-WEATHER-GLASS (IN MS-ROOF-CELL) (DESC "Wetterglas") (SYNONYM GLASS WETTERGLAS GLAS) (ADJECTIVE WEATHER)
 (FLAGS NDESCBIT) (ACTION MS-WEATHER-GLASS-F)>

<ROOM MS-SIDELINE-WALK (IN ROOMS) (DESC "Seitengang") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-ROOF-CELL)  (SOUTH TO MS-ROOFTOP-BOWL)
 (LDESC "Die Sichtklappe ist dort angebracht, wo das Dach sonst direkt in eine Wohnung schauen würde. Der Weg gabelt sich nach Westen zur Dachkammer und nach Süden zur Dachmulde.")>

<OBJECT MS-SIGHT-SHUTTER (IN MS-SIDELINE-WALK) (DESC "Sichtklappe") (SYNONYM SHUTTER SICHTKLAPPE SICHTBLENDE BLENDE KLAPPE) (ADJECTIVE SIGHT)
 (FLAGS NDESCBIT DOORBIT) (ACTION MS-SIGHT-SHUTTER-F)>

<ROOM MS-ROOFTOP-BOWL (IN ROOMS) (DESC "Dachmulde") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-SIDELINE-WALK)  (WEST TO MS-UNSENT-WINDOW)  (SOUTH TO MS-WATCHMANS-TURN)
 (LDESC "Der Kupferriegel balanciert auf der äußeren Lippe einer breiten Dachöffnung. Der Weg gabelt sich nach Norden zum Seitengang und nach Westen zum Stummen Fenster. Die Wachkehre liegt im Süden.")>

<OBJECT MS-COPPER-CATCH (IN MS-ROOFTOP-BOWL) (DESC "Kupferriegel") (SYNONYM CATCH KUPFERRIEGEL RIEGEL) (ADJECTIVE COPPER)
 (FLAGS NDESCBIT) (ACTION MS-COPPER-CATCH-F)>

<ROOM MS-UNSENT-WINDOW (IN ROOMS) (DESC "Stummes Fenster") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-ROOFTOP-BOWL)  (WEST TO MS-CABLE-REST)
 (LDESC "Eine Fensterplatte liegt schräg vor einem Rechteck aus altem Glas. Die Dachmulde liegt im Osten, die Kabelablage im Westen.")>

<OBJECT MS-WINDOW-BLANK (IN MS-UNSENT-WINDOW) (DESC "Fensterplatte") (SYNONYM BLANK FENSTERPLATTE PLATTE) (ADJECTIVE WINDOW)
 (FLAGS NDESCBIT) (ACTION MS-WINDOW-BLANK-F)>

<ROOM MS-CABLE-REST (IN ROOMS) (DESC "Kabelablage") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-UNSENT-WINDOW)  (NORTH TO MS-LAMP-NOOK)  (SOUTH TO MS-COLD-ROOF)
 (LDESC "Der Blindstecker hängt an einem kurzen Kabel, das mit einer Kappe endet statt an einer Wand. Das Stumme Fenster liegt im Osten, die Lampennische im Norden. Das Kalte Dach liegt im Süden.")>

<OBJECT MS-DUMMY-PLUG (IN MS-CABLE-REST) (DESC "Blindstecker") (SYNONYM PLUG BLINDSTECKER STECKER) (ADJECTIVE DUMMY)
 (FLAGS NDESCBIT) (ACTION MS-DUMMY-PLUG-F)>

<ROOM MS-COLD-ROOF (IN ROOMS) (DESC "Kaltes Dach") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-CABLE-REST)  (EAST TO MS-WATCHKEEPERS-SEAT)
 (LDESC "Die Dachstrebe wurde entlang der Naht verdoppelt, wo der Wind am leichtesten eindringen kann. Der Weg gabelt sich nach Norden zur Kabelablage und nach Osten zum Wachsitz.")>

<OBJECT MS-ROOF-BRACE (IN MS-COLD-ROOF) (DESC "Dachstrebe") (SYNONYM BRACE DACHSTREBE STREBE) (ADJECTIVE ROOF)
 (FLAGS NDESCBIT) (ACTION MS-ROOF-BRACE-F)>

<ROOM MS-WATCHKEEPERS-SEAT (IN ROOMS) (DESC "Wachsitz") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-COLD-ROOF)  (EAST TO MS-WATCHMANS-TURN)
 (LDESC "Ein Wachbuch wurde dort abgelegt, wo ein zweites Kniepaar etwas von seinem Gewicht übernehmen könnte. Das Kalte Dach liegt im Westen, die Wachkehre im Osten.")>

<OBJECT MS-SLOTTED-JOURNAL (IN MS-WATCHKEEPERS-SEAT) (DESC "Wachbuch") (SYNONYM JOURNAL WACHBUCH BUCH) (ADJECTIVE SLOTTED)
 (FLAGS NDESCBIT READBIT) (ACTION MS-SLOTTED-JOURNAL-F)>

<ROOM MS-WATCHMANS-TURN (IN ROOMS) (DESC "Wachkehre") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-WATCHKEEPERS-SEAT)  (NORTH TO MS-ROOFTOP-BOWL)  (SOUTH TO MS-SKY-COURT)
 (LDESC "Das Wachfähnchen hängt hoch genug, um gesehen zu werden, ohne die Dachstufen passieren zu müssen. Der Weg gabelt sich nach Westen zum Wachsitz und nach Norden zur Dachmulde. Der Himmelshof liegt im Süden.")>

<OBJECT MS-WATCH-FLAG (IN MS-WATCHMANS-TURN) (DESC "Wachfahne") (SYNONYM FLAG WACHFAHNE WACHFLAGGE WACHFÄHNCHEN WACHFAEHNCHEN FAHNE FLAGGE FÄHNCHEN) (ADJECTIVE WATCH)
 (FLAGS NDESCBIT) (ACTION MS-WATCH-FLAG-F)>

<ROOM MS-SKY-COURT (IN ROOMS) (DESC "Himmelshof") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-WATCHMANS-TURN)  (DOWN TO MS-FAR-DAIS IF MS-DOME-DONE ELSE "Der Dachabkürzungsweg wartet auf einen stillen Test in der Prüfgalerie.")
 (LDESC "Eine aufgemalte Grundlinie folgt dem unteren Rand des Dachrahmens, ohne mit ihm aufzusteigen. Die Wachkehre liegt im Norden. Ein Serviceweg führt zum Fernpodest hinunter, obwohl er möglicherweise nicht offen ist.")>

<OBJECT MS-PAINTED-BASELINE (IN MS-SKY-COURT) (DESC "Grundlinie") (SYNONYM BASELINE GRUNDLINIE LINIE) (ADJECTIVE PAINTED)
 (FLAGS NDESCBIT) (ACTION MS-PAINTED-BASELINE-F)>

;"Loan returns. The drawer and the public label describe custody, not content."

<ROOM MS-RECEIVING-TABLE (IN ROOMS) (DESC "Annahmetisch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Restauratorin Mira Dace reibt altes Klebeband von einem Holztisch. Es löst sich in Rollen ab, so groß wie Bleistiftspäne. Vor ihr ist ein Rückgabezettel befestigt. Der Zugangspfad liegt südlich, die Anprobenische östlich und die Rückgabeschleuse nördlich.")
 (SOUTH TO MS-ACCESSION-WALK) (EAST TO MS-FITTING-BAY) (NORTH TO MS-RETURN-LOCK)
 (GLOBAL MS-LOAN-TOPIC)>

<OBJECT MS-WOODEN-TABLE (IN MS-RECEIVING-TABLE) (DESC "Holztisch")
 (SYNONYM TABLE TAPE HOLZTISCH TISCH) (ADJECTIVE WOODEN RECEIVING OLD)
 (FLAGS NDESCBIT) (ACTION MS-WOODEN-TABLE-F)>

<OBJECT MS-MIRA (IN MS-RECEIVING-TABLE) (DESC "Mira Dace")
 (SYNONYM MIRA DACE CONSERVATOR WOMAN RESTAURATORIN FRAU) (ADJECTIVE MIRA MUSEUM)
 (FLAGS NDESCBIT ACTORBIT ARTICLEBIT)
 (INTERACTIONS "TELL:MS-LOAN-TOPIC,MS-RETURN-SLIP") (ACTION MS-MIRA-F)>

<OBJECT MS-RETURN-SLIP (IN MS-RECEIVING-TABLE) (DESC "Rückgabezettel")
 (SYNONYM SLIP RECEIPT FORM INSTRUCTIONS RÜCKGABEZETTEL RUECKGABEZETTEL ZETTEL) (ADJECTIVE RETURN CLIPPED)
 (FLAGS NDESCBIT READBIT) (ACTION MS-RETURN-SLIP-F)>

<OBJECT MS-LOAN-TOPIC (IN LOCAL-GLOBALS) (DESC "Ausleihe")
 (SYNONYM LOAN LOANER AUSLEIHE LEIHE) (ADJECTIVE BORROWED LOAN)
 (FLAGS NDESCBIT)>

<ROOM MS-FITTING-BAY (IN ROOMS) (DESC "Anprobenische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine wollegefütterte Bank fängt alles auf, was rollt. Ein Haken ist leer, wo früher Hörkappen hingen. Der Annahmetisch liegt im Westen und die Besuchernische im Norden.")
 (WEST TO MS-RECEIVING-TABLE) (NORTH TO MS-PUBLIC-NICHE)>

<OBJECT MS-LOAN-CASE (IN MS-FITTING-BAY) (DESC "Leihschatulle")
 (SYNONYM CASE BOX LID COVER LEIHSCHATULLE SCHATULLE) (ADJECTIVE HINGED LOAN WOOL-LINED)
 (FLAGS TAKEBIT CONTBIT OPENBIT SEARCHBIT) (SIZE 2) (CAPACITY 8)
 (FDESC "Eine aufgeklappte Leihschatulle steht auf der Wolle geöffnet.")
 (LDESC "Eine Leihschatulle liegt hier.")
 (INTERACTIONS "PUT:MS-CUSTODY-DRAWER") (ACTION MS-LOAN-CASE-F)>

<OBJECT MS-EARCAP (IN MS-LOAN-CASE) (DESC "Porzellanhörkappe")
 (SYNONYM EARCAP CAP TIES STRAPS PORCELAIN PORZELLANHÖRKAPPE PORZELLANHOERKAPPE HÖRKAPPE KAPPE) (ADJECTIVE PORCELAIN BLUE TIED)
 (FLAGS NDESCBIT) (ACTION MS-EARCAP-F)>

<ROOM MS-RETURN-LOCK (IN ROOMS) (DESC "Rückgabeschleuse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hinter dieser Wand befindet sich die Rückseite der letzten öffentlichen Ausstellung. Ein niedriges Verwahrfach ist das Einzige, was hindurchpasst. Du kannst südlich zum Annahmetisch oder östlich um die Wand zur Besuchernische gehen.")
 (SOUTH TO MS-RECEIVING-TABLE) (EAST TO MS-PUBLIC-NICHE)>

<OBJECT MS-CUSTODY-DRAWER (IN MS-RETURN-LOCK) (DESC "Verwahrfach")
 (SYNONYM DRAWER TRAY SLOT CRADLE HANDLE VERWAHRFACH FACH SCHUBLADE) (ADJECTIVE CUSTODY RETURN LOW)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (CAPACITY 16)
 (INTERACTIONS "PUT:MS-LOAN-CASE") (CONTFCN MS-CUSTODY-CONT) (ACTION MS-CUSTODY-DRAWER-F)>

<ROOM MS-PUBLIC-NICHE (IN ROOMS) (DESC "Besuchernische") (FLAGS RLANDBIT ONBIT)
 (ACTION MS-PUBLIC-NICHE-F)
 (WEST TO MS-RETURN-LOCK) (SOUTH TO MS-FITTING-BAY)>

<OBJECT MS-CUSTODY-LABEL (IN MS-PUBLIC-NICHE) (DESC "Emailschild")
 (SYNONYM LABEL PLATE TAG NOTICE SIGN EMAILSCHILD SCHILD) (ADJECTIVE ENAMEL PUBLIC REVERSIBLE)
 (FLAGS NDESCBIT READBIT) (ACTION MS-CUSTODY-LABEL-F)>

;"The former transfer run shares walls with the old reading galleries."

<ROOM MS-GRILLE-LANDING (IN ROOMS) (DESC "Gitterabsatz") (FLAGS RLANDBIT ONBIT)
 (UP TO QUIET-HALL) (EAST TO MS-YOKE-FLOOR)
 (ACTION MS-GRILLE-LANDING-F)>

<OBJECT MS-TRANSFER-GRILLE (IN MS-GRILLE-LANDING) (DESC "Übergabegitter")
 (SYNONYM GRILLE BARS ÜBERGABEGITTER UEBERGABEGITTER GITTER) (ADJECTIVE TRANSFER IRON)
 (FLAGS NDESCBIT CONTBIT TRANSBIT) (CAPACITY 10) (ACTION MS-TRANSFER-GRILLE-F)>

<OBJECT MS-RUN-CYLINDER (IN MS-TRANSFER-GRILLE) (DESC "Transportwalze")
 (SYNONYM CYLINDER ROLLER TRANSPORTWALZE WALZE) (ADJECTIVE TRANSFER BEECH WOODEN)
 (FLAGS TAKEBIT) (SIZE 3) (INTERACTIONS "PUT-ON:MS-PATTERN-BED") (ACTION MS-RUN-CYLINDER-F)>

<ROOM MS-YOKE-FLOOR (IN ROOMS) (DESC "Jochkammer") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-GRILLE-LANDING) (EAST TO MS-PATTERN-DESK) (SOUTH TO MS-FORK-LANDING)
 (LDESC "Eine Handwinde steht neben dem Schlitz für zurückgebrachte Stücke. Ihre Achse führt westlich zum Gitterabsatz. Der Mustertisch liegt im Osten, der Boden neigt sich südlich zum Gabelabsatz.")>

<OBJECT MS-HAND-WINCH (IN MS-YOKE-FLOOR) (DESC "Handwinde")
 (SYNONYM WINCH CRANK SHAFT HANDWINDE WINDE) (ADJECTIVE HAND WOODEN)
 (FLAGS NDESCBIT TURNBIT) (ACTION MS-HAND-WINCH-F)>

<OBJECT MS-RELOAD-SLOT (IN MS-YOKE-FLOOR) (DESC "Rücklaufschlitz")
 (SYNONYM SLOT MOUTH RÜCKLAUFSCHLITZ RUECKLAUFSCHLITZ SCHLITZ) (ADJECTIVE RETURN RELOAD LOW)
 (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT) (CAPACITY 6) (ACTION MS-RELOAD-SLOT-F)>

<ROOM MS-FORK-LANDING (IN ROOMS) (DESC "Gabelabsatz") (FLAGS RLANDBIT ONBIT)
 (NORTH TO MS-YOKE-FLOOR) (WEST TO MS-FELT-CATCH) (EAST TO MS-DRY-BASKET)
 (ACTION MS-FORK-LANDING-F)>

<OBJECT MS-FORK-POINT (IN MS-FORK-LANDING) (DESC "Bronzegabel")
 (SYNONYM FORK POINT DIVERTER BRONZEGABEL GABEL) (ADJECTIVE BRONZE SWIVEL)
 (FLAGS NDESCBIT TURNBIT) (ACTION MS-FORK-POINT-F)>

<ROOM MS-FELT-CATCH (IN ROOMS) (DESC "Filzfang") (FLAGS RLANDBIT ONBIT)
 (EAST TO MS-FORK-LANDING) (DOWN TO MS-CORK-CORRIDOR)
 (LDESC "Eine Filztasche hängt schlaff am Ende des westlichen Astes. Sie kann einen Fall abfangen, ohne die Galerien darüber zu benachrichtigen. Der Gabelabsatz liegt im Osten. Die Stufen nach unten führen zum Korkgang.")>

<OBJECT MS-FELT-POCKET (IN MS-FELT-CATCH) (DESC "Filztasche")
 (SYNONYM POCKET BAG FELT FILZTASCHE TASCHE FILZ) (ADJECTIVE FELT PADDED)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 7) (ACTION MS-RUN-CATCH-F)>

<ROOM MS-DRY-BASKET (IN ROOMS) (DESC "Trockenkorb") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-FORK-LANDING) (NORTH TO MS-PATTERN-DESK)
 (LDESC "Der östliche Ast endet so hoch, dass alles, was er abliefert, eine gute Armlänge in einen Drahtkorb fällt. Der Korb ist innen zerkratzt und unten sauber. Der Gabelabsatz liegt im Westen, der Mustertisch im Norden.")>

<OBJECT MS-WIRE-BASKET (IN MS-DRY-BASKET) (DESC "Drahtkorb")
 (SYNONYM BASKET WIRE DRAHTKORB KORB) (ADJECTIVE WIRE DRY)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 7) (ACTION MS-RUN-CATCH-F)>

<ROOM MS-PATTERN-DESK (IN ROOMS) (DESC "Mustertisch") (FLAGS RLANDBIT ONBIT)
 (WEST TO MS-YOKE-FLOOR) (SOUTH TO MS-DRY-BASKET)
 (LDESC "Das alte Musterbett steht unter einem Papierschirm. Die Jochkammer liegt im Westen, der Drahtkorb im Süden.")>

<OBJECT MS-PATTERN-BED (IN MS-PATTERN-DESK) (DESC "Musterbett")
 (SYNONYM BED RUNNERS RUNNER DESK MUSTERBETT BETT) (ADJECTIVE PATTERN POLISHED)
 (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT) (CAPACITY 7) (ACTION MS-PATTERN-BED-F)>
