# Optional character setup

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

[Battleworld](../books/last-door-of-battleworld/actions.zil) uses authored
profiles. Meridian has one anonymous hero and its first scene begins
immediately. Elsewhere no longer presents or prints character sheets.
