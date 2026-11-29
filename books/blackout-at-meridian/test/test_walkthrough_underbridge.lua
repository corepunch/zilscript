local Hero = require("books.blackout-at-meridian.test.hero")
local h = Hero.new(73)
local w,e = h.w,h.env
w:play({"north",{"down", expect="passengers need you"},
  {"examine boy",expect="wet yellow sleeve"},
  {"ask chief about boy",expect="yellow sleeves"},
  "take rescue strap","tie strap to rails","rescue tram",
  {"look under bridge",expect="stair runs down"},
  {"ask chief about boy",expect="down the stair"},"down",
  {"examine foil",expect="one little shoulder"},
  {"take foil",expect="rung pins one corner"},{"east",expect="trying to turn his wet sleeve"},
  {"talk to boy",expect="hold mine"},
  {"ask boy about tram",expect="I could see your glove"},
  {"read handover slate",expect="RELEASE FOOT BRAKE"},"north",
  {"look under cot",expect="one red spoke"},
  {"examine red handwheel",expect="make out three spokes"},
  {"take red handwheel",expect="mouth of the hatch is too narrow"},
  {"put wheel on cot",expect="don't have the red handwheel"},
  {"push cot",expect="foot brake checks"},
  {"stand on cot",expect="canvas slowly stops"},
  {"look",expect="you are on the cot"},
  {"east",expect="step off the cot"},
  {"pull foot brake",expect="ready to roll"},
  {"push cot",expect="while standing on it"},
  {"walk across cot",expect="still on the cot"},
  {"get off cot",expect="down onto the dry boards"},
  {"push cot",expect="old hatch is clear"},
  {"examine hatch",expect="handwheel lies inside"},
  {"take red handwheel",expect="Taken"},"south",
  {"show red handwheel to boy",expect="I can help someone"},"north"})
assert(e.LOC(e.MD_ESCAPE_WHEEL) == e.WINNER and e.LOC(e.WINNER) == e.MD_COT_ROOM)
w:play({"west",{"touch folded blankets",expect="if you stay still"},"north",
  {"walk across white prints",expect="place to turn"},"southeast",
  {"read grease card",expect="TOP RELAY IS STILL RED"},"north",
  {"turn white valve",expect="protects this dry walk"},"east",
  {"pull canvas loop",expect="seam holds"},"south",
  {"touch flat slate",expect="feels just as solid"},"west",
  {"touch bright tile",expect="feet stop feeling"},"north","north","west","north","north",
  {"examine round bench",expect="see both ends"},
  "east",{"walk across bootprint",expect="without getting any closer"},"east",
  {"read square stem",expect="Fit the red handwheel"},
  {"put wheel on square stem",expect="fits all four faces"},
  {"turn handwheel",expect="let the relay crew give the all-clear"},
  {"northwest",expect="escape still has its bar"}})
assert(e.HERE == e.MD_HANDWHEEL_ARCH and not e.MD_UNDERBRIDGE_OPEN)
local file = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(file))
  w:play({"take wheel","drop wheel","take wheel","put wheel on stem"})
  assert(e.RESTORE(file) and e.LOC(e.MD_ESCAPE_WHEEL) == e.MD_DOOR_STEM)
end)
os.remove(file)
assert(ok, failure)
w:play({"west","south","south","west","south","west","up","east",
  "turn inspection lamp","pull lever","west","down","east","south","east",
  "north","northwest","east",{"turn handwheel",expect="dry way to River Stairs is open"},
  {"talk to boy",expect="low handhold"},{"look",expect="practising offering a hand"},"northwest",
  {"examine door",expect="bar is clipped upright"},"southeast",
  {"turn square stem",expect="already clipped open"},"northwest","east","east"})
assert(e.HERE == e.RELAY and e.MD_UNDERBRIDGE_OPEN)
h:finishCity(1)
assert(w.finishes == 1 and w.output:find("someone smaller",1,true) and e.LAST_ROLL == 0)
print("ok - bridge floor hatch has visible but blocked contents, keeps vehicle/gear state through restore, and opens a true optional route without skipping relay")
