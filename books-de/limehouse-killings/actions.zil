;"District mechanisms."
<ROUTINE LH-FOG-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Jemand hat die Nebellinse von Hand gedreht, um an die Markierung auf ihrer Halterung zu kommen." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Eine Klappe an der Halterung gibt eine Kreidenotiz frei: Vom Ufer auf den kurzen Schlag antworten, nie auf den langen." CR> <RTRUE>)>>

<ROUTINE LH-BONDED-STEPS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Gebührenkasten hat einen Klappdeckel und einen Schlitz, durch den gerade ein Penny passt." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Darin liegen Fahrkarten für späte Überfahrten, an beiden Ecken gelocht. Nach acht Uhr benutzte niemand den Schalter. Bezahlt wurde an Bord." CR> <RTRUE>)>>

<ROUTINE LH-BOUGH-FERRY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Rudergestell ist nach Hausnummern geordnet. Darunter hängt eine kleine Leiste aus Kupfer." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "Das späte Boot gehört zur Nummer neun in der Gasse des Doktors. Jemand hat nasse Stiefelspuren vom zugehörigen Ruderblatt gewischt." CR> <RTRUE>)>>

<ROUTINE LH-MOORING-QUAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Streifen Flusseis klebt am Rand der Tafel und verdeckt einen Teil der Bleistiftzeile." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <SETG LH-HOUR T> <TELL "Die Fährliste verzeichnet nach neun Uhr eine einzige bezahlte Rückfahrt. Das Boot fuhr nur bis zum Westtor von Ashworth Manor." CR>)> <RTRUE>)>>

<ROUTINE LH-COAL-RAMP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Eisenöse hat eine flache Kante, über die man ein Segeltuch straff ziehen könnte." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Ein frischer schwarzer Wollfaden löst sich. Das Boot war abgedeckt, obwohl das Wetter schon aufklarte." CR> <RTRUE>)>>

<ROUTINE LH-CANDLE-DOCK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "An der Skala zählte man die kurzen Schläge zwischen den Klopfzeichen beim Anlegen." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Der letzte Eintrag ist zu spät für die Geschichte, die man dir im Herrenhaus erzählt hat. Jemand hat die Zeit auf die Minute genau festgehalten." CR> <RTRUE>)>>

<ROUTINE LH-WINCH-BANK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Zähne der Seiltrommel sind auf einer Seite blanker. Nach langem Stillstand wurde das Seil ein Stück nach innen gewickelt." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Als die Rolle greift, verschwindet der abgewetzte Knoten unter einem Tuchstreifen. Auf einem Kärtchen steht, zu welchem Anleger die Quittung vom Uferbüro gehört." CR> <RTRUE>)>>

<ROUTINE LH-TICKET-BENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das ist die Hälfte einer Rückfahrkarte. Die Risskante könnte genau an den entsprechenden Quittungsabschnitt passen." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,LH-TICKET-BENCH-PROP ,WINNER>>>
        <TELL "Am Rand siehst du, wie jemand nach der Ausgabe aus einer kurzen Kerbe eine lange gemacht hat." CR> <RFALSE>)>>

<ROUTINE LH-STRAND-OFFICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "In der Quittungsmappe liegen die Gegenabschnitte der späten Fahrkarten. Auf der Fährliste am Anlegekai steht die Vergleichszeit." CR> <RTRUE>)
       (<VERB? READ>
        <COND (,LH-FERRY-PROVED <TELL "Die richtige Fährzeit und das geänderte Ziel stehen bereits in deinen Notizen." CR>) (<NOT <AND ,LH-HOUR <IN? ,LH-TICKET-BENCH-PROP ,WINNER>>> <TELL "Das Register enthält zu viele Einträge. Lies zuerst die Fährliste am Anlegekai und bring die Rückfahrkarte von der Fahrkartenbank mit." CR>) (T <SETG LH-FERRY-PROVED T> <TELL "Die Fährkarte passt genau an den Gegenabschnitt. Die korrigierte Nummer bezeichnet eine Fahrt nach neun Uhr zum Westtor von Ashworth Manor. Der Fahrgast hat nur mit M unterschrieben." CR>)> <RTRUE>)>>

<ROUTINE LH-COACH-MOUTH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine handbreite Schleifspur zieht sich zum Rand, als hätte jemand ein Rad seitwärts gezerrt." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Die Spur ist feucht. Zum Wenden hat jemand die Kutsche vorn herumgezogen. Durchs Tor ist sie dabei nicht gefahren." CR> <RTRUE>)>>

<ROUTINE LH-NIGHT-COACH-YARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Unter dem Trittbrett ist Schlamm getrocknet. Von oben bekommt ein Kutscher die Stelle beim Absteigen nicht zu sehen." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "Das ist heller Lehm vom Flussufer. Der Kies beim Herrenhaus sieht anders aus. Ein Fahrgast könnte außerhalb des Anwesens zugestiegen sein." CR> <RTRUE>)>>

<ROUTINE LH-WHEEL-LOFT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Radschuh lässt sich anheben. In dieser Stellung passt eine dünne Platte über das Rad." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Innen verläuft ein halbmondförmiger Kratzer, wie von einem abgebrochenen Nabennagel. Ein Rad von hier könnte dieselbe Spur zweimal auf der Kutschstraße hinterlassen haben." CR> <RTRUE>)>>

<ROUTINE LH-MEWS-BLIND-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die unteren Lamellen sind so gestellt, dass man die Gasse sieht, während die Straßenlaternen verdeckt bleiben." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Durch den ersten Spalt siehst du die Stelle, an der die Radspur die Rinne des Lieferkarrens kreuzt. Die Kutsche fuhr später vorbei." CR> <RTRUE>)>>

<ROUTINE LH-TACK-SLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Führriemen ist am frisch gekürzten Ende glatt. Weiter hinten ist er ausgefranst, wo ein angebundenes Tier daran gezerrt hat." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Jemand wollte das Tier lautlos führen. Die Messingteile, die geklimpert hätten, wurden sauber abgetrennt und der Riemen festgebunden." CR> <RTRUE>)>>

<ROUTINE LH-LIVERY-COUNTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Fahrten sind nach Zielort eingetragen. Eine Zeile wurde mit frischer Tinte überschrieben." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Die Abholung des Arztes wurde ans Flussufer verlegt, nachdem die Hauskutsche längst zum Herrenhaus hätte zurückfahren sollen. Die zweite Fahrt taugt als Alibi nicht mehr." CR> <RTRUE>)>>

<ROUTINE LH-ADJOINING-FORGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Scharnierlehre wurde verstellt, als das letzte Scharnier noch heiß war." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "Eine feine Schrägnut neben der Lehre ist breit genug für die lose Nummernplatte der Kutsche. Jemand hat ein Stück von der Platte abgetrennt. Die ursprüngliche Nummer lässt sich nicht mehr lesen." CR> <RTRUE>)>>

<ROUTINE LH-HORSE-TROUGH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Griff läuft leicht, bis auf die letzte Vierteldrehung." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Unter einer schwarzen Schnur ist Feuchtigkeit am Kragen hochgezogen. Auf einer Seite klebt frisch getrockneter Lehm wie am Trittbrett." CR> <RTRUE>)>>

<ROUTINE LH-STABLE-PASSAGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein loser Riemen hält den Deckel zu. Ein Schloss gibt es nicht." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Der Riemen ist um einen Anhänger für das letzte Stück der Gepäckfahrt gewickelt. Auf ihm stehen zwei Zielstempel. Den zweiten hat jemand hastig mit Teer verschmiert." CR> <RTRUE>)>>

<ROUTINE LH-APOTHECARY-FRONT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Skala zeigt kleine Bruchteile einer Unze. Sie taugt für ein schmales Päckchen. Eine ganze Flasche wäre zu schwer." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Die letzte Schublade ist leer. Ein Stammkunde hätte eine passende Probe entnehmen können, ohne dass sich am angezeigten Gewicht etwas geändert hätte." CR> <RTRUE>)>>

<ROUTINE LH-GLAZER-S-BENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die kleine Lehre misst die spitz zulaufenden Korken, die für Arzneifläschchen auf Maß geschnitten werden." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Die Lehre hakt an einem roten Fleck, wo ein größerer Korken nachgeschnitten wurde. Das Fläschchen aus dem Herrenhaus war kein gewöhnliches Messglas." CR> <RTRUE>)>>

<ROUTINE LH-GLASS-COUNTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Bestellnummer war schon aufgedruckt, als man das Etikett für die Flasche zurechtschnitt." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Es gibt zwei Bestellungen mit derselben Nummer. Die zweite wurde auf einen anderen Käufer ausgestellt." CR> <RTRUE>)>>

<ROUTINE LH-BOTTLE-RINSE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Am Boden eines Abflusses verläuft eine saubere Nut." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "Gleich unter der Nut steckt in noch warmem Wachs der Abdruck der letzten Chargennummer. So lässt sich die Lieferung auch ohne Etikett zurückverfolgen." CR> <RTRUE>)>>

<ROUTINE LH-DOSAGE-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf dem Merkblatt steht, wie man nahezu gleiche Etiketten unterscheidet. Der Drucker hat für das Gericht einen Abzug behalten." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <SETG LH-DUPLICATE-READ T> <TELL "Die Nummer 17 gehörte zu einem harmlosen Stärkungsmittel. Die abgelöste Ecke stammt von einem späteren Nachdruck, der genauso aussehen sollte." CR>)> <RTRUE>)>>

<ROUTINE LH-COLE-S-OFFICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf dem Bestellabschnitt sind bis auf eine alle Zeilen gestrichen. Der kleine Stempel nennt Uhrzeit und Gewicht." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,LH-COLE-S-OFFICE-PROP ,WINNER>>>
        <TELL "Das Papier löst sich wie feuchter Stoff. Unter der letzten Uhrzeit ist ein M eingeprägt, genau wie auf den Briefen des Arztes." CR> <RFALSE>)>>

<ROUTINE LH-CORK-CELLAR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Trommel sortiert zwei Korkengrößen zugleich. Ein Fach ist mit einem schmalen nummerierten Zettel verstopft." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "An der nächsten Rastung rollt sich der Zettel aus. Er nennt ein fehlerhaftes Fläschchen, dessen Mündung gleich unter dem Rand eine Kerbe haben muss." CR> <RTRUE>)>>

<ROUTINE LH-SEALER-ANNEX-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Fläche ließe sich mit einem geprägten Bestellabschnitt vergleichen. Die Spuren, die Finger bei der Arbeit hinterlassen hätten, fehlen." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Die Zahlen sind spiegelverkehrt geschnitten. Die frische Farbe auf dem Bestellabschnitt stammt von einem nachgemachten Stempel, der anderswo benutzt wurde." CR> <RTRUE>)>>

<ROUTINE LH-BOND-CELL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Unerledigte Bestellungen sind grün gestrichen, berechnete Proben schwarz. Neben dem ungestrichenen Doppeleintrag fehlt der Name." CR> <RTRUE>)
       (<VERB? READ>
        <COND (,LH-DRUG-PROVED <TELL "Du hast die doppelte Bestellung schon verglichen und in deinen Notizen festgehalten." CR>) (<NOT <AND ,LH-DUPLICATE-READ <IN? ,LH-COLE-S-OFFICE-PROP ,WINNER>>> <TELL "Die Zahlen sind lesbar, doch die Doppelbestellung sagt für sich genommen wenig aus. Lies das Merkblatt und such im Büro nach dem Bestellabschnitt." CR>) (T <SETG LH-DRUG-PROVED T> <TELL "Der Bestellabschnitt belegt, dass nach Ladenschluss erneut gewogen wurde. Der Arzt bediente die Waage selbst. Die ursprüngliche Bestellung blieb unverändert." CR>)> <RTRUE>)>>

<ROUTINE LH-RATES-VESTIBULE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Drei Grundstücke wurden einzeln unter ihren Straßenanschriften geführt. Das Konto des Herrenhauses taucht bei keinem davon auf." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Eine Abgabe betrifft eine Treppe außerhalb des Haupthauses, die unter der Innenwand des Arbeitszimmers weiterführt." CR> <RTRUE>)>>

<ROUTINE LH-COUNTER-OFFICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das unterste Registerblatt wurde sauber herausgeschnitten. Unter H ist ein klebriger Falz zurückgeblieben." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "Im Falz steht kopfüber ein Hausname. So hat ein Schreiber ein Grundstück, für das noch Abgaben fällig waren, einem anderen Steuerzahler zugeschlagen." CR> <RTRUE>)>>

<ROUTINE LH-COPY-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Rahmen klemmt zwei Originale so genau ein, dass ihre Falten übereinanderliegen sollten." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "Beim Schließen verspringt die Falte. Jemand hat das Abgabenbuch neu versiegelt und dabei eine fremde Unterschriftsseite eingeheftet." CR> <RTRUE>)>>

<ROUTINE LH-SEAL-PRESS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Abdruck ist nur von der Unterseite der unteren Platte zu lesen." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Als du die Platte wendest, hebt sich vom frischen Blei ein sehr viel jüngeres Prüfjahr ab. Der ältere Verkauf kann mit diesem Abdruck nicht beglaubigt worden sein." CR> <RTRUE>)>>

<ROUTINE LH-SUBLEASE-CAGES-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Hinter dem trüben Glas lässt die dünne Klappe eine Ecke der eingetragenen Bekanntmachung frei." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Keiner durfte das Anwesen baulich verändern, mit einer Ausnahme. In einer Fußnote steht der Name eines Hypothekengläubigers." CR> <RTRUE>)>>

<ROUTINE LH-INQUEST-DESK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Schrift hat so tiefe Spuren hinterlassen, dass sie bei seitlichem Licht lesbar wird." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "Hier wurde eine Frage ohne Namenszug festgehalten: Konnte der Besucher gehen, ohne die Tür des Arbeitszimmers zu öffnen? Im öffentlichen Raum wurde sie nie gestellt." CR> <RTRUE>)>>

<ROUTINE LH-COPY-LEDGER-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf der Zeichnung steht eine neu errichtete Innenwand über einer schmalen Dienstbotentreppe." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,LH-COPY-LEDGER-ROOM-PROP ,WINNER>>>
        <TELL "Die Linien der falschen Wand reichen nicht bis zum alten Fußboden. An einem Ende steht: ZUGANG ERHALTEN." CR> <RFALSE>)>>

<ROUTINE LH-PLANS-WELL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Zylinder enthält einen Plan, der sich mit einer Abschrift der Vermessung zur Deckung bringen lässt." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <COND (,LH-STAIR-PROVED <TELL "Der beglaubigte Plan und die Abschrift belegen, dass der Gang absichtlich weggelassen wurde. Du hast den Vergleich schon notiert." CR>) (<NOT <IN? ,LH-COPY-LEDGER-ROOM-PROP ,WINNER>> <TELL "Hol die Abschrift der Vermessung vom Tisch im Abschriftenraum. Erst mit ihr lässt sich die Planrolle ordentlich vergleichen." CR>) (T <SETG LH-STAIR-PROVED T> <TELL "Die Maße stimmen mit der Abschrift überein. Im Original hat ein Architekt einen zweiten Durchgang abgezeichnet. In der Fassung für die Hausbewohner fehlt er." CR>)> <RTRUE>)>>

<ROUTINE LH-DEBT-CLERK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Liste führt zwei Schuldscheine unter demselben Gläubiger auf, ohne seinen Namen zu wiederholen." CR> <RTRUE>)
       (<VERB? READ>
        <COND (,LH-DEBT-TRACED <TELL "Mit der Liste des Schreibers hast du die versteckte Treppe den beiden Schulden bereits zugeordnet." CR>) (<NOT ,LH-STAIR-PROVED> <TELL "Die Liste sagt dir, wer den Schuldschein hielt. Welchen Weg man sich damit sicherte, zeigt erst der Vergleich an der Planrolle." CR>) (T <SETG LH-DEBT-TRACED T> <TELL "Die eingezeichnete Treppe gehörte zur Sicherheit für die Schulden. Wenn das öffentlich würde, verlöre der Arzt sein Haus und seine Zulassung." CR>)> <RTRUE>)>>

<ROUTINE LH-MARKET-MOUTH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "An der weichen Messingmarke in Form eines Fisches erkennt man auf dem Dochtmarkt eine Nachtlieferung." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Die breite Kante hat eine Kerbe. Am Fluss würde die Marke als leerer Scheffel gelten, gleichgültig, was der Bote tatsächlich dabeihätte." CR> <RTRUE>)>>

<ROUTINE LH-MARROW-STALL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Strebe lässt sich zurückhaken, ohne dass die ganze Markise herunterkommt." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Unter dem zurückgefalteten Stoff liegt ein Stapel geliehener, leerer Arzneikisten. Ein Laufbursche mit so einer Kiste unter dem Arm würde kaum auffallen." CR> <RTRUE>)>>

<ROUTINE LH-BAKERS-CORNER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Bäckerei schreibt Fahrten in die Gasse des Arztes erst nach den gewöhnlichen Bestellungen an." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Die Fahrt für heute Abend wurde gestrichen, als das Brot schon unterwegs war. Ein Zeuge wartete in der Gasse. Den Arzt sah er nicht kommen." CR> <RTRUE>)>>

<ROUTINE LH-CHANDLERY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Docht ist viel gröber als der einer Kerze, die man ins Fenster stellen würde." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Am Ende riecht die Schnur nach nassem Teer. Der Docht brannte auf einem Boot." CR> <RTRUE>)>>

<ROUTINE LH-FLOWER-SHED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die welken Blüten riechen scharf nach Erde, noch ehe man sie zerreibt." CR> <RTRUE>)
       (<VERB? SMELL>
        <TELL "An einem gespaltenen Stängel war ein Frachtzettel befestigt. Den starken Geruch, den die Zeugen im Arbeitszimmer bemerkten, könnte jemand absichtlich dorthin gebracht haben." CR> <RTRUE>)>>

<ROUTINE LH-SCALE-SHED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Keil hindert die kleinere Waagschale daran, in ihre Ruhelage zurückzukehren." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "Ein Kreidestrich zeigt die Abweichung. Jemand hat auf der leeren Seite ein winziges Päckchen gewogen, ohne dass der Ausschlag sichtbar wurde." CR> <RTRUE>)>>

<ROUTINE LH-LANE-CROSS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Blau sind die Lieferungen vor dem Nebel, rot die Aufträge, die nach Einbruch der Dunkelheit neu vergeben wurden." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Der Stall und die Praxis erhielten nach neun je einen neuen Lieferauftrag. Dieselbe Hand hat den Namen auf die Fährkarte geschrieben." CR> <RTRUE>)>>

<ROUTINE LH-CRATE-WALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "An der vom Holz abgewandten Kante steckt ein Span hellgrüner Farbe." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Wenn du die Kante abreibst, kommt ein großes A zum Vorschein. Die Kiste stand zuletzt am Fenster von Ashworth Manor." CR> <RTRUE>)>>

<ROUTINE LH-FIRE-BASKET-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Jemand hat nur das Ende mit der Anschrift ins Feuer gehalten. Am anderen Ende ist die Zählung des Marktes noch zu lesen." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,LH-FIRE-BASKET-PROP ,WINNER>>>
        <TELL "Die erhaltenen Ziffern stimmen mit der markierten Bestellung in der Apotheke überein. Zur gewöhnlichen Brotfahrt gehören sie nicht." CR> <RFALSE>)>>

<ROUTINE LH-LOWER-WALL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Fassung sitzt auf Kniehöhe. Dort hätte eine alte Außentrittstufe hineingepasst." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "Unter dem Rand liegen frische Stahlsplitter. Jemand hat gestern Nacht die Stufe benutzt und sie anschließend von der öffentlichen Seite abgenommen." CR> <RTRUE>)>>

<ROUTINE LH-WALLED-BEDS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Sichtschutz läuft zwischen zwei eisernen Anschlägen. An einem ist frischer Roststaub abgerieben." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "In dieser Stellung verdeckt der Sichtschutz das einzige erleuchtete Fenster gegen die Kutschstraße. Im Garten hätte man das Haus beobachten können, ohne sich vor dem Licht abzuzeichnen." CR> <RTRUE>)>>

<ROUTINE LH-SEED-LOFT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf dem Deckel steht in ruhiger, gerader Schrift: NICHT FÜR DIE KÜCHE." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Der Zettel unter dem Deckel nennt das Versteck für die bitteren Stecklinge. Es liegt von den Haushaltstöpfen getrennt und ist von der Gasse aus erreichbar." CR> <RTRUE>)>>

<ROUTINE LH-FRUIT-WALL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die äußere Halterung ist nur in eine Richtung verbogen." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Jemand hat sie mit Kraft zum Haus hin gezogen. Von einer zweiten Gabel ist die Farbe abgeschabt, genau in Höhe eines Stiefels beim Hinaufsteigen." CR> <RTRUE>)>>

<ROUTINE LH-WEST-TOOL-CELL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Unter der Bank steckt jeder Werkzeugstiel in einem Loch in der Eichenleiste." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "Hinten reicht das Gestell nicht ganz bis zur Wand. Darunter liegt zerknüllte Wolle. Hier hat die Haushälterin Arbeitskleidung für einen Gast versteckt." CR> <RTRUE>)>>

<ROUTINE LH-DRAIN-WALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das kantige Ende öffnet das Kontrollgitter, ohne die übrige Rinne anheben zu müssen." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Auf der trockenen Unterseite sitzt der Abdruck eines Absatzes mit fehlender Ecke. Dieselbe Spur setzt sich in Richtung der Außenwand der verborgenen Treppe fort." CR> <RTRUE>)>>

<ROUTINE LH-COLD-PEACH-HOUSE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Netz war am unteren Rahmen aufgerollt, um die jungen Früchte zu beschatten." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "In den Maschen hat sich ein grüner Flügel verfangen, die getrocknete Haut eines Stecklings aus dem Gewächshaus. Das Netz wurde versetzt." CR> <RTRUE>)>>

<ROUTINE LH-KEEPER-STEPS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Taschen hängen unterschiedlich weit herunter. Eine Naht ist hastig genäht." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "Der alte Gärtner steckte Quittungen in die linke Tasche. Der trockene Papierstreifen nennt einen Besucher von der Adresse des Arztes. Die Kosten gingen an das Gewächshaus." CR> <RTRUE>)>>

<ROUTINE LH-BOUNDARY-ALCOVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "An dem gebogenen Eisen könnte ein gespanntes Drahtseil hängen, ohne den Zaun zu verziehen." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Du ertastest einen Haken, den man weder vom Garten noch von der Straße aus sieht. Daran hängt der Draht für den Ersatzschlüssel." CR> <RTRUE>)>>

<ROUTINE LH-WATCH-NICHE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Nach dem öffentlichen Glockenschlag tickt die Uhr eine Minute lang doppelt, um die Nachzeit zu zählen." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "Die Wachuhr geht gegenüber der Uhr im Herrenhaus vier Minuten vor. So lässt sich ein Rundgang zu einer Zeit eintragen, die anderswo erkennbar nicht stimmen kann." CR> <RTRUE>)>>

<ROUTINE LH-WATCH-KITCHEN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Gusseisen ist auf der Seite abseits vom Rohr noch am wärmsten. Dort saß wohl nur ein Wachmann." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Unter deiner Hand ertastest du eine Vertiefung voller abgebrannter Streichhölzer. Der Wachmann war schon lange wach, ehe es Mitternacht wurde." CR> <RTRUE>)>>

<ROUTINE LH-WOMEN-S-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "In den Zeilen steht, wer auf Nachrichten wartete und welche öffentlich gegebenen Zusagen nach drinnen weitergetragen wurden." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "Ein später Besucher fragte nach der Bibliothek. Man sagte ihm, der Verletzte sei noch wach. Ob der Arzt im Haus war, wollte der Besucher nicht wissen." CR> <RTRUE>)>>

<ROUTINE LH-WITNESS-COURT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die flache Wölbung macht niedrige Gegenstände für jemanden auf der anderen Seite des Tors sichtbar." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Nach unten gekippt zeigt der Reflektor nur die untere Kutschstufe. Von draußen konnte die Zeugin dort durchaus eine behandschuhte Hand gesehen haben." CR> <RTRUE>)>>

<ROUTINE LH-TAPE-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Metallschale ist mit dünnem Packpapier ausgeschlagen, das auf einer Seite bedruckt ist." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "Zwei Geschäftszettel liegen nebeneinander auf dem Papier: einer von der Apotheke, einer vom Schuldenschreiber. Jemand überbrachte regelmäßig Nachrichten für beide." CR> <RTRUE>)>>

<ROUTINE LH-PORTICO-FLAT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Ring lässt sich von der Schiene lösen. Dann hängt eine Hälfte des Vorhangs frei herab." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Von hier aus konnte eine Zeugin den oberen Korridor im Blick behalten, ohne von unten gesehen zu werden. Eine frische Kerbe im inneren Sims zeigt, wo sie sich auf die Zehenspitzen stellte." CR> <RTRUE>)>>

<ROUTINE LH-WORK-BENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Mit der Schablone lässt sich der Stempel spiegelverkehrt übertragen, ohne seine glatte Vorderseite noch einmal aufsetzen zu müssen." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Im Karton stehen Initialen und die Adresse der Praxis. Ein weggeworfenes Briefsiegel hätte jemand für das Zeichen einer Einladung halten können." CR> <RTRUE>)>>

<ROUTINE LH-COMMON-TABLE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die schriftliche Aussage nennt eine unabhängige Zeugin und ihren Standort. Sie beschuldigt niemanden, den sie von dort nicht sehen konnte." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,LH-COMMON-TABLE-PROP ,WINNER>>>
        <TELL "Der Verschluss ist nach innen gefaltet. Die Zeugin konnte anonym bleiben, bis sich jemand bereitfand, ihren Namen in die öffentliche Akte aufzunehmen." CR> <RFALSE>)>>

<ROUTINE LH-DELIVERY-STAIR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Klappleiste ist für Aussagen statt Briefe gedacht. Man kann Beweise einwerfen, ohne zu sehen, wessen Hand sie abgibt." CR> <RTRUE>)
       (<VERB? OPEN>
        <COND (,LH-WITNESS-LOGGED <TELL "Die unterschriebene Aussage ist sicher. Ihren Inhalt hast du in deinen Notizen festgehalten." CR>) (<NOT <IN? ,LH-COMMON-TABLE-PROP ,WINNER>> <TELL "Für die Akte ist eine Unterschrift nötig. Bring die unversehrte Aussage vom Gemeinschaftstisch." CR>) (T <SETG LH-WITNESS-LOGGED T> <TELL "Du schiebst ihre Aussage unter die Halteleiste. Die Unterschrift bleibt unversehrt. Der Schreiber kann sie einsehen, auch wenn die Zeugin nicht zum Herrenhaus kommt." CR>)> <RTRUE>)>>

;"Main manor and investigation."
<SYNTAX TURN OBJECT = V-SPIN>

; === ACTION ROUTINES ===

; --- Evidence Object Actions ---

<ROUTINE TELEGRAM-F ()
    <COND (<VERB? EXAMINE READ>
           <TELL "Lady Ashworths Nachricht lautet: „Fangen Sie mit dem an, was das verschlossene Zimmer nicht verbergen konnte. Ashworth beschriftete jeden seiner privaten Verschlüsse mit dem Namen der betreffenden Person.“ Darunter hat sie geschrieben: „Hudson hat den Kessel aufgesetzt. Er behauptet, mit kalten Händen lasse sich kein Fall lösen.“" CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Nasses Papier und ganz schwach Veilchenwasser. Wer den Nachsatz mit Bleistift hinzugefügt hat, trug Parfüm am Handgelenk." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Das Papier ist weich vor Feuchtigkeit. Dort, wo der Stein darauf lag, ist der Nachsatz zu einem grauen Daumenabdruck verschmiert." CR>
           <RTRUE>)
          (<VERB? BURN>
           <TELL "Du könntest das Telegramm noch brauchen. Lady Ashworth hat ihre Worte sorgfältig gewählt." CR>
           <RTRUE>)>>

<ROUTINE DEAD-LETTER-F ()
    <COND (<VERB? EXAMINE READ>
           <TELL "In dem Brief steht: „Mein lieber Dr. Moriarty, ich weiß, was Sie getan haben. Falls Sie bis Freitag kein Geständnis ablegen, werde ich Sie bei Scotland Yard anzeigen. Lord Ashworth“" CR>
           <COND (<NOT ,DEAD-LETTER-FOUND>
                  <SETG DEAD-LETTER-FOUND T>
                  <SETG EVIDENCE-FOUND <+ ,EVIDENCE-FOUND 1>>
                  <SCORE-UPD 10>
                  <CHECK-CASE-PROGRESS>)>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Altes Papier, Siegelwachs und Pfeifenrauch. So riecht der Brief eines Mannes, der bis spät in die Nacht geschrieben hat." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "An den Falten ist das Papier weich. Ashworth hat den Brief wohl oft auseinander- und wieder zusammengefaltet, ehe er ihn beiseitelegte." CR>
           <RTRUE>)
          (<VERB? OPEN>
           <TELL "Die Lasche wurde nie versiegelt. Ashworth faltete den Brief für den Umschlag, schickte ihn aber nie ab." CR>
           <RTRUE>)
          (<VERB? BURN>
           <TELL "Lady Ashworth hat bereits einen Entwurf des Briefs verbrannt. Du wirst den zweiten nicht auch noch verbrennen." CR>
           <RTRUE>)>>

<ROUTINE BLOOD-STAINED-KNIFE-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Getrocknetes Blut verdunkelt die schmale Klinge. Das ist ein Chirurgenmesser, viel feiner als Tischbesteck. Am Griff ist ein kleines M eingraviert." CR>
           <COND (<NOT ,KNIFE-FOUND>
                  <SETG KNIFE-FOUND T>
                  <SETG EVIDENCE-FOUND <+ ,EVIDENCE-FOUND 1>>
                  <SCORE-UPD 10>
                  <CHECK-CASE-PROGRESS>)>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Du nimmst das Messer vorsichtig an dich. Es könnte wichtig sein." CR>
           <MOVE ,BLOOD-STAINED-KNIFE ,WINNER>
           <FCLEAR ,BLOOD-STAINED-KNIFE ,NDESCBIT>
           <FSET ,BLOOD-STAINED-KNIFE ,TOUCHBIT>
           <COND (<NOT ,KNIFE-FOUND>
                  <SETG KNIFE-FOUND T>
                  <SETG EVIDENCE-FOUND <+ ,EVIDENCE-FOUND 1>>
                  <SCORE-UPD 10>
                  <CHECK-CASE-PROGRESS>)>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Unter den nassen Blättern riecht die Klinge nach altem Eisen." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Du fasst nur das äußerste Ende des Griffs an. Lestrade will die Klinge sicher in dem Zustand sehen, in dem du sie gefunden hast." CR>
           <RTRUE>)>>

<ROUTINE LOCKED-BOX-F ()
    <COND (<VERB? SPIN>
           <COND (,LOCKED-BOX-OPENED <TELL "Die Scheibe steht bereits auf MORIARTY. Der Deckel ist entriegelt." CR>)
                 (T <TELL "Die Scheibe rastet bei jedem Namen leise ein. Auf welchen Namen stellst du sie? Lady Ashworth, Mr. Hudson oder Dr. Moriarty?" CR>)>)
          (<VERB? EXAMINE READ>
           <COND (,LOCKED-BOX-OPENED
                  <COND (<FSET? ,LOCKED-BOX ,OPENBIT>
                         <TELL "Das Kästchen steht offen. Zwischen dem eingravierten Brief, der Blüte und den Schuldposten zeigt die Scheibe auf MORIARTY.">
                         <COND (<IN? ,BANK-STATEMENT ,LOCKED-BOX> <TELL " Darin liegt ein Kontoauszug.">)>)
                        (T
                         <TELL "Der Deckel liegt auf. Auf der Scheibe steht noch MORIARTY und der Riegel ist zurückgezogen.">)>
                  <CRLF>
                  <RTRUE>)>
           <TELL "Das Kästchen hat kein Schlüsselloch. Auf der Drehscheibe stehen drei Namen: Lady Ashworth, Mr. Hudson und Dr. Moriarty. Den Rand zieren kleine Gravuren: ein versiegelter Brief, eine violette Blüte und Schuldposten. Nur der Name, auf den alle drei Hinweise passen, öffnet das Kästchen." CR>
           <SETG BOX-CLUE-SEEN T>
           <RTRUE>)
          (<VERB? TURN ALIGN>
           <COND (,LOCKED-BOX-OPENED
                  <TELL "Der Deckel ist entriegelt; das Zifferblatt hat seine Arbeit getan." CR>
                  <RTRUE>)
                 (<OR <EQUAL? ,PRSI ,DR-MORIARTY>
                      <EQUAL? ,PRSI ,MORIARTY-TOPIC>>
                  <COND (<AND ,DEAD-LETTER-FOUND
                              ,POISON-IDENTIFIED
                              ,SECRET-LEDGER-FOUND>
                         <TELL "Du stellst die Scheibe auf MORIARTY. Ein Brief, Eisenhut und Schulden. Unter deinen Fingern rastet das Schloss ein. Im Kästchen liegt ein Kontoauszug." CR>
                         <SETG LOCKED-BOX-OPENED T>
                         <FSET ,LOCKED-BOX ,OPENBIT>
                         <MOVE ,BANK-STATEMENT ,LOCKED-BOX>
                         <FSET ,BANK-STATEMENT ,NDESCBIT>)
                        (<NOT ,DEAD-LETTER-FOUND>
                         <TELL "An der Gravur des versiegelten Briefs hakt die Scheibe. Durchsuche Ashworths Schreibtisch und lies seine Briefe." CR>)
                        (<NOT ,POISON-IDENTIFIED>
                         <TELL "An der Gravur der violetten Blüte hakt die Scheibe. Vergleiche die Giftflasche mit den beschrifteten Pflanzen im Gewächshaus, um die Herkunft des Gifts zu belegen." CR>)
                        (T
                         <TELL "An der Gravur der Schuldposten hakt die Scheibe. Lies das Kontobuch in der Bibliothek." CR>)>
                  <RTRUE>)
                 (T
                  <TELL "Die Drehscheibe rutscht zurück auf das leere Feld. Dieser Name passt nicht zu allen drei Gravuren." CR>
                  <RTRUE>)>)
          (<VERB? OPEN UNLOCK>
           <COND (<FSET? ,LOCKED-BOX ,OPENBIT>
                  <TELL "Das Kästchen steht schon offen." CR>)
                 (<AND ,LOCKED-BOX-OPENED <VERB? OPEN>>
                  <FSET ,LOCKED-BOX ,OPENBIT>
                  <TELL "Du hebst den Deckel wieder an. Der Riegel gibt nach, ohne dass du die Scheibe drehen musst.">
                  <COND (<IN? ,BANK-STATEMENT ,LOCKED-BOX>
                         <TELL " Der Kontoauszug ist immer noch drin.">)>
                  <CRLF>)
                 (,LOCKED-BOX-OPENED
                  <TELL "Der Deckel ist entriegelt. Du kannst ihn anheben und hineinschauen." CR>)
                 (T
                  <TELL "Ein Schlüsselloch gibt es nicht. Der Verschluss ist die Namensscheibe. Untersuche das Kästchen und stell die Scheibe auf einen Namen." CR>)>
           <RTRUE>)
          (<VERB? LOOK-INSIDE>
           <COND (<NOT <FSET? ,LOCKED-BOX ,OPENBIT>> <TELL CTHE ,LOCKED-BOX " ist geschlossen" ,PERIOD>)
                 (<FIRST? ,LOCKED-BOX>
                  <TELL "Im Kästchen liegt:" CR>
                  <PRINT-CONTENTS ,LOCKED-BOX>)
                 (T <TELL CTHE ,LOCKED-BOX " ist leer" ,PERIOD>)>
           <RTRUE>)
          (<VERB? CLOSE>
           <COND (<FSET? ,LOCKED-BOX ,OPENBIT>
                  <FCLEAR ,LOCKED-BOX ,OPENBIT>
                  <TELL "Du senkst den Deckel. Die Scheibe bleibt auf MORIARTY stehen." CR>)
                 (T <TELL "Der Deckel ist bereits geschlossen." CR>)>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Kalter Ruß vom Rost und ein wenig Maschinenöl am Zifferblatt." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Man klopft auf den Deckel und hört zu. Etwas Papier verschiebt sich nach innen, aber nichts klappert." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Die Box antwortet mit dem flachen Klopfen von dickem Messing." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Gravuren sind scharf unter der Fingerspitze, und das Zifferblatt ist warm, wo jemand es oft gedreht hat." CR>
           <RTRUE>)
          (<VERB? ATTACK BREAK KICK>
           <TELL "Die Box ist aus massivem Messing und das einzige Schloss ist ihr Zifferblatt." CR>
           <RTRUE>)>>

<ROUTINE POISON-BOTTLE-F ()
    <COND (<AND <VERB? USE-ON> <EQUAL? ,PRSI ,PLANTS>>
		<IDENTIFY-POISON>
		<RTRUE>)
	(<VERB? EXAMINE READ>
           <TELL "Auf dem Etikett steht: „Aconitum – Eisenhut. Hochgiftig.“" CR>
            <COND (<NOT ,POISON-BOTTLE-FOUND>
                   <SETG POISON-BOTTLE-FOUND T>
                   <SETG EVIDENCE-FOUND <+ ,EVIDENCE-FOUND 1>>
                   <SCORE-UPD 10>
                   <CHECK-CASE-PROGRESS>)>
           <RTRUE>)
           (<VERB? TASTE EAT DRINK>
            <TASTE-POISON>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Selbst durch den Korken dringt ein schwach stechender Geruch wie von zerdrücktem Rettich. Du hältst die Flasche vom Gesicht weg." CR>
           <RTRUE>)
          (<VERB? SHAKE>
           <TELL "Ein Rest trüber Flüssigkeit läuft über den Boden. Der größte Teil ist schon verbraucht." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Am Hals ist das Glas fettig. Dort lag ein behandschuhter Daumen." CR>
           <RTRUE>)>>

<ROUTINE SECRET-LEDGER-F ()
    <COND (<VERB? EXAMINE READ>
           <TELL "Unter Dr. Moriartys Namen hat Ashworth ein Darlehen über fünfhundert Pfund eingetragen. Fällig war es am Freitag. Darunter steht mit festerem Strich: UNBEZAHLT." CR>
            <COND (<NOT ,SECRET-LEDGER-FOUND>
                   <SETG SECRET-LEDGER-FOUND T>
                   <SETG EVIDENCE-FOUND <+ ,EVIDENCE-FOUND 1>>
                   <SCORE-UPD 10>
                   <CHECK-CASE-PROGRESS>)>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Leder und Tinte, dazu der trockene Geruch eines Buchs, das jahrelang geschlossen in einer Schublade lag." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "An einer Ecke ist der Einband hell gerieben. Dort hat ein Daumen das Buch immer wieder auf derselben Seite aufgeschlagen." CR>
           <RTRUE>)>>

; --- Tool Object Actions ---

<ROUTINE MAGNIFYING-GLASS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Eine Messinglupe mit Horngriff. Durch das klare Glas könntest du die feinen Linien eines Daumenabdrucks erkennen." CR>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Du nimmst " CR>
           <MOVE ,MAGNIFYING-GLASS ,WINNER>
           <FSET ,MAGNIFYING-GLASS ,TOUCHBIT>
           <FCLEAR ,MAGNIFYING-GLASS ,NDESCBIT>
           <RTRUE>)
          (<VERB? USE>
		<COND (<OR <HELD? ,FOOTPRINT-CAST> <IN? ,FOOTPRINT-CAST ,HERE>>
			<TELL "Für die Lupe brauchst du etwas zum Betrachten. Am Gipsabdruck lohnt es sich, die feine Absatzkante zu vergrößern." CR>)
			(T <TELL "Unter der Lupe tritt jede Falte in deiner Handfläche hervor. Das Glas eignet sich für Spuren, die mit bloßem Auge kaum sichtbar sind." CR>)>
           <RTRUE>)
          (<AND <VERB? USE-ON>
                <EQUAL? ,PRSI ,FOOTPRINT-CAST>>
           <SETG FOOTPRINT-DETAIL-FOUND T>
           <TELL "Im Gips erkennst du neben der Größe eine Einzelheit: An der Außenkante des rechten Absatzes sitzt eine sichelförmige Kerbe. Eine solche Macke lässt sich mit dem Stiefel eines Verdächtigen vergleichen." CR>
           <RTRUE>)
          (<AND <VERB? USE-ON> <EQUAL? ,PRSO ,MAGNIFYING-GLASS>>
           <COND (<EQUAL? ,PRSI ,SECRET-LEDGER>
                  <TELL "Unter der Lupe siehst du, wie tief das letzte Wort ins Papier gepresst ist. Bei UNBEZAHLT hat Ashworth deutlich fester aufgedrückt als beim Eintragen des Darlehens." CR>)
                 (<EQUAL? ,PRSI ,DEAD-LETTER>
                  <TELL "Über dem Namen franste die Tinte aus, wo die Feder innehielt. Ashworth musste sich zwingen weiterzuschreiben." CR>)
                 (<EQUAL? ,PRSI ,POISON-BOTTLE>
                  <TELL "Innen am Hals ist ein heller Rand eingetrocknet. Was auch immer man ausgegossen hat, es ist nur noch ein fingerbreiter Rest da." CR>)
                 (<EQUAL? ,PRSI ,BLOOD-STAINED-KNIFE>
                  <TELL "Am Grund der kleinen M-Gravur ist das Metall glatt und schwarz. Das Messer hatte einen Besitzer, lange bevor es ein Opfer fand." CR>)
                 (<EQUAL? ,PRSI ,WAX-SEAL>
                  <TELL "Die Lupe zeigt eine gerissene Faser, die sich im Wachs kringelt. Jemand hat an der Schnur gezogen, um das Paket zu öffnen, statt das Siegel zu erwärmen." CR>)
                 (T <TELL "Die Lupe zeigt dir dort nichts, was du mit bloßem Auge übersehen hättest." CR>)>
           <RTRUE>)
          (<VERB? LOOK-INSIDE>
           <TELL "Unter der Linse siehst du jede Rille und jeden Wirbel deines Daumens. Die Lupe ist für kleine, feine Einzelheiten gedacht." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Du polierst die Linse am Ärmel. Der Messinggriff ist von deiner Hand warm und liegt gut in ihr." CR>
           <RTRUE>)
          (<VERB? SHAKE>
           <TELL "Es klappert nichts. Die Linse sitzt fest im Messingring." CR>
           <RTRUE>)>>

<ROUTINE LOCKPICK-SET-F ()
    <COND (<VERB? EXAMINE>
           <TELL "In der Lederrolle stecken feine Stahldietriche. Ihre dünnen Spitzen können einen festsitzenden Fensterriegel anheben. Für das tiefe Schloss am Arbeitszimmer taugen sie nicht." CR>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Du nimmst " THE ,LOCKPICK-SET ,PERIOD>
           <MOVE ,LOCKPICK-SET ,WINNER>
           <FSET ,LOCKPICK-SET ,TOUCHBIT>
           <RTRUE>)
          (<VERB? USE>
           <TELL "Probiere die feinen Dietriche am rostigen Fensterriegel im Arbeitszimmer aus. Für die Zimmertür brauchst du Hudsons Schlüssel." CR>
           <RTRUE>)
		(<VERB? USE-ON>
		<COND (<EQUAL? ,PRSI ,WINDOW>
			<PERFORM ,V?OPEN ,WINDOW ,LOCKPICK-SET>)
			(<EQUAL? ,PRSI ,STUDY-DOOR>
			<TELL "Das Schloss ist für diese feinen Dietriche zu tief. Hudson hat den Schlüssel zum Arbeitszimmer." CR>)
			(T <TELL "Die feinen Dietriche eignen sich für den festsitzenden Riegel am Fenster." CR>)>
		<RTRUE>)
          (<VERB? RUB>
           <TELL "Der Stahl ist kalt und geölt. Die Spitzen sind vom Gebrauch blank poliert." CR>
           <RTRUE>)
          (<VERB? SHAKE>
           <TELL "Die Dietriche klingen leise gegeneinander in ihren Fächern." CR>
           <RTRUE>)>>

<ROUTINE LANTERN-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Das Laternenglas ist sauber, der Behälter voll. Unten sind verschiedene Initialen eingeritzt. Die ältesten haben viele Hände beinahe glatt gerieben." CR>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Du nimmst " THE ,LANTERN ,PERIOD>
           <MOVE ,LANTERN ,WINNER>
           <FSET ,LANTERN ,TOUCHBIT>
           <FCLEAR ,LANTERN ,NDESCBIT>
           <RTRUE>)
          (<VERB? USE>
           <TELL "Du zündest die Laterne an. Sie spendet warmes Licht." CR>
           <FSET ,LANTERN ,ONBIT>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Frisches Lampenöl und heißes Messing. Jemand hat den Docht heute geschnitten." CR>
           <RTRUE>)
          (<VERB? SHAKE>
           <TELL "Im vollen Behälter schwappt das Öl." CR>
           <RTRUE>)>>

<ROUTINE KEYRING-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Hudson hat ein Pappschild an einen langen Schlüssel gebunden: ARBEITSZIMMER. Die kleineren sind für Schränke im Haus, die mit dem Fall nichts zu tun haben." CR>
           <RTRUE>)
          (<VERB? TAKE>
           <COND (<IN? ,KEYRING ,WINNER>
                  <TELL "Du hast schon " THE ,KEYRING ,PERIOD>)
                 (,HUDSON-KEY-GIVEN
                  <TELL "Du nimmst " THE ,KEYRING ,PERIOD>
                  <MOVE ,KEYRING ,WINNER>
                  <FSET ,KEYRING ,TOUCHBIT>)
                 (T
                  <TELL "Der Schlüsselbund gehört Hudson. Frag ihn zuerst nach dem Schlüssel." CR>)>
           <RTRUE>)
          (<VERB? SHAKE>
           <TELL "Die Schlüssel klimpern. Der lange Schlüssel zum Arbeitszimmer ist schwerer als die anderen und schlägt gegen sie." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Am langen Schlüssel zum Arbeitszimmer glänzt der Bart. Das Schloss hat ihn über Jahre blank gescheuert." CR>
           <RTRUE>)>>

; --- Clue Object Actions ---

<ROUTINE TORN-PAGE-F ()
    <COND (<VERB? EXAMINE READ>
           <TELL "Auf der Seite steht: „Drücke die markierten Bücher in der Reihenfolge des Regenbogens: Rot, Gelb, Grün, Blau. Erst dann öffnet sich der Weg.“" CR>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Du nimmst " THE ,TORN-PAGE ,PERIOD>
           <MOVE ,TORN-PAGE ,WINNER>
           <FSET ,TORN-PAGE ,TOUCHBIT>
           <FCLEAR ,TORN-PAGE ,NDESCBIT>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Eine Kante ist ausgefranst. Jemand hat die Seite hastig aus einem Notizbuch gerissen." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Billige Tinte und Bibliotheksstaub." CR>
           <RTRUE>)>>

<ROUTINE COLORED-MARKERS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Vier Bänder markieren Bücher, die ein wenig vorstehen. Rot im ersten Fach, Blau im dritten, Grün im vierten und Gelb im zweiten. Jedes Buch gibt unter dem Finger ein wenig nach." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Bänder sind aus Seide, wie die Lesezeichen in einem Gesangbuch." CR>
           <RTRUE>)
          (<VERB? MOVE>
           <TELL "Die Bänder sind fest um ihre Bücher geknotet. Sie sollen bleiben, wo sie sind." CR>
           <RTRUE>)>>

<ROUTINE CIPHER-BOOK-F ()
    <COND (<VERB? MOVE>
           <COND (,CIPHER-SOLVED <TELL "Das Buch bleibt auf seiner Führung. Der Gang ist schon offen." CR>)
                 (T <TELL "Das Buch stößt an einen Anschlag. Wenn du dagegen drückst, gibt sein Rücken ein wenig nach." CR>)>)
          (<VERB? EXAMINE>
		   <TELL "Ein farbiges Band markiert das Buch. Der Rücken steht gerade weit genug vor, um ihn hineinzudrücken.">
		   <COND (,CIPHER-SOLVED <TELL " Die Mechanik dahinter ist bereits entriegelt.">)>
		   <CRLF>
		   <RTRUE>)
		  (<VERB? PUSH>
           <COND (,CIPHER-SOLVED
                  <TELL "Das Buch hat seinen Zweck erfüllt. Der Geheimgang ist schon offen." CR>)
                 (<AND <EQUAL? ,PRSO ,RED-BOOK> <==? ,CIPHER-STAGE 0>>
                  <SETG CIPHER-STAGE 1>
                  <TELL "Das rot markierte Buch rastet ein." CR>)
                 (<AND <EQUAL? ,PRSO ,YELLOW-BOOK> <==? ,CIPHER-STAGE 1>>
                  <SETG CIPHER-STAGE 2>
                  <TELL "Das gelb markierte Buch rastet ein." CR>)
                 (<AND <EQUAL? ,PRSO ,GREEN-BOOK> <==? ,CIPHER-STAGE 2>>
                  <SETG CIPHER-STAGE 3>
                  <TELL "Das grün markierte Buch rastet ein." CR>)
                 (<AND <EQUAL? ,PRSO ,BLUE-BOOK> <==? ,CIPHER-STAGE 3>>
                  <SOLVE-CIPHER>)
                 (T
                  <SETG CIPHER-STAGE 0>
                  <TELL "Das Buch springt zurück. Die Reihenfolge beginnt von vorn." CR>)>
           <RTRUE>)
          (<VERB? READ>
           <TELL "Du versuchst es aufzuschlagen. Die Seiten sind zu einem festen Block verklebt. Dieses Buch war nie zum Lesen gedacht." CR>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Das Buch lässt sich nicht aus dem Regal nehmen. Etwas dahinter hält es fest." CR>
           <RTRUE>)>>

<ROUTINE FOOTPRINT-CAST-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Der Abdruck stammt von einem Stiefel der Größe zehn. Für Lady Ashworth wäre er zu groß. Hudsons Arbeitsstiefel sind breiter.">
           <COND (,FOOTPRINT-DETAIL-FOUND
                  <TELL " Mit der Lupe hast du außen am rechten Absatz eine sichelförmige Kerbe entdeckt.">)>
           <CRLF>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Du nimmst " THE ,FOOTPRINT-CAST ,PERIOD>
           <MOVE ,FOOTPRINT-CAST ,WINNER>
           <FSET ,FOOTPRINT-CAST ,TOUCHBIT>
           <FCLEAR ,FOOTPRINT-CAST ,NDESCBIT>
           <RTRUE>)
          (<AND <VERB? USE-ON>
                <EQUAL? ,PRSO ,MAGNIFYING-GLASS>>
           <SETG FOOTPRINT-DETAIL-FOUND T>
           <TELL "Im Gips erkennst du neben der Größe eine Einzelheit: An der Außenkante des rechten Absatzes sitzt eine sichelförmige Kerbe. Eine solche Macke lässt sich mit dem Stiefel eines Verdächtigen vergleichen." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Der Gips ist trocken und kreidig. Die Ränder des Abdrucks sind noch scharf." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Feuchter Gips und Gartenschlamm." CR>
           <RTRUE>)
          (<VERB? BREAK KICK>
           <TELL "Wer die Spur hinterlassen hat, würde sich über einen zerbrochenen Abdruck freuen. Du stellst ihn vorsichtig ab." CR>
           <RTRUE>)>>

<ROUTINE WAX-SEAL-F ()
    <COND (<VERB? EXAMINE READ>
           <TELL "Ein schmales M ist in das Wachs gedrückt. Auf der Rückseite steckt ein gerissener Faden. Das Siegel hielt ein kleines Paket zusammen." CR>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Du nimmst " THE ,WAX-SEAL ,PERIOD>
           <MOVE ,WAX-SEAL ,WINNER>
           <FSET ,WAX-SEAL ,TOUCHBIT>
           <FCLEAR ,WAX-SEAL ,NDESCBIT>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Das Siegelwachs hat seinen Geruch behalten: etwas Zimt und etwas Rauch." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "An den Rändern ist das Wachs spröde. Dort ist es von der Paketschnur abgebrochen." CR>
           <RTRUE>)>>

<ROUTINE BANK-STATEMENT-F ()
    <COND (<VERB? EXAMINE READ>
           <TELL "Moriartys Konto ist überzogen. Vor Kurzem hat er fünfhundert Pfund für „Versuchsmaterial“ abgehoben." CR>
            <COND (<NOT ,BANK-STATEMENT-FOUND>
                   <SETG BANK-STATEMENT-FOUND T>
                   <SETG EVIDENCE-FOUND <+ ,EVIDENCE-FOUND 1>>
                   <SCORE-UPD 10>
                   <CHECK-CASE-PROGRESS>)>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Du nimmst " THE ,BANK-STATEMENT ,PERIOD>
           <MOVE ,BANK-STATEMENT ,WINNER>
           <FCLEAR ,BANK-STATEMENT ,NDESCBIT>
           <FSET ,BANK-STATEMENT ,TOUCHBIT>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Bank hat ihren Stempel in die Ecke geprägt. Die Buchstaben sind mit dem Daumen zu ertasten." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Das Papier riecht schwach nach Ruß. Die ordentlichen Zahlen haben den Versuch überstanden, sie zu verbergen." CR>
           <RTRUE>)
          (<VERB? OPEN>
           <TELL "Du streichst die Falte glatt. In der sauberen Handschrift des Bankbeamten sehen fünfhundert Pfund weit harmloser aus als eine Schuld in dieser Höhe." CR>
           <RTRUE>)>>

; --- Furniture/Scenery Actions ---

"The unsent letter lies INVISIBLE among the desk papers until the desk is
examined or searched."

<ROUTINE DESK-F ()
    <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE READ>
           <TELL "Der Mahagonischreibtisch ist voller Schrammen. Seine drei Schubladen sind leer. Auf der Platte türmen sich Papiere.">
           <COND (<AND <FSET? ,DEAD-LETTER ,INVISIBLE> <IN? ,DEAD-LETTER ,STUDY>>
                  <FCLEAR ,DEAD-LETTER ,INVISIBLE>
                  <THIS-IS-IT ,DEAD-LETTER>
                  <TELL " Dazwischen findest du einen vergilbten Umschlag. Die Adresse ist mit zitternder Hand geschrieben.">)>
           <CRLF>
           <RTRUE>)
          (<VERB? OPEN>
           <TELL "Du ziehst nacheinander alle drei Schubladen auf. Sie sind leer. Jemand hat sie schon durchsucht." CR>
           <RTRUE>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter dem Schreibtisch ist nur eine abgetretene Stelle im Teppich. Dort stellte Lord Ashworth seine Füße ab." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Die Mahagonibretter sind dick und massiv. Hinter den Füllungen ist nichts versteckt." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Pfeifentabak, Tinte und Möbelwachs." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Du reibst über den Rand eines Tintenflecks. Er ist in die Maserung gezogen. Hier lag Löschpapier, das jemand nur selten benutzte." CR>
           <RTRUE>)>>

<ROUTINE FIREPLACE-F ()
    <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
           <COND (<EQUAL? ,HERE ,LIBRARY>
                  <TELL "Der Rost in der Bibliothek ist sauber und kalt. Heute Abend wurde dort kein Feuer gemacht." CR>)
                 (T
                  <TELL "In der kalten Asche des Kamins liegt ein kleines Kästchen.">
                  <COND (<AND <IN? ,POISON-BOTTLE ,STUDY> <NOT <FSET? ,POISON-BOTTLE ,TOUCHBIT>>>
                         <TELL " Auf dem Sims steht ein Glasfläschchen. An einer Ecke rollt sich das Papieretikett auf.">)>
                  <COND (,CIPHER-SOLVED
                         <TELL " Eine offene Klappe im Kaminvorbau gibt die verborgene Treppe nach unten frei.">)>
                  <CRLF>)>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Kalte Asche und der bittere Geruch von verbranntem Papier." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Asche ist durch und durch kalt. Hier wurde seit gestern kein Feuer gemacht." CR>
           <RTRUE>)>>

<ROUTINE WINDOW-F ()
	<COND (<VERB? EXAMINE>
		<COND (<FSET? ,WINDOW ,OPENBIT>
			<TELL "Das Fenster steht offen. Unter dem angehobenen Riegel bröckelt Rost. Im Südwesten liegt der Garten." CR>)
			(T <TELL "Der Fensterriegel ist festgerostet. Ein feiner Dietrich könnte seine Zunge heben. Ein Schlüssel passt hier nicht. Draußen im Südwesten liegt der Garten." CR>)>
		<RTRUE>)
		(<VERB? OPEN UNLOCK>
		<COND (<FSET? ,WINDOW ,OPENBIT>
			<TELL "Das Fenster steht bereits offen. Im Südwesten liegt der Garten." CR>)
			(<NOT ,PRSI>
			<TELL "Mit bloßen Fingern rührt sich der Riegel nicht. Ein feiner Dietrich ließe sich unter die Zunge schieben." CR>)
			(<AND <EQUAL? ,PRSI ,LOCKPICK-SET> <HELD? ,LOCKPICK-SET> <ACCESSIBLE? ,LOCKPICK-SET>>
			<FSET ,WINDOW ,OPENBIT>
			<TELL "Du schiebst einen feinen Dietrich unter den Riegel. Er springt mit einem Klicken auf. Im Südwesten liegt der Garten." CR>)
			(T <TELL "Das passt nicht unter den Fensterriegel." CR>)>
		<RTRUE>)
          (<VERB? RUB>
           <TELL "Mit dem Ärmel wischst du eine Stelle des trüben Glases frei. Draußen tropft Regen von den Gartenhecken." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Regen klopft gleichmäßig gegen die Scheibe." CR>
           <RTRUE>)
          (<VERB? ATTACK BREAK KICK>
           <TELL "Wenn du die Scheibe einschlägst, läuft das ganze Haus zusammen. Auf der Fensterbank könnten noch Spuren liegen." CR>
           <RTRUE>)>>

<ROUTINE STUDY-DOOR-F ()
    <COND (<AND <VERB? LOCK> ,STUDY-UNLOCKED>
           <TELL "Du lässt das Arbeitszimmer unverschlossen. Die Untersuchung dauert noch an." CR>
           <RTRUE>)
          (<VERB? EXAMINE>
           <COND (<FSET? ,STUDY-DOOR ,OPENBIT>
                  <TELL "Die massive Eichentür steht offen. Am Schließblech zeigt ein frischer Kratzer, wo der Riegel zurückgeschoben wurde." CR>)
                 (,STUDY-UNLOCKED
                  <TELL "Die massive Eichentür ist zu, aber nicht verriegelt. Die Klinke lässt sich ohne Widerstand drücken." CR>)
                 (<==? ,HERE ,STUDY>
                  <TELL "Die massive Eichentür ist zu. Auf deiner Seite sitzt ein schwerer Riegel. Beim Öffnen kannst du ihn zurückziehen." CR>)
                 (T
                  <TELL "Die massive Eichentür ist verschlossen. Das Schlüsselloch liegt auf der Flurseite, der Riegel innen im Arbeitszimmer." CR>)>
           <RTRUE>)
          (<VERB? OPEN>
           <COND (<FSET? ,STUDY-DOOR ,OPENBIT>
                  <TELL "Die Tür zum Arbeitszimmer steht bereits offen." CR>)
                 (<AND <==? ,HERE ,STUDY> <NOT ,STUDY-UNLOCKED>>
                  <SETG STUDY-UNLOCKED T>
                  <FSET ,STUDY-DOOR ,OPENBIT>
                  <TELL "Du ziehst den Riegel auf der Innenseite zurück und öffnest die Tür zur Eingangshalle im Süden." CR>)
                 (<AND <NOT ,STUDY-UNLOCKED> <IN? ,KEYRING ,WINNER>>
                  <SETG STUDY-UNLOCKED T>
                  <FSET ,STUDY-DOOR ,OPENBIT>
                  <TELL "Hudsons langer Schlüssel dreht sich leicht im Schloss. Du öffnest die Tür. Im Norden liegt das Arbeitszimmer." CR>)
                 (<==? ,PRSI ,LOCKPICK-SET>
                  <TELL "Das Schloss ist für die feinen Dietriche zu tief. Hudson hat den Schlüssel zum Arbeitszimmer." CR>)
                 (<NOT ,STUDY-UNLOCKED>
                  <TELL "Die Tür zum Arbeitszimmer ist verschlossen. Für dieses tiefe Schloss brauchst du den passenden Schlüssel." CR>)
                 (T
                  <FSET ,STUDY-DOOR ,OPENBIT>
                  <COND (<EQUAL? ,HERE ,STUDY>
                         <TELL "Du öffnest die Tür. Der Luftzug aus der Eingangshalle im Süden hebt das oberste Blatt auf dem Schreibtisch an." CR>)
                        (T <TELL "Du öffnest die Tür. Im Norden liegt das Arbeitszimmer." CR>)>)>
           <RTRUE>)
          (<VERB? UNLOCK>
           <COND (,STUDY-UNLOCKED
                  <TELL "Die Tür zum Arbeitszimmer ist bereits entriegelt." CR>)
                 (<AND <==? ,HERE ,STUDY> <NOT ,PRSI>>
                  <SETG STUDY-UNLOCKED T>
                  <TELL "Du ziehst den Riegel auf der Innenseite zurück. Die Tür ist jetzt entriegelt." CR>)
                 (<==? ,PRSI ,KEYRING>
                  <SETG STUDY-UNLOCKED T>
                  <TELL "Der Schlüssel dreht sich leicht im Schloss. Die Tür zum Arbeitszimmer ist jetzt entriegelt." CR>)
                 (<==? ,PRSI ,LOCKPICK-SET>
                  <TELL "Das Schloss ist für die feinen Dietriche zu tief. Hudson hat den Schlüssel zum Arbeitszimmer." CR>)
                 (T
                  <TELL "Das passt nicht zum Schloss der Tür." CR>)>
           <RTRUE>)
          (<VERB? BREAK ATTACK>
           <TELL "Die Tür ist aus massiver Eiche. Dafür bräuchtest du einen Rammbock." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Du klopfst an die Eiche. Die schwere Tür schluckt das Geräusch." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Du legst ein Ohr an die Tür. Dahinter ist es ganz still." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Das Messing um das Schlüsselloch ist zerkratzt. Die Kratzer sind alt und stumpf." CR>
           <RTRUE>)>>

<ROUTINE BOOKSHELF-F ()
    <COND (<VERB? READ>
           <TELL "Vergoldete Titel auf Latein und Englisch: Botanik, Anatomie, Chemie, eine lange Reihe ungelesener Predigten. Vier Buchrücken stehen ein wenig vor. Jeder trägt ein farbiges Band." CR>
           <RTRUE>)
          (<VERB? EXAMINE>
           <TELL "Die meisten Bücher stehen bündig im Regal. Vier ragen ein wenig heraus: das rote, das blaue, das grüne und das gelbe Buch, jedes mit einem eigenen Band." CR>
           <RTRUE>)
          (<VERB? PUSH>
           <COND (,CIPHER-SOLVED
                  <TELL "Das Regal ist schon beiseitegeschwenkt. Im Osten liegt der offene Gang." CR>
                  <RTRUE>)
                 (T
                  <TELL "Du drückst gegen ein Buch. Nichts geschieht. Vielleicht kommt es auf die Reihenfolge an." CR>
                  <RTRUE>)>)
          (<VERB? SMELL>
           <TELL "Altes Leder, Leim und Staub." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Fast überall klingt das Regal massiv. Hinter den markierten Büchern klingt es hohl." CR>
           <RTRUE>)
          (<VERB? LOOK-BEHIND>
           <TELL "Die Regale sind an der Wand befestigt. Um dahinterzusehen, müsstest du etwas bewegen." CR>
           <RTRUE>)>>

<ROUTINE READING-DESK-F ()
    <COND (<VERB? EXAMINE SEARCH>
           <TELL "Auf dem Lesepult liegen lose Blätter.">
           <COND (<IN? ,TORN-PAGE ,LIBRARY> <TELL " Eine herausgerissene Seite ist mit handschriftlichen Notizen bedeckt.">)
                 (T <TELL " Ein sauberes Rechteck zeigt, wo eine Seite lag.">)>
           <COND (<IN? ,SECRET-LEDGER ,LIBRARY> <TELL " Daneben liegt ein ledergebundenes Kontobuch aufgeschlagen.">)>
           <CRLF>
           <RTRUE>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter dem Lesetisch liegt eine fallengelassene Feder und viel Staub." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Schreibtischplatte ist klebrig mit verschütteter Tinte in der Nähe der Lampe." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Lampenöl und Tinte." CR>
           <RTRUE>)>>

<ROUTINE TABLE-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Der Esstisch ist für zwei gedeckt. Nur ein Platz wurde benutzt. Auf Lady Ashworths Suppe hat sich eine Haut gebildet. Das unberührte Besteck liegt genau parallel zum Teller.">
           <COND (<AND <IN? ,WAX-SEAL ,HERE> <NOT <FSET? ,WAX-SEAL ,TOUCHBIT>>>
                  <TELL " Neben dem leeren Teller liegt ein dunkelrotes Wachssiegel.">)>
           <TELL CR>
           <RTRUE>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter dem Tisch liegt nur eine heruntergefallene Serviette. Sie ist einmal gefaltet, als hätte jemand sie eilig aus der Hand gelegt." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Du klopfst auf die Tischplatte. Lady Ashworth zuckt zusammen." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Der Tisch ist blank poliert. Nur ein Ring verrät, wo der Fuß eines Weinglases nass war." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Kalte Suppe, Kerzenwachs und Rotwein." CR>
           <RTRUE>)>>

<ROUTINE WINE-CABINET-F ()
    <COND (<VERB? EXAMINE>
           <SETG CABINET-CLUE-SEEN T>
           <TELL "Die Glastür ist unverschlossen. Im Staub auf dem Fach für Arzneiweine zeichnet sich die Stelle einer bauchigen Flasche ab. Daneben steht handschriftlich: „Tinktur, Privatlabor“. Jemand hat die gelieferte Flasche entfernt und sämtliche Tafelweine stehen lassen." CR>
           <RTRUE>)
          (<VERB? OPEN>
           <FSET ,WINE-CABINET ,OPENBIT>
           <SETG CABINET-CLUE-SEEN T>
           <TELL "Die Glastür geht leicht auf. Die staubfreie Stelle und die Notiz mit dem Privatlabor sind jetzt besser zu erkennen. Auf dem Brett liegt sonst nichts, was dir weiterhilft." CR>
           <RTRUE>)
          (<VERB? CLOSE>
           <COND (<FSET? ,WINE-CABINET ,OPENBIT>
                  <FCLEAR ,WINE-CABINET ,OPENBIT>
                  <TELL "Du schließt die Glastür des Weinschranks." CR>)
                 (T
                  <TELL "Der Weinschrank ist bereits zu." CR>)>
           <RTRUE>)
          (<VERB? UNLOCK>
           <TELL "Die Glastür ist nur angelehnt. Ein Schloss gibt es nicht." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Portwein, Staub und vom Arzneifach her ein schärferer Geruch wie von Hustensaft." CR>
           <RTRUE>)
          (<VERB? LOOK-BEHIND>
           <TELL "Der Schrank steht bündig an der Wand. Dahinter leben nur Spinnen." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Das Glas klappert im Rahmen. Lady Ashworth blickt auf." CR>
           <RTRUE>)>>

<ROUTINE POTS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein Dutzend Kupfertöpfe hängt der Größe nach an einer Eisenstange. Das Kupfer ist grün angelaufen. Seit Wochen wurde darin kein richtiges Abendessen gekocht." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Du klopfst gegen einen Kupfertopf. Er klingt leise, und die Nachbartöpfe summen mit." CR>
           <RTRUE>)
          (<VERB? MOVE>
           <TELL "Die Töpfe schwingen an ihren Haken und schlagen klirrend aneinander, ehe sie stillstehen." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "An deiner Fingerspitze bleibt Grünspan zurück." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Kupfer und altes Bratfett." CR>
           <RTRUE>)>>

<ROUTINE HEARTH-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Der Sturz ist schwarz vor Ruß. Auf der Asche von gestern liegt eine helle Kruste." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Kalte Asche und alter Ruß." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Der Herdstein ist kalt. Die ganze Wärme in der Küche kommt vom Eisenherd." CR>
           <RTRUE>)
          (<VERB? LOOK-INSIDE>
           <TELL "Die Asche ist einen Tag alt. Heute Abend wurde hier nichts verbrannt." CR>
           <RTRUE>)>>

<ROUTINE SERVANT-BELL-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Über der Tür hängt eine Messingglocke an einer gewundenen Feder. Daneben baumelt ein Zugseil. Ein Draht führt von der Glocke durch die Decke zu den oberen Zimmern." CR>
           <RTRUE>)
          (<VERB? MOVE USE RING>
           <TELL "Du ziehst am Seil. Weit oben läutet eine Klingel." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Die Glocke hängt still, aber die Feder tickt jedes Mal leise, wenn oben jemand durch die Halle geht." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Das Messing der Glocke ist poliert. Das Seil darunter ist grau von den vielen Händen, die daran gezogen haben." CR>
           <RTRUE>)>>

<ROUTINE KETTLE-F ()
    <COND (<VERB? DRINK DRINK-FROM>
		<TELL "Der kräftige Tee wärmt Mund und Hände. Hudson hat zu viel Zucker hineingetan. Einen Moment lang verlangt niemand im Haus, dass du etwas beweist." CR>
		<RTRUE>)
	(<VERB? EXAMINE READ>
           <TELL "Der blaue Emaillekessel ist noch warm. Hudson hat eine Karte daran gebunden: ERST TEE. DANN THEORIEN. Es ist noch etwas Tee da, wenn du magst." CR>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Der Kessel gehört auf den Herd. Seine Wärme ist dort besser aufgehoben als in deiner Tasche." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Der Dampf riecht herb nach kräftigem schwarzem Tee." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Der Kessel murmelt auf dem Herd, ohne richtig aufzukochen." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Emaille ist heiß. Du ziehst die Hand rasch zurück." CR>
           <RTRUE>)>>

<ROUTINE BELL-WIRE-F ()
    <COND (<VERB? EXAMINE>
           <COND (,BELL-WIRE-PULLED
                  <TELL "Der Glockendraht hängt nach deinem Zug etwas schief. Von unten hörst du, wie Hudson leise eine Tasse abstellt." CR>)
                 (<==? ,CASE-ACT 1>
                  <TELL "Der Glockendraht liegt still neben der Tür zum Arbeitszimmer." CR>)
                 (T
                  <TELL "Der Glockendraht zittert noch, weil die verborgene Wand sich verschoben hat. Eine winzige Spur der geheimen Treppe." CR>)>
           <RTRUE>)
          (<VERB? MOVE USE PULL>
           <SETG BELL-WIRE-PULLED T>
           <TELL "Du ziehst am Draht. Unten erklingt eine helle Küchenglocke, dann Hudsons trockene Stimme: „Der Kessel steht noch da, wo ich ihn abgestellt habe.“" CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Du hältst den Atem an. Der Draht summt ganz leise wie eine gezupfte Saite." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Der Draht ist dünn, gespannt und kalt zwischen deinen Fingern." CR>
           <RTRUE>)>>

<ROUTINE DRAWER-F ()
    <COND (<VERB? EXAMINE>
           <COND (<NOT <FSET? ,DRAWER ,OPENBIT>> <TELL "Die Schublade ist zu. Eine daumenbreite Mulde unter der Kante dient als Griff." CR>)
                 (<IN? ,LEATHER-ROLL ,DRAWER> <TELL "Zwischen den abgenutzten Holzführungen steckt genau passend eine Lederrolle." CR>)
                 (T <TELL "Zwei dunkle Striche auf den Holzführungen zeigen, wo die Lederrolle lag." CR>)>
           <RTRUE>)
          (<AND <VERB? OPEN> <FSET? ,DRAWER ,OPENBIT>>
           <TELL "Die Schublade steht schon offen." CR>
           <RTRUE>)
          (<VERB? OPEN>
           <TELL "Du ziehst die Schublade auf.">
		   <COND (<IN? ,LEATHER-ROLL ,DRAWER>
				  <TELL " Darin liegt eine Lederrolle.">)
				 (T <TELL " Auf den Holzführungen siehst du die Stelle, an der die Lederrolle lag.">)>
		   <CRLF>
           <FSET ,DRAWER ,OPENBIT>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Klauenöl und altes Holz." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Viele Hände haben die Vorderseite der Schublade über die Jahre glatt gerieben." CR>
           <RTRUE>)>>

<ROUTINE FOUNTAIN-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Der Brunnen ist trocken. Auf seinem Grund liegen angelaufene Münzen">
           <COND (<AND <IN? ,FOOTPRINT-CAST ,GARDEN> <NOT <FSET? ,FOOTPRINT-CAST ,TOUCHBIT>>>
                  <TELL ". Auf dem Rand liegt ein Gipsabdruck">)>
           <TELL "." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Das leere Becken riecht nach Regenwasser, altem Kupfer und nassem Stein." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Der Steinrand ist nass und mit Moos überzogen." CR>
           <RTRUE>)
          (<VERB? DRINK>
           <TELL "Der Brunnen ist seit Jahren trocken. Nur in den Rissen steht etwas Regenwasser." CR>
           <RTRUE>)
          (<VERB? LOOK-INSIDE>
           <TELL "Im trockenen Becken liegen ein paar angelaufene Münzen, welke Blätter und viel Splitt." CR>
           <RTRUE>)>>

"The knife waits INVISIBLE in the hedge until the hedge is examined, as Zork I
hides the grating under the leaves; the garden shows only a glint."

<ROUTINE HEDGES-F ()
    <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
           <TELL "Eine einzige weiße Rose hat im Gestrüpp dem Regen standgehalten">
           <COND (<AND <FSET? ,BLOOD-STAINED-KNIFE ,INVISIBLE> <IN? ,BLOOD-STAINED-KNIFE ,GARDEN>>
                  <FCLEAR ,BLOOD-STAINED-KNIFE ,INVISIBLE>
                  <THIS-IS-IT ,BLOOD-STAINED-KNIFE>
                  <TELL ". Tief zwischen den Zweigen glitzert ein Messer, dessen Klinge von getrocknetem Blut dunkel ist">)
                 (<IN? ,BLOOD-STAINED-KNIFE ,GARDEN>
                  <TELL ". Das Messer hängt noch immer zwischen den Zweigen">)
                 (T
                  <TELL ". An einem gekappten Zweig ist zu sehen, wo das Messer feststeckte">)>
           <TELL "." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Nasser Liguster und modriges Laub." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Zweige bleiben an deinem Ärmel hängen. Die Hecke ist dicht und dornig." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Regen trommelt durch das Laub." CR>
           <RTRUE>)>>

<ROUTINE PLANTS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Im Gewächshaus stehen Pflanzen aus aller Welt. Die violetten Blüten einer Pflanze erkennst du an ihrer typischen Form: Eisenhut." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Unter dem Geruch von feuchtem Lehm und zerdrückten Blättern bemerkst du gerade noch den pfeffrigen, betäubenden Geruch des Eisenhuts." CR>
           <RTRUE>)
          (<AND <VERB? USE-ON>
                <EQUAL? ,PRSO ,POISON-BOTTLE>>
           <IDENTIFY-POISON>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Man hält die Hände vom Wolfsbann. Sogar sein Saft kann die Haut betäuben." CR>
           <RTRUE>)
          (<VERB? EAT>
           <TELL "Eisenhut? Damit würdest du Lord Ashworth bald Gesellschaft leisten." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Blätter sind kühl und nass. Du wischst dir die Finger danach ab, nur für den Fall." CR>
           <RTRUE>)>>

<ROUTINE LABELS-F ()
    <COND (<VERB? EXAMINE READ>
           <TELL "Auf den gewellten Etiketten neben den violetten Blüten steht „Aconitum – Eisenhut“. Ein Gießdatum in Hudsons Handschrift ist doppelt unterstrichen." CR>
           ;"Reading the label with the bottle in hand is the comparison."
           <COND (<AND <NOT ,POISON-IDENTIFIED> <IN? ,POISON-BOTTLE ,WINNER>>
                  <IDENTIFY-POISON>)>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Sie lassen die Etiketten mit ihren Töpfen. Lestrade wird sie sehen wollen, wo sie sind." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Das Papier ist feucht und weich, die Tinte ist etwas gelaufen, aber noch lesbar." CR>
           <RTRUE>)>>

<ROUTINE BENCH-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Trockenringe markieren die Topfbank, auf der die Töpfe standen; frisch geschnittene violette Stiele liegen in einer flachen Nut; die geschnittenen Enden sind sauber und nicht zerrissen." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Blumenerde und der grüne Geruch von geschnittenen Stängeln." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Boden kieselig unter den Fingern und ein sauberer, trockener Fleck, auf dem ein Messer abgelegt wurde." CR>
           <RTRUE>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter der Bank sind gestapelte Tontöpfe und eine rostige Kelle." CR>
           <RTRUE>)>>

<ROUTINE BEDS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Sauberes Leinen bedeckt jedes leere Bett. Das Tuch ist an den Falten dünn, aber jede Träne wurde repariert." CR>
           <RTRUE>)
          (<VERB? LOOK-UNDER>
           <TELL "Unter den Betten stehen Paare von breiten, gut geschwärzten Arbeitsstiefeln, die ordentlich für den Morgen aufbrechen." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Decken sind grobe Wolle, so eng verstreut, dass sie kaum nachgeben." CR>
           <RTRUE>)
          (<VERB? CLIMB-ON>
           <TELL "Das sind nicht deine Betten, und Hudson schaut zu." CR>
           <RTRUE>)>>

"The trunk keeps its note until it is opened or first looked into; once the
player has had the lid up, a closed trunk stays closed to a glance."

<ROUTINE TRUNK-F ()
    <COND (<AND <VERB? EXAMINE SEARCH LOOK-INSIDE OPEN> <IN? ,LANTERN ,SERVANTS-QUARTERS> <NOT <FSET? ,LANTERN ,TOUCHBIT>>>
           <TELL "Eine Öllaterne hängt an einem der Kofferraumgriffe. ">)>
    <COND (<AND <VERB? EXAMINE SEARCH LOOK-INSIDE>
                <NOT <FSET? ,TRUNK ,TOUCHBIT>>>
           <FSET ,TRUNK ,OPENBIT>
           <FSET ,TRUNK ,TOUCHBIT>
           <TELL "Sie heben den schweren Deckel. ">
           <RFALSE>)
          (<VERB? OPEN>
           <FSET ,TRUNK ,TOUCHBIT>
           <RFALSE>)
          (<VERB? SMELL>
           <TELL "Kampfer und stärkehaltiges Leinen." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Der Rumpf gibt einen stumpfen, gepolsterten Klopfen zurück." CR>
           <RTRUE>)>>

<ROUTINE TRUNK-LETTER-F ()
    <COND (<VERB? EXAMINE READ>
           <TELL "Der Brief ist von einem unbekannten Absender an Mr. Hudson gerichtet und lautet:" CR>
           <TELL "Die Experimente des Meisters sind zu weit gegangen. Wenn mir etwas passiert, sind die Beweise in der Studie. Verbrennen Sie dies nach dem Lesen." CR>
           <TELL "Die Unterschrift ist unleserlich." CR>
           <RTRUE>)>>

<ROUTINE UNIFORMS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Schwarze Jacken und Schürzen, gepresst und gefaltet, mit jeweils einem in den Kragen eingenähten Namensband; die Wolle wird an den Ellbogen glänzend getragen." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Stärke, Kampfer und Schuhpolnisch." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Das Tuch ist gute Wolle, glänzend an den Ellbogen getragen." CR>
           <RTRUE>)>>

<ROUTINE SHELVES-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Die Regale halten Konserven und Gewürze">
           <COND (<AND <IN? ,FOXGLOVE ,PANTRY> <NOT <FSET? ,FOXGLOVE ,TOUCHBIT>>>
                  <TELL ", getrockneter Foxglove mit einer Giftwarnung">)>
           <COND (<AND <IN? ,CHARCOAL ,PANTRY> <NOT <FSET? ,CHARCOAL ,TOUCHBIT>>>
                  <TELL ", und pulverisierte Holzkohle etikettiert für geschluckte Gifte">)>
           <TELL "." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Nelken, Pfeffer, Äpfel und etwas Bitteres auf dem höchsten Regal." CR>
           <RTRUE>)
          (<VERB? LOOK-BEHIND>
           <TELL "Die Regale sind an der Wand befestigt. Dahinter ist nichts als weißgewaschen." CR>
           <RTRUE>)>>

<ROUTINE FOXGLOVE-F ()
    <COND (<VERB? EXAMINE READ>
           <TELL "Das Foxglove-Label nennt Digitalis und gibt eine enge medizinische Dosis, gefolgt von einem Schädel: Medizin in einer Dosis, ein gestopptes Herz in einer anderen." CR>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Sie nehmen " THE ,FOXGLOVE ,PERIOD>
           <MOVE ,FOXGLOVE ,WINNER>
           <FSET ,FOXGLOVE ,TOUCHBIT>
           <FCLEAR ,FOXGLOVE ,NDESCBIT>
           <RTRUE>)
          (<VERB? USE TASTE>
           <TELL "Die Dosierungswarnung ist präzise und der Schädel überzeugender. Experimentieren an sich selbst würde ein Gift mit einem anderen verbinden." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Trockenes Heu und etwas schwach Bitteres." CR>
           <RTRUE>)>>

<ROUTINE CHARCOAL-F ()
    <COND (<VERB? EXAMINE READ>
           <TELL "Die pulverisierte Holzkohle ist für den sofortigen Gebrauch nach geschluckten Giften gekennzeichnet. Sie kann den Schaden begrenzen, keinen Schuldigen identifizieren." CR>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Sie nehmen " THE ,CHARCOAL ,PERIOD>
           <MOVE ,CHARCOAL ,WINNER>
           <FSET ,CHARCOAL ,TOUCHBIT>
           <FCLEAR ,CHARCOAL ,NDESCBIT>
           <RTRUE>)
          (<VERB? USE EAT DRINK>
           <COND (<==? ,PLAYER-HEALTH 3>
                  <TELL "Sie haben kein Gift geschluckt. Speichern Sie die Holzkohle für einen echten Notfall." CR>)
                 (T
                  <SETG PLAYER-HEALTH <+ ,PLAYER-HEALTH 1>>
                  <TELL "Sie schlucken einen Löffel mit Wasser, der nach Ruß schmeckt, aber der Schwindel geht zurück und Ihr Puls stabilisiert sich." CR>)>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Die Dose riecht nach nichts, was eher der Punkt der Holzkohle ist." CR>
           <RTRUE>)
          (<VERB? SHAKE>
           <TELL "Das schwarze Pulver verschiebt sich und bläst unter dem Deckel." CR>
           <RTRUE>)>>

; --- Room Action Routines (Dynamic Descriptions) ---

<ROUTINE GATE-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Kalter Flussnebel zieht durch das offene Eisentor. Der Kiesweg führt nach Norden zum Herrenhaus, wo ein Fenster leuchtet. Im Süden liegt der Nebelsteg." CR>)>>

<ROUTINE STUDY-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Eine Kreidelinie liegt zwischen dem Kamin und Ashworths Schreibtisch">
           <COND (<AND <FSET? ,DEAD-LETTER ,INVISIBLE> <IN? ,DEAD-LETTER ,STUDY>>
                  <TELL ", auf dem sich Papiere türmen.">)
                 (<AND <IN? ,DEAD-LETTER ,STUDY> <FSET? ,DEAD-LETTER ,NDESCBIT>>
                  <TELL ", mit einem gelben Umschlag zwischen den Papieren.">)
                 (T <TELL ".">)>
           <COND (,LOCKED-BOX-OPENED
                  <COND (<FSET? ,LOCKED-BOX ,OPENBIT>
                         <TELL " In der kalten Asche liegt das Kästchen offen">
                         <COND (<AND <IN? ,BANK-STATEMENT ,LOCKED-BOX> <FSET? ,BANK-STATEMENT ,NDESCBIT>>
                                <TELL ". Darin liegt ein Kontoauszug">)>
                         <TELL ".">)
                        (T <TELL " Das Kästchen liegt geschlossen in der kalten Asche.">)>)>
           <COND (<FSET? ,WINDOW ,OPENBIT>
                  <TELL " Das hohe Fenster zum Garten steht im Südwesten offen.">)
                 (T
                  <TELL " Am hohen Fenster im Südwesten ist der Riegel verrostet.">)>
           <COND (,CIPHER-SOLVED
                  <TELL " Hinter einer offenen Klappe im Kaminaufbau führt eine verborgene Treppe hinunter.">)>
           <COND (<FSET? ,STUDY-DOOR ,OPENBIT>
                  <TELL " Die Eichentür nach Süden ist offen.">)
                 (,STUDY-UNLOCKED
                  <TELL " Die Eichentür im Süden ist zu, aber nicht verriegelt.">)
                 (T
                  <TELL " Die Eichentür nach Süden ist noch von innen verriegelt.">)>
           <CRLF>)>>

<ROUTINE LIBRARY-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Farbige Bänder hängen zwischen den Büchern. Auf dem Lesepult liegen lose Blätter.">
           <COND (<IN? ,DR-MORIARTY ,LIBRARY>
                  <TELL " Dr. Moriarty klopft gegen einen Buchrücken.">)>
           <COND (,CIPHER-SOLVED
                  <TELL " Hinter dem verschobenen Regal beginnt nach Osten der Geheimgang. Im Westen liegt die Eingangshalle.">)
                 (T
                  <TELL " Im Westen geht es zurück in die Eingangshalle.">)>
           <CRLF>)>>

<ROUTINE KITCHEN-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Ein blauer Wasserkessel zittert auf dem Herd. Ein Luftzug bewegt den Klingelzug.">
           <COND (<FSET? ,DRAWER ,OPENBIT> <TELL " Die Schublade ist offen.">)
                 (T <TELL " Die Schublade ist geschlossen.">)>
           <TELL " Die Treppe führt hinauf zur Eingangshalle. Im Westen liegt der Garten." CR>)>>

<ROUTINE GARDEN-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Um den trockenen Brunnen stehen Hecken, von denen der Regen tropft.">
           <COND (<AND <FSET? ,BLOOD-STAINED-KNIFE ,INVISIBLE> <IN? ,BLOOD-STAINED-KNIFE ,GARDEN>>
                  <TELL " Etwas glitzert tief in der Hecke.">)
                 (<AND <IN? ,BLOOD-STAINED-KNIFE ,GARDEN> <FSET? ,BLOOD-STAINED-KNIFE ,NDESCBIT>>
                  <TELL " Ein Messer hängt dort, wo du die Zweige geteilt hast.">)>
           <COND (<FSET? ,WINDOW ,OPENBIT>
                  <TELL " Das Fenster zum Arbeitszimmer steht im Nordosten offen.">)
                 (T
                  <TELL " Das Fenster zum Arbeitszimmer ist im Nordosten geschlossen.">)>
           <TELL " Im Norden liegt das Gewächshaus, im Süden das Dienerquartier und im Osten die Küche. Abwärts führt der Weg zur Unteren Mauer." CR>)>>

<ROUTINE DINING-ROOM-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Der Tisch ist für zwei gedeckt.">
           <COND (<EQUAL? ,CASE-ACT 3>
                  <TELL " Lady Ashworth lauscht in Richtung der Halle. Das schwarze Trauerband liegt neben ihrem Teller.">)
                 (,LADY-CONFRONTED
                  <TELL " Lady Ashworths Ehering liegt an ihrem Teller.">)
                 (T
                  <TELL " Vor ihrer unberührten Suppe dreht Lady Ashworth den Ehering am Finger.">)>
           <TELL " An der Wand steht ein Weinschrank mit Glastür">
           <COND (,CABINET-CLUE-SEEN <TELL ", in dessen staubigem Fach eine Flasche fehlt">)>
           <TELL ". Türen führen nach Osten zur Eingangshalle und nach Norden zur Speisekammer." CR>)>>

<ROUTINE GREENHOUSE-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Über den violetten Blüten und dem Pflanztisch tickt der Regen aufs Glas.">
           <COND (,POISON-IDENTIFIED
                  <TELL " Die Topfetiketten passen zur Flasche aus dem Arbeitszimmer.">)
                 (T
                  <TELL " In den Töpfen stecken gewellte Pflanzenetiketten.">)>
           <TELL " Die Tür zurück zum Garten liegt im Süden." CR>)>>

<ROUTINE SERVANTS-QUARTERS-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Am Fuß des letzten Bettes steht eine Holztruhe.">
           <COND (<==? ,CASE-ACT 3>
                  <TELL " Mr. Hudson steht bei seiner gepackten Reisetasche.">)
                 (,HUDSON-CONFRONTED
                  <TELL " Mr. Hudson sitzt reglos da, die Hände im Schoß.">)
                 (T
                  <TELL " Mr. Hudson poliert immer wieder den gleichen Löffel.">)>
           <TELL " Im Norden geht es zurück in den Garten." CR>)>>

<ROUTINE SECRET-PASSAGE-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Im schmalen Gang hinter dem Regal hängt Ruß.">
           <COND (<AND <IN? ,LANTERN ,WINNER> <FSET? ,LANTERN ,ONBIT>>
                  <TELL " Im Licht deiner Laterne zeichnen sich frische Absatzspuren im Staub ab.">)
                 (T <TELL " Im Staub zeichnen sich Schrammen ab.">)>
           <TELL " Im Westen liegt die Bibliothek. Eine steile Treppe führt im Kaminaufbau hinauf ins Arbeitszimmer." CR>)>>

<ROUTINE PANTRY-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Die Luft riecht süß nach Winteräpfeln. Holzkohlestaub färbt ein Regal schwarz. Im Süden ist das Speisezimmer. Die Treppe der Bediensteten führt hinauf zum Frauensteg." CR>)>>

<ROUTINE ENTRANCE-HALL-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL "Ein Kronleuchter hängt über einem verblassten Teppich.">
           <COND (<EQUAL? ,CASE-ACT 2>
                  <TELL " Ein Glockendraht zittert neben der Tür zum Arbeitszimmer.">)
                 (T
                  <TELL " Ein Glockendraht verläuft neben der Tür zum Arbeitszimmer.">)>
           <COND (<FSET? ,STUDY-DOOR ,OPENBIT>
                  <TELL " Die Eichentür zum Arbeitszimmer steht im Norden offen.">)
                 (,STUDY-UNLOCKED
                  <TELL " Die Eichentür zum Arbeitszimmer ist im Norden zu, aber nicht verriegelt.">)
                 (T
                  <TELL " Die Eichentür zum Arbeitszimmer ist im Norden verriegelt.">)>
           <TELL " Im Osten liegt die Bibliothek, im Westen das Speisezimmer. Die Treppe führt hinunter in die Küche. Das Tor liegt im Süden.">
           <COND (<AND ,INSPECTOR-PRESENT <IN? ,INSPECTOR ,ASHWORTH-ENTRANCE-HALL>>
                  <TELL " Inspektor Lestrade wartet mit aufgeschlagenem Notizbuch">
                  <COND (<IN? ,DR-MORIARTY ,ASHWORTH-ENTRANCE-HALL>
                         <TELL ". Neben ihm steht Dr. Moriarty mit dem Hut in der Hand">)>
                  <TELL ".">)
                 (<IN? ,DR-MORIARTY ,ASHWORTH-ENTRANCE-HALL>
                  <TELL " Dr. Moriarty wartet an der Tür, Hut in der Hand.">)>
           <CRLF>)>>

; --- Global Object Actions ---

<ROUTINE FOG-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Sie halten eine Hand im Nebel. Winzige Tropfen sammeln sich an den Haaren Ihres Handgelenks, bevor Sie sie auf Ihrer Haut spüren." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Der Nebel riecht nach Flussschlamm, Kohlerauch und Regen auf Eisen." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Der Nebel dämpft alles. Die Geräusche des Flusses scheinen aus allen Richtungen gleichzeitig zu kommen." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Man führt eine Hand durch sie hindurch. Sie schließt sich hinter den Fingern, kalt und nass." CR>
           <RTRUE>)>>

<ROUTINE GATES-F ()
    <COND (<VERB? OPEN RAISE> <TELL "Der Riegel ist in seiner angehobenen Position schnell verrostet. Man kann geradewegs durch die Tore nach Norden gehen." CR>)
          (<VERB? EXAMINE>
           <TELL "Die eisernen Tore tragen das Ashworth-Wappen. Ihr Riegel ist in der angehobenen Position verrostet." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Rost kommt auf Ihrem Handschuh in roten Flocken weg." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Man rappt an den Balken. Das Bügeleisen gibt eine trübe Note zurück und der Nebel schluckt sie." CR>
           <RTRUE>)
          (<VERB? MOVE PUSH>
           <TELL "Das Tor schwingt ein paar Zentimeter und stöhnt an seinen Scharnieren. Es ist bereits offen." CR>
           <RTRUE>)
          (<VERB? CLIMB-ON>
           <TELL "Es ist nicht nötig, die Tore zu erklimmen, sie stehen offen." CR>
           <RTRUE>)>>

<ROUTINE PATH-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Der Schotterweg wurde in Ventilatoren geharkt, ein Ventilator wurde vor der Haustür flach getreten." CR>
           <RTRUE>)
          (<VERB? KICK>
           <TELL "Man wischt den Kies ab. Er ist oben lose und unten hart gepackt." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Der Kies ist nass, scharfkantig und kalt." CR>
           <RTRUE>)>>

<ROUTINE HALL-TABLE-F ()
    <COND (<VERB? EXAMINE SEARCH>
           <TELL "Das Holz ist blank poliert. Nur ein paar kleine Kratzer von Schlüsseln sind geblieben. Hinten liegt eine Messinglupe in einem Ring aus Staub.">
           <COND (<AND <IN? ,MAGNIFYING-GLASS ,ASHWORTH-ENTRANCE-HALL> <NOT <FSET? ,MAGNIFYING-GLASS ,TOUCHBIT>>>
                  <TELL " Eine Messinglupe liegt in einem Ring aus Staub auf der Rückseite.">)>
           <CRLF>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Der Polier ist so frisch, dass er fast klebrig ist. Jemand hat heute hart an diesem Tisch gearbeitet." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Der Tisch gibt einen soliden, teuren Klopfen." CR>
           <RTRUE>)
          (<VERB? LOOK-UNDER>
           <TELL "Nichts ist unter dem Tisch, sondern saubere Bretter. Wer auch immer es poliert hat, hat auch darunter gefegt." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Bienenwachs und Terpentin." CR>
           <RTRUE>)>>

<ROUTINE CHANDELIER-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein einziger sauberer Kristall wirft einen Lichtfleck auf den Hallentisch. Die anderen tragen kleine Staubkappen." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Die Kristalle ticken schwach gegeneinander, als der Zug von der Haustür sie bewegt." CR>
           <RTRUE>)
          (<VERB? MOVE PUSH RUB>
           <TELL "Der Kronleuchter hängt weit über Ihrer Reichweite." CR>
           <RTRUE>)>>

<ROUTINE PORTRAITS-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Generationen von Ashworths schauen in schweren vergoldeten Rahmen nach unten, jeder von ihnen langnasig und missbilligend. Der neueste, von Lord Ashworth selbst, hängt ein wenig schief." CR>
           <RTRUE>)
          (<VERB? LOOK-BEHIND>
           <TELL "Man kippt einen Rahmen von der Wand. Dahinter steht nur ein blasses Quadrat aus ungeschminktem Papier und eine Spinne." CR>
           <RTRUE>)
          (<VERB? MOVE>
           <TELL "Die Rahmen sind schwer und hängen gerade an ihren Schnüren, die seit Jahren nicht mehr bewegt wurden." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Der Lack ist von feinen Rissen durchsetzt." CR>
           <RTRUE>)>>

<ROUTINE RUG-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Ein persischer Teppich in verblassten Rot- und Blautönen bedeckt den größten Teil des Bodens. Sein Stapel ist dünn auf dem Weg von der Haustür zum Arbeitszimmer abgenutzt." CR>
           <RTRUE>)
          (<VERB? LOOK-UNDER>
           <TELL "Du drehst eine Ecke des Teppichs zurück. Nur nackte Bretter und eine Staublinie, wo die Kante lag." CR>
           <RTRUE>)
          (<VERB? MOVE>
           <TELL "Der Teppich ist schwer und liegt flach. Nichts darunter hat einen Klumpen gemacht." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Der Stapel wird dünn in der Mitte getragen, wo Generationen gegangen sind." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Feuchtwolle und Staub." CR>
           <RTRUE>)>>

<ROUTINE CHALK-OUTLINE-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Die Kreide folgt einem Körper, der mit dem Gesicht nach unten gefallen ist. Drei Blutstropfen beginnen hinter den Schultern. Ein Stuhlbein hat eine kurze Furche durch den Teppich in Richtung Kamin gezogen.">
           <COND (<AND <IN? ,POISON-BOTTLE ,STUDY> <NOT <FSET? ,POISON-BOTTLE ,TOUCHBIT>>>
                  <TELL " Nichts in der Gliederung erklärt die Flasche auf dem Kaminsims.">)>
           <CRLF>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Kreide schmiert unter deinem Finger. Du hörst sofort auf; Lestrade wird es so wollen, wie es ist." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "In der Nähe des Teppichs riecht die Luft nach Kreide und nach altem Eisen." CR>
           <RTRUE>)
          (<VERB? KICK>
           <TELL "Sie halten sich gut von der Umrisse fern." CR>
           <RTRUE>)>>

; === NPC ACTIONS ===

<ROUTINE MR-HUDSON-F ()
    <COND (<VERB? ACCUSE> <V-ACCUSE>)
          (<VERB? EXAMINE>
           <COND (<==? ,CASE-ACT 3>
                  <TELL "Mr. Hudson steht neben einem gepackten Teppichsack, in seiner Eile falsch geknöpft. Er sieht erleichtert aus, dass Sie es bemerkt haben." CR>)
                 (,HUDSON-CONFRONTED
                  <TELL "Herr Hudson hat aufgehört, den gleichen Löffel zu polieren. Seine Hände sind jetzt ruhig, obwohl er den belastenden Brief auf Armlänge hält." CR>)
                 (T
                  <TELL "Mr. Hudson poliert einen silbernen Löffel immer und immer wieder; das Tuch quietscht jedes Mal, wenn sich seine Hand festzieht." CR>)>
           <RTRUE>)
          (<VERB? TELL>
           <COND (<NOT ,PRSI>
                  <TELL "Hudson faltet sein Poliertuch. „Der Hausherr, mein Alibi, der Schlüssel zum Arbeitszimmer oder Dr. Moriarty? Fragen Sie nur, Sir.“" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,MASTER-TOPIC>
                  <TELL "Lord Ashworth hatte Feinde, Sir. Dr. Moriarty besuchte oft, und ihre Argumente wurden schlimmer." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,ALIBI-TOPIC>
                   <TELL "„Ich war den ganzen Abend in den Räumen der Dienerschaft. Die anderen können das bestätigen.“" CR>
                   <COND (<NOT ,HUDSON-INTERVIEWED>
                          <SETG HUDSON-INTERVIEWED T>
                          <SETG SUSPECTS-INTERVIEWED <+ ,SUSPECTS-INTERVIEWED 1>>
                          <SCORE-UPD 5>
                          <CHECK-CASE-PROGRESS>)>
                   <RTRUE>)
                 (<EQUAL? ,PRSI ,KEY-TOPIC>
                  <COND (,HUDSON-KEY-GIVEN
				  <TELL "\"Der Studienschlüssel ist auf dem Schlüsselring, den ich Ihnen gegeben habe, Sir.\"" CR>)
				 (T
				  <TELL "\"Sie brauchen den Studienschlüssel, Sir.\" Er gibt Ihnen die Hand " THE ,KEYRING ,PERIOD>
				  <SETG HUDSON-KEY-GIVEN T>
				  <MOVE ,KEYRING ,WINNER>
				  <FSET ,KEYRING ,TOUCHBIT>)>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,MORIARTY-TOPIC>
                  <TELL "Dr. Moriarty besuchte ihn oft. Er und der Meister hatten ernsthafte Meinungsverschiedenheiten." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,CASE-TOPIC>
                  <TELL "\"Seine Herrschaft nannte es einen privaten Streit\", sagt Hudson. \"Private Streitereien lassen normalerweise keine Giftflaschen und Polizisten in der Halle.\"" CR>
                  <RTRUE>)
                 (<OR <IN? ,PRSI ,INTQUOTE> <IN? ,PRSI ,QUOTE>>
                  <TELL "Ich bin mir nicht sicher, was du meinst." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,ROOMS>
                  <TELL "Ich bin in der Dienststelle." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,MR-HUDSON ,HUDSON-NAME>
                  <TELL "Ja? Was ist das?" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,LADY-ASHWORTH ,ASHWORTH-NAME>
                  <TELL "Lady Ashworth? Sie war im Salon, glaube ich." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,DR-MORIARTY>
                  <TELL "Dr. Moriarty? Er besuchte oft. Er und der Meister hatten... Meinungsverschiedenheiten." CR>
                   <RTRUE>)
                 (<EQUAL? ,PRSI ,DEAD-LETTER>
                  <TELL "Ein Brief? Ich weiß nichts von solchen Dingen." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,BLOOD-STAINED-KNIFE>
                  <TELL "Ein Messer? Ich erkenne es nicht." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,POISON-BOTTLE ,POISON-TOPIC>
                  <TELL "Gift? Ich würde solche Dinge nie anfassen." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,KEYRING>
                  <COND (,HUDSON-KEY-GIVEN
                         <TELL "\"Der Studienschlüssel ist der lange auf diesem Ring, Sir. Es gehört Ihnen, solange die Untersuchung es braucht.\"" CR>)
                        (T
                         <SETG HUDSON-KEY-GIVEN T>
                         <MOVE ,KEYRING ,WINNER>
                         <FSET ,KEYRING ,TOUCHBIT>
                         <TELL "\"Der Schlüsselring? Ich nehme an, Sie werden das brauchen, Sir.\" Er gibt Ihnen die Hand " THE ,KEYRING ,PERIOD>)>
                  <RTRUE>)
                 (T
                  <TELL "\"Ich weiß nichts darüber, Sir\", sagt Hudson." CR>
                  <RTRUE>)>)
          (<VERB? SHOW GIVE>
           <COND (<EQUAL? ,PRSO ,DEAD-LETTER>
                  <COND (,HUDSON-CONFRONTED
                         <TELL "Hudson rührt den Brief nicht wieder an. „Ich weiß noch, wie spät es war, Sir. Zwanzig nach neun. Und Moriarty war hinter mir auf der Treppe.“" CR>)
                        (T
                         <SETG HUDSON-CONFRONTED T>
                         <TELL "Mr. Hudsons Poliertuch bleibt stehen. „Ich trug diesen Brief zum Arbeitszimmer“, sagt er. „Moriarty folgte mir nach oben. Ich schwieg, weil ich befürchtete, Lord Ashworths Tod ausgeliefert zu haben.“" CR>)>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,BLOOD-STAINED-KNIFE>
                  <TELL "Mr. Hudson schreckt zurück. „Das habe ich noch nie gesehen." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,POISON-BOTTLE>
                  <TELL "Mr. Hudsons Augen weiten sich. „Gift? Ich weiß nichts von Gift." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,FOOTPRINT-CAST>
                  <TELL "Hudson stellt seinen breiten Arbeitsstiefel neben die Besetzung, ohne gefragt zu werden. \"Nicht meine, Sir. Und die rechte Ferse des Arztes fängt sich immer auf dem Treppenteppich an.\"" CR>
                  <RTRUE>)
                 (T
                  <TELL "Mr. Hudson untersucht den Gegenstand. \"Ich sehe nicht, wie das relevant ist.\"" CR>
                  <RTRUE>)>)
          (<VERB? SMELL>
           <TELL "Silberlack und Boot Blacking." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Hudson atmet durch seine Nase und sagt nichts, bis er angesprochen wird." CR>
           <RTRUE>)
          (<VERB? ATTACK KICK>
           <TELL "Hudson flinches. Sie sind hier, um einen Mörder zu finden, nicht um ein weiteres Opfer zu machen." CR>
           <RTRUE>)>>

<ROUTINE LADY-ASHWORTH-F ()
    <COND (<VERB? ACCUSE> <V-ACCUSE>)
          (<VERB? EXAMINE>
           <COND (<==? ,CASE-ACT 3>
                  <TELL "Lady Ashworth hat das schwarze Band aus ihrem Hals entfernt und es neben den leeren Teller gelegt. Sie beobachtet den Flur und lauscht Lestrades Stiefeln." CR>)
                 (,LADY-CONFRONTED
                  <TELL "Lady Ashworths unberührte Umgebung wurde beiseite geschoben. Die eine Hand greift ihren Ehering, die andere ist offen auf dem Tisch und verbirgt sein Zittern nicht mehr." CR>)
                 (T
                  <TELL "Lady Ashworth sitzt vor zwei Plätzen. Ihre Suppe ist gefilmt, und ihr unberührtes Besteck bleibt genau parallel zum Teller." CR>)>
           <RTRUE>)
          (<VERB? TELL>
           <COND (<NOT ,PRSI>
                  <TELL "Lady Ashworth hebt den Blick. „Geht es um meine Ehe, mein Alibi oder den Mord? Fragen Sie. Ich kann Ihnen nicht versprechen, dass Ihnen die Antworten gefallen.“" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,MARRIAGE-TOPIC>
                  <TELL "Unsere Ehe war schwierig, aber ich habe meinen Mann nicht getötet." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,ALIBI-TOPIC>
                   <TELL "„Ich war den ganzen Abend im Salon. Die Dienerschaft hat mich dort gesehen.“" CR>
                   <SETG LADY-ALIBI-CLAIMED T>
                   <COND (<NOT ,LADY-INTERVIEWED>
                          <SETG LADY-INTERVIEWED T>
                          <SETG SUSPECTS-INTERVIEWED <+ ,SUSPECTS-INTERVIEWED 1>>
                          <SCORE-UPD 5>
                          <CHECK-CASE-PROGRESS>)>
                   <RTRUE>)
                 (<EQUAL? ,PRSI ,CASE-TOPIC>
                  <TELL "\"Nennen Sie es einen Fall, wenn das Ihnen hilft, Abstand zu halten\", sagt Lady Ashworth. \"Für mich ist es der Mord an meinem Mann. Finden Sie heraus, wer diese verschlossene Tür überquert hat.\"" CR>
                  <RTRUE>)
                 (<OR <IN? ,PRSI ,INTQUOTE> <IN? ,PRSI ,QUOTE>>
                  <TELL "Ich bin mir nicht sicher, was du meinst." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,ROOMS>
                  <TELL "„Ich war den ganzen Abend im Salon. Die Dienerschaft hat mich dort gesehen.“" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,LADY-ASHWORTH ,ASHWORTH-NAME>
                  <TELL "Ja? Was ist das?" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,MASTER-TOPIC>
                  <TELL "\"Mein Mann war ein harter Mann zu lieben und ein leicht zu verdanken\", sagt Lady Ashworth. \"Er hielt seine Konten näher als seine Frau.\"" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,WAX-SEAL>
                  <TELL "\"Moriarty besiegelte jede private Lieferung mit einem M\", sagt sie. \"Mein Mann hasste die Theatralizität davon.\"" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,DR-MORIARTY ,MORIARTY-TOPIC>
                  <TELL "Dr. Moriarty war ein häufiger Gast. Mein Mann schuldete ihm Geld." CR>
                   <RTRUE>)
                 (<EQUAL? ,PRSI ,MR-HUDSON ,HUDSON-NAME>
                  <TELL "Herr Hudson? Er ist seit Jahren im Haushalt. Loyal, aber nervös." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,DEAD-LETTER>
                  <TELL "Ein Brief? Woher hast du das?" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,BLOOD-STAINED-KNIFE>
                  <TELL "Ein Messer? Ich weiß nichts darüber." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,POISON-BOTTLE ,POISON-TOPIC>
                  <TELL "Gift? Ich weiß nichts von solchen Dingen." CR>
                  <RTRUE>)
                 (T
                  <TELL "\"Ich weiß nichts darüber\", sagt Lady Ashworth." CR>
                  <RTRUE>)>)
          (<VERB? SHOW GIVE>
           <COND (<EQUAL? ,PRSO ,DEAD-LETTER>
                  <COND (,LADY-CONFRONTED
                         <TELL "Lady Ashworth drückt einen Finger auf die alte Falte. „Der erste Entwurf nannte auch den Laborbericht. Ich erinnere mich an die Summe: fünfhundert Pfund." CR>)
                        (T
                         <SETG LADY-CONFRONTED T>
                         <TELL "Lady Ashworth liest die Drohung zweimal. Das Papier raschelt an ihrem Ring. „Mein Mann wollte Moriarty an diesem Abend entlarven. Den ersten Entwurf habe ich verbrannt. Diesen hier konnte ich nicht verbrennen.“ Sie faltet den Brief an der alten Falz und reicht ihn dir, ohne die Schrift zu berühren. „Wenn Sie ihn Lestrade zeigen, sagen Sie ihm, dass ich meinen Mann aufhalten wollte. Für einen Mord macht mich das noch lange nicht verantwortlich.“" CR>)>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,BLOOD-STAINED-KNIFE>
                  <TELL "Lady Ashworth schreckt zurück. \"Das habe ich noch nie gesehen.\"" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,POISON-BOTTLE>
                  <TELL "Lady Ashworths Augen weiten sich. \"Gift? Ich weiß nichts von Gift.\"" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,WAX-SEAL>
                  <TELL "Lady Ashworth wendet das Siegel zum Licht. „Moriarty besiegelte jede private Lieferung mit diesem Zeichen. Mein Mann hasste die Theatralizität davon." CR>
                  <RTRUE>)
                 (T
                  <TELL "Lady Ashworth untersucht den Gegenstand. \"Ich sehe nicht, wie das relevant ist.\"" CR>
                  <RTRUE>)>)
          (<VERB? SMELL>
           <TELL "Violettes Wasser und der Rauch der kalten Esszimmerlampe." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Lady Ashworth atmet sehr gleichmäßig, als würde sie zählen." CR>
           <RTRUE>)
          (<VERB? ATTACK KICK>
           <TELL "Du bist gekommen, um Lady Ashworth zu helfen, nicht, um sie zu erschrecken." CR>
           <RTRUE>)>>

<ROUTINE DR-MORIARTY-F ()
    <COND (<VERB? ACCUSE> <V-ACCUSE>)
          (<VERB? EXAMINE>
          <COND (<==? ,CASE-ACT 3>
                  <COND (,FOOTPRINT-DETAIL-FOUND
                         <TELL "Dr. Moriarty hat die Bibliothek für die Haustür verlassen. Schlammsprossen seine polierten Stiefel; der sichelförmige Einschnitt in seiner rechten Ferse passt zu den Details, die Sie im Gartenbeguß gefunden haben." CR>)
                        (T
                         <TELL "Dr. Moriarty hat die Bibliothek für die Haustür verlassen. Mud sommersprossen seine polierten 10 Stiefel, und er hält die rechte Ferse von Ihnen abgewandt." CR>)>)
                 (,MORIARTY-CONFRONTED
                  <TELL "Ein Halbmond aus Schweiß verdunkelt Dr. Moriartys Kragen. Seine behandschuhte rechte Hand bleibt in seiner Manteltasche, während seine Augen die Türen zählen." CR>)
                 (T
                  <TELL "Dr. Moriarty steht zu den wissenschaftlichen Folios, einem makellosen Fingernagel, der einen stetigen Viertakt-Rhythmus klopft." CR>)>
           <RTRUE>)
          (<VERB? TELL>
           <COND (<NOT ,PRSI>
                  <TELL "Moriarty klappt den Folianten zu. „Meine Versuche? Oder wollen Sie nach dem Gift fragen?“ Beim letzten Wort wird seine Stimme schärfer." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,EXPERIMENTS-TOPIC>
                  <TELL "Meine Experimente betreffen Heilpflanzen. Lord Ashworth finanzierte einen Teil der Arbeit." CR>
                  <RTRUE>)
                 (<OR <EQUAL? ,PRSI ,POISON-TOPIC>
                      <EQUAL? ,PRSI ,POISON-BOTTLE>>
                   <TELL "„Eisenhut? Aconitum? Ich habe etwas davon für meine Forschung. Das beweist gar nichts.“" CR>
                   <COND (<IN? ,DR-MORIARTY ,LIBRARY>
                          <TELL "Er stellt den Folianten sorgfältig ins Regal und geht in die Eingangshalle. Dort bleibt er stehen und behält die Haustür im Auge." CR>)>
                   <SETG MORIARTY-POISON-KNOWN T>
                   <SETG MORIARTY-CONFRONTED T>
                   <COND (<NOT ,MORIARTY-INTERVIEWED>
                          <SETG MORIARTY-INTERVIEWED T>
                          <SETG SUSPECTS-INTERVIEWED <+ ,SUSPECTS-INTERVIEWED 1>>
                          <SCORE-UPD 5>
                          <CHECK-CASE-PROGRESS>)>
                  <MOVE ,DR-MORIARTY ,ASHWORTH-ENTRANCE-HALL>
                  <RTRUE>)
                 (<OR <IN? ,PRSI ,INTQUOTE> <IN? ,PRSI ,QUOTE>>
                  <TELL "Ich bin mir nicht sicher, was du meinst." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,ROOMS>
                  <TELL "Ich war den ganzen Abend in meinem Labor. Fragen Sie meinen Assistenten." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,DR-MORIARTY ,MORIARTY-TOPIC>
                  <TELL "Ja? Was ist das?" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,LADY-ASHWORTH ,ASHWORTH-NAME>
                  <TELL "Lady Ashworth? Sie ist eine feine Frau, gefangen in einer schwierigen Ehe." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,MR-HUDSON ,HUDSON-NAME>
                  <TELL "Herr Hudson? Er ist ein Diener. Was ist mit ihm?" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,DEAD-LETTER>
                  <TELL "Ein Brief? Ich weiß nichts darüber." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,BLOOD-STAINED-KNIFE>
                  <TELL "Ein Messer? Ich benutze chirurgische Werkzeuge in meiner Arbeit. Das ist keins davon." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,POISON-BOTTLE>
                  <TELL "„Eisenhut? Aconitum? Ich habe etwas davon für meine Forschung. Das beweist gar nichts.“" CR>
                   <SETG MORIARTY-POISON-KNOWN T>
                   <RTRUE>)
                 (<EQUAL? ,PRSI ,SECRET-LEDGER>
                  <TELL "Ein Hauptbuch? Ich weiß nicht, wovon du sprichst." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,BANK-STATEMENT>
                  <TELL "Ein Kontoauszug? Das sind private Informationen." CR>
                  <RTRUE>)
                 (T
                  <TELL "\"Ich weiß nichts darüber\", sagt Moriarty mit dünner Geduld." CR>
                  <RTRUE>)>)
          (<VERB? SHOW GIVE>
           <COND (<EQUAL? ,PRSO ,DEAD-LETTER>
                  <COND (,MORIARTY-CONFRONTED
                         <TELL "Moriarty lehnt den Brief ab. „Sie haben diesen Trick bereits ausgeführt. Seine Augen kehren immer noch zur Unterschrift zurück." CR>)
                        (T
                         <SETG MORIARTY-CONFRONTED T>
                         <TELL "Dr. Moriarty liest nur die erste Zeile, bevor er den Brief entlang seiner alten Falte faltet. \"Erpressung\", sagt er zu schnell, bevor er fragt, wo Sie ihn gefunden haben." CR>)>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,BLOOD-STAINED-KNIFE>
                  <TELL "Dr. Moriarty schreckt zurück. \"Das habe ich noch nie gesehen.\"" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,POISON-BOTTLE>
                  <TELL "Dr. Moriartys Augen weiten sich. \"Das ist meine Forschung. Wie hast du es bekommen?\"" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,SECRET-LEDGER>
                  <TELL "Dr. Moriarty liest das Hauptbuch. \"Wo haben Sie das gefunden?\"" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,BANK-STATEMENT>
                  <TELL "Dr. Moriarty liest die Aussage: \"Das sind private Informationen!\"" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,FOOTPRINT-CAST>
                  <COND (,FOOTPRINT-DETAIL-FOUND
                         <TELL "Moriarty wirft einen Blick auf den sichelförmigen Nick in der Besetzung, dann rutscht sein rechter Stiefel hinter der linken Seite. „Gips schrumpft, sagt er. Sie hatten den Defekt nicht erwähnt." CR>)
                        (T
                         <TELL "Moriarty schaut von der Größe zehn bis zu seinen eigenen polierten Stiefeln. \"Eine gewöhnliche Größe\", sagt er und hält seine rechte Ferse flach auf dem Boden." CR>)>
                  <RTRUE>)
                 (T
                  <TELL "Dr. Moriarty untersucht den Gegenstand. \"Ich sehe nicht, wie das relevant ist.\"" CR>
                  <RTRUE>)>)
          (<VERB? SMELL>
           <TELL "Carbolische Seife und darunter etwas Grünes und Bitteres, wie zerkleinerte Stängel." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Moriarty summt unter seinem Atem, immer die gleichen vier Schläge." CR>
           <RTRUE>)
          (<VERB? ATTACK KICK>
           <TELL "Moriarty tritt ordentlich zur Seite. \"Gewalt, Detektiv? Das würde mich überzeugen.\"" CR>
           <RTRUE>)>>

<ROUTINE INSPECTOR-F ()
    <COND (<VERB? EXAMINE>
           <COND (<AND ,LETTER-PRESENTED ,POISON-PRESENTED ,MOTIVE-PRESENTED>
                  <TELL "Inspektor Lestrade hat drei Seiten seines Notizbuchs gefüllt, sein Bleistift ruht nun unter den Worten Bedrohung, Methode und MOTIVE." CR>)
                 (<OR ,LETTER-PRESENTED ,POISON-PRESENTED ,MOTIVE-PRESENTED>
                  <TELL "Inspektor Lestrade hat eine Kette von Beweisen auf einer Notizbuchseite begonnen und absichtliche Lücken für das hinterlassen, was Sie noch nicht bewiesen haben." CR>)
                 (T
                  <TELL "Inspektor Lestrade steht unter dem Kronleuchter mit Regen auf den Schultern. Sein Notizbuch ist für eine saubere Seite geöffnet." CR>)>
           <RTRUE>)
          (<VERB? TELL>
           <COND (<NOT ,PRSI>
                  <TELL "\"Fragen Sie mich nach dem Fall\", sagt Lestrade. \"Dann zeigen Sie mir, was Sie beweisen können.\"" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,CASE-TOPIC>
                  <TELL "Geben Sie mir den Fall als Kette, nicht als einen Sack von Objekten: Zeigen Sie mir die Bedrohung, die Methode und das Motiv. Dann beschuldigen Sie Ihren Verdächtigen und wählen Sie, welcher Beweis die Anklage anführt." CR>
                  <RTRUE>)
                 (<OR <IN? ,PRSI ,INTQUOTE> <IN? ,PRSI ,QUOTE>>
                  <TELL "Ich bin mir nicht sicher, was du meinst." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,ROOMS>
                  <TELL "Was hast du gefunden, Detektiv?" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,INSPECTOR>
                  <TELL "Ja? Was ist das?" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,DR-MORIARTY ,MORIARTY-TOPIC>
                  <TELL "Dr. Moriarty? Ein angesehener Wissenschaftler. Sie brauchen starke Beweise." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,LADY-ASHWORTH ,ASHWORTH-NAME>
                  <TELL "Lady Ashworth? Sie hat ein Alibi. Welche Beweise haben Sie?" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,MR-HUDSON ,HUDSON-NAME>
                  <TELL "Mr. Hudson? Er war in den Diensträumen. Welche Beweise haben Sie?" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,DEAD-LETTER>
                  <TELL "Ein Brief? Lassen Sie es mich sehen." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,BLOOD-STAINED-KNIFE>
                  <TELL "Ein Messer? Lassen Sie es mich sehen." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,POISON-BOTTLE ,POISON-TOPIC>
                  <TELL "Gift? Lassen Sie es mich sehen." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,SECRET-LEDGER>
                  <TELL "Ein Ledger? Lassen Sie es mich sehen." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSI ,BANK-STATEMENT>
                  <TELL "Ein Kontoauszug? Lassen Sie es mich sehen." CR>
                  <RTRUE>)
                 (T
                  <TELL "\"Ich weiß nichts darüber\", sagt Lestrade. \"Zeigen Sie mir, was Sie beweisen können.\"" CR>
                  <RTRUE>)>)
          (<VERB? SHOW GIVE>
           <COND (<EQUAL? ,PRSO ,DEAD-LETTER>
                  <SETG LETTER-PRESENTED T>
                  <TELL "Der Inspektor liest Ashworths Drohung und unterstreicht Moriartys Namen. „Er wollte ihn zum Schweigen bringen und hatte Gelegenheit dazu. Das ist das erste Glied.“" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,BLOOD-STAINED-KNIFE>
                  <TELL "Der Inspektor untersucht das Messer. „Die Klinge des Chirurgen passt in die Wunde. Das eingravierte M ist ein Blei, aber ein Monogramm allein wird keine Überzeugung sichern." CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,POISON-BOTTLE>
                  <COND (<NOT ,POISON-IDENTIFIED>
                         <TELL "Lestrade liest das Etikett, ohne die Flasche zu entkorken. „Ein Etikett sagt mir, was jemand geschrieben hat. Vergleichen Sie es mit den Gewächshausetiketten, bevor Sie mich bitten, es zu beweisen." CR>)
                        (,POISON-PRESENTED
                         <TELL "Lestrade tippt auf den Eintrag in seinem Notizbuch. „Eisenhut. Ich habe Ihren Vergleich Wort für Wort festgehalten.“" CR>)
                        (T
                         <SETG POISON-PRESENTED T>
                         <TELL "Der Inspektor vergleicht das Etikett mit deinen Notizen aus dem Gewächshaus. „Eisenhut. Moriarty hat zugegeben, dass er welchen besitzt. Damit konnte er Ashworth schwächen, bevor er zustach. Das zweite Glied.“" CR>)>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,SECRET-LEDGER>
                  <TELL "Der Inspektor liest das Hauptbuch. \"Das Hauptbuch stellt die Schulden fest. Verbinden Sie sie nun mit der Bedrohung und dem Gift.\"" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,BANK-STATEMENT>
                  <SETG MOTIVE-PRESENTED T>
                  <TELL "Der Inspektor legt den Kontoauszug neben das geheime Kontobuch. „In beiden stehen dieselben fünfhundert Pfund. Schulden und Erpressung. Das Motiv. Jetzt ist die Beweiskette vollständig.“" CR>
                  <RTRUE>)
                 (<EQUAL? ,PRSO ,FOOTPRINT-CAST>
                  <COND (,FOOTPRINT-DETAIL-FOUND
                         <TELL "Lestrade vergleicht die Besetzung mit Moriartys rechtem Stiefel. Die beiden sichelförmigen Einschnitte treffen sich Kante für Kante. „Route Beweise, sagt er und zeichnet eine Linie von GARDEN zu STUDY." CR>)
                        (T
                         <TELL "Lestrade misst die Besetzung. „Size ten narrows matters, but inspect the wear before you call it individual evidence." CR>)>
                  <RTRUE>)
                 (T
                  <TELL "Der Inspektor untersucht den Gegenstand. \"Ich sehe nicht, wie das relevant ist.\"" CR>
                  <RTRUE>)>)
          (<VERB? SMELL>
           <TELL "Nasswolle und Pfeifentabak." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Lestrade klopft seinen Bleistift gegen das Notizbuch und wartet." CR>
           <RTRUE>)
          (<VERB? ATTACK KICK>
           <TELL "Einen Offizier von Scotland Yard anzugreifen, würde diese Untersuchung beenden, und das nicht zu Ihren Gunsten." CR>
           <RTRUE>)>>

; === VERB ACTIONS ===

<ROUTINE V-TAKE ()
    <COND (<FSET? ,PRSO ,TAKEBIT>
           <MOVE ,PRSO ,WINNER>
           <FCLEAR ,PRSO ,NDESCBIT>
           <FSET ,PRSO ,TOUCHBIT>
           <TELL "Sie nehmen die " D ,PRSO "." CR>
           <RTRUE>)
          (T
           <TELL "Das kannst du nicht ertragen." CR>
           <RTRUE>)>>

<ROUTINE V-DROP ()
    <COND (<IN? ,PRSO ,WINNER>
           <MOVE ,PRSO ,HERE>
           <TELL "Du lässt die " D ,PRSO "." CR>
           <RTRUE>)
          (T
           <TELL "Das haben Sie nicht." CR>
           <RTRUE>)>>

"Each taste of the wolfsbane costs health; the warnings grow plainer, the
pantry charcoal restores a step, and the third taste ends the story."

<ROUTINE TASTE-POISON ()
    <SETG PLAYER-HEALTH <- ,PLAYER-HEALTH 1>>
    <COND (<==? ,PLAYER-HEALTH 2>
           <TELL "Eine bittere Spur berührt Ihre Zunge. Ihre Vision schwimmt und Ihr Puls stolpert; vielleicht war das nicht klug." CR>)
          (<==? ,PLAYER-HEALTH 1>
           <TELL "Deine Lippen werden taub und dein Herz klopft ungleichmäßig an deine Rippen." CR>)
          (T
           <TELL "Die Taubheit breitet sich von deinem Mund bis zu deinen Fingern aus. Du setzt dich fest auf den Boden und dein Herz stolpert und stolpert wieder und bleibt stehen. Ashworths Mörder wird von jemand anderem gefunden, wenn er überhaupt gefunden wird." CR CR "DIE MORDE VON LIMEHOUSE — FALL UNGELÖST" CR>
           <SETG GAME-LOST T>
           <SETG GAME-ENDED T>
           <FINISH>)>>

<ROUTINE V-USE ()
    <TELL "Sie können das hier nicht verwenden." CR>
    <RTRUE>>

<ROUTINE V-USE-ON ()
    <TELL "Sie versuchen es, aber nichts Nützliches kommt daraus." CR>
    <RTRUE>>

<ROUTINE V-EAT ()
    <COND (<EQUAL? ,PRSO ,POISON-BOTTLE>
           <TASTE-POISON>
           <RTRUE>)
          (T
           <TELL "Verkostung " D ,PRSO " Ich würde Ihnen nichts Nützliches sagen." CR>
           <RTRUE>)>>

<ROUTINE V-SHOW ()
    <COND (<FSET? ,PRSI ,ACTORBIT>
           <TELL D ,PRSI " Blickt es an und sagt nichts." CR>)
          (T
           <TELL "Du kannst den Menschen nur Dinge zeigen." CR>)>
    <RTRUE>>

<ROUTINE V-OPEN ()
    <COND (<OR <FSET? ,PRSO ,CONTBIT>
               <FSET? ,PRSO ,DOORBIT>>
           <COND (<FSET? ,PRSO ,OPENBIT>
                  <TELL "Die " D ,PRSO " ist bereits offen." CR>)
                 (T
                  <FSET ,PRSO ,OPENBIT>
                  <TELL "Du öffnest die " D ,PRSO "." CR>
                  <COND (<FSET? ,PRSO ,CONTBIT>
                         <V-LOOK-INSIDE>)>)>
           <RTRUE>)
          (T
           <TELL "Das kannst du nicht öffnen." CR>
           <RTRUE>)>>

<ROUTINE V-CLOSE ()
    <COND (<OR <FSET? ,PRSO ,CONTBIT>
               <FSET? ,PRSO ,DOORBIT>>
           <COND (<FSET? ,PRSO ,OPENBIT>
                  <FCLEAR ,PRSO ,OPENBIT>
                  <TELL "Sie schließen die " D ,PRSO "." CR>)
                 (T
                  <TELL "Die " D ,PRSO " ist bereits geschlossen." CR>)>
           <RTRUE>)
          (T
           <TELL "Du kannst das nicht schließen." CR>
           <RTRUE>)>>

<ROUTINE V-ACCUSE ()
    <COND (<EQUAL? ,PRSO ,DR-MORIARTY>
           <COND (<NOT ,INSPECTOR-PRESENT>
                  <TELL "Lestrade kommt, sobald du alle drei Verdächtigen befragt und mindestens drei Beweisstücke gefunden hast." CR>
                  <COND (<NOT ,MORIARTY-INTERVIEWED>
                         <TELL "Frag Moriarty nach dem Gift aus seinen Experimenten." CR>)>
                  <COND (<NOT ,LADY-INTERVIEWED>
                         <TELL "Frag Lady Ashworth im Speisezimmer nach ihrem Alibi." CR>)>
                  <COND (<NOT ,HUDSON-INTERVIEWED>
                         <TELL "Frag Mr. Hudson im Dienerquartier nach seinem Alibi." CR>)>
                  <COND (<L? ,EVIDENCE-FOUND 3>
                         <TELL "Du hast " N ,EVIDENCE-FOUND " von drei Beweisstücken gefunden." CR>)>
                  <RTRUE>)
                 (<NOT <AND ,LETTER-PRESENTED ,POISON-PRESENTED ,MOTIVE-PRESENTED>>
                  <TELL "Lestrade klappt sein Notizbuch zu. „Sie haben Fundstücke. Was mir fehlt, ist die Verbindung. Zeigen Sie mir die Drohung, das Gift und das finanzielle Motiv.“" CR>
                  <RTRUE>)
                 (<NOT ,PRSI>
                  <TELL "Lestrade nickt zu den Beweisstücken. „Womit beginnen Sie die Anklage?“ Tippe „Beschuldige Moriarty mit dem Brief“, um Ashworth selbst zu Wort kommen zu lassen, oder „Beschuldige Moriarty mit der Giftflasche“, um mit dem Gift zu beginnen." CR>
                  <RTRUE>)
                 (<OR <EQUAL? ,PRSI ,DEAD-LETTER>
                      <EQUAL? ,PRSI ,POISON-BOTTLE>>
                  <COND (<EQUAL? ,PRSI ,DEAD-LETTER>
                         <TELL "Moriarty behauptet, der Brief sei gefälscht. Dann nennt Hudson leise die Stunde, zu der er ihn überbrachte. Lady Ashworth legt den fehlenden ersten Entwurf vor." CR>)
                        (T
                         <TELL "Du beginnst mit dem Eisenhut. Moriarty nennt die genaue Konzentration, bevor Lestrade die Flasche entkorkt. Nach dem versehentlichen Geständnis wird es still in der Halle." CR>)>
                  <TELL CR "Du legst den Ablauf dar. Erst schwächte der Eisenhut Ashworth, dann traf ihn von hinten die schmale Klinge. Die Flasche und das Schild im Gewächshaus belegen das Gift. Das Kontobuch und der versteckte Auszug belegen die Schulden, die Ashworth offenlegen wollte.">
                  <COND (,CIPHER-SOLVED <TELL " Die verborgene Treppe erklärt die Flucht aus dem von innen verriegelten Arbeitszimmer.">)
                        (T <TELL " Die Tür war von innen verriegelt. Lestrade vermerkt, dass der Täter einen Fluchtweg gehabt haben muss, der noch ungeklärt ist.">)>
                  <COND (,FOOTPRINT-DETAIL-FOUND
                         <TELL " Die sichelförmige Kerbe unter der Lupe passt zu Moriartys rechtem Absatz. Damit lässt sich die Spur seinem Stiefel zuordnen. Die Größe allein hätte dazu nicht genügt.">)>
                  <COND
                        (,KNIFE-FOUND
                         <TELL " Das Chirurgenmesser passt zur Wunde. Seine Initialen allein verraten nicht, wer es führte.">)>
                  <COND (<IN? ,WAX-SEAL ,WINNER>
                         <TELL " Das Wachssiegel auf der privaten Lieferung trägt Moriartys Kennzeichen.">)>
                  <COND (<IN? ,TRUNK-LETTER ,WINNER>
                         <TELL " Der versteckte Warnzettel zeigt, dass schon vor dem Mord jemand mit einer Täuschung um das verschlossene Arbeitszimmer rechnete.">)>
                  <COND (<AND <IN? ,FOXGLOVE ,WINNER> <IN? ,CHARCOAL ,WINNER>>
                         <TELL " Die Funde aus der Speisekammer zeigen, was allgemein als gefährliche Arznei galt und weshalb gerade Eisenhut als Tatmittel infrage kommt.">)>
                  <CRLF>
                  <TELL CR "„Dr. Moriarty“, sagt Lestrade und legt ihm die Handschellen an. „Sie sind wegen des Mordes an Lord Ashworth verhaftet.“" CR>
                  <SETG KILLER-ACCUSED T>
                  <SETG CORRECT-ACCUSATION T>
                  <SETG GAME-WON T>
                  <SETG GAME-ENDED T>
                  <TELL CR "Im Morgengrauen lichtet sich der Nebel. Auf der Themse zeichnen sich die ersten Schiffe ab. Hudson bringt ungefragt Tee für vier. Lady Ashworth wird aussagen. Noch bevor die Kutsche Moriarty abgeholt hat, bietet dir Lestrade den nächsten unmöglichen Fall an." CR>
                  <COND (,LH-FERRY-PROVED
                         <TELL "In den ersten öffentlichen Bericht über Moriartys Wege kommt auch die Fährzeit, die er für käuflich hielt." CR>)>
                  <COND (,LH-DRUG-PROVED
                         <TELL "Die doppelte Bestellung aus der Apotheke kommt in einen eigenen Umschlag. Lestrade wird den Mann vorladen, der die Probe gewogen hat. Der Mann, der das Etikett zuschnitt, kann dazu nichts sagen." CR>)>
                  <COND (,LH-DEBT-TRACED
                         <TELL "Die Vermessung und die Schuldenliste gehen gemeinsam ans Abgabenamt. Jemand hatte dafür bezahlt, dass die Treppe geheim blieb. In ihre Instandhaltung ging das Geld jedenfalls nicht." CR>)>
                  <COND (,LH-WITNESS-LOGGED
                         <TELL "Lestrade legt die Zeugenaussage in die Ermittlungsakte. „Zum ersten Mal heute Abend können wir die Frau, die im Regen gewartet hat, selbst fragen, was sie gesehen hat.“" CR>)>
                  <TELL CR "DIE MORDE VON LIMEHOUSE — FALL GELÖST" CR>
                  <FINISH>)
                 (T
                  <TELL "Damit könntest du etwas beweisen. Für den Auftakt der Anklage eignen sich der Brief und das Gift besser." CR>
                  <RTRUE>)>)
          (<EQUAL? ,PRSO ,LADY-ASHWORTH>
           <TELL "Lady Ashworth hat ein Alibi. Die Beweise stimmen nicht überein." CR>
           <SETG WRONG-ATTEMPTS <+ ,WRONG-ATTEMPTS 1>>
           <RTRUE>)
           (<EQUAL? ,PRSO ,MR-HUDSON>
            <TELL "Mr. Hudson war im Quartier der Diener. Das Messer gehört nicht ihm." CR>
            <SETG WRONG-ATTEMPTS <+ ,WRONG-ATTEMPTS 1>>
            <RTRUE>)
           (<EQUAL? ,PRSO ,MORIARTY-TOPIC ,HUDSON-NAME ,ASHWORTH-NAME>
            <PERSON-OF ,PRSO> <TELL " ist nicht hier." CR>
            <RTRUE>)
           (T
           <TELL "Sie müssen einen bestimmten Verdächtigen benennen." CR>
           <RTRUE>)>>

<ROUTINE V-INVENTORY ()
    <TELL "Du trägst:" CR>
    <COND (<FIRST? ,WINNER>
           <PRINT-CONTENTS ,WINNER>
           <RTRUE>)
          (T
           <TELL "  nichts." CR>
           <RTRUE>)>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punkte: " N ,SCORE " von " N ,SCORE-MAX " in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 15> 1>> "." CR>
    <TELL "Beweisstücke: " N ,EVIDENCE-FOUND " von 5. Befragte Verdächtige: " N ,SUSPECTS-INTERVIEWED " von 3." CR>
    ,SCORE>

<ROUTINE SCORE-OBJ (OBJ "AUX" TEMP)
     <COND (<NOT <FSET? .OBJ ,TOUCHBIT>>
           <COND (<G? <SET TEMP <GETP .OBJ ,P?VALUE>> 0>
                 <SCORE-UPD .TEMP>
                 <PUTP .OBJ ,P?VALUE 0>
                 <FSET .OBJ ,TOUCHBIT>)>)>>

"Hints follow the case in order and name the next step, never the whole
solution at once."

<ROUTINE V-HINTS ()
    <COND (<AND <NOT ,CIPHER-SOLVED> <NOT ,STUDY-UNLOCKED>>
           <TELL "Hinweis: Vom Flur aus kommst du ohne Schlüssel nicht ins Arbeitszimmer. Mr. Hudson verwahrt die Schlüssel. Vielleicht gibt es einen anderen Weg. Lies die herausgerissene Seite in der Bibliothek und achte auf die farbigen Bänder." CR>)
          (<NOT ,DEAD-LETTER-FOUND>
           <TELL "Hinweis: Untersuche den Mahagonischreibtisch im Arbeitszimmer. Unter den Papieren liegt etwas, das Lord Ashworth schrieb und nie abschickte." CR>)
          (<NOT ,POISON-IDENTIFIED>
           <TELL "Hinweis: Vergleiche die Giftflasche mit den Pflanzen im Gewächshaus." CR>)
          (<NOT ,MORIARTY-INTERVIEWED>
           <TELL "Hinweis: Frage Moriarty nach Gift. Seine Versuche erklären, warum er es vorrätig hatte." CR>)
          (<NOT ,LADY-INTERVIEWED>
           <TELL "Hinweis: Frage Lady Ashworth nach dem Alibi. Du findest sie im Speisezimmer." CR>)
          (<NOT ,HUDSON-INTERVIEWED>
           <TELL "Hinweis: Frage Hudson nach dem Alibi. Er hält sich im Dienerquartier auf." CR>)
          (<NOT ,INSPECTOR-PRESENT>
           <TELL "Hinweis: Lestrade kommt, sobald du alle drei Verdächtigen befragt und mindestens drei Beweisstücke gefunden hast. Sieh in den Gartenhecken und auf dem Lesepult nach." CR>)
          (<NOT ,BANK-STATEMENT-FOUND>
           <TELL "Hinweis: Untersuche das Kästchen im Kamin des Arbeitszimmers. Ein Brief, eine violette Blüte und Schulden weisen auf denselben Namen." CR>)
          (<NOT <AND ,LETTER-PRESENTED ,POISON-PRESENTED ,MOTIVE-PRESENTED>>
           <TELL "Hinweis: Konfrontiere Lestrade nacheinander mit dem Brief, der Giftflasche und dem Kontoauszug. Sie belegen die Drohung, die Tatmethode und das Motiv." CR>)
          (T
           <TELL "Hinweis: Beschuldige Moriarty vor Lestrade mit dem Brief oder der Giftflasche." CR>)>
    <RTRUE>>

; === HELPER ROUTINES ===

<ROUTINE PRINT-CONTENTS (OBJ)
    <COND (<FIRST? OBJ>
           <PRINT-ITEMS <FIRST? OBJ>>
           <RTRUE>)
          (T
           <TELL "  nichts." CR>
           <RTRUE>)>>

<ROUTINE PRINT-ITEMS (ITEM)
    <COND (<NOT .ITEM> <RTRUE>)
          (T
           <TELL "  " D .ITEM CR>
           <PRINT-ITEMS <NEXT? .ITEM>>)>>

; === GLOBAL OBJECT ACTIONS ===

<OBJECT INTQUOTE
      (IN GLOBAL-OBJECTS)
      (DESC "Zitat")
      (SYNONYM QUOTE QUOTATION ZITAT)
      (FLAGS ARTICLEBIT)>

<OBJECT QUOTE
      (IN GLOBAL-OBJECTS)
      (DESC "Zitat")
      (SYNONYM QUOTATION ZITAT)
      (FLAGS ARTICLEBIT)>

; === PUZZLE LOGIC ===

"The right order opens the shelf whether or not the reader still carries the
torn page; it used to refuse with a line about the page, after all four books
had been pressed correctly."

<ROUTINE SOLVE-CIPHER ()
    <TELL "Das blaue Buch rastet mit einem letzten Klicken ein. Ein Teil des Regals gleitet zur Seite. Dahinter öffnet sich nach Osten ein gemauerter Gang." CR>
    <SETG CIPHER-SOLVED T>
    <SETG SECRET-PASSAGE-FOUND T>
    <SETG SECRET-PASSAGE-OPEN T>
    <COND (<L? ,CASE-ACT 2> <SETG CASE-ACT 2>)>
    <TELL CR "Irgendwo im Herrenhaus schwingt ein Glockendraht. Hinter den Büchern spürst du einen Luftzug aus dem Arbeitszimmer. Eine verborgene Treppe führt hinauf." CR>
    <RTRUE>>

<ROUTINE V-COMPARE-EVIDENCE ()
    <COND (<OR <AND <EQUAL? ,PRSO ,POISON-BOTTLE> <EQUAL? ,PRSI ,PLANTS ,LABELS>>
               <AND <EQUAL? ,PRSI ,POISON-BOTTLE> <EQUAL? ,PRSO ,PLANTS ,LABELS>>>
           <IDENTIFY-POISON>)
          (T <TELL "Sie finden keine nützliche Übereinstimmung zwischen diesen beiden." CR>)>>

<ROUTINE IDENTIFY-POISON ()
    <COND (<AND ,POISON-IDENTIFIED
                <IN? ,POISON-BOTTLE ,WINNER>
                <IN? ,PLANTS ,HERE>>
           <TELL "Du hältst das Etikett der Giftflasche erneut neben das Schild am Eisenhut. Die Namen stimmen überein. Wer das Gift verabreichte, geht daraus nicht hervor." CR>
           <RTRUE>)
          (<AND <IN? ,POISON-BOTTLE ,WINNER>
                <IN? ,PLANTS ,HERE>>
           <TELL "Du vergleichst das Etikett der Giftflasche mit dem Schild am Eisenhut. Auf beiden steht derselbe Pflanzenname. Damit ist das Gift bestimmt. Wer es verabreichte, bleibt offen." CR>
           <SETG POISON-IDENTIFIED T>
           <CHECK-CASE-PROGRESS>
           <RTRUE>)
          (T
           <TELL "Sie benötigen die Giftflasche und den Zugang zum Gewächshaus, um das Gift zu identifizieren." CR>
           <RTRUE>)>>

<ROUTINE CHECK-CASE-PROGRESS ()
    <COND (<AND <G? ,EVIDENCE-FOUND 2>
                <==? ,SUSPECTS-INTERVIEWED 3>
                <NOT ,INSPECTOR-PRESENT>>
           <SETG CASE-ACT 3>
           <FCLEAR ,HUDSON-BAG ,INVISIBLE>
           <FCLEAR ,MOURNING-RIBBON ,INVISIBLE>
           <SETG INSPECTOR-PRESENT T>
           <MOVE ,INSPECTOR ,ASHWORTH-ENTRANCE-HALL>
           <TELL CR "In der Eingangshalle fällt die Haustür ins Schloss. Dann hörst du Lestrades knappe Stimme. Scotland Yard ist da. Im Haus hört man auf, Haltung zu bewahren." CR>)>
    <RTRUE>>

; === GAME ENTRY ===

<SYNTAX USE OBJECT (HELD CARRIED ON-GROUND IN-ROOM) = V-USE>
<SYNTAX USE OBJECT (HELD CARRIED ON-GROUND IN-ROOM) ON OBJECT (HELD CARRIED ON-GROUND IN-ROOM) = V-USE-ON>
<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-SHOW>
<SYNTAX ALIGN OBJECT (FIND TURNBIT) (ON-GROUND IN-ROOM) TO OBJECT = V-ALIGN>
<SYNTAX COMPARE OBJECT WITH OBJECT = V-COMPARE-EVIDENCE>
<SYNTAX COMPARE OBJECT TO OBJECT = V-COMPARE-EVIDENCE>
<SYNTAX HINTS = V-HINTS>
<SYNONYM HINTS HINT HELP>
; The classic rules know ATTACK only WITH a weapon, so a bare "attack hudson"
; used to ask for one; each witness has its own reply.
<SYNTAX ATTACK OBJECT (FIND ACTORBIT) (ON-GROUND IN-ROOM) = V-ATTACK>
<SYNTAX ACCUSE OBJECT (FIND ACTORBIT) (IN-ROOM) = V-ACCUSE>
<SYNTAX ACCUSE OBJECT (FIND ACTORBIT) (IN-ROOM) WITH OBJECT (HAVE) = V-ACCUSE>
<SYNTAX LOOK AT OBJECT (HELD CARRIED ON-GROUND IN-ROOM) = V-EXAMINE>
<SYNTAX SEARCH OBJECT (HELD CARRIED ON-GROUND IN-ROOM) = V-EXAMINE>
<SYNTAX PULL OBJECT (ON-GROUND IN-ROOM) = V-MOVE PRE-LIMEHOUSE-MOVE>
<SYNTAX LISTEN = V-LISTEN-AROUND>
<SYNTAX HEAR = V-LISTEN-AROUND>
<SYNONYM HEAR LISTEN>
<SYNTAX SMELL = V-SMELL-AROUND>
<SYNTAX ALIGN OBJECT (FIND TURNBIT) (ON-GROUND IN-ROOM) ON OBJECT = V-ALIGN>
<SYNTAX KONFRONTIERE OBJECT (FIND ACTORBIT) (IN-ROOM) WITH OBJECT (HAVE) = V-CONFRONT-WITH-EVIDENCE>
<SYNONYM ALIGN STELLE STELL>
<SYNONYM ACCUSE BESCHULDIGE>
<SYNONYM USE BENUTZE VERWENDE>
<SYNONYM HINTS HILFE TIPP>

<ROUTINE V-CONFRONT-WITH-EVIDENCE ()
	<PERFORM ,V?SHOW ,PRSI ,PRSO>>


<ROUTINE PRE-LIMEHOUSE-MOVE ()
    <COND (<OR <EQUAL? ,PRSO ,BELL-WIRE>
               <EQUAL? ,PRSO ,SERVANT-BELL ,LH-COURT-BLIND>>
           <RFALSE>)
          (<HELD? ,PRSO>
           <TELL "Zum Jonglieren fehlt dir die Übung." CR>
           <RTRUE>)
          (T
           <TELL "Hier siehst du keinen Draht." CR>
           <RTRUE>)>>

<ROUTINE V-LISTEN-AROUND ()
    <COND (<EQUAL? ,HERE ,ASHWORTH-MANOR-GATE>
           <TELL "Die Themse ist nahe, auch wenn du sie nicht siehst. Wasser schwappt an die Pfähle. Eine Schiffsglocke läutet. Räder zischen auf den nassen Straßen." CR>)
          (<EQUAL? ,HERE ,KITCHEN>
           <TELL "Der Kessel murmelt auf dem Herd. Die Dienstbotenglocken darüber bleiben still." CR>)
          (<EQUAL? ,HERE ,GARDEN ,GREENHOUSE>
           <TELL "Regen tickt auf die Blätter und das Glas des Gewächshauses. Jenseits der Mauer rollt der Verkehr durch Limehouse." CR>)
          (T
           <TELL "Im Herrenhaus knackt das Holz. Du hörst fernen Regen und ein leises Scharren, als versuche sich jemand unbemerkt zu bewegen." CR>)>
    <RTRUE>>

<ROUTINE V-SMELL-AROUND ()
    <COND (<EQUAL? ,HERE ,ASHWORTH-MANOR-GATE>
           <TELL "Flussnebel, Kohlenrauch und nasses Eisen." CR>)
          (<EQUAL? ,HERE ,KITCHEN>
           <TELL "Schwarzer Tee, kalte Asche und Kupfer, das auf dem Herd warm geworden ist." CR>)
          (<EQUAL? ,HERE ,GREENHOUSE>
           <TELL "Nasse Erde, zerdrückte Blätter und der scharfe, an Arznei erinnernde Geruch von Eisenhut." CR>)
          (T
           <TELL "Bienenwachs, alte Eiche und feuchte Wolle. Hier wohnen Menschen, doch das Haus hält den Atem an." CR>)>
    <RTRUE>>

<ROUTINE GO ()
	<V-VERSION> <CRLF>
	<SETG COMPACT-ROOM-LISTS T>
	<SETG HERE ,ASHWORTH-MANOR-GATE>
	<SETG VERBOSE T>
	<SETG LIT T>
	<SETG WINNER ,ADVENTURER>
	<SETG PLAYER ,WINNER>
	<VOC "SET" OBJECT>
	<VOC "CAST" OBJECT>
	<VOC-EXACT "INSPECTOR" "OFFICER">
	<VOC-EXACT "MURDER" "CASE">
	<VOC-EXACT "INVESTIGATION" "CASE">
	<VOC-EXACT "PFLANZENETIKETTEN" "ETIKETTEN">
	<VOC-EXACT "PFLANZTISCH" "TOPFTISCH">
	<VOC-EXACT "INSPEKTOR" "LESTRADE">
	<VOC-EXACT "ZEUGENKASTEN" "EINWURF">
	<MOVE ,WINNER ,HERE>
	<TELL "London, November 1888. Lady Ashworth hat dich beauftragt, den Tod ihres Mannes aufzuklären. Jemand hat ihn im Arbeitszimmer erstochen. Die Tür war von innen verriegelt." CR CR>
	<TELL D ,HERE CR>
	<V-LOOK>
	<MAIN-LOOP>>

<ROUTINE DUST-F ()
	<COND (<OR <VERB? EXAMINE SEARCH>
			<AND <VERB? USE-ON> <EQUAL? ,PRSO ,MAGNIFYING-GLASS>>>
		<COND (<NOT <AND <HELD? ,LANTERN> <FSET? ,LANTERN ,ONBIT>>>
			<TELL "Eine breite Schleifspur zieht sich durch den Staub. Wo sie hinführt, ist auf dem dunklen Boden nicht zu erkennen. Bring eine brennende Laterne heran." CR>)
			(<AND <VERB? USE-ON> <EQUAL? ,PRSO ,MAGNIFYING-GLASS>>
			<TELL "Die Spur hat keinen scharfen Absatzrand, den du mit der Lupe betrachten könntest. Solche Einzelheiten sind im Fußabdruck aus dem Garten erhalten. Der Staub verrät nur die Richtung." CR>)
			(T <TELL "Im Licht der tief gehaltenen Laterne siehst du Staub an den Setzstufen. Jemand eilte zum Arbeitszimmer und drängte sich auf demselben schmalen Weg zurück. Die Schleifspuren überlagern sich, sodass du die Stiefelgröße nicht bestimmen kannst." CR>)>
		<RTRUE>)
          (<VERB? RUB>
           <TELL "Der Staub ist weich wie Mehl. Deine Fingerspitze wird grau." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Ruß und alter Mörtel." CR>
           <RTRUE>)>>

<ROUTINE STONE-WALLS-F ()
	<COND (<VERB? CLIMB-FOO CLIMB-UP> <DO-WALK ,P?UP>)
          (<VERB? EXAMINE>
		<TELL "Lange helle Wasserspuren ziehen sich senkrecht durch den Mörtel. Die Treppe steigt im Kaminvorbau an. Von der Bibliothek aus käme man ins Arbeitszimmer, ohne durch die Halle zu gehen." CR>
		<RTRUE>)
          (<VERB? RUB>
           <TELL "Der Stein ist kalt und glitschig vor Nässe." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Du klopfst an die Wand. Zum Arbeitszimmer hin klingt es nach massiven Ziegeln und einem Kaminschacht." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Irgendwo über dir tropft Wasser gleichmäßig in den Kamin." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Nasser Stein und Ruß." CR>
           <RTRUE>)>>

<ROUTINE COBWEBS-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Oben in den Ecken hängen noch ganze Spinnweben. Auf Schulterhöhe kleben zu beiden Seiten des Gangs nur zerrissene Fäden am Stein." CR>
		<RTRUE>)
          (<VERB? RUB MOVE>
           <TELL "Die Fäden bleiben an deinem Ärmel hängen. Vor dir hat sich hier jemand auf derselben Höhe durchgedrängt." CR>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Die Spinnweben zerfallen zwischen deinen Fingern." CR>
           <RTRUE>)>>

<ROUTINE PLACE-SETTINGS-F ()
	<COND (<VERB? EXAMINE>
		<TELL "An beiden Plätzen liegt dasselbe schwere, stumpfe Besteck. Keines der Messer hat die feine Spitze und schmale Schneide einer Chirurgenklinge. Lady Ashworth hat ihren Löffel nicht angerührt. Auf der Suppe hat sich eine Haut gebildet." CR>
		<RTRUE>)
		(<VERB? TAKE>
		<TELL "Du lässt die Gedecke liegen. Bei diesen stumpfen Schneiden kommt ein Tischmesser als Tatwaffe nicht infrage." CR>
		<RTRUE>)
          (<VERB? SMELL>
           <TELL "Kalte Lauch-Kartoffel-Suppe." CR>
           <RTRUE>)
          (<VERB? EAT>
           <TELL "Lady Ashworths Suppe? Solange sie davor sitzt, lässt du sie in Ruhe." CR>
           <RTRUE>)>>

<ROUTINE WHITE-ROSE-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Der Regen hat den Stiel gebogen, aber nicht gebrochen. Am Rand sind die äußeren Blütenblätter braun. Die eng gefaltete Mitte ist noch weiß." CR>
		<RTRUE>)
		(<VERB? TAKE>
		<TELL "Du lässt die Rose stehen. Das Wetter hat ihr schon genug zugesetzt." CR>
		<RTRUE>)
          (<VERB? SMELL>
           <TELL "Ein schwacher, vom Regen ausgewaschener süßer Duft." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Blütenblätter sind kalt und nass wie Wachs." CR>
           <RTRUE>)>>

<ROUTINE CONVERSATION-TOPIC-F ("AUX" WHO)
	<COND (<AND <VERB? TELL ACCUSE> <EQUAL? ,PRSO ,MORIARTY-TOPIC ,HUDSON-NAME ,ASHWORTH-NAME>>
		<PERSON-OF ,PRSO> <TELL " ist nicht hier. Du musst "> <PRONOUN-OF ,PRSO> <TELL " erst finden, um eine Frage zu stellen." CR>
		<RTRUE>)
	      (<AND <VERB? SHOW GIVE> <EQUAL? ,PRSI ,MORIARTY-TOPIC ,HUDSON-NAME ,ASHWORTH-NAME>>
		<PERSON-OF ,PRSI> <TELL " ist nicht hier und kann es nicht sehen." CR>
		<RTRUE>)
	      (<VERB? EXAMINE>
		<COND (<AND <EQUAL? ,HERE ,STUDY>
			    <EQUAL? ,PRSO ,MORIARTY-TOPIC ,HUDSON-NAME ,ASHWORTH-NAME>>
			<COND (<EQUAL? ,PRSO ,MORIARTY-TOPIC> <COND (,DEAD-LETTER-FOUND <TELL "Moriarty ist der Wissenschaftler, den Ashworth entlarven wollte. Sein Name ist einer von dreien auf dem Zifferblatt des Schließkastens." CR>)
                                     (T <TELL "Moriartys Name folgt der Rundung des Zifferblatts. Das letzte Y ist dicht an den Anschlag gedrängt." CR>)>)
                              (<EQUAL? ,PRSO ,HUDSON-NAME> <TELL "Hudson ist der Butler. Sein Name nimmt auf dem Zifferblatt den wenigsten Platz ein." CR>)
                              (T <TELL "Lady Ashworths Name steht vollständig auf dem Zifferblatt. Dem Graveur gelang es sogar, ihren Titel in dieselbe Zeile zu setzen." CR>)>)
		      (<SET WHO <WITNESS-HERE>>
			<TELL "Stell diese Frage an " D .WHO ". Die Antwort könnte komplizierter sein als die Frage." CR>)
		      (T
			<TELL "Frag einen Zeugen danach. Hier gibt es nichts zu untersuchen. Halte dich an jemanden, der in jener Nacht im Haus war." CR>)>
		<RTRUE>)>>

"The name a topic stands for, and the pronoun for that person, when a
witness is asked about, shown or accused while they are in another room."

<ROUTINE PERSON-OF (TOPIC)
	<COND (<EQUAL? .TOPIC ,MORIARTY-TOPIC> <TELL "Dr. Moriarty">)
	      (<EQUAL? .TOPIC ,HUDSON-NAME> <TELL "Mr. Hudson">)
	      (T <TELL "Lady Ashworth">)>>

<ROUTINE PRONOUN-OF (TOPIC)
	<COND (<EQUAL? .TOPIC ,ASHWORTH-NAME> <TELL "sie">)
	      (T <TELL "ihn">)>>

"The person in this room a question can be put to, if anyone is here."

<ROUTINE WITNESS-HERE ("AUX" O)
	<SET O <FIRST? ,HERE>>
	<REPEAT ()
		<COND (<NOT .O> <RFALSE>)
		      (<AND <FSET? .O ,ACTORBIT> <NOT <EQUAL? .O ,WINNER>>>
		       <RETURN .O>)>
		<SET O <NEXT? .O>>>>

<ROUTINE V-ALIGN ()
	<TELL "An diesem Gegenstand gibt es nichts auszurichten: " D ,PRSO "." CR>
	<RTRUE>>

<ROUTINE RING-DETAIL ()
    <COND (<VERB? EXAMINE>
           <COND (,LADY-CONFRONTED <TELL "Ein heller Streifen umzieht Lady Ashworths Finger. Wenn sie den Ring mit dem Daumen anstößt, zieht er einen kleinen Bogen in den Staub." CR>)
                 (T <TELL "Ihr Daumen dreht den Goldreif immer wieder am Finger, selbst wenn sie die Hände faltet." CR>)>)
          (<VERB? TAKE>
           <TELL "Der Ring gehört Lady Ashworth. Wenn er etwas mit dir zu tun hat, wird sie es dir sagen." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Du lässt den Ring der Witwe in Ruhe." CR>
           <RTRUE>)>>

<ROUTINE DETAIL-INVENTORY-ENTRY-F ()
    <COND (<VERB? READ> <SETG CABINET-CLUE-SEEN T> <TELL "Neben dem Platz für die fehlende Flasche steht mit Bleistift: „Tinktur, Privatlabor.“" CR>)
          (<VERB? RUB>
           <TELL "Der weiche Bleistiftstrich verwischt sofort. Jemand hat die Notiz eilig geschrieben." CR>
           <RTRUE>)>>

<ROUTINE DETAIL-TEA-CARD-F ()
    <COND (<VERB? READ> <TELL "ERST TEE. DANN THEORIEN." CR>)
          (<VERB? RUB>
           <TELL "Die Karte ist feucht vom Dampf und hängt weich zwischen deinen Fingern." CR>
           <RTRUE>)>>

<ROUTINE OUTSIDE-WINDOW-F ()
    <COND (<VERB? OPEN>
           <COND (<FSET? ,WINDOW ,OPENBIT> <TELL "Das Fenster steht schon offen. Du kannst über den Sims ins Arbeitszimmer steigen." CR>)
                 (T <TELL "Du drückst gegen den Fensterflügel. Auf der Innenseite hält ihn der rostige Riegel fest." CR>)>)
          (<VERB? KNOCK>
           <TELL "Du klopfst ans Glas. Im Arbeitszimmer antwortet niemand." CR>
           <RTRUE>)
          (<VERB? LOOK-INSIDE>
           <TELL "Durch das trübe Glas zeichnen sich ein dunkler Schreibtisch und ein heller Kreidestrich auf dem Teppich ab." CR>
           <RTRUE>)>>

<ROUTINE KITCHEN-STAIRS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-DOWN> <DO-WALK ,P?DOWN>)
          (<VERB? LISTEN>
           <TELL "Von unten hörst du den Kessel murmeln und den Herd leise knacken." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Viele Hände haben das Geländer glatt poliert." CR>
           <RTRUE>)>>

<ROUTINE HUDSON-BAG-F ()
    <COND (<VERB? OPEN>
           <COND (<FSET? ,PRSO ,OPENBIT> <TELL "Die Reisetasche steht schon offen." CR>)
                 (T <FSET ,PRSO ,OPENBIT> <TELL "Du löst die Verschlüsse. Hudson hat ein frisches Paar Socken in sein Hemd gerollt." CR>)>)
          (<VERB? CLOSE>
           <COND (<FSET? ,PRSO ,OPENBIT> <FCLEAR ,PRSO ,OPENBIT>
                  <TELL "Du faltest die Tasche zu. Die Hemdmanschette klemmt wieder zwischen den Verschlüssen." CR>)
                 (T <TELL "Beide Verschlüsse sind bereits zu." CR>)>)
          (<VERB? EXAMINE>
           <COND (<FSET? ,PRSO ,OPENBIT> <TELL "Ein sauberes Hemd und zusammengerollte Socken füllen die offene Tasche." CR>)
                 (T <TELL "Eine frische Hemdmanschette ragt zwischen den Verschlüssen heraus. Hudson hat hastig gepackt." CR>)>)
          (<VERB? SMELL>
           <TELL "Frische Wäsche und Schuhcreme." CR>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Die Tasche gehört Hudson. Er beobachtet dich." CR>
           <RTRUE>)>>

<ROUTINE TELEGRAM-STONE-F ()
    <COND
          (<VERB? LOOK-UNDER MOVE>
           <TELL "Nur eine helle, trockene Stelle im Kies, wo das Telegramm gelegen hat." CR>
           <RTRUE>)
          (<VERB? KICK>
           <TELL "Der Stein rutscht über den nassen Kies und bleibt am Torpfosten liegen." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Er ist glatt und kalt. Der Fluss hat ihn flach geschliffen, bevor ihn jemand hierher brachte." CR>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Du lässt den Stein beim Tor. Er hat seinen Zweck erfüllt." CR>
           <RTRUE>)>>

<ROUTINE HUDSON-SPOON-F ()
    <COND
          (<VERB? TAKE>
           <TELL "Hudson schließt die Hand um den Löffel. „Der gehört zum Haus, Sir. Ich kann ihn Ihnen nicht geben.“" CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Hudson reibt den Löffel schon gründlich genug für euch beide." CR>
           <RTRUE>)>>

<ROUTINE PANTRY-APPLES-F ()
    <COND
          (<VERB? SMELL>
           <TELL "Süß und ein wenig weinartig, wie Äpfel, die zu lange gelegen haben." CR>
           <RTRUE>)
          (<VERB? EAT>
           <TELL "Du widerstehst. Die Äpfel gehören zum Haushalt und du musst einen Mörder finden." CR>
           <RTRUE>)
          (<VERB? TAKE>
           <TELL "Du lässt die Äpfel auf ihrem Stroh." CR>
           <RTRUE>)>>

<ROUTINE PANTRY-DUST-F ()
    <COND
          (<VERB? RUB>
           <TELL "Der feine Staub färbt deine Fingerspitze rußschwarz." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Holzkohle riecht kaum, höchstens ein wenig trocken und staubig." CR>
           <RTRUE>)>>

<ROUTINE MOURNING-RIBBON-F ()
    <COND
          (<VERB? TAKE>
           <TELL "Es ist Lady Ashworths Trauerband. Du lässt es liegen, wo sie es abgelegt hat." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Seide ist warm. Sie hat das Band in der Hand gehalten." CR>
           <RTRUE>)>>

<ROUTINE MANOR-FACADE-F ()
    <COND
          (<VERB? LISTEN>
           <TELL "Am Tor hörst du nichts aus dem Haus. Kein Hund bellt und niemand kommt zur Tür." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Kohlenrauch zieht von den Schornsteinen herab und mischt sich in den Nebel." CR>
           <RTRUE>)>>

<ROUTINE DETAIL-ASHWORTH-CREST-F ()
    <COND
          (<VERB? RUB>
           <TELL "Die eisernen Jagdhunde sind kalt und nass. Viele Hände haben ihre Schnauzen im Vorbeigehen glatt gerieben." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Das Wappen klingt dumpf unter deinen Knöcheln." CR>
           <RTRUE>)>>

<ROUTINE DETAIL-LIT-WINDOW-F ()
    <COND
          (<VERB? LISTEN>
           <TELL "Das Fenster ist zu weit weg. Du kannst nichts dahinter hören." CR>
           <RTRUE>)
          (<VERB? KNOCK>
           <TELL "Das Fenster ist am Ende des Weges. Vom Tor aus kommst du nicht heran." CR>
           <RTRUE>)>>

<ROUTINE DETAIL-CLEAN-CRYSTAL-F ()
    <COND
          (<VERB? RUB>
           <TELL "Ohne Stuhl kommst du nicht hinauf." CR>
           <RTRUE>)
          (<VERB? LISTEN>
           <TELL "Im Luftzug stößt das Kristallstück leise gegen das nächste." CR>
           <RTRUE>)>>

<ROUTINE STUDY-CHAIR-F ()
    <COND (<VERB? TAKE MOVE PUSH PULL>
           <TELL "Du lässt den Stuhl stehen. Lestrade wird sehen wollen, wie weit er geschoben wurde." CR>
           <RTRUE>)
          (<VERB? CLIMB-ON CLIMB-FOO BOARD>
           <TELL "Dich am Tatort auf den Stuhl des Toten zu setzen, brächte dich nicht weiter und würde Lestrade sehr verärgern." CR>
           <RTRUE>)
          (<VERB? LOOK-UNDER>
           <TELL "Nur die Teppichfalte, die das Stuhlbein bis zum Kamin vor sich hergeschoben hat." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Das Leder ist kalt und faltig, wo jahrelang ein schwerer Mann saß." CR>
           <RTRUE>)>>

<ROUTINE DETAIL-FURROW-F ()
    <COND
          (<VERB? RUB>
           <TELL "In der Furche ist der Flor plattgedrückt. Zu beiden Seiten richtet er sich wieder auf." CR>
           <RTRUE>)>>

<ROUTINE DETAIL-COINS-F ()
    <COND
          (<VERB? TAKE>
           <TELL "Hin und wieder werfen Leute einen Wunsch ins Wasser. Du lässt die Münzen liegen." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Die Münzen sind kalt und glitschig vom alten Regenwasser." CR>
           <RTRUE>)>>

<ROUTINE RAKE-MARKS-F ()
    <COND
          (<VERB? RUB>
           <TELL "Die mit dem Fuß verwischte Fächerspur ist locker. Die anderen sind fest angedrückt." CR>
           <RTRUE>)
          (<VERB? KICK>
           <TELL "Du lässt die Spuren, wie sie sind. Eine hat ohnehin schon jemand zertreten." CR>
           <RTRUE>)>>

<ROUTINE LEATHER-ROLL-F ()
    <COND
          (<VERB? SMELL>
           <TELL "Klauenöl und Stahl." CR>
           <RTRUE>)
          (<VERB? RUB>
           <TELL "Das gepflegte Leder ist geschmeidig, an den Falten besonders weich." CR>
           <RTRUE>)>>

<ROUTINE KITCHEN-RANGE-F ()
    <COND (<VERB? RUB>
           <TELL "Du hältst die Hand nahe ans Eisen und ziehst sie rasch zurück. Der Herd ist heiß." CR>
           <RTRUE>)
          (<VERB? SMELL>
           <TELL "Heißes Eisen, Kohle und der schwarze Tee im Kessel." CR>
           <RTRUE>)
          (<VERB? OPEN>
           <TELL "Im Feuerkasten glüht Kohle. Hudson hat den Herd so gedrosselt, dass die Glut die Nacht über hält." CR>
           <RTRUE>)>>

<ROUTINE GARDEN-GREENHOUSE-F ()
    <COND (<VERB? ENTER> <DO-WALK ,P?NORTH>)
          (<VERB? KNOCK>
           <TELL "Du klopfst an eine Scheibe. Wasser läuft am Glas herab. Niemand antwortet." CR>
           <RTRUE>)
          (<VERB? LOOK-INSIDE>
           <TELL "Durch das beschlagene Glas erkennst du grüne Blätter und einen violetten Farbfleck." CR>
           <RTRUE>)>>

;"The witness can be heard without being shown. This changes confidence, not proof."
<GLOBAL LH-NELL-SPOKE <>>

<ROUTINE LH-COURT-VIEW ()
 <COND (<FSET? ,LH-COURT-BLIND ,OPENBIT>
        <TELL "Unter dem Bogen gegenüber wartet eine Frau. Die Entfernung ist gering genug, um sie auf einer Zeichnung wiederzuerkennen.">)
       (T <TELL "Der Stoff lässt nur einen Spalt am Boden frei. Du siehst Stiefel und nichts darüber.">)>>

<ROUTINE LH-PRINT-WINDOW-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Im Fenster fehlt eine Scheibe. ">
        <LH-COURT-VIEW>
        <TELL " Im Osten liegt die Vorhalle. Nach Süden geht es durch die Backsteinarkade zum Warteraum." CR>)
       (T <RFALSE>)>>

<ROUTINE LH-PRINT-OPENING-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <TELL "Die untere Scheibe fehlt. ">
        <LH-COURT-VIEW> <CRLF> <RTRUE>)
       (<VERB? OPEN CLOSE>
        <TELL "Am leeren Rahmen lässt sich nichts bewegen. Der kurze Weg um den Hof führt durch die Arkade." CR> <RTRUE>)
       (<VERB? CLIMB-THROUGH ENTER THROUGH>
        <TELL "Hinter dem Fenster gibt es keinen sicheren Tritt. Geh durch die Arkade." CR> <RTRUE>)>>

<ROUTINE LH-WAITING-ROOM-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Nell Baines wartet unter dem überdachten Bogen. ">
        <COND (<FSET? ,LH-COURT-BLIND ,OPENBIT>
               <TELL "Sie späht über den Hof, ohne den Kopf zu heben. ">)
              (,LH-NELL-SPOKE
               <TELL "Sie hat ihren Stuhl seitwärts gedreht. Jetzt kann sie mit dir sprechen, ohne zum Fenster zu schauen. ">)
              (T <TELL "Das Rollo ist unten. Nell hebt den Kopf ein wenig, lässt den Stuhl aber stehen. ">)>
        <TELL "Im Westen liegt die Backsteinarkade. Die Stange des Rollos ist in der Tuchnische im Süden." CR>)
       (T <RFALSE>)>>

<ROUTINE LH-COURT-BLIND-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE LOOK-BEHIND>
        <COND (<FSET? ,LH-COURT-BLIND ,OPENBIT>
               <TELL "Das Segeltuch ist oben am Bogen aufgerollt. So könnte ein Zeichner die Gesichter auf beiden Seiten des Hofs erkennen." CR>)
              (T <TELL "Der Stoff versperrt die Sicht über den Hof. Durch den Spalt am Boden kann man noch erkennen, ob jemand kommt." CR>)>)
       (<VERB? OPEN CLOSE LOWER RAISE MOVE>
        <COND (<NOT <EQUAL? ,HERE ,LH-CLOTH-RECESS>>
               <COND (<EQUAL? ,HERE ,LH-PRINT-WINDOW>
                      <TELL "Die Stange hängt auf der anderen Seite des Hofs. Von diesem Fenster aus kommst du nicht heran. Geh durch die Backsteinarkade." CR>)
                     (T <TELL "Stange und Sperre liegen in der Tuchnische im Süden. Auf dieser Seite des Rollos gibt es keinen Griff." CR>)>)
              (<OR <VERB? OPEN RAISE>
                   <AND <VERB? MOVE> <NOT <FSET? ,LH-COURT-BLIND ,OPENBIT>>>>
               <COND (<FSET? ,LH-COURT-BLIND ,OPENBIT> <TELL "Das Rollo ist schon oben am Bogen." CR>)
                     (T <FSET ,LH-COURT-BLIND ,OPENBIT>
                        <TELL "Du rollst das Segeltuch an der Stange hoch. Der Blick von einem Fenster zum anderen ist wieder frei." CR>)>)
              (<FSET? ,LH-COURT-BLIND ,OPENBIT>
               <FCLEAR ,LH-COURT-BLIND ,OPENBIT>
               <TELL "Du löst die Sperre und senkst das Segeltuch. Unter dem Stoff bleibt ein schmaler Lichtstreifen. Das Gesicht einer sitzenden Person ist verdeckt." CR>)
              (T <TELL "Das Rollo ist am unteren Ende der Führung angekommen." CR>)>)
       (<VERB? TAKE PUSH ENTER THROUGH>
        <TELL "Das Segeltuch ist am Bogen befestigt. Auf die andere Seite gelangst du durch die Backsteinarkade." CR>)>>

<ROUTINE LH-NELL-STATEMENT ()
 <COND (<FSET? ,LH-COURT-BLIND ,OPENBIT>
        <TELL "Nell blickt zum Fenster der Druckerei. „Nicht vor diesem Fenster. Ich habe aufgeschrieben, was ich sah. Ich habe nicht versprochen, mein Gesicht dazuzugeben.“ Sie nickt zur Stange des Rollos in der Nische." CR>)
       (,LH-NELL-SPOKE
        <TELL "Nell rückt näher. „Sie können ihnen sagen, wo ich stand. Wo ich jetzt sitze, geht sie nichts an.“" CR>)
       (T <SETG LH-NELL-SPOKE T>
          <TELL "Nell wartet, bis der Lichtstreifen stillsteht. „Ich sah von unten zu, weil ich dort warten sollte. Was ich gesehen habe, war ein Handschuh. Jemand in einem guten Mantel wollte, dass ich mich an einen Gentleman erinnere. Wenn auf dem Papier noch Platz ist, können Sie das dazuschreiben.“" CR>)>
 <RTRUE>>

<ROUTINE LH-NELL-BAINES-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,LH-COURT-BLIND ,OPENBIT>
               <TELL "Nell liegt einen Daumen über den anderen, nicht um sie zu zittern, sondern um das Fenster zu stoppen, um sie zu sehen." CR>)
              (,LH-NELL-SPOKE
               <TELL "Sie hat ihre Hände gekreuzt. Auf der Spitze jedes Zeigefingers ist ein Fleck Tinte." CR>)
              (T <TELL "Nell überprüft die Lichtlinie unter dem Blinden, bevor sie dich ansieht. Ihre Hände sind still." CR>)>)
       (<AND <VERB? TELL> <EQUAL? ,PRSO ,LH-NELL-BAINES>
             <EQUAL? ,PRSI ,LH-CRESCENT-WITNESS-TOPIC ,LH-COMMON-TABLE-PROP>>
        <LH-NELL-STATEMENT>)
       (<AND <VERB? SHOW GIVE> <EQUAL? ,PRSI ,LH-NELL-BAINES>
             <EQUAL? ,PRSO ,LH-COMMON-TABLE-PROP>>
        <COND (<VERB? GIVE>
               <TELL "Sie nimmt die Aussage nicht an. \"Wenn es irgendwohin geht, stecke es in die Zeugenbox auf der Übergabetreppe. Ich habe es schon einmal unterschrieben.\"" CR>)
              (T <LH-NELL-STATEMENT>)>)
       (<VERB? LISTEN>
        <COND (<FSET? ,LH-COURT-BLIND ,OPENBIT> <TELL "Nell spricht nicht, während sie das Fenster sehen kann." CR>)
              (T <TELL "\"Das ist besser\", sagt sie leise. \"Ich kann immer noch hören, wenn jemand kommt.\"" CR>)>)>>

<ROUTINE LH-KIT-BELL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Krümel auf Kits Zeichenbrett haben Graphit aufgenommen. Er wischt sie mit dem Rand seiner Hand weg und stäubt dann seinen Ärmel." CR>)
       (<AND <VERB? TELL> <EQUAL? ,PRSO ,LH-KIT-BELL>
             <EQUAL? ,PRSI ,LH-CRESCENT-WITNESS-TOPIC ,LH-COMMON-TABLE-PROP>>
        <COND (<FSET? ,LH-COURT-BLIND ,OPENBIT>
               <TELL "„Ich zeichnete, wo ein Zeuge stehen konnte“, sagt Kit. „Ein Gesicht bekommt das Papier gekauft. Es wird auch eine Person in der Schlange nach Brot erkannt.“ Er schaut auf die Tafel hinunter." CR>)
              (T <TELL "\"Ich kann immer noch zeichnen, wo sie stand\", sagt Kit. Er dreht das Brett auf die Seite. \"Ein Stuhl und ein Fenster sind genug dafür.\"" CR>)>)
       (<AND <VERB? SHOW GIVE> <EQUAL? ,PRSI ,LH-KIT-BELL>
             <EQUAL? ,PRSO ,LH-COMMON-TABLE-PROP>>
        <TELL "Kit dreht sein Brett um, anstatt auf die Unterschrift zu schauen. „Ihre Aussage ist nicht meine, um sie zu kopieren. Es gibt einen Unterschied zwischen dem Zeigen der Straße und dem Geben eines Namens. Er lässt die Zeitung mit Ihnen." CR>)>>

<ROUTINE LH-PRINT-BOARD-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,LH-COURT-BLIND ,OPENBIT>
               <TELL "Vier Linien markieren den Bogen; ein gestiftetes Oval könnte für ein Gesicht verwendet werden. Kit hat es nicht ausgefüllt." CR>)
              (T <TELL "Die Tafel zeigt den Bogen und einen leeren Stuhl. Sie können sehen, wo eine Person sitzen würde, ohne zu wissen, wer." CR>)>)
       (<VERB? RUB> <TELL "Ein Quadrat Altbrot sitzt am Rand; es hat einen halben Fingerabdruck in Graphit aufgenommen." CR>)
       (<VERB? TAKE> <TELL "Kit legt seine Handfläche an den Boden. „Das Board ist bitte meine. Da ist niemandes Gesicht drauf." CR>)>>

<ROUTINE LH-FLOOR-GUIDE-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Nut ist gerade breit genug, um ein Wagenrad zu drehen, und auch außerhalb der Ansicht aus dem Druckfenster." CR>)
       (<VERB? RUB LOOK-INSIDE> <TELL "Es gibt nur noch Wasser in der Rinne. Man kann die beiden hochgezogenen Lippen fühlen, die früher ein Rad auf dem Weg hielten." CR>)>>

<ROUTINE LH-PEWTER-GUTTER-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE> <TELL "Feiner Ziegelstaub sammelt sich in einem Ventilator an der Biegung. Die Arkade zieht den Regen an die Wand, anstatt ihn über die Wartezimmerstufe zu bringen." CR>)
       (<VERB? LISTEN> <TELL "Ein Tropfen trifft auf die Biegung, wo die Wand sie schützt. Die Frau im Wartezimmer konnte jemanden so kommen hören." CR>)>>

<ROUTINE LH-SLOPE-DRAIN-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Löcher beginnen dort, wo die Lampe ausstrahlt, so dass der dunkle Weg die Stufen hinunter nicht auch nass ist." CR>)
       (<VERB? RUB LOOK-INSIDE> <TELL "Kaltes Eisen. Es gibt ein einziges langes Blatt, das über das unterste Loch gefaltet ist, wo es das Wasser nicht stauen kann." CR>)>>

<ROUTINE LH-GAS-MANTLE-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Mantel ist um die Kurve gelegt, wo er kein Gesicht im Spielfeld beleuchten kann. Jemand hat einen Blechflügel an der Seite angebracht, die in Richtung Nell zeigt." CR>)
       (<VERB? LISTEN> <TELL "Sie können einfach das Gas über dem Kratzer Ihres Ärmels gegen die Ziegel machen." CR>)>>
