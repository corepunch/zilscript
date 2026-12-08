local walk = require("tests.story_walk").new("books-de.bell-grew-leaves.bell-grew-leaves")
walk:play({
	"oben", "norden", "lies fliese", "oben", "osten", "unten", "osten", "drehe probeblatt", "osten",
	{ "nimm übungsblatt", expect = "Genommen" },
	{ "lege übungsblatt auf startbrett", expect = "dritten Mulde" },
	{ "drücke holzriegel", expect = "verschwindet im Nebel" },
	"süden", "oben", { "hebe netz", expect = "Probeblatt schwebt" },
	"untersuche netz", "untersuche netz", "untersuche netz",
})
assert(walk.env.INQ(walk.env.BL_RUSSET_LEAF, walk.env.BL_KNIT_LANDING_NET), "Das Blatt muss im Netz landen")
print("ok - deutsches Probeblatt im Fangnetz")
