local Walk = require("tests.story_walk")
local Evacuation = require("books.last-door-of-battleworld.test.evacuation_walk")

local visited = {}
local opening = {
	"choose storm", "take coil", "north", "put coil in relay", "north", "north", "pull winch", "north",
}

local function fresh()
	return Walk.new("books.last-door-of-battleworld.last-door-of-battleworld", 97)
end

local function record(walk, command, run)
	local output = run(walk, command)
	if walk.env.HERE ~= walk.env.SETUP_DESK then visited[walk:room()] = true end
	return output
end

local function choose(walk, command)
	return record(walk, command, Evacuation.choose)
end

local function typeCommand(walk, command)
	return record(walk, command, walk.command)
end

local function includes(output, expected)
	assert(output:find(expected, 1, true), output)
end

do
	local walk = fresh()
	for _, command in ipairs(opening) do choose(walk, command) end
	Evacuation.readyVillage(walk, 1, choose)
	choose(walk, "north")
	choose(walk, "read offer")
	choose(walk, "refuse offer")
	choose(walk, "north")
	choose(walk, "open prism")
	Evacuation.readyShip(walk, choose)
	choose(walk, "read plans")
	local ending = choose(walk, "turn lever")
	includes(ending, "ridge walkers go through in pairs")
	includes(ending, "THE END: THE LAST DOOR STAYS OPEN")
	assert(walk.env.BW_WON == 3 and walk.finishes == 1)
end

do
	local walk = fresh()
	for _, command in ipairs(opening) do typeCommand(walk, command) end
	walk:play({ "examine mirror", "turn mirror", "north" })
	includes(walk:command("use loom"), "Opening the door now would scatter the families")
	assert(not walk.env.BW_WON and walk:running())
	walk:play({ "south", "up" })
	includes(walk:command("open receiving gate"), "accounted for")
	walk:command("down")

	Evacuation.dispatch(walk, 1, function(game, command)
		if command ~= "turn waterwheel" then typeCommand(game, command) end
	end)
	Evacuation.muster(walk, 1, typeCommand)
	assert(not walk.env.BW_EVAC_ROUTE)

	-- Change the signal after muster. The old list cannot clear the new route.
	walk:play({ "down", "south", "south", "up", "pull canal lever", "down", "north", "north", "up" })
	assert(walk.env.BW_SIGNAL_ROUTE == 2 and walk.env.BW_MUSTER_ROUTE == 1)
	includes(walk:command("open receiving gate"), "muster roll are for a different route")
	assert(not walk.env.BW_EVAC_ROUTE and not walk.env.FSETQ(walk.env.BWX_RECEIVING_GATE, walk.env.OPENBIT))
	walk:play({ "down", "west", "north" })
	includes(walk:command("north"), "Mill Walk is empty. No crew has been sent this way.")
	typeCommand(walk, "east")
	includes(walk:command("pull ferry chain"), "ferry digs into the mud")
	assert(not walk.env.BW_FERRY_SET)
	walk:play({
		"west", "south", "east", "east", "north", "north", "turn waterwheel",
		"south", "south", "west", "west", "north", "east",
	})
	includes(typeCommand(walk, "pull ferry chain"), "grandfather sits down")
	walk:play({ "north", "north", "north", "read muster roll", "east" })
	includes(walk:command("open receiving gate"), "calling him captain")
	includes(walk:command("close receiving gate"), "A catch holds it open")
	assert(walk.env.BW_EVAC_ROUTE == 2)

	walk:play({ "down", "south", "south", "up" })
	includes(walk:command("pull ridge lever"), "already on the route they agreed to")
	walk:play({ "down", "north", "north", "north", "north" })
	local function canalStep(game, command)
		local output = typeCommand(game, command)
		if command == "listen to echo grille" then includes(output, "Two deliberate knocks") end
		if command == "turn return dial" then includes(output, "live canal line") end
	end
	Evacuation.readyShip(walk, canalStep)
	walk:command("read plans")
	includes(walk:command("turn lever"), "ferry crew comes through together")
	assert(walk.env.BW_WON == 3 and walk.finishes == 1)
end

local rooms = 0
for _ in pairs(visited) do rooms = rooms + 1 end
assert(rooms == 32, "Evacuation routes visit " .. rooms .. " of 32 playable rooms")
print("ok - Battleworld visits 32 rooms across both rescue routes, including a choice-only victory")
