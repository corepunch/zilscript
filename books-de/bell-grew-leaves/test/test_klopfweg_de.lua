local walk = require("tests.story_walk").new("books-de.bell-grew-leaves.bell-grew-leaves")
walk:play({
	"norden", "osten", "oben", "norden", "osten", "norden",
	"nimm filzzunge", "osten", "süden",
	{ "klopfe an block", expect = "tiefes BONG" },
	{ "lege filzzunge in block", expect = "kleinen Schilflöcher" },
	{ "klopfe an block", expect = "drei kleine Ticks" },
	{ "klopfe an block", expect = "genügt vorerst" },
	"norden", { "höre klangschale", expect = "Lachen eines Kindes" },
})
assert(walk.env.BL_TAP_HEARD, "Die ferne Antwort muss gehört worden sein")
print("ok - deutscher Klopfweg und Antwort")
