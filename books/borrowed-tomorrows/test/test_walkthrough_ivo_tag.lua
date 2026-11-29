local Walk = require("tests.story_walk")
local module = "books.borrowed-tomorrows.borrowed-tomorrows"
local w = Walk.new(module)
local e = w.env
local function at(object, room)
  assert(e.LOC(e[object]) == e[room], object .. " is not in " .. room .. "\n" .. w.output)
end

w:play({"open cabinet", "take leaf", "west",
  {"put leaf in rack", expect = "low slots take thin tags"},
  "south", {"south", expect = "a small wheel"},
  {"talk to Ivo", expect = "last letter won't stay put"},
  {"sit on stool", expect = "lands on the step"},
  {"sit on stool", expect = "Both heels reach the floor"}, "take tag",
  {"give tag to boy", expect = "the next person will just have to ask me"}})
at("BT_OPEN_TAG", "ADVENTURER")
at("BT_IVO", "BT_SCRIBES_STEP")
at("LEAF", "ADVENTURER")
w:play({"north", "north", {"put tag in rack", expect = "Leave it that way"},
  {"talk to Ivo", expect = "don't think the wood needs to know it"},
  {"close rack", expect = "The rack has no door"},
  {"look in rack", expect = "lifted by either corner"}})
at("BT_OPEN_TAG", "BT_NAME_RACK")
at("BT_IVO", "BT_WITNESS_PORCH")

local save = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(save))
  w:play({{"take tag", expect = "goes back to his letters"}, "south",
    {"south", expect = "Ivo, a boy"}})
  at("BT_OPEN_TAG", "ADVENTURER")
  at("BT_IVO", "BT_SCRIBES_STEP")
  assert(e.RESTORE(save))
  at("BT_OPEN_TAG", "BT_NAME_RACK")
  at("BT_IVO", "BT_WITNESS_PORCH")

  -- Zork's READ can implicitly take a portable object. The model must see
  -- that change too, not leave Ivo inspecting an empty slot after the read.
  w:play({{"read tag", expect = "goes back to his letters"}})
  at("BT_OPEN_TAG", "ADVENTURER")
  at("BT_IVO", "BT_SCRIBES_STEP")
  w:play({{"put tag on rack", expect = "The tag clicks"}, "east", "east",
    "put leaf on board", "north", "put leaf in frame",
    {"read leaf", expect = "ready for another hand"}})
  assert(w.finishes == 1 and w.output:find("THE END -- ROOM FOR EVERY NAME", 1, true))
end)
os.remove(save)
assert(ok, failure)

w = Walk.new(module)
e = w.env
w:play({"west", "south", "south",
  {"close stool", expect = "under the seat"},
  {"look under stool", expect = "reach a corner"}, {"take maple tag", expect = "Taken"}})
at("BT_OPEN_TAG", "ADVENTURER")
print("ok - Borrowed Tomorrows stool alternatives, reader movement, tag restore and ending")
