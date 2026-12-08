local Walk = require("tests.story_walk")
local module = "books-de.last-broadcast.last-broadcast"
local menu, typed = Walk.new(module, 97), Walk.new(module, 97)
for _, command in ipairs({"norden", "osten", "osten", "süden", "osten"}) do
	assert(menu:command(command) == typed:command(command))
end
local function choose(id, expected)
	id = "last-broadcast.annex." .. id
	local query = menu.env.COMPANION_QUERY()
	assert(query.ok, query.error)
	local found
	for _, choice in ipairs(query.choices) do if choice.id == id then found = choice end end
	assert(found, "missing " .. id)
	local selected = menu.env.COMPANION_SELECT(id)
	assert(selected.ok, id)
	local actual, comparison = menu.game:resume(selected.command), typed.game:resume(selected.command)
	assert(actual == comparison, id .. " differs from typed: " .. actual)
	if expected then assert(actual:find(expected, 1, true), id .. ": " .. actual) end
	assert(menu.env.HERE == typed.env.HERE, id .. " changed rooms differently")
end
choose("chartroom.act", "Mercers Vater")
choose("chartroom.south")
choose("plain.act", "Markiere zuerst")
assert(not menu.env.LX_AUDITED)
choose("plain.east")
choose("enamel.act", "Fingernagelkratzer")
choose("enamel.east")
choose("form.act", "Kupfers")
choose("form.north")
choose("unionseal.examine", "Zahnrad")
choose("unionseal.act", "Wachs")
assert(menu.env.LX_MARKED_ACCOUNTS and typed.env.LX_MARKED_ACCOUNTS)
choose("unionseal.west")
choose("sack.act", "nicht unterschrieben")
choose("sack.north")
choose("deskapron.act", "Genossenschaft")
choose("deskapron.west")
choose("flapdoor.act", "Lohnbeleg")
choose("flapdoor.south")
choose("chartroom.south")
choose("plain.act", "Arbeit eines Mannes")
assert(menu.env.LX_AUDITED and typed.env.LX_AUDITED)
choose("plain.act", "Spalten")
print("ok - German wage district verifies marked copies and typed parity")
