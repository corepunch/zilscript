local Walk = require("tests.story_walk")
local module = "books-de.last-broadcast.last-broadcast"
local menu, typed = Walk.new(module, 97), Walk.new(module, 97)
for _, command in ipairs({"osten", "osten", "osten"}) do
	assert(menu:command(command) == typed:command(command))
end
local function choose(suffix, expected)
	local id = "last-broadcast.coat." .. suffix
	local query = menu.env.COMPANION_QUERY()
	assert(query.ok, query.error)
	local found
	for _, choice in ipairs(query.choices) do if choice.id == id then found = choice end end
	assert(found, "missing " .. id)
	local selected = menu.env.COMPANION_SELECT(id)
	assert(selected.ok, id)
	local actual, comparison = menu.game:resume(selected.command), typed.game:resume(selected.command)
	assert(actual == comparison, id .. " differs from typed: " .. actual)
	if expected then assert(actual:find(expected, 1, true), id .. ": " .. actual) end
	assert(menu.env.HERE == typed.env.HERE, id .. " changed rooms differently")
end
choose("roster", "NOLL")
choose("porch")
choose("take")
choose("steps")
choose("seam")
choose("give.ellen", "Erst das Salz")
assert(not menu.env.LB_COAT_PENDING)
choose("seam.salt")
choose("brush.take")
choose("brush", "Salz fällt")
assert(menu.env.LB_COAT_BRUSHED and typed.env.LB_COAT_BRUSHED)
choose("salt.seam")
choose("give.ellen", "nimmt dir den Mantel")
choose("issue")
choose("rack")
-- Time passes on real turns; the handoff should place the repaired coat on the rack.
while menu.env.LB_COAT_PENDING do
	assert(menu:command("warte") == typed:command("warte"))
end
assert(menu.env.LB_COAT_MENDED and typed.env.LB_COAT_MENDED)
choose("rack.take")
choose("show.noll", "Nichts bleibt hängen")
assert(not menu.env.LB_COAT_ISSUED)
choose("give.noll", "Seine Hand passt")
assert(menu.env.LB_COAT_ISSUED and typed.env.LB_COAT_ISSUED)
print("ok - German oilskin repair distinguishes showing and giving")
