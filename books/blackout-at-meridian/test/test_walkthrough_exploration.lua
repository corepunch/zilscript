local Session = require("zilscript.reader.Session")
local Hero = require("books.blackout-at-meridian.test.hero")
local City = require("books.blackout-at-meridian.test.city_walk")
local zones = require("books.blackout-at-meridian.test.exploration")

-- A new route cannot bypass the original river rescue even if the player
-- reaches its gate from the wrong side before finding the instructions.
do
	local early = Hero.new(97)
	early:force(100)
	local path, e = early.w, early.env
	path:play({ "choose lens", "north", "rescue tram", "east", "disable console",
		"west", "west", "down", "east", "north", "north", "north" })
	assert(e.HERE == e.MD_X_PUMP_WALK)
	path:play({ { "north", expect = "footbolt still holds" },
		{ "pull red footbolt", expect = "Check the tide slate" },
		"west", "south", "south", "read tide slate", "north", "north", "east",
		{ "pull red footbolt", expect = "platform is still down" }, })
	assert(not e.MD_X_RIVER_OPEN and e.HERE == e.MD_X_PUMP_WALK)
end

local hero = Hero.new(97)
hero:force(100)
local walk, env = hero.w, hero.env
local visited, exercised, typed, linked = {}, {}, 0, 0

local function includes(output, expected, command)
	assert(output:find(expected, 1, true), command .. " did not produce " .. expected .. ": " .. output)
end

local function play(command, target, byLink)
	local before = env.HERE
	if byLink then
		local query = walk.game:resume("choices")
		assert(query.ok, query.error)
		local selected
		for _, card in ipairs(query.choices) do
			if card.command == command and card.id:match("^mdx%.") then
				selected = walk.game:resume("choice-select:" .. card.id)
				break
			end
		end
		assert(selected and selected.ok and selected.command == command,
			"No authored expansion card for " .. command .. " in " .. tostring(before))
		linked = linked + 1
	else
		typed = typed + 1
	end
	local output = walk:command(command)
	assert(not target or env.HERE == env[target], command .. ": expected " .. tostring(target) .. ", got " .. walk:room())
	visited[env.HERE] = true
	return output
end
local function base(_, command) return play(command) end
local opposites = { north = "south", south = "north", east = "west", west = "east", up = "down", down = "up" }

local session = Session.new()
session.engine = {
	items = function()
		local list = walk.game:resume("room-items")
		for _, item in ipairs(walk.game:resume("inventory-items")) do list[#list + 1] = item end
		return list
	end,
}

local function menuOffers(command)
	session:refreshEngineState()
	for _, idea in ipairs(session:suggestions(command)) do
		if idea.text == command .. " " then return true end
	end
	return false
end

local function checkRestore(take, noun, object, surface)
	local filename = os.tmpname()
	local ok, err = pcall(function()
		assert(env.SAVE(filename))
		includes(play(take), "Taken.", take)
		assert(env.LOC(object) == env.WINNER)
		assert(env.RESTORE(filename))
		assert(env.LOC(object) == surface and env.HERE == env.MD_X_JUNCTION_SHELTER)
		assert(env.MD_X_CIVIC_OPEN and env.MD_X_RIVER_OPEN)
		includes(play("examine " .. noun), "fits the slot", noun)
	end)
	os.remove(filename)
	assert(ok, err)
end

local function explore(zone)
	local rooms, seen = {}, {}
	for _, room in ipairs(zone.rooms) do rooms[room[1]] = room end
	assert(env.HERE == env[zone.entrance], zone.name)
	assert(not env[zone.flag], zone.name .. " shouldn't open without a decision")
	-- Prove every local edge and its real parser reverse. Delay the exit room
	-- until the instruction card has been read from the far side of the wing.
	local last = zone.rooms[#zone.rooms][1]
	local function visit(room)
		seen[room[1]] = true
		for i = 3, #room do
			local o = room[i]
			assert(env.LOC(env[o[1]]) == env.HERE, o[1])
			for step = 2, #o, 2 do
				includes(play(o[step], room[1], step == 4), o[step + 1], o[step])
			end
			assert(not exercised[o[1]], o[1])
			exercised[o[1]] = true
		end
		if room[1] == "MD_X_DROWNED_READING_ROOM" then
			play("take return stamp", room[1], true)
			assert(env.LOC(env.MD_X_STAMP) == env.WINNER)
			assert(not menuOffers("put return stamp on tally tray"), "reader offered a partner in another room")
		elseif room[1] == "MD_X_INVOICE_BRIDGE" then
			play("take brass paperweight", room[1], true)
			assert(env.LOC(env.MD_X_PAPERWEIGHT) == env.WINNER)
		elseif room[1] == "MD_X_JUNCTION_SHELTER" then
			local place = "put return stamp on tally tray"
			assert(menuOffers(place), "reader did not offer the available pair")
			local save = os.tmpname()
			assert(env.SAVE(save))
			local ok, err = pcall(function()
				local typedReply = play(place, room[1])
				assert(env.LOC(env.MD_X_STAMP) == env.MD_X_TALLY)
				assert(not menuOffers(place), "floor item must not get a carried action")
				assert(env.RESTORE(save) and menuOffers(place))
				local tappedReply = play(place, room[1], true)
				assert(typedReply == tappedReply, "typed and companion actions disagree")
			end)
			os.remove(save)
			assert(ok, err)
			assert(env.LOC(env.MD_X_STAMP) == env.MD_X_TALLY)
			includes(play("search tally tray"), "little rabbit", "search tally tray")
			checkRestore("take return stamp", "return stamp", env.MD_X_STAMP, env.MD_X_TALLY)
		elseif room[1] == "MD_X_COLD_GALLERY" then
			assert(menuOffers("put brass paperweight on frost cloth"), "reader did not offer the paperweight on cloth")
			includes(play("put brass paperweight on frost cloth", room[1], true), "brass pear on the cloth", "place weight")
			assert(env.LOC(env.MD_X_PAPERWEIGHT) == env.MD_X_CLOTH)
			includes(play("pull frost cloth"), "holds the cloth flat", "pull frost cloth")
		elseif room[1] == "MD_X_TEA_CORNER" then
			includes(play("open tea thermos"), "already open", "open thermos again")
			includes(play("close tea thermos"), "saving the heat", "close thermos")
			includes(play("close tea thermos"), "already closed", "close thermos again")
		elseif room[1] == "MD_X_ROOF_ANNEX" then
			includes(play("close folded stretcher"), "fold it tight", "close stretcher")
		end
		if room[1] == last then
			assert(env[zone.flag], zone.name .. " didn't open")
			local direction
			for _, edge in ipairs(room[2]) do if edge[2] == zone.exit then direction = edge[1] end end
			assert(direction)
			play(direction, zone.exit, true)
			play(opposites[direction], last, true)
			local control = room[3]
			includes(play(control[4]), "already open", control[4])
			includes(play(control[2]), "open and holding", control[2])
		end
		for _, edge in ipairs(room[2]) do
			local direction, id = table.unpack(edge)
			if rooms[id] and id ~= last then
				play(direction, id, true)
				if not seen[id] then visit(rooms[id]) end
				play(opposites[direction], room[1], true)
			end
		end
	end
	local entry = zone.rooms[1][1]
	play(zone.entry, entry, true)
	visit(rooms[entry])
	play(opposites[zone.entry], zone.entrance, true)
	assert(not seen[last], last)
	-- Walk from the start to the now-understood crossing, without teleporting.
	local queue = { { entry, {} } }
	local reached = { [entry] = true }
	local route
	while #queue > 0 do
		local id, path = table.unpack(table.remove(queue, 1))
		if id == last then route = path; break end
		for _, edge in ipairs(rooms[id][2]) do
			if rooms[edge[2]] and not reached[edge[2]] then
				local nextPath = { table.unpack(path) }
				nextPath[#nextPath + 1] = edge
				queue[#queue + 1] = { edge[2], nextPath }
				reached[edge[2]] = true
			end
		end
	end
	assert(route)
	play(zone.entry, entry, true)
	for _, edge in ipairs(route) do play(edge[1], edge[2], true) end
	visit(rooms[last])
	for i = #route, 1, -1 do
		play(opposites[route[i][1]], i > 1 and route[i-1][2] or entry, true)
	end
	play(opposites[zone.entry], zone.entrance, true)
	for room in pairs(rooms) do assert(seen[room], "Unvisited room " .. room) end
end

for _, c in ipairs({ "choose lens", "north", "rescue tram", "east", "disable console" }) do play(c) end
City.river(walk, 1, base)
City.clinic(walk, 1, base)
City.market(walk, 1, base)

play("east", "MD_FOOTWAY")
play("east", "MD_QUAY")
play("east", "MD_RIVER_STAIRS")
explore(zones[1])
play("west"); play("west", "MD_FOOTWAY")
explore(zones[4])
play("west", "MD_TRIAGE")
play("north", "MD_AMBULANCE_BAY")
explore(zones[2])
play("south", "MD_TRIAGE")
play("west", "MD_MARKET_ARCADE")
explore(zones[3])
play("east", "MD_TRIAGE")

for _, c in ipairs({
	"up", "read circuit ledger", "north", "put insulated link in booster mount",
	"north", "put buffer cell in buffer socket", "north", "listen to crossover horn",
	"north", "turn transfer drum", "south", "west", "south",
}) do play(c) end
explore(zones[5])
for _, c in ipairs({
	"north", "east", "north", "east", "pull inspection latch", "east",
	"use feeder handset", "down", "disable console",
}) do play(c) end
assert(walk.finishes == 1)
for _, result in ipairs({
	"dry pump walk", "parent calls a child", "carries bread high",
	"little chalk suns", "two blurry ears", "paper star on the brass pear", "Signal Watch answers", "THE LIGHTS OF MERIDIAN",
}) do includes(walk.output, result, "ending") end
local function count(set) local n = 0; for _ in pairs(set) do n = n + 1 end; return n end
assert(count(exercised) == 76)
assert(count(visited) == 70, count(visited))
print(string.format("ok - Meridian exploration: %d rooms, %d distinct objects (228 authored probes), %d typed and %d companion commands",
	count(visited), count(exercised), typed, linked))
