-- Follow the retained practice-leaf track from the reed store.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
game:play({ "osten", "oben" })
assert(game.env.HERE == game.env.BL_PRACTICE_LEAF_RAIL)
for _, id in ipairs({ "bl.2.6.inspect", "bl.2.6.action" }) do
	local query = game.env.COMPANION_QUERY()
	local found = false
	for _, choice in ipairs(query.choices) do if choice.id == id then found = true end end
	assert(found, id)
	local selected = game.env.COMPANION_SELECT(id)
	assert(selected.ok, id)
	local output = game:command(selected.command)
	assert(not output:find("Ich kenne dieses Wort", 1, true) and not output:find("Hier kannst du nichts", 1, true), id .. ": " .. output)
end
game:command("osten")
assert(game.env.HERE == game.env.BL_WIND_SLOT, "the track's east exit reaches the wind slot")
print("ok - deutsche Übungsblattschiene and Windschlitz route")
