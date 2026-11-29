local Walk = require("tests.story_walk")
local w = Walk.new("books.station-minus-one.station-minus-one")
local e = w.env
assert(e.require("books.station-minus-one.companion"))

local function choice(id, expected)
  local moves = e.MOVES
  local query = e.COMPANION_QUERY()
  assert(query.ok and moves == e.MOVES)
  for _, row in ipairs(query.choices) do
    if row.id == id then
      assert(expected, "unexpected reader action: " .. id)
      local selected = e.COMPANION_SELECT(id)
      assert(selected.ok and selected.command == row.command)
      w:play({{selected.command, expect = expected}})
      return
    end
  end
  assert(not expected, "missing reader action: " .. id)
end

-- An ordinary reader route can discover and finish the encounter; the main
-- console is still unproved and the berth remains neutral.
w:play({"east", "east", "east", "east", "east", "north", "west", "north"})
choice("station.annex.drawer.take", "ease the flap")
w:play({"south"})
choice("station.annex.stamp.load", "One end goes under each stamp")
local save = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(save))
  choice("station.annex.stamp.act", "the same serial in different inks")
  assert(e.SN_TICKET_DATED and e.RESTORE(save))
  assert(not e.SN_TICKET_DATED and e.HERE == e.SN_STAMP)
  assert(e.LOC(e.SN_DRAWER_PROP) == e.SN_STAMP_PROP)
  choice("station.annex.stamp.act", "the same serial in different inks")
  choice("station.annex.stamp.retrieve", "Taken.")
  w:play({"east"})
  choice("station.annex.ledger.file", "without having to cross either out")
  assert(e.SAVE(save))
  choice("station.annex.ledger.retrieve", "Taken.")
  assert(e.RESTORE(save) and e.SN_TICKET_DATED)
  assert(e.LOC(e.SN_DRAWER_PROP) == e.SN_LEDGER_PROP)
  choice("station.annex.ledger.file")
  w:play({"west", "north"})
  choice("station.annex.drawer.examine")
  choice("station.annex.drawer.take")
end)
os.remove(save)
assert(ok, failure)

w:play({"south", "east", "south", "west", "west", "west", "west", "west",
  "west", "take puck", "east", "east", "put puck in cradle", "push stud",
  "west", "north", {"push quarantine latch", expect = "ENDING: OUTSIDE THE TIMETABLE"}})
assert(w.output:find("You leave the blue call ticket clipped across the double ledger.", 1, true), w.output)
assert(w.finishes == 1 and e.STATION_END == 2)
print("station-minus-one: filed evidence satisfies reader actions, raw save/restore, and quarantine coda")
