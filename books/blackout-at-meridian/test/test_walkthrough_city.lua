local Walk = require("tests.story_walk")
local City = require("books.blackout-at-meridian.test.city_walk")
local module = "books.blackout-at-meridian.blackout-at-meridian"

local observed = {}
local function mark(walk)
	observed[walk.env.HERE] = true
end

local function tracked(walk)
	return function(_, command)
		local output = walk:command(command)
		mark(walk)
		return output
	end
end

local function count(set)
	local n = 0
	for _ in pairs(set) do n = n + 1 end
	return n
end

for crew = 1, 2 do
	local walk = Walk.new(module, 97)
	local env = walk.env
	mark(walk)
	for _, command in ipairs({
		"take rescue strap", "tie strap to rails", "rescue passengers",
		"east", "examine console", "turn inspection lamp", "pull lever",
		"west", "down", "examine handover slate", "east", "look",
		"west", "up", "east", "south", "look", "north",
	}) do
		walk:command(command)
		mark(walk)
	end

	local run = tracked(walk)
	City.river(walk, crew, run)
	assert(env.MD_FERRY and env.MD_MANIFEST_READ)

	-- The compact edition keeps these connected character scenes as short
	-- detours off the quay and bay.
	run(walk, "south")
	run(walk, "west")
	run(walk, "east")
	run(walk, "south")
	run(walk, "north")
	run(walk, "east")

	if crew == 1 then
		City.clinic(walk, crew, run)
		City.market(walk, crew, run)
	else
		City.market(walk, crew, run)
		City.clinic(walk, crew, run)
	end
	assert(env.MD_CLINIC_REPORT and env.MD_MARKET_REPORT and env.MD_ROOFS)

	-- Reach the rehearsal from the bay, then return to the city route.
	run(walk, "north")
	run(walk, "east")
	run(walk, "north")
	run(walk, "south")
	run(walk, "west")
	run(walk, "south")

	City.heights(walk, run)
	assert(walk.finishes == 1 and not walk:running())
	assert(env.MD_LINK and env.MD_BUFFER and env.MD_TRANSFER and env.MD_CLEAR)
	assert(env.LOC(env.MD_DECKHAND) == env.MD_MARKET_ROOF)
end

assert(count(observed) == 27, string.format("visited %d of 27 retained rooms", count(observed)))
print("ok - both crew choices report both districts, restore power, and visit all 27 retained rooms")
