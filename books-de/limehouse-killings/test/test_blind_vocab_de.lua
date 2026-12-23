local game = require("tests.story_walk").new("books-de.limehouse-killings.limehouse-killings", 97)
game:play({
	{ "untersuche Steg", expect = "südlich vom Tor" },
	"nord",
	{ "untersuche Eichentür", expect = "Glockendraht" },
	{ "nord", expect = "Tür zum Arbeitszimmer ist geschlossen" },
	{ "untersuche Bibliothek", expect = "östlich der Eingangshalle" },
	{ "untersuche Speisezimmer", expect = "westlich der Eingangshalle" },
	"ost",
	{ "untersuche Bibliothek", expect = "Farbige Bänder" },
	{ "untersuche lose Blätter", expect = "handschriftlichen Notizen" },
})
print("ok - natural manor vocabulary and unchanged locked study")
