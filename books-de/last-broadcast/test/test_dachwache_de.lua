local Walk = require("tests.story_walk")
local module = "books-de.last-broadcast.last-broadcast"
local menu, typed = Walk.new(module, 97), Walk.new(module, 97)
for _, command in ipairs({"norden", "westen", "westen", "oben", "norden", "osten", "norden", "norden"}) do
	assert(menu:command(command) == typed:command(command))
end
local function choose(suffix, expected)
	local id = "last-broadcast.watch." .. suffix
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
choose("slot", "Zwei gelbe Lichter")
assert(menu.env.LB_LOW_WET_SEEN and typed.env.LB_LOW_WET_SEEN)
choose("drain")
choose("drain.open", "Stopfen hebt sich")
choose("drain.low")
choose("slot", "ein gelbes Licht")
assert(menu.env.LB_LOW_DRY_SEEN and typed.env.LB_LOW_DRY_SEEN)
choose("recess")
choose("fen", "Zwei Lichter, eine Leuchte")
assert(menu.env.LB_WATCH_ENTERED and typed.env.LB_WATCH_ENTERED)
choose("sheet", "BESTÄTIGTE LAMPEN: 1")
choose("high")
choose("frame", "eine Lampe")
choose("high.loft")
choose("hood.close", "Kehle wird dunkel")
choose("loft.high")
choose("high.drain")
choose("drain.low")
choose("slot", "Kein gelbes Licht")
choose("drain")
choose("drain.close", "glatte Fläche")
print("ok - German roof watch distinguishes reflection and lamp")
