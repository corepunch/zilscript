-- Internal capture used by regenerate-walkthroughs.py. Load the shipped story
-- and use the same typed inputs as the relevant parser integration tests.
local parser = require("zilscript.parser")
local Story = require("zilscript.reader.Story")
local names = require("zilscript.compiler.utils")
local Walk = require("tests.story_walk")
local scope, output = assert(arg[1]), assert(arg[2])
assert(scope:match("^books/[a-z0-9-]+$") or scope:match("^prototypes/marvel/mh[37]$"))
local roomNames = {}
for _, worldFile in ipairs(Story.of(scope).words) do
	for _, form in ipairs(parser.parse_file(worldFile)) do
		if form.name == "ROOM" then
			local id = form[1].value
			local title = id
			for i = 2, #form do
				local property = form[i]
				if property[1] and property[1].value == "DESC" and property[2] then title = property[2].value end
			end
			roomNames[names.normalizeIdentifier(id)] = { id = id, title = title }
		end
	end
end

local all, source = {}, nil
local new = Walk.new
Walk.new = function(module, ...)
	local walk = new(module, ...)
	if not module:find(scope:gsub("/", ".") .. ".", 1, true) then return walk end
	local world = {}
	for key, room in pairs(roomNames) do
		local id = rawget(walk.env, key)
		if type(id) == "number" then world[id] = room end
	end
	local trace = { events = {}, opening = walk.output, source = source,
		firstRoom = world[walk.env.HERE], finished = false, restores = 0 }
	all[#all + 1] = trace
	local restore = walk.env.RESTORE
	walk.env.RESTORE = function(...)
		local ok = restore(...)
		if ok then trace.restores = trace.restores + 1 end
		return ok
	end
	local resume = walk.game.resume
	walk.game.resume = function(game, input)
		local before = world[walk.env.HERE]
		local response = resume(game, input)
		-- A companion selection does not advance the game until it submits
		-- the returned command. Structured queries are not player prose.
		if type(input) == "string" and type(response) == "string" and response:match("%S") then
			trace.events[#trace.events + 1] = {
				before = before, after = world[walk.env.HERE], command = input, response = response,
				epoch = trace.restores,
			}
			trace.finished = walk.finishes > 0
		end
		return response
	end
	return walk
end
for i = 3, #arg do
	source = arg[i]
	assert(loadfile(source))()
end

local function quote(s)
	return "\"" .. s:gsub('[%z\1-\31\\"]', function(c)
		if c == '"' or c == "\\" then return "\\" .. c end
		return string.format("\\u%04x", c:byte())
	end) .. "\""
end
local function obj(o)
	if not o then return "null" end
	return "{\"id\":" .. quote(o.id) .. ",\"title\":" .. quote(o.title) .. "}"
end
local f = assert(io.open(output, "wb"))
f:write("[")
for i, trace in ipairs(all) do
	if i > 1 then f:write(",") end
	f:write('{"source":', quote(trace.source), ',"opening":', quote(trace.opening), ',"firstRoom":', obj(trace.firstRoom),
		',"finished":', tostring(trace.finished), ',"restores":', trace.restores, ',"events":[')
	for j, event in ipairs(trace.events) do
		if j > 1 then f:write(",") end
		f:write('{"before":', obj(event.before), ',"after":', obj(event.after), ',"command":', quote(event.command),
			',"response":', quote(event.response), ',"epoch":', event.epoch, "}")
	end
	f:write("]}")
end
f:write("]\n")
assert(f:close())
