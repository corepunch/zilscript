# Die Bibliothek der geliehenen Morgen

Die deutsche Ausgabe steht im lokalen Katalog. Einstieg,
Ausleihhalle, Faltzimmer, Becken, Leseterrasse, die zugehörigen Gegenstände und
die Hinweise auf der Hauptroute sind übersetzt. `test/test_hauptroute_de.lua`
prüft sieben Hinweisstufen, das Schließen und Wiederöffnen des Ausleihschranks,
die Ausleihe, das Auffalten und die gemeinsame Lesung.

Die 67 statischen Nebenraumbeschreibungen, dynamischen Raumbeschreibungen,
Gegenstandsnamen und -reaktionen, Begleiterauswahlen der sechs Bezirke, der
Epilog und das Titelbild sind übersetzt. `test/test_begleiter_de.lua` erreicht das Ende über die Auswahl und
prüft Rückgabe und erneute Ausleihe. `test/test_nebenwahl_de.lua` führt 303
verfügbare Auswahlen durch den deutschen Parser und prüft angezeigte
Wegziele. `test/test_zeugen_de.lua` spielt Ahornschild und Siegel bis zum
Epilog und prüft Speichern und Laden. Die deutschen Tests prüfen außerdem
Ofenwärme und Saatrinnen, das Uhrwerk und die Flickarbeit, beide Lösungen
an der Schusterbank und das verzögerte Antwortsignal im Leihfenster.

Die Tests kombinieren ausgewählte Zustände. Die App-Store-Einreichung
wartet auf die übrigen Ausgaben.
