local w = require("tests.story_walk").new("books.bell-grew-leaves.bell-grew-leaves")
local e = w.env
local function sees(command, phrase)
	local reply = w:command(command)
	assert(reply:find(phrase, 1, true), command .. ": " .. reply)
end

-- Enter the bakehouse from the court, then follow its west door to the family.
w:play({"west"})
sees("examine oven", "iron peel")
w:play({"west"})
sees("talk to mother", "Keep the crust for yourself")
sees("break loaf", "Pick up the loaf first")
w:play({"take loaf", "north"})
sees("put loaf on sill", "whole loaf won't fit")
sees("ask gran about bread", "soft bit in the middle")
sees("examine sparrow", "can't see any sparrow")
sees("split loaf", "soft middle in one hand")
sees("ask gran about bread", "good crust")
sees("take bread", "can't see any bread")

local save = os.tmpname()
local ok, failure = pcall(function()
	assert(e.SAVE(save))
	sees("gran, hello", "I'd sooner keep on smelling it.")
	sees("pass middle through wicket", "Gran's fingers")
	sees("look", "sparrow checking the seams")
	sees("examine sparrow", "crumb sticks to one side of its beak")
	sees("take sparrow", "beyond your fingers")
	sees("listen to sparrow", "feet click on the boot buckle")
	sees("examine crumbs", "cast shadows")
	sees("take crumbs", "spoken for")
	sees("ask gran about bread", "Between us, we finished it")
	assert(e.INQ(e.BL_LOAF_HEART, e.BL_GRAN) and e.INQ(e.WICK, e.STORE))
	assert(e.RESTORE(save) and e.HERE == e.BL_PANTRY_WINDOW)
	assert(e.INQ(e.BL_LOAF_HEART, e.WINNER) and e.INQ(e.BL_LOAF_HEEL, e.WINNER))
	sees("give middle to gran", "That bit'll do")
	assert(e.INQ(e.BL_LOAF_HEART, e.BL_GRAN))
	sees("ask gran about bread", "Between us, we finished it")

	-- The family scene stays optional; return through the connected village rooms
	-- and finish the original bell puzzle.
	w:play({"south", "east", "east", "east", "take reed wick", "west", "north", "turn spout",
		"put wick in soaking bowl", "east", "open frost shutter", "west", "south", "put wick in root bell"})
	sees("ring root bell", "THE END -- THREE LEAVES FOR YES")
end)
os.remove(save)
assert(ok, failure)
print("Bell bread wicket: one-loaf sharing, save/restore, alternate offer and original ending")
