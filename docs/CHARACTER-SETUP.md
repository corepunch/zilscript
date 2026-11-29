# Character setup and sheets

Every book uses the same Zork base. Character selection, stats, checks and
consequences are ordinary ZIL routines in the books that need them, not an
RPG engine. The optional host contract below only carries display data and
a confirmed choice between the book and the reader.

A book can pause its ordinary ZIL turn clock until setup is confirmed. Once
the chosen character is initialized, the book resumes the clock and starts
its first scene at turn zero. The character and its resources are part of
the normal ZIL game state. A book can export a sheet with
`RPG-EXPORT-SHEET`, `SHEET-IDENTITY` and `SHEET-ROW`. Export must not
take a turn or roll dice.

### Optional native pre-game selection

A book that has ready-made characters sets `RPG-PRESETS` in the book: an `LTABLE` of two-cell `TABLE` rows, each containing a
stable ASCII ID and the archetype. The book supplies
`RPG-PRESET-TITLE(index)` and `RPG-PRESET-SUMMARY(index)`, which print the
profile's display name and approach. For preview, character derivation must
be deterministic on the supplied scratch table and must not change the
world, clock, or random generator.

A host loads the VM and calls `zilscript.rpg_setup.profiles(env)` **before
GO**. An empty list means no picker. Rendering the data is the host's job.
It calls `select(env, { id = ..., name = ... })` only after explicit
confirmation. The engine validates the stable ID and optional name, applies
the archetype exactly once, and gives the story its chosen index to start
the mission. A native reader saves the selection separately from its
commands, so neither the choice nor the name appears as a parser command
or advances a turn. A cancelled selection has no save. Existing saves
without a selection still replay their old parser commands; parser-only
clients without a setup frontend retain the in-VM prompt.

See the [Meridian setup](../books/blackout-at-meridian/rules.zil) for a
book using the reader contract with three authored profiles.


A reader passes a legacy-restore flag when opening an existing command-only
save without a preset record. A book may define `RPG-RESTORE-LEGACY` to select
its compatible behavior before GO, including subsequent turns. This keeps
Meridian's original yellow console check for old runs. New runs use the
intensity-based check. Command replay is not a general snapshot/migration
mechanism; gameplay edits still need targeted restore tests.

### Optional portrait on the printed sheet

Books that want a portrait can define `RPG-PORTRAIT()`. It returns a stable
lowercase ASCII asset ID for the active character (e.g. `arc`), or false
when none is available. It is called at the sheet-export boundary and must
not advance a turn, draw a random number, or change the active character.
Use the preset ID, not a display name or player-entered name. A
book can omit this routine or return false for any individual hero.

Put each original grayscale PNG at `portraits/<id>.png` under the book's
asset directory.
(no URL, path supplied by the player, or network request). If the image is
missing or cannot be read, the same sheet prints without an image or an
empty portrait column. Artwork does not affect save files or the character
setup flow. Meridian's three original illustrations are in
[the book's asset folder](../books/blackout-at-meridian/portraits).
