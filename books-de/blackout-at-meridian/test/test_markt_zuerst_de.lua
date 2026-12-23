local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.blackout-at-meridian.blackout-at-meridian", 97)
local env = walk.env

walk:play({
	{ "nimm den Rettungsgurt", expect = "Haltestange" },
	{ "benutze den Gurt", expect = "festen Halt" },
	{ "hänge den Gurt an das Geländer", expect = "Der Wagen steht still" },
	"hilf den Fahrgästen", "o",
	{ "nimm Schmerzpflaster", expect = "gleich hier benutzen" },
	{ "lenke die Drohne mit der Lampe ab", expect = "Hebel ist frei" },
	"zieh am Hebel", "w", "w",
	{ "schau dir die Fähre an", expect = "Plattform" },
	{ "steige in die Fähre", expect = "der Matrosin an Land helfen" },
	{ "betritt die Fähre", expect = "der Matrosin an Land helfen" },
	"s", "n", { "untersuche Gezeitentafel", expect = "roten Riegel oben" }, "o",
	{ "öffne Pumpentor", expect = "Fußriegel steht noch unten" },
	{ "heb den Fußriegel an", expect = "Wasser läuft ab" },
	{ "untersuche Pumpentor", expect = "Tor steht offen" },
	{ "nimm den Fährhaken", expect = "Öse" }, "w", "s", "oben",
	{ "fange die Leine mit dem Haken", expect = "Du fängst die Öse" },
	"hilf der Matrosin", "w", "zieh am Markthebel", "s", "lies das Kaiverzeichnis", "o",
})
assert(env.MD_MANIFEST_READ and env.MD_CREW == 2 and env.HERE == env.MD_TRIAGE, walk.output)
walk:play({
	"w", "schieb die Bank", "hilf den Händlern",
	{ "n", expect = "Pufferzelle" }, "nimm die Pufferzelle", "melde Entwarnung",
})
assert(env.MD_MARKET_REPORT and not env.MD_CLINIC_REPORT and not env.MD_ROOFS, walk.output)
walk:play({
	"s", "o", "n", "hebe die Rampe", { "n", expect = "isolierte Verbindung" },
	{ "rette die Patienten", expect = "Bremse" },
	"zieh die Bremse an", "rette die Patienten", "nimm die isolierte Verbindung", "s",
	{ "melde Entwarnung", expect = "Treppe zur Höhenstation" },
	"s", "oben", "lies das Schaltungsbuch", "n", "setze die Verbindung ein",
	"n", "steck die Pufferzelle in die Ladebuchse", "n", "höre auf das Horn",
})
assert(env.MD_HORN and env.MD_LINK and env.MD_BUFFER, walk.output)
local score = env.SCORE
walk:play({ { "lausche", expect = "wiederholen sich" } })
assert(score and env.SCORE == score, "Das Horn darf nur einmal Punkte geben")
walk:play({
	"n", "dreh die Trommel", "o", "heb den Riegel an", "o",
	"nimm den Hörer ab", "unten", "zieh am Hebel",
})
assert(walk.finishes == 1 and not walk:running() and env.MD_CLEAR, walk.output)
print("ok - Meridian mit dem Markt zuerst und deutschen Imperativen")
