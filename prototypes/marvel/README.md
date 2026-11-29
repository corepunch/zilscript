# Two Marvel parser openings

These are small, independent ZILScript test adventures. They use the same
Zork parser and common ZIL files as the catalog books. They are not catalog
entries, and add no dice, character sheet, FASERIP rules, or shared subsystem.

Run with Lua 5.4 from the repository root:

| Opening | Play | Walkthrough |
| --- | --- | --- |
| **MH3: Murderworld!** | `lua5.4 main.lua --text prototypes.marvel.mh3.mh3` | [Real parser transcript](mh3/walkthrough.txt) |
| **MH7: The Last Resort** | `lua5.4 main.lua --text prototypes.marvel.mh7.mh7` | [Real parser transcript](mh7/walkthrough.txt) |

MH3 starts in one of Arcade's traps and ends when Reed gets beyond the
simulation. MH7 starts with a missing Iron Man and ends as Hawkeye identifies
the trail he needs to follow. Each has six rooms and alternate deterministic
approaches. The respective READMEs discuss what is adapted, and what is
deliberately left outside the prototype.

```sh
lua5.4 prototypes/marvel/mh3/test_walkthrough.lua
lua5.4 prototypes/marvel/mh7/test/test_opening.lua
```
