-- Lock the compact source inventory for each shipped book. Walkthrough traces
-- separately verify reachability and effective object responses.
local parser = require("zilscript.parser")
local Story = require("zilscript.reader.Story")
assert(#arg == 0, "Usage: lua scripts/check-book-scale.lua")
local expected = {
	["bell-grew-leaves"] = {17, 40, 39},
	["blackout-at-meridian"] = {27, 79, 79},
	["blackwood-horror"] = {23, 121, 117},
	["borrowed-tomorrows"] = {19, 37, 37},
	["house-of-the-ebb"] = {12, 31, 29},
	["last-broadcast"] = {20, 80, 78},
	["last-door-of-battleworld"] = {25, 50, 47},
	["limehouse-killings"] = {12, 94, 94},
	["museum-unsent-signals"] = {16, 36, 34},
	["night-signal"] = {20, 24, 24},
	["pocket-weather"] = {20, 66, 66},
	["silent-vector"] = {14, 51, 51},
	["station-minus-one"] = {27, 59, 57},
	["the-midnight-ledger"] = {7, 33, 32},
	["the-water-that-answers"] = {19, 26, 23},
	["wondertown"] = {20, 106, 104},
}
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

local function identifiers(story)
	local ids = {ROOM = {}, OBJECT = {}}
	for _, filename in ipairs(story.words) do
		for _, form in ipairs(parser.parse_file(filename)) do
			if ids[form.name] then ids[form.name][assert(form[1].value)] = true end
		end
	end
	return ids
end

local catalog = assert(io.popen("find books -mindepth 2 -maxdepth 2 -name game.json -type f | sort"))
local seen, count, mismatches = {}, 0, {}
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
	local target = assert(expected[book], book .. ": add an explicit compact inventory policy")
	seen[book] = true
	local mismatch = rooms ~= target[1] or objects ~= target[2] or interactive ~= target[3]
	count = count + 1
	print(("%-26s %3d rooms  %3d objects  %3d interaction candidates%s")
		:format(book, rooms, objects, interactive, mismatch and "  inventory changed" or ""))
	if mismatch then
		table.insert(mismatches, ("%s: expected %d rooms/%d objects/%d interaction candidates")
			:format(book, target[1], target[2], target[3]))
	end
	local germanDir = "books-de/" .. book
	local german = assert(io.open(germanDir .. "/" .. book .. ".zil", "r"),
		book .. ": missing German package entry")
	german:close()
	local englishIds = identifiers(Story.of("books/" .. book))
	local germanIds = identifiers(Story.of(germanDir))
	for kind, ids in pairs(englishIds) do
		for id in pairs(ids) do
			assert(germanIds[kind][id], book .. ": German edition is missing " .. kind .. " " .. id)
		end
		for id in pairs(germanIds[kind]) do
			assert(ids[id], book .. ": German edition has unmatched " .. kind .. " " .. id)
		end
	end
end
assert(catalog:close() and count > 0, "no original books found")
for book in pairs(expected) do assert(seen[book], "inventory policy has no source package: " .. book) end
if #mismatches > 0 then
	io.stderr:write(table.concat(mismatches, "\n") .. "\n")
	os.exit(1)
end
