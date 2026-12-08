-- Check each optional room's German hint against its actual parser vocabulary.
-- Completed prerequisite flags expose the actionable branch of gated hints.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.house-of-the-ebb.house-of-the-ebb")
local env = game.env
local groups = { "SLIP", "FARE", "KEEP", "AID", "WIRE", "PUMP", "WITNESS" }
for _, group in ipairs(groups) do
	for n = 1, 9 do env[("EBB_%s_%d_USED"):format(group, n)] = true end
end
for _, group in ipairs(groups) do
	for n = 1, 9 do
		local room = ("EBB_%s_%d"):format(group, n)
		env.HERE = assert(env[room], room)
		env.LIT = true
		env.MOVE(env.WINNER, env.HERE)
		local hint = game:command("hinweis")
		local command = assert(hint:match("Versuche: ([^.]+)%."), room .. ": " .. hint)
		local response = game:command(command)
		assert(not response:find("Ich kenne dieses Wort", 1, true), room .. ": " .. response)
		assert(not response:find("Hier kannst du nichts", 1, true), room .. ": " .. response)
	end
end
for _, check in ipairs({
	{ "EBB_SLIP_4", "untersuche weißen pflock", "Pflöcke" },
	{ "EBB_SLIP_5", "untersuche gespleißtes tau", "gespleißt" },
	{ "EBB_WIRE_1", "untersuche blechmundstück", "Sprechrohr" },
}) do
	env.HERE = assert(env[check[1]])
	env.MOVE(env.WINNER, env.HERE)
	assert(game:command(check[2]):find(check[3], 1, true), check[2])
end
print("ok - 63 deutsche Nebenweg-Hinweise und ausgeschriebene Namen werden verstanden")
