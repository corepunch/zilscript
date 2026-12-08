local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.borrowed-tomorrows.borrowed-tomorrows", 97)
local env = walk.env

walk:play({
	"Unten", "Osten", "Osten", "nimm Gärfliese", "Süden", "Süden",
	{ "lies Wärmebuch", expect = "ruf den nächsten Bäcker herein" },
	"Westen", { "lege Gärfliese auf Topfuntersetzer", expect = "auf beiden Seiten warm" },
	{ "untersuche Topfuntersetzer", expect = "Gärfliese" },
})
assert(env.HERE == env.BT_COMMON_OVEN and env.BT_HEAT_DONE and not env.ON_LOAN)

walk:play({
	"Norden", "Westen", "Norden", "Oben", "Norden", "Norden", "Osten", "Süden",
	"Süden", "Westen", "Süden",
	{ "ziehe an Lamellenzug", expect = "Wasser hat noch keinen Weg hinaus" },
	"Norden", "Osten", "Norden", "Osten",
	{ "ziehe an Wachspfropfen", expect = "Das Wasser findet einen Weg wieder" },
	"Westen", "Süden", "Westen", "Süden",
	{ "ziehe an Lamellenzug", expect = "Wasser fließt durch beide Rinnen" },
	"Osten", { "untersuche Kupfertülle", expect = "kleinere Beet" },
	"Unten",
})
assert(env.BT_SEED_OPEN and env.BT_SEED_DONE and env.BT_HEAT_DONE)
assert(env.HERE == env.BT_BREAD_COURT and not env.PUBLISHED_LOAN)
print("Die Bibliothek der geliehenen Morgen: Ofenwärme und Saatrinnen geprüft")
