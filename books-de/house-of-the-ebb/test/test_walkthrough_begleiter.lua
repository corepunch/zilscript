-- Drive both endings through the book's displayed companion choices.
local Walk = require("tests.story_walk")
local function play(finalId, ending)
	local game = Walk.new("books-de.house-of-the-ebb.house-of-the-ebb")
	local route = { "causeway.1", "hall.1", "hall.2", "kitchen.1", "kitchen.2",
		"hall.3", "office.1", "office.2", "hall.4", "stairs.1", "stairs.2",
		"lantern.3", "lantern.2", "lantern.3", "lantern.4", finalId }
	for _, id in ipairs(route) do
		local query = game.env.COMPANION_QUERY()
		assert(query.ok, id)
		local found
		for _, card in ipairs(query.choices) do if card.id == id then found = true end end
		assert(found, "missing choice " .. id)
		local choice = game.env.COMPANION_SELECT(id)
		assert(choice.ok, id)
		local output = game:command(choice.command)
		if id == finalId then assert(output:find(ending, 1, true), output) end
	end
	assert(game.finishes == 1 and not game:running())
end
play("gallery.2", "ENDE: DAS UFER HÖRT ZU")
play("gallery.3", "ENDE: DAS LICHT BLEIBT")
print("ok - Begleiter erreicht beide Enden")
