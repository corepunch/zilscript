local Walk = require("tests.story_walk")
local w = Walk.new("books-de.station-minus-one.station-minus-one")
w:play({
	"westen", "norden", "osten", "süden",
	{ "untersuche die alte Rufbox", expect = "Griff" },
	{ "rede mit der Rufbox", expect = "noch keine Stimme" },
	{ "lausche an der Rufbox", expect = "kein Laut" },
})
w = Walk.new("books-de.station-minus-one.station-minus-one")
w:play({
	"westen", "nimm Keramikscheibe", "osten", "osten",
	"lege die Keramikscheibe in die Aufnehmerschale", "drücke Kalibrierknopf",
	"westen", "norden", "osten", "norden",
	{ "lausche", expect = "Lüftung" }, "norden",
	{ "frage Venn nach dem Köper", expect = "bei den Drehgestellen" },
})
