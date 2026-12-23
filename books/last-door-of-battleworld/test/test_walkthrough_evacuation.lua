-- The compact evacuation uses the passenger board, two route levers, family
-- matching, food, muster, and the receiving gate, all through live choices.
local Walk = require("tests.story_walk")
local Evacuation = require("books.last-door-of-battleworld.test.evacuation_walk")
local walk = Walk.new("books.last-door-of-battleworld.last-door-of-battleworld", 97)
local function choose(command)
	local output = Evacuation.choose(walk, command)
	assert(type(output) == "string" and output:find("%S"), command)
	return output
end
local function select(_, command) return choose(command) end

-- A player can feed the families before discovering the signal flags.
local late = Walk.new("books.last-door-of-battleworld.last-door-of-battleworld", 97)
late:play({
    "storm", "take coil", "north", "put coil in relay",
    { "north", expect = "guards the gatehouse steps" },
    { "climb steps", expect = "Read the passenger board" },
    "north", "pull winch", "north", "east", "north",
    { "use board", expect = "above the schoolyard" },
    "south", "west", "west", "north", "use board", "north", "pull grain scoop",
    "north", "open ration chest", "north", { "examine roll", expect = "gatehouse steps" },
    "east", { "open gate", expect = "bridge south of the market" },
    "down", "south", { "south", expect = "steps up to the gatehouse are open" },
    { "examine gatehouse", expect = "lever handles" }, "climb steps",
})
assert(late.env.HERE == late.env.BWX_GATEHOUSE and not late.env.BW_EVAC_ROUTE)
late:play({ "pull canal lever", "down", "north", "north", "up", "west",
    "read muster roll", "east", { "open gate", expect = "ferry crew" } })
assert(late.env.BW_EVAC_ROUTE == 2)

walk:play({ "choose storm", "take coil", "north", "put coil in relay", "north", "north", "pull winch", "north" })
assert(walk.env.HERE == walk.env.MARKET)
walk:play({ "south", "south" })
local locked = walk:command("up")
assert(locked:find("Read the passenger board", 1, true) and walk.env.HERE == walk.env.CAMP, locked)
walk:play({ "north", "north" })
Evacuation.dispatch(walk, 1, select)
Evacuation.muster(walk, 1, select)
assert(walk.env.HERE == walk.env.BWX_RECEIVING_HOUSE and walk.env.BW_MUSTER_ROUTE == 1)

-- A new signal cannot reuse a muster roll from the previous route.
walk:command("down")
walk:play({ "south", "south", "up" })
assert(walk.env.HERE == walk.env.BWX_GATEHOUSE)
choose("pull canal lever")
choose("down")
walk:play({ "north", "north", "up" })
local mismatch = walk:command("open receiving gate")
assert(mismatch:find("different route", 1, true), mismatch)
assert(not walk.env.BW_EVAC_ROUTE)

-- Rechecking the family roll for the signaled route unlocks the gate.
walk:command("down")
Evacuation.muster(walk, 2, select)
local ready = walk:command("open receiving gate")
assert(ready:find("ferry crew brings its passengers", 1, true), ready)
assert(walk.env.BW_EVAC_ROUTE == 2)
walk:command("down")
walk:command("north")
choose("read offer")
choose("refuse offer")
choose("north")
choose("open prism")
choose("north")
choose("read plans")
local ending = choose("turn lever")
assert(ending:find("ferry crew comes through together", 1, true), ending)
assert(ending:find("THE END: THE LAST DOOR STAYS OPEN", 1, true), ending)
assert(walk.env.BW_WON == 3 and walk.finishes == 1)
print("ok - Battleworld evacuation route changes require a matching muster before the ending")
