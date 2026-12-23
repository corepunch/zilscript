# Blind regression playtest

**Spoilers for all 14 originals.** Six fresh players reached endings in **27 of 28 editions** on the first pass, submitting 4,056 commands. A seventh player reached full restoration in the revised English edition of *The Last Toymaker’s Apprentice* in 222 commands. The [previous unaided pass](UNAIDED-PLAYTEST.md) reached an ending in both editions of Toymaker, so the stall alone does not establish a new regression.

Each player tested only one language of any given story. They saw the opening and responses to their own commands through the native text interface with seed 97. They had no source, walkthroughs, hint commands, companion menu or supplied solutions. The runner displayed up to 380 or 480 characters per response after the opening, and 900 on the fresh retest. Players could therefore miss the end of long descriptions. Counts include failed commands.

| Story | English | German | Outcome on the first pass |
|---|---:|---:|---|
| The Bell That Grew Leaves | 36 | 45 | Sent the leaf signal |
| Blackout at Meridian | 216 | 304 | Restored power |
| Sanitarium | 262 | 256 | Used the relic and serum |
| The Library of Borrowed Tomorrows | 46 | 30 | Shared the public tomorrow |
| House of the Ebb | 57 | 56 | Rang the public bell for Kit |
| The Last Broadcast | 241 | 211 | Heard Ada’s confession |
| The Last Door of Battleworld | 169 | 211 | Kept the door open |
| The Limehouse Killings | 218 | 162 | Reached Moriarty’s letter |
| The Museum of Unsent Signals | 63 | 54 | Chose Private Return / Private Antwort |
| The Pocket Weather Bureau | 116 | 162 | Chose drizzle |
| The Silent Vector | 178 | 192 | Preserved the sample |
| The Station at Minus One | 47 | 55 | Rescued the train |
| The Midnight Ledger | 50 | 70 | Identified Orr |
| The Last Toymaker’s Apprentice (Wondertown) | 254 | 295 | English stalled after winding the heart. German reached full restoration. |
| **Total** | **1,953** | **2,103** | **13 English and 14 German endings** |

## Regressions traced to recent story changes

- **Meridian, German.** At command 267, `steck pufferzelle in pufferbuchse` produced a clarification question. The newly recognized cell and the socket shared the same first six letters. The player got through with `Buchse` ten commands later. The socket now appears as `Ladebuchse`, so both full names work together.
- **Meridian, English and German.** The new ferry scenery exposed an internal object name on `board ferry` at command 29. A follow-up check reproduced it in German. The landing now explains why the player stays ashore and responds differently after the rescue.
- **The Silent Vector, German.** A new clue described a white glint under the cot. Looking underneath at command 33 produced only dust. The cot now reveals the ceramic shears until they are taken.

## Other friction

In **Wondertown**, the English player wound the heart at command 139. Nutmeg promised to come along at 230 but was absent at 243. Her promise depended on a toy already being beside the heart. Both editions now explain what she is waiting for. The scrapyard directions, ladder, chest and keyhole also give clearer feedback.

The fresh English player tried to put toys on the glowing footprints before eventually placing them beside the heart. The footprints now accept the same placement action in both editions, with the same checks on winding the heart and carrying the toys. Replaying that player's commands now reaches full restoration at **212** with all three companions.

In **Battleworld**, the player read the sign and immediately tried `refuse doom`. The response claimed the sign was unread. Refusing Doom now follows the same story checks as refusing the offer. Other fixes cover named scenery, missing nouns, misleading object states, German articles and reactions to gifts. No new command forms were added. For example, `zeige Lackplatte Ruth` still fails while `zeige Lackplatte an Ruth` works.

## Verification

All 27 successful first-pass routes and the fresh English Wondertown route reached endings on scripted replay. This checks one successful path per edition. It does not cover every ending or establish how a fresh player would handle every revision.
