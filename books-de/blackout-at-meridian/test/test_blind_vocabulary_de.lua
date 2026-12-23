local walk = require("tests.story_walk").new("books-de.blackout-at-meridian.blackout-at-meridian", 97)
local env = walk.env
walk:play({
	"nimm den Gurt", { "öffne Tür", expect = "schwingt" },
	{ "setze den Gurt ein", expect = "festen Halt" },
	{ "führe die Fahrgäste ins Netz", expect = "schwingt zu wild" },
	{ "lege Gurt an Kabel", expect = "rutscht ab" },
})
assert(env.LOC(env.MD_RESCUE_STRAP) == env.WINNER and not env.RESCUED)
walk:play({
	{ "lege Gurt an Geländer", expect = "Wagen steht still" },
	{ "hake den Gurt an die Haltestange", expect = "Der Gurt hält" },
	{ "zieh den Jungen raus", expect = "ins Netz" },
	{ "zieh den Jungen heraus", expect = "bereits in Sicherheit" },
})
assert(env.RESCUED and env.SCORE == 5)
walk:play({
	"o", { "leuchte die Drohne an", expect = "Lichtstrahl" },
	{ "lenke das Licht ab", expect = "Hebel ist frei" }, "zieh den Hebel", "w", "w",
	{ "gehe zum Anleger", expect = "schon am Anleger" }, "s",
	{ "nimm Kette", expect = "verankert" },
	{ "nimm Kette vom Poller", expect = "verankert" }, "n",
	{ "untersuche Lesesaal", expect = "Gezeitentafel" },
})
assert(env.LOC(env.MD_X_CHAIN) == env.MD_X_TIDE_ARCADE and not env.MD_X_RIVER_READY)

local zeigen = require("tests.story_walk").new("books-de.blackout-at-meridian.blackout-at-meridian", 97)
zeigen:play({
    "nimm den Rettungsgurt",
    { "zeige der Chefin den Rettungsgurt", expect = "Je einen Haken daran" },
    { "erzähle dem Jungen vom Netz", expect = "Kommst du uns holen?" },
})

print("ok - Meridian: Gurt, Fahrgäste, Anleger und Lesesaal")
