-- The reduced map retains six compact rooms connected to the older workshop
-- and Wrenfold rooms. Every route is reached and returned through movement.
local Walk = require("tests.story_walk")
local cases = {
	{ "WT_LAMP_PLATFORM", { "climb workbench", "up" }, "down", "scarred clamp", "turn scarred clamp" },
	{ "WT_LADDER_OF_AMBER", { "north", "east", "climb ladder" }, "down", "laced rung", "pull laced rung" },
	{ "WT_PAINTED_LANTERN_STEP", { "north", "east", "up", "north" }, "south", "yellow lens", "turn yellow lens" },
	{ "WT_WARM_POST_STEP", { "north", "east", "east", "down" }, "up", "hinged slot", "open hinged slot" },
	{ "WT_SWARF_STOOP", { "north", "east", "south", "down" }, "up", "rung cradle", "push rung cradle" },
	{ "WT_RAFTER_NOOK", { "look under workbench", "take oil can", "lubricate rusty mechanism", "climb folding ladder", "up" }, "down", "woven hasp", "lift woven hasp" },
}
local rooms = 0
for _, case in ipairs(cases) do
	local walk = Walk.new("books.wondertown.wondertown")
	walk:play(case[2])
	assert(walk.env.HERE == walk.env[case[1]], "route failed to reach " .. case[1] .. ": " .. walk.output)
	local inspection = walk:command("examine " .. case[4])
	assert(type(inspection) == "string" and #inspection > 0, case[4] .. " was not examined")
	if case[1] == "WT_RAFTER_NOOK" then
		walk:play({{ "examine chest", expect = "wool" }, { "open chest", expect = "cinnamon" }})
		local slot = walk:command("examine rafter slot")
		assert(slot:find("falls through the narrow slot onto the chest", 1, true), slot)
	end
	local action = walk:command(case[5])
	assert(type(action) == "string" and #action > 0, case[5] .. " returned no response")
	walk:command(case[3])
	assert(walk.env.HERE ~= walk.env[case[1]], case[1] .. " return exit did not move")
	rooms = rooms + 1
end
print("ok - Wondertown compact map: " .. rooms .. " retained rooms and real return routes")
