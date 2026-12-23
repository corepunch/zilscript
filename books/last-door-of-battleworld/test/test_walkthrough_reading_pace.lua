local Walk = require("tests.story_walk")
local Evacuation = require("books.last-door-of-battleworld.test.evacuation_walk")

local cases = {
		choose = "choose spider-man", limit = 68, help = "cries for help", coil = "copper coil",
		lore = "Beyonder", magneto = "talk to magneto", wreck = "examine wreck", origin = "Galactus",
		take = "take coil", north = "north", ridgeBlock = "Kang's shots block the path to camp",
		repair = "put coil in relay", spanBlock = "boat blocks the bridge", handle = "pull handle",
		tags = "read tags", joke = "LEFT SOCK", doom = "talk to doctor doom", doomText = "nobody gets lost",
		door = "examine last door", home = "kitchen table",
		sign = "read sign", terms = "always obey me", lever = "turn lever", plans = "read plans",
		converterBlock = "Read Doom's plans first", returnPower = "send it back",
	}

local function includes(output, fragment)
	assert(output:find(fragment, 1, true), output)
end

local c = cases
for _, name in ipairs({ "storm", "spider-man", "ironman", "choose iron man", "choose spider man" }) do
	local game = Walk.new("books.last-door-of-battleworld.last-door-of-battleworld", 97)
	game:play({ { name, expect = c.coil }, { "storm", expect = "already chosen" } })
end
do
	local walk = Walk.new("books.last-door-of-battleworld.last-door-of-battleworld", 97)
	local env = walk.env
	local setup = walk.output
	local opening = walk:command(c.choose)
	local _, words = opening:gsub("%S+", "")
	assert(words <= c.limit, string.format("opening: %d words, limit %d", words, c.limit))
	includes(setup, "Pick your hero: Spider-Man, Storm or Iron Man.")
	includes(opening, c.help)
	includes(opening, c.coil)
	assert(not opening:find(c.lore, 1, true) and not opening:find(c.origin, 1, true))
	includes(walk:command(c.magneto), c.lore)
	includes(walk:command(c.wreck), c.origin)
	walk:play({c.take, c.north})
	includes(walk:command(c.north), c.ridgeBlock)
	assert(env.HERE == env.RIDGE)

	walk:play({c.repair, c.north, c.north})
	includes(walk:command(c.north), c.spanBlock)
	assert(env.HERE == env.SPAN)
	includes(walk:command("examine bridge"), "A small boat hangs below the broken bridge")
	walk:command(c.handle)
	assert(env.EVACUATED)
	includes(walk:command("examine bridge"), "The empty boat taps against the bridge")

	walk:command(c.north)
	includes(walk:command(c.tags), c.joke)
	Evacuation.readyVillage(walk, 1)
	walk:command(c.north)
	includes(walk:command(c.doom), c.doomText)
	local door = walk:command(c.door)
	includes(door, c.home)
	includes(door, "keeps the door from opening any farther")
	includes(walk:command("refuse doom"), "haven't read the terms yet")
	assert(not env.BW_OFFER_SEEN, "Doom's conversation is separate from his written offer")
	includes(walk:command(c.sign), c.terms)
	assert(env.BW_OFFER_SEEN and not env.BW_WON)
	local offerScore = env.SCORE
	walk:command("accept loom")
	assert(not env.BW_WON and walk:running())
	includes(walk:command("refuse doom"), "Home isn't a gift")
	includes(walk:command("refuse offer"), "already refused")
	assert(env.BW_OFFER_REFUSED and env.SCORE == offerScore)

	walk:play({c.north, c.north})
	includes(walk:command(c.lever), c.converterBlock)
	includes(walk:command(c.plans), c.returnPower)
	walk:command(c.lever)
	assert(env.BW_WON == 3 and not walk:running())
end

print("ok - Battleworld opening is at most half as long, with optional lore and actionable clues")
