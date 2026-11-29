-- Static lower bound for original adventure world size. This does NOT prove
-- reachability, narrative value, or that the parser can perform an action.
-- Run the book's walkthroughs, vocabulary lint, and the artistic review too.
local parser = require("zilscript.parser")
local Story = require("zilscript.reader.Story")
local minimum = tonumber(arg[1]) or 70
assert(minimum >= 0 and minimum % 1 == 0, "Usage: lua scripts/check-book-scale.lua [minimum]")
local setupOnly = {
	["last-door-of-battleworld"] = { ["SETUP-DESK"] = true },
	["the-water-that-answers"] = { ["PROFILE-DESK"] = true },
}
local standardInteraction = {
	ACTORBIT = true, CONTBIT = true, DOORBIT = true, LIGHTBIT = true,
	ONBIT = true, READBIT = true, SURFACEBIT = true, TAKEBIT = true,
	TURNBIT = true, VEHBIT = true, WEARBIT = true,
}

local function properties(form)
	local result = {}
	for i = 2, #form do
		local property = form[i]
		local p = property[1]
		if p and p.value then
			local key = p.value:upper()
			-- A room's IN exit is not its containing room table.
			if key ~= "IN" or not property[2] or property[2].value ~= "TO" then
				result[key] = property
			end
		end
	end
	return result
end

local function interactable(props, setup, name)
	if name == "ADVENTURER" or name == "PLAYER" then return false end
	if not props.SYNONYM or #props.SYNONYM < 2 then return false end
	local parent = props.IN and props.IN[2]
	if parent and setup[parent.value] then return false end
	if props.ACTION or props.TEXT then return true end
	local flags = props.FLAGS or {}
	for i = 2, #flags do
		if standardInteraction[flags[i].value] then return true end
	end
	return false
end

local catalog = assert(io.popen("find books -mindepth 2 -maxdepth 2 -name game.json -type f | sort"))
local missed, count = 0, 0
for manifest in catalog:lines() do
	local book = assert(manifest:match("^books/([^/]+)/game%.json$"), manifest)
	local setup = setupOnly[book] or {}
	local room, object, qualifying = {}, {}, {}
	for _, filename in ipairs(Story.of("books/" .. book).words) do
		for _, form in ipairs(parser.parse_file(filename)) do
			if form.name == "ROOM" or form.name == "OBJECT" then
				local name = assert(form[1].value)
				local props = properties(form)
				if form.name == "ROOM" and not setup[name] then
					room[name] = true
				elseif form.name == "OBJECT" then
					object[name] = true
					if interactable(props, setup, name) then qualifying[name] = true end
				end
			end
		end
	end
	local function size(entries)
		local n = 0
		for _ in pairs(entries) do n = n + 1 end
		return n
	end
	local rooms, objects, interactive = size(room), size(object), size(qualifying)
	local below = rooms < minimum or interactive < minimum
	if below then missed = missed + 1 end
	count = count + 1
	print(("%-26s %3d rooms  %3d objects  %3d interaction candidates%s")
		:format(book, rooms, objects, interactive, below and "  < goal" or ""))
end
assert(catalog:close() and count > 0, "no original books found")
if missed > 0 then
	io.stderr:write(("%d/%d books below the static %d-room/%d-object bar.\n")
		:format(missed, count, minimum, minimum))
	os.exit(1)
end
