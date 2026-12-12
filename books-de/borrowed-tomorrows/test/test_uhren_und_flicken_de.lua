local walk = require("tests.story_walk").new("books-de.borrowed-tomorrows.borrowed-tomorrows", 97)
local e = walk.env
local function sees(command, phrase)
	local reply = walk:command(command)
	assert(reply:find(phrase, 1, true), command .. ": " .. reply)
end

walk:play({"osten", "osten"})
assert(e.HERE == e.BT_SECOND_FLOOR)
sees("untersuche Sekundenpendel", "jeder Fuß")
sees("drücke Sekundenpendel", "Kreidelinie bleibt an der Wand")
walk:play({"süden"})
sees("klopfe an Holztrommel", "lange genug in der Luft")
walk:play({"norden", "osten", "nimm Leinenband", "osten"})
assert(e.HERE == e.BT_CABINET_LEDGE)
sees("lies Flickliste", "Ein Blatt geflickt")
local gated = walk:command("hinauf")
assert(e.HERE == e.BT_CABINET_LEDGE and gated:find("erst geflickt sein", 1, true), gated)
print("Die Bibliothek der geliehenen Morgen: Zeitpendel, Trommel und Flickliste an den erhaltenen Räumen")
