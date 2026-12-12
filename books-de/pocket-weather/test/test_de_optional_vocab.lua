-- German names for the eight rooms and fixtures retained after the map trim.
local Walk = require("tests.story_walk")
local cases = {
	{ { "norden", "oben", "westen", "oben" }, "blechwimpel", "PW_TIN_PENNANT" },
	{ { "norden", "oben", "westen", "oben", "norden" }, "dachfernrohr", "PW_ROOF_SPYGLASS" },
	{ { "norden", "osten", "unten" }, "untertasse", "PW_CRACKED_SAUCER" },
	{ { "westen", "unten" }, "schürhaken", "PW_ASH_POKER" },
	{ { "westen", "unten", "norden" }, "glaskörper", "PW_GLASS_BOB" },
	{ { "norden", "norden", "osten", "oben" }, "wollleine", "PW_WOOL_LINE" },
	{ { "norden", "osten", "osten", "norden" }, "kieselsteine", "PW_PEBBLE_PATTERNS" },
	{ { "westen", "unten", "norden", "norden" }, "segelfutter", "PW_SAIL_LINING" },
}
for _, case in ipairs(cases) do
	local walk = Walk.new("books-de.pocket-weather.pocket-weather")
	walk:play(case[1])
	local output = walk:command("untersuche " .. case[2])
	assert(walk.env.PRSO == walk.env[case[3]], case[2] .. " did not select " .. case[3] .. ": " .. output)
end
print("ok - German Pocket Weather fixture names in all eight retained optional rooms")
