local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.house-of-the-ebb.house-of-the-ebb", 71)
local env = walk.env
walk:play({
	{ "schau dir Kit an", expect = "Ölzeug" },
	"Norden", "Nordosten", { "untersuche modell", expect = "ein Licht" },
	"nimm die Übungskarte", "Osten",
	"stecke die Übungskarte in die Sichthaube",
	{ "schau durch die Sichthaube", expect = "bleibt der ferne Punkt" },
	"drehe die Schwenkklappe", "Süden", "ziehe den Leinwandschirm", "Norden",
	{ "schau durch die Sichthaube", expect = "Gewebe" },
})
assert(env.EBB_SIGHT_SAW_NORMAL and not env.EBB_SIGHT_SAW_REFLECTION)
assert(env.EBB_SIGHT_INWARD and env.EBB_SIGHT_COVERED and env.LOC(env.EBB_SIGHT_CARD) == env.EBB_SIGHT_HOOD)

local saved = os.tmpname()
local success, failure = pcall(function()
	assert(env.SAVE(saved))
	walk:play({
		"Süden", "öffne den Leinwandschirm", "Norden",
		{ "schau durch die Sichthaube", expect = "gleitet es am Nadelloch vorbei" },
	})
	assert(env.EBB_SIGHT_SAW_REFLECTION and env.RESTORE(saved))
	assert(env.EBB_SIGHT_COVERED and env.EBB_SIGHT_INWARD and not env.EBB_SIGHT_SAW_REFLECTION)
end)
os.remove(saved)
assert(success, failure)
walk:play({
	{ "schau durch die Sichthaube", expect = "Gewebe" },
	"Süden", "öffne den Leinwandschirm", "Norden", "schau durch die Sichthaube",
	"nimm die Übungskarte", "Westen", "Südwesten",
	{ "zeige Kit die Übungskarte", expect = "Ich habe ihm einen Platz freigehalten" },
	{ "zeige Übungskarte zu Kit", expect = "Kit gibt die Karte zurück" },
})
assert(env.EBB_SIGHT_SHARED and env.EBB_SIGHT_SAW_REFLECTION)
print("Das Haus der Ebbe: Licht und Spiegelbild im Sichtkasten geprüft")
