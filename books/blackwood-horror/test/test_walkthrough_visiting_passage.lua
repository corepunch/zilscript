local Walk = require("tests.story_walk")
local story = "books.blackwood-horror.blackwood-horror"
local coda = "You keep it there for the length of a held door."
local ward_route = dofile("books/blackwood-horror/test/legacy_route.lua")
local function has(text, part) assert(text:find(part, 1, true), text) end
local function lacks(text, part) assert(not text:find(part, 1, true), text) end

local w = Walk.new(story, 97)
local e = w.env
w:play({"north", "east", "east", {"feel nailheads", expect = "never snag"},
  "east", {"search shelves", expect = "two small unpainted footprints"},
  "north", {"look under bench", expect = "cut away the old kickboard"},
  "west", {"examine handhold", expect = "worn beside the cobbles"}, "east",
  "southeast", {"knock on partition", expect = "no smaller sound at all"}, "east",
  {"knock on sill", expect = "not by striking it harder"},
  "east", {"look under mat", expect = "One corner of the rectangle is rounded off"},
  "east"})
assert(e.HERE == e.OVERGROWN_GARDEN and not e.BH_VISIT_HEARD)
assert(not e.CHAPEL_UNLOCKED and e.COLD_EXPOSURE == 0)
w:play({"west", "west", "west", "west", "take clog", "east",
  {"put clog in partition", expect = "The iron stops speaking"}, "east", "listen"})
assert(e.BH_VISIT_HEARD and e.INQ(e.BH_VISIT_CLOG, e.BH_VISIT_LEAF))
local save = os.tmpname()
local ok, err = pcall(function()
  assert(e.SAVE(save))
  w:play({"west", "take clog", "east", {"listen", expect = "shakes too hard"}})
  assert(e.BH_VISIT_HEARD and e.HELDQ(e.BH_VISIT_CLOG))
  assert(e.RESTORE(save) and e.BH_VISIT_HEARD and e.INQ(e.BH_VISIT_CLOG, e.BH_VISIT_LEAF))
  w:play({{"listen to sill", expect = "let someone choose whether to answer"},
    "west", "west", "west", "west",
    {"look at drawing", expect = "palms are flat"}, "west", "south"})
  assert(e.HERE == e.SANITARIUM_GATE)
end)
os.remove(save)
assert(ok, err)
for i, step in ipairs(ward_route) do
  if i == #ward_route then
    local lore = e.PATIENT_LORE
    has(w:command("greet patient"), "holds up its palm at the same height")
    assert(e.PATIENT_LORE == lore)
  end
  w:play({step})
end
has(w.output, "a copy outside Blackwood")
has(w.output, coda)
assert(w.finishes == 1 and e.GAME_WON)

local other = Walk.new(story, 97)
e = other.env
other:play({"south", "east", "east", "pull canvas hood", "south", "south",
  "west", "take iron tag", "east", "put canvas hood on boundary bell", "take canvas hood",
  "north", "north", "west", "west", "north", "north", "east", "east", "east", "east",
  {"put iron tag under partition", expect = "Something hard would make the same noise"},
  {"put canvas hood under partition", expect = "The iron stops speaking"}})
assert(e.HELDQ(e.BH_STABLE_STORE_PROP) and e.INQ(e.BH_COVERED_WALK_PROP, e.BH_VISIT_LEAF))
assert(not e.BH_VISIT_HEARD and e.INQ(e.BH_VISIT_CLOG, e.BH_VISIT_SHOES))
other:play({"east", {"rub sill", expect = "which side of the sill your hand was on"},
  "west", {"take canvas hood", expect = "wooden heel goes straight back onto the iron"},
  "east", {"listen", expect = "shakes too hard"}})
assert(e.HELDQ(e.BH_COVERED_WALK_PROP) and e.BH_VISIT_HEARD)

local original = Walk.new(story, 97)
original:play(ward_route)
lacks(original.output, coda)
assert(original.finishes == 1 and original.env.GAME_WON and not original.env.BH_VISIT_HEARD)
print("ok - visiting passage: seven connected rooms, noisy experiment, two real pads, durable memory, optional witness and ending, restore")
