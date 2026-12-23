# Finding the endings in the German originals

The [next round](UNAIDED-PLAYTEST.md) covers both languages with hint commands excluded.

**Spoilers for all 14 games.** Three fresh agents played the published German originals through the native text interface. Each saw the opening, its own previous turns and the game's replies. They had no source, walkthrough, suggested solution or map. They could ask for in-game hints and kept going while they were making progress. Sessions used seed 97. This pass tested the German stories and parser. Touch controls and dictation were outside the exercise.

**13 of 14 first attempts reached an ending.** There were 1,994 submitted commands, including 386 requests for hints. The totals stop at the first ending or the player's stopping point. Some commands cost no game turn. All players used hints, so these results measure whether a persistent player can recover with help. They don't measure unaided discovery or coverage of every branch.

| Game | First blind result | Score | What happened |
|---|---|---|---|
| Stromausfall in Meridian | Die Lichter von Meridian | 66/100 | The player tried to open the pump gate itself. It now points out the relationship between the tide diagram and the foot bolt, and reflects the water level after the gate opens. The intercom accepts speech. |
| Die Glocke, die Blätter trug | Drei Blätter für Ja | 35/73 | The player inserted the wick dry, retrieved it and used the spring. The board and the changing hints led to the shutter. No change needed. |
| Die Bibliothek der geliehenen Morgen | Platz für alle Namen | 29/50 | The player left the page behind, then followed the cabinet hint back. The basin, folding board and frame now understand the player's other names and actions. |
| Das kleine Wetterbüro | Eine Vorhersage, die ihr halten könnt | 40/50 | Nimbus recognizes the report with the recipient first or with an explicit preposition after the item. The vane and report clues better describe the interaction. |
| Das Museum der ungesendeten Signale | Private Antwort | 20/40 | The player found the test circuit but got only ending hints there. The register weight, cable cabinet and local hints now lead through the optional circuit. |
| Der Lehrling des letzten Spielzeugmachers | Herz von Wrenfold wiederhergestellt | 59/100 | The player tried all four compass directions in the study, then went back for companions. The study exit, cart, trust clues and companion locations now respond to progress. |
| Sanatorium | Stopped outside the chapel after 358 commands | — | The chapel key was in the inventory. Door and key shared the same dictionary prefix. The clarification loop persisted even after other keys were dropped. Hints still described the office hiding place. |
| Die letzte Sendung | Fall gelöst | 67/70 | The needle, machine and wound were hard to name. The new descriptions and vocabulary separate similar compounds and guide the player from the cover to the evidence. |
| Das Mitternachtsregister | Das Gewicht des Registers | 30/35 | The time interval, seal, keys and shift register led to the correct card. No change needed. |
| Die Morde von Limehouse | Gelöst | 65/65 | The player could identify the evidence but struggled to present it to Lestrade. Both German object orders work. The inspector's question now accepts a follow-up choice of opening evidence. |
| Das Haus der Ebbe | Das Ufer hört | 25/60 | The public bell route worked. The optional card viewer and signal lens now recognize their displayed names. The viewer describes its grooves and flap. |
| Der stille Vektor | Die ungehörte Zeugin | 78/78 | The player tried to connect the correct coil to the right socket for about 20 commands. Those actions now use the same fitting checks. The player can also show Ivo the foil in either order. |
| Der Bahnhof bei minus eins | Der zusätzliche Halt | 18/60 | The operations log and hints led from the staff room to calibration and the platform decision. No change needed. |
| Die letzte Tür von Kampfwelt | Die letzte Tür bleibt offen | 25/100 | Using either passenger or family board produced an unrelated message. Both now use the existing reading action, with no repeat score. |

## Fresh retests

Two more agents started from the openings with no knowledge of the first sessions.

- **Sanatorium** reached the release ending with 65/68 points in 309 game turns. The player opened the chapel with the full door and key names. At the altar they discovered the missing serum, followed the route back to the morgue and returned to the patient. The patient recovered his identity without recognizing the player. The retest also exposed friction at the wall safe and in presenting the cross. Further changes cover those interactions. The automated routes check both early collection and the late return for serum, including refusal of a wrong key.
- **Der Lehrling des letzten Spielzeugmachers** reached the restored heart with three companions and 62/100 points in 150 game turns. The first player took 223 turns. These were different players and routes. The retest uncovered additional names for the music box and theater chest, and dialogue implying a promise the player had no way to make. Those received a final editorial and parser pass.

The final refinements were checked with scripted parser tests. The original [vocabulary playtest](GERMAN-ORIGINALS-PLAYTEST.md) used shorter sessions and a different stopping rule.
