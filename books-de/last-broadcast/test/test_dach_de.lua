local Walk = require("tests.story_walk")
local module = "books-de.last-broadcast.last-broadcast"
local menu, typed = Walk.new(module, 97), Walk.new(module, 97)
for _, command in ipairs({"norden", "westen", "westen", "oben", "norden"}) do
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
choose("walkfast.act", "dämpft")
choose("walkfast.east")
choose("icechute.act", "neun")
choose("icechute.north")
choose("lattice.act", "anderen Quelle")
choose("lattice.east")
choose("condor.act", "klickt")
choose("condor.south")
choose("lever.act", "Lichtblitz")
choose("lever.east")
choose("rainrail.act", "Stiefel")
choose("rainrail.south")
choose("riser.examine", "nicht den Mordgang")
choose("riser.act", "Treppe verbindet")
assert(menu.env.LX_RISER_OPEN and typed.env.LX_RISER_OPEN)
choose("riser.east")
choose("witnesslist.act", "gesehen habe")
choose("witnesslist.west")
choose("riser.west")
choose("soak.act", "Abfalltreppe")
print("ok - German roof route opens listener access and matches typed play")
