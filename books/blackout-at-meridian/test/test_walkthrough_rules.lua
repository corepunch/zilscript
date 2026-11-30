-- Meridian parser regressions.
local Walk = require("tests.story_walk")

local w = Walk.new("books.blackout-at-meridian.blackout-at-meridian")
local function send(command)
	local output = w.game:resume(command)
	assert(type(output) == "string" and output:match("%S"), command .. " printed nothing")
	return output
end
local function expect(command, text)
	local output = send(command)
	assert(output:find(text, 1, true), string.format("%q should print %q but printed:\n%s", command, text, output))
	return output
end
-- Meridian uses the Zork vocabulary and handles its own hero actions.
expect("dig", "What do you want to dig?")
expect("pray", "your prayers may be answered")
expect("attack rain", "That is not a target.")
expect("rescue rain", "Nobody needs rescuing there.")
expect("disable rail", "That is not a control system.")
expect("focus rain", "That does not help.")
expect("diagnose", "tram still hangs")
expect("inventory", "You are empty-handed.")
expect("look", "tram full of passengers")
expect("examine front carriage", "hangs nose-down")
send("take rescue strap")
send("tie strap to rails")
expect("rescue passengers", "pass the passengers down")
expect("rescue tram", "already safe")
expect("east", "guard drone")
expect("diagnose", "passengers are safe")
send("turn inspection lamp")
expect("hit drone", "crashes to the floor")
local clearance = expect("disable console", "console wakes")
assert(not clearance:find("Reason check", 1, true), "a downed drone leaves the lever unguarded:\n" .. clearance)
require("books.blackout-at-meridian.test.city_walk").finish(w, 1)
local ending = w.output
assert(ending:find("Dispatch to the bridge. We can see the lights.", 1, true), ending)
assert(ending:find("THE END: THE LIGHTS OF MERIDIAN", 1, true), ending)
assert(w.finishes == 1 and not w:running(), "the story ends through FINISH when Meridian is safe")
print("ok - Blackout at Meridian typed walkthrough")
