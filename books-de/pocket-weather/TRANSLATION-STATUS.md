# Übersetzungsstand: Das kleine Wetterbüro

Die deutsche Hauptroute wurde mit echten Parserbefehlen und mit Begleiterauswahlen bis zum Nieselregen- und zum Schauerende gespielt. `test/test_walkthrough.lua` prüft das Versprechen, beide Enden, drei Hinweistiefen und mehrere Ablehnungen. `test/test_companion_main_de.lua` erreicht beide Enden über die angebotenen deutschen Aktionen.

Die Ausgabe steht im lokalen deutschen Katalog. Die Spieltexte in `actions.zil` und die Nebenräume und Gegenstände in `dungeon.zil` wurden übersetzt. Ein Vergleich der Zeichenketten in `TELL` und `SHOW-HINT` mit dem englischen Original findet keine unveränderten englischen Texte mehr. `test/test_hinweise_de.lua` prüft alle 36 Tipps in zwölf Stufen und führt die deutschen Anweisungen auf dem Weg zum Nieselregenende aus.

`test/test_companion_optional_de.lua` besucht 60 Nebenräume und führt alle 265 dort angebotenen Aktionen über den Parser aus. Es prüft Erkennung, eindeutige Gegenstände und tatsächliche Ortswechsel. Vollständige Durchläufe einzelner Nebenhandlungen decken diese Tests nur stichprobenartig ab. `test/test_de_optional_vocab.lua` prüft weitere Gegenstände und die vollständigen zusammengesetzten Namen. Wetterkarte und Wetterkiste sowie Bremsspule und Bremsstift werden beim Spielstart einzeln registriert, weil ihre ersten sechs Buchstaben sonst kollidieren.

Die getesteten Hinweise verwenden `GIB KNOPF ZU ASTER` und `ZEIGE BERICHT ZU NIMBUS`. Natürliche Dativformen wie `GIB ASTER KNOPF` werden vom gemeinsamen Parser nicht zuverlässig erkannt. Das englische Original bleibt die Referenz für Bedeutung und Spielzustand.
