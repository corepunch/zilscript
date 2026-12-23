-- Deutsche Hauptroute durch beide Enden. Aufruf aus zilscript/.
-- Testet die 13-Befehl-Kernaktion des Bahnhofs bei minus eins mit deutschen Befehlen.
local Walk = require("tests.story_walk")

local function play(endbefehl, erwartetes_ende)
	local game = Walk.new("books-de.station-minus-one.station-minus-one")
	game:play({
		{ "untersuche die Bahnhofsuhr", expect = "die Ankunftstafel" },
		{ "hilfe", expect = "Referenzgewicht" },
		"westen",
		{ "lies betriebsbuch", expect = "Keramikscheibe" },
		{ "heb die Keramikscheibe auf", expect = "STANDARDLAST" },
		"osten",
		"lege die Keramikscheibe",
		{ "hilfe", expect = "Keramikscheibe liegt hier" },
		"nimm die Keramikscheibe",
		"osten",
		{ "drücke auf den Kalibrierknopf", expect = "REFERENZ LEER" },
		{ "lege die Keramikscheibe in die Aufnehmerschale", expect = "Referenzgewicht" },
		{ "tipp", expect = "bereit" },
		{ "drücke auf den Kalibrierknopf", expect = "unteren Bahnsteig" },
		{ "hinweis", expect = "Bahnsteigsteuerung" },
		"westen",
		"norden",
		{ endbefehl, expect = erwartetes_ende },
	})
	assert(game.finishes == 1 and not game:running())
	assert(game.output:find("ENDE:", 1, true))
	assert(game.output:find("Punkten", 1, true))
end

play("drücke riegel", "ENDE: AUSSERHALB DES FAHRPLANS")
play("drücke schalter", "ENDE: DER ZUSÄTZLICHE HALT")
print("ok - Deutsche Hauptroute des Bahnhofs bei minus eins erreicht beide Enden")
