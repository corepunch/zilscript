local Hero = require("books.blackout-at-meridian.test.hero")
local h = Hero.new(71)
local e, w = h.env, h.w

w:play({"north","take rescue strap","tie strap to rails","rescue tram","east",
 "turn inspection lamp","pull lever","west","west","down","east","north","east",
 {"touch red rail cord", expect = "stones underfoot"},"south",
 {"examine slanting rack", expect = "chalked the word CLOTH"},"take willow crook","north","east"})
assert(e.HERE == e.MD_REACH_GALLERY and e.MD_PENNANT_STARTED)
assert(e.LOC(e.MD_RIVER_PENNANT) == e.MD_RIVER_CHANNEL)
local file = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(file))
  w:play({{"examine main current", expect = "white pennant is visible"},
    {"take white pennant", expect = "beyond your reach"},
    {"snag pennant with crook", expect = "catches the mended loop"}})
  assert(e.LOC(e.MD_RIVER_PENNANT) == e.WINNER)
  w:play({"north",{"touch last stone", expect = "colder than a hand"},"east",
    {"show pennant to Nabil", expect = "White for standing room"},
    {"give pennant to Nabil", expect = "arm by the pier stone"}})
  assert(e.LOC(e.MD_RIVER_PENNANT) == e.WINNER)
  assert(e.RESTORE(file))
  w:play({{"examine white pennant", expect = "different colour"},"listen", "south",
    {"examine backflow pool", expect = "comes round the corner"},
    {"examine backflow pool", expect = "far half of the pool"}})
  assert(e.LOC(e.MD_RIVER_PENNANT) == e.MD_EDDY_VIEW)
  w:play({{"take pennant", expect = "beyond your reach"},"south","listen","listen",
    {"examine wire basket", expect = "easy to lift out by hand"},"take pennant"})
  assert(e.LOC(e.MD_RIVER_PENNANT) == e.WINNER)
end)
os.remove(file)
assert(ok, failure)

w:play({"east",{"examine boot planter",expect="come up through an eyelet"},"north",
 {"north",expect="latched from the far side"},{"examine turn gate",expect="stays latched"},
 {"put pennant on signal arm",expect="Wind draws the white cloth out"},
 "take pennant","examine signal arm","listen"})
assert(not e.MD_LOW_WALK_OPEN, "withdrawing the pennant before the warden sees it must cancel the opening")
w:play({"put pennant on signal arm","south","listen","examine planter"})
assert(e.MD_LOW_WALK_OPEN and e.LOC(e.MD_NABIL) == e.MD_SIGNAL_APRON)
assert(not w.output:find("Nabil sees", 1, true))
w:play({"north",{"ask Nabil about gate",expect="It'll stay open"},
 {"examine turn gate",expect="tied the open gate"},"north","south","north","west","west",
 "south","west","south","up","east","east"})
assert(e.HERE == e.RELAY)
h:finishCity(2)
assert(w.finishes == 1 and w.output:find("Nabil leads the last two people", 1, true) and e.LAST_ROLL == 0)
print("ok - current moves the same pennant, early snag and delayed recovery, bidirectional gate, offstage save and no-roll city ending")
