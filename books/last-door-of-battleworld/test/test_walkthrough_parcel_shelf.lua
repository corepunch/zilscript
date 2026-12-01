local Walk = require("tests.story_walk")
local Evacuation = require("books.last-door-of-battleworld.test.evacuation_walk")
local module = "books.last-door-of-battleworld.last-door-of-battleworld"
local function new(hero)
  local w = Walk.new(module)
  w:play({"choose " .. hero, "take coil", "north", "put coil in relay", "north",
    "north", "pull winch", "north"})
  return w, w.env
end
local function sees(w, command, phrase)
  local reply = w:command(command)
  assert(reply:find(phrase, 1, true), command .. ": " .. reply)
end

local w, e = new("storm")
w:play({"east", "north", "east"})
sees(w, "touch scale", "thumb used to steady the pan")
w:play({"take weight", "east"})
sees(w, "examine horse", "mended with a loop of wire")
sees(w, "take horse", "The horse is out of reach")
sees(w, "open hatch", "The balance dish on its arm rises empty")
sees(w, "examine dish", "square recess")
sees(w, "put weight on dish", "taking up the slack")
sees(w, "open hatch", "wide enough for both hands")
sees(w, "take weight", "Close the hatch first")
assert(e.FSETQ(e.BW_PARCEL_HATCH, e.OPENBIT) and e.INQ(e.BW_TIN_HORSE, e.BW_PARCEL_HATCH))

local save = os.tmpname()
local ok, err = pcall(function()
  assert(e.SAVE(save))
  w:play({"take horse"})
  sees(w, "roll horse", "One wheel clicks")
  w:play({"close hatch", "take weight", "east"})
  sees(w, "read claim clips", "TAVI")
  sees(w, "touch claim clips", "An empty clip")
  w:play({"south"})
  sees(w, "talk to Tavi", "I don't want her to think I stopped looking")
  sees(w, "give weight to Tavi", "Not mine.")
  sees(w, "give horse to Tavi", "He puts on his coat at last.")
  sees(w, "examine horse", "mended with a loop of wire")
  sees(w, "take horse", "No need to take it away again")
  w:play({"east", "west"})
  sees(w, "talk to Tavi", "want to race it")
  sees(w, "sit on bench", "one clear spot")
  assert(e.INQ(e.BW_TIN_HORSE, e.BW_TAVI_BENCH))

  assert(e.RESTORE(save) and e.HERE == e.BW_COUNTER_SHELF)
  assert(e.FSETQ(e.BW_PARCEL_HATCH, e.OPENBIT) and e.INQ(e.BW_TIN_HORSE, e.BW_PARCEL_HATCH))
  w:play({"close hatch", "down"})
  sees(w, "examine slider", "tips the high parcel bed")
  sees(w, "push slider", "you can pull")
  sees(w, "pull slider", "stops on the felt")
  sees(w, "pull slider", "nothing left")
  sees(w, "look on tray", "facing the wrong end")
  w:play({"take horse", "west"})
  sees(w, "read arrow", "RETURNS")
  sees(w, "touch arrow", "salt on a coat cuff")
  w:play({"up", "east", "down", "east"})
  sees(w, "put horse on bench", "He puts on his coat at last.")
  assert(e.INQ(e.BW_TIN_HORSE, e.BW_TAVI_BENCH) and not e.BW_EVAC_ROUTE)
  w:play({"east", "south", "east", "examine mirror", "turn mirror"})
  Evacuation.readyVillage(w, 1)
  w:play({"north"})
  local ending = w:command("use loom")
  assert(ending:find("THE LAST DOOR STAYS OPEN", 1, true)
     and ending:find("lets Lina push it through first", 1, true))
  assert(e.BW_WON == 1 and w.finishes == 1)
end)
os.remove(save)
assert(ok, err)

-- Reach the lower mechanism naturally from the village side, without touching the weight.
w, e = new("iron man")
w:play({"west", "north", "west", "west"})
sees(w, "pull wooden slider", "stops on the felt")
assert(e.INQ(e.BW_PARCEL_WEIGHT, e.BW_PARCEL_SCALE) and e.INQ(e.BW_TIN_HORSE, e.BW_PARCEL_TRAY))
local round_trip = {
  {"west", e.BW_LOAN_STAIRS}, {"up", e.BW_PARCEL_ARCH}, {"down", e.BW_LOAN_STAIRS},
  {"east", e.BW_RETURN_TRAY}, {"up", e.BW_COUNTER_SHELF}, {"east", e.BW_TAG_PASSAGE},
  {"south", e.BW_SHORT_BENCH}, {"north", e.BW_TAG_PASSAGE}, {"west", e.BW_COUNTER_SHELF},
}
for _, step in ipairs(round_trip) do
  w:command(step[1])
  assert(e.HERE == step[2], "wrong room after " .. step[1])
end

print("ok - Battleworld parcel shelf: both physical routes, wrong objects, ownership and raw restore")
