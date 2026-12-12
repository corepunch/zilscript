-- The compact German map retains the bakehouse's bread pusher.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
game:command("westen")
assert(game.env.HERE == game.env.BL_ASH_BAKEHOUSE)
for _, id in ipairs({ "bl.1.2.inspect", "bl.1.2.action" }) do
	local query = game.env.COMPANION_QUERY()
	local found = false
	for _, choice in ipairs(query.choices) do if choice.id == id then found = true end end
	assert(found, id)
	local selected = game.env.COMPANION_SELECT(id)
	assert(selected.ok, id)
	local output = game:command(selected.command)
	assert(not output:find("Ich kenne dieses Wort", 1, true) and not output:find("Hier kannst du nichts", 1, true), id .. ": " .. output)
end
local approach = game:command("westen")
assert(game.env.HERE == game.env.BL_KNEADING_ROOM and approach:find("Mutter wischt", 1, true), approach)
print("ok - deutsche Backstube-Auswahl und verbundene Knetstube")
