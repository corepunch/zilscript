-- Static comparison of story-owned source, not a release or quality gate.
local parser = require("zilscript.parser")

local function atom(node)
	if node and (node.type == "ident" or node.type == "symbol" or node.type == "number") then
		return tostring(node.value):upper()
	end
end

local function props_of(form)
	local props = {}
	for i = 2, #form do
		local child = form[i]
		if child.type == "list" and atom(child[1]) then props[atom(child[1])] = child end
	end
	return props
end

local function tally(forms)
	local n = {rooms = 0, objects = 0, actions = 0, descriptions = 0, containers = 0,
		routines = 0, interrupts = 0, arm_sites = 0, stop_sites = 0, computed_arms = 0}
	local words = {SYNONYM = {occurrences = 0, distinct = {}}, ADJECTIVE = {occurrences = 0, distinct = {}}}
	local routines, targets = {}, {}

	local function callback(node)
		local word = atom(node)
		-- Bare callback (local books) or global routine reference (Beyond Zork).
		-- A dot denotes a local variable, not a statically named callback.
		if word then return word:match("^,?([%w_][%w_%-?]*)$") end
	end
	local function visit(node)
		if node.type == "placeholder" then return end
		if node.name == "QUEUE" then
			local target = callback(node[1])
			if target then
				targets[target] = true
				n.arm_sites = n.arm_sites + 1
			else
				n.computed_arms = n.computed_arms + 1
			end
		elseif node.name == "DEQUEUE" or node.name == "DISABLE" then
			n.stop_sites = n.stop_sites + 1
		end
		for _, child in ipairs(node) do visit(child) end
	end

	for _, form in ipairs(forms) do
		if form.name == "ROOM" or form.name == "OBJECT" then
			local props = props_of(form)
			local room = form.name == "ROOM" or (props.LOC and atom(props.LOC[2]) == "ROOMS")
			if room then
				n.rooms = n.rooms + 1
			else
				n.objects = n.objects + 1
				for stat, prop in pairs({actions = "ACTION", descriptions = "DESCFCN", containers = "CONTFCN"}) do
					if props[prop] and props[prop][2] then n[stat] = n[stat] + 1 end
				end
			end
			for key, metric in pairs(words) do
				for i, token in ipairs(props[key] or {}) do
					local word = i > 1 and atom(token)
					if word then
						metric.occurrences = metric.occurrences + 1
						metric.distinct[word] = true
					end
				end
			end
		elseif form.name == "ROUTINE" then
			local name = assert(atom(form[1]), "unnamed ROUTINE")
			n.routines = n.routines + 1
			if name:match("^I%-") then n.interrupts = n.interrupts + 1 end
			routines[name] = true
		end
		visit(form)
	end
	local function size(set)
		local count = 0
		for _ in pairs(set) do count = count + 1 end
		return count
	end
	n.callbacks = 0
	n.targets = {}
	for target in pairs(targets) do
		if routines[target] then
			n.callbacks = n.callbacks + 1
			table.insert(n.targets, target)
		end
	end
	table.sort(n.targets)
	n.named_targets = size(targets)
	n.synonyms, n.unique_synonyms = words.SYNONYM.occurrences, size(words.SYNONYM.distinct)
	n.adjectives, n.unique_adjectives = words.ADJECTIVE.occurrences, size(words.ADJECTIVE.distinct)
	return n
end

local function read_standalone(root, entry, resolve)
	local seen, files, forms = {}, {}, {}
	local function scan(file)
		if seen[file] then return end
		seen[file] = true
		table.insert(files, file)
		for _, form in ipairs(assert(parser.parse_file(root .. "/" .. file))) do
			table.insert(forms, form)
			if form.name == "INSERT-FILE" then
				assert(form[1] and form[1].type == "string", "nonliteral INSERT-FILE: " .. file)
				local child = resolve(form[1].value)
				if child then scan(child) end
			end
		end
	end
	scan(entry)
	return forms, files
end

local function local_book(book)
	return read_standalone("books/" .. book, book .. ".zil", function(id)
		if id:match("^zork%.") then return nil end
		local name = id:match("^books%." .. book:gsub("%-", "%%-") .. "%.(.+)$") or id
		assert(name:match("^[%w_%-]+$"), "new non-local include needs a census decision: " .. id)
		return name .. ".zil"
	end)
end

local beyond_world = {events = true, people = true, monsters = true, places = true, things = true, rarities = true}
local beyond_platform = {constants = true, macros = true, syntax = true, misc = true, parser = true, verbs = true}
local function beyond_zork(full)
	return read_standalone("infocom/beyondzork", "beyond.zil", function(id)
		local name = id:lower()
		assert(beyond_world[name] or beyond_platform[name], "new Beyond Zork include needs a census decision: " .. id)
		if full or beyond_world[name] then return name .. ".zil" end
	end)
end

if arg[1] == "--self-test" then
	local counts = tally(parser.parse([[
;<OBJECT COMMENTED-OUT (SYNONYM RED)>
"fake <ROUTINE I-STRING ()>"
<ROOM ONE (ADJECTIVE RED)>
<OBJECT TWO (LOC ROOMS) (SYNONYM PLAZA)>
<OBJECT HELPER (LOC LOCAL-GLOBALS) (ACTION X-F)
 (DESCFCN X-DESC) (CONTFCN X-CONT) (SYNONYM COAT ROBE)
 (ADJECTIVE RED LONG)>
<OBJECT ROBE (SYNONYM ROBE CLOAK)>
<ROUTINE I-A () ;<QUEUE ,I-FAKE> <QUEUE ,I-B> <QUEUE .RTN> <DISABLE <INT I-B>>>
<ROUTINE I-B () <DEQUEUE ,I-B>>
<ROUTINE START () <QUEUE I-B 3> <QUEUE ,OUTSIDE>>
]]))
	for k, v in pairs({rooms = 2, objects = 2, actions = 1, descriptions = 1, containers = 1,
		synonyms = 5, unique_synonyms = 4, adjectives = 3, unique_adjectives = 2, routines = 3,
		interrupts = 2, callbacks = 1, arm_sites = 3, stop_sites = 2, computed_arms = 1, named_targets = 2}) do
		assert(counts[k] == v, ("%s: expected %d; got %s"):format(k, v, tostring(counts[k])))
	end
	local forms, files = local_book("blackout-at-meridian")
	assert(#forms > 0 and #files > 1)
	for _, file in ipairs(files) do assert(not file:match("zork")) end
	local _, core = beyond_zork(false)
	local _, full = beyond_zork(true)
	assert(#core == 7 and #full == 13, "unexpected Beyond Zork source selection")
	print("Story census checks passed.")
	return
end
assert(not arg[1] or arg[1] == "--sources", "Usage: lua scripts/audit-book-depth.lua [--sources|--self-test]")

local function row(label, filename, files)
	local n = tally(filename)
	print(("%-24s %4d %4d %4d %4d %4d  %4d/%-4d %4d/%-4d %4d %4d %4d/%-4d %4d %4d %4d")
		:format(label, n.rooms, n.objects, n.actions, n.descriptions, n.containers,
			n.synonyms, n.unique_synonyms, n.adjectives, n.unique_adjectives,
			n.routines, n.interrupts, n.callbacks, n.named_targets, n.arm_sites, n.stop_sites, n.computed_arms))
	if arg[1] == "--sources" then
		print("  source: " .. table.concat(files, ", "))
		print("  queued local routines: " .. table.concat(n.targets, ", "))
	end
end

print("STORY                    ROOM  OBJ  ACT DESC CONT    SYN/UNIQ   ADJ/UNIQ  RTN   I-  CB/TGT   ARM STOP  DYN")
row("Beyond Zork story files", beyond_zork(false))
row("Beyond Zork full source", beyond_zork(true))
for _, book in ipairs({"blackout-at-meridian", "pocket-weather", "station-minus-one", "last-broadcast"}) do
	row(book, local_book(book))
end
