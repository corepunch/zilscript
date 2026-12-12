local Walk = require("tests.story_walk")
local story = "books.the-water-that-answers.the-water-that-answers"
local rooms = {
	PUMP_ROOM = { east = "PUMP_LANDING", south = "WT_SWITCH_BAY", item = "tape" },
	PUMP_LANDING = { west = "PUMP_ROOM", down = "WT_SURVEY_LANDING", up = "WT_SIGNAL_SHELTER", item = "telephone" },
	WT_SWITCH_BAY = { north = "PUMP_ROOM", south = "WT_METER_BANK", item = "wiring chart" },
	WT_METER_BANK = { north = "WT_SWITCH_BAY", east = "WT_FUSE_ROOM", item = "spare meter" },
	WT_FUSE_ROOM = { west = "WT_METER_BANK", east = "WT_COUNTER_RELAY", item = "bypass fuse" },
	WT_COUNTER_RELAY = { west = "WT_FUSE_ROOM", item = "numbered shunt" },
	WT_SURVEY_LANDING = { up = "PUMP_LANDING", east = "WT_MAP_CABINET", item = "raised plan" },
	WT_MAP_CABINET = { west = "WT_SURVEY_LANDING", east = "WT_WASHDOWN_RACK", item = "steel cabinet" },
	WT_WASHDOWN_RACK = { west = "WT_MAP_CABINET", east = "WT_SAMPLERS_NOOK", item = "name patch" },
	WT_SAMPLERS_NOOK = { west = "WT_WASHDOWN_RACK", item = "sampler knob" },
	WT_SIGNAL_SHELTER = { down = "PUMP_LANDING", west = "WT_FOG_LOOKOUT", south = "WT_RELAY_STAIR", item = "splintered bench" },
	WT_RELAY_STAIR = { north = "WT_SIGNAL_SHELTER", south = "WT_HAND_LATCH", item = "induction coil" },
	WT_HAND_LATCH = { north = "WT_RELAY_STAIR", item = "gate latch" },
	WT_FOG_LOOKOUT = { east = "WT_SIGNAL_SHELTER", south = "WT_DISPATCH_ALCOVE", item = "lookout shutter" },
	WT_DISPATCH_ALCOVE = { north = "WT_FOG_LOOKOUT", east = "WT_QUAY_TURN", item = "emergency horn" },
	WT_RETURN_VANE = { east = "WT_TALLY_PORCH", south = "WT_BYPASS_STAIR", item = "return vane" },
	WT_BYPASS_STAIR = { north = "WT_RETURN_VANE", item = "lead plate" },
	WT_TALLY_PORCH = { west = "WT_RETURN_VANE", south = "WT_QUAY_TURN", item = "dry rope" },
	WT_QUAY_TURN = { north = "WT_TALLY_PORCH", west = "WT_DISPATCH_ALCOVE", item = "Risa" },
}
local reverse = { north = "south", south = "north", east = "west", west = "east", up = "down", down = "up" }
local function new()
	local walk = Walk.new(story, 97)
	walk:command("choose doctor")
	assert(walk.env.HERE == walk.env.PUMP_ROOM)
	return walk
end
local function route(walk, destination)
	local origin
	for code in pairs(rooms) do if walk.env.HERE == walk.env[code] then origin = code; break end end
	assert(origin, "current room is outside the compact map")
	local queue, seen, index = {{origin, {}}}, {[origin] = true}, 1
	while index <= #queue do
		local code, path = table.unpack(queue[index])
		index = index + 1
		if code == destination then
			for _, direction in ipairs(path) do walk:command(direction) end
			assert(walk.env.HERE == walk.env[destination])
			return
		end
		for direction, nextCode in pairs(rooms[code]) do
			if direction ~= "item" and not seen[nextCode] then
				seen[nextCode] = true
				local nextPath = {table.unpack(path)}
				table.insert(nextPath, direction)
				table.insert(queue, {nextCode, nextPath})
			end
		end
	end
	error("unreachable retained room: " .. destination)
end

local walk = new()
local visited = 0
for code, exits in pairs(rooms) do
	route(walk, code)
	local look = walk:command("look")
	assert(not look:find("You can't go", 1, true), code .. ": " .. look)
	local examination = walk:command("examine " .. exits.item)
	assert(not examination:find("can't see", 1, true) and not examination:find("don't know the word", 1, true),
		code .. " close examination: " .. examination)
	for direction, destination in pairs(exits) do
		if direction ~= "item" then
			walk:command(direction)
			assert(walk.env.HERE == walk.env[destination], code .. " " .. direction)
			walk:command(reverse[direction])
			assert(walk.env.HERE == walk.env[code], destination .. " return " .. reverse[direction])
		end
	end
	visited = visited + 1
end
assert(visited == 19)
print("Water That Answers: all 19 retained rooms reached, examined and backtracked through live exits")

-- Keep the optional redirect puzzle alongside the compact map route.
local e = walk.env
route(walk, "WT_RETURN_VANE")
local turn = walk:command("turn return vane")
assert(turn:find("emergency procedure", 1, true), turn)
route(walk, "WT_BYPASS_STAIR")
local plate = walk:command("read lead plate")
assert(plate:find("three physical operations", 1, true), plate)
