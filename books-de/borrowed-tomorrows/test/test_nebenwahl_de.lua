local walk = require("tests.story_walk").new("books-de.borrowed-tomorrows.borrowed-tomorrows", 97)
local e = walk.env
local function choose(id, expected)
	local selected = e.COMPANION_SELECT(id)
	assert(selected.ok, id .. ": " .. tostring(selected.error))
	local reply = walk:command(selected.command)
	assert(reply:match("%S"), id .. " produced no text")
	for _, refusal in ipairs({"Ich kenne dieses Wort", "Was meinst du:", "Diesen Satz habe ich nicht verstanden", "Hier kannst du nichts davon sehen"}) do
		assert(not reply:find(refusal, 1, true), id .. ": " .. reply)
	end
	if expected then assert(reply:find(expected, 1, true), id .. ": " .. reply) end
	return reply
end

local offer = e.COMPANION_QUERY()
assert(offer.ok and #offer.choices >= 3)
choose("hall.open", "Morgenblatt")
choose("hall.borrow", "Name in Gold")
assert(e.ON_LOAN)

walk:command("westen")
assert(e.HERE == e.BT_SCRIBES_STEP)
choose("bt.annex.1.3.inspect", "wackeln")
choose("bt.annex.ivo.sit", "Ahornschild")
assert(e.LOC(e.BT_OPEN_TAG) == e.BT_SCRIBES_STEP)

walk:play({"osten", "osten", "süden"})
assert(e.HERE == e.BT_TILE_LOCKER)
choose("bt.annex.2.4.take", "Genommen")
walk:command("osten")
choose("bt.annex.2.8.heat-done", "bleibt die Ablage auf beiden Seiten warm")
assert(e.BT_HEAT_DONE)
walk:command("süden")
choose("bt.annex.2.11.up", "Kupfertülle")
assert(e.HERE == e.BT_ROOF_OUTLET)
choose("bt.annex.3.11.down", "Brotblech steht")
assert(e.HERE == e.BT_BREAD_COURT)
print("Die Bibliothek der geliehenen Morgen: deutsche Begleiterwahl für Schreiberstufe, Gärfliese und Dachrunde")
