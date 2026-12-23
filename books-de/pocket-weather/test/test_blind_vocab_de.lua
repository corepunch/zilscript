local Story = require("tests.story_walk")
local module = "books-de.pocket-weather.pocket-weather"
local walk = Story.new(module)
walk:play({
	"westen", "nimm Löffel", "westen", "durchsuche Schürze", "nimm Knöpfe", "norden",
	{ "gib Knopf an Aster", expect = "Ein fairer Tausch" },
	"osten", { "schau Steg", expect = "Der schmale Steg trägt die Wetterfahne" },
	{ "klettere Leiter", expect = "sonnenwarmen Ziegel" }, "osten",
	{ "schau Rinnen", expect = "Trockene Erde verstopft die kleine Rinne" },
	{ "lege Löffel in Rinne", expect = "Du schaufelst die trockene Erde" },
	{ "gieße Pflanzen", expect = "gemeinsam mit der Wolke Nimbus" },
	{ "benutze Löffel", expect = "Die Rinne ist schon frei" },
})

Story.new(module):play({
	"nimm Karte", "norden", "osten", "osten", "norden",
	{ "zeige Rollassel Curl die Karte", expect = "Curl hält still" },
	{ "zeige der Rollassel die Karte", expect = "Curl hält still" },
})
local garden = Story.new(module)
garden:play({
	"norden", "osten", { "benutze Löffel", expect = "Das hast du nicht" },
	"westen", "süden", "westen", "nimm Löffel", "osten", "norden", "osten",
	{ "benutze Löffel", expect = "Du schaufelst die trockene Erde" },
})


Story.new(module):play({
    { "frage Mica nach dem Umzug", expect = "stellen sie schon Stühle auf" },
    "west", "nimm Löffel",
    { "zeige Pip den Löffel", expect = "schmal genug für die Gartenrinne" },
    "west", "durchsuche Schürze", "nimm Wollband", "ost", "ost", "nord", "nord",
    { "wickle das Wollband um den Klöppel", expect = "Aus SCHEPPER wird tok" },
    "ost",
    { "frage Nimbus nach dem Regengarten", expect = "bevor die Setzlinge unter Wasser stehen" },
})
