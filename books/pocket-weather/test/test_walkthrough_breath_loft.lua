local Walk = require("tests.story_walk")
local walk = Walk.new("books.pocket-weather.pocket-weather")
local state = walk.env
walk:play({ "west", "down", "north", "north" })
assert(state.HERE == state.PW_CLOTH_LOFT, "the loft must be reached through the kitchen and balance")

local function sees(command, expected)
	local output = walk:command(command)
	assert(output:find(expected, 1, true), command .. ": " .. output)
	return output
end

sees("pull lining", "every wet fold")
assert(state.PW_LINING_PENDING)
for _ = 1, 6 do walk:command("wait") end
assert(state.PW_LINING_STICKY and not state.PW_LINING_DRY)
sees("open high shutter", "bright strip of sky")
sees("pull lining", "every wet fold")
assert(state.PW_LINING_PENDING and not state.PW_LINING_STICKY)
for _ = 1, 6 do walk:command("wait") end
assert(state.PW_LINING_DRY and not state.PW_LINING_PENDING)
sees("examine sail lining", "dry all the way through")
sees("pull lining", "nothing to pull now")
print("ok - Cloth Loft drying requires ventilation and survives repeat inspection")
