-- Baseline editorial pass. A forced location isolates a room's text from
-- earlier route decisions. Walkthroughs exercise the real gates and clocks.
local parser = require("zilscript.parser")
local Story = require("zilscript.reader.Story")
local names = require("zilscript.compiler.utils")
local Walk = require("tests.story_walk")

local setupRooms = { ["SETUP-DESK"] = true, ["PROFILE-DESK"] = true }
local examination = {
	["bell-grew-leaves"] = {"COURT", "examine cobbles", "rocks with a tiny clack"},
	["blackwood-horror"] = {"ISOLATION-WARD", "examine wall scratches", "stops at shoulder height"},
	["borrowed-tomorrows"] = {"FOLDING", "examine folding board", "years of elbows"},
	["house-of-the-ebb"] = {"KITCHEN", "examine child's mug", "clean around the lip"},
	["last-broadcast"] = {"LB-STUDIO", "examine microphone", "Its tiny plate says HEATER"},
	["last-door-of-battleworld"] = {"BW-COUNTER-SHELF", "examine parcel hatch", "near wheel catches the light"},
	["limehouse-killings"] = {"GARDEN", "examine fountain", "tarnished coins"},
	["museum-unsent-signals"] = {"DEAD-LETTERS", "examine wooden spool", "FOR REVIEW. FILED AS BLANK."},
	["pocket-weather"] = {"VANE-DECK", "examine weather vane", "A brass rooster rides"},
	["silent-vector"] = {"COOLANT", "examine coolant pump", "square torque fitting"},
	["station-minus-one"] = {"SN-SERVICE-WARM", "examine warming hob", "HEAT THE BRICK FIRST"},
	["the-midnight-ledger"] = {"SCALEHOUSE", "examine weigh scale", "eleven pounds lighter"},
	["the-water-that-answers"] = {"PUMP-ROOM", "examine relay cover", "one rusted screw"},
	["wondertown"] = {"WT-DUCK-RELEASE-BAY", "examine tin test duck", "all tin"},
}

local function enter(walk, room)
	local env = walk.env
	env.HERE = assert(env[names.normalizeIdentifier(room)], room)
	assert(env.LOC(env.HERE) == env.ROOMS, room .. " is not a playable room")
	env.MOVE(env.WINNER, env.HERE)
	-- Read the visible description even where a player needs a lantern.
	env.LIT = true
	env.CLOCK_PAUSED = true
end

local printLooks = arg[1] == "--print-looks"
local maxWords = 50
local total = 0
for i = printLooks and 2 or 1, #arg do
	local path = arg[i]
	local story = Story.of(path)
	local walk = Walk.new(story.module, 97)
	local seen, roomCount = {}, 0
	for _, source in ipairs(story.words) do
		for _, form in ipairs(parser.parse_file(source)) do
			if form.name == "ROOM" then
				local room = form[1].value
				if not seen[room] and not setupRooms[room] then
					seen[room] = true
					enter(walk, room)
					local reply = walk:command("look")
					local where = path .. "/" .. room
					local _, words = reply:gsub("%S+", "")
					assert(words <= maxWords, ("%s: %d words in LOOK\n%s"):format(where, words, reply))
					assert(not reply:match("%f[%a]Paths:") and not reply:match("%f[%a]Exits:")
						and not reply:match("%f[%a]Ways lead") and not reply:match("%f[%a]Paths lead"),
						where .. ": navigation belongs in the scene\n" .. reply)
					if printLooks then print(where .. "\n> look\n" .. reply) end
					roomCount = roomCount + 1
				end
			end
		end
	end
	local example = examination[path:match("[^/]+$")]
	if example then
		enter(walk, example[1])
		assert(not walk:command("look"):find(example[3], 1, true), path .. ": close detail leaked into LOOK")
		walk.env.LIT = true

		local reply = walk:command(example[2])
		assert(reply:find(example[3], 1, true), path .. ": close detail missing from EXAMINE\n" .. reply)
	end
	print(("%s: %d rooms checked with LOOK"):format(path, roomCount))
	total = total + roomCount
end
assert(total > 0, "Pass at least one books/<slug> directory")
print(("%d playable rooms checked"):format(total))
