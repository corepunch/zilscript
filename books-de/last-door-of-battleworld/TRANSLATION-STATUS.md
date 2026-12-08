# Übersetzungsstatus — Die letzte Tür von Kampfwelt

## Fertiggestellt

### dungeon.zil
Vollständige Übersetzung der Raum- und Objektdefinitionen.

- **Raumtexte (DESC):** Alle kurzen Raumbezeichnungen ins Deutsche übertragen.
- **Raumtexte (LDESC):** Alle ausführlichen Raumbeschreibungen (BWX- und BWD-Räume, Paketregal-Bereich) vollständig übersetzt.
- **Wegblockierungsmeldungen:** Alle Richtungssperr-Strings übersetzt (z. B. „Die Torrhausstufen öffnen sich, sobald ein Routensignal gesendet wurde.").
- **Objektbeschreibungen (DESC):** Alle Objektnamen ins Deutsche übertragen.
- **Synonyme und Adjektive:** Deutsche Spielereingaben für alle Objekte ergänzt (z. B. SPULE, SCHRANK, WINDE).
- **ZIL-Bezeichner:** Alle Bezeichner (Raumnamen wie TOWER, CAMP, Flags, ACTION-Verweise) unverändert beibehalten.

### last-door-of-battleworld.zil
Hauptdatei mit deutschen Konstanten erstellt:
- `BOOK-TITLE`: „Die letzte Tür von Kampfwelt"
- `BOOK-SUBTITLE`: „Ein Superheldenrätsel"
- Verweist auf `zork-de.*`-Laufzeitdateien statt `zork.*`.

### game.json
- `id`: `books-de.last-door-of-battleworld`
- `title`, `shortDescription`, `description`, `genre` ins Deutsche übersetzt.
- Alle technischen Felder (ruleset, statusLine, author, year usw.) unverändert.

## Vollständig übersetzt

- [x] dungeon.zil
- [x] actions.zil

## Übersetzungsentscheidungen

- **Anrede:** Informelles `du` (zweite Person Singular) durchgehend.
- **Direkte Rede:** Für direktes Sprechen wäre `»…«` zu verwenden; in der Weltbeschreibung kommen keine direkten Reden vor.
- **Figurennamen:** Doom, Doctor Doom, Spider-Man, Storm, Iron Man, Klaw, Magneto, Zsaji, Ms. Marvel, Tavi, Reed Richards — alle im englischen Original belassen.
- **Spielwelt-Eigenname:** „Battleworld" erscheint im Titel als „Kampfwelt" (wörtliche Übersetzung); innerhalb der Spielwelt werden ortsbezogene Bezeichnungen konsequent übersetzt.
- **Ton:** Dramatisch und handlungsorientiert, dem Superheldengenre entsprechend.
- **Technische ZIL-Begriffe:** Flags, ACTION-Namen, globale Variablen (BW-SIGNAL-ROUTE, BWD-DRAIN-LOW usw.) bleiben vollständig unverändert.
- **Räume ohne LDESC:** Die Haupthandlungsräume (CAMP, MARKET, TOWER usw.) haben keinen LDESC in der Quelldatei — deren Beschreibungen werden vom ZIL-Aktionshandler (actions.zil) gesteuert und sind dort zu übersetzen.
