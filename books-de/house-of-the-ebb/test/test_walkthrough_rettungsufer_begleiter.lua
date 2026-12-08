local Walk = require("tests.story_walk")
local game = Walk.new("books-de.house-of-the-ebb.house-of-the-ebb")
for _, id in ipairs({ "ebb.annex.slip", "ebb.slip.1.act", "ebb.slip.1.west",
	"ebb.slip.2.act", "ebb.slip.2.west", "ebb.slip.3.south", "ebb.slip.4.east",
	"ebb.slip.5.east", "ebb.slip.6.up", "ebb.slip.7.north", "ebb.slip.8.act" }) do
	local query = game.env.COMPANION_QUERY()
	assert(query.ok, id)
	local found
	for _, card in ipairs(query.choices) do if card.id == id then found = true end end
	assert(found, "missing choice " .. id)
	local choice = game.env.COMPANION_SELECT(id)
	assert(choice.ok, id)
	local output = game:command(choice.command)
	if id == "ebb.slip.8.act" then assert(output:find("zweimal", 1, true), output) end
end
print("ok - Begleiter erreicht die Rettungsskizze")
