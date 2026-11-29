local Hero = require("books.blackout-at-meridian.test.hero")
local h = Hero.new(71)
local e, w = h.env, h.w
w:play({"north","take rescue strap","tie strap to rails","rescue tram","east",
  "turn inspection lamp","pull lever","west","west","west","west","west",
  "north","east","north","east","east",{"touch peg hooks", expect = "rounded on the underside"},
  "east",{"examine bell mould", expect = "lined both vise jaws"}})
assert(e.HERE == e.MD_BELL_BENCH)
w:play({{"examine practice bell", expect = "bare rim"}})
assert(e.MD_BELL_NOTICED and e.LOC(e.MD_EDDA) == e.MD_BELL_BENCH, ("noticed=%s loc=%s bench=%s"):format(tostring(e.MD_BELL_NOTICED),tostring(e.LOC(e.MD_EDDA)),tostring(e.MD_BELL_BENCH)))
local file = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(file))
  w:play({{"take practice bell", expect = "Taken."},
    {"show bell to Edda", expect = "bare rim"},
    {"give bell to Edda", expect = "Don't give it to me"}})
  assert(e.LOC(e.MD_EDDA) == e.MD_REHEARSAL_TURN and e.LOC(e.MD_PRACTICE_BELL) == e.WINNER)
  assert(e.RESTORE(file))
  assert(e.LOC(e.MD_EDDA) == e.MD_BELL_BENCH)
  w:play({"north", {"touch cutter", expect = "as thin as an eyelid"}, "take felt pad", "listen"})
  assert(not w.output:find("I’ll wait by", 1, true) and not w.output:find("I'll wait by", 1, true))
  assert(e.LOC(e.MD_EDDA) == e.MD_REHEARSAL_TURN and e.LOC(e.MD_PRACTICE_BELL) == e.MD_BELL_BENCH)
end)
os.remove(file)
assert(ok, failure)
w:play({"south","take practice bell","east",
  {"knock on sink", expect = "hollow tick"},"south",
  {"ring bell", expect = "thin, sharp note"},"south",
  {"ask Mina about bell", expect = "didn't know which feet"},
  {"give bell to Mina", expect = "You keep the bell"},
  {"put felt pad in bell", expect = "flexes around the rim"},
  {"give bell to Mina", expect = "Ring it by the curtain"},
  {"show bell to Mina", expect = "measures the handle"},
  "north",{"listen to curtain", expect = "creak from the drain"},
  {"show bell to Edda", expect = "try a ring here"},
  {"ring bell", expect = "I'm still here"}, "west",
  {"walk across green stripe", expect = "From the other side"},
  "east", "south", {"give bell to Mina", expect = "hangs it where she can reach"},
  {"examine bell hook", expect = "leaves room for her knuckles"},
  {"ring bell", expect = "Now we can go"},
  {"take felt pad from bell", expect = "Taken."},
  {"ring bell", expect = "thin, sharp note"}})
assert(e.LOC(e.MD_FELT_PAD) == e.WINNER and e.LOC(e.MD_PRACTICE_BELL) == e.MD_REHEARSAL_HOOK)
w:play({{"put felt pad in practice bell", expect = "flexes around the rim"},
 "up","south","west","south","west","south","east","east","east","east","east"})
assert(e.HERE == e.RELAY)
h:finishCity(1)
assert(w.finishes == 1 and w.output:find("Mina gives her little bell one low note", 1, true))
assert(e.LAST_ROLL == 0)
print("ok - optional bell rehearsal preserves physical contents, answers show versus give, and follows a complete no-roll ending")
