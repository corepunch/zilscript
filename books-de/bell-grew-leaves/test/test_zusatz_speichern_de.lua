local Walk = require("tests.story_walk")
local module = "books-de.bell-grew-leaves.bell-grew-leaves"

local function restore(route, verify, continuation)
	local game = Walk.new(module)
	game:play(route)
	local path = os.tmpname()
	assert(game.env.SAVE(path), "Speichern fehlgeschlagen")
	local loaded = Walk.new(module)
	local ok = loaded.env.RESTORE(path)
	os.remove(path)
	assert(ok, "Laden fehlgeschlagen")
	verify(loaded.env)
	loaded:play(continuation)
end

restore({ "unten", "norden", "westen", "nimm brot", "brich brot" }, function(e)
	assert(e.INQ(e.BL_LOAF_HEART, e.ADVENTURER), "Brotmitte nach Laden verloren")
end, { "westen", "westen", { "lege mitte auf klappe", expect = "Omas Finger" } })

restore({ "norden", "osten", "oben", "norden", "osten", "norden", "nimm filzzunge", "osten", "süden", "lege filzzunge in block", "klopfe an block" }, function(e)
	assert(e.INQ(e.BL_FELT_TONGUE, e.BL_TAP_BLOCK), "Filzzunge nach Laden verloren")
end, { { "klopfe an block", expect = "genügt vorerst" }, "norden", { "höre klangschale", expect = "Lachen eines Kindes" } })

restore({ "oben", "norden", "lies fliese", "oben", "osten", "unten", "osten", "drehe probeblatt", "osten", "nimm übungsblatt", "lege übungsblatt auf startbrett" }, function(e)
	assert(e.INQ(e.BL_RUSSET_LEAF, e.BL_LAUNCH_BOARD), "Übungsblatt nach Laden verloren")
end, { { "drücke holzriegel", expect = "verschwindet im Nebel" }, "süden", "oben", { "hebe netz", expect = "Probeblatt schwebt" } })

print("ok - deutsche Zusatzwege nach Speichern und Laden fortgesetzt")
