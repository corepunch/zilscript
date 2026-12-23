local Walk = require("tests.story_walk")
local story = "books.station-minus-one.station-minus-one"
local function has(text, fragment) assert(text:find(fragment, 1, true), text) end
local function lacks(text, fragment) assert(not text:find(fragment, 1, true), text) end

local function repair(offer, recheck)
  local w = Walk.new(story)
  local e = w.env
  w:play({"west", "take puck", "east", "east", "put puck in cradle", "push stud", "take puck",
    "west", "north", "east", "north", {"listen", expect = "ventilation"}, "east", "east", "sw",
    {"climb on wagon", expect = "before the wheels can find the floor"},
    {"look under wagon", expect = "strip of blue twill"},
    {"feel twill", expect = "put your wrist under the drawbar"},
    {"put puck on drawbar", expect = "bend around the toe"},
    {"search wagon", expect = "its edge comes down like a blade"},
    "ne", "west", "west", "south", "take sling", "north", "east", "east", "sw",
    {"put sling on drawbar", expect = "out of the opening"}})
  local file = os.tmpname()
  local ok, err = pcall(function()
    assert(e.SAVE(file))
    w:play({{"pull on sling", expect = "single click"}, "take twill", "untie sling", "lower drawbar"})
    assert(not e.SN_BOGIE_HIGH and e.HELDQ(e.SN_BOGIE_TWILL))
    assert(e.RESTORE(file))
    assert(not e.SN_BOGIE_HIGH and e.INQ(e.SN_BUNK_PROP, e.SN_BOGIE_DRAWBAR))
    assert(e.INQ(e.SN_BOGIE_TWILL, e.SN_BOGIE_FRAME))
    local down = w:command("look")
    has(down, "across the only dry recess")
    has(down, "The free end of the leather sling lies outside the frame.")
    lacks(down, "The caught pawl")
    w:play({{"raise drawbar", expect = "single click"}, "take strip", "untie sling", "take sling",
      "ne", "west", "west", "north",
      {"look", expect = "counting the teeth on a receipt"},
      {"ask Venn about twill", expect = "down by the bogies"},
      {"examine Venn", expect = "her cuff somebody has cross-stitched"},
      {"show twill to Venn", expect = "I can turn this sleeve down again"}})
    assert(e.HELDQ(e.SN_BOGIE_TWILL))
    if offer then
      w:play({{"give twill to Venn", expect = "I can leave the other sleeve alone now"},
        {"examine Venn", expect = "already more blue than grey"},
        {"talk to Venn", expect = "thread just reaches"},
        "south", {"north", expect = "she stops and lets the fold go slack"}})
      assert(e.SAVE(file) and e.RESTORE(file))
      assert(e.INQ(e.SN_BOGIE_TWILL, e.SN_CLAIM_PORTER))
      assert(not e.INQ(e.SN_CLAIM_TAG, e.SN_CLAIM_CUBBY))
      if recheck then
        lacks(w:command("take twill"), "Taken.")
        lacks(w:command("inventory"), "strip of blue twill")
      end
    end
    w:play({"south", "south", "west"})
    assert(e.HERE == e.LOWER_PLATFORM, w.output)
  end)
  os.remove(file)
  assert(ok, err)
  return w
end

for _, case in ipairs({
  {"push rescue switch", "ENDING: THE EXTRA STOP", "new blue hem rests on a child's shoulder"},
  {"push quarantine latch", "ENDING: OUTSIDE THE TIMETABLE", "Venn turns down the repaired cuff"},
}) do
  local donated = repair(true, true)
  local out = donated:command(case[1])
  has(out, case[2])
  has(out, case[3])
  local held = repair(false)
  assert(held.env.HELDQ(held.env.SN_BOGIE_TWILL))
  out = held:command(case[1])
  has(out, case[2])
  lacks(out, case[3])
end

print("ok - bogie guard, reversible drawbar, actual reused sling, retained SHOW / delivered GIVE, both optional and original endings, save/restore")
