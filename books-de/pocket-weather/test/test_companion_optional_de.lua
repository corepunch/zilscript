-- Retained German room choices must resolve through the parser and reach the
-- neighboring room named by each move card.
local Walk = require("tests.story_walk")
local route = {
	{ "PW_GUTTER_CROWN", { "norden", "oben", "westen", "oben" }, "pw.1.1", { "norden", "unten" } },
	{ "PW_EAVES_OBSERVATORY", { "norden", "oben", "westen", "oben", "norden" }, "pw.1.2", { "süden" } },
	{ "PW_SILL_OF_TWELVE_SAUCERS", { "norden", "osten", "unten" }, "pw.2.1", { "oben" } },
	{ "PW_CINDER_VESTIBULE", { "westen", "unten" }, "pw.3.1", { "norden", "oben" } },
	{ "PW_STEAM_BALANCE", { "westen", "unten", "norden" }, "pw.3.6", { "norden", "süden" } },
	{ "PW_HUSH_WALK", { "norden", "norden", "osten", "oben" }, "pw.5.1", { "unten" } },
	{ "PW_PEBBLE_SHELF", { "norden", "osten", "osten", "norden" }, "pw.6.1", { "süden" }, false },
	{ "PW_CLOTH_LOFT", { "westen", "unten", "norden", "norden" }, "pw.7.1", { "süden" } },
}
local reverse = { ["norden"] = "süden", ["süden"] = "norden", ["osten"] = "westen", ["westen"] = "osten", ["oben"] = "unten", ["unten"] = "oben" }
local exercised = 0
for _, case in ipairs(route) do
	local walk = Walk.new("books-de.pocket-weather.pocket-weather")
	walk:play(case[2])
	assert(walk.env.HERE == walk.env[case[1]], case[1] .. " is reachable by its German route")
	local query = walk.env.COMPANION_QUERY()
	assert(query.ok, case[1] .. ": " .. tostring(query.error))
	local suffixes = case[5] == false and { ".inspect" } or { ".inspect", ".action" }
	for _, suffix in ipairs(suffixes) do
		local id = case[3] .. suffix
		local selected = walk.env.COMPANION_SELECT(id)
		assert(selected.ok, id)
		local output = walk:command(selected.command)
		assert(not output:find("Ich kenne dieses Wort", 1, true) and not output:find("Hier kannst du nichts davon sehen", 1, true), id .. ": " .. output)
		exercised = exercised + 1
	end
	for _, direction in ipairs(case[4]) do
		local origin = walk.env.HERE
		walk:command(direction)
		assert(walk.env.HERE ~= origin, case[1] .. " move " .. direction .. " is blocked")
		walk:command(reverse[direction])
		assert(walk.env.HERE == walk.env[case[1]], case[1] .. " failed to return")
	end
end
assert(exercised == 15)
print("ok - German Pocket Weather: eight retained room choices and return routes")
