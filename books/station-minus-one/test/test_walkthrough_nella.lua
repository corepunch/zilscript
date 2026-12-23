local Walk = require("tests.story_walk")

local w = Walk.new("books.station-minus-one.station-minus-one")
local e = w.env
local function choices()
  local before = e.MOVES
  local result = e.COMPANION_QUERY()
  assert(result.ok and e.MOVES == before)
  local ids = {}
  for _, row in ipairs(result.choices) do ids[row.id] = true end
  assert(not ids["station.annex.ring.stop"] and not ids["station.annex.ring.passengers"],
    "players discover Nella's topics in the room instead of seeing ready-made replies")
  return ids
end

w:play({"west", "take puck", "east", "east", "put puck in cradle", "push stud",
  "east", "east", "east", "turn contact screw",
  "west", "west", "west", "west", "west", "north", "east", "south"})
assert(e.HERE == e.SN_RING and choices()["station.annex.ring.act"])

local save = os.tmpname()
local ok, failure = pcall(function()
  w:play({{"pull signal handle", expect = "Not your fingers, love"},
    {"ask Nella Vale about passengers", expect = "keeping a mitten against the glass"}})
  assert(choices()["station.annex.ring.act"])
  assert(e.SAVE(save))
  w:play({"north"})
  assert(not w:command("ask Nella about stop"):find("blue call ticket", 1, true))
  assert(e.RESTORE(save) and e.HERE == e.SN_RING)
  w:play({{"examine Nella", expect = "only a voice coming out of the mouthpiece"},
          {"listen to Nella", expect = "I've still got the wrapper"},
          {"ask Nella about stop", expect = "Ask the archive for the blue call ticket"}})
  assert(not e.SN_ANSWERED and e.STATION_END == 0)
end)
os.remove(save)
assert(ok, failure)
print("ok - Nella's typed replies are scoped to the connected call box and survive restore")
