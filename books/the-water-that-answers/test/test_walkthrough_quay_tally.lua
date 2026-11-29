local Walk = require("tests.story_walk")
local story = "books.the-water-that-answers.the-water-that-answers"
local w = Walk.new(story, 97)
local e = w.env
w:play({"choose doctor", "examine tape", "east", "up", "south", "east",
 "north", {"examine dry rope",expect="cold hands"}, "north",
 {"examine peg shelf",expect="its own pale mark"},
 {"turn tally board",expect="before turning it"},
 "take tally board", "east", {"examine tally hooks",expect="two empty hooks"},
 {"hang tally board on hooks",expect="word showing is WAITING"}, "east",
 {"look through sight slit",expect="word is WAITING"},
 {"take sight slit",expect="reach stone before"},
 "north", {"talk to Risa",expect="I don't cross a name out"}, "west",
 "west", "north", {"examine waiting cup",expect="handle facing away"},
 "west", {"read chalk strip",expect="TURN THE BOARD TO SAY ASHORE"}, "north"})
assert(e.HERE == e.WT_TALLY_LANDING and e.HAVE_MARKER)
assert(e.INQ(e.WT_TALLY_BOARD,e.WT_TALLY_HOOKS) and not e.WT_BOARD_ASHORE)
assert(not e.WT_PROVEN and not e.WT_DIVERTED and not e.WT_SIGNED)
local path = os.tmpname()
local ok,err = pcall(function()
  assert(e.SAVE(path))
  w:play({{"turn tally board",expect="face now reads ASHORE"},
    {"close hooks",expect="hooks have no door"},
    {"turn tally board",expect="face now reads WAITING"},
    {"turn tally board",expect="face now reads ASHORE"},"east",
    {"read sight slit",expect="word is ASHORE"},"south",
    {"look",expect="one hand near the empty cup"},
    {"talk to Risa",expect="where to wait for them"},"west","north",
    {"take tally board",expect="lifts out of both hooks"},"east",
    {"read slit",expect="no word"},"south",{"talk to Risa",expect="can't see"}})
  assert(e.INQ(e.WT_TALLY_BOARD,e.WINNER) and e.INQ(e.WT_RISA,e.WT_QUAY_TURN))
  assert(e.RESTORE(path) and not e.WT_BOARD_ASHORE)
  assert(e.INQ(e.WT_TALLY_BOARD,e.WT_TALLY_HOOKS))
  w:play({"turn tally board","south","east","south","west","north","north","down",
    {"use telephone",expect="leaves a space beside it for a name"}})
  assert(w.finishes==1 and w.output:find("CASE CLOSED",1,true))
  assert(not e.WT_PROVEN and not e.WT_DIVERTED and not e.WT_SIGNED)
end)
os.remove(path)
assert(ok,err)
print("ok - quay tally: three old entrances, mounted vs visible, reversible witness position and restored optional report")
