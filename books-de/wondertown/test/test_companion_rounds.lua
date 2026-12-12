-- Execute the surviving German optional-area choices through real routes.
local Walk = require("tests.story_walk")
local cases = {
	{ "WT_LAMP_PLATFORM", { "climb workbench", "up" }, "wt.1.1", { "unten" } },
	{ "WT_LADDER_OF_AMBER", { "norden", "osten", "oben" }, "wt.2.1", { "norden", "unten" } },
	{ "WT_PAINTED_LANTERN_STEP", { "norden", "osten", "oben", "norden" }, "wt.2.2", { "süden" } },
	{ "WT_WARM_POST_STEP", { "norden", "osten", "osten", "unten" }, "wt.3.1", { "oben" } },
	{ "WT_SWARF_STOOP", { "norden", "osten", "süden", "unten" }, "wt.4.1", { "oben" } },
}
local reverse = { ["norden"] = "süden", ["süden"] = "norden", ["osten"] = "westen", ["westen"] = "osten", ["oben"] = "unten", ["unten"] = "oben" }
local tested = 0
for _, case in ipairs(cases) do
	local walk = Walk.new("books-de.wondertown.wondertown", 97)
	walk:play(case[2])
	assert(walk.env.HERE == walk.env[case[1]], case[1] .. " route")
	for _, suffix in ipairs({ ".inspect", ".action" }) do
		local id = case[3] .. suffix
		local choice = walk.env.COMPANION_SELECT(id)
		assert(choice.ok, id)
		local output = walk:command(choice.command)
		assert(not output:find("Ich kenne dieses Wort", 1, true) and not output:find("Hier kannst du nichts davon sehen", 1, true), id .. ": " .. output)
		tested = tested + 1
	end
	for _, direction in ipairs(case[4]) do
		local origin = walk.env.HERE
		walk:command(direction)
		assert(walk.env.HERE ~= origin, case[1] .. " move " .. direction)
		walk:command(reverse[direction])
		assert(walk.env.HERE == origin, case[1] .. " return " .. direction)
	end
end
assert(tested == 10)
print("ok - German Wondertown: five retained optional rooms, choices, and return routes")
