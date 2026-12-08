-- Main-puzzle choices must issue commands understood by the German parser.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
for _, id in ipairs({ "court.ring", "court.store", "store.tile", "wick.take", "store.court", "court.spring", "spring.spout", "spring.fill", "spring.soak", "spring.landing", "landing.open", "landing.spring", "spring.court", "court.fit", "court.ring" }) do
	local query = game.env.COMPANION_QUERY()
	local found
	for _, choice in ipairs(query.choices) do if choice.id == id then found = true end end
	assert(found, "Auswahl fehlt: " .. id)
	local choice = game.env.COMPANION_SELECT(id)
	assert(choice.ok, id)
	local output = game:command(choice.command)
	for _, problem in ipairs({ "Ich kenne dieses Wort", "Hier kannst du nichts", "Was möchtest du" }) do
		assert(not output:find(problem, 1, true), id .. ": " .. output)
	end
end
assert(not game:running() and game.output:find("DREI BLÄTTER FÜR JA", 1, true))
print("ok - deutsche Glocken-Hauptroute per Begleiter")
