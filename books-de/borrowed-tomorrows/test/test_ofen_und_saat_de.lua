local walk = require("tests.story_walk").new("books-de.borrowed-tomorrows.borrowed-tomorrows", 97)
local e = walk.env
walk:play({
	"öffne den Schrank", "osten", "süden", "nimm Gärfliese", "osten",
	{"lege Gärfliese auf Topfuntersetzer", expect = "Rand erstreckt sich gleichmäßig"},
	{"untersuche Topfuntersetzer", expect = "Abgeriebene Stellen"}, "süden",
})
assert(e.BT_HEAT_DONE and e.HERE == e.BT_BREAD_COURT)
local roof = walk:command("oben")
assert(e.HERE == e.BT_ROOF_OUTLET, roof)
local spout = walk:command("untersuche Kupfertülle")
assert(spout:find("Halbmond in die untere Lippe", 1, true), spout)
walk:command("unten")
assert(e.HERE == e.BT_BREAD_COURT)
print("Die Bibliothek der geliehenen Morgen: gemeinsame Wärme öffnet den Dachauslauf und kehrt zurück")
