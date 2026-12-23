-- The draft's main puzzle is playable; optional districts remain untranslated.
local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
walk:play({
	{ "hilfe", expect = "bemalte Tafel" },
	{ "läute glocke", expect = "Festeres Läuten hilft nicht" },
	"osten", { "lese signaltafel", expect = "drei Bilder" }, { "heb den schilfdocht auf", expect = "Halm ist innen hohl" },
	"westen", "norden", { "dreh den hahn auf", expect = "Wasser strömt" },
	{ "dreh den hahn auf", expect = "bereits in die Schale" },
	{ "weiche den docht ein", expect = "saugt sich voll" }, "osten",
	{ "öffne laden", expect = "Nebel kommt herein" }, "westen", "süden",
	{ "lege docht in glocke", expect = "Wurzel hält ihn fest" },
	{ "läute glocke", expect = "DREI BLÄTTER FÜR JA" },
})
assert(not walk:running(), "Die Glocke muss das Ende erreichen")
assert(walk.env.PATTERN_KNOWN and walk.env.WET_WICK, "Die Tafel und der nasse Docht müssen erhalten bleiben")
print("ok - deutsche Glocken-Hauptroute; Nebenwege bleiben Entwurf")
