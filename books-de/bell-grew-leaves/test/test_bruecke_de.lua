-- Visit the bridge district and execute its authored German choices.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
game:command("unten")
local route = {
	"bl.1.1.inspect", "bl.1.1.action", "bl.1.1.north",
	"bl.1.2.inspect", "bl.1.2.action", "bl.1.2.north",
	"bl.1.3.inspect", "bl.1.3.action", "bl.1.3.east",
	"bl.1.4.inspect", "bl.1.4.action", "bl.1.4.south",
	"bl.1.5.inspect", "bl.1.5.action", "bl.1.5.east",
	"bl.1.6.inspect", "bl.1.6.action", "bl.1.6.south",
	"bl.1.7.inspect", "bl.1.7.action", "bl.1.7.west",
	"bl.1.8.inspect", "bl.1.8.action", "bl.1.8.south",
	"bl.1.9.inspect", "bl.1.9.action", "bl.1.9.west",
	"bl.1.10.inspect", "bl.1.10.action", "bl.1.10.north",
	"bl.1.11.inspect", "bl.1.11.action", "bl.1.11.east", "bl.1.1.east",
	"bl.1.5.action", "bl.1.5.west", "bl.1.1.west", "bl.1.11.action",
}
local names = { "Seilgriff", "Brotschieber", "Grenztafel", "Lampenschale", "Laternenhaube", "Spannleine", "Blende", "Messingring", "Filzauflage", "Rassel", "Fensterabdeckung" }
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
assert(game.env.BL_THREE_WINDOW_COVER_DONE, "Brückenbeleuchtung muss fertig sein")
print("ok - deutsche Brückenbezirksauswahlen und Beleuchtung")
