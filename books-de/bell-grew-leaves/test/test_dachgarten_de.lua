-- Visit the bridge district and execute its authored German choices.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
game:command("oben")
local route = {
	"bl.2.1.inspect", "bl.2.1.action", "bl.2.1.north",
	"bl.2.2.inspect", "bl.2.2.action", "bl.2.2.up",
	"bl.2.3.inspect", "bl.2.3.action", "bl.2.3.east",
	"bl.2.4.inspect", "bl.2.4.action", "bl.2.4.down",
	"bl.2.5.inspect", "bl.2.5.action", "bl.2.5.east",
	"bl.2.6.inspect", "bl.2.6.action", "bl.2.6.south",
	"bl.2.7.inspect", "bl.2.7.action", "bl.2.7.south",
	"bl.2.8.inspect", "bl.2.8.action", "bl.2.8.west",
	"bl.2.9.inspect", "bl.2.9.action", "bl.2.9.north",
	"bl.2.10.inspect", "bl.2.10.action", "bl.2.10.west",
	"bl.2.11.inspect", "bl.2.11.action",
}
local names = { "biegsame Rippe", "grüne Fliese", "schmaler Drehteller", "ausgefranste Quaste", "unglasierter Trog", "Übungsschiene", "schwergängiger Brausehahn", "Glasblende", "gestricktes Fangnetz", "silberne Rinne", "geflochtenes Zeichen" }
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
assert(game.env.BL_WOVEN_MARKER_DONE, "Dachsignal muss fertig sein")
print("ok - deutsche Dachgartenauswahlen und Signal")
