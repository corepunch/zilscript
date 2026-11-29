-- Run walkthroughs against the real game and count unique rooms reached and
-- objects exercised by the parser. This is coverage evidence, not a substitute
-- for reviewing how the actions and locations serve the story.
local runtime = require("zilscript.runtime")
local parser = require("zilscript.parser")
local Story = require("zilscript.reader.Story")
local names = require("zilscript.compiler.utils")
local slug = assert(arg[1], "usage: lua scripts/trace-book-walkthroughs.lua BOOK [--require-70] [TEST ...]")
assert(slug:match("^[a-z0-9-]+$"), "expected a book name")
local path = "books/" .. slug
local roomNames, itemNames = {}, {}
local setup = { ["SETUP-DESK"] = true, ["PROFILE-DESK"] = true }
for _, worldFile in ipairs(Story.of(path).words) do
	for _, node in ipairs(parser.parse_file(worldFile)) do
		local name = node[1] and node[1].value
		if node.name == "ROOM" and not setup[name] then
			roomNames[name] = true
		elseif node.name == "OBJECT" and name ~= "ADVENTURER" and name ~= "PLAYER" then
			local setupProp = false
			for i = 2, #node do
				local field = node[i]
				if field[1] and field[1].value == "IN" and field[2] and setup[field[2].value] then
					setupProp = true
				end
			end
			if not setupProp then itemNames[name] = true end
		end
	end
end
local visited, resolved, touched = {}, {}, {}
local function bump(set, name, action)
	if not name or not action then return end
	set[name] = set[name] or {}
	set[name][action] = true
end
local function idMap(env, source)
	local result = {}
	for name in pairs(source) do
		local id = rawget(env, names.normalizeIdentifier(name))
		if type(id) == "number" and id > 0 then result[id] = name end
	end
	return result
end

local originalCreate = runtime.create_game
runtime.create_game = function(env, ...)
	local game = originalCreate(env, ...)
	local rooms, items = idMap(env, roomNames), idMap(env, itemNames)
	if next(rooms) == nil then return game end
	for id, name in pairs(rooms) do
		assert(env.LOC(id) == env.ROOMS, "not a room in scope: " .. name)
	end
	local function visit()
		local room = rooms[env.HERE]
		if room then visited[room] = true end
	end
	local originalStart, originalResume = game.start, game.resume
	game.start = function(self, ...)
		local output = originalStart(self, ...)
		visit()
		return output
	end
	game.resume = function(self, input)
		local perform, apply = env.PERFORM, env.APPLY
		local function state(id)
			if not id then return nil end
			return tostring(env.LOC(id)) .. ":" .. tostring(env.FSETQ(id, env.OPENBIT))
				.. ":" .. tostring(env.FSETQ(id, env.ONBIT)) .. ":" .. tostring(env.FSETQ(id, env.WEARBIT))
		end
		env.PERFORM = function(action, direct, indirect, ...)
			for _, id in ipairs({direct or false, indirect or false}) do
				bump(resolved, items[id], action)
			end
			local a, b = items[direct] and state(direct), items[indirect] and state(indirect)
			local result = perform(action, direct, indirect, ...)
			if a and a ~= state(direct) then bump(touched, items[direct], action) end
			if b and b ~= state(indirect) then bump(touched, items[indirect], action) end
			return result
		end
		env.APPLY = function(routine, ...)
			local d, i, action = env.PRSO, env.PRSI, env.PRSA
			local target
			if routine and action and select("#", ...) == 0 then
				if items[d] and routine == env.GETP(d, env.PQACTION) then
					target = items[d]
				elseif items[i] and routine == env.GETP(i, env.PQACTION) then
					target = items[i]
				end
			end
			local answer = apply(routine, ...)
			if target and answer and answer ~= 0 then bump(touched, target, action) end
			return answer
		end
		local ok, reply = pcall(originalResume, self, input)
		env.PERFORM, env.APPLY = perform, apply
		assert(ok, reply)
		visit()
		return reply
	end
	return game
end

local requireScale = arg[2] == "--require-70"
local paths = {}
for i = requireScale and 3 or 2, #arg do paths[#paths + 1] = arg[i] end
if #paths == 0 then
	local files = assert(io.popen("find " .. path .. "/test -type f -name 'test_walkthrough_*.lua' | sort"))
	for file in files:lines() do paths[#paths + 1] = file end
	assert(files:close())
end
assert(#paths > 0, slug .. ": no Lua walkthroughs found")
for _, script in ipairs(paths) do assert(loadfile(script))() end
runtime.create_game = originalCreate

local function count(t)
	local n = 0
	for _ in pairs(t) do n = n + 1 end
	return n
end
local missing = {}
for name in pairs(roomNames) do if not visited[name] then missing[#missing + 1] = name end end
table.sort(missing)
local multiverb = 0
for _, actions in pairs(touched) do if count(actions) >= 2 then multiverb = multiverb + 1 end end
print(("%s: %d/%d rooms visited; %d/%d objects parsed, %d had a custom response or changed state (%d used multiple verbs)")
	:format(slug, count(visited), count(roomNames), count(resolved), count(itemNames), count(touched), multiverb))
if #missing > 0 then print("Not visited by these walkthroughs: " .. table.concat(missing, ", ")) end
if requireScale then
	assert(count(roomNames) >= 70, slug .. ": fewer than 70 playable rooms")
	assert(#missing == 0, slug .. ": not every authored room was reached")
	assert(count(touched) >= 70, slug .. ": fewer than 70 objects actually exercised in play")
end
