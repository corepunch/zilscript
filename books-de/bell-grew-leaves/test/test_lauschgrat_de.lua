-- Visit the bridge district and execute its authored German choices.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
game:command("norden")
game:command("osten")
game:command("oben")
local route = {
	"bl.6.1.inspect", "bl.6.1.action", "bl.6.1.west",
	"bl.6.2.inspect", "bl.6.2.action", "bl.6.2.up",
	"bl.6.3.inspect", "bl.6.3.action", "bl.6.3.east",
	"bl.6.4.inspect", "bl.6.4.action", "bl.6.4.north",
	"bl.6.5.inspect", "bl.6.5.action", "bl.6.5.up",
	"bl.6.6.inspect", "bl.6.6.action", "bl.6.6.east",
	"bl.6.7.inspect", "bl.6.7.action", "bl.6.7.south",
	"bl.6.8.inspect", "bl.6.8.action", "bl.6.8.down",
	"bl.6.9.inspect", "bl.6.9.action", "bl.6.9.west",
	"bl.6.10.inspect", "bl.6.10.action", "bl.6.10.south",
	"bl.6.11.inspect", "bl.6.11.action",
}
local names = { "Seilklemme", "Kupferklangplatte", "lose Handschlaufe", "Scharnierstift", "Horndrehpunkt", "geritztes Brett", "schwarze Dichtung", "Weidenblende", "Filzflicken", "rote Haube", "gerillter Lauschhalm" }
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
assert(game.env.BL_GROOVED_LISTENING_REED_DONE, "Lauschhalm muss fertig sein")
print("ok - deutsche Grat-Auswahlen und Lauschhalm")
