-- The compact leaf route keeps a catch net, not the removed ridge district.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
game:play({ "osten", "oben", "westen" })
assert(game.env.HERE == game.env.BL_LEAF_CATCHER)
for _, id in ipairs({ "bl.2.9.inspect", "bl.2.9.action" }) do
	local selected = game.env.COMPANION_SELECT(id)
	assert(selected.ok, id)
	local output = game:command(selected.command)
	assert(not output:find("Ich kenne dieses Wort", 1, true) and not output:find("Hier kannst du nichts", 1, true), id .. ": " .. output)
end
game:command("unten")
assert(game.env.HERE == game.env.BL_KNITTER_STEP)
game:command("oben")
assert(game.env.HERE == game.env.BL_LEAF_CATCHER)
print("ok - deutscher Blattfänger und Rückweg zur Strickerstufe")
