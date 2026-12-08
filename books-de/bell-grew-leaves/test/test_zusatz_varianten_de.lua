local Walk = require("tests.story_walk")
local module = "books-de.bell-grew-leaves.bell-grew-leaves"

-- A leaf launched before raising the net is caught below and can be retrieved.
do
	local w = Walk.new(module)
	w:play({ "oben", "norden", "lies fliese", "oben", "osten", "unten", "osten", "drehe probeblatt", "osten", "nimm übungsblatt", "lege übungsblatt auf startbrett", "drücke holzriegel" })
	for _ = 1, 6 do w:command("untersuche startbrett") end
	assert(w.env.INQ(w.env.BL_RUSSET_LEAF, w.env.BL_SNAG_CORD), "Verfehltes Übungsblatt muss in der unteren Schnur landen")
	w:play({ "süden", "unten", { "nimm übungsblatt", expect = "Genommen" } })
	assert(w.env.INQ(w.env.BL_RUSSET_LEAF, w.env.ADVENTURER))
end

-- A missed tapping answer can be repeated and contributes to the ending once heard.
do
	local w = Walk.new(module)
	w:play({ "osten", "nimm docht", "westen", "norden", "osten", "oben", "norden", "osten", "norden", "nimm filzzunge", "osten", "süden", "lege filzzunge in block", "klopfe an block", "westen", "westen", "süden" })
	assert(w.env.BL_TAP_ANSWERED and not w.env.BL_TAP_HEARD, "Antwort außerhalb der Hörweite verpasst")
	w:play({ "norden", "osten", "osten", "norden", { "höre klangschale", expect = "noch einmal klopfen" }, "süden", "klopfe an block", "norden", "höre klangschale", { "höre klangschale", expect = "Lachen eines Kindes" } })
	assert(w.env.BL_TAP_HEARD)
	w:play({ "süden", "westen", "westen", "süden", "unten", "öffne laden", "westen", "drehe hahn", "lege docht in schale", "süden", "lege docht in glocke", { "läute glocke", expect = "Du winkst, statt zu rufen" } })
end
print("ok - verfehltes Übungsblatt und verpasste Klopfantwort wiedergefunden")
