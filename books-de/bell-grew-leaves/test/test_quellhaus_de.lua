-- The spring's retained warming hut has a readable thermometer and a return.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
game:play({ "norden", "oben" })
assert(game.env.HERE == game.env.BL_WARMING_HUT)
for _, id in ipairs({ "bl.5.1.inspect", "bl.5.1.action" }) do
	local selected = game.env.COMPANION_SELECT(id)
	assert(selected.ok, id)
	local output = game:command(selected.command)
	assert(not output:find("Ich kenne dieses Wort", 1, true) and not output:find("Hier kannst du nichts", 1, true), id .. ": " .. output)
end
game:command("unten")
assert(game.env.HERE == game.env.SPRING, "warming hut leads back to Spring Walk")
print("ok - deutsche Wärmhütte thermometer and return")
