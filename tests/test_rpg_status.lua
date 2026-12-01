-- Exercise typed status through the real parser, not just the sheet renderer.
local Walk = require("tests.story_walk")

local function expect(walk, command, expected, absent)
	local output = assert(walk.game:resume(command))
	assert(output:find(expected, 1, true), command .. ": expected " .. expected .. "\n" .. output)
	if absent then
		assert(not output:find(absent, 1, true), command .. ": unexpectedly printed " .. absent .. "\n" .. output)
	end
	return output
end

do
	local walk = Walk.new("books.blackout-at-meridian.blackout-at-meridian", 97)
	local env, rolls, events = walk.env, 0, 0
	env.math.random = function() rolls = rolls + 1; return 1 end
	expect(walk, "STATUS", "The tram still hangs over the river.")
	assert(env.MOVES == 0 and rolls == 0 and not env.RPG_EXPORT_SHEET)
	walk:play({"take strap", "tie strap to rails", "rescue passengers"})
	assert(env.MOVES == 3 and rolls == 0 and env.SCORE == 5)
	env.ENABLE(env.QUEUE(function() events = events + 1 end, 1))
	for _, command in ipairs({"STATUS", "STAT", "STATS", "DIAGNOSE"}) do
		expect(walk, command, "The passengers are safe.", "Health")
	end
	expect(walk, "SCORE", "Score: 5 of 100 points", "Health")
	assert(env.MOVES == 3 and rolls == 0 and events == 0 and not env.ZIL_TRUE(env.CLOCK_WAIT))
	expect(walk, "east", "guard drone")
	assert(env.HERE == env.RELAY)
	assert(env.MOVES == 4 and rolls == 0 and events == 1, "status stole a real turn")
end

do
	local walk = Walk.new("books.the-water-that-answers.the-water-that-answers", 97)
	local env = walk.env
	expect(walk, "status", "Open a case file first.")
	expect(walk, "choose doctor", "Pumping station")
	expect(walk, "status", "Profile: Doctor", "Karma")
	expect(walk, "diagnose", "Doctor.", "Karma")
	expect(walk, "score", "Score: 0 of 50 points", "Karma")
	assert(env.MOVES == 0 and not env.ZIL_TRUE(env.CLOCK_WAIT))
	expect(walk, "east", "telephone")
	assert(env.MOVES == 1, "investigator SCORE must not stop the following turn")
end

print("Book status and scoring are free of turns, interrupts and dice")
