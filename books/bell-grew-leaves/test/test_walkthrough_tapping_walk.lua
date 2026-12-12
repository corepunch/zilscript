local w = require("tests.story_walk").new("books.bell-grew-leaves.bell-grew-leaves")
local e = w.env
local function sees(command, phrase)
	local reply = w:command(command)
	assert(reply:find(phrase, 1, true), command .. ": " .. reply)
end

-- Enter the retained knocking rooms from the reed store and fetch the felt
-- tongue from the dry cubby below.
w:play({"east", "take reed wick", "south", "south"})
sees("examine felt tongue", "pearwood dust")
sees("smell felt tongue", "cold air")
w:play({"take felt tongue", "north"})
sees("knock on block", "deep BONG")
sees("put reed wick in block", "leave it in your hand")
sees("put felt tongue in block", "small reed holes still face out")
sees("knock on block", "three little ticks")
assert(e.BL_TAP_PENDING)

local save = os.tmpname()
local ok, failure = pcall(function()
	assert(e.SAVE(save))
	w:play({"knock on block", "knock on block", "knock on block"})
	w:command("knock on block")
	assert(e.BL_TAP_ANSWERED and e.BL_TAP_HEARD, "waiting beside the block hears the answer")

	assert(e.RESTORE(save) and e.HERE == e.BL_KNOCKING_ARCH and e.BL_TAP_PENDING)
	w:play({"north", "west", "north"})
	w:command("east")
	assert(e.BL_TAP_ANSWERED and not e.BL_TAP_HEARD, "leaving before the reply does not credit a hearing")
	w:play({"west", "south", "east", "south", "knock on block", "knock on block", "knock on block"})
	w:command("knock on block")
	assert(e.BL_TAP_HEARD, "the player can ask again and hear the reply")
	sees("take felt tongue", "Taken")
	sees("knock on block", "deep BONG")
	assert(e.INQ(e.WICK, e.WINNER) and not e.BL_TAP_PENDING)

	-- The optional answer can tint the same ending without replacing the leaf puzzle.
	w:play({"north", "west", "north", "turn spout", "put reed wick in soaking bowl", "east",
		"open frost shutter", "west", "south", "put reed wick in root bell"})
	sees("ring root bell", "THE END -- THREE LEAVES FOR YES")
	assert(w.output:find("You wave instead of calling", 1, true))
	assert(w.finishes == 1)
end)
os.remove(save)
assert(ok, failure)
print("Bell tapping path: wrong tool, waiting and missing a reply, same-room retry, and the original ending")
