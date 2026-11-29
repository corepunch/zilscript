-- Meridian parser regressions.
local Walk = require("tests.story_walk")

local words = {
    north = "north", east = "east",
    rescue = "rescue tram", inspect = "examine console", restore = "disable console",
    forecast = "Challenge 20; needs ",
    tiers = { "success", "strong success", "exceptional success" },
  }
local ranks = { required = 2, cutoff = 71, health = 90, karma = 50 }

do
    local walk = Walk.new("books.blackout-at-meridian.blackout-at-meridian", 97)
    local env = walk.env
    local roll, rollCount = 1, 0
    env.math = setmetatable({ random = function() rollCount = rollCount + 1; return roll end }, { __index = math })
    local function command(value)
      local output = walk.game:resume(value)
      assert(type(output) == "string" and output:match("%S"), value)
      return output
    end

    assert(not env.RPG_EXPORT_PRESETS and env.MOVES == 0)
    command(words.north)
    command(words.rescue) -- first roll: fail, lose five Health
    assert(env.LAST_FEAT_REQUIRED == 1)
    local moves, beforeExport = env.MOVES, rollCount
    assert(command("diagnose"):find("Health 85 of 90, Karma 50.", 1, true))
    assert(env.MOVES == moves and rollCount == beforeExport, "status changed the game")

    roll = 100
    command(words.rescue)
    assert(env.ZIL_TRUE(env.RESCUED))
    command(words.east)
    local beforeInspect = rollCount
    local preview = command(words.inspect)
    assert(preview:find(words.forecast .. words.tiers[ranks.required] .. ".", 1, true), preview)
    assert(rollCount == beforeInspect, "inspection rolled a die")
    roll = ranks.cutoff - 1
    command(words.restore)
    assert(not env.ZIL_TRUE(env.DISABLED) and env.LAST_FEAT_REQUIRED == ranks.required)
    assert(env.STAT(env.HERO, env.A_HEALTH) == ranks.health - 15)
    roll = ranks.cutoff
    command(words.restore)
    assert(env.ZIL_TRUE(env.DISABLED) and env.ZIL_TRUE(env.MD_RELAY) and walk:running())
    assert(env.STAT(env.HERO, env.A_KARMA) == ranks.karma + 30)
end
print("ok - FASERIP thresholds and read-only live status for the anonymous hero")
