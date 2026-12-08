-- Walk real exits and resolve optional German object names through the parser.
local Walk = require("tests.story_walk")
local story = "books-de.pocket-weather.pocket-weather"
local function check(walk, command, object)
	local output = walk:command(command)
	assert(walk.env.PRSO == walk.env[object], command .. " resolved incorrectly: " .. output)
end

local roof = Walk.new(story)
roof:play({ "norden", "oben", "westen", "oben" })
check(roof, "untersuche blechwimpel", "PW_TIN_PENNANT")
roof:play({ "norden" })
check(roof, "untersuche dachfernrohr", "PW_ROOF_SPYGLASS")
roof:play({ "süden", "osten" })
check(roof, "untersuche doppelzeiger", "PW_DOUBLE_POINTER")
roof:play({ "osten" })
check(roof, "untersuche holzkeil", "PW_WOODEN_WEDGE")
roof:play({ "süden" })
check(roof, "untersuche zaumseil", "PW_ORANGE_BRIDLE")
roof:play({ "westen" })
check(roof, "untersuche stempel", "PW_GREEN_STAMP")
roof:play({ "süden" })
check(roof, "untersuche bleischwelle", "PW_LEAD_SILL")
roof:play({ "westen" })
check(roof, "untersuche kettenglied", "PW_BLACK_LINK")

-- Their shared six-character prefix must not make these two objects ambiguous.
local dock = Walk.new(story)
dock:play({ "norden", "oben", "osten", "osten" })
check(dock, "untersuche bremsspule", "PW_BRAKE_SPOOL")
check(dock, "untersuche bremsstift", "PW_BRAKE_PEG")
print("ok - German Pocket Weather optional vocabulary and compound collisions")
