# Übersetzungsstand: Der Lehrling des letzten Spielzeugmachers

Die Hauptroute wurde anhand des englischen Originals von Hand überarbeitet und mit deutschen Parserbefehlen bis zum vollständigen und zum teilweisen Ende gespielt. Der Begleiter erreicht ebenfalls das vollständige Ende. Alle Haupt- und Nebenweg-Auswahlkarten haben deutsche Beschriftungen und Befehle; die Nebenweg-Auswahlen und ihre Bewegungsziele wurden mit leerem und vollem Inventar überprüft.

Die Namen aller Räume, die Beschreibungen der Nebenräume und 122 Gegenstandsnamen sowie die Aktionen aller fünf optionalen Reparaturwege und der Gegengewichtsbank wurden von Hand mit dem Original verglichen. Parser-Tests spielen jeden Reparaturweg mit gesperrtem und erfolgreichem Ablauf sowie die heb- und senkbare Gegengewichtsbank. Die gestuften Hinweise sind übersetzt; `HINWEIS` und ein vorgeschlagener Befehl sind getestet.

Die Ausgabe ist im deutschen Katalog eingetragen. In Werkstatt, Dorf, Verstecken und Herzkammer wurden alternative Antworten und Zustandsbeschreibungen überarbeitet, darunter Nutmegs Raumbeschreibungen, Tollivers Tagebuch und die Hinweise an der Spielzeugkiste. Auch die Texte und Auswahlen der Werkstattrunden wurden mit dem Original abgeglichen. Die vollständige Hauptroute erreicht auch mit laufendem Morgengrauen-Zähler das vollständige Ende. Ein weiterer Test prüft Warnungen und Sonnenaufgang. Ein Spielstand mit geöffneter Spielzeugkiste und Puppenarm wurde wiederhergestellt und weitergespielt.

Der gemeinsame Parser erkennt natürliche Dativformen wie `GIB FUCHS SCHAL` noch nicht zuverlässig. Die getestete Route verwendet `GIB SCHAL ZU FUCHS`. Die Vollformen Puppenarm und Puppenkopf werden beim Spielstart getrennt registriert, weil ihre ersten sechs Buchstaben sonst zusammenfallen.

Vollständige Gegenstandsbezeichnungen mit Präpositionen werden vom Parser mitunter als getrennte Satzteile gelesen. Die Tests prüfen die spielrelevanten Gegenstandsnamen und die Befehle, die der Begleiter tatsächlich anbietet.
