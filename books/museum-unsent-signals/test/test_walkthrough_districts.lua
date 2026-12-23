local Walk = require("tests.story_walk")
local rooms = {
	ADMISSIONS = {east = "DEAD_LETTERS", west = "QUIET_HALL", north = "SIGNAL_BOOTH", up = "MS_REGISTER_LANDING", item = "plaque"},
	DEAD_LETTERS = {west = "ADMISSIONS", east = "MS_ACCESSION_WALK", item = "inspection lens"},
	QUIET_HALL = {east = "ADMISSIONS", north = "MS_TEST_GALLERY", item = "bench"},
	SIGNAL_BOOTH = {item = "address indicator"},
	MS_REGISTER_LANDING = {down = "ADMISSIONS", south = "MS_LEAD_LOCKER", item = "register rack"},
	MS_LEAD_LOCKER = {north = "MS_REGISTER_LANDING", east = "MS_CIRCUIT_BAY", south = "MS_TONE_FOLD", item = "practice lead"},
	MS_CIRCUIT_BAY = {west = "MS_LEAD_LOCKER", south = "MS_CLERKS_BALCONY", item = "return socket"},
	MS_TONE_FOLD = {north = "MS_LEAD_LOCKER", east = "MS_CLERKS_BALCONY", item = "verification bell"},
	MS_CLERKS_BALCONY = {north = "MS_CIRCUIT_BAY", west = "MS_TONE_FOLD", item = "empty inscriber"},
	MS_ACCESSION_WALK = {west = "DEAD_LETTERS", north = "MS_RECEIVING_TABLE", item = "transfer wrapper"},
	MS_RECEIVING_TABLE = {south = "MS_ACCESSION_WALK", west = "MS_PUBLIC_NICHE", item = "Mira"},
	MS_PUBLIC_NICHE = {east = "MS_RECEIVING_TABLE", item = "enamel label"},
	MS_TEST_GALLERY = {south = "QUIET_HALL", east = "MS_FAR_DAIS", item = "isolation stud"},
	MS_FAR_DAIS = {west = "MS_TEST_GALLERY", item = "test scorecard"},
}
local reverse = {north = "south", south = "north", east = "west", west = "east", up = "down", down = "up"}
local w, e
local function new()
	w = Walk.new("books.museum-unsent-signals.museum-unsent-signals")
	e = w.env
end
new()
local function route(target)
	local origin
	for code in pairs(rooms) do if e.HERE == e[code] then origin = code; break end end
	assert(origin, "current room outside retained museum map")
	local queue, seen, index = {{origin, {}}}, {[origin] = true}, 1
	while index <= #queue do
		local code, path = table.unpack(queue[index])
		index = index + 1
		if code == target then
			for _, direction in ipairs(path) do w:command(direction) end
			assert(e.HERE == e[target])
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
	error("unreachable museum room: " .. target)
end

route("MS_REGISTER_LANDING")
assert(w:command("examine rack weight"):find("ADDRESS%-FREE TEST CIRCUIT"))
route("MS_LEAD_LOCKER")
assert(w:command("open cable cabinet"):find("A practice lead lies in the recess", 1, true))
w:command("take practice lead")
local cabinet = w:command("search cable cabinet")
assert(cabinet:find("verification bell", 1, true) and not cabinet:find("practice lead", 1, true))

local count = 0
for code, data in pairs(rooms) do
	new()
	route(code)
	local text = w:command("examine " .. data.item)
	assert(not text:find("can't see", 1, true) and not text:find("don't know the word", 1, true), code .. ": " .. text)
	for direction, destination in pairs(data) do
		if direction ~= "item" then
			w:command(direction)
			assert(e.HERE == e[destination], code .. " " .. direction)
			w:command(reverse[direction])
			assert(e.HERE == e[code], destination .. " return to " .. code)
		end
	end
	count = count + 1
end
assert(count == 14)

-- Preserve both surviving training loops and their gated return stairs.
new()
route("MS_REGISTER_LANDING")
w:command("south")
w:command("take practice lead")
w:command("east")
local socket = w:command("put practice lead in return socket")
assert(socket:find("small test contact springs up", 1, true), socket)
w:command("west")
w:command("south")
local bell = w:command("knock on verification bell")
assert(bell:find("note that comes back is shorter", 1, true), bell)
w:command("east")
assert(e.MS_RETURN_DONE)
local stairs = w:command("up")
assert(e.HERE == e.MS_GREY_STAIRS, stairs)
rooms.MS_CLERKS_BALCONY.up = "MS_GREY_STAIRS"
rooms.MS_GREY_STAIRS = {down = "MS_CLERKS_BALCONY", item = "work apron"}

route("MS_TEST_GALLERY")
local quiet = w:command("press isolation stud")
assert(quiet:find("Nobody out in the city had to be woken", 1, true), quiet)
w:command("east")
local roof = w:command("up")
assert(e.HERE == e.MS_SKY_COURT, roof)
rooms.MS_FAR_DAIS.up = "MS_SKY_COURT"
rooms.MS_SKY_COURT = {down = "MS_FAR_DAIS", item = "painted baseline"}
print("Museum of Unsent Signals: all 16 retained rooms examined and backtracked; both training return gates work")
