local Walk = require("tests.story_walk")

local words = {
		choose = "choose storm", examine = "examine marvel", north = "north", rescue = "focus skiff",
		reassurance = "The rope is holding for now",
	}

do
	local walk = Walk.new("books.last-door-of-battleworld.last-door-of-battleworld", 97)
	local env = walk.env
	walk.game:resume(words.choose)
	assert(env.RPG_PRESET_INDEX == 2)
	env.MOVE(env.WINNER, env.CAMP)
	env.HERE = env.CAMP
	local advice = walk.game:resume(words.examine)
	assert(advice:find(words.reassurance, 1, true), advice)

	walk.game:resume(words.north)
	assert(env.HERE == env.SPAN)
	local result = walk.game:resume(words.rescue)
	assert(env.EVACUATED, "rescue always succeeds")
end

print("ok - Battleworld rescue advice and direct rescue")
