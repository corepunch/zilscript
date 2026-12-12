local Walk = require("tests.story_walk")
local module = "books.pocket-weather.pocket-weather"

local rooms = {
	{ "DISPATCH", {}, "dispatch bell" },
	{ "TERRACE", { "north" }, "warm tiles" },
	{ "VANE_DECK", { "north", "up" }, "weather vane" },
	{ "ROOKERY", { "north", "up", "west" }, "Aster the rook" },
	{ "LAUNDRY", { "north", "up", "west", "south" }, "brass button" },
	{ "KITCHEN", { "north", "up", "west", "south", "east" }, "Baker Pip" },
	{ "GARDEN", { "north", "east" }, "garden gutter" },
	{ "SHED", { "north", "east", "east" }, "rain chart" },
	{ "ARCH", { "north", "north" }, "wind chime" },
	{ "HOLLOW", { "north", "north", "east" }, "Nimbus the cloud" },
	{ "ARCHIVE", { "south" }, "weatherbox" },
	{ "BROADCAST", { "east" }, "broadcast slot" },
	{ "PW_GUTTER_CROWN", { "north", "up", "west", "up" }, "tin pennant" },
	{ "PW_EAVES_OBSERVATORY", { "north", "up", "west", "up", "north" }, "roof spyglass" },
	{ "PW_SILL_OF_TWELVE_SAUCERS", { "north", "east", "down" }, "cracked saucer" },
	{ "PW_CINDER_VESTIBULE", { "west", "down" }, "ash poker" },
	{ "PW_STEAM_BALANCE", { "west", "down", "north" }, "glass bob" },
	{ "PW_HUSH_WALK", { "north", "north", "east", "up" }, "wool line" },
	{ "PW_PEBBLE_SHELF", { "north", "east", "east", "north" }, "white-sided pebbles" },
	{ "PW_CLOTH_LOFT", { "west", "down", "north", "north" }, "damp sail lining" },
}
local reverse = { north = "south", south = "north", east = "west", west = "east", up = "down", down = "up" }
local roomsSeen, exits = 0, 0

for _, room in ipairs(rooms) do
	local walk = Walk.new(module)
	for _, direction in ipairs(room[2]) do walk:command(direction) end
	assert(walk.env.HERE == walk.env[room[1]], "route did not reach " .. room[1] .. ": " .. walk.output)
	exits = exits + #room[2]
	for i = #room[2], 1, -1 do
		walk:command(reverse[room[2][i]])
	end
	assert(walk.env.HERE == walk.env.DISPATCH, room[1] .. " route did not return to Dispatch")
	roomsSeen = roomsSeen + 1
end

local walk = Walk.new(module)
for _, direction in ipairs({ "west", "down", "north", "north" }) do walk:command(direction) end
assert(walk.env.HERE == walk.env.PW_CLOTH_LOFT, "the cloth loft is reachable")
local lining = walk:command("examine damp sail lining")
assert(lining:find("folds", 1, true), lining)
local opened = walk:command("open high shutter")
assert(opened:find("open", 1, true), opened)

local curl = Walk.new(module)
for _, direction in ipairs({ "north", "east", "east", "north" }) do curl:command(direction) end
assert(curl.env.HERE == curl.env.PW_PEBBLE_SHELF, "Pebble Shelf is reachable")
local seen = curl:command("examine Curl")
assert(seen:find("Tiny plates", 1, true), seen)

print("ok - Pocket Weather compact map: " .. roomsSeen .. " rooms and return routes, plus Cloth Loft and Curl fixtures (" .. exits .. " exits)")
