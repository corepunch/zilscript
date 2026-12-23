local Walk = require("tests.story_walk")

-- A title on its own can resolve to the right person, followed by an
-- error for the surname. Compare the entire reply, including its end.
local function same(w, dotted, plain, expected)
	local before = w.env.MOVES
	local reply = w:command(dotted)
	assert(w.env.MOVES == before + 1 and reply:find(expected, 1, true), dotted .. "\n" .. reply)
	assert(reply == w:command(plain), dotted .. " differs from " .. plain .. "\n" .. reply)
end

for _, root in ipairs({ "books", "books-de" }) do
	local de = root == "books-de"
	local function start(slug)
		return Walk.new(root .. "." .. slug .. "." .. slug)
	end
	local examine = de and "untersuche " or "examine "
	local w = start("last-broadcast")
	w:play(de and { "n", "w", "öffne Tasche", "nimm Verband" }
		or { "n", "w", "open bag", "take dressing" })
	if de then
		same(w, "zeige Dr. Edith Shaw den Verband", "zeige Dr Edith Shaw den Verband", "nicht untersucht")
	else
		same(w, "show dressing to Dr. Edith Shaw", "show dressing to Dr Edith Shaw", "not examined")
	end
	local before = w.env.MOVES
	local reply = w:command(examine .. "Dr. Shaw. " .. examine .. (de and "Verband" or "dressing"))
	assert(w.env.MOVES == before + 2 and reply:find("Edith Shaw", 1, true)
		and reply:find(de and "Kopfwunde" or "head wound", 1, true), reply)
	assert(not w.env.LB_EDITH_CLEARED)
	local separator = de and "fehlt ein Verb" or "no verb"
	assert(w:command(examine .. "Dr . Shaw"):find(separator, 1, true))
	w:command(de and "zeige Dr. Shaw den Verband" or "show dressing to Dr. Shaw")
	assert(w.env.LB_EDITH_CLEARED)
	before = w.env.MOVES
	w:command(examine .. "Dr. " .. (de and "schau" or "look"))
	assert(w.env.MOVES == before + 2, "A new verb after a period starts a command")
	w:play({ de and "o" or "e", de and "o" or "e" })
	assert(w:command(examine .. "R. Bell"):find(separator, 1, true))
	same(w, examine .. "Bell", examine .. "Ruth Bell", "Ruth Bell")
	w:play({ "w", de and "oben" or "up" })
	same(w, examine .. "Mercer", examine .. "Ada Mercer", "Ada Mercer")

	w = start("limehouse-killings")
	w:play({ "n", de and "o" or "e" })
	same(w, examine .. "Dr. Moriarty", examine .. "Moriarty", de and "Folianten" or "folios")
	w:play({ "w", de and "unten" or "down", "w", "s" })
	same(w, examine .. "Mr. Hudson", examine .. "Hudson", "Hudson")

	w = start("last-door-of-battleworld")
	w:play(de and { "Storm", "nimm Kupferspule", "n", "stecke Kupferspule in den Schlitz", "n" }
		or { "Storm", "take coil", "n", "put coil in relay", "n" })
	same(w, examine .. "Ms. Marvel", examine .. "Marvel", "Marvel")

	w = start("silent-vector")
	w:play({ de and "drücke Schalter" or "push switch", "n", "n" })
	same(w, examine .. "Dr. Mara Vale", examine .. "Mara", "Mara")

	-- The reception key has the single-character adjective 3.
	w = start("blackwood-horror")
	w:play({ "n", "w", de and "untersuche Papiere" or "examine scattered papers" })
	local key = de and "Schlüssel" or "key"
	local split = w:command(examine .. "3. " .. key)
	assert(split == w:command(examine .. "3 . " .. key))
	assert(split ~= w:command(examine .. "3 " .. key))
end
print("ok - English and German titles and command breaks")
