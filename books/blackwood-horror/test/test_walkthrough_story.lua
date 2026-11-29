-- Story and companion regressions.
package.path = "./?.lua;./?/init.lua;" .. package.path
local Walk = require("tests.story_walk")
local walk = Walk.new("books.blackwood-horror.blackwood-horror", 97)
local env = walk.env

local route = {
	"north",
	"west",
	-- Reception: the key under the papers opens the numbered drawer.
	{ "examine scattered papers", expect = "brass key" },
	{ "take reception key", expect = "Taken" },
	{ "examine heavy desk", expect = "number 3" },
	{ "open bottom drawer", expect = "patient file" },
	{ "read patient file", expect = "transferred to chapel" },
	-- Admissions: an anonymous transfer, the index receipt, and Vale's carbon.
	"north",
	{ "hint", expect = "trail outside the patient file" },
	{ "read routing board", expect = "retain a copy" },
	"north",
	{ "read admission ledger", expect = "need a transfer reference" },
	"east",
	{ "search card index", expect = "neither is a heading" },
	"west",
	"south",
	{ "read transfer slip", expect = "1 November 1952. Patient 189 requested discharge" },
	"north",
	{ "read admission ledger", expect = "filed as ASH" },
	"east",
	{ "search card index", expect = "ward receipt" },
	{ "take ward receipt", expect = "Taken" },
	{ "search card index", expect = "only one receipt" },
	"south",
	{ "search reading blotter", expect = "sheet of carbon paper" },
	{ "take carbon order", expect = "Taken" },
	"north",
	"south",
	"west",
	"east",
	"south",
	"north",
	"south",
	-- Operating theater: the blade.
	{ "examine metal cabinet", expect = "scalpel" },
	{ "take surgical scalpel", expect = "Taken" },
	"south",
	"east",
	-- Patient ward: the strap that holds the morgue shut.
	{ "examine thick chains", expect = "narrow blade" },
	{ "cut thick chains with surgical scalpel", expect = "strap parts" },
	"north",
	-- Morgue: Compound 237 and the doctor's journal.
	{ "examine refrigerated drawers", expect = "glowing serum" },
	{ "take strange serum", expect = "Taken" },
	"examine dissection table",
	{ "read doctor journal", expect = "terrible mistake" },
	"south",
	"west",
	"down",
	"down",
	-- Basement: valve, lantern, coal, fire.
	{ "turn pipe valve", expect = "shriek of metal" },
	"west",
	{ "examine sagging shelves", expect = "lantern" },
	{ "take oil lantern", expect = "Taken" },
	{ "turn on oil lantern", expect = "wick catches" },
	"east",
	"east",
	{ "examine iron boiler", expect = "coal shovel" },
	{ "take coal shovel", expect = "Taken" },
	{ "examine coal bin", expect = "lump of coal" },
	{ "take black coal", expect = "Using the shovel" },
	{ "put black coal in iron boiler", expect = "firebox" },
	{ "burn iron boiler with oil lantern", expect = "deep metallic thud" },
	"drop coal shovel",
	"west",
	{ "north", expect = "vast, flooded chamber" },
	-- Steam frees the door; the boiler's heat has thawed the cabinet beyond.
	{ "open sealed door", expect = "wrench the sealed door open" },
	"east",
	{ "open medicine cabinet", expect = "syringe" },
	{ "take medical syringe", expect = "Taken" },
	-- Service wing: follow the setting on the receipt and hear Vale's voice.
	"east",
	{ "read service tag", expect = "ward receipt" },
	"north",
	{ "east", expect = "service hatch in the east wall is shut" },
	{ "open service hatch", expect = "set the return selector" },
	{ "turn return selector", expect = "stop before moving it" },
	{ "read ward receipt", expect = "return selector" },
	{ "turn return selector", expect = "the latch in the service hatch lifts" },
	{ "open service hatch", expect = "gallery is open to the east" },
	"east",
	{ "read enamel junction label", expect = "pull the monitor lever" },
	"north",
	{ "turn witness reel", expect = "low and steady hum" },
	"south",
	{ "pull monitor lever", expect = "faint click" },
	"north",
	{ "turn witness reel", expect = "two sets of footsteps" },
	"south",
	"west",
	"south",
	"west",
	"west",
	"north",
	{ "read wall scratches", expect = "remember" },
	"north",
	"west",
	{ "examine strait straitjacket", expect = "familiar" },
	{ "take strait straitjacket", expect = "Taken" },
	"east",
	"east",
	"north",
	"east",
	-- Director's office: hollow book, safe, chapel key.
	"examine massive desk",
	{ "open red book", expect = "hollow hiding place" },
	{ "examine red book", expect = "fits the hollow exactly" },
	{ "examine glued pages", expect = "hug the teeth" },
	{ "take safe key", expect = "Taken" },
	{ "examine safe key", expect = "S-001" },
	{ "examine numbered tag", expect = "two zeroes" },
	{ "examine red book", expect = "rusty outline" },
	{ "examine glued pages", expect = "three little steps" },
	{ "examine mordecai portrait", expect = "wall safe" },
	{ "open wall safe", expect = "chapel key" },
	{ "take chapel key", expect = "Taken" },
	"west",
	"north",
	-- Verify both sides of the shutter, then match the reel, roster, and order.
	"west",
	"north",
	{ "east", expect = "opens only from inside" },
	{ "open garden shutter", expect = "opens only from inside" },
	"south",
	"east",
	"east",
	{ "read duty notebook", expect = "match my correction" },
	"north",
	{ "search witness register", expect = "two TWO SETS entries" },
	"south",
	{ "read shift roster", expect = "Ada Vale had night duty" },
	"north",
	{ "search witness register", expect = "would give you the date" },
	{ "read carbon order", expect = "I heard the refusal" },
	{ "search witness register", expect = "folded witness statement" },
	{ "take witness statement", expect = "Taken" },
	{ "read witness statement", expect = "let them sign their own name" },
	{ "search witness register", expect = "empty now" },
	{ "open garden shutter", expect = "step west into the garden" },
	"west",
	"east",
	"west",
	{ "open chapel door", expect = "heavy clunk" },
	{ "north", expect = "standing at the altar" },
	-- Chapel: the relic, what the patient remembers, and the dose.
	"examine wooden pews",
	{ "open wooden box", expect = "ancient relic" },
	{ "examine wooden box", expect = "silver cross fitted into the lining" },
	{ "examine box lining", expect = "tips of the cross" },
	{ "take ancient relic", expect = "Taken" },
	{ "examine wooden box", expect = "cross-shaped hollow" },
	{ "examine box lining", expect = "faded to grey" },
	{ "tell patient about doctor journal", expect = "Mordecai's name" },
	{ "tell patient about strait straitjacket", expect = "remember" },
	{ "show witness statement to patient", expect = "'Two sets,' it says" },
	{ "inject patient with medical syringe", expect = "a copy outside Blackwood" },
}

local visited = { [env.HERE] = true }
for _, step in ipairs(route) do
	walk:play({ step })
	visited[env.HERE] = true
end
local rooms = 0
for _ in pairs(visited) do rooms = rooms + 1 end
assert(rooms == 32, "walkthrough visited " .. rooms .. " of 32 rooms")

assert(walk.finishes == 1, "the ending calls FINISH exactly once")
assert(env.GAME_WON, "GAME-WON is set")
assert(env.PATIENT_STATE == 3, "Patient 189 is liberated")
assert(env.PATIENT_LORE > 4, "the route gathers enough lore for the full ending")
assert(env.BLACKWOOD_STATEMENT_SHOWN, "the patient has seen Vale's evidence")
assert(not walk:running(), "the story is over")
local chapelEnding = assert(walk.output:find("You're free", 1, true), "the chapel resolution is printed")
local epilogue = assert(walk.output:find("At the gates", 1, true), "the testimony epilogue is printed")
assert(chapelEnding < epilogue, "the chapel resolves before the gates epilogue")
assert(not walk.output:find("RESTART", 1, true), "the ending does not address a typing player")
print(string.format("ok - Sanitarium visits %d rooms and reaches the testimony ending in %d commands", rooms, walk.steps))
