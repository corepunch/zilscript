# Das Haus der Ebbe: Übersetzung und Spieltests

Im lokalen deutschen Katalog verfügbar. Erzähltexte, Hinweise,
Raumbeschreibungen, Gegenstandswörter und Auswahlmöglichkeiten wurden anhand
des englischen Originals von Hand überarbeitet. Die zweisprachige
Veröffentlichung folgt nach Abschluss des gesamten Originalkatalogs. Eine
unabhängige deutschsprachige Leseprüfung steht aus.

Die Haupthandlung trennt den Beweis, dass Kit an Bord war, von der späteren
Entscheidung über öffentliche Zeugenschaft. Der blockierte Linsenversuch bei
geschlossenem Fensterladen macht diese Reihenfolge im Spiel erfahrbar. Auf dem
Rettungsufer erklärt eine Skizze, dass das Rettungsboot zweimal hinausfuhr.

Aus `zilscript/` laufen die Tests unter
`books-de/house-of-the-ebb/test/test_*.lua`. Sie spielen unter anderem:

- beide Enden mit geschriebenen Befehlen und mit Auswahlmöglichkeiten;
- alle sechs gestuften Haupthinweise samt den darin genannten Befehlen;
- das Rettungsufer bis zur Skizze, geschrieben und per Auswahl;
- die Nachtrückkehr des Korkschwimmers samt Speichern und Laden;
- den Sichtkasten mit verdeckter Scheibe, Spiegelung und Wiederherstellung.

Zusätzliche Tests prüfen die 63 Nebenraumhinweise und spielen in den jeweiligen
Räumen alle 126 Auswahlaktionen zum Untersuchen und Bedienen der Gegenstände.
Die Prüfungen setzen die jeweiligen Voraussetzungen und ergänzen zusammenhängende
Spielzüge durch die Haupthandlung, das Rettungsufer und die Nachtrückkehr.
