local Walk = require("tests.story_walk")
local w = Walk.new("books.station-minus-one.station-minus-one")
local e = w.env
local function has(text, what) assert(text:find(what, 1, true), text) end
local function quiet(text)
  for _, fragment in ipairs({"Two heel taps", "Cold everywhere isn't a reading", "You've half a minute",
    "lifts her boot", "spring closes the gate"}) do
    assert(not text:find(fragment, 1, true), text)
  end
end
local function at(room) assert(e.HERE == e[room], room .. ": " .. w.output) end
local function worker(room) assert(e.LOC(e.SN_CALDER) == e[room]) end

-- The glazing rooms connect two addresses from the original annex.
w:play({"west", "north", "west", "north", "up",
  {"ring work bell", expect = "Start with a real reading"},
  "east", {"look under felt rolls", expect = "faint grey line"}, "take ribbon",
  {"feel ribbon", expect = "different heights"},
  "north", {"listen to porcelain comb", expect = "hear milk drip"},
  "north", {"look under handrail", expect = "three different colours"},
  "take rubber wedge", "north"})
at("SN_GLASS_TURN")
w:play({{"put wedge in notch", expect = "lower edge covers it"},
  {"northeast", expect = "Set the lower safety notch"},
  "southwest", {"read painted line", expect = "low mark just says HERE"},
  "south", "south", "down", "south", "east", "south", "take puck",
  "east", "east", "put puck in cradle", "push stud", "take puck",
  "west", "west", "north", "west", "north", "up"})
at("SN_GLASS_LANDING")
assert(e.LOOP_OBSERVED)

-- First call without the ribbon. It is a real missed inspection, not a
-- menu gate or a speech trigger. Calder can answer from the test grille.
w:play({{"ring bell", expect = "give me something I can see move"}, "north"})
has(w:command("examine test grille"), "Two heel taps")
worker("SN_GLASS_WATCH")
has(w:command("talk to Calder"), "one end high and the other low")
has(w:command("wait"), "Cold everywhere isn't a reading")
assert(not e.SN_GLASS_MEASURED and e.SN_GLASS_PHASE == 0)
worker("SN_GLASS_LANDING")
w:play({{"put puck on grille", expect = "not the ceramic puck"},
  {"put forked ribbon on grille", expect = "blows back over your knuckles"},
  {"listen to ribbon", expect = "being blown away"}, "south",
  {"knock on work bell", expect = "give me something I can see move"}})
worker("SN_GLASS_LANDING")

-- Calibrated round proceeds while offstage. Returning to the grille later
-- reveals a new pencil mark, but the missed hold doesn't open the shortcut.
quiet(w:command("down"))
for _ = 1, 4 do quiet(w:command("wait")) end
assert(e.SN_GLASS_MEASURED and e.SN_GLASS_PHASE == 0 and not e.SN_WEDGE_SEATED)
w:play({"up", "north", {"look in grille", expect = "pencilled a low arrow"},
  "south", "ring work bell", "north"})
has(w:command("listen to ribbon"), "Two heel taps")
w:play({"north", "northeast"})
has(w:command("look at gate"), "You've half a minute")
at("SN_GLASS_TURN")
worker("SN_GLASS_TURN")
assert(e.SN_GLASS_PHASE == 3 and not e.SN_WEDGE_SEATED)

local save = os.tmpname()
local ok, err = pcall(function()
  assert(e.SAVE(save))
  -- The round ends without us, even if we ask to wait twice in the same
  -- room. The observation at the notch becomes truthful again.
  has(w:command("wait") .. w:command("wait"), "Calder has to lift her boot")
  w:play({{"feel notch", expect = "Only the lower lip"}})
  assert(e.RESTORE(save) and e.SN_GLASS_PHASE == 3)
  at("SN_GLASS_TURN")
  worker("SN_GLASS_TURN")

  w:play({{"put wedge in notch", expect = "tread is clear northeast"},
    "northeast", "southwest", {"take wedge", expect = "still holding the spring"},
    {"put rubber wedge in safety notch", expect = "gate doesn't move"}})
  assert(e.SN_WEDGE_SEATED and e.LOC(e.SN_GLASS_WEDGE) == e.SN_GLASS_NOTCH)
  w:play({{"feel safety notch", expect = "rubber bulges"}})
  assert(e.SN_GLASS_PHASE == 0)
  worker("SN_GLASS_LANDING")
  w:play({"northeast", "southwest"})
  at("SN_GLASS_TURN")
  assert(e.SAVE(save))
  w:play({{"take wedge", expect = "gate shuts"},
          {"northeast", expect = "Set the lower safety notch"},
          "south", "south", "south", "west", "down"})
  at("SN_TRAY2")
  assert(e.RESTORE(save) and e.SN_WEDGE_SEATED)
  w:play({"northeast", "east", "south", "east", "south", "east", "south", "east", "north"})
  at("LOWER_PLATFORM")
  local ending = w:command("push rescue switch")
  has(ending, "ENDING: THE EXTRA STOP")
  has(ending, "Calder lets herself sit down.")
end)
os.remove(save)
assert(ok, err)
print("ok - a worker walks offstage, the missed measurement persists, the spring gate is reversible and the old rescue choice remains")
