local Walk = require("tests.story_walk")
local story = "books-de.museum-unsent-signals.museum-unsent-signals"

local function solve(ending, title, outcome)
	local walk = Walk.new(story, 97)
	local env = walk.env
	local function choose(suffix)
		local selected = env.COMPANION_SELECT("museum." .. suffix)
		assert(selected.ok, suffix .. ": " .. tostring(selected.error))
		local response = walk:command(selected.command)
		assert(not response:find("Ich kenne dieses Wort", 1, true), response)
		return response
	end
	for _, id in ipairs({ "plaque", "letters", "turn-lens", "take-spool", "letters-back", "booth", "load", "audition" }) do
		choose(id)
	end
	assert(env.SIGNAL_HEARD and env.COMPANION_SELECT("museum." .. ending).ok)
	choose("recover")
	assert(not env.SIGNAL_HEARD and not env.COMPANION_SELECT("museum." .. ending).ok)
	choose("load")
	assert(not env.COMPANION_SELECT("museum." .. ending).ok)
	choose("audition")
	local response = choose(ending)
	assert(response:find(title, 1, true) and env.MUSEUM_END == outcome, response)
	assert(walk.finishes == 1 and not walk:running())
end

solve("reply", "ENDE – PRIVATE ANTWORT", 1)
solve("memorial", "ENDE – EINE MINUTE FÜR DIE LEBENDEN", 2)
print("Das Museum der ungesendeten Signale: beide Enden per Begleiter geprüft")
