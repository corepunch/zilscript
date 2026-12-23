local walk = require("tests.story_walk").new("books-de.borrowed-tomorrows.borrowed-tomorrows")
walk:play({
	{ "schau Schreiberstufe", expect = "Im Westen" },
	{ "schau Griff", expect = "außen am Schranktürchen" },
	{ "ziehe Griff", expect = "das du herausnehmen kannst" },
	{ "inventar", expect = "Du hast nichts bei dir" },
	{ "tipp", expect = "liegt noch im offenen Ausleihschrank" },
	"schließe Schrank",
	{ "öffne Türchen", expect = "Auf dem Regalbrett liegt ein einzelnes Morgenblatt" },
	{ "nimm Morgenblatt", expect = "Du hebst das Morgenblatt heraus" },
	"norden", { "untersuche Becken", expect = "Rinne ist völlig trocken" },
	"lies Leihschein", "süden", "osten",
	{ "benutze Morgenblatt mit Faltbrett", expect = "Du legst das Morgenblatt" },
	"norden",
	{ "klemme Morgenblatt in den Leserahmen", expect = "Beide Klammern halten" },
})
