-- Drive both endings through the retained German main-story choices.
local Walk = require("tests.story_walk")
local function play(ending)
	local game = Walk.new("books-de.pocket-weather.pocket-weather")
	local route = {
		"main.card", "main.dispatch.archive", "main.box", "main.report", "main.archive.post",
		"main.dispatch.kitchen", "main.spoon", "main.steam", "main.read", "main.kitchen.laundry",
		"main.apron", "main.button", "main.ribbon", "main.laundry.rookery", "main.trade",
		"main.rookery.vane", "main.wind", "main.vane.terrace", "main.terrace.garden", "main.gutter",
		"main.garden.terrace", "main.terrace.arch", "main.chime", "main.arch.hollow", "main.listen",
		"main.show", "main.pause", "main.promise", "main.hollow.arch", "main.arch.terrace",
		"main.write", "main.terrace.post", "main.approve", "main.dispatch.broadcast", "main.publish",
		"main.broadcast.post", "main.dispatch.terrace", ending,
	}
	for _, id in ipairs(route) do
		local query = game.env.COMPANION_QUERY()
		assert(query.ok, id .. ": " .. tostring(query.error))
		local found
		for _, card in ipairs(query.choices) do if card.id == id then found = true end end
		assert(found, "missing choice " .. id)
		local choice = game.env.COMPANION_SELECT(id)
		assert(choice.ok, id)
		local output = game:command(choice.command)
		for _, problem in ipairs({ "Ich kenne dieses Wort", "Hier kannst du nichts", "Was möchtest du" }) do
			assert(not output:find(problem, 1, true), id .. ": " .. output)
		end
	end
	assert(game.finishes == 1 and not game:running())
	assert(game.output:find("ENDE – EINE VORHERSAGE", 1, true), game.output)
end
play("main.drizzle")
play("main.shower")
print("ok - beide Wetterenden durch deutsche Hauptauswahlmöglichkeiten")
