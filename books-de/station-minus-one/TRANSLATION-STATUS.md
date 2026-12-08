# Übersetzungsstatus: Der Bahnhof bei minus eins

Im Katalog: `books-de/Catalog.lua`.


## Was wurde übersetzt

Diese Datei dokumentiert die Übersetzungsarbeit an `actions.zil` in der deutschen Ausgabe.

### Zweite Hälfte – Zeilen 1410–2501 (diese Sitzung)

Alle `TELL "..."` Strings und `CHOICE`-Anzeigestrings wurden ins Deutsche übertragen.

#### SUGGEST-ACTIONS (Zeilen 1410–1453)

Alle Begleiterhinweise wurden übersetzt:
- Raumspezifische Navigations-CHOICE-Strings für alle vier Haupträume
- Objekt-CHOICE-Strings (Keramikscheibe, Uhr, Betriebsbuch, Aufnehmerschale, Rettungsschalter, Quarantäneriegel)
- Kommandobefehle in Spielersprache (z. B. `nimm scheibe`, `drücke knopf`, `untersuche riegel`)

#### Versorgungsschlitten-Routinen (Zeilen 1455–1596)

- `SN-SERVICE-LAUNCH-F`, `SN-SERVICE-RECEIVE-F`: Raumbeschreibungen
- `I-SN-RELIEF-SLED`: Schlitten-Bewegungsmeldungen
- `SN-SERVICE-LEVER-F`: Bremshebel-Interaktionen
- `SN-SERVICE-SLED-F`: Schlitten-Interaktionen
- `SN-SERVICE-BOARD-F`: Fahrtbrett (LADEN/AUS/FANGEN/ZURÜCK)
- `SN-SERVICE-BUFFER-F`: Lederpuffer-Interaktionen
- `SN-SERVICE-CHAIN-F`: Rücklaufkette-Interaktionen

#### Heizziegel-Routinen (Zeilen 1598–1687)

- `I-SN-BRICK-TEMPERATURE`: Temperaturmeldungen
- `SN-WARM-HOB-F`: Herd-Interaktionen
- `SN-WARM-BRICK-F`: Ziegel-Interaktionen
- `SN-WARM-SLEEVE-F`: Flanellhülle-Interaktionen
- `SN-SERVICE-BENCH-F`: Steppbank-Interaktionen

#### Glastrennwand-Routinen – Calder (Zeilen 1689–1842)

- Raumbeschreibungen: Treppenabsatz, Beobachtungsposten, Drehkreuz
- `I-SN-GLASS-ROUND`: Calders Runden mit wörtlicher Rede
- `SN-ROUND-CALL-F`: Arbeitsglocke
- `SN-CALDER-F`: Dialog mit Calder (inoffizielle Anrede: `du`)
- `SN-GLASS-FELT-F`, `SN-DRAUGHT-TAPE-F`: Filz- und Zugluft-Objekte
- `SN-BELL-COMB-F`, `SN-DRAUGHT-GRILLE-F`, `SN-GLASS-PRINT-F`: Weitere Objekte

#### Glasgeländer und Federkeil (Zeilen 1844–1886)

- `SN-GLASS-HANDRAIL-F`, `SN-GLASS-GATE-F`, `SN-GLASS-NOTCH-F`, `SN-GLASS-WEDGE-F`

#### Gepäckannahme – Venn (Zeilen 1888–2057)

- `V-SN-SHOW`, `SN-CLAIM-OFFICE-F`: Amt-Beschreibungen
- `SN-VENN-DESC`, `SN-CLAIM-INVITE`: Venn-Beschreibungen
- `SN-CLAIM-PORTER-F`: Ausführlicher Dialog mit Venn (inoffizielle Anrede)
- `SN-CLAIM-PAN-F`, `SN-CLAIM-HOOK-PROP-F`, `SN-CLAIM-BLOTTER-F`: Waagschale, Haken, Löschkarton
- `SN-CLAIM-TAG-F`, `SN-CLAIM-RECEIPT-F`, `SN-CLAIM-CUBBY-F`, `SN-CLAIM-STEP-F`

#### Zisterne (Zeilen 2066–2249)

- Raumbeschreibungen: Zulaufgang, Überlauflippe, Rückholenetz
- `I-SN-CISTERN-FLOAT`: Birkenkorken-Bewegungen
- `SN-CISTERN-FLOAT-F`, `SN-CISTERN-DRUM-F`, `SN-CISTERN-EDDY-F`
- `SN-CISTERN-SCREEN-F`, `SN-CISTERN-TALLY-F`, `SN-CISTERN-PETCOCK-F`
- `SN-CISTERN-SPINDLE-F`, `V-SN-CISTERN-KEY`, `SN-CISTERN-BRIDGE-F`
- `SN-CISTERN-BOARD-F`, `SN-CISTERN-PEGS-F`, `SN-CISTERN-NET-F`, `SN-CISTERN-CHANNEL-F`

#### Abschiedsscheibe – Nella (Zeilen 2251–2384)

- `SN-GOODBYE-PANE-F`: Raumbeschreibung
- `SN-NELLA-PANE-DESC`: Nella-Beschreibungen
- `SN-GOODBYE-WAVE`, `SN-GOODBYE-SAY`: Wellenzeichen und Worte
- `SN-GOODBYE-NELLA-F`: Ausführlicher Dialog mit Nella und dem Kind
- `SN-GOODBYE-SASH-F`, `SN-GOODBYE-CARD-F`, `SN-GOODBYE-MITTEN-F`
- `SN-GOODBYE-TREAD-F`, `SN-GOODBYE-CHAIR-F`, `SN-GOODBYE-PALMS-F`
- `SN-GOODBYE-CODA`: Abschlussszenen für beide Entscheidungen
- `SN-GOODBYE-BAG-F`: Schultasche-Interaktionen

#### Drehgestell und Köper (Zeilen 2436–2501)

- `SN-DRAWBAR-DESC`, `SN-BOGIE-FRAME-F`, `SN-BOGIE-CONT-F`
- `SN-BOGIE-LIFT`, `SN-BOGIE-DRAWBAR-F`, `SN-BOGIE-TWILL-F`

## Übersetzungsrichtlinien

- Durchgehende informelle Anrede: `du/dein/dich/dir`
- Science-Fiction-Isolationsatmosphäre beibehalten
- Wörtliche Rede: Anführungszeichen durch `»…«` ersetzt
- Spielbefehle in CHOICE-Strings verwenden Vokabular aus `dungeon.zil`
- ZIL-Struktur unverändert; nur Stringinhalte wurden übersetzt

## Testabdeckung

- `test/test_hauptroute_de.lua`: Testet die 13-Befehl-Kernaktion mit deutschen Befehlen
  - Erreicht beide Enden: `ENDE: AUSSERHALB DES FAHRPLANS` und `ENDE: DER ZUSÄTZLICHE HALT`

## Erste Hälfte (vorherige Sitzung)

Zeilen 1–1409 wurden bereits in einer früheren Sitzung übersetzt.
