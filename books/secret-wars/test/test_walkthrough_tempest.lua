local Walk = require("tests.story_walk")

-- Isolate the calendar callback while still sending actions through the parser.
-- Exact campaign orchestration is checked by the complete-book walkthrough.
local function fresh(index, power)
	local walk = Walk.new("books.secret-wars.test.fixture-tempest", 97)
	local env = walk.env
	env.RPG_PRESET_INDEX = index
	env.SET_STAT(env.HERO, env.A_POWER, power)
	return walk, env
end

local function place(env, room)
	env.HERE = room
	env.MOVE(env.WINNER, room)
end

local function has(output, fragment)
	assert(output:find(fragment, 1, true), output)
end

local function scripted(env, ...)
	local ratings = { ... }
	local consumed = 0
	env.ROLL = function(lo, hi)
		consumed = consumed + 1
		local roll = assert(ratings[consumed], "Unexpected weather roll")
		assert(lo == 1 and roll >= lo and roll <= hi, "Wrong dice for incident")
		return roll
	end
	return function()
		assert(consumed == #ratings, string.format("Expected %d rolls, consumed %d", #ratings, consumed))
	end
end

local function health(env)
	return env.STAT(env.HERO, env.A_HEALTH)
end

local function karma(env)
	return env.STAT(env.HERO, env.A_KARMA)
end

local function highHealth(env)
	env.SET_RESOURCE(env.HERO, env.A_HEALTH, 500)
	env.SET_STAT(env.HERO, env.A_HEALTH, 500)
end

for _, profile in ipairs({
	{ index = 2, power = 75, cutoff = 86, tier = 3 },
	{ index = 4, power = 100, cutoff = 46, tier = 2 },
}) do
	local walk, env = fresh(profile.index, profile.power)
	local dice = scripted(env, 31, 31, 31)
	highHealth(env)
	place(env, env.HEROES_PLAIN)
	env.SW_TEMPEST_SHIFT(2, 1)
	env.SW_TEMPEST_SHIFT(2, 1) -- A duplicate dispatcher call must be harmless.
	local roll, rolled = profile.cutoff - 1, 0
	env.SYSTEM_ROLL = function(_, stat)
		assert(stat == env.A_POWER)
		rolled = rolled + 1
		return roll
	end
	local startingKarma = karma(env)
	has(walk:command("focus tempest"), "The Tempest continues")
	assert(env.LAST_TIER == profile.tier - 1 and karma(env) == startingKarma)
	has(walk:command("focus tempest"), "already attempted")
	assert(rolled == 1)
	env.SW_TEMPEST_SHIFT(2, 2)
	assert(health(env) == 325, "Outdoor exposure is Unearthly rain plus Monstrous thunder")
	roll = profile.cutoff
	has(walk:command("focus tempest"), "You gain 30 Karma")
	assert(env.LAST_TIER == profile.tier and karma(env) == startingKarma + 30)
	env.SW_TEMPEST_SHIFT(2, 3)
	assert(health(env) == 325, "Power protects the current area for one shift")
	has(walk:command("focus tempest"), "You gain 30 Karma")
	walk:command("north")
	assert(env.HERE == env.MOUNT_GALACTUS)
	env.SW_TEMPEST_SHIFT(3, 1)
	assert(health(env) == 150, "Local power must not protect a different area")
	has(walk:command("focus tempest"), "not raging now")
	dice()
end

do
	local walk, env = fresh(3, 100)
	local dice = scripted(env, 30, 1, 31, 31)
	local startHealth = health(env)
	place(env, env.HB_MONITOR)
	env.SW_CALL_GALACTUS()
	has(walk:command("examine monitor"), "Galactus has risen")
	env.SW_TEMPEST_SHIFT(2, 1)
	has(walk:command("examine monitor"), "inoperable")
	local trial = 0
	env.SYSTEM_ROLL = function(_, stat)
		assert(stat == env.A_REASON)
		trial = trial + 1
		return 1
	end
	has(walk:command("repair monitor"), "takes one shift")
	has(walk:command("repair monitor"), "already using")
	assert(trial == 1 and env.SW_TEMPEST_MONITOR_DOWN)
	env.SW_TEMPEST_SHIFT(2, 2)
	assert(env.SW_TEMPEST_MONITOR_DOWN and not env.SW_TEMPEST_REPAIR_DUE)
	env.SET_STAT(env.HERO, env.A_REASON, 75)
	has(walk:command("repair monitor"), "Monstrous Reason")
	assert(trial == 1 and env.SW_TEMPEST_MONITOR_DOWN)
	env.SW_TEMPEST_SHIFT(2, 3)
	assert(health(env) == startHealth and not env.SW_TEMPEST_MONITOR_DOWN)
	has(walk:command("examine monitor"), "Galactus has risen")
	dice()
end

do
	local walk, env = fresh(1, 40)
	local dice = scripted(env, 1, 3, 31)
	env.SW_TEMPEST_SHIFT(2, 1)
	env.SET_STAT(env.HERO, env.A_REASON, 40)
	env.SYSTEM_ROLL = function() return 31 end -- Incredible Green.
	has(walk:command("repair monitor"), "takes one shift")
	assert(env.SW_TEMPEST_MONITOR_DOWN)
	env.SW_TEMPEST_SHIFT(2, 2)
	assert(not env.SW_TEMPEST_MONITOR_DOWN)
	dice()
end

do
	local _, env = fresh(1, 40)
	-- Roll one sector for the cave-in and independently place the solo group.
	local dice = scripted(env, 30, 4, 2, 2, 31)
	highHealth(env)
	place(env, env.HB_DOCK)
	env.SW_TEMPEST_SHIFT(2, 1)
	assert(env.HERE == env.HB_MONITOR and env.SW_TEMPEST_DAMAGE_AT(env.HB_MONITOR) == 1)
	assert(health(env) == 500)
	env.SW_TEMPEST_SHIFT(2, 2)
	assert(health(env) == 400, "Affected indoor sector gets the winds, not outdoor thunder")
	place(env, env.HB_DOCK)
	env.SW_TEMPEST_SHIFT(3, 1)
	assert(health(env) == 400, "Leaving the affected sector avoids exposure")
	dice()
end

do
	local walk, env = fresh(1, 40)
	local dice = scripted(env, 30, 7, 2)
	highHealth(env)
	env.SW_TEMPEST_SHIFT(2, 4)
	assert(health(env) == 425 and env.SW_TEMPEST_DAMAGE_AT(env.HB_MONITOR) == 2)
	has(walk:command("repair monitor"), "out of operation")
	place(env, env.HEROES_PLAIN)
	has(walk:command("focus tempest"), "cannot control")
	env.SW_TEMPEST_SHIFT(3, 1)
	assert(health(env) == 250 and not env.SW_TEMPEST_ACTIVE)
	dice()
end

do
	local walk, env = fresh(2, 75)
	local dice = scripted(env, 31)
	place(env, env.HEROES_PLAIN)
	env.SW_TEMPEST_SHIFT(2, 1)
	has(walk:command("wait"), "Your hero is unconscious")
	assert(health(env) == 0 and walk.finishes == 1 and not walk:running())
	dice()
end

print("ok - MHSP1 Tempest: all three incident bands, actual wind/thunder damage, Storm red and Thor yellow, and timed Reason repair")
