local Walk = require("tests.story_walk")
local story = "books.station-minus-one.station-minus-one"
local function has(text, what) assert(text:find(what, 1, true), text) end
local function lacks(text, what) assert(not text:find(what, 1, true), text) end

local early = Walk.new(story)
early:play({"west", "north", "up", {"feel worn mitten", expect = "a new grey stitch"},
            "north", {"walk across tread", expect = "it doesn't have to cover the sound of you"},
            "east", {"listen to palm marks", expect = "like the glass cooling"},
            "south", {"sit on fold-down seat", expect = "both sides of the window"},
            {"look under seat", expect = "two faces at once"}, "north", "east",
            {"talk to Nella", expect = "can't see any"}, "down", "up"})
assert(early.env.HERE == early.env.SN_GOODBYE_PANE)
assert(not early.env.SN_GOODBYE_MET and early.env.SN_GOODBYE_CHOICE == 0)
local before_proof = early:command("look")
has(before_proof, "Your coat is the only movement in the glass")
lacks(before_proof, "Nella is waiting")

local function ready(stamp)
  local w = Walk.new(story)
  w:play({"east", "east", "east", "east", "east", "north", "west", "north",
          "take call ticket", "south"})
  if stamp then w:play({"put card in date stamp", "push date stamp", "take card"}) end
  w:play({"east", "south", "west", "west", "west", "west", "west",
          "west", "take puck", "east", "east", "put puck in cradle", "push stud", "take puck"})
  if stamp then
    w:play({"east", "east", "east", "turn contact screw", "west", "west", "west"})
  end
  w:play({"west", "west", "north", "up", "east", "north",
          {"east", expect = "so the child can go on holding it"}})
  assert(w.env.HERE == w.env.SN_GOODBYE_PANE and w.env.SN_GOODBYE_MET)
  local arrival = w:command("look")
  has(arrival, "Nella is waiting beside a child whose schoolbag has one buckle done up and one undone")
  lacks(arrival, "Your coat is the only movement")
  return w
end

local w = ready(true)
local e = w.env
w:play({{"read goodbye card", expect = "WAVE LOW"},
        {"show puck to Nella", expect = "shakes her head"},
        {"give ticket to Nella", expect = "nowhere to pass it through"},
        {"show call ticket to Nella", expect = "Nella reads one date and then the other"},
        {"listen to bag", expect = "you don't hear it"},
        {"open schoolbag", expect = "can't reach the strap"},
        {"ask Nella about goodbye", expect = "Your words end against the glass"}})
assert(e.SN_GOODBYE_TICKET_SEEN and e.HELDQ(e.SN_DRAWER_PROP))
assert(e.SN_GOODBYE_CHOICE == 0 and e.STATION_END == 0)
local save = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(save))
  w:play({{"wave at Nella", expect = "copies you"}, {"examine schoolbag", expect = "Only one hand"},
          {"look", expect = "a small hand rests palm out"}})
  assert(e.SN_GOODBYE_CHOICE == 2)
  assert(e.RESTORE(save) and e.SN_GOODBYE_CHOICE == 0)
  w:play({{"open low sash", expect = "sound of a zipper"},
          {"talk to Nella", expect = "somewhere to put a cup"},
          {"tell Nella about goodbye", expect = "That's all I want to say"},
          {"listen to buckle", expect = "space after it"}})
  assert(e.SN_GOODBYE_CHOICE == 1)
  assert(e.SAVE(save))
  w:play({"close sash", "wave at Nella", "open sash",
          {"ask Nella about goodbye", expect = "does not ask the child to practice"},
          "down", "up", {"look", expect = "without anyone supplying it"}})
  lacks(w.output, "so the child can go on holding it")
  assert(e.RESTORE(save) and e.SN_GOODBYE_CHOICE == 1 and e.SN_GOODBYE_WORD_HEARD)
  assert(e.HELDQ(e.SN_DRAWER_PROP) and not e.INQ(e.SN_DRAWER_PROP, e.SN_LEDGER_PROP))
  -- She remembers the same exchange on the older line. Traverse both
  -- links and still make the existing switch decision.
  w:play({"down", "north", "west", "west", "west", "south", "pull signal handle",
          {"listen to Nella", expect = "She has her word ready"},
          "north", "east", "east", "east", "south", "up",
          "west", "west", "south", "down", "south", "east", "north"})
  local ending = w:command("push rescue switch")
  has(ending, "ENDING: THE EXTRA STOP")
  has(ending, "the one word she chose for arriving")
end)
os.remove(save)
assert(ok, failure)

local other = ready(false)
other:play({{"show call ticket to Nella", expect = "pencilled line about the tea things"},
            {"wave at Nella", expect = "copies you"},
            {"wave at Nella", expect = "both your hands get there together"},
            "west", "west", "south", "down", "south", "east", "north"})
local ending = other:command("push quarantine latch")
has(ending, "ENDING: OUTSIDE THE TIMETABLE")
has(ending, "a small palm stays up until the train has gone")
lacks(ending, "“Home,” says the child")
print("ok - Shared Pane: near/far sight, one first meeting, old actual ticket, word or wave under both berth decisions, saves")

-- The two less intuitive pairings are real, too: a quiet welcome and a
-- spoken goodbye to the train that is not brought into this station.
for _, case in ipairs({
  { "wave to Nella", "push rescue switch", "the same small flat hand" },
  { "say goodbye", "push quarantine latch", "a voice finds the gap after the answering note" },
}) do
  local sample = Walk.new(story)
  sample:play({"west", "take puck", "east", "east", "put puck in cradle",
    "push stud", "west", "west", "north", "up", "north", "east", "east",
    {"look in sash", expect = "the glass doesn't hide hands"}, "open sash",
    {"listen", expect = "loose buckle hits the glass"}, case[1], "west", "west",
    "south", "down", "south", "east", "north"})
  has(sample:command(case[2]), case[3])
end
