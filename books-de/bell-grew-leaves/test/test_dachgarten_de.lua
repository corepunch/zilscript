-- The original tile clue and the compacted green shelf both remain playable.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
game:play({ "norden", "westen" })
assert(game.env.HERE == game.env.BL_GREEN_TILE_SHELF)
for _, id in ipairs({ "bl.2.2.inspect", "bl.2.2.action" }) do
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
assert(game.env.HERE == game.env.SPRING, "the shelf returns to Spring Walk")
print("ok - deutsche Fliesen-Auswahl und Rückweg zum Quellweg")
