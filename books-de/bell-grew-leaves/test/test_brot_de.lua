local walk = require("tests.story_walk").new("books-de.bell-grew-leaves.bell-grew-leaves")
walk:play({
	"unten", "norden", "westen",
	{ "brich brot", expect = "Heb zuerst das Brot auf" },
	"nimm brot", { "brich brot", expect = "weiche Mitte" },
	"westen", "westen", { "lege mitte auf klappe", expect = "Omas Finger" },
})
assert(walk.env.INQ(walk.env.BL_LOAF_HEART, walk.env.BL_GRAN), "Oma muss die Brotmitte erhalten")
print("ok - deutsches Brot durch die Fensterklappe")
