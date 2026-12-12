# Übersetzungsstatus: Das Mitternachtsregister

Im Katalog: `books-de/Catalog.lua`.

## Spielumfang

Die deutsche Fassung enthält dieselben sieben erreichbaren Räume wie die
kompakte englische Version: Auktionsvorhalle, Anhörungskammer, Garderobe,
Waagenraum, Aktenraum, Transitkäfig und Öffentliche Registratur. Jeder Weg ist
beidseitig begehbar. Die gelöschten Nebenbezirke und der Zeugengang gehören
nicht mehr zum Spiel.

Die Hauptroute prüft die drei unabhängigen Beweisfelder: Zeitpunkt, Zugang zum
Käfig und ausgegebenen Schlüssel. Die falsche Karte gegen Ives lässt die
Anhörung offen; die Karte gegen Orr führt zum unterstützten Ende.

## Dateien

| Datei | Umfang |
|-------|--------|
| `dungeon.zil` | Sieben Räume, Beweisobjekte und reversible Ausgänge |
| `actions.zil` | Hauptroute, Beweispanel, Urteilskarten und Begleiteroptionen |
| `test/test_hauptroute_de.lua` | Deutsche Hauptroute und beide Enden |
| `test/test_walkthrough_map.lua` | Tatsächliche Hin- und Rückwege durch alle Räume |

## Vokabularentscheidungen

| Englisch | Deutsch |
|----------|---------|
| brass astrolabe | Messing-Astrolab |
| transit crate | Transitkiste |
| shift register | Schichtregister |
| key cabinet | Schlüsselschrank |
| evidence panel | Beweispanel |
| dispatch mark | Versandmarkierung |
| assay seal | Prüfsiegel |
| hearing | Anhörung |
| You / your (player) | du / dein |

Die Zustandsflags und Routinenamen bleiben mit der englischen Fassung
abgestimmt. Die Schlussmeldung lautet `ENDE: DAS GEWICHT DES REGISTERS`.
