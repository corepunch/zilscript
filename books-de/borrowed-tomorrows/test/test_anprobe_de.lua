local Walk = require("tests.story_walk")
local story = "books-de.borrowed-tomorrows.borrowed-tomorrows"
local function reaches_appeals()
	local walk = Walk.new(story, 97)
	walk:play({"öffne den Schrank", "nimm das Morgenblatt", "norden", "westen"})
	assert(walk.env.HERE == walk.env.BT_APPEALS_SEAT)
	return walk, walk.env
end
local function sees(walk, command, phrase)
	local reply = walk:command(command)
	assert(reply:find(phrase, 1, true), command .. ": " .. reply)
end

local walk, e = reaches_appeals()
sees(walk, "nimm Sitzkissen", "keinem der Flicken")
walk:command("süden")
sees(walk, "untersuche Schusterbank", "kurze Ende")
sees(walk, "keile Sitzkissen unter Bankbein", "Du schiebst das Kissen")
assert(e.INQ(e.BT_WAITING_CUSHION, e.BT_FIT_FOOT))
assert(e.INQ(e.BT_RED_BOOT, e.BT_EDDA))
sees(walk, "untersuche Stiefel", "Zwei Stiche kreuzen den Riss")

local alternative, alt = reaches_appeals()
alternative:command("süden")
sees(alternative, "setz dich auf Schusterbank", "Die Bank hört auf zu wackeln")
assert(alt.INQ(alt.BT_RED_BOOT, alt.BT_EDDA))
print("Die Bibliothek der geliehenen Morgen: Schusterbank mit Kissen stabilisiert oder selbst gehalten")
