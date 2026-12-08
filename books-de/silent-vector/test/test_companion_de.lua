local Walk = require("tests.story_walk")
local module = "books-de.silent-vector.silent-vector"
local rooms = {
	"LATTICE", "CERAM", "SPOOLTURN", "STENCIL", "MASK", "SURVEYOR", "CLIPJOINT", "TRIM",
	"ROOTS", "CRESS", "SLEEVE", "MIST", "FOODTAG", "TRAY", "SOIL", "PERCH",
	"ANTER", "SOUND", "BASTION", "CASE", "COUNTER", "VALVE", "BREATH", "TRAP",
	"BED", "WRITING", "SOUNDCLOTH", "COINS", "MATTRESS", "MARAWASH", "INSOCK", "OUTLINE",
	"STUTTER", "EDGE", "DIAL2", "TRIAL", "POCHE", "MUTE", "SHARD", "MEMENTO",
	"WIND", "CRANK", "CARGO", "LATCH", "FLAG", "LIBRAR", "RISER", "VEST",
	"OBS", "NUMBERS", "SILVER", "STILE", "ASH", "SHUTTER", "GUARD", "TRANSFER",
}

local function enter(walk, name)
	local env = walk.env
	env.HERE = assert(env["VX_" .. name], name)
	env.MOVE(env.WINNER, env.HERE)
end

local function choose(walk, id)
	local query = walk.env.COMPANION_QUERY()
	assert(query.ok, query.error)
	for _, candidate in ipairs(query.choices) do
		if candidate.id == id then
			local selected = walk.env.COMPANION_SELECT(id)
			assert(selected.ok, id)
			return selected.command, walk.game:resume(selected.command)
		end
	end
	error("missing choice " .. id)
end

for _, withEquipment in ipairs({ false, true }) do
	local menu, typed = Walk.new(module, 97), Walk.new(module, 97)
	if withEquipment then
		for _, walk in ipairs({ menu, typed }) do
			for _, name in ipairs({ "STRIP", "WRENCH", "SHEARS", "WAFER" }) do
				walk.env.MOVE(walk.env[name], walk.env.WINNER)
			end
		end
	end
	for _, room in ipairs(rooms) do
		enter(menu, room)
		enter(typed, room)
		for _, action in ipairs({ "examine", "act" }) do
			local id = "silent-vector.annex." .. room:lower() .. "." .. action
			local command, result = choose(menu, id)
			for _, errorText in ipairs({ "Ich kenne dieses Wort", "Was meinst du:",
				"Hier kannst du nichts davon sehen:", "Was möchtest du" }) do
				assert(not result:find(errorText, 1, true), id .. " [" .. command .. "]: " .. result)
			end
			local typedResult = typed.game:resume(command)
			assert(result == typedResult, id .. " differs between menu and typed play:\n" .. result .. "\n" .. typedResult)
		end
	end
end

-- Opening the two optional interlocks permits every advertised annex exit.
-- Its label must name the room actually reached by the selected command.
local navigation = Walk.new(module, 97)
for _, gate in ipairs({
	{ room = "TRAP", id = "trap.north", flag = "VX_READBACK_OPEN" },
	{ room = "DIAL2", id = "dial2.south", flag = "VX_READBACK_OPEN" },
	{ room = "OUTLINE", id = "outline.south", flag = "VX_LADDER_OPEN" },
	{ room = "RISER", id = "riser.north", flag = "VX_LADDER_OPEN" },
}) do
	enter(navigation, gate.room)
	local id = "silent-vector.annex." .. gate.id
	for _, isOpen in ipairs({ false, true }) do
		navigation.env[gate.flag] = isOpen
		local found = false
		for _, choice in ipairs(navigation.env.COMPANION_QUERY().choices) do
			if choice.id == id then found = true end
		end
		assert(found == isOpen, id .. " does not match the interlock")
	end
end
navigation.env.VX_READBACK_OPEN = true
navigation.env.VX_LADDER_OPEN = true
for _, room in ipairs(rooms) do
	enter(navigation, room)
	local query = navigation.env.COMPANION_QUERY()
	assert(query.ok, query.error)
	local exits = {}
	for _, candidate in ipairs(query.choices) do
		if candidate.group == "move" and candidate.id:find("^silent%-vector%.annex%.") then table.insert(exits, candidate) end
	end
	for _, candidate in ipairs(exits) do
		enter(navigation, room)
		local source = navigation.env.HERE
		choose(navigation, candidate.id)
		assert(navigation.env.HERE ~= source, candidate.id .. " did not move")
		local title = navigation.env.GETP(navigation.env.HERE, navigation.env.PQDESC)
		assert(candidate.label == "Weiter: " .. title,
			candidate.id .. " names " .. candidate.label .. " but leads to " .. tostring(title))
	end
end

print("ok - German Silent Vector annex choices match typed commands")
