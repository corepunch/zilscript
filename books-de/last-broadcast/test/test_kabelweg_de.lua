local Walk = require("tests.story_walk")
local module = "books-de.last-broadcast.last-broadcast"
local menu, typed = Walk.new(module, 97), Walk.new(module, 97)
for _, command in ipairs({"norden", "osten", "osten", "süden", "unten", "osten"}) do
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
choose("sump.examine", "Belastungsgrenze")
choose("sump.act", "9:23")
choose("sump.east")
choose("plaster.examine", "Splitter")
choose("plaster.act", "rotem Lack")
choose("plaster.north")
choose("loop.act", "Hüfthöhe")
choose("loop.west")
choose("splice.act", "Vorhängeschloss")
choose("splice.north")
choose("rack.act", "blaue Fasern")
choose("rack.east")
choose("wallcode.act", "Treppe")
choose("wallcode.north")
choose("rollup.examine", "gelbe Kopie")
choose("rollup.act", "Kürzel M")
choose("rollup.west")
choose("returnkey.examine", "Prüfgerät")
choose("returnkey.act", "Klick")
assert(menu.env.LX_SERVICE_CUT and typed.env.LX_SERVICE_CUT)
choose("returnkey.west")
print("ok - German cable route and switch agree with typed play")
