local Walk = require("tests.story_walk")
local module = "books.station-minus-one.station-minus-one"
local w = Walk.new(module)
local e = w.env

local function has(text, phrase)
  assert(text:find(phrase, 1, true), text)
end

local function quiet(text)
  assert(not text:find("wheels speak in pairs", 1, true) and
         not text:find("clatter past the open catch", 1, true) and
         not text:find("knocks once more", 1, true), text)
end

local function at(room)
  assert(e.HERE == e[room], room .. ": " .. w.output)
end

local function loc(object, holder)
  assert(e.LOC(e[object]) == e[holder], object .. " is not in " .. holder)
end

-- Start from the existing west district; the original Stretcher Bay and
-- Porter's Hatch remain directly connected even when the new district is quiet.
w:play({"west", "north", "east", "south", "west", "west", "west", "south"})
at("SN_SERVICE_LAUNCH")
w:play({{"look under sled", expect = "second rail"},
        {"examine brake lever", expect = "NO BUFFER, NO STOP"}, "west"})
at("SN_SERVICE_WARM")
w:play({"take sleeve", "take brick", {"look under hob", expect = "old ward"},
        {"put sleeve on hob", expect = "The cloth would only scorch"},
        {"put brick on hob", expect = "thin line of moisture"}})
loc("SN_WARM_BRICK", "SN_WARM_HOB")
assert(not e.SN_BRICK_WARM)

local save = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(save))
  -- Taking it too early must cancel, not warm the brick remotely.
  w:play({{"take brick", expect = "still cold"}, "wait"})
  loc("SN_WARM_BRICK", "ADVENTURER")
  assert(not e.SN_BRICK_WARM)
  assert(e.RESTORE(save) and not e.SN_BRICK_WARM)
  at("SN_SERVICE_WARM")
  local warming = w:command("feel brick")
  has(warming, "cold all the way through")
  has(warming, "hob has warmed it through")
  w:play({{"take brick", expect = "wicker feet"}, "wait",
          {"feel brick", expect = "cold all the way through"},
          "put brick on hob", "examine hob", "take brick",
          {"put brick in sleeve", expect = "A flat warmth remains"},
          {"look in sleeve", expect = "blue thread"}, "east",
          {"put sleeve on sled", expect = "between the low cleats"},
          {"pull service brake", expect = "carries the sled east"}})
  loc("SN_WARM_BRICK", "SN_WARM_SLEEVE")
  loc("SN_WARM_SLEEVE", "SN_SERVICE_SLED")
  assert(e.SN_BRICK_WARM and e.SN_SLED_MOTION == 1)
  assert(e.SAVE(save))
  -- Leave before the outbound beat and miss the entire trip.
  quiet(w:command("north"))
  quiet(w:command("wait"))
  quiet(w:command("wait"))
  assert(e.SN_SLED_MOTION == 0 and e.SN_SLED_DIVERTED)
  w:play({"south", {"look in sled", expect = "flannel sleeve"},
          "east", {"read board", expect = "chalk smudge under RETURN"}})
  loc("SN_SERVICE_SLED", "SN_SERVICE_LAUNCH")
  loc("SN_WARM_SLEEVE", "SN_SERVICE_SLED")
  assert(e.SN_BRICK_WARM)

  assert(e.RESTORE(save) and e.SN_SLED_MOTION == 1)
  at("SN_SERVICE_LAUNCH")
  has(w:command("east"), "second pair has the little limp")
  w:play({{"feel board", expect = "springs back"}, "east",
          {"feel buffer", expect = "cold screw head"},
          {"push buffer", expect = "pin drops"}, "wait", "west", "west",
          {"pull service brake", expect = "carries the sled east"}, "east", "east"})
  at("SN_SERVICE_RECEIVE")
  local catch = w:command("feel buffer")
  has(catch, "raised seam")
  has(catch, "Leather takes the sound of the wheels")
  loc("SN_SERVICE_SLED", "SN_SERVICE_RECEIVE")
  loc("SN_WARM_SLEEVE", "SN_SERVICE_SLED")
  w:play({{"pull buffer", expect = "weight is on the block"},
          {"look in sled", expect = "flannel sleeve"},
          {"take sleeve", expect = "Taken"},
          {"put sleeve on receiving bench", expect = "small pair of knees"},
          {"feel bench", expect = "It holds heat now."},
          {"look under bench", expect = "four little chocks"},
          {"pull return chain", expect = "rolls away in the dark"}})
  quiet(w:command("north"))
  loc("SN_WARM_SLEEVE", "SN_SERVICE_BENCH")
  loc("SN_SERVICE_SLED", "SN_SERVICE_LAUNCH")
  assert(e.SN_BRICK_WARM and e.SN_SLED_MOTION == 0)

  -- Back into the original story; delivering a parcel does not open a
  -- berth. The decision remains gated by the real measurement.
  w:play({"east", "east", "north", "west", "south",
          "take puck", "east", "north",
          {"push rescue switch", expect = "whether this train is real"},
          "south", "east", "put puck in cradle", "push stud", "west", "north"})
  local ending = w:command("push rescue switch")
  has(ending, "ENDING: THE EXTRA STOP")
  has(ending, "The child cups both hands over the heat")
end)
os.remove(save)
assert(ok, failure)

-- A second route does not use the sled. Direct delivery is possible, but
-- a heatless parcel and the opposite ending cannot claim its ceremony.
local alternate = Walk.new(module)
alternate:play({"west", "north", "east", "south", "west", "west", "south", "west", "west", "west",
                "take sleeve", "take brick", "put brick on hob", "examine hob",
                "take brick", "put brick in sleeve", "east", "east", "east",
                {"put sleeve on receiving bench", expect = "small pair of knees"},
                {"take brick", expect = "wicker feet"}, "wait",
                {"feel brick", expect = "cold all the way through"},
                {"put brick in sleeve", expect = "The cold brick fits"},
                {"feel bench", expect = "Resting there: the flannel sleeve"},
                "north", "east", "east", "north", "west", "south", "take puck",
                "east", "east", "put puck in cradle", "push stud", "west", "north"})
local ending = alternate:command("push quarantine latch")
has(ending, "ENDING: OUTSIDE THE TIMETABLE")
assert(not ending:find("The child cups both hands", 1, true))

print("ok - relief line: independent heat and sled clocks, offstage return, save/replay, alternative delivery and both unchanged berth choices")
