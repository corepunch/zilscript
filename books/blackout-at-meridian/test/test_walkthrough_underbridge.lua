local Hero = require("books.blackout-at-meridian.test.hero")
local hero = Hero.new(73)
local walk, env = hero.w, hero.env

walk:play({
	"take rescue strap", "tie strap to rails", "rescue tram", "east",
	"turn inspection lamp", "pull lever", "west", "down", "read handover slate",
	"east",
})
assert(env.HERE == env.MD_HANDWHEEL_ARCH)
walk:play({
	{"examine equipment hatch", expect = "cot lies across the hatch"},
	{"open underbridge door", expect = "bar catches in its brackets"},
	{"push rescue cot", expect = "foot brake stops it"},
	{"pull foot brake", expect = "ready to roll"},
	{"push rescue cot", expect = "old hatch is free"},
	{"examine equipment hatch", expect = "red handwheel lies inside"},
	{"take red handwheel", expect = "square socket"},
	{"put red handwheel on square stem", expect = "fits all four sides"},
	{"examine square stem", expect = "handwheel covers"},
	{"turn handwheel", expect = "bring them through"},
	{"examine underbridge door", expect = "bar is pinned upright"},
})
assert(env.MD_UNDERBRIDGE_OPEN and env.LOC(env.MD_ESCAPE_WHEEL) == env.MD_DOOR_STEM)
walk:play({"take red handwheel", "put handwheel in equipment hatch",
	{"examine underbridge door", expect = "bar is pinned upright"}})
assert(env.MD_UNDERBRIDGE_OPEN and env.LOC(env.MD_ESCAPE_WHEEL) == env.MD_SUPPLY_WELL)
print("ok - freeing the rescue cot exposes the handwheel and opens the optional dry route")
