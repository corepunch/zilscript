local City = {}

local function play(walk, commands, run)
	for _, command in ipairs(commands) do
		local output = (run or walk.command)(walk, command)
		walk:record(output)
	end
end

function City.river(walk, crew, run)
	play(walk, {
		"west", "west", "read flood gauge", "north", "turn yard wheel", "west",
		"open pump chest", "take ferry hook", "east", "north",
		"put ferry hook in ferry line", "rescue deckhand", "west",
		crew == 1 and "pull clinic lever" or "pull market lever",
		"south", "read quay manifest", "west", "read detour board", "west", "read incident board",
	}, run)
	assert(walk.env.HERE == walk.env.MD_TRIAGE and walk.env.MD_CREW == crew)
end

function City.clinic(walk, crew, run)
	play(walk, {
		"north", crew == 1 and "use bay intercom" or "turn hand pump", "north", "examine ramp rail",
		"north", "read ward card", "north", "push ward trolley", "rescue clinic patients",
		"south", "west", "open supply cabinet", "take insulated link", "east", "north",
		"north", "push ward repeater", "north", "read roof plate", "use roof plate",
		"south", "south", "south", "south", "south", "south",
	}, run)
	assert(walk.env.HERE == walk.env.MD_TRIAGE and walk.env.MD_CLINIC_REPORT)
end

function City.market(walk, crew, run)
	play(walk, { "west", "read load board", "north" }, run)
	if crew == 1 then
		play(walk, { "west", "take wheel chock", "east", "put wheel chock under market cart" }, run)
	end
	play(walk, {
		"pull cart brake", "north", "pull awning strap", "north", "push rescue bench",
		"rescue stallholders", "west", "open battery locker", "take buffer cell", "east",
		"north", "pull roof beacon", "south", "south", "south", "south", "east",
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
