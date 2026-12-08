# Übersetzungsstatus: Das Mitternachtsregister

Im Katalog: `books-de/Catalog.lua`.


## Übersicht

| Datei | Status |
|-------|--------|
| `dungeon.zil` | Fertig (vorgegeben) |
| `game.json` | Fertig (vorgegeben) |
| `the-midnight-ledger.zil` | Fertig (vorgegeben) |
| `actions.zil` | Fertig |
| `test/test_hauptroute_de.lua` | Fertig |

## Übersetzte Inhalte

### actions.zil

Alle `TELL`-Zeichenketten wurden ins Deutsche übertragen. Die ZIL-Struktur ist
identisch mit der englischen Vorlage (`books/the-midnight-ledger/actions.zil`).

Übersetzte Abschnitte:

- **Einführung** (`GO`): Kurzeinleitung zum verschwundenen Lot 9
- **Raumtexte**: Alle acht Haupträume (Auktionsvorhalle, Anhörungskammer,
  Garderobe, Waagenraum, Aktenraum, Transitkäfig, Öffentliche Registratur)
- **Hauptobjekte**: Waage, Uhr, Mitternachtsregister, Schlüsselschrank,
  Syndikatsiegel, Transitkiste, Schichtregister, Beweispanel, Ives- und
  Orr-Karte, Kaffeekessel, nasser Mantel, Fußspuren, Heizkörper u.v.m.
- **Figuren**: Porter Ives, Schreiberin Venn, Taxator Orr, Nell (Zeugengang)
- **Nebenwege** (je 9 Räume): öffentlicher Kai, Arbeiterräume, unabhängige
  Uhren, Schiedsgerichtsbüros, Verpackungs- und Siegelbereich,
  Bieterpaläste, Morgenversandannex
- **Hinweissystem** (`V-BOOK-HINT`, `LDG-ANNEX-HINT`, `SHOW-HINT`)
- **Begleitoptionen** (`SUGGEST-ACTIONS`, `LDG-SIDE-CHOICES`,
  `LDG-CONNECTING-ROUTES`, `LDG-IMPRESSION-CHOICES`)
- **Zeugengang**: Nell, Sichtschlitz, Schwingständer, Kopierluke, Entwurf
- **Abschluss**: Orr-Karte-Drehung, Spielende-Text, Nachspiel-Details

### test/test_hauptroute_de.lua

Vollständiger Walkthrough der 25-Befehlroute mit deutschen Parserbefehlen.
Prüft alle Spielzustandsflags: `SCALE_SEEN`, `CLOCK_SEEN`, `LEDGER_READ`,
`CAB_SEEN`, `SEAL_SEEN`, `REG_READ`, `CASE_READY`, `CASE_DONE`.

## Vokabularentscheidungen

| Englisch | Deutsch | Begründung |
|----------|---------|------------|
| brass astrolabe | Messing-Astrolab | Aus dungeon.zil übernommen |
| transit crate | Transitkiste | Aus dungeon.zil übernommen |
| shift register | Schichtregister | Aus dungeon.zil übernommen |
| key cabinet | Schlüsselschrank | Aus dungeon.zil übernommen |
| evidence panel | Beweispanel | Aus dungeon.zil übernommen |
| dispatch mark | Versandmarkierung | Regelmäßige Bildung |
| assay seal | Prüfsiegel | Unterscheidung vom Versandzeichen |
| dispatch seal | Versandsiegel | Unterscheidung vom Prüfsiegel |
| hearing | Anhörung | Fachbegriff, aus dungeon.zil |
| pulse wire | Pulsdraht | Regelmäßige Bildung |
| regulator shop | Reglerwerkstatt | Aus dungeon.zil (Raumname) |
| packing workshop | Verpackungswerkstatt | Aus dungeon.zil (Raumname) |
| felt corners | Filzecken | Aus dungeon.zil (Objektname) |
| orange-scented oil | orangenduftiges Öl | Konsistent mit „Orangen"-Geruch |
| You / your (player) | du / dein | Informell, durchgehend |

## Besonderheiten

- Alle Figuren- und Ortsnamen bleiben auf Englisch oder werden aus dungeon.zil
  übernommen: „Porter Ives", „Taxator Orr", „Schreiberin Venn", „Nell".
- Der Spielende-Text lautet auf Deutsch:
  `ENDE: DAS GEWICHT DES REGISTERS`
- Nells Zeugenaussage wurde idomatisch übertragen. Die Originalpointe
  („A sleeve can go by when nobody goes by") wird als
  „Ein Ärmel kann vorbeigehen, wenn niemand vorbeigeht" wiedergegeben.
- Spielzustandsflags und Routinenamen sind identisch mit der englischen
  Vorlage (kein Umbenennen).
