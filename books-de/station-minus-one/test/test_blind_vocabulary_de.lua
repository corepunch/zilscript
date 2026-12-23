local walk = require("tests.story_walk").new("books-de.station-minus-one.station-minus-one")

walk:play({
	"tipp", "tipp", { "tipp", expect = "im Personalraum, westlich der Schalterhalle" },
	"norden", { "untersuche Bahnsteig", expect = "Beton" }, "süden", "westen",
	{ "nimm Referenzgewicht", expect = "Du nimmst die Keramikscheibe" },
	"norden",
	{ "nimm Messingmuenze", expect = "klemmt fest in der Wechseltasche" },
	{ "untersuche Aufnehmerschale", expect = "Hier kannst du nichts davon sehen" },
	{ "tipp", expect = "im Messraum östlich der Schalterhalle" },
	"süden", "osten", "osten",
	{ "tipp", expect = "Schalterhalle" },
	{ "kalibriere Messgerät", expect = "REFERENZ LEER" },
	{ "lege das Referenzgewicht in die Aufnehmerschale", expect = "Referenzgewicht" },
	"osten",
	{ "prüfe Rost", expect = "Stahlbändern" },
	{ "tritt auf Rost", expect = "Kontakt klickt zu" },
	{ "trete auf Rost", expect = "überquerst den Rost erneut" },
})

print("ok - Station Minus One German vocabulary")
