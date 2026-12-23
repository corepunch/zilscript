local Hero = require("books.blackout-at-meridian.test.hero")
local hero = Hero.new(97)
local walk, env = hero.w, hero.env

walk:play({
	"take rescue strap", "tie strap to rails", "rescue tram", "east",
	"turn inspection lamp", "pull lever", "west", "west",
	{"look", expect = "descend to the tide arcade"},
	{"examine ferry", expect = "its deck is a full step below"},
	{"examine boat", expect = "its deck is a full step below"},
	{"examine platform", expect = "Water covers the platform"},
	{"help deckhand", expect = "nowhere for her to put a foot"},
	"south", "north", "east",
})
assert(env.HERE == env.MD_X_PUMP_WALK)
walk:play({
	{"open pump gate", expect = "tide slate in the reading room to the west"},
	{"pull red foot bolt", expect = "under the water pressure"},
})
assert(not env.MD_X_RIVER_OPEN, "the pump gate stays shut until the rising-tide note is read")

walk:play({
	"west", {"examine tide slate", expect = "red bolt drawn up"}, "east",
	{"examine pump gate", expect = "one notch below"},
	{"lift bolt", expect = "platform lifts level"},
	{"examine gate", expect = "open gate"},
	{"lift bolt", expect = "already in its upper notch"},
	{"take hook", expect = "slip through a mooring eye"},
	"west", "south", "up",
	{"look", expect = "the ferry drifts away"},
	{"help deckhand", expect = "ferry sheers away"},
	{"pull line with hook", expect = "deckhand reaches for your arm"},
	{"hook line", expect = "already holding"},
	{"save deckhand", expect = "My crew can get one district moving"},
})
assert(env.MD_X_RIVER_READY and env.MD_X_RIVER_OPEN and env.MD_FERRY and env.MD_LINE)
assert(env.LOC(env.MD_FERRY_HOOK) == env.MD_FERRY_LINE)
walk:play({
	{"look", expect = "empty ferry"},
	"west", {"pull clinic lever", expect = "manifest"},
	{"look", expect = "clinic lever stands thrown"},
	{"pull market lever", expect = "already has the clinic call"},
	"south", {"read manifest", expect = "Tomas is managing the market"},
})
assert(env.MD_CREW == 1 and env.MD_MANIFEST_READ)
print("ok - ferry clues, native wording, rescue, crew assignment and manifest")
