-- Story and companion regressions.
local runtime = require("zilscript.runtime")

local function new_game()
  local env = runtime.create_game_env()
  assert(runtime.init(env, true))
  env.require("zilscript")
  assert(runtime.load_modules(env, { "books.bell-grew-leaves.bell-grew-leaves" }, { silent = true }))
  local game = runtime.create_game(env, true)
  game:start()
  return env, game
end

local checks = 0
local function play(game, steps)
  for _, step in ipairs(steps) do
    local command, expect = step, nil
    if type(step) == "table" then command, expect = step[1], step[2] end
    local reply = game:resume(command)
    assert(type(reply) == "string" and reply:match("%S"), command .. " printed nothing")
    local lower = reply:lower()
    for _, failure in ipairs({ "don't know the word", "can't see any", "what do you want", "you can't do that", "isn't one i recognize", "how peculiar", "you hit your head", "reveals nothing" }) do
      assert(not lower:find(failure, 1, true), command .. " failed: " .. reply)
    end
    if expect then
      assert(reply:find(expect, 1, true), command .. " should print '" .. expect .. "' but printed: " .. reply)
    end
    checks = checks + 1
  end
end

-- Hints follow the route, from the tile to the final ring.
do
  local env, game = new_game()
  play(game, {
    { "hint", "The bell has been silent a long time" },
    { "hint", "Something in the reed store" },
    { "hint", "painted tile" },
    { "hint", "EXAMINE TILE" },
    { "south", "stay up here" },
    { "strike bell", "would never hurt" },
    { "hit bell", "would never hurt" },
    { "examine beam", "carved from one piece" },
    { "look in bell", "hollow and dark" },
    "east",
    { "examine pictures", "three painted pictures" },
    { "help", "first step of the tile picture" },
    "take wick",
    { "put wick on shelf", "back on the shelf" },
    "take wick", "west",
    { "fit wick in bell", "takes hold" },
    { "hint", "does not sound right in its place" },
    { "pull wick", "free of the root" },
    { "hang wick on bell", "takes hold" },
    "take wick", "north",
    { "hint", "the water is not running" },
    { "examine pin", "sits on a pin" },
    { "examine crack", "hairline crack" },
    { "put wick in water", "still water" },
    { "soak wick", "bowl is empty" },
    { "turn spout", "fills faster" },
    { "hint", "the water is running" },
    { "drink from bowl", "teeth ache" },
    { "dip wick", "goes dark" },
  })
  assert(env.WET_WICK and env.LOC(env.WICK) == env.ADVENTURER, "dip soaks the wick and keeps it in hand")
  play(game, {
    "east",
    { "hint", "somewhere to go" },
    { "enter shutter", "stay safely on the landing" },
    { "east", "stay safely on the landing" },
    { "look through shutter", "closed" },
    { "pull peg", "lift the peg" },
    { "look through shutter", "small lamp" },
    { "examine lamp", "small lamp" },
    { "hint", "The bell is empty" },
    "west", "south",
    { "put wick in bell", "takes hold" },
    { "hint", "Everything is in place" },
    { "ring bell", "THE END -- THREE LEAVES FOR YES" },
  })
end

-- A wet wick rung with the shutter closed leaves a leaf that can be examined.
do
  local env, game = new_game()
  play(game, {
    "east", "take wick", "west", "north", "turn spout",
    { "dip wick in water", "goes dark" },
    "south", "put wick in bell",
    { "ring bell", "nowhere to go" },
    { "examine leaf", "tiny pale leaf droops" },
    { "examine bell", "tiny pale leaf droops" },
  })
  assert(env.LOC(env.WICK) == env.BELL, "failed ring keeps the wick in the bell")
  assert(not env.FSETQ(env.SHUTTER, env.OPENBIT), "ring opens nothing by itself")
end

-- Putting the wick ON the bowl or bell works like putting it IN.
do
  local env, game = new_game()
  play(game, {
    "east", "take wick", "west", "north", "turn spout",
    { "put wick on bowl", "goes dark" },
  })
  assert(env.WET_WICK and env.LOC(env.WICK) ~= env.TROUGH, "wick soaked and kept")
  play(game, { "south", { "put wick on bell", "takes hold" } })
  assert(env.LOC(env.WICK) == env.BELL, "wick fitted from PUT ON")
end

-- Try plausible commands instead of the canonical sequence, and recover
-- after a blocked ring, pulling the fitted wick, and closing the shutter.
do
  local env, game = new_game()
  play(game, {
    { "call to neighbors", "neighbors do not answer" },
    { "clean bell", "warm brown of a chestnut" },
    { "listen to fog", "three far-off taps" },
    "east", { "turn tile", "read from left to right" },
    "take wick", { "wave wick", "excellent baton" }, "west", "north",
    { "dip wick in spout", "give the reed a proper drink" },
    { "listen to bowl", "empty bowl is quiet" },
  })
  assert(not env.WET_WICK and env.LOC(env.WICK) == env.ADVENTURER, "mistaken dip neither wets nor loses the wick")
  play(game, {
    "turn tap", { "listen to bowl", "Big drops go plop" }, "soak wick",
    { "wave wick", "stays soaked" }, "turn tap", "south", "fit wick in bell",
    { "ring bell", "a tiny pale leaf unfolds" },
    { "ring bell", "not another ring" },
    "pull wick", "north", "east", "open shutter", "close shutter", "open shutter", "west", "south",
    { "look", "One pale leaf still clings" },
    "fit wick in bell", { "ring bell", "Two more uncurl beside it" },
  })
end

-- The bell is the source container in these commands, not the thing lifted.
do
  local env, game = new_game()
  play(game, {
    "east", "take wick", "west", "fit wick in bell",
    { "take wick from bell", "Taken." },
  })
  assert(env.LOC(env.WICK) == env.ADVENTURER, "named source retrieves the wick")
  play(game, { "fit wick in bell", { "pull wick from bell", "Taken." } })
  assert(env.LOC(env.WICK) == env.ADVENTURER, "pulling with a source also retrieves the wick")
  play(game, { "north", "east", { "turn shutter", "swings on hinges" } })
  assert(not env.FSETQ(env.SHUTTER, env.OPENBIT), "turning cannot raise the peg")
end

print("ok - bell-grew-leaves QA regressions: " .. checks .. " commands checked")
