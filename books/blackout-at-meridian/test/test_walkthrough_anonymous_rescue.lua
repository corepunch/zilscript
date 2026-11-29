-- This is the public, fully typed route, not a simulated character sheet.
local Walk = require("tests.story_walk")
local City = require("books.blackout-at-meridian.test.city_walk")
local module = "books.blackout-at-meridian.blackout-at-meridian"

local function quiet(walk, command)
  local out = walk:command(command)
  for _, term in ipairs({"Karma", "Health", "d100", "Rank ", "Reason check"}) do
    assert(not out:find(term, 1, true), command .. ": " .. out)
  end
  return out
end

local opening = {"north", "take rescue strap", "tie strap to rails", "rescue passengers",
  "east", "examine console", "turn inspection lamp", "pull lever"}

for crew = 1, 2 do
  local w = Walk.new(module, 71)
  for _, command in ipairs(opening) do quiet(w, command) end
  City.finish(w, crew, quiet)
  local e = w.env
  assert(w.finishes == 1 and e.LAST_ROLL == 0)
  assert(e.LOC(e.MD_DECKHAND) == (crew == 1 and e.MD_CLINIC_ROOF or e.MD_MARKET_ROOF))
end
print("ok - either main crew choice completes with no visible numbers, rolls or health checks")

-- Save during dispatch, walk behind the crew, then replay while out of earshot.
local w = Walk.new(module, 71)
local e = w.env
w:play(opening)
w:play({"west","west","read flood gauge","north","turn yard wheel","west",
 "open pump chest","take ferry hook","east","north","put ferry hook in ferry line",
 "rescue deckhand","west","pull market lever"})
assert(e.MD_CREW == 2 and e.MD_CREW_PHASE == 0 and e.LOC(e.MD_DECKHAND) == e.MD_QUAY)
local path = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(path))
  w:play({{"south",expect="The last pair of boots"},{"west",expect="a hand just off the wall"},
    {"talk to Inez",expect="wet mitt"},{"west",expect="she points west"},
    {"read incident board",expect="the loaded cart"}})
  assert(e.MD_CREW_PHASE == 3 and e.LOC(e.MD_DECKHAND) == e.MD_SERVICE_COURT)
  assert(not e.MD_CART, "arrival alone must not act on the brake")
  assert(e.RESTORE(path) and e.LOC(e.MD_DECKHAND) == e.MD_QUAY)
  for _ = 1, 5 do
    local out = w:command("look")
    assert(not out:find("last pair of boots", 1, true) and not out:find("loaded cart", 1, true), out)
  end
  assert(e.MD_CREW_PHASE == 3 and e.LOC(e.MD_DECKHAND) == e.MD_SERVICE_COURT)
  w:play({{"pull clinic lever",expect="out on the call"},"south","read quay manifest",
     "west","west",{"read incident board",expect="Crew: market"},
     "west","read load board","north",{"pull cart brake",expect="crew takes the weight"}})
  assert(e.MD_CART and e.MD_CREW == 2)
end)
os.remove(path)
assert(ok, failure)
print("ok - the same crew walks past visible landmarks or offstage, restores on the road, and helps only the selected district")
