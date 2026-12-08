local Walk = require("tests.story_walk")
local module = "books-de.last-broadcast.last-broadcast"
local menu, typed = Walk.new(module, 97), Walk.new(module, 97)
local function choose(id)
	local query = menu.env.COMPANION_QUERY()
	assert(query.ok, query.error)
	local found
	for _, choice in ipairs(query.choices) do if choice.id == id then found = choice end end
	assert(found, "missing " .. id)
	local selected = menu.env.COMPANION_SELECT(id)
	assert(selected.ok, id)
	local actual, expected = menu.game:resume(selected.command), typed.game:resume(selected.command)
	assert(actual == expected, id .. " differs from typed: " .. actual)
	assert(menu.env.HERE == typed.env.HERE, id .. " reached a different room")
end
local route = {
	"landing.case", "landing.north", "hall.board", "hall.north", "office.body", "office.clock", "office.south", "hall.east", "studio.east", "control.north", "cutting.machine", "cutting.register", "cutting.weight", "cutting.east", "archive.sleeve", "archive.open", "archive.disc", "archive.ledger", "archive.west", "cutting.south", "control.south", "workshop.stylus", "workshop.spanner", "workshop.down", "generator.chart", "generator.north", "passage.stain", "passage.hatch", "passage.up", "office.time", "office.weapon", "office.south", "hall.west", "kitchen.bag", "kitchen.dressing", "kitchen.inspect", "kitchen.edith", "kitchen.west", "telegraph.receipt", "telegraph.inspect", "telegraph.tomas", "telegraph.up", "platform.east", "bunkroom.ada", "bunkroom.schedule", "bunkroom.boots", "bunkroom.inspect", "bunkroom.ledger", "bunkroom.motive", "bunkroom.down", "hall.east", "studio.east", "control.disc", "control.stylus", "control.play", "control.take-disc", "control.north", "cutting.provenance", "cutting.south", "control.west", "studio.ruth", "studio.east", "control.south", "workshop.down", "generator.north", "passage.trace", "reconstruct", "passage.up", "office.south", "hall.up", "bunkroom.accuse",
}
for _, id in ipairs(route) do choose("last-broadcast.main." .. id) end
for _, flag in ipairs({"LB_CLOCK", "LB_SOUND", "LB_PROVENANCE", "LB_ROUTE", "LB_WEAPON", "LB_TRACE", "LB_RUTH_CLEARED", "LB_EDITH_CLEARED", "LB_TOMAS_CLEARED", "LB_MOTIVE", "LB_RECONSTRUCTED", "LB_WON"}) do
	assert(menu.env[flag] and typed.env[flag], flag .. " missing")
end
print("ok - German main menu and typed play solve the case")
