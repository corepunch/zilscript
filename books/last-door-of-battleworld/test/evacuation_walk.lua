local Evacuation = {}

function Evacuation.choose(walk, command)
	local menu = walk.game:resume("choices")
	assert(menu.ok, menu.error)
	for _, card in ipairs(menu.choices) do
		if card.command == command then
			local chosen = walk.game:resume("choice-select:" .. card.id)
			assert(chosen.ok and chosen.command == command, card.id)
			return walk:command(chosen.command)
		end
	end
	if command == "north" or command == "south" or command == "east" or command == "west"
		or command == "up" or command == "down"
		or command == "read family board" or command == "pull grain scoop"
		or command == "open ration chest" then
		return walk:command(command)
	end
	error(command .. " was missing from the companion menu at " .. walk:room())
end

local function play(walk, commands, run)
	for _, command in ipairs(commands) do
		(run or walk.command)(walk, command)
	end
end

function Evacuation.dispatch(walk, route, run)
	play(walk, { "east", "north", "read passenger board", "south", "west", "south", "south", "up" }, run)
	play(walk, { route == 1 and "pull ridge lever" or "pull canal lever", "down", "north", "north" }, run)
	assert(walk.env.HERE == walk.env.MARKET and walk.env.BW_SIGNAL_ROUTE == route)
end

function Evacuation.muster(walk, route, run)
	play(walk, { "west", "north", "read family board", "north", "pull grain scoop", "north", "open ration chest", "north", "read muster roll", "east" }, run)
	assert(walk.env.HERE == walk.env.BWX_RECEIVING_HOUSE and walk.env.BW_MUSTER_ROUTE == route)
end

function Evacuation.readyVillage(walk, route, run)
	Evacuation.dispatch(walk, route, run)
	Evacuation.muster(walk, route, run)
	play(walk, { "open receiving gate", "down" }, run)
	assert(walk.env.HERE == walk.env.MARKET and walk.env.BW_EVAC_ROUTE == route)
end

function Evacuation.readyShip(walk, run)
	if walk.env.HERE == walk.env.BW_WORLDSHIP then play(walk, { "north" }, run) end
	assert(walk.env.HERE == walk.env.BW_CONVERTER)
end

return Evacuation
