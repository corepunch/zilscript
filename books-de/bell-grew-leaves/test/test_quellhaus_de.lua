-- Visit the bridge district and execute its authored German choices.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
game:command("norden")
game:command("oben")
local route = {
	"bl.5.1.inspect", "bl.5.1.action", "bl.5.1.south",
	"bl.5.2.inspect", "bl.5.2.action", "bl.5.2.east",
	"bl.5.3.inspect", "bl.5.3.action", "bl.5.3.up",
	"bl.5.4.inspect", "bl.5.4.action", "bl.5.4.west",
	"bl.5.5.inspect", "bl.5.5.action", "bl.5.5.north",
	"bl.5.6.inspect", "bl.5.6.action", "bl.5.6.east",
	"bl.5.7.inspect", "bl.5.7.action", "bl.5.7.down",
	"bl.5.8.inspect", "bl.5.8.action", "bl.5.8.north",
	"bl.5.9.inspect", "bl.5.9.action", "bl.5.9.west",
	"bl.5.10.inspect", "bl.5.10.action", "bl.5.10.west",
	"bl.5.11.inspect", "bl.5.11.action",
}
local names = { "kleines Thermometer", "geriffeltes Rohr", "Tropfwanne", "Birkenschiene", "Zweiwegschraube", "Korkring", "Winkelstopfen", "gerillter Hebel", "brauner Schöpfbecher", "kleiner Siegelstempel", "letztes Ausgleichsventil" }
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
assert(game.env.BL_FINAL_BALANCE_VALVE_DONE, "Wasserverteilung muss fertig sein")
print("ok - deutsche Quellhausauswahlen und Wasserverteilung")
