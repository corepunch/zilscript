local Walk = require("tests.story_walk")
local module = "books.house-of-the-ebb.house-of-the-ebb"

for _, endgame in ipairs({{"ring bell", "THE SHORE HEARS"}, {"pull brake", "THE LIGHT STAYS"}}) do
  local w = Walk.new(module, 71)
  local e = w.env
  w:play({"north", "northeast", {"examine model", expect = "One light"}, "take card", "east",
    {"examine hood", expect = "Two grooves"}, "put card in hood",
    {"put my face in sight hood", expect = "far point stays"}, "turn pivot flap", "south",
    {"rub sight window", expect = "fogged oval"}, {"examine screen", expect = "hangs in folds"},
    "pull screen", "north"})
  assert(e.EBB_SIGHT_INWARD and e.EBB_SIGHT_COVERED and e.LOC(e.EBB_SIGHT_CARD) == e.EBB_SIGHT_HOOD)
  -- Talk about the object while it is physically installed elsewhere.
  w:play({"west", "southwest", {"ask kit about card", expect = "as if he were still holding the card"},
    {"show card to kit", expect = "don't have that"}, "northeast", "east"})
  assert(e.LOC(e.EBB_SIGHT_CARD) == e.EBB_SIGHT_HOOD)
  local save = os.tmpname()
  local ok, failure = pcall(function()
    assert(e.SAVE(save))
    w:play({"south", "open screen", "north", {"look through hood", expect = "slides past the pinhole"}})
    assert(e.EBB_SIGHT_SAW_REFLECTION and e.RESTORE(save))
    assert(not e.EBB_SIGHT_SAW_REFLECTION and e.EBB_SIGHT_INWARD and e.EBB_SIGHT_COVERED)
    w:play({{"look through hood", expect = "only the weaving"}, "south", "open screen", "north",
      {"look through hood", expect = "slides past the pinhole"}, "take card", "west", "southwest"})
  end)
  os.remove(save)
  assert(ok, failure)
  w:play({{"show card to Kit", expect = "I kept a place for it"}, "west", "read mug", "east", "east",
    "read tally sheet", "west", "north", "read signal plate", "up", "open shutter",
    "turn lens", "east", {endgame[1], expect = "why there was only one"}})
  assert(w.finishes == 1 and w.output:find(endgame[2], 1, true), w.output)
end
print("ok - House of the Ebb sight geometry survives restore and the memory works in both endings")
