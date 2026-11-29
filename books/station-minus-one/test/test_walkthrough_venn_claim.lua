local Walk = require("tests.story_walk")
local w = Walk.new("books.station-minus-one.station-minus-one")
local e = w.env
local function has(text, what) assert(text:find(what, 1, true), text) end
local function no_offer(text) assert(not text:find("I'll enter the number", 1, true), text) end
local function at(room) assert(e.HERE == e[room], room .. ": " .. w.output) end
local function tag_at(holder) assert(e.LOC(e.SN_CLAIM_TAG) == e[holder]) end

-- Both branches are real stairways into the six-room district.
w:play({"west", "north", "east", "south", "west", "down",
        {"walk across footplate", expect = "one step click"}, "south",
        {"look behind brass hook", expect = "little brass heel tag"}, "take heel tag",
        {"look behind hook", expect = "pocket-shaped ring"}, "west",
        {"feel blotter", expect = "pale part is dry"}, "west",
        {"look under low pan", expect = "smaller heel"},
        {"put tag on low pan", expect = "doesn't weigh what it records"}, "take tag",
        "north", {"look behind split receipt", expect = "DON'T TAKE MY COAT"}, "east"})
at("SN_CLAIM_OFFICE")
assert(not e.SN_CLAIM_PENDING and not e.SN_CLAIM_OFFERED)
no_offer(w:command("wait"))
w:play({"east", "up", "east", "north", "west", "south", "take puck",
        "east", "east", "put puck in cradle", "push stud", "take puck",
        "west", "west", "north", "east", "south", "west", "down", "west"})
at("SN_CLAIM_OFFICE")
assert(e.LOOP_OBSERVED and e.SN_CLAIM_PENDING)

local save = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(save))
  local exam = w:command("examine Venn")
  has(exam, "cross-stitched")
  local _, n = exam:gsub("I'll enter the number", "")
  assert(n == 1 and e.SN_CLAIM_OFFERED and not e.SN_CLAIM_PENDING, exam)
  w:play({{"examine porter", expect = "one sleeve left"}})
  no_offer(w.output)

  -- This time catch the interruption on an ordinary examination of the
  -- cubby, rather than on the speaker's own action.
  assert(e.RESTORE(save) and e.SN_CLAIM_PENDING)
  local notice = w:command("look in cubby")
  has(notice, "There is a pale patch")
  has(notice, "I'll enter the number")

  -- Missing the one automatic opening does not remove the bargain.
  assert(e.RESTORE(save))
  no_offer(w:command("east"))
  assert(e.SN_CLAIM_OFFERED and not e.SN_CLAIM_PENDING)
  no_offer(w:command("wait"))
  no_offer(w:command("west"))
  w:play({{"talk to Venn", expect = "isn't the same as showing"},
        {"show puck to keeper", expect = "haven't brought a heel tag"},
        {"give tag to Venn", expect = "Hold up the back first"},
        {"show heel tag to Venn", expect = "Still oily"}, "south",
        {"put puck on pad", expect = "doesn't fit it"},
        {"put tag on felt blotter", expect = "oily side down"},
        {"press felt blotter", expect = "two little heel marks"}, "take tag",
        {"read tag", expect = "COUNT FEET, NOT WEIGHT"}, "north",
        {"give heel tag to Venn", expect = "Hold up the back first"},
        {"put tag in claim cubby", expect = "only Venn can enter"},
        {"show heel tag to Venn", expect = "Two sets of feet"}})
  tag_at("ADVENTURER")
  assert(e.HELDQ(e.TEST_PUCK) and e.SN_CLAIM_TAG_SHOWN)
  w:play({{"give heel tag to keeper", expect = "No need to add their names"}})
  tag_at("SN_CLAIM_CUBBY")
  assert(e.SAVE(save))

  w:play({"west", "south", "down", {"read late docket", expect = "TWO PEOPLE"},
          "up", "north", "east", {"take tag", expect = "You can change your mind"},
          "west", "south", "down"})
  assert(not w:command("read late docket"):find("TWO PEOPLE", 1, true))
  assert(e.RESTORE(save))
  at("SN_CLAIM_OFFICE")
  tag_at("SN_CLAIM_CUBBY")
  w:play({{"talk to Venn", expect = "I didn't put a name on either one"},
        "west", "south", "down", {"read late docket", expect = "TWO PEOPLE"},
        "east", "east", "east", "north", "west", "north", "north", "north", "east"})
  at("LOWER_PLATFORM")
  local ending = w:command("push quarantine latch")
  has(ending, "ENDING: OUTSIDE THE TIMETABLE")
  has(ending, "TWO PEOPLE where the form asked for pieces")
end)
os.remove(save)
assert(ok, failure)
print("ok - visible claim, one interruption, material showing vs giving, withdrawal, old route and archived ending")
