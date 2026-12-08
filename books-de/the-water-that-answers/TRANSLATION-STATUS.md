# Translation Status — Das Wasser, das antwortet

German edition of "The Water That Answers".

## Files translated

| File | Status | Notes |
|------|--------|-------|
| `dungeon.zil` | Complete | All 863 lines translated |
| `the-water-that-answers.zil` | Complete | Inserts `zork-de.*` files |
| `game.json` | Complete | id, title, descriptions, genre translated |
| `actions.zil` | Complete | 1491 lines translated; load test passes |

## Translation decisions

### Tone and register
- Informal `du` throughout (second person singular), consistent with the quiet,
  direct horror-procedural register of the English source.
- German `»…«` quotation marks used for any direct speech in action handlers
  (the dungeon file contains no prose beyond DESC/LDESC strings).

### Room names
- All-caps ZIL identifiers (PUMP-ROOM, WT-SWITCH-BAY, etc.) are **unchanged**.
- Human-readable DESC strings are translated to natural German equivalents:
  - "Pumping station" → "Pumpstation"
  - "Switch Bay" → "Schaltfeld"
  - "Operator Booth" → "Bedienerkabine"
  - "Clock Gallery" → "Uhrgalerie"
  - "Meter Bank" → "Zählerbank"
  - "Fuse Room" → "Sicherungsraum"
  - "Cable Well" → "Kabelschacht"
  - "Patch Balcony" → "Patchbalkon"
  - "Counter Relay" → "Gegenrelaisraum"
  - "Telephone Walk" → "Telefongang"
  - "Survey Landing" → "Vermessungsabsatz"
  - "High Mark" → "Hochwassermarke"
  - "Stone Gage" → "Steinmessung"
  - "Flood Door" → "Flutschleuse"
  - "Survey Bed" → "Vermessungsbett"
  - "Crack Room" → "Rissraum"
  - "Outflow Bend" → "Abflusskurve"
  - "Roost" → "Horst"
  - "Map Cabinet" → "Kartenschrank"
  - "Instruction Hall" → "Unterweisungshalle"
  - "Hearing Bench" → "Hörbank"
  - "Rescue Mockup" → "Rettungsattrappe"
  - "Lifeline Store" → "Rettungsmittelspeicher"
  - "Instructor Box" → "Ausbilderkabine"
  - "Breathing Rig" → "Atemschutzübungsraum"
  - "Launch Gantry" → "Absetzhelling"
  - "Washdown Rack" → "Spülgestell"
  - "Assessment Desk" → "Bewertungspult"
  - "Island Approach" → "Inselzugang"
  - "Rubble Slip" → "Schuttrampe"
  - "Samplers' Nook" → "Probentmulde"
  - "Reed Bed" → "Schilfbett"
  - "Span Footing" → "Spannweite"
  - "Hide of Bells" → "Glockenbucht"
  - "Rescue Slip" → "Rettungsrampe"
  - "Rope Loft" → "Tauwerkkammer"
  - "Shingle Perch" → "Schindelplatform"
  - "Relay Stair" → "Relaistreppe"
  - "Message Landing" → "Meldungsabsatz"
  - "Capstan Crown" → "Spillkrone"
  - "Interlock Cage" → "Verriegelungskäfig"
  - "Call Register" → "Anrufregister"
  - "Drain Loom" → "Abwasserleitung"
  - "Lamp Test" → "Lampenprüfraum"
  - "Recorder Niche" → "Aufnahmenische"
  - "Copper Cistern" → "Kupferzisterne"
  - "Sill Corridor" → "Schwellenkorridor"
  - "Balancing Pit" → "Ausgleichsgrube"
  - "Hand Latch" → "Handriegel"
  - "Relief Channel" → "Entlastungskanal"
  - "Gate Tunnel" → "Schleusendurchgang"
  - "Bearing Walk" → "Lagergang"
  - "Weir Bridge" → "Wehrbrücke"
  - "Blind Opening" → "Blindöffnung"
  - "Baffle Yard" → "Pralldamm"
  - "Signal Shelter" → "Signalunterstand"
  - "Watch Walk" → "Wachweg"
  - "Night Hut" → "Nachthütte"
  - "Ferryman's Steps" → "Fährertreppe"
  - "Boat Office" → "Bootskontor"
  - "Fog Lookout" → "Nebelausguck"
  - "Staithe Store" → "Stapelplatz"
  - "Boathouse" → "Bootshaus"
  - "Dispatch Alcove" → "Expeditionsecke"
  - "Billing Room" → "Abrechnungsraum"
  - "Mail Cache" → "Postfach"
  - "Public Repeater" → "Öffentlicher Verstärker"
  - "Band Chamber" → "Bandkammer"
  - "Line Shop" → "Leitungswerkstatt"
  - "Proving Room" → "Prüfraum"
  - "Return Vane" → "Rückführungsflügel"
  - "Answer Bench" → "Antwortbank"
  - "Bypass Stair" → "Bypasstreppe"
  - "Tally Porch" → "Tallyvorraum"
  - "Peg Shelf" → "Pflockregal"
  - "Chalk Corridor" → "Kreidekorridor"
  - "Tally Landing" → "Tallyabsatz"
  - "Viewing Slit" → "Sehschlitz"
  - "Cup Step" → "Kelchstufe"
  - "Quay Turn" → "Quaiwende"

### Vocabulary choices
- "tape / recorder / recording" → Kassette / Aufnahme (horror-precise: a cassette tape)
- "relay" → Relais (electrical term kept)
- "shunt" → Nebenschluss (electrical: parallel bypass)
- "datum peg" → Festpunktbolzen (surveying: benchmark bolt)
- "teletype slip" → Fernschreiberzettel (period-accurate)
- "capstan" → Spill (nautical German)
- "tidegate" → Sieltürchen (North German coastal term)
- "blue leader" → blauer Vorspann (tape leader)
- "baffle" → Pralldamm / Baffle retained in compound

### Object synonyms
German synonyms added alongside English originals so both English and German
commands work if the runtime uses the synonym list for matching. English
originals preserved as SYNONYM entries throughout.

### Character
- "Risa" — name unchanged, described as "Wächterin" (warden/watcher, feminine)
- Profile desk cards: "doctor" → "Ärztin" (feminine), "reporter" → "Reporterin"
  (feminine), "mechanic" → "Mechaniker" (masculine) — matching character-card
  conventions in the English source where doctor and reporter are presented as
  female, mechanic as male.
