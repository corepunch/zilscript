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
	error(command .. " was missing from the companion menu at " .. walk:room())
end

local function play(walk, commands, run)
	for _, command in ipairs(commands) do
		(run or walk.command)(walk, command)
	end
end

function Evacuation.dispatch(walk, route, run)
	play(walk, {
		"east", "north", "read passenger board", "north", "turn waterwheel",
		"north", "push gangplank", "north", "read survey chart", "north",
		"examine weather vane", "north", "open flare locker", "take signal flag",
		"north", "put signal flag in signal mast", "north",
		route == 1 and "pull ridge lever" or "pull canal lever",
		"down", "north", "north",
	}, run)
	assert(walk.env.HERE == walk.env.MARKET and walk.env.BW_SIGNAL_ROUTE == route)
end

function Evacuation.muster(walk, route, run)
	play(walk, { "west", "north", "read family board" }, run)
	if route == 1 then
		play(walk, { "north", "push wind screen", "east" }, run)
	else
		play(walk, { "east", "pull ferry chain", "north" }, run)
	end
	play(walk, {
		"pull grain scoop", "north", "open ration chest", "north", "read muster roll", "east",
	}, run)
	assert(walk.env.HERE == walk.env.BWX_RECEIVING_HOUSE and walk.env.BW_MUSTER_ROUTE == route)
end

function Evacuation.readyVillage(walk, route, run)
	Evacuation.dispatch(walk, route, run)
	Evacuation.muster(walk, route, run)
	play(walk, { "open receiving gate", "down" }, run)
	assert(walk.env.HERE == walk.env.MARKET and walk.env.BW_EVAC_ROUTE == route)
end

function Evacuation.readyShip(walk, run)
	play(walk, {
		"east", "read dock slate", "north", "push bridge brake", "north",
		"open cargo drawer", "take brass shunt", "north", "read return chart",
		"north", "listen to echo grille", "north", "fit brass shunt in ballast socket",
		"north", "turn return dial", "west",
	}, run)
	assert(walk.env.HERE == walk.env.BW_CONVERTER and walk.env.BW_RETURN_READY)
end

return Evacuation
