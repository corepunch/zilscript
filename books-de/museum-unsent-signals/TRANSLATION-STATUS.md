# Das Museum der ungesendeten Signale

Im Katalog: `books-de/Catalog.lua`.

Alle Spieltexte, Raumbeschreibungen, Gegenstandsnamen, Aktionen, Dialoge,
Wahlmöglichkeiten und Epilogtexte sind vollständig ins Deutsche übersetzt.

Die Tests `test/test_senden_de.lua`, `test/test_begleiter_de.lua` und
`test/test_nebenwege_de.lua` spielen beide Sendewege sowie alle drei Nebenbezirke
durch. Sie prüfen außerdem, dass ein erstes Abspielen ohne erkannte Adresse
keine Freigabe erteilt und dass sich die Freigabe beim Entnehmen der Holzspule
zurücksetzt. Alle drei Tests bestehen.
