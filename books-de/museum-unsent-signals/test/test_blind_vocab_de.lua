local walk = require("tests.story_walk").new("books-de.museum-unsent-signals.museum-unsent-signals")
walk:play({
	"osten", { "schau Post", expect = "Glasvitrinen mit kleinen Karteikarten" },
	{ "untersuche Karten", expect = "In jeder Vitrine liegt eine ungesendete Nachricht" },
	{ "kippe Lupe zum Licht", expect = "Vorher unsichtbare Kratzer" },
	"nimm Spule", "osten", "norden",
	{ "zeige Mira Dace die Spule", expect = "Meine Schwester" },
	{ "zeige Mira die Spule", expect = "Ich erinnere mich an die Falte" },
	{ "zeige die Spule zu Mira Dace", expect = "Ich erinnere mich an die Falte" },
	{ "zeige Dace die Spule", expect = "Ich erinnere mich an die Falte" },
	"lege Spule",
	{ "zeige Mira Dace die Spule", expect = "Du hast Folgendes nicht: Holzspule" },
})
