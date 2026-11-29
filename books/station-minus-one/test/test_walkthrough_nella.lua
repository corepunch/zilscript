local Walk = require("tests.story_walk")

local w = Walk.new("books.station-minus-one.station-minus-one")
local e = w.env
assert(e.require("books.station-minus-one.companion"))

local function choice()
  local before = e.MOVES
  local result = e.COMPANION_QUERY()
  assert(result.ok and e.MOVES == before)
  for _, row in ipairs(result.choices) do
    if row.id == "station.annex.ring.passengers" then return row end
  end
end

w:play({"west", "take puck", "east", "east", "put puck in cradle", "push stud",
  "east", "east", "east", "turn contact screw",
  "west", "west", "west", "west", "west", "north", "east", "south"})
assert(e.HERE == e.SN_RING and not choice())

local save = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(save))
  w:play({{"pull signal handle", expect = "Not your fingers, love"}})
  local row = assert(choice())
  local selected = e.COMPANION_SELECT(row.id)
  assert(selected.ok and selected.command == "ask nella about passengers")
  w:play({{selected.command, expect = "keeping a mitten against the glass"}})
  assert(e.SAVE(save))
  w:play({"north", "ask Nella about stop"})
  assert(not choice())
  assert(e.RESTORE(save))
  assert(e.HERE == e.SN_RING and choice())
  w:play({{"examine Nella", expect = "only a voice coming out of the mouthpiece"},
          {"listen to Nella", expect = "I've still got the wrapper"}})
  assert(not e.SN_ANSWERED and e.STATION_END == 0)
end)
os.remove(save)
assert(ok, failure)
print("ok - Nella's companion options are scoped to the connected call box and survive restore")
