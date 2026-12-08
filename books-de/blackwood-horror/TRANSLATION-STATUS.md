# Übersetzungsstatus — Blackwood Horror (Deutsch)

## Fertiggestellt

### dungeon.zil
- Alle `DESC`-Strings (Raum- und Objektnamen) vollständig übersetzt.
- Alle `LDESC`-Strings (ausführliche Beschreibungen) vollständig übersetzt.
- Alle `FDESC`-Strings (Erstbeschreibungen) vollständig übersetzt.
- Alle `TEXT`-Strings (lesbare Inhalte) vollständig übersetzt.
- Alle `SYNONYM`-Strings auf deutsche Spielereingaben umgestellt.
- Alle `ADJECTIVE`-Strings auf deutschsprachige Adjektive umgestellt.
- Eingebettete Fehlermeldungen in Richtungsklauseln übersetzt.
- `RANKINGS`-Tabelle übersetzt.
- `WHISPER-TABLE` übersetzt.
- Kommentare auf Deutsch aktualisiert.

### blackwood-horror.zil
- `BOOK-TITLE`, `BOOK-SUBTITLE` übersetzt.
- `SNAPSHOT-LAYOUT`-Wert aus der englischen Vorlage übernommen.
- Referenziert `zork-de.*`-Dateien (das deutsche Zork-Substrat).

### game.json
- `id` auf `books-de.blackwood-horror` geändert.
- `title`, `shortDescription`, `description` übersetzt.
- `genre` auf Deutsch: "Psychologischer Horror".
- Rezensionen vollständig übersetzt.
- Alle anderen Felder (author, year, rating, reviewCount, startFile) unverändert.

### actions.zil
- Alle `TELL`-Strings vollständig übersetzt (3395 Zeilen).
- Alle `JIGS-UP`-Meldungen übersetzt.
- Atmosphärische Interrupts (Flüstern, Schritte, Flackern, Kälte, Knarren, Kesselwärme) übersetzt.
- Ermittlungsroutinen (BLACKWOOD-TRANSFER-F bis BLACKWOOD-SHUTTER-F) übersetzt.
- Bezirksauswahlmöglichkeiten (BH-DISTRICT-CHOICES, SUGGEST-ACTIONS): zweite und dritte Argumente übersetzt; erste Argumente (ID-Schlüssel) unverändert.
- BH-VISIT-Mechanismen vollständig übersetzt.
- Einstiegspunkt GO() unverändert (nur ZIL-Bezeichner, keine Strings).
- Syntaxvalidierung: beide ZIL-Dateien (dungeon.zil, actions.zil) laden fehlerfrei.
- Hinweis: `r.load_modules` schlägt wegen eines vorhandenen Fehlers in `zork-de/globals.zil` fehl (Objekt 273 übersteigt die Byte-Feldgrenze von 255) — kein Problem dieser Übersetzung.

## Übersetzungsentscheidungen

- **Anrede**: Informelles `du` (zweite Person Singular) durchgehend verwendet.
- **Direkte Rede**: Deutsche Anführungszeichen `»…«` für alle wörtlichen Zitate im Fließtext.
- **Eigenname**: Dr. Blackwood, Dr. Mordecai, Patient 189/237 — alle englischen Eigennamen behalten.
- **Institution**: "Blackwood-Sanatorium" (Bindestrich, da Eigenname als Bestimmungswort).
- **Ton**: Klinisch, beklemmend, archivisch — passend zum Setting einer 1952 geschlossenen psychiatrischen Anstalt.
- **Raumidentifikatoren** (z. B. `SANITARIUM-GATE`, `PATIENT-WARD`): unverändert.
- **ZIL-Bezeichner, Flags, Aktionen**: vollständig unverändert.
- **Raumkurznamen** (DESC): vollständig auf Deutsch übersetzt, da sie dem Spieler als Ortsangabe angezeigt werden.
- **Synonyme**: ausschließlich deutsche Wörter, da der Parser deutsche Spielereingaben erwartet.
- **Fachvokabular**: Behandlungszimmer, Isolierstation, Polsterzelle, Elektroschocksaal, Hydrotherapieraum, Leichenhalle, Direktionsbüro — dem klinisch-institutionellen Kontext entsprechend gewählt.
