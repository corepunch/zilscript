-- Deutsche Hauptroute durch beide Enden. Aufruf aus zilscript/.
-- Testet die 13-Befehl-Kernaktion des Bahnhofs bei minus eins mit deutschen Befehlen.
local Walk = require("tests.story_walk")

local function play(endbefehl, erwartetes_ende)
	local game = Walk.new("books-de.station-minus-one.station-minus-one")
	game:play({
		{ "untersuche uhr", expect = "Mitternacht" },
		"westen",
		{ "lies betriebsbuch", expect = "Keramikscheibe" },
		"nimm scheibe",
		"osten",
		"osten",
		{ "lege scheibe in schale", expect = "Scheibe" },
		{ "drücke knopf", expect = "Gewicht" },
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
