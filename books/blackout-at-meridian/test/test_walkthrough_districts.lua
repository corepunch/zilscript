local Walk = require("tests.story_walk")
local City = require("books.blackout-at-meridian.test.city_walk")
local walk = Walk.new("books.blackout-at-meridian.blackout-at-meridian", 97)
local env = walk.env

walk:play({
	"take rescue strap", "tie strap to rails", "rescue passengers",
	"east", "examine console", "turn inspection lamp", "pull lever",
})
walk:play({
	"west", "west",
	{"board ferry", expect = "help the deckhand ashore"},
	{"enter ferry", expect = "help the deckhand ashore"},
	"east", "east",
})
City.river(walk, 2)

local board = walk:command("examine incident board")
assert(board:find("ramp down at the ambulance bay", 1, true))
assert(not board:find("nothing special", 1, true))

walk:play({
	{"up", expect = "both reported clear"},
	{"read incident board", expect = "ramp down at the ambulance bay"},
	"north", {"look", expect = "receiving ramp sags"},
	{"examine ramp", expect = "piston"},
	{"report", expect = "still in the ward"},
	"north", {"look", expect = "insulated link"},
	{"help patients", expect = "drop to the receiving ramp"},
})
assert(not env.MD_CLINIC and not env.MD_CLINIC_REPORT)

walk:play({
	"south", {"pump ramp", expect = "level with the floor"},
	"north", {"help patients", expect = "skids sideways"},
	{"examine catch", expect = "outer wheel"},
	{"set catch", expect = "stops sliding"},
	{"lock trolley", expect = "already down"},
	{"secure trolley", expect = "already down"},
	{"talk to Mara", expect = "every name"},
	{"save patients", expect = "bay intercom"},
	{"take insulated link", expect = "booster mount"},
	"south", {"use radio", expect = "clinic all-clear"},
	"south", {"read incident board", expect = "Clinic: all-clear confirmed"},
	{"up", expect = "both reported clear"},
})
assert(env.MD_CLINIC_REPORT and not env.MD_ROOFS)

walk:play({
	"west", {"read load board", expect = "bench across the gap"},
	{"help vendors", expect = "gap is too wide"},
	"north", {"look", expect = "buffer cell"},
	{"report", expect = "people still down here"},
	"south", {"push bench", expect = "stall ledge"},
	{"help stallholders", expect = "beacon"},
	"east", {"read incident board", expect = "report pending at the roof beacon"},
	"west", "north",
	{"take battery", expect = "Accumulator Hall"},
	{"report beacon", expect = "answering lamp"},
	{"report", expect = "market as clear"},
	"south", "east", {"look", expect = "steps run up to the Heights"},
	"up",
})
assert(env.MD_MARKET_REPORT and env.MD_ROOFS and env.HERE == env.MD_HEIGHTS_STEPS)
walk:play({
	"read circuit ledger", "north",
	{"fit link", expect = "seats in its mount"},
	{"take insulated link", expect = "clamps the link in place"},
	"north", {"use battery on socket", expect = "takes the load"},
	{"take buffer cell", expect = "grips both terminals"},
})
assert(env.MD_LINK and env.MD_BUFFER)
assert(env.LOC(env.MD_INSULATED_LINK) == env.MD_BOOSTER_MOUNT)
assert(env.LOC(env.MD_BUFFER_CELL) == env.MD_BUFFER_SOCKET)
walk:play({
	"north", {"hint", expect = "Two crews"},
	{"listen", expect = "Both roofs are ready"},
})
local heard = env.SCORE
walk:play({
	{"listen to horn", expect = "tones repeat"},
	{"hint", expect = "feeder test"},
	"north", "east", {"lift latch", expect = "pin holds fast"},
})
assert(env.MD_HORN and not env.MD_LATCH and env.SCORE == heard)
walk:play({
	"west", "turn drum", "east", {"lift latch", expect = "latch rises"},
	"east", {"report", expect = "stairs down"}, "down",
	{"read panel", expect = "glow green"}, "turn on console",
})
assert(walk.finishes == 1 and walk.output:find("THE LIGHTS OF MERIDIAN", 1, true))
print("ok - typed district rescues expose blockers, parts and report progress, then hand off to Heights installation")
