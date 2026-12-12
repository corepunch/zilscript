local Hero = require("books.blackout-at-meridian.test.hero")
local City = require("books.blackout-at-meridian.test.city_walk")
local hero = Hero.new(71)
local walk, env = hero.w, hero.env

walk:play({
	"take rescue strap", "tie strap to rails", "rescue tram", "east",
	"turn inspection lamp", "pull lever",
})
City.river(walk, 1, walk.command)
assert(env.HERE == env.MD_TRIAGE)
walk:play({"north", "east"})
assert(env.HERE == env.MD_BELL_BENCH)


walk:play({
	{"examine practice bell", expect = "bare metal"},
	{"take pad", expect = "Taken."}, {"take practice bell", expect = "Taken."}, "north", "look",
})
assert(env.LOC(env.MD_PRACTICE_BELL) == env.WINNER and env.LOC(env.MD_FELT_PAD) == env.WINNER,
	("bell=%s pad=%s room=%s"):format(tostring(env.LOC(env.MD_PRACTICE_BELL)), tostring(env.LOC(env.MD_FELT_PAD)), tostring(env.HERE)))
assert(env.HERE == env.MD_COMMON_LANDING and env.LOC(env.MD_EDDA) == env.MD_COMMON_LANDING,
	("here=%s common=%s edda=%s noticed=%s")
		:format(tostring(env.HERE), tostring(env.MD_COMMON_LANDING), tostring(env.LOC(env.MD_EDDA)), tostring(env.MD_BELL_NOTICED)))
walk:play({
	{"ring practice bell", expect = "thin, sharp note"},
})
assert(not env.MD_PRACTICE_HEARD)
walk:play({
	{"put felt in practice bell", expect = "flexes around the rim"},
	{"ring practice bell", expect = "one low note"},
	{"show practice bell to Edda", expect = "try a ring here"},
	{"give practice bell to Mina", expect = "takes it in both hands"},
	{"examine bell hook", expect = "leaves room for her knuckles"},
})
assert(env.MD_PRACTICE_HEARD and env.LOC(env.MD_PRACTICE_BELL) == env.MD_REHEARSAL_HOOK)
assert(env.LOC(env.MD_FELT_PAD) == env.MD_PRACTICE_BELL)
print("ok - the clinic bell is muted, tested at the curtain, and left within Mina's reach")
