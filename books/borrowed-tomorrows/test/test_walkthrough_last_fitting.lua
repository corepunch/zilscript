local Walk = require("tests.story_walk")
local module = "books.borrowed-tomorrows.borrowed-tomorrows"
local w = Walk.new(module)
local e = w.env
local function at(object, place)
  assert(e.LOC(e[object]) == e[place], object .. " is not in " .. place .. "\n" .. w.output)
end

-- Come from the appeals benches. Try giving Edda the afternoon itself.
w:play({"open cabinet", "take leaf", "west", "south", "south", "south", "west",
  {"examine cushion", expect = "wedge under something"}, "take cushion",
  {"look", expect = "clean square"}, "south",
  {"read slate", expect = "LONG ENOUGH TO WALK HIM HOME"}, "east",
  {"examine bench", expect = "short end is held down"},
  {"tell Edda about leaf", expect = "Can you spare a hand instead?"},
  {"give leaf to Edda", expect = "not for everybody else's supper"},
  {"put leaf under bench", expect = "old coat cushion"},
  {"put cushion on bench", expect = "try under the short leg"}})
at("LEAF", "ADVENTURER")
at("BT_WAITING_CUSHION", "ADVENTURER")
at("BT_EDDA", "BT_LAST_FITTING")
assert(e.ON_LOAN and not e.WIDE_LOAN and not e.PUBLISHED_LOAN)

w:play({{"wedge cushion under leg", expect = "What I wanted was to walk home with him"},
  {"look under leg", expect = "take it back by that corner"}})
at("BT_WAITING_CUSHION", "BT_FIT_FOOT")
at("BT_EDDA", "BT_AWL_TURN")
at("BT_RED_BOOT", "BT_EDDA")
local path = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(path))
  w:play({"take cushion"})
  at("BT_WAITING_CUSHION", "ADVENTURER")
  assert(e.RESTORE(path))
  at("BT_WAITING_CUSHION", "BT_FIT_FOOT")
  w:play({{"look", expect = "cushion is wedged"}, "take cushion", "west", "north",
    "drop cushion", {"look", expect = "sewn from pieces of different coats"}})
  at("BT_WAITING_CUSHION", "BT_APPEALS_SEAT")
  w:play({"south", "east", {"talk to Edda", expect = "can't see"}, "east",
    {"look", expect = "watching for its owner rather than the clock"},
    {"examine boot", expect = "Two stitches cross"}, {"take boot", expect = "isn't waiting for a borrower"},
    {"give leaf to Edda", expect = "light enough for the walk now"},
    "east", "north", "up", "east", "put leaf on board", "north", "put leaf in frame",
    {"read frame", expect = "Every other step lands without a flap"}})
  assert(w.finishes == 1 and w.output:find("THE END -- ROOM FOR EVERY NAME", 1, true))
end)
os.remove(path)
assert(ok, failure)

-- Come the other way, empty-handed. Keeping the seat isn't required.
w = Walk.new(module)
e = w.env
w:play({"down", "south", "west", "west",
  {"take red boot", expect = "isn't waiting for a borrower"},
  {"sit on fitting bench", expect = "The bench stops rocking"},
  {"sit on bench", expect = "There is room to sit"},
  {"examine boot", expect = "can't see"}, "east",
  {"examine awl stand", expect = "large holes"}, "south",
  {"rub brush", expect = "Two trades share"}, "west",
  {"listen to felt", expect = "bench has stopped talking back"}, "west",
  {"look inside glue pot", expect = "a stitch wouldn't need to"}, "north", "north"})
at("BT_RED_BOOT", "BT_EDDA")
at("BT_EDDA", "BT_AWL_TURN")
assert(not e.PUBLISHED_LOAN)
print("ok - Borrowed Tomorrows Last Fitting, both approaches and solutions, wrong placements, raw restore and original ending")
