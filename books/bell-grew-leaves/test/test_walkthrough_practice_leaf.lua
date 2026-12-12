local Walk = require("tests.story_walk")
local w = Walk.new("books.bell-grew-leaves.bell-grew-leaves")
local e = w.env
local function sees(command, fragment)
	local reply = w:command(command)
	assert(reply:find(fragment, 1, true), command .. ": " .. reply)
end
local function location(target)
	assert(e.INQ(e.BL_RUSSET_LEAF, target), "the same practice leaf must stay recoverable")
end
local function quiet(command)
	local reply = w:command(command)
	for _, cue in ipairs({"Thrup.", "The russet leaf lands", "cord twitches"}) do
		assert(not reply:find(cue, 1, true), command .. ": " .. reply)
	end
end

-- The green tile and practice rail are now a short roof route above the store.
w:play({"east", "take reed wick", "west", "north", "west"})
sees("read green tile", "white underside")
w:play({"east", "south", "east", "up"})
sees("turn folded test leaf", "pale-side-up")
sees("examine rail", "thinnest one")
sees("walk across rail", "Each clip makes a little shadow")
assert(e.HERE == e.BL_PRACTICE_LEAF_RAIL)
w:play({"east"})
sees("examine launch board", "fingernail dents")
sees("examine curved catch", "polished by thumbs")
sees("take russet leaf", "Taken")
sees("press catch", "bare wood")
assert(not e.BL_TEST_LEAF_IN_FLIGHT)
sees("put russet leaf on launch board", "lodges neatly")
sees("push wooden catch", "vanishes into the fog")
assert(e.BL_TEST_LEAF_IN_FLIGHT)

-- If the net is low at arrival, the leaf falls to the Knitter's Step instead
-- of disappearing. The player can pick it up and make another attempt.
local checkpoint = os.tmpname()
assert(e.SAVE(checkpoint))
for _ = 1, 5 do quiet("examine launch board") end
assert(not e.BL_TEST_LEAF_IN_FLIGHT)
w:play({"south"})
location(e.BL_KNITTER_STEP)
sees("look", "russet practice leaf")
sees("take russet leaf", "Taken")
assert(e.INQ(e.BL_RUSSET_LEAF, e.WINNER))

-- Restore the same in-flight state, raise the net before arrival, and verify
-- that arrival uses its position at that moment and remains reversible.
assert(e.RESTORE(checkpoint) and e.BL_TEST_LEAF_IN_FLIGHT)
w:play({"south", "up"})
sees("raise knit net", "dummy floats flat")
w:play({"down", "north"})
for _ = 1, 5 do quiet("examine launch board") end
assert(not e.BL_TEST_LEAF_IN_FLIGHT)
w:play({"south", "up"})
location(e.BL_KNIT_LANDING_NET)
sees("look in net", "lift it by the stalk")
sees("take russet leaf", "Taken")
sees("lower knit net", "white strand folds down")
assert(not e.BL_KNIT_LANDING_NET_DONE)
os.remove(checkpoint)
print("Bell practice leaf: typed roof route, missed-leaf recovery, saved flight, and reversible net capture")
