-- Complete typed routes and generic reader affordances.
local Walk = require("tests.story_walk")
local City = require("books.blackout-at-meridian.test.city_walk")
local module = "books.blackout-at-meridian.blackout-at-meridian"

local function until_text(w, command, text)
	for _ = 1, 20 do
		if w:command(command):find(text, 1, true) then return end
		assert(w:running(), command .. " ended the story")
	end
	error(command .. " never printed " .. text)
end

for i = 1, 3 do
	local w = Walk.new(module, 97 + i)
	w:play({
		{ "status", expect = "Health 90 of 90" },
		{ "north", expect = "Faces crowd the high end" },
		{ "examine front tram", expect = "nose-down" },
	})
	until_text(w, "rescue front tram", "pass the passengers down")
	w:play({ { "east", expect = "guard drone" }, { "examine relay console", expect = "bypass lever" } })
	-- One run downs the drone first; other runs try the lever.
	if i == 2 then until_text(w, "strike guard drone", "crashes to the floor") end
	while w:running() and not w.env.ZIL_TRUE(w.env.MD_RELAY) do
		w:command("disable relay console")
	end
	if w:running() then City.finish(w, i == 2 and 2 or 1) end
	if w.output:find("THE LIGHTS OF MERIDIAN", 1, true) then
		assert(w.output:find("boy in the yellow raincoat", 1, true), "the rescued passenger appears in the ending")
	end
	assert(w.finishes == 1, "Every seed ends through FINISH")
	assert(w.output:find("THE END: ", 1, true), w.output)
end

-- A novel can use the reader’s generic affordances without scripting them.
-- At the bridge the same ZIL exit gate drives both the parser and the UI;
-- there are no hand-written answer cards revealing which step to take.
local w = Walk.new(module, 97)
assert(not w.env.SUGGEST_ACTIONS, "Meridian must not supply a walkthrough menu")
local function canGoEast()
	local before = w.env.MOVES
	local query = w.env.COMPANION_QUERY()
	assert(query.ok and w.env.MOVES == before)
	for _, card in ipairs(query.choices) do
		assert(card.id:match("^fallback[.]"), card.id)
		assert(card.command ~= "rescue tram", "reader must not give the solution")
		if card.command == "east" then return true end
	end
	return false
end
w:play({ "north" })
assert(not canGoEast(), "the closed exit is not an affordance yet")
w:play({ "take rescue strap", "tie rescue strap to rails", "rescue tram" })
assert(canGoEast(), "the real east exit is available after the rescue")
w:play({ { "east", expect = "guard drone" } })
print("ok - Blackout at Meridian through typed commands and generic reader affordances")
