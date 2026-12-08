local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.borrowed-tomorrows.borrowed-tomorrows", 97)
local env = walk.env

walk:play({
	"öffne den Schrank", "nimm das Morgenblatt", "Westen",
	{ "stecke Morgenblatt in Namensgestell", expect = "passen nur dünne Schilder" },
	"Süden", { "Süden", expect = "ein kleines Rad" },
	{ "rede mit Ivo", expect = "der letzte Buchstabe" },
	{ "setz dich auf den Kinderhocker", expect = "auf die Stufe" },
	"nimm das Ahornschild",
	{ "gib Ahornschild zu Ivo", expect = "muss die nächste Person mich darum bitten" },
})
assert(env.LOC(env.BT_OPEN_TAG) == env.WINNER and env.LOC(env.LEAF) == env.WINNER)

walk:play({
	"Norden", "Norden", { "stecke Ahornschild in Namensgestell", expect = "Lass es so" },
	{ "rede mit Ivo", expect = "Das Holz muss ihn ja nicht kennen" },
})
assert(env.LOC(env.BT_OPEN_TAG) == env.BT_NAME_RACK and env.LOC(env.BT_IVO) == env.HERE)
local save = os.tmpname()
local ok, failure = pcall(function()
	assert(env.SAVE(save))
	walk:play({ { "nimm das Ahornschild", expect = "zurück zu seinen Buchstaben" } })
	assert(env.LOC(env.BT_OPEN_TAG) == env.WINNER and env.LOC(env.BT_IVO) == env.BT_SCRIBES_STEP)
	assert(env.RESTORE(save))
	assert(env.LOC(env.BT_OPEN_TAG) == env.BT_NAME_RACK and env.LOC(env.BT_IVO) == env.HERE)
end)
os.remove(save)
assert(ok, failure)

walk:play({
	"Westen", "Westen", "Süden",
	{ "drücke Blindstempel", expect = "kurz vor dem Papier" },
	"Norden", { "hebe Siegelrohling", expect = "Du hebst den Bügel" },
	"Süden", { "drücke Blindstempel", expect = "einen Kreis ohne Namen" },
	"Osten", "Osten", "Norden", "Osten", "Osten",
	"lege das Morgenblatt auf das Faltbrett", "Norden", "stecke das Morgenblatt in den Rahmen",
	{ "lies den Rahmen", expect = "für die nächste Hand" },
})
assert(env.BT_WITNESS_LIFT and env.BT_WITNESS_DONE and env.PUBLISHED_LOAN and walk.finishes == 1)
assert(walk.output:find("Ein neuer Kreis erscheint", 1, true))
print("Die Bibliothek der geliehenen Morgen: Ahornschild, Siegel und Speichern geprüft")
