# Read with Kids: typed-command playtest

This is a simulated ages 9–12 pass, not a usability study with children. Start in
each story's opening, play from room text, and try the words that first come to
mind. In-game hints are allowed. The test routes cover one ending per story,
not every branch or the native touch/voice UI.

| Story | First-reader friction and change |
| --- | --- |
| The Bell That Grew Leaves | `check tile` and `stick wick in hole` now work. The original picture clue, bowl, and shutter still determine what works. |
| The Library of Borrowed Tomorrows | `lay page on table` now matches the sign. `spread out page` uses the ordinary unfold action; it still needs a steady surface. `check in cabinet` looks inside, not just at it. |
| The Pocket Weather Bureau | `hold report over kettle` now does what the report's clue says. `write promise on card` uses the same agreement gate as `write card`. Digging at the seedlings now points to the gutter instead of giving a generic refusal. |
| The Last Toymaker's Apprentice | `use oil can on ladder` works, `scraps` and `plans` resolve, and peeking into the open display case shows the toys still there. The winding diagram names a command that works. The opening explains that the dawn countdown is optional. |

The shared English grammar also accepts CHECK OUT and CHAT/SPEAK TO/WITH.
Like [Shogun's TAKE synonyms](https://github.com/historicalsource/shogun/blob/master/syntax.zil#L875-L888)
and [Arthur's distinct LOOK AT and LOOK IN rules](https://github.com/historicalsource/arthur/blob/master/syntax.zil#L304-L312),
these forms dispatch to existing actions, not to a fuzzy command rewriter. The
parser still distinguishes placing something in, on, or beside a target. Named
room destinations and free-form dialogue are not part of this pass; room
descriptions name the directions and hints teach short usable commands.

Run `lua5.4 tests/test_young_reader_commands.lua` or `make test-book-walkthroughs`.
