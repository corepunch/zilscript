# Übersetzungsstatus: Der Bahnhof bei minus eins

Im Katalog: `books-de/Catalog.lua`.

Die deutsche Ausgabe deckt die 27 Räume der kompakten Karte ab. Erhaltene
Mechaniken umfassen den Messvergleich, die Schicht- und Rufunterlagen, den
Signalschaltkreis, den Warmrohrabsatz, das Drehgestell und Nellas geteilte
Scheibe. Die Raumtexte nennen alle vorhandenen Ausgänge; die Befehle in den
Begleiterkarten verwenden das deutsche Vokabular aus `dungeon.zil`.

## Testabdeckung

- `test/test_hauptroute_de.lua` erreicht beide Enden mit deutschen Befehlen.
- `test/test_walkthrough_districts_de.lua` besucht die erhaltenen Bezirke und
  prüft Rückwege über die Live-Ausgänge.
