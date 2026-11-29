-- This is a loader/parser size test, not a quota for authored adventures.
-- Keep the user-facing package order: load the Zork substrate first, then
-- place the destination rooms before ordinary objects in the story module.
local runtime = require("zilscript.runtime")
local entry = os.tmpname()
local dungeon = entry .. "-dungeon"
local zork = {
	"main", "clock", "parser", "syntax", "macros", "objects", "movement", "verbs",
	"globals", "helpers", "extra-syntax", "extra-verbs", "scenery",
}
local function write(path, lines)
	local file = assert(io.open(path, "w"))
	assert(file:write(table.concat(lines, "\n"), "\n"))
	assert(file:close())
end

local ok, err = xpcall(function()
	local sources = {
		"<VERSION ZIP>",
		"<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT LAND>",
	}
	for _, part in ipairs(zork) do
		sources[#sources + 1] = ('<INSERT-FILE "zork.%s">'):format(part)
	end
	sources[#sources + 1] = ('<INSERT-FILE "%s">'):format(dungeon:match("[^/\\]+$"))
	write(entry, sources)

	local world = {}
	for n = 1, 128 do
		local back = n > 1 and (" (WEST TO R%03d)"):format(n - 1) or ""
		local forth = n < 128 and (" (EAST TO R%03d)"):format(n + 1) or ""
		local diagonal = n == 128 and " (NW TO R127)" or n == 127 and " (SE TO R128)" or ""
		world[#world + 1] = ('<ROOM R%03d (IN ROOMS) (DESC "Room %d") (LDESC "The test corridor passes Room %d.") (FLAGS RLANDBIT ONBIT)%s%s%s>')
			:format(n, n, n, back, forth, diagonal)
	end
	for n = 1, 308 do
		local room = n == 308 and 128 or (n - 1) % 128 + 1
		world[#world + 1] = ('<OBJECT F%03d (IN R%03d) (DESC "Fixture %d") (SYNONYM F%03d) '
			.. '(FLAGS NDESCBIT TAKEBIT) (ACTION FIXTURE-F)>'):format(n, room, n, n)
	end
	world[#world + 1] = '<ROUTINE FIXTURE-F () <COND (<VERB? EXAMINE> <TELL "The parser reached " D ,PRSO ,PERIOD>)>>'
	world[#world + 1] = '<ROUTINE GO () <SETG HERE ,R001> <SETG WINNER ,ADVENTURER> '
		.. '<SETG PLAYER ,ADVENTURER> <SETG LIT T> <MOVE ,WINNER ,HERE> <V-LOOK> <MAIN-LOOP> <AGAIN>>'
	write(dungeon, world)

	local env = runtime.create_game_env()
	assert(runtime.init(env, true))
	env.require("zilscript")
	env.INSERT_FILE(entry)
	env.FINALIZE_REFERENCES()
	env.FINALIZE_SYNTAX()
	assert(env.R128 <= 255 and env.F308 > 255, "test must cross the object-byte boundary")
	local game = runtime.create_game(env, true)
	assert(game:start():find("Room 1", 1, true))
	for n = 2, 128 do
		assert(game:resume("east"):find("Room " .. n, 1, true) and env.HERE == env[("R%03d"):format(n)],
			("room %d cannot be reached through its declarative exit"):format(n))
	end
	assert(game:resume("examine f308"):find("The parser reached Fixture 308", 1, true))
	assert(game:resume("take f308"):find("Taken", 1, true) and env.LOC(env.F308) == env.WINNER)
	-- These property numbers may match object IDs reserved for pronouns.
	-- They are still directions, including when the pronoun has no referent.
	env.P_IT_OBJECT, env.P_HIM_OR_HER = nil, nil
	assert(game:resume("northwest"):find("Room 127", 1, true) and env.HERE == env.R127)
	assert(game:resume("go southeast"):find("Room 128", 1, true) and env.HERE == env.R128)
	assert(game:resume("west"):find("Room 127", 1, true))
	assert(game:resume("drop f308"):find("Dropped", 1, true) and env.LOC(env.F308) == env.R127)
end, debug.traceback)
os.remove(entry)
os.remove(dungeon)
assert(ok, err)
print("ok - 128 declarative rooms and 308 items, including inspecting and moving an object above ID 255")
