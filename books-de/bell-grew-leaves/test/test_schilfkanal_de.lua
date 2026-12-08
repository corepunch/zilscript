-- Visit the bridge district and execute its authored German choices.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
game:command("osten")
game:command("unten")
local route = {
	"bl.3.1.inspect", "bl.3.1.action", "bl.3.1.west",
	"bl.3.2.inspect", "bl.3.2.action", "bl.3.2.west",
	"bl.3.3.inspect", "bl.3.3.action", "bl.3.3.north",
	"bl.3.4.inspect", "bl.3.4.action", "bl.3.4.north",
	"bl.3.5.inspect", "bl.3.5.action", "bl.3.5.east",
	"bl.3.6.inspect", "bl.3.6.action", "bl.3.6.east",
	"bl.3.7.inspect", "bl.3.7.action", "bl.3.7.south",
	"bl.3.8.inspect", "bl.3.8.action", "bl.3.8.south",
	"bl.3.9.inspect", "bl.3.9.action", "bl.3.9.east",
	"bl.3.10.inspect", "bl.3.10.action", "bl.3.10.north",
	"bl.3.11.inspect", "bl.3.11.action",
}
local names = { "Stiefelkratzer", "abgerundete Tormarkierung", "Bretterregister", "kleines Senkblei", "Knochenspalter", "braune Bindung", "Blechbecken", "Schieferkontur", "Buchentritt", "gebogene Halterung", "Fersenriegel" }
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
assert(game.env.BL_HEEL_LATCH_DONE, "Bootssignal muss fertig sein")
print("ok - deutsche Schilfkanalauswahlen und Bootssignal")
