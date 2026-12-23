local w = require("tests.story_walk").new("books-de.wondertown.wondertown")
w:play({
	"norden", "osten", "osten", "osten",
	{ "frage Purl nach Tolliver", expect = "Tolliver hat mich gefaltet" },
	{ "frage Purl nach dem Werkstattherz", expect = "ganz leise" },
})
assert(w.env.INQ(w.env.WT_PURL, w.env.WT_PORTER_BENCH))
w:play({
	{ "rede mit Purl", expect = "ohne jemandem etwas schuldig zu bleiben" },
	"osten",
	{ "frage Purl nach dem Teppich", expect = "Platz für beide Pfoten" },
})
w = require("tests.story_walk").new("books-de.wondertown.wondertown")
w:play({
	"osten", "ziehe Nussknacker auf",
	{ "frage Nussknacker nach dem Werkstattherz", expect = "Gesellschaft" },
	"oben",
	{ "frage Marzipan nach Tolliver", expect = "das Lied beigebracht" },
})
