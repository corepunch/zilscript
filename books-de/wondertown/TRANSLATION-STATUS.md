# Übersetzungsstand: Der Lehrling des letzten Spielzeugmachers

Die Hauptroute wurde anhand des englischen Originals von Hand überarbeitet und mit deutschen Parserbefehlen bis zum vollständigen und zum teilweisen Ende gespielt. Der Begleiter erreicht ebenfalls das vollständige Ende. Alle Haupt- und Nebenweg-Auswahlkarten haben deutsche Beschriftungen und Befehle; die Nebenweg-Auswahlen und ihre Bewegungsziele wurden mit leerem und vollem Inventar überprüft.

Die Namen aller Räume, die Beschreibungen der Nebenräume und 122 Gegenstandsnamen sowie die Aktionen aller fünf optionalen Reparaturwege und der Gegengewichtsbank wurden von Hand mit dem Original verglichen. Parser-Tests spielen jeden Reparaturweg mit gesperrtem und erfolgreichem Ablauf sowie die heb- und senkbare Gegengewichtsbank. Die gestuften Hinweise sind übersetzt; `HINWEIS` und ein vorgeschlagener Befehl sind getestet.

Die Ausgabe ist **noch nicht vollständig übersetzt und darf nicht im deutschen Katalog erscheinen**. Außerhalb der geprüften Hauptroute enthalten Hauptszenen, Antworten auf alternative Interaktionen und Zustandsvarianten weiterhin ungeprüfte maschinelle Entwürfe. Einzelne fehlerhafte Figurenbezeichnungen wurden bereits korrigiert, doch jeder verbleibende Text muss mit dem englischen Original verglichen werden.

Der gemeinsame Parser erkennt natürliche Dativformen wie `GIB FUCHS SCHAL` noch nicht zuverlässig. Die getestete Route verwendet `GIB SCHAL ZU FUCHS`. Die Vollformen Puppenarm und Puppenkopf werden beim Spielstart getrennt registriert, weil ihre ersten sechs Buchstaben sonst zusammenfallen.

## Offene Textprüfung

- Werkstatt und Straße: `KEY-HOOK-F`, `DISPLAY-CASE-F`, `TIN-SOLDIER-F`, `MUSIC-BOX-F`, `SHOP-WINDOW-F`, `TOY-BOX-F`, `DOLL-ARM-F`, `FOOTPRINTS-F`, `STREETLAMP-F`, `SNOW-F`, `CLOCK-TOWER-F`, `CLOCK-WINDING-F`, `BAKER-TOY-F` und `TOY-LAMPS-F`.
- Dorf und Verstecke: Alternativen in `LETTER-F`, `SCARF-F`, `MAILBOX-LETTERS-F`, `HEADLESS-DOLL-F`, `DOLL-HEAD-F`, `TOY-HORSE-F`, `YARD-GATE-F`, `WORKSHOP-KEY-F`, `RAG-BED-F`, `TOY-CANDLE-F`, `STRING-BALL-F`, `MOON-F`, `BAKERY-F` und `COBBLER-F`.
- Tolliver und das Herz: `TOLLIVER-JOURNAL-F`, `TOLLIVER-COAT-F`, `TEA-CUP-F`, `STUDY-DESK-F`, `DIAGRAM-F`, `STUDY-JOURNAL-F`, `STUDY-CHR-F`, `HEART-DESC-F`, `HEART-MECH-F`, `KEY-SLOT-F`, `SILENT-TOYS-F`, `WORKSHOP-BUILDING-F` und alternative Endreaktionen.
- Vollständige sichtbare Namen mit Artikeln und Adjektiven prüfen. Den Ablauf mit eingesetztem Morgengrauen-Zähler und die Rückkehr aus einem gespeicherten Zustand durchspielen.
