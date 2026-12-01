local Walk = require("tests.story_walk")
local w = Walk.new("books.borrowed-tomorrows.borrowed-tomorrows")
local e = w.env
local function has(text, fragment)
  assert(text:find(fragment, 1, true), text)
end
local function quiet(text)
  assert(not text:find("Two more lines", 1, true)
     and not text:find("A reply skims down", 1, true), text)
end
local function at(room)
  assert(e.HERE == e[room], room .. ": " .. w.output)
end
local function signal_is(phase)
  assert(e.BT_LOW_WINDOW_PHASE == phase)
end

-- Approach from the old roof route, by ear and then by sight.
w:play({"east", "north", "east", "south", "east", "east", "south",
        "knock on louver bell", "west", "lower bell guard", "west", "south",
        {"open sky shutter", expect = "broad patch of light"}, "east", "east"})
at("BT_STORY_WALL")
w:play({{"examine wall mirror", expect = "shallower notch"}, "down",
        {"look under pegs", expect = "horse with no nose"},
        {"feel pegs", expect = "tiny stairs"}, "take stencil",
        {"read stencil", expect = "NOT EVERYONE IS FINISHED"}, "east"})
at("BT_LOAN_WINDOW")
w:play({{"open blind", expect = "Nobody has sent light"}, "south",
        {"look inside basket", expect = "there is no reply"}, "west", "north",
        {"turn mirror", expect = "pale line leads down"}, "down", "east",
        {"look", expect = "blank rectangle of light"},
        {"put stencil in slot", expect = "white fingernails"}})
signal_is(1)

local save = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(save))
  -- Interrupt the lead-in with an ordinary object action. No fragment is
  -- consumed and a vague wait no longer makes a slip appear.
  quiet(w:command("close blind"))
  signal_is(0)
  quiet(w:command("wait"))
  assert(not e.BT_WINDOW_ANSWERED)
  quiet(w:command("read window slot")) -- a reading attempt cannot arm the watcher
  assert(e.RESTORE(save))
  at("BT_LOAN_WINDOW")
  signal_is(1)
  quiet(w:command("look in slot"))
  has(w:command("look under slot"), "Two more lines")
  signal_is(2)
  quiet(w:command("take stencil"))
  signal_is(0)
  quiet(w:command("wait"))
  assert(not e.BT_WINDOW_ANSWERED)

  -- Set it again, walk out of earshot before the second beat, and let the
  -- event leave a physically retrievable trace with neither line narrated.
  w:play({{"put mask in slot", expect = "white fingernails"}, "west"})
  quiet(w:command("up"))
  quiet(w:command("wait"))
  assert(e.BT_WINDOW_ANSWERED)
  signal_is(0)
  w:play({"south", "east",
          {"search return basket", expect = "caught in its wicker"},
          {"read little reply slip", expect = "Can we do the next one tomorrow?"},
          "take reply slip",
          {"search basket", expect = "fresh pencil mark"}})
  at("BT_BOOK_BRIDGE")
  assert(e.LOC(e.BT_LOW_REPLY) == e.ADVENTURER)
  quiet(w:command("wait"))
  -- Leave both districts through their actual map and use the old ending.
  w:play({"west", "north", "west", "west", "north", "north", "north", "west",
          "south", "west", "open cabinet", "take leaf", "east", "put leaf on board",
          "north", "put leaf in frame"})
  local ending = w:command("read leaf")
  has(ending, "THE END -- ROOM FOR EVERY NAME")
  has(ending, "One window leaves the page open")
end)
os.remove(save)
assert(ok, failure)
print("ok - Borrowed Tomorrows two-moon window, cancellation, restored delayed reply, offstage slip, old ending")

-- Use the exact commands a reader inferred from the room nouns and hints.
local probe = Walk.new("books.borrowed-tomorrows.borrowed-tomorrows")
local function reply(command, text, generic)
  local out = probe:command(command)
  has(out, text)
  assert(not generic or not out:find(generic, 1, true), out)
end

probe:play({"east", "north", "east", "south", "south", "east"})
reply("lower guard", "the people below have not heard the two knocks yet")
probe:play({"east", "north"})
reply("read pad", "open the shutter at Whole-Sky Court")
probe:play({"south"})
reply("ring bell", "Two distinct knocks", "How, exactly")
probe:play({"west"})
reply("lower guard", "You lower it until the ringing goes soft")
reply("examine guard", "The felt rests against the rim now")
reply("lower guard", "The felt is already resting", "You lower it")
probe:play({"west", "south"})
reply("open shutter", "a broad patch of light", "It is already open")
reply("examine shutter", "Beyond the open shutter", "Wait for the louver bell")
reply("close shutter", "The shutter folds in", "It is already closed")
reply("open shutter", "a broad patch of light", "It is already open")
probe:play({"east", "east"})
reply("turn mirror", "A pale line leads down", "You can't spin that")
probe:play({"down", "take card", "east"})
reply("examine window", "The green blind hides the room")
reply("open blind", "Every line of the far sill", "It is already open")
reply("look through pane", "A plain rectangle of light")
reply("put card in window slot", "Two shapes", "already in the window slot")
reply("look through pane", "Two white crescents")
reply("close blind", "You drop the blind gently", "It is already closed")
reply("look through pane", "The green blind hides the room")
print("ok - Borrowed Tomorrows cold parser probes, no duplicate responses, state-aware props")
