-- German typed routes through both endings. Run from zilscript/.
local Walk = require("tests.story_walk")
local function play(ending, expected)
	local game = Walk.new("books-de.house-of-the-ebb.house-of-the-ebb")
	game:play({
		{ "norden", expect = "Kit" },
		"untersuche kit",
		"westen",
		{ "untersuche kinderbecher", expect = "K. R." },
		"osten", "osten",
		{ "lies zählblatt", expect = "Dritte" },
		"westen", "norden",
		{ "lies signalschild", expect = "Bremse" },
		"oben",
		{ "untersuche fenster", expect = "Scheibe" },
		{ "drehe die signallinse", expect = "geschlossen" },
		{ "öffne den seewärtigen fensterladen", expect = "Wind tritt" },
		{ "drehe die signallinse", expect = "leeren Liegeplatz" },
		"osten",
		{ ending, expect = expected },
	})
	assert(game.finishes == 1 and not game:running())
	assert(game.output:find("Punkten, nach", 1, true))
	assert(game.output:find("Zügen.", 1, true))
end
play("läute zeugenglocke", "ENDE: DAS UFER HÖRT ZU")
play("ziehe klöppelbremse", "ENDE: DAS LICHT BLEIBT")
print("ok - German House of the Ebb reaches both endings")
