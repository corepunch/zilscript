# Übersetzungsstand: Das kleine Wetterbüro

Die deutsche Hauptroute wurde mit echten Parserbefehlen bis zu beiden Enden gespielt. Der Test `test/test_walkthrough.lua` prüft die Zustände des Versprechens, das Nieselregen- und das Schauerende sowie mehrere Ablehnungen: eine leere Karte beschreiben, den trockenen Bericht lesen und bei ungedämpftem Windspiel mit Nimbus sprechen. Die ersten drei Hinweistiefen wurden ebenfalls geprüft.

Die Ausgabe ist **noch nicht vollständig übersetzt und darf nicht im deutschen Katalog erscheinen**. Viele Nebenräume, optionale Gegenstandsaktionen, Nebenhandlungen und Auswahlkarten samt ihren versteckten Befehlen sind noch englisch. Auch weitere Zustände und alle zwölf Hinweisstufen müssen deutsch gespielt und geprüft werden. Der englische Originaltext bleibt die Referenz für Bedeutung und Spielzustand.

Der gemeinsame Parser erkennt im Moment `GIB ASTER KNOPF` und `ZEIGE NIMBUS BERICHT` nicht zuverlässig. Die getesteten Hinweise verwenden daher `GIB KNOPF ZU ASTER` und `ZEIGE BERICHT ZU NIMBUS`; eine natürliche Dativform braucht eine allgemeine Parserkorrektur. Wetterkarte und Wetterkiste teilen ihre ersten sechs Buchstaben; vollständige Wortformen werden daher im Spielstart einzeln registriert und sind auf der getesteten Route unterscheidbar.
