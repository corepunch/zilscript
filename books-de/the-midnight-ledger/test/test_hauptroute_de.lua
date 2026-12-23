local Walk = require("tests.story_walk")

local function loesung()
	local walk = Walk.new("books-de.the-midnight-ledger.the-midnight-ledger", 97)
	local env = walk.env

	-- Auktionsvorhalle: Aushang lesen
	walk:play({
		{ "lies den Auktionsaushang", expect = "Messing-Astrolab" },
	})

	-- Garderobe: Ives befragen
	walk:play({
		"ost",
		{ "untersuche porter ives", expect = "Kreide" },
		"west",
	})

	-- Anhörungskammer: Panel prüfen (zu früh – WANN fehlt noch)
	walk:play({
		"nord",
		{ "lies die Beweistafel", expect = "Scharnier" },
		{ "klapp die Beweistafel um", expect = "WANN ist leer" },
	})

	-- Waagenraum: Waage und Uhr untersuchen
	walk:play({
		"west",
		{ "lies den Papierstreifen", expect = "elf Pfund" },
		{ "tipp", expect = "letzten beiden Wägungen" },
	})
	assert(env.SCALE_SEEN, "Waage muss als gesehen markiert sein.")
	walk:play({
		{ "untersuche wanduhr", expect = "Minutenzeiger" },
	})
	assert(env.CLOCK_SEEN, "Uhr muss als gesehen markiert sein.")

	-- Aktenraum: Register und Schrank
	walk:play({
		"ost", "ost",
		{ "lies mitternachtsregister", expect = "11:57" },
	})
	assert(env.LEDGER_READ, "Mitternachtsregister muss gelesen sein.")
	walk:play({
		{ "untersuche schlüsselschrank", expect = "Orangen" },
	})
	assert(env.CAB_SEEN, "Schlüsselschrank muss untersucht sein.")

	-- Transitkäfig: Siegel und Kiste
	walk:play({
		"nord",
		{ "untersuche syndikatsiegel", expect = "PRÜFSIEGEL" },
	})
	assert(env.SEAL_SEEN, "Siegel muss als gesehen markiert sein.")
	walk:play({
		{ "untersuche transitkiste", expect = "Scharnierseite" },
		"süd", "west",
	})

	-- Öffentliche Registratur: Schichtregister lesen
	walk:play({
		"nord",
		{ "lies schichtregister", expect = "11:55" },
	})
	assert(env.REG_READ, "Schichtregister muss gelesen sein.")
	walk:play({
		{ "untersuche taxator orr", expect = "11:55" },
		"süd",
	})

	-- Anhörungskammer: Panel aufstellen (alle drei Spalten)
	walk:play({
		{ "sieh dich um", expect = "neben jeder Spalte einen Beleg" },
		{ "klapp die Beweistafel um", expect = "Orr-Karte" },
	})
	assert(env.CASE_READY, "Beweispanel muss bereit sein.")

	-- Falsche Karte: Ives-Karte zurückgewiesen
	walk:play({
		{ "wähle die Ives-Karte", expect = "Schlüssel" },
	})
	assert(not env.CASE_DONE, "Ives-Karte darf nicht die richtige Entscheidung sein.")
	assert(walk:running(), "Spiel muss noch laufen.")

	-- Richtige Karte: Orr-Karte dreht
	walk:play({
		{ "klapp die Orr-Karte um", expect = "Messing" },
	})
	assert(walk.output:find("ENDE:", 1, true), "Spiel muss mit ENDE enden.")
	assert(env.CASE_DONE, "Fall muss abgeschlossen sein.")
	assert(not walk:running(), "Spiel muss beendet sein.")

	return walk.steps
end


local zeugnis = Walk.new("books-de.the-midnight-ledger.the-midnight-ledger", 97)
zeugnis:play({
    "nord",
    { "frage Venn nach Los 9", expect = "Das Astrolabium und seine Einlage fehlen" },
    { "zeige Venn die Beweistafel", expect = "Für jeden Punkt brauchen wir einen Beleg" },
    { "zeige die Beweistafel zu Venn", expect = "Für jeden Punkt brauchen wir einen Beleg" },
    "nord",
    { "zeige Orr das Schichtregister", expect = "wann ich ging" },
})
assert(zeugnis.env.SCORE == 0 and not zeugnis.env.CASE_READY)

local schritte = loesung()
print(string.format("Das Mitternachtsregister: Hauptroute abgeschlossen (%d deutsche Befehle)", schritte))
