local Walk = require("tests.story_walk")
local story = "books.station-minus-one.station-minus-one"
local w = Walk.new(story)
local e = w.env
local function has(text, what) assert(text:find(what, 1, true), text) end
local function quiet(text)
  assert(not text:find("The eddy lets go", 1, true)
    and not text:find("Something pale rides the fall", 1, true)
    and not text:find("The wicker net nods", 1, true), text)
end
local function at(room) assert(e.HERE == e[room], room .. ": " .. w.output) end
local function float_at(holder) assert(e.LOC(e.SN_CISTERN_FLOAT) == e[holder], holder) end

w:play({"west", "take puck", "east", "north", "west", "south",
        {"listen", expect = "a bell that has forgotten to stop"}, "down",
        {"knock on warm drum", expect = "which note you made"},
        "north"})
at("SN_CISTERN_INLET")
float_at("SN_CISTERN_INLET")

local save = os.tmpname()
local ok, failure = pcall(function()
  -- Save during the lead-in. One branch misses the whole float without
  -- losing it; the other sees exactly what cannot be reached.
  assert(e.SAVE(save) and e.SN_CISTERN_FLOAT_PHASE == 1)
  quiet(w:command("south"))
  quiet(w:command("wait"))
  quiet(w:command("wait"))
  float_at("SN_CISTERN_NET")
  w:play({"east", {"read tally plate", expect = "TAKE THE KEY BACK WITH YOU"},
          "north", "north", {"look in net", expect = "lying with its fork toward you"}})
  assert(e.RESTORE(save) and e.SN_CISTERN_FLOAT_PHASE == 1)
  at("SN_CISTERN_INLET")
  w:play({"north", {"look under spill screen", expect = "visible through the bars"}})
  float_at("SN_CISTERN_LIP")
  assert(e.SAVE(save))
  w:play({{"take float", expect = "Your fingers can't get there"},
          {"examine float", expect = "between the riveted bars"},
          {"east", expect = "It has kept the birch float."}})
  float_at("SN_CISTERN_NET")
  assert(e.RESTORE(save) and e.SN_CISTERN_FLOAT_PHASE == 2)
  at("SN_CISTERN_LIP")
  w:play({{"touch birch float", expect = "Your fingers can't get there"},
          {"open spill screen", expect = "four old rivets"},
          {"east", expect = "It has kept the birch float."},
          {"take birch float", expect = "a key for a recessed spindle"}})
  float_at("ADVENTURER")
  w:play({"east", {"turn drain spindle with float", expect = "test which way"},
          "south", {"feel pegs", expect = "Water swings the lowest knot"},
          "south", {"walk across upper plate", expect = "The sump is still full"},
          "north", "west",
          {"turn test tap with puck", expect = "won't grip it"},
          {"turn test tap with drain key", expect = "stains the far half"},
          {"feel test tap", expect = "narrow mark stays on the outward"},
          "east", "north", {"turn drain spindle with fork key", expect = "away from the heater"},
          {"listen to forked channel", expect = "leaves the heater quiet"},
          "south", {"feel pegs", expect = "None is wet now"}, "south",
          {"walk across upper plate", expect = "lower plate runs down"}})
  at("SN_SALT")
  assert(e.SN_CISTERN_TESTED and e.SN_CISTERN_DRAINED and not e.SN_DRAINED)
  assert(e.SAVE(save))
  w:play({"down", "north", "north",
          {"turn spindle with birch float", expect = "still and deep"},
          "south", "south", {"up", expect = "Grey water covers"}})
  assert(not e.SN_CISTERN_DRAINED)
  at("SN_CISTERN_BRIDGE")
  w:play({"west", "west", "up", {"listen", expect = "forgotten to stop"}})
  assert(e.RESTORE(save) and e.SN_CISTERN_DRAINED)
  at("SN_SALT")
  w:play({"west", "north", {"listen", expect = "stop cleanly between strokes"},
          "north", "east", "south", "east", "put puck in cradle", "push stud",
          "east", "east", "east", "turn contact screw",
          "west", "west", "west", "west", "west", "north", "east", "south",
          "pull signal handle", {"listen to Nella", expect = "There's no second knock"},
          "north", "west", "south", "east", "north"})
  local ending = w:command("push rescue switch")
  has(ending, "ENDING: THE EXTRA STOP")
end)
os.remove(save)
assert(ok, failure)

-- Catching it early leaves the same tool, and never produces a second one.
local early = Walk.new(story)
early:play({"north", "west", "south", "down", "north",
            {"take float", expect = "not only a float"}, "south",
            "drop birch float", "wait", "take drain key", "east", "north", "north",
            {"look in net", expect = "empty except for a reed"}})
assert(early.env.SN_CISTERN_FLOAT_PHASE == 3 and early.env.HELDQ(early.env.SN_CISTERN_FLOAT))
print("ok - thaw cisterns: early reach, visible-but-unreachable and missed recoverable float, reused tool, reversible path, save and ending")
