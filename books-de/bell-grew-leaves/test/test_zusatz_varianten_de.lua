local walk = require("tests.story_walk").new("books-de.bell-grew-leaves.bell-grew-leaves")
local e = walk.env

walk:play({"osten", "nimm docht", "westen", "norden", "westen", "lies fliese",
	"osten", "süden", "osten", "oben", "drehe probeblatt", "osten", "nimm übungsblatt",
	"lege übungsblatt auf startbrett", "drücke holzriegel"})
for _ = 1, 6 do walk:command("untersuche startbrett") end
assert(e.INQ(e.BL_RUSSET_LEAF, e.BL_KNITTER_STEP), "Ein verfehltes Blatt bleibt an den Schnüren auffindbar")
walk:play({"süden", {"nimm übungsblatt", expect = "Genommen"}, "oben",
	{"hebe netz", expect = "Probeblatt schwebt"}, "unten", "norden",
	"lege übungsblatt auf startbrett", "drücke holzriegel"})
for _ = 1, 6 do walk:command("untersuche startbrett") end
assert(e.INQ(e.BL_RUSSET_LEAF, e.BL_KNIT_LANDING_NET), "Das erhöhte Netz fängt denselben wiederholten Versuch")
walk:play({"süden", "oben", {"nimm übungsblatt", expect = "Genommen"},
	{"senke netz", expect = "Faden klappt herunter"}})
assert(not e.BL_KNIT_LANDING_NET_DONE, "Das Netz bleibt umkehrbar")
print("ok - deutsches Probeblatt: verfehltes Blatt bergen, Fangnetz anheben und wieder senken")
