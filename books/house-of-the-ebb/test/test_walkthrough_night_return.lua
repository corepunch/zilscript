local Walk = require("tests.story_walk")
local module = "books.house-of-the-ebb.house-of-the-ebb"

-- Cut the same tide with the sweep, across a real loop with a recoverable prop.
local w = Walk.new(module, 71)
local e = w.env
w:play({{"south", expect = "well beyond an outstretched hand"},
  {"get cork", expect = "carrying it east past the boat rib"},
  {"east", expect = "current carries the cork round"},
  {"put cork on sweep", expect = "don't have the cork float"},
  {"lower sweep", expect = "shallow pocket at your feet"},
  {"take cork", expect = "Taken"}, {"raise sweep", expect = "raised iron"},
  {"examine rib", expect = "Only one piece"},
  "east", {"feel thread", expect = "no slack"}, "south",
  {"put float on wax bench", expect = "fits the groove"},
  {"examine bench", expect = "cork is sitting in it now"}})
assert(e.LOC(e.EBB_DRIFT_FLOAT) == e.EBB_DRIFT_BENCH_FIX)
w:play({"take float", "east", {"read doorstone", expect = "outward notch"},
  {"east", expect = "low-water ledge"}, {"west", expect = "door was taken away"},
  "west", "west", {"search grate", expect = "bars go lengthwise"},
  "west", {"listen to oar", expect = "second comes from the little air pocket"},
  "northeast", "north", {"show cork to brother", expect = "The night return"},
  {"show float to Kit", expect = "It didn't need us to come back"}})
assert(e.EBB_DRIFT_NAMED and e.LOC(e.EBB_DRIFT_FLOAT) == e.ADVENTURER)
w:play({"north", "west", "read mug", "east", "east", "read tally sheet", "west",
  "north", "read signal plate", "up", "open shutter", "turn lens", "east",
  {"ring bell", expect = "A thing could come in alone"}})
assert(w.finishes == 1 and w.output:find("THE END: THE SHORE HEARS", 1, true))

-- No timing requirement: let the callback happen out of earshot, then backtrack.
w = Walk.new(module, 71)
e = w.env
w:play({"south", "north"})
assert(e.EBB_DRIFT_PHASE == 1 and e.LOC(e.EBB_DRIFT_FLOAT) == e.EBB_DRIFT_TONGUE)
local save = os.tmpname()
local function offstage()
  for _ = 1, 7 do
    local s = w:command("look")
    assert(not s:find("cork round", 1, true) and not s:find("strikes the bars", 1, true), s)
  end
  assert(e.EBB_DRIFT_PHASE == 3 and e.LOC(e.EBB_DRIFT_FLOAT) == e.EBB_DRIFT_GRATE)
end
local ok, failure = pcall(function()
  assert(e.SAVE(save))
  offstage()
  assert(e.RESTORE(save) and e.EBB_DRIFT_PHASE == 1)
  offstage()
  w:play({"south", "southwest", {"east", expect = "white cork float is stranded"},
    {"examine catch grate", expect = "Nothing is pulling"}, "take float", "drop float",
    {"look", expect = "cork float"}, {"take float", expect = "Taken"}})
  assert(e.LOC(e.EBB_DRIFT_FLOAT) == e.ADVENTURER)
end)
os.remove(save)
assert(ok, failure)
print("ok - House of the Ebb clock, alternate sweep, offstage recovery across restore, dry bench, recognition and old ending")

-- New rooms keep their compass exits without a shadow menu.
w = Walk.new(module, 71)
local function offers(...)
  local present = {}
  for _, c in ipairs(w.env.COMPANION_QUERY().choices) do present[c.command] = true end
  for _, command in ipairs({...}) do assert(present[command], "missing choice " .. command) end
end
w:play({"south", "east"})
offers("examine iron sweep", "west", "south", "east")
w:play({"south", "look", "look", "look", "look"})
offers("north", "west", "east")
w:play({"east", "east", "east"})
offers("up", "west")
