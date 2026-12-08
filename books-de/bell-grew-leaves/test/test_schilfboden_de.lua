-- Visit the bridge district and execute its authored German choices.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
game:command("osten")
game:command("oben")
local route = {
	"bl.4.1.inspect", "bl.4.1.action", "bl.4.1.east",
	"bl.4.2.inspect", "bl.4.2.action", "bl.4.2.north",
	"bl.4.3.inspect", "bl.4.3.action", "bl.4.3.east",
	"bl.4.4.inspect", "bl.4.4.action", "bl.4.4.up",
	"bl.4.5.inspect", "bl.4.5.action", "bl.4.5.west",
	"bl.4.6.inspect", "bl.4.6.action", "bl.4.6.west",
	"bl.4.7.inspect", "bl.4.7.action", "bl.4.7.down",
	"bl.4.8.inspect", "bl.4.8.action", "bl.4.8.south",
	"bl.4.9.inspect", "bl.4.9.action", "bl.4.9.west",
	"bl.4.10.inspect", "bl.4.10.action", "bl.4.10.up",
	"bl.4.11.inspect", "bl.4.11.action",
}
local names = { "geschlitzte Luke", "Wollbindung", "taubengraues Schild", "flacher Winkelpflock", "gerilltes Rippenbett", "genähter Blasebalg", "Saumgewicht", "gekerbter Schilfkamm", "loses Weberschiffchen", "dreizinkiger Rechen", "weiches Gestell" }
for _, id in ipairs(route) do
	local query = game.env.COMPANION_QUERY()
	local found
	for _, choice in ipairs(query.choices) do if choice.id == id then found = true end end
	assert(found, "Auswahl fehlt: " .. id)
	local index = id:match("%.(%d+)%.inspect$")
	if index then
		local output = game:command("untersuche " .. names[tonumber(index)])
		for _, problem in ipairs({ "Ich kenne dieses Wort", "Hier kannst du nichts", "Was möchtest du", "nicht sehen", "Welch" }) do
			assert(not output:find(problem, 1, true), id .. " voller Name: " .. output)
		end
	end
	local selected = game.env.COMPANION_SELECT(id)
	assert(selected.ok, id)
	local output = game:command(selected.command)
	for _, problem in ipairs({ "Ich kenne dieses Wort", "Hier kannst du nichts", "Was möchtest du", "nicht sehen" }) do
		assert(not output:find(problem, 1, true), id .. ": " .. output)
	end
end
assert(game.env.BL_SOFT_ARMATURE_DONE, "Schutzbogen muss fertig sein")
print("ok - deutsche Schilfbodenauswahlen und Schutzbogen")
