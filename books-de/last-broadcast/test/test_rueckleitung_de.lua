local Walk = require("tests.story_walk")
local module = "books-de.last-broadcast.last-broadcast"
local menu, typed = Walk.new(module, 97), Walk.new(module, 97)
for _, command in ipairs({"norden", "westen", "westen", "oben", "norden", "norden"}) do
	assert(menu:command(command) == typed:command(command))
end
local function choose(suffix, expected)
	local id = "last-broadcast.return." .. suffix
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
choose("board", "RÜCKLEITUNG")
choose("bench")
choose("pike", "zuerst offen")
choose("crank", "Ratsche")
choose("receiver")
choose("wait")
choose("wait")
choose("strip", "einen Punkt")
assert(menu.env.LB_RETURN_OPEN_SEEN and typed.env.LB_RETURN_OPEN_SEEN)
choose("cupboard2")
choose("close", "Kupferenden")
choose("bench2")
choose("crank", "Ratsche")
choose("receiver")
choose("wait")
choose("wait")
choose("strip", "zwei Punkte")
assert(menu.env.LB_RETURN_CLOSED_SEEN and typed.env.LB_RETURN_CLOSED_SEEN)
choose("bench3")
choose("pike", "Zwei Markierungen")
choose("cupboard")
choose("open", "Rückleitung nicht")
assert(not menu.env.LB_RETURN_COUPLED and not typed.env.LB_RETURN_COUPLED)
print("ok - German return-line test distinguishes open and closed circuits")
