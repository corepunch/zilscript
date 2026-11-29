local w = require("tests.story_walk").new("books.bell-grew-leaves.bell-grew-leaves")
local e = w.env
w:play({"east", {"knock on signal tile", expect = "Solid baked clay"}, {"rub tile", expect = "fingers have traced"},
        {"look under signal tile", expect = "I won't stand in the doorway and count yours"}})
assert(not e.PATTERN_KNOWN and not e.LEAF_GROWN)
w:play({"take reed wick", "west", "north", "turn spout", "put reed wick in soaking bowl",
        "south", "put reed wick in root bell", {"ring bell", expect = "stops and droops"},
        {"listen to root bell", expect = "isn't waiting for a louder noise"}})
local save = os.tmpname()
local ok, err = pcall(function()
  assert(e.SAVE(save))
  w:play({"east", {"rub signal tile", expect = "watched one fold back, too"},
          {"look under tile", expect = "clean, wick-shaped patch"},
          {"knock on signal tile", expect = "fixed fast to the wall"}})
  assert(e.LEAF_GROWN and not e.PATTERN_KNOWN)
  assert(e.RESTORE(save) and e.LEAF_GROWN and e.INQ(e.WICK, e.BELL))
  w:play({"north", "east", "open frost shutter", "west", "south",
          {"ring root bell", expect = "THE END -- THREE LEAVES FOR YES"}})
end)
os.remove(save)
assert(ok, err)
assert(w.finishes == 1)
print("Bell: the crossed-out leaf belongs to a first try, not a new gate")
