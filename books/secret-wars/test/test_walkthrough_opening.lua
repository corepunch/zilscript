local Walk = require("tests.story_walk")
local root = "books.secret-wars."

local function contains(value, fragment)
	assert(value:find(fragment, 1, true), value)
end

local function pick(walk, id, command)
	local choices = assert(walk.game:resume("choices"))
	for _, card in ipairs(choices.choices) do
		if card.id == id then
			assert(card.command == command)
			local selected = walk.game:resume("choice-select:" .. id)
			assert(selected.ok and selected.command == command)
			return walk:command(selected.command)
		end
	end
	error("missing card " .. id)
end

for index, decision in ipairs({ "accept", "refuse" }) do
	local walk = Walk.new(root .. "secret-wars", 97)
	local env = walk.env
	contains(pick(walk, "sw.preset.iron", "choose iron man"), "Central Park")
	assert(env.HERE == env.HEROES_PLAIN and env.SW_DAY == 1 and env.SW_SHIFT == 1)
	assert(env.STAT(env.HERO, env.A_HEALTH) == 155)
	assert(env.STAT(env.HERO, env.A_KARMA) == 36)
	walk:play({ "look", "talk to magneto", "n", "s", "w", "w", "e", "e" })
	assert(env.SW_MAGNETO_ROUND == 0 and env.SW_SHIFT == 1)
	contains(pick(walk, "sw.magneto." .. decision, decision .. " magneto"), "as one of the heroes")
	assert(env.SW_MAGNETO_DECISION == index)
	walk:command("strike magneto")
	assert(env.SW_MAGNETO_ROUND == 0 and env.STAT(env.HERO, env.A_KARMA) == 36)
	walk:command("wait")
	assert(env.SW_MAGNETO_ROUND == 1 and env.INQ(env.SW_MAGNETO, env.HERE))
	contains(walk:command("wait"), "After the second round")
	assert(not env.INQ(env.SW_MAGNETO, env.HERE))
	local opening = walk:command("wait")
	contains(opening, "Iron Man's radar")
	contains(opening, "Kang and Doctor Octopus")
	assert(env.SW_FIRST_BLOOD_PENDING and env.SW_DAY == 1 and env.SW_SHIFT == 2)
	contains(walk:command("wait"), "without assigning an outcome")
	assert(env.SW_DAY == 1 and env.SW_SHIFT == 2)
end

print("ok - MHSP1 planetfall, both Magneto decisions, four compass directions, two rounds and First Blood boundary")
