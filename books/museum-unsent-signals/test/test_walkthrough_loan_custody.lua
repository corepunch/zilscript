local walk = require("tests.story_walk").new("books.museum-unsent-signals.museum-unsent-signals", 97)
local e = walk.env
local function sees(command, phrase)
	local reply = walk:command(command)
	assert(reply:find(phrase, 1, true), command .. ": " .. reply)
end

walk:play({"east", "east", "north"})
assert(e.HERE == e.MS_RECEIVING_TABLE)
sees("examine Mira", "without putting the tape down")
sees("ask Mira about loan", "loan came back in time")
sees("ask Mira about return slip", "A tick for the thing")
sees("read return slip", "borrower has no field")
walk:command("west")
assert(e.HERE == e.MS_PUBLIC_NICHE)
sees("read enamel label", "RETURNED")
sees("push enamel label", "won't be made to say RETURNED")
assert(not e.MS_LOAN_CASE and e.MUSEUM_END == 0)
print("Museum custody record: retain the returned status without inferring an unnamed borrower")
