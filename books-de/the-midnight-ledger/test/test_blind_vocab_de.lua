local game = require("tests.story_walk").new("books-de.the-midnight-ledger.the-midnight-ledger", 97)
game:play({
	"nord",
	{ "drehe Panel", expect = "WANN ist leer" },
	"west",
	{ "schau auf den Boden", expect = "Grauer Staub" },
	"ost",
	"ost",
	{ "untersuche Aktenraum", expect = "Mitternachtsregister liegt offen" },
	{ "schau Papiere an", expect = "heutigen Einträge" },
	"nord",
	{ "nimm Astrolab", expect = "ist verschwunden" },
	{ "drehe Panel", expect = "hängt in der Anhörungskammer" },
})
print("ok - natural evidence and hearing-room vocabulary")
