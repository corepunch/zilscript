local walk = require("tests.story_walk").new("books-de.bell-grew-leaves.bell-grew-leaves")
walk:play({
	{ "untersuche blasse Blätter", expect = "Dachblätter" },
	"osten", { "nimm Halm", expect = "Du nimmst den Schilfdocht" }, "westen",
	{ "benutze Docht an Wurzelglocke", expect = "in das Loch" },
	{ "läute Glocke", expect = "trockene Schilfdocht" },
	"ziehe Docht", { "gehe zum Quellweg", expect = "Die Schale ist trocken" },
	{ "benutze Docht mit Wasser", expect = "Das Wasser spritzt zu schnell vorbei" },
	"drehe Hahn", { "benutze Docht mit Wasser", expect = "Er saugt sich voll" },
})

local rack = require("tests.story_walk").new("books-de.bell-grew-leaves.bell-grew-leaves")
rack:play({
	"osten", "unten", { "schau Gestell", expect = "Nordende" }, "norden",
	{ "schau Halm", expect = "zwischen den Bündeln" },
	{ "nimm Halm", expect = "steckt fest im Bündel" },
})
