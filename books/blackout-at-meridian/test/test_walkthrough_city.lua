local Hero = require("books.blackout-at-meridian.test.hero")
local City = require("books.blackout-at-meridian.test.city_walk")

local rooms = {}
local function play(walk, command)
	local output = walk:command(command)
	rooms[walk.env.HERE] = true
	return output
end

local function choose(walk, command)
	local query = walk.game:resume("choices")
	assert(query.ok, query.error)
	for _, card in ipairs(query.choices) do
		if card.command == command then
			assert(not card.id:match("^fallback"), card.id)
			local selected = walk.game:resume("choice-select:" .. card.id)
			assert(selected.ok and selected.command == command, card.id)
			return play(walk, command)
		end
	end
	error(command .. " is missing from the companion menu at " .. walk:room())
end

local function includes(output, expected)
	assert(output:find(expected, 1, true), output)
end

for crew = 1, 2 do
	local hero = Hero.new(97)
	hero:force(100)
	local walk, env = hero.w, hero.env
	local run = crew == 1 and play or choose
	for _, command in ipairs({ "choose lens", "north", "rescue tram", "east", "disable console" }) do
		run(walk, command)
	end
	assert(walk:running() and env.MD_RELAY)
	if crew == 1 then
		includes(play(walk, "examine console"), "still need to clear their feeds")
		includes(play(walk, "disable console"), "waiting for the city's clearance")
	end
	assert(walk:running() and not env.MD_CLEAR)

	local function check(game, command)
		local typed = command
		if crew == 1 and command == "use roof plate" then typed = "press stud" end
		if crew == 1 and command == "put wheel chock under market cart" then typed = "put chock under wheel" end
		if crew == 1 and command == "pull cart brake" then typed = "release brake" end
		local output = run(game, typed)
		if command == "use bay intercom" then includes(output, "Inez answers through the intercom") end
		if command == "turn hand pump" then includes(output, "ramp rises flush with the floor") end
		if command == "pull cart brake" then
			includes(output, crew == 1 and "The chock takes the weight" or "Inez's crew takes the weight")
		end
		if command == "read roof plate" then
			assert(not env.MD_CLINIC_REPORT)
			includes(output, "Use the roof plate to press it.")
		end
		if command == "use roof plate" then
			assert(env.MD_CLINIC_REPORT and not output:find("nothing special", 1, true), output)
		end
		if command == "listen to crossover horn" then
			includes(output, crew == 1 and "Mara comes through first" or "Tomas comes through first")
		end
		if crew == 1 and command == "put ferry hook in ferry line" then
			includes(play(game, "talk to deckhand"), "The line's holding")
			includes(play(game, "help"), "RESCUE DECKHAND")
		end
		if crew == 1 and command == "pull awning strap" then
			includes(play(game, "look"), "The awning strap is tied back")
		end
		return output
	end

	City.river(walk, crew, check)
	assert(env.MD_MANIFEST_READ and env.MD_FERRY)
	if crew == 1 then
		walk:play({ "east", "east", "north" })
		includes(play(walk, "pull market lever"), "The crew is out on the call")
		assert(env.MD_CREW == 1)
		walk:play({ "south", "west", "west" })
	end
	if crew == 1 then
		City.clinic(walk, crew, check)
		includes(play(walk, "up"), "needs reports from the clinic and market")
		assert(not env.MD_ROOFS and env.HERE == env.MD_TRIAGE)
		City.market(walk, crew, check)
	else
		City.market(walk, crew, check)
		assert(not env.MD_ROOFS and env.HERE == env.MD_TRIAGE)
		City.clinic(walk, crew, check)
	end
	assert(env.MD_ROOFS)

	-- The installed clinic link stays in the circuit. The buffer and
	-- district replies still have to be checked before making the transfer.
	local function verifyHeights(game, command)
		if crew == 1 and command == "put insulated link in booster mount" then
			includes(play(game, "put cell in booster"), "belongs in the accumulator hall")
			assert(env.LOC(env.MD_BUFFER_CELL) == env.WINNER)
		end
		local output = check(game, command)
		if crew == 1 and command == "put insulated link in booster mount" then
			includes(play(game, "take insulated link"), "Leave it seated")
			includes(play(game, "look"), "The clinic link is seated")
		end
		if crew == 1 and command == "put buffer cell in buffer socket" then
			includes(play(game, "look"), "keeps it steady through the gusts")
		end
		if crew == 1 and command == "use feeder handset" then
			includes(play(game, "look"), "The steps down to the relay are open")
		end
		return output
	end
	City.heights(walk, verifyHeights)
	includes(walk.output, crew == 1 and "The clinic lights come on first" or "The market lights come on first")
	assert(env.MD_CLEAR and walk.finishes == 1 and not walk:running())
end

local count = 0
for _ in pairs(rooms) do count = count + 1 end
assert(count == 32, string.format("visited %d of 32 main-route rooms", count))
print("ok - Meridian visits all 32 main-route rooms across both crew decisions, including a companion-only victory")
