# Blind playtest of the German originals

The [follow-up navigation and discovery pass](GERMAN-NAVIGATION-PLAYTEST.md) records the first attempts at all 14 endings and two fresh retests.

Fresh agents played the 14 published German editions through the text interface. They saw game output and used in-game hints. They had no story source, walkthrough, or supplied puzzle solutions. Each session continued from its own history. The first Battleworld player stopped at hero selection, so another blind reader continued that session. Follow-up testing used the original commands, focused regressions and three fresh sessions.

The museum was the only story completed during the initial blind pass. The other stopping points below are where the readers ran out of ideas or reached their session limit. These were simulated players, and the exercise did not test dictation or the app's touch controls.

| German title | Where the reader got to | What changed |
|---|---|---|
| Stromausfall in Meridian | Rescued the passengers, restored the relay and reached the flooded library. Reattaching the second hook gave a misleading inventory error. | The strap reports its tension. The boy, light, chain and landing respond to the reader's wording. A fresh reader later cleared the bridge and relay. |
| Die Glocke, die Blätter trug | Carried the wick into the lower store. The water and root interactions were hard to express. | The wick responds to `benutze` with a target. A dry wick and a wet wick still behave differently. The roof leaves and loose reed have separate names. |
| Die Bibliothek der geliehenen Morgen | Opened the cabinet, went to the terrace and tried to fit a page that was still inside the cabinet. | The handle and little door are addressable. The hint says when the page is still in the open cabinet. |
| Das kleine Wetterbüro | Freed the weather vane and reached the rain garden. The reader had a spoon but could not express how to clear the channel. | Giving the button to Aster, climbing the ladder and using the spoon in the channel have natural German forms. |
| Das Museum der ungesendeten Signale | Reached **Private Antwort** after discovering the scratches and playing the message. | The post room and index cards can be examined. The lens accepts a direction toward the light. |
| Der Lehrling des letzten Spielzeugmachers | Wound the nutcracker and reached the worktop. Two tool names had the same dictionary prefix. | The bench and wall rack have distinct names. Oil and oilcan vocabulary converges on the same item. Oiling the ladder still requires it. |
| Sanatorium | Explored the ward and basement, then returned to the gate. The glint in the reception papers was hard to name. | The crows, reception, papers and glint respond to inspection or handling. The gate is a visible destination from the entrance. |
| Die letzte Sendung | Explored the studio, office, kitchen and telegraph room. The recording and stairs were difficult to locate. | Station clocks, stairs, record player and kettle now have local names and location feedback. |
| Das Mitternachtsregister | Collected records but tried to turn the evidence panel from the wrong room. | The panel identifies its location. The floor, paperwork, missing astrolabe and records room respond to the words the player used. |
| Die Morde von Limehouse | Reached the kitchen while investigating the locked study. Room names were rejected as clues. | The jetty, library and dining room can be examined from places where the reader sees them. |
| Das Haus der Ebbe | Reached the viewing apparatus and struggled with the hood and screen. | The hood accepts the face and the practice card. The screen understands `zieh … weg`. |
| Der stille Vektor | Repaired the coolant pump and took the witness strip, then lost the route to the comparator. | The workshop distinguishes its tools from the measuring instrument in the lab. The receiver and the room around it have distinct vocabulary. |
| Der Bahnhof bei minus eins | Found the disk but lost the measuring room. A second reader had the reverse problem. | The hints now locate both ends of the route from the ticket hall. Calibration and stepping onto the grate accept ordinary German verbs. |
| Die letzte Tür von Kampfwelt | The first reader typed the printed hero name. A second reached the camp. A later blind run with Storm restored the shield and found the shelter. | Bare hero names work. The coil, relay and winch have clearer interactions and location clues. |

## How to interpret the replay

The original logs contain 649 inputs, including hints and repeated attempts. On replay, replies beginning with an unknown-word, unparsed-sentence, misused-word, missing-word or disambiguation message fell from 112 to 23. Replies saying an object was out of sight rose from 67 to 108. A successful movement command such as `geh zurück` can put the player in a different room for every subsequent command. Measuring changes in completion rates would require a new set of blind sessions.

Each book has a parser regression under `books-de/<slug>/test/test_blind_*.lua`. Those tests put the player in the intended room, verify the response and exercise prerequisites. Shared movement tests cover the return path through a closed gate. Free-form questions such as `Was kann ich tun?`, noun-only guesses and requests for absent characters can still fail.
