local Walk = require("tests.story_walk")
local root = "books.secret-wars."

local function contains(value, fragment)
	assert(value:find(fragment, 1, true), value)
end

local walk = Walk.new(root .. "call-start", 97)
local env = walk.env
local rolls = 0
env.ROLL = function() rolls = rolls + 1; return 100 end
local opening = walk:command("choose storm")
contains(opening, "Day 1, Night")
contains(opening, "Galactus has risen")
assert(env.HERE == env.HB_MONITOR and rolls == 0)
contains(walk:command("examine monitor"), "stands motionless")
walk:play({ "e", "e", "n" })
contains(walk.output, "stands motionless")
walk:play({ "s", "w", "w" })
contains(walk:command("wait"), "Day 2, Morning")
assert(env.SW_DAY == 2 and env.SW_SHIFT == 1 and rolls == 1)
assert(env.SW_TEMPEST_ACTIVE and not env.SW_FIRST_BLOOD_PENDING)
for _, shift in ipairs({ "Afternoon", "Evening", "Night" }) do
	contains(walk:command("wait"), shift)
end
assert(rolls == 4)
contains(walk:command("wait"), "Sneak Attack")
assert(env.SW_DAY == 3 and env.SW_SHIFT == 1 and rolls == 4 and not env.SW_TEMPEST_ACTIVE)
contains(walk:command("wait"), "requires duty assignments")
assert(env.SW_DAY == 3 and env.SW_SHIFT == 1)

local tempest = Walk.new(root .. "tempest-start", 97)
tempest.env.ROLL = function() return 100 end
contains(tempest:command("choose thor"), "Day 2, Morning")
assert(tempest.env.HERE == tempest.env.HB_MONITOR and tempest.env.SW_TEMPEST_ACTIVE)
-- The repair is begun in one shift and survives a snapshot at that boundary.
local repair = Walk.new(root .. "tempest-start", 97)
local repairs = repair.env
local dice = { 30, 1 }
repairs.ROLL = function() return table.remove(dice, 1) or 100 end
repairs.SYSTEM_ROLL = function(_, attr) assert(attr == repairs.A_REASON); return 100 end
repair:command("choose iron man")
assert(repairs.SW_TEMPEST_MONITOR_DOWN)
contains(repair:command("repair monitor"), "takes one shift")
assert(repairs.SW_TEMPEST_REPAIR_DUE)
local file = os.tmpname()
local ok, err = pcall(function()
	assert(repairs.SAVE(file))
	contains(repair:command("wait"), "equipment works again")
	assert(not repairs.SW_TEMPEST_MONITOR_DOWN)
	assert(repairs.RESTORE(file))
	assert(repairs.SW_TEMPEST_MONITOR_DOWN and repairs.SW_TEMPEST_REPAIR_DUE)
	assert(repairs.SW_DAY == 2 and repairs.SW_SHIFT == 1 and repairs.HERE == repairs.HB_MONITOR)
	contains(repair:command("wait"), "equipment works again")
	assert(not repairs.SW_TEMPEST_MONITOR_DOWN and repairs.SW_SHIFT == 2)
end)
os.remove(file)
assert(ok, err)
print("ok - canonical test entry points, four source shifts, and a pending monitor repair across save/restore")
