# Der stille Vektor: German edition review

The German edition is in the local German catalog. Manual review covered the
main and optional room, object and action text, readable clues, hints, both
endings and the German cover and catalog copy. The room and action names used
by the companion were checked against typed German input.

The companion choices cover the main route, 56 annex rooms and the eight-room
pressure cut. Main-route choices use the existing puzzle actions and expose the
two final decisions only when their physical prerequisites are met. Character
choices follow the characters' locations. Annex exits respect the two optional
interlocks; pressure-cut exits and controls follow the shutter, pressure and
treadway states.

From the zilscript directory, run the tests under `books-de/silent-vector/test/`.
They cover both typed endings, the eleven hint stages, both main menu endings
against typed play, all 112 annex object choices with and without carried core
equipment, annex exits and gates, and pressure-cut menu traversal and reversal.
The pressure-cut walkthrough also checks save/restore. Independent numbered CLI
runs reached each main ending in 58 selections and completed a pressure-cut
crossing and reversal in 34 selections.

The annex test compares emitted commands with typed play in constructed room
states. The tests sample combinations of optional evidence, inventory, dialogue
and saved state. The App Store submission depends on completing the remaining
books.
