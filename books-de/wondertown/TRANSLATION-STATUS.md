# Übersetzungsstand: Der Lehrling des letzten Spielzeugmachers

Die Hauptroute wurde anhand des englischen Originals von Hand überarbeitet und mit deutschen Parserbefehlen bis zum vollständigen und zum teilweisen Ende gespielt. `test/test_walkthrough.lua` prüft beide Enden, den Werkstattschlüssel, Nutmegs Beteiligung und die Zahl der Gefährten. Die Anweisungen am Werkstattherz verwenden die getesteten Befehle `PLATZIERE SOLDAT` und `VOLLENDE`.

Die Ausgabe ist **noch nicht vollständig übersetzt und darf nicht im deutschen Katalog erscheinen**. Viele Nebenräume, optionale Gegenstandsaktionen, Texte zu Fehlerzuständen und Hinweise sind ungeprüfte maschinelle Entwürfe. Auswahlkarten, ihre Hilfstexte und versteckten Befehle sind überwiegend englisch und müssen übersetzt und tatsächlich gespielt werden. Der Entwurf enthält auch außerhalb der geprüften Hauptroute falsche Eigennamen und Bedeutungen; jedes Fragment muss mit dem englischen Original verglichen werden.

Der gemeinsame Parser erkennt natürliche Dativformen wie `GIB FUCHS SCHAL` noch nicht zuverlässig. Die getestete Route verwendet `GIB SCHAL ZU FUCHS`. Die Vollformen Puppenarm und Puppenkopf werden beim Spielstart getrennt registriert, weil ihre ersten sechs Buchstaben sonst zusammenfallen. Vor einer Veröffentlichung sind alle Nebenhandlungen und Zustandsvarianten zu prüfen.
