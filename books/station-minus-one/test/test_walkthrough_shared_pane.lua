local Walk = require("tests.story_walk")
local story = "books.station-minus-one.station-minus-one"
local function has(text, part) assert(text:find(part, 1, true), text) end
local function visit_pane(w)
  w:play({"west", "north", "east", "east", "north", "up"})
  assert(w.env.HERE == w.env.SN_GOODBYE_PANE)
end
local function return_to_platform(w)
  w:play({"down", "south", "west", "west", "south", "east", "north"})
  assert(w.env.HERE == w.env.LOWER_PLATFORM)
end

local early = Walk.new(story)
visit_pane(early)
assert(not early.env.SN_GOODBYE_MET)
local closed = early:command("look")
has(closed, "Your coat is the only movement in the glass")
assert(early.env.FSETQ(early.env.SN_GOODBYE_NELLA, early.env.INVISIBLE))
return_to_platform(early)

local w = Walk.new(story)
local e = w.env
w:play({"west", "take puck", "east", "east", "put puck in cradle", "push stud", "take puck",
  "west", "west"})
visit_pane(w)
assert(e.LOOP_OBSERVED and e.SN_GOODBYE_MET)
has(w:command("look"), "Nella is waiting beside a child whose schoolbag has one buckle done up and one undone")
w:play({{"read goodbye card", expect = "WAVE LOW"},
  {"show puck to Nella", expect = "shakes her head"},
  {"ask Nella about goodbye", expect = "Your words end against the glass"},
  {"wave at Nella", expect = "copies you"}})
assert(e.SN_GOODBYE_CHOICE == 2 and not e.FSETQ(e.SN_GOODBYE_SASH, e.OPENBIT))
local save = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(save))
  w:play({{"open low sash", expect = "sound of a zipper"},
    {"tell Nella about goodbye", expect = "That's all I want to say"}})
  assert(e.SN_GOODBYE_CHOICE == 1 and e.SN_GOODBYE_WORD_HEARD)
  assert(e.RESTORE(save) and e.SN_GOODBYE_CHOICE == 2 and not e.SN_GOODBYE_WORD_HEARD)
  w:play({"down"})
  assert(e.HERE == e.SN_CURRENT)
  w:play({"up"})
  has(w:command("look"), "small hand rests palm out")
  return_to_platform(w)
  has(w:command("push rescue switch"), "ENDING: THE EXTRA STOP")
end)
os.remove(save)
assert(ok, failure)
print("ok - Shared Pane remains a reachable, reversible scene; quiet and spoken choices restore independently and lead into the retained ending")
