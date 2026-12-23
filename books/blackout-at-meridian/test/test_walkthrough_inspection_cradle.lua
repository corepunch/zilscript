local Walk = require("tests.story_walk")
local module = "books.blackout-at-meridian.blackout-at-meridian"

local function reachCradle()
	local walk = Walk.new(module, 97)
	walk:play({
		"take rescue strap", "tie strap to rails", "rescue passengers", "east",
		"turn inspection lamp", "pull lever", "south",
	})
	assert(walk.env.HERE == walk.env.MD_INSPECTION_CRADLE)
	return walk
end

local walk = reachCradle()
local env = walk.env
walk:play({
	{"examine pin", expect = "small brass retaining pin"},
	{"examine keeper", expect = "SECURE BEFORE MOVING"},
	"take tube", {"put tube in keeper", expect = "need a pin"}, "put tube in cup",
	"take pin", {"put pin in keeper", expect = "both holes"},
	{"pull travel handle", expect = "Fingers in, please"},
})
assert(env.MD_CAGE_PHASE == 1 and not env.MD_CAGE_LOW and not env.MD_CAGE_HIGH)

local file = os.tmpname()
local ok, failure = pcall(function()
	assert(env.SAVE(file))
	walk:play({
		{"take pin", expect = "keeper's lugs"},
		{"wait", expect = "drops toward the net"},
		{"wait", expect = "upper sill is level now"},
	})
	assert(env.MD_CAGE_HIGH and env.LOC(env.MD_CHALK_TUBE) == env.MD_HOIST_NET)
	assert(env.RESTORE(file) and env.MD_CAGE_PHASE == 1)
	walk:play({{"wait", expect = "tube stays put"}, {"wait", expect = "upper sill is level now"}})
	assert(env.MD_CAGE_HIGH and env.LOC(env.MD_CHALK_TUBE) == env.MD_TOOL_CUP)
	walk:command("take tube")
	assert(env.LOC(env.MD_CHALK_TUBE) == env.WINNER)
	walk:command("pull travel handle")
	walk:command("wait")
	walk:command("wait")
	assert(env.MD_CAGE_LOW and not env.MD_CAGE_HIGH and env.MD_CAGE_PHASE == 0)
end)
os.remove(file)
assert(ok, failure)

-- Without the pin, the moving cradle drops its tube into the catching net.
walk = reachCradle()
env = walk.env
walk:play({{"pull travel handle", expect = "Fingers in, please"}, "wait"})
assert(env.LOC(env.MD_CHALK_TUBE) == env.MD_HOIST_NET)
walk:play({{"examine safety net", expect = "chalk tube is tangled"}, "take tube"})
assert(env.LOC(env.MD_CHALK_TUBE) == env.WINNER)
print("ok - cradle movement persists across restore, pins its cargo, and catches an unsecured tube")
