local Walk = require("tests.story_walk")
local rooms = {
	LENDING = {east = "FOLDING", north = "BASIN", west = "BT_SCRIBES_STEP", item = "lending cabinet"},
	FOLDING = {west = "LENDING", north = "TERRACE", south = "BT_TILE_LOCKER", east = "BT_SECOND_FLOOR", item = "folding board"},
	BASIN = {south = "LENDING", east = "TERRACE", west = "BT_APPEALS_SEAT", item = "loan receipt"},
	TERRACE = {south = "FOLDING", west = "BASIN", east = "BT_MOON_TURN", item = "reading frame"},
	BT_SCRIBES_STEP = {east = "LENDING", item = "short stool"},
	BT_APPEALS_SEAT = {east = "BASIN", south = "BT_LAST_FITTING", item = "waiting cushion"},
	BT_TILE_LOCKER = {north = "FOLDING", east = "BT_COMMON_OVEN", item = "proof tile"},
	BT_COMMON_OVEN = {west = "BT_TILE_LOCKER", south = "BT_BREAD_COURT", item = "communal trivet"},
	BT_BREAD_COURT = {north = "BT_COMMON_OVEN", item = "bread tray"},
	BT_SECOND_FLOOR = {west = "FOLDING", south = "BT_DAY_DRUM", east = "BT_RAG_TABLE", item = "second pendulum"},
	BT_DAY_DRUM = {north = "BT_SECOND_FLOOR", item = "wooden drum"},
	BT_RAG_TABLE = {west = "BT_SECOND_FLOOR", east = "BT_CABINET_LEDGE", item = "linen ribbon"},
	BT_CABINET_LEDGE = {west = "BT_RAG_TABLE", item = "repair tally"},
	BT_MOON_TURN = {west = "TERRACE", south = "BT_STORY_WALL", item = "moon hook"},
	BT_STORY_WALL = {north = "BT_MOON_TURN", south = "BT_LAST_LEDGE", down = "BT_PAPER_CUT", item = "wall mirror"},
	BT_LAST_LEDGE = {north = "BT_STORY_WALL", item = "night list"},
	BT_PAPER_CUT = {up = "BT_STORY_WALL", item = "two-moon stencil"},
	BT_LAST_FITTING = {north = "BT_APPEALS_SEAT", item = "fitting bench"},
}
local reverse = {north = "south", south = "north", east = "west", west = "east", up = "down", down = "up"}
local function new()
	return Walk.new("books.borrowed-tomorrows.borrowed-tomorrows")
end
local w = new()
local function route(target)
	local origin
	for code in pairs(rooms) do if w.env.HERE == w.env[code] then origin = code; break end end
	assert(origin, "current room outside retained Borrowed Tomorrows map")
	local queue, seen, index = {{origin, {}}}, {[origin] = true}, 1
	while index <= #queue do
		local code, path = table.unpack(queue[index])
		index = index + 1
		if code == target then
			for _, direction in ipairs(path) do w:command(direction) end
			assert(w.env.HERE == w.env[target])
			return
		end
		for direction, destination in pairs(rooms[code]) do
			if direction ~= "item" and not seen[destination] then
				seen[destination] = true
				local nextPath = {table.unpack(path)}
				table.insert(nextPath, direction)
				table.insert(queue, {destination, nextPath})
			end
		end
	end
	error("unreachable retained room: " .. target)
end
local count = 0
for code, data in pairs(rooms) do
	w = new()
	route(code)
	local look = w:command("look")
	assert(not look:find("You can't go", 1, true), code .. ": " .. look)
	local seen = w:command("examine " .. data.item)
	assert(not seen:find("can't see", 1, true) and not seen:find("don't know the word", 1, true), code .. ": " .. seen)
	for direction, destination in pairs(data) do
		if direction ~= "item" then
			w:command(direction)
			assert(w.env.HERE == w.env[destination], code .. " " .. direction)
			w:command(reverse[direction])
			assert(w.env.HERE == w.env[code], destination .. " return to " .. code)
		end
	end
	count = count + 1
end
assert(count == 18)

-- The roof is intentionally conditional: warm the full communal trivet, then
-- use the service stairs in both directions.
w = new()
w:play({"open cabinet", "take leaf", "east", "south", "take proof tile", "east"})
local heat = w:command("put proof tile on communal trivet")
assert(heat:find("stays warm on both sides", 1, true), heat)
assert(w.env.BT_HEAT_DONE)
w:command("south")
assert(w.env.HERE == w.env.BT_BREAD_COURT)
w:command("up")
assert(w.env.HERE == w.env.BT_ROOF_OUTLET)
w:command("down")
assert(w.env.HERE == w.env.BT_BREAD_COURT, "the roof outlet must return to the bread court")
print("Borrowed Tomorrows: all 18 retained rooms examined; each open exit has a usable return")
