local Walk = require("tests.story_walk")

local function loesung()
	local walk = Walk.new("books-de.the-midnight-ledger.the-midnight-ledger", 97)
	local env = walk.env

	-- Auktionsvorhalle: Aushang lesen
	walk:play({
		{ "lies aushang", expect = "Messing-Astrolab" },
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
		{ "drehe beweispanel", expect = "WANN" },
	})

	-- Waagenraum: Waage und Uhr untersuchen
	walk:play({
		"west",
		{ "untersuche waage", expect = "elf Pfund" },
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
		{ "untersuche taxator orr", expect = "fünf vor zwölf" },
		"süd",
	})

	-- Anhörungskammer: Panel aufstellen (alle drei Spalten)
	walk:play({
		{ "drehe beweispanel", expect = "Orr-Karte" },
	})
	assert(env.CASE_READY, "Beweispanel muss bereit sein.")

	-- Falsche Karte: Ives-Karte zurückgewiesen
	walk:play({
		{ "drehe ives karte", expect = "Schlüssel" },
	})
	assert(not env.CASE_DONE, "Ives-Karte darf nicht die richtige Entscheidung sein.")
	assert(walk:running(), "Spiel muss noch laufen.")

	-- Richtige Karte: Orr-Karte dreht
	walk:play({
		{ "drehe orr karte", expect = "Messing" },
	})
	assert(walk.output:find("ENDE:", 1, true), "Spiel muss mit ENDE enden.")
	assert(env.CASE_DONE, "Fall muss abgeschlossen sein.")
	assert(not walk:running(), "Spiel muss beendet sein.")

	return walk.steps
end

local schritte = loesung()
print(string.format("Das Mitternachtsregister: Hauptroute abgeschlossen (%d deutsche Befehle)", schritte))
