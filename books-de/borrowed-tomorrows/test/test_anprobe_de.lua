local Walk = require("tests.story_walk")
local story = "books-de.borrowed-tomorrows.borrowed-tomorrows"
local walk = Walk.new(story, 97)
local env = walk.env
local function choose(id, expected)
	local picked = env.COMPANION_SELECT("bt.fitting." .. id)
	assert(picked.ok, id .. ": " .. tostring(picked.error))
	local response = walk:command(picked.command)
	if expected then assert(response:find(expected, 1, true), response) end
end

walk:play({
	"öffne den Schrank", "nimm das Morgenblatt", "Westen", "Süden", "Süden", "Süden", "Westen",
})
choose("cushion")
choose("steps")
choose("slate", "ZEIT GENUG")
choose("bench", "Die Bank wackelt")
choose("edda", "Zum Nähen brauche ich beide Hände")
walk:play({
	{ "gib Morgenblatt zu Edda", expect = "ihr Abendessen verlieren" },
	{ "stecke Morgenblatt unter Schusterbank", expect = "Sitzkissen aus alten Mänteln" },
	{ "lege Sitzkissen auf Schusterbank", expect = "Versuch es unter dem kurzen Bein" },
})
assert(env.LOC(env.BT_EDDA) == env.BT_LAST_FITTING and env.ON_LOAN)
choose("wedge", "bis zu seiner Haustür")
assert(env.LOC(env.BT_WAITING_CUSHION) == env.BT_FIT_FOOT and env.LOC(env.BT_EDDA) == env.BT_AWL_TURN)
walk:play({ { "schau unter Bankbein", expect = "an dieser Ecke" } })
choose("awl", "ohne auf die Uhr zu sehen")
walk:play({
	{ "untersuche Stiefel", expect = "Zwei Stiche" },
	"Osten", "Norden", "Oben", "Osten", "lege Morgenblatt auf Faltbrett", "Norden",
	"stecke Morgenblatt in Rahmen", { "lies Rahmen", expect = "Klappen aus" },
})
assert(env.PUBLISHED_LOAN and walk.finishes == 1)

local alternative = Walk.new(story, 97)
alternative:play({
	"Unten", "Süden", "Westen", "Westen",
	{ "setz dich auf Schusterbank", expect = "Die Bank wackelt nicht mehr" },
})
local ending = alternative.env
assert(ending.LOC(ending.BT_EDDA) == ending.BT_AWL_TURN and not ending.ON_LOAN)
print("Die Bibliothek der geliehenen Morgen: beide Lösungen an der Schusterbank geprüft")
