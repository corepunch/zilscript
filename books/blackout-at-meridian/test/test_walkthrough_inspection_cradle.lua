local Hero = require("books.blackout-at-meridian.test.hero")
local h = Hero.new(97)
local w, e = h.w, h.env
w:play({"north","take rescue strap","tie strap to rails","rescue tram","east",
  "turn inspection lamp","pull lever","south","east",{"examine pin", expect = "two short bands"},
  "take pin","down",{"examine sheave", expect = "resting level"}, "up","in",
  {"examine tool cup", expect = "ready to roll"},
  {"put pin in keeper", expect = "both holes"}, {"ask Salma about keeper", expect = "can't take the chalk"},
  "pull travel handle"})
assert(e.MD_CAGE_PHASE == 1 and not e.MD_CAGE_LOW and not e.MD_CAGE_HIGH)
local file = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(file))
  w:play({{"take pin", expect = "Leave the keeper pinned"},
    {"wait", expect = "The tube stays put"}, {"wait", expect = "upper sill is level now"}})
  assert(e.MD_CAGE_HIGH)
  assert(e.RESTORE(file) and e.MD_CAGE_PHASE == 1)
  assert(e.LOC(e.MD_CAGE_PIN) == e.MD_CAGE_KEEPER)
  w:play({{"wait", expect = "The tube stays put"}, {"wait", expect = "upper sill is level now"}})
  assert(e.LOC(e.MD_CHALK_TUBE) == e.MD_TOOL_CUP)
end)
os.remove(file)
assert(ok, failure)
w:play({{"examine tube", expect = "surveyor's chalk"}, "take tube", "out",
  {"examine return chain", expect = "request"},
  "east", {"examine safety net", expect = "Nothing is in it now"}, "north",
  {"ring hand bell", expect = "one open hand"}, "put tube on survey bench", "west",
  {"read sight plate", expect = "the sill and cage are level"}, "down",
  {"touch handrail", expect = "just enough warmth"}, "east", "up", "pull call chain", "north", "wait", "wait"})
assert(e.HERE == e.RELAY and e.MD_CAGE_LOW and e.LOC(e.MD_CHALK_TUBE) == e.MD_INSPECTION_BENCH)
h:force(100) -- Keep the original city test deterministic; the hoist uses no dice.
h:finishCity(2)
assert(w.finishes == 1 and w.output:find("Salma draws the mark", 1, true))
print("ok - the inspection cradle really moves, secured cargo saves/restores, and the walk-back and coda stay optional")
