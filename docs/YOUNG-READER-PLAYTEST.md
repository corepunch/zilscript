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

## German editions

Put everyday verbs in `zork-de/syntax.zil`, not in an input preprocessor.
Test whole spoken-style sentences, including articles: `guck dir die Kiste an`,
`guck in die Kiste`, `heb die Kiste auf`, `mach die Töpfe zu`, and
`frag Ruth nach der Rose`. Opening and closing are separate grammar entries;
`leg X auf Y` and `steck X in Y` keep their own placement actions.

Keep puzzle wording in the book's own grammar and action files. Pocket Weather
accepts `halt den Bericht über den Kessel` and
`schreib das Versprechen auf die Karte`; Toymaker accepts
`benutze die Ölkanne für die Leiter` and teaches the actual winding command.
Don't retain English object vocabulary that doubles as a German article:
e.g. `DIE` for a stamping tool or `DEN` for an animal's hideout.
Where possible, test the exact phrase the prose teaches, then test a short
variant and a wrong target.

Run `make test-german-walkthroughs`. The two translated children's drafts
covered here are Pocket Weather and Toymaker; Bell and Borrowed Tomorrows
do not yet have German story packages in this checkout.
