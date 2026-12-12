local Hero = require("books.blackout-at-meridian.test.hero")
local hero = Hero.new(97)
local walk, env = hero.w, hero.env

walk:play({
	"take rescue strap", "tie strap to rails", "rescue tram", "east",
	"turn inspection lamp", "pull lever", "west", "west", "south", "north",
	"east",
})
assert(env.HERE == env.MD_X_PUMP_WALK)
walk:play({{"pull red foot bolt", expect = "Check the tide slate"}})
assert(not env.MD_X_RIVER_OPEN, "the pump gate stays shut until the rising-tide note is read")

walk:play({
	"west", {"read tide slate", expect = "Lift the red foot bolt"}, "east",
	{"pull red foot bolt", expect = "platform lifts level"}, "take ferry hook",
	"west", "south", "up", {"put ferry hook in ferry line", expect = "RESCUE THE DECKHAND"},
	{"rescue deckhand", expect = "My crew can get one district moving"},
})
assert(env.MD_X_RIVER_READY and env.MD_X_RIVER_OPEN and env.MD_FERRY and env.MD_LINE)
assert(env.LOC(env.MD_FERRY_HOOK) == env.MD_FERRY_LINE)
print("ok - tide instructions gate the pump bolt, which raises the ferry for rescue")
