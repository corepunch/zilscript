# Finding the endings without hints

The [conversation playtest](CONVERSATION-PLAYTEST.md) covers a separate blind pass through all 28 editions.

The [regression playtest](REGRESSION-PLAYTEST.md) records the follow-up after the parser review.

**Spoilers for all 14 published stories.** Six fresh agents each played four or five editions. The English and German versions of a story always went to different players. Players saw only the opening and the game's responses to their own commands. They had no walkthroughs, source, supplied solutions, companion menu or hint commands. The tests used the native text interface with seed 97. Letters, diagrams, dialogue and other clues inside the story were fair game.

On the first pass, players reached an ending in **27 of 28 editions** across 3,944 submitted commands. All 14 German editions and 13 English editions reached an ending. A seventh player then completed the revised English Battleworld in 195 commands. This was a targeted retest. Other changes were checked with scripted parser tests.

## What stopped the English Battleworld player

The player rescued the passengers, fed the families and reached the muster roll. The crew was waiting for a signal. At camp the player tried the beacon and spoke to Ms. Marvel. The room described two exits, north and south. It only mentioned the steps up to the gatehouse once someone had already operated the levers upstairs. The player stopped after 276 commands.

The crew now guards the steps visibly from the first visit. The passenger board explains why the crew clears them, and the muster roll identifies the missing signal. The steps follow the original gated exit. A player who reaches the receiving gate too early can find the way back across the bridge.

The fresh player examined the gatehouse at command 114, went up at 115 and signaled the canal route. The ferry took Ren and her grandfather together. The player refused Doom and reached *The Last Door Stays Open* with 37/100 points in 157 game turns. A separate regression takes the families to the gate before choosing a route, then returns to signal the ferry. The existing route-change test still requires a matching roll.

## First attempts

The two middle columns count submitted commands, including rejected commands. Every entry reached an ending except the marked stop. Scores depend on optional work and the ending chosen. Neither scores nor command counts alone measure how easy a puzzle is.

| Story | German | English | What the players found |
|---|---:|---:|---|
| Blackout at Meridian | 221 | 252 | Both restored the city. The English player examined the tide diagram, then tried the bolt three times. Studying the diagram now conveys the same information as reading it. Pulling the line with the hook works. |
| The Bell That Grew Leaves | 43 | 48 | The dry wick was retrievable. The bowl, leaf and shutter gave both players enough information to answer the village. |
| The Library of Borrowed Tomorrows | 62 | 47 | The board, wide clips and receipt led both players to the public reading. |
| The Pocket Weather Bureau | 143 | 141 | Both chose drizzle. The German verb for damping the wind chime previously got an answer about steaming paper. It now distinguishes the chime from the report. |
| The Museum of Unsent Signals | 78 | 50 | Both chose private return. The German player decoded the marks after listening. Dark keys now distinguish an empty basin, unread markings and a loaded recording awaiting playback. |
| The Last Toymaker’s Apprentice | 201 | 200 | Both restored the heart with three companions. A failed attempt to put the music box on the moving gears now points out the footprints beside the heart. Playing the box uses its crank. |
| Sanitarium | 260 | 286 | Both freed Patient 189. The English player followed a nonexistent road and later got a generic refusal when preparing the syringe. The German player struggled with the archive, pews and coal. The revised scenes use the real exits, evidence and tools. |
| The Last Broadcast | 199 | 171 | Both solved the case. Reconstruction now points back to the wage record if the reader has seen it but has yet to hear Ada's explanation. The German witnesses recognize full names and short names in the usual recipient-first construction. |
| The Midnight Ledger | 49 | 47 | Both independently reconstructed the disappearance and identified Orr from the time window, seal and key records. |
| The Limehouse Killings | 174 | 161 | Both solved the case with 65/65. The English inspector now understands an explicit choice of opening evidence after he asks for it. |
| House of the Ebb | 61 | 62 | The mug, tally and missing berth led both players to the public bell ending. |
| The Silent Vector | 150 | 176 | Both preserved the witness. The English player confused the air current marker with recorded evidence. The German player searched for the shears and tried to operate the wafer. The revised clues distinguish the two strips, draw attention to the bed and locate the final controls. |
| The Station at Minus One | 114 | 71 | Both calibrated the gauge and admitted the train. The German player also reconciled the two dates. |
| The Last Door of Battleworld | 201 | 276, stopped | The German player returned the stolen power after working around the wording on Doom's plans. The English route and retest are described above. |

## Checks after the pass

The bilingual inventory check found eight details that players could address only in German. English players can now investigate the pump gate, the roof leaves, the lending cabinet handle, the ASH divider, the rack weight, the cable cabinet and the rafter slot. The English sight box also recognizes the player's face. These interactions use the same story conditions as the surrounding puzzles.

## German names and word order

The follow-up checked all 14 German games. In *The Last Broadcast*, “zeige Ruth Bell die Lackplatte” works with the full name. In “zeige Ruth die Lackplatte”, the article separates the short name from the object. Without that separation, Zork can read the first name as an adjective. The route test checks that ambiguous wording and a mismatched surname leave the witness uncleared.

The German games follow the same pattern as Zork’s GIVE. The recipient comes first when there is no preposition. An item-first construction needs an explicit preposition the story accepts. Each form has a fixed order. The Museum, Station and House tests check the recipient and the consequences of showing the item.

## Titles and command breaks

Follow-up tests checked the 14 English and 14 German editions for dotted names. In the kitchen, “zeige Dr. Edith Shaw den Verband” and “show dressing to Dr. Edith Shaw” now reach Edith in a single turn. Both still require the player to examine the dressing before she can identify it.

The English and German parsers keep an attached period after Dr., Mr. or Ms. when the title is an adjective before a name. A separated dot, a period before a new verb and a dot after a single initial retain their usual command boundary. The tests compare the entire reply so a second command error cannot pass unnoticed.

The checks cover the witnesses in *The Limehouse Killings*, Ms. Marvel in *The Last Door of Battleworld*, Dr. Heinrich Mordecai in *Sanitarium* and Dr. Mara Vale in *The Silent Vector*. Players can refer to the people in the recording register and station records by surname or full name. The initials in those documents are clues.

These are simulated players who explored persistently. Only one first attempt was made per edition. This pass did not cover every ending, touch controls or dictation. The [previous German pass](GERMAN-NAVIGATION-PLAYTEST.md) allowed progressive hints and used different players.
