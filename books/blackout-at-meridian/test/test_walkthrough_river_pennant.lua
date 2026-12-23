local Hero = require("books.blackout-at-meridian.test.hero")
local hero = Hero.new(71)
local walk, env = hero.w, hero.env

walk:play({
	"take rescue strap", "tie strap to rails", "rescue tram", "east",
	"turn inspection lamp", "pull lever", "west", "west", "south", "north",
	{"examine ferry pennant", expect = "blue repair"}, {"take pennant", expect = "by its loop"}, "south",
	"south", {"examine signal arm", expect = "slot at the tip"},
	{"put pennant on signal arm", expect = "wind pulls the white cloth"},
})
assert(env.HERE == env.MD_TURN_ARCH and env.LOC(env.MD_RIVER_PENNANT) == env.MD_SIGNAL_ARM)
local file = os.tmpname()
local ok, failure = pcall(function()
	assert(env.SAVE(file))
	for _ = 1, 4 do walk:command("wait") end
	assert(env.MD_LOW_WALK_OPEN)
	walk:play({{"examine turn gate", expect = "Nabil has tied the open gate"},
		{"ask Nabil about gate", expect = "It'll stay open"}})
	assert(env.LOC(env.MD_NABIL) == env.MD_TURN_ARCH)
	assert(env.RESTORE(file) and not env.MD_LOW_WALK_OPEN)
	assert(env.LOC(env.MD_RIVER_PENNANT) == env.MD_SIGNAL_ARM)
end)
os.remove(file)
assert(ok, failure)
print("ok - a visible pennant lets Nabil verify the low step and secure the turn gate")
