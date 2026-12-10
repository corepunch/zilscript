local runtime = require("zilscript.runtime")
local Text = require("zilscript.text")

local roomAliases = {
	en = {
		store = "Tool Store", yard = "Station Yard", hall = "Upper Hall",
		["station catwalk"] = "Mast Walk", catwalk = "Mast Walk", ["relay door"] = "Relay Room"
	},
	de = {
		lager = "Werkzeuglager", hof = "Funkhof", studio = "Funkstudio",
		laufsteg = "Maststeg", ["oberer flur"] = "Oberer Flur", ["oberen flur"] = "Oberer Flur",
		flur = "Oberer Flur", absatz = "Ablauf", ["absatz am ablauf"] = "Ablauf", kanaleingang = "Abflusskanal"
	}
}
local articles = {
	the = true, to = true, der = true, die = true, das = true, dem = true,
	den = true, ["in"] = true, ins = true, im = true, am = true, zum = true, zur = true, zu = true
}

local function roomName(name)
	name = Text.lower(name):gsub("[%s%.!?]+$", ""):gsub("^%s+", "")
	while true do
		local first, rest = name:match("^(%S+)%s+(.+)$")
		if not articles[first] then break end
		name = rest
	end
	return (name:gsub("ä", "ae"):gsub("ö", "oe"):gsub("ü", "ue"):gsub("ß", "ss"))
end

local function findRoom(env, name, language)
	local target = roomName(name)
	local alias = roomAliases[language][target]
	if alias then target = roomName(alias) end
	local room = env.FIRSTQ(env.ROOMS)
	while room and room ~= 0 do
		local title = env.GETP(room, env.PQDESC)
		if title and roomName(title) == target then return room end
		room = env.NEXTQ(room)
	end
end

local directions = { "NORTH", "EAST", "SOUTH", "WEST", "NE", "SE", "SW", "NW", "UP", "DOWN", "IN", "OUT" }

local function traversable(env, exit, size)
	if size == env.UEXIT then return true end
	if size == env.CEXIT then return env.ZIL_TRUE(env.VALUE(env.GETB(exit, env.CEXITFLAG))) end
	if size == env.DEXIT then return env.FSETQ(env.GETB(exit, env.DEXITOBJ), env.OPENBIT) end
	return false
end

local function routeTo(env, destination)
	local queue = { { room = env.HERE, steps = {} } }
	local seen = { [env.HERE] = true }
	local blocked
	for _, route in ipairs(queue) do
		if route.room == destination then return route.steps end
		for _, direction in ipairs(directions) do
			local exit = env.GETPT(route.room, env._DIRECTIONS[direction])
			local size = env.PTSIZE(exit)
			if size == env.UEXIT or size == env.CEXIT or size == env.DEXIT then
				local room = env.GETB(exit, env.REXIT)
				if not seen[room] and traversable(env, exit, size) then
					seen[room] = true
					local steps = { table.unpack(route.steps) }
					table.insert(steps, { direction = direction:lower(), room = room })
					table.insert(queue, { room = room, steps = steps })
				elseif not seen[room] and room == destination and not blocked then
					blocked = env.GET(exit, env.CEXITSTR)
				end
			end
		end
	end
	return nil, blocked
end

function playTurn(entry, seed, commands, command)
	local env = runtime.create_game_env()
	env.END_WITHOUT_PROMPT = true
	env.math = setmetatable({ randomseed = function() end }, { __index = math })
	math.randomseed(seed)

	assert(runtime.init(env), "Could not initialize ZILScript")
	-- The skill owns saves. ZIL's terminal commands would use a shared file.
	env.SAVE = function() return false end
	env.RESTORE = function() return false end
	env.require("zilscript")
	assert(runtime.load_modules(env, { entry }, { silent = true }), "Could not load the adventure")

	local cues = {}
	env.outputCue = function(kind, offset, value, style)
		table.insert(cues, { kind = kind, offset = offset, value = value, style = style })
	end

	local game = runtime.create_game(env, true)
	local function resume(input)
		cues = {}
		local name = input:match("^travel:(.+)$")
		if not name then return game:resume(input) end

		local language = env.BOOK_LANGUAGE == "de" and "de" or "en"
		local room = findRoom(env, name, language)
		if not room then
			return language == "de" and "Diesen Ort kenne ich nicht. Nenne einen Ort aus der Geschichte oder eine Richtung."
				or "I don't know that place. Say a place from the story or a direction."
		end
		local steps, blocked = routeTo(env, room)
		if not steps then
			if blocked and blocked ~= 0 then
				env.PRINT(blocked)
				return env.TAKE_OUTPUT()
			end
			return language == "de" and "Dorthin führt gerade kein offener Weg."
				or "There's no open route there right now."
		end
		if #steps == 0 then return game:resume("look") end
		local output
		for _, step in ipairs(steps) do
			cues = {}
			output = game:resume(step.direction)
			if not game:is_running() or env.HERE ~= step.room then break end
		end
		return output
	end

	local output = game:start()
	for _, previous in ipairs(commands) do
		assert(game:is_running(), "Saved command follows the ending")
		output = resume(previous)
	end
	if command and game:is_running() then
		output = resume(command)
	end
	return { text = output or "", cues = #cues > 0 and cues or nil, running = game:is_running() }
end
