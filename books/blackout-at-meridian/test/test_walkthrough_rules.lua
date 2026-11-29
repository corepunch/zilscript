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
-- Retries a percentile check until it succeeds; failures cost health, so the
-- bound stays well inside the hero's Health.
local function until_success(command, text, tries)
	for _ = 1, tries do
		if send(command):find(text, 1, true) then return end
		assert(w:running(), command .. " ended the story")
	end
	error(command .. " never printed " .. text)
end

-- Meridian uses the Zork vocabulary and handles its own hero actions.
expect("dig", "What do you want to dig?")
expect("pray", "your prayers may be answered")
expect("attack rain", "That is not a target.")
expect("rescue window", "Nobody needs rescuing there.")
expect("disable board", "That is not a control system.")
expect("focus window", "That does not help.")
expect("diagnose", "Health 90 of 90")
expect("inventory", "You are empty-handed.")
expect("north", "Faces crowd the high end")
expect("examine front carriage", "hangs nose-down over the river")
until_success("rescue passengers", "pass the passengers down", 8)
expect("rescue tram", "already safe")
expect("east", "guard drone")
expect("diagnose", "Health ")
until_success("hit drone", "The drone crashes to the floor", 8)
local clearance = expect("disable console", "console wakes")
assert(not clearance:find("Reason check", 1, true), "a downed drone leaves the lever unguarded:\n" .. clearance)
require("books.blackout-at-meridian.test.city_walk").finish(w, 1)
local ending = w.output
assert(ending:find("Dispatch to the bridge. We can see the lights.", 1, true), ending)
assert(ending:find("THE END: THE LIGHTS OF MERIDIAN", 1, true), ending)
assert(ending:find("Health ", 1, true), "the ending prints the status:\n" .. ending)
assert(w.finishes == 1 and not w:running(), "the story ends through FINISH when Meridian is safe")
print("ok - Blackout at Meridian typed walkthrough")
