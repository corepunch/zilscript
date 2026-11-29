local Walk = require("tests.story_walk")
local module = "books.the-midnight-ledger.the-midnight-ledger"
local w = Walk.new(module)
local e = w.env
local function where(thing, place)
  assert(e.LOC(e[thing]) == e[place], thing .. " expected in " .. place .. "\n" .. w.output)
end
local function untouched()
  assert(not e.SCALE_SEEN and not e.LEDGER_READ and not e.CAB_SEEN and
         not e.SEAL_SEEN and not e.REG_READ and not e.CASE_READY and not e.CASE_DONE)
end

w:play({"east", "east", "east", "down", "east", "east",
  {"read door notice", expect = "Only what you saw"}, "north",
  {"read draft statement", expect = "I SAW THE PORTER GO OUT"},
  {"take statement", expect = "It's her draft"},
  {"tell Nell about statement", expect = "Try looking through it first"},
  {"look through sight slot", expect = "can't see the hand"},
  {"tell Nell about slot", expect = "There's a way round behind the wall"},
  {"open slot", expect = "not a window"}, "east",
  {"rub rust streak", expect = "isn't the orange oil"}, "down",
  {"examine low handrail", expect = "see the slot from the back"},
  {"look through slot", expect = "top of a much broader open bay"}, "east",
  {"examine swinging rack", expect = "nothing inside the cuff"},
  {"push rack", expect = "a little farewell"}})
where("LDG_NELL", "LDG_WITNESS_LOOKOUT")
untouched()

local path = os.tmpname()
local ok, why = pcall(function()
  assert(e.SAVE(path))
  w:play({{"pull rack", expect = "as if it had just come back"}, "west", "up", "west",
    {"look through slot", expect = "wet grey cuff"}})
  assert(e.RESTORE(path))
  where("LDG_NELL", "LDG_WITNESS_LOOKOUT")
  w:play({{"look", expect = "clear of the slot"}, "west", "up", "west",
    {"look through slot", expect = "a white seam"},
    {"tell Nell about slot", expect = "If I only leave the right part"},
    {"read draft", expect = "crossed through once"},
    {"tell Nell about slot", expect = "can't see"},
    "east", "down", "east", "north", {"examine ledge", expect = "a shallow groove"},
    {"read copy", expect = "I DID NOT SEE A HAND OR A FACE"},
    "take copy", {"tell Nell about copy", expect = "That one's for him"},
    {"put copy on ledge", expect = "copy ledge"}, "take copy"})
  where("LDG_NELL", "LDG_COPY_HATCH")
  where("LDG_NELL_COPY", "ADVENTURER")
  untouched()
  -- Cross the old archive and exhaust the paper-as-evidence mistake.
  w:play({"west", "up", "southwest", "down", "west", "north", "west", "west", "west",
    {"give copy to Venn", expect = "Don't turn it into evidence"},
    {"turn panel", expect = "WHEN is blank"}, "south", "east",
    {"give copy to Ives", expect = "She left my name out of the right sentence"},
    {"tell Ives about copy", expect = "Read that last line twice"}})
  where("LDG_NELL_COPY", "ADVENTURER")
  untouched()
  -- Only the actual evidence arms the original tabs. The wrong one still fails.
  w:play({"west", "north", "west", "examine scale", "east", "east", "read midnight ledger",
    "examine key cabinet", "north", "examine syndicate seal", "south", "west",
    "north", "read shift register", "south", "turn panel",
    {"turn Ives tab", expect = "finding unsigned"},
    {"turn Orr tab", expect = "read Nell's last line aloud"}})
  assert(w.finishes == 1 and w.output:find("THE END: THE WEIGHT OF THE RECORD", 1, true))
end)
os.remove(path)
assert(ok, why)

-- Arrive from the archive and reverse an initially incorrect order.
w = Walk.new(module)
e = w.env
w:play({"north", "east", "east", "east", "south", "east", "up", "northeast",
  "down", "east", {"take copy", expect = "can't see"}, "south", "push rack",
  "west", "up", "west", {"look through slot", expect = "white seam"},
  {"tell Nell about slot", expect = "Can you put back whatever was there?"},
  "east", "down", "east", "pull rack", "west", "up", "west",
  "look through slot", {"tell Nell about draft", expect = "She strikes through her sentence"}})
where("LDG_NELL", "LDG_COPY_HATCH")
untouched()
print("ok - Midnight Ledger witness passage, competing angles, active speaker, physical copy, restore, reversal and original finding")
