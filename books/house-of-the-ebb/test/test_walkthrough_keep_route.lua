local Walk = require("tests.story_walk")
local walk = Walk.new("books.house-of-the-ebb.house-of-the-ebb")
local env = walk.env

walk:play({"north", "northwest"})
assert(env.HERE == env.EBB_KEEP_9, "the keeper desk is reachable from the hall")
walk:play({"southeast"})
assert(env.HERE == env.HALL, "the keeper desk returns to the hall")
walk:play({"north", "up", "east", "east", {"examine rail nick", expect = "child pressing both hands"}})
assert(env.HERE == env.EBB_WITNESS_1, "the witness rail is reachable from the gallery")
walk:play({"west", "west", "down", "south"})
assert(env.HERE == env.HALL, "the witness rail route returns to the hall")
print("ok - House of the Ebb keeper desk and witness rail are reachable and reversible")
