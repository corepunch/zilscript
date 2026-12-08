-- The draft's main puzzle is playable; optional districts remain untranslated.
local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
walk:play({
	{ "läute glocke", expect = "Festeres Läuten hilft nicht" },
	"osten", { "lese signaltafel", expect = "drei Bilder" }, "nimm docht",
	"westen", "norden", { "drehe hahn", expect = "Wasser strömt" },
	{ "lege docht in schale", expect = "saugt sich voll" }, "osten",
	{ "öffne laden", expect = "Nebel kommt herein" }, "westen", "süden",
	{ "lege docht in glocke", expect = "Wurzel hält ihn fest" },
	{ "läute glocke", expect = "DREI BLÄTTER FÜR JA" },
})
assert(not walk:running(), "Die Glocke muss das Ende erreichen")
assert(walk.env.PATTERN_KNOWN and walk.env.WET_WICK, "Die Tafel und der nasse Docht müssen erhalten bleiben")
print("ok - deutsche Glocken-Hauptroute; Nebenwege bleiben Entwurf")
