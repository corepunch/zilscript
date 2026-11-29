# The Last Door of Battleworld

An unofficial family adventure inspired by *Secret Wars*. Pick
Spider-Man, Storm or Iron Man. When a voice orders Earth's heroes to fight,
there are people on this new planet who have other things to ask of you.

The adventure has 76 playable locations, plus the separate hero-selection room.
After the skiff rescue, follow the
passengers' names to the dispatch yard. You can send the rescue crew along the
ridge or down to the ferry. That decision changes whom you meet on the way to
shelter and which signal answers aboard the Worldship.

Three districts are optional: visit the shelter passages east of the Ridge
after fixing its shield, Chalk Court west of Zsaji, or the records deck up
from the Sound Gallery. Their puzzles change who answers you at the last
door. The old evacuation and ending routes still work on their own. A quieter optional
detour connects the dispatch yard to the village commons: a child on a short bench
has lost something he borrowed.

Reader saves restore by replaying your commands. Start a fresh binary VM
snapshot if you are updating the standalone engine from the older map.

## Start a family game

From the **lua-objc** checkout run `make battleworld`. The first screen offers three
heroes. Use the arrow keys and press Enter. When the menu shows numbers,
enter a number instead. One person can be the voice of the world while
the other decides what the hero tries. Swap jobs when you reach camp.

Read the room aloud, including the exits. If a child has an idea, let them
try it as a command, even if it isn't on the menu. Try `examine` with a
noun, `take` a loose object, or `put` one thing `in` another. A failed roll
leaves another way forward. There is time to go back and try things.

From the standalone **ZILScript** checkout, use Lua 5.4:

```sh
lua5.4 main.lua --companion books.last-door-of-battleworld.last-door-of-battleworld
```

Use `--text` for a typed-only game. Type `status` to check Health and Karma.

[Campaign scope and adaptation notes](LIMITS.md) contain spoilers.

![The Last Door of Battleworld](cover.jpg)

The family playtest’s black-and-white card and sheet portraits are details from the supplied TSR *Secret Wars* module (MHSP1): Spider-Man from printed page 16, Iron Man from roster page 4, and Storm from roster page 7.
