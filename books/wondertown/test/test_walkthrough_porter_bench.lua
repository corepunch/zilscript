local Walk = require("tests.story_walk")
local walk = Walk.new("books.wondertown.wondertown")
walk:play({ "north", "east", "east", "east" })
assert(walk.env.HERE == walk.env.WT_PORTER_BENCH, "the bench is reached from Mailbox Corner")

local function sees(command, expected)
	local output = walk:command(command)
	assert(output:find(expected, 1, true), command .. ": " .. output)
	return output
end

sees("examine slatted bench tray", "opposite sides of the pin")
sees("look under bench", "Two wooden stops limit its swing")
sees("push tray", "settles when he lets go")
sees("examine counterweight cup", "width of a reel")
sees("take Purl", "I don't want to be the parcel")
assert(walk.env.HERE == walk.env.WT_PORTER_BENCH)
sees("talk to Purl", "I can stop here without falling short")
assert(walk.env.INQ(walk.env.WT_PURL, walk.env.WT_GROUND_REST), "Purl must choose to leave the bench himself")
sees("east", "coat peg")
assert(walk.env.HERE == walk.env.WT_GROUND_REST)
sees("talk to Purl", "There'll still be letters")
print("ok - surviving Porter bench: tray limits, refusal, and Purl's voluntary rest")
