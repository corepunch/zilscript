local Walk = require("tests.story_walk")
local module = "books-de.last-broadcast.last-broadcast"
local menu, typed = Walk.new(module, 97), Walk.new(module, 97)
for _, command in ipairs({"norden", "westen", "westen", "norden"}) do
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
choose("canvas.act", "Bürofenster")
choose("canvas.north")
choose("query.act", "AM EMPFÄNGER")
choose("query.east")
choose("kettle.act", "Haarnadel")
choose("kettle.north")
choose("pad.act", "Operationsfaden")
choose("pad.east")
choose("wickets.act", "Tomas")
choose("wickets.south")
choose("wash.act", "Verbandsmaterial")
choose("wash.east")
choose("envelope.act", "Löschpapier")
choose("envelope.south")
choose("witnesslist.examine", "gesehen")
choose("witnesslist.act", "gesehen habe")
assert(menu.env.LX_SECOND_WITNESS and typed.env.LX_SECOND_WITNESS)
choose("witnesslist.act", "bereits notiert")
print("ok - German listener district preserves witness evidence and typed parity")
