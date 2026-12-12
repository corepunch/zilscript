-- Aggregate the existing parser walkthroughs across Meridian. Neither a
-- repeated declaration nor visiting the same room on two routes counts twice.
local parser = require("zilscript.parser")
local Story = require("zilscript.reader.Story")
local Walk = require("tests.story_walk")

local slug = "blackout-at-meridian"
local exclude = {
	["MD-DECKHAND"] = true, ["MD-PATIENTS"] = true, ["MD-STALLHOLDERS"] = true,
	RAIN = true, CITY = true, RIVER = true, ["DISTANT-TRAM"] = true, STATION = true,
}

local function definitions(story)
	local result = {}
	for _, path in ipairs(story.sources) do
		local file = assert(io.open(path))
		local forms = parser.parse(file:read("a"))
		file:close()
		for _, form in ipairs(forms) do
			if form.name == "ROOM" or form.name == "OBJECT" then
				local name = form[1].value
				local previous = result[name]
				assert(not previous, path .. ": duplicate definition for " .. name .. " (" .. tostring(previous) .. ", " .. form.name .. ")")
				result[name] = form.name
			end
		end
	end
	return result
end

local new, command = Walk.new, Walk.command
local story = Story.of("books/" .. slug)
local declared = definitions(story)
local translated = definitions(Story.of("books-de/" .. slug))
for name, kind in pairs(declared) do
	assert(translated[name] == kind, "German edition is missing " .. kind .. " " .. name)
end
for name, kind in pairs(translated) do
	assert(declared[name] == kind, "German edition contains an unmatched " .. kind .. " " .. name)
end
local rooms, visited, items, resolved, handled = {}, {}, {}, {}, {}
local active = setmetatable({}, { __mode = "k" })

Walk.new = function(module, ...)
	local walk = new(module, ...)
	if module ~= story.module then return walk end
	local env = walk.env
	local roomIds, itemIds = {}, {}
	for name, kind in pairs(declared) do
		local id = env[name:gsub("-", "_")]
		assert(id and id ~= 0, slug .. ": unloaded declaration " .. name)
		if kind == "ROOM" then
			assert(env.LOC(id) == env.ROOMS, slug .. ": not a playable room " .. name)
			rooms[name], roomIds[id] = true, name
		elseif kind == "OBJECT" and not exclude[name]
			and not env.FSETQ(id, env.ACTORBIT)
			and env.GETPT(id, env.PQSYNONYM) and env.GETP(id, env.PQACTION) then
			items[name], itemIds[id] = true, name
		end
	end
	active[walk] = { rooms = roomIds, items = itemIds }
	if roomIds[env.HERE] then visited[roomIds[env.HERE]] = true end
	return walk
end

Walk.command = function(walk, input)
	local ids = active[walk]
	if not ids then return command(walk, input) end
	local env = walk.env
	local perform, apply, selected = env.PERFORM, env.APPLY, {}
	env.PERFORM = function(action, direct, indirect)
		if ids.items[direct] then selected[ids.items[direct]] = true end
		if ids.items[indirect] then selected[ids.items[indirect]] = true end
		return perform(action, direct, indirect)
	end
	env.APPLY = function(routine, ...)
		-- The ZIL dispatcher invokes an object ACTION with no arguments.
		-- Other APPLY calls (rooms, containers, compiler forms, defaults)
		-- do not count as a response from the selected object.
		local direct, indirect, action = env.PRSO, env.PRSI, env.PRSA
		local target
		if routine and action and select("#", ...) == 0 then
			if ids.items[direct] and routine == env.GETP(direct, env.PQACTION) then
				target = ids.items[direct]
			elseif ids.items[indirect] and routine == env.GETP(indirect, env.PQACTION) then
				target = ids.items[indirect]
			end
		end
		local answer = apply(routine, ...)
		if target and answer and answer ~= 0 then
			handled[target] = handled[target] or {}
			handled[target][action] = true
		end
		return answer
	end
	local reply = command(walk, input)
	env.PERFORM, env.APPLY = perform, apply
	for name in pairs(selected) do resolved[name] = true end
	local room = ids.rooms[env.HERE]
	if room then visited[room] = true end
	return reply
end

local paths = assert(io.popen("find " .. story.dir .. "/test -name 'test_walkthrough_*.lua' | sort"))
local count = 0
for path in paths:lines() do
	count = count + 1
	assert(loadfile(path))()
end
assert(paths:close())
assert(count > 0, slug .. ": no campaign walkthroughs")
assert(loadfile("books-de/" .. slug .. "/test/test_walkthrough_de.lua"))()
Walk.new, Walk.command = new, command

local missing, roomCount, itemCount, resolvedCount, handledCount, actions, multi = {}, 0, 0, 0, 0, 0, 0
for room in pairs(rooms) do
	roomCount = roomCount + 1
	if not visited[room] then missing[#missing + 1] = room end
end
for _ in pairs(items) do itemCount = itemCount + 1 end
for _ in pairs(resolved) do resolvedCount = resolvedCount + 1 end
for _, verbs in pairs(handled) do
	handledCount = handledCount + 1
	local count = 0
	for _ in pairs(verbs) do count = count + 1 end
	actions = actions + count
	if count >= 2 then multi = multi + 1 end
end
table.sort(missing)
print(string.format("%s: %d/%d playable rooms visited; %d/%d items resolved",
	slug, roomCount - #missing, roomCount, resolvedCount, itemCount))
print(string.format("%d items played custom responses (%d verb/item pairs); %d handled multiple verbs",
	handledCount, actions, multi))
assert(roomCount == 27, slug .. ": expected the compact 27-room city")
assert(#missing == 0, slug .. ": unvisited rooms: " .. table.concat(missing, ", "))
assert(itemCount == 62, slug .. ": expected the retained scoped action inventory")
assert(resolvedCount >= 51, slug .. ": too few distinct objects were parsed during play")
assert(handledCount >= 43, slug .. ": too few distinct objects returned an effective custom response")
assert(multi >= 9, slug .. ": too few objects received multiple authored verb responses")

-- The routes above prove reachability. Inspect each room's baseline in
-- isolation from route side effects, using the same typed LOOK as a reader.
local overview = Walk.new(story.module, 97)
local env = overview.env
local printLooks = arg[1] == "--print-looks"
local roomNames = {}
for name in pairs(rooms) do table.insert(roomNames, name) end
table.sort(roomNames)
local longest = 0
for _, name in ipairs(roomNames) do
	local room = env[name:gsub("-", "_")]
	env.HERE = room
	env.MOVE(env.WINNER, room)
	local output = overview.game:resume("look")
	assert(not output:match("\nExits[:\n]"), name .. ": directions belong in the room prose")
	if printLooks then
		print(env.GETP(room, env.PQDESC) .. "\n> look\n" .. output)
	end
	local _, words = output:gsub("%S+", "")
	longest = math.max(longest, words)
	assert(words >= 5 and words <= 45, name .. ": overview length " .. words .. "\n" .. output)
end
print(string.format("%d rooms checked with typed LOOK; longest baseline overview: %d words", roomCount, longest))
