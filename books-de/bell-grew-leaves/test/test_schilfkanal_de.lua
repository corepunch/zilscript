-- Exercise both retained canal fixtures and their north/south return route.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
game:play({ "osten", "unten" })
assert(game.env.HERE == game.env.BL_DAMP_STORE_FOOT)
for _, id in ipairs({ "bl.3.1.inspect", "bl.3.1.action" }) do
	local selected = game.env.COMPANION_SELECT(id)
	assert(selected.ok, id)
	local output = game:command(selected.command)
	assert(not output:find("Ich kenne dieses Wort", 1, true) and not output:find("Hier kannst du nichts", 1, true), id .. ": " .. output)
end
game:command("norden")
assert(game.env.HERE == game.env.BL_SLEEVE_RACK)
for _, id in ipairs({ "bl.3.6.inspect", "bl.3.6.action" }) do
	local selected = game.env.COMPANION_SELECT(id)
	assert(selected.ok, id)
	local output = game:command(selected.command)
	assert(not output:find("Ich kenne dieses Wort", 1, true) and not output:find("Hier kannst du nichts", 1, true), id .. ": " .. output)
end
game:command("süden")
assert(game.env.HERE == game.env.BL_DAMP_STORE_FOOT)
print("ok - deutscher Feuchtlagerfuß und Hülsengestell mit Gegenweg")
