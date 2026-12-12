local City = {}

local function play(walk, commands, run)
	for _, command in ipairs(commands) do
		local output = (run or walk.command)(walk, command)
		walk:record(output)
	end
end

function City.river(walk, crew, run)
	play(walk, {
		"west", "west", "south", "north", "read tide slate", "east",
		"pull red foot bolt", "take ferry hook", "west", "south", "up",
		"put ferry hook in ferry line", "rescue deckhand", "west",
		crew == 1 and "pull clinic lever" or "pull market lever",
		"south", "read quay manifest", "east", "read incident board",
	}, run)
	assert(walk.env.HERE == walk.env.MD_TRIAGE and walk.env.MD_CREW == crew)
end

function City.clinic(walk, crew, run)
	play(walk, {
		"north", crew == 1 and "use bay intercom" or "turn hand pump", "north",
		"push ward trolley", "rescue clinic patients", "take insulated link",
		"south", "use bay intercom", "south",
	}, run)
	assert(walk.env.HERE == walk.env.MD_TRIAGE and walk.env.MD_CLINIC_REPORT)
end

function City.market(walk, crew, run)
	play(walk, {
		"west", "read load board", "push rescue bench", "rescue stallholders",
		"north", "take buffer cell", "pull roof beacon", "south", "east",
	}, run)
	assert(walk.env.HERE == walk.env.MD_TRIAGE and walk.env.MD_MARKET_REPORT)
end

function City.heights(walk, run)
	play(walk, {
		"up", "read circuit ledger", "north", "put insulated link in booster mount",
		"north", "put buffer cell in buffer socket", "north", "listen to crossover horn",
		"north", "turn transfer drum", "east", "pull inspection latch", "east",
		"use feeder handset", "down", "disable console",
	}, run)
	assert(walk.finishes == 1 and walk.output:find("THE LIGHTS OF MERIDIAN", 1, true), walk.output)
end

function City.finish(walk, crew, run)
	City.river(walk, crew, run)
	City.clinic(walk, crew, run)
	City.market(walk, crew, run)
	City.heights(walk, run)
end

return City
