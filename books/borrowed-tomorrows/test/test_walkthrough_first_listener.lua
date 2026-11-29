local Walk = require("tests.story_walk")
local w = Walk.new("books.borrowed-tomorrows.borrowed-tomorrows")
local e = w.env
local function check_private()
  assert(e.LOC(e.LEAF) == e.ADVENTURER and e.ON_LOAN and not e.PUBLISHED_LOAN)
end
w:play({"west", "south", "south", {"talk to Ivo", expect = "too pleased with"},
  "north", "north", "east", "open cabinet", "take leaf", "west", "south", "south",
  {"tell Ivo about leaf", expect = "Did you mean to read it just for you?"},
  {"give leaf to Ivo", expect = "Then it would be just me"}})
check_private()
w:play({"north", "north", "east", {"put leaf in cabinet", expect = "extra stripe of sun"},
  "west", "south", "south", {"talk to Ivo", expect = "too pleased with"}})
assert(not e.ON_LOAN and not e.WIDE_LOAN and e.LOC(e.LEAF) == e.CASE)
w:play({"north", "north", "east", "take leaf", "east",
  {"open leaf", expect = "width of your arms"}, "west", "west", "south", "south",
  {"tell Ivo about leaf", expect = "Then I'll know when to answer"},
  {"give leaf to Ivo", expect = "don't put my name over yours"}})
check_private()
assert(e.WIDE_LOAN)
w:play({"north", "north", "east", "north",
  {"read leaf", expect = "water's way out"}, "east",
  {"read leaf", expect = "baker looks up, still holding her chair"}, "drop leaf", "take leaf",
  {"put leaf in frame", expect = "Both clips hold"}, "unclip frame",
  {"read leaf", expect = "slanting down in your hands"}})
check_private()
w:play({"put leaf in frame", {"read frame", expect = "THE END -- ROOM FOR EVERY NAME"}})
assert(w.finishes == 1 and e.PUBLISHED_LOAN)
print("ok - Borrowed Tomorrows Ivo responds to folded/unfolded reading, the loan reverses, and the market still requires the frame")
