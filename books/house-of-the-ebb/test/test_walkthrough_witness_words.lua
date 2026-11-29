local Walk = require("tests.story_walk")
local w = Walk.new("books.house-of-the-ebb.house-of-the-ebb")
local e = w.env
w:play({"north", {"ask kit about tally sheet", expect = "Read what was written"},
  "west", "look under mug", "east", "east",
  {"rub tally sheet", expect = "lift the ink"}})
assert(not e.TALLY_READ, "touching worn paper doesn't establish whose name was struck")
w:play({{"look behind tally sheet", expect = "different hand"}, "west",
  {"tell Kit about tally sheet", expect = "I couldn't answer for you"},
  "north", "read plate", "up", "east",
  {"knock on bell", expect = "too small to carry"}})
assert(not e.LENS_READY and not e.EBB_ENDING)
w:play({"west", "open shutter", {"turn lens", expect = "empty berth"}, "east",
  {"knock on bell", expect = "One person turning round"},
  {"talk to Kit", expect = "I went anyway"}})
assert(e.LENS_READY and not e.EBB_ENDING)
local save = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(save))
  w:play({{"touch brake", expect = "If you want to say it to me first"},
    {"look", expect = "His hand lies still beside the brake"},
    {"talk to Kit", expect = "I can hear you from here"},
    {"knock on bell", expect = "Kit takes his hand off the brake"},
    {"look", expect = "his hand off the clapper brake"}})
  assert(not e.EBB_ENDING and e.RESTORE(save))
  w:play({{"look", expect = "his hand off the clapper brake"},
    {"ring bell", expect = "THE END: THE SHORE HEARS"}})
  assert(w.finishes == 1 and w.output:find("frightened boy", 1, true))
  w = Walk.new("books.house-of-the-ebb.house-of-the-ebb")
  e = w.env
  assert(e.RESTORE(save))
  w:play({"touch brake", {"pull brake", expect = "THE END: THE LIGHT STAYS"}})
  assert(w.finishes == 1 and w.output:find("You turn toward Kit", 1, true))
end)
os.remove(save)
assert(ok, failure)
print("ok - House of the Ebb testimony, reversals and noncommitting rehearsal before either ending")
