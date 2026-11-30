-- Meridian puzzle-only rescue and relay.
local Walk = require("tests.story_walk")

local words = {
    east = "east", west = "west",
    take = "take rescue strap", rescue = "rescue tram", strap = "tie strap to rails",
    inspect = "examine drone", restore = "disable console",
    lamp = "turn inspection lamp",
    forecast = "The console lever is unguarded",
  }

do
    local walk = Walk.new("books.blackout-at-meridian.blackout-at-meridian", 97)
    local env = walk.env
    local function command(value)
      local output = walk.game:resume(value)
      assert(type(output) == "string" and output:match("%S"), value)
      return output
    end

    assert(env.MOVES == 0)
    command(words.rescue)
    assert(not env.ZIL_TRUE(env.RESCUED), "rescue should fail without strap")
    command(words.take)
    command(words.strap)
    command(words.rescue)
    assert(env.ZIL_TRUE(env.RESCUED), "rescue succeeds with strap")
    command(words.east)
    command(words.restore)
    assert(not env.ZIL_TRUE(env.DISABLED), "console blocked by drone")
    assert(env.HERE == env.BRIDGE, "drone pushes player back to bridge")
    command(words.east)
    command(words.lamp)
    local preview = command(words.inspect)
    assert(preview:find(words.forecast, 1, true), preview)
    command(words.restore)
    assert(env.ZIL_TRUE(env.DISABLED) and env.ZIL_TRUE(env.MD_RELAY) and walk:running())
end
print("ok - puzzle-only rescue (strap) and relay (lamp distraction)")
