-- Prüft die bedingten Epiloge der sechs Bezirke auf Deutsch.
-- Jeder Bezirk trägt genau einen Absatz zum Schlusstext bei, wenn
-- seine Abschlussmarke gesetzt ist. Der Test setzt die Marken einzeln
-- und gemeinsam, spielt die Hauptroute durch und prüft den Ausgabetext.

local Walk = require("tests.story_walk")

-- Spielt die Hauptroute ab Start bis zum Läuten der Glocke.
-- Gibt den Ausgabetext des letzten Zugs zurück.
local function hauptroute(game)
	game:play({
		"osten", "lies signaltafel", "nimm docht",
		"westen", "norden", "drehe hahn",
		"lege docht in schale", "osten",
		"öffne laden", "westen", "süden",
		"lege docht in glocke",
	})
	return game:command("läute glocke")
end

-- Epilog-Marken und die erwarteten deutschen Absätze
local epiloge = {
	{ flag = "BL_THREE_WINDOW_COVER_DONE",
	  text  = "Die Kinder unten im Dorf zünden auf der sicheren Seite der Brücke drei kleine Lampen an." },
	{ flag = "BL_WOVEN_MARKER_DONE",
	  text  = "Ein nasses Blatt fällt auf ein Dach, das den ganzen Morgen trocken war." },
	{ flag = "BL_HEEL_LATCH_DONE",
	  text  = "An der tiefen Biegung lesen die Schilfschneider die Antwort, ohne ihr Boot anzuhalten." },
	{ flag = "BL_SOFT_ARMATURE_DONE",
	  text  = "Die Schilfhalme heben sich, ohne zu knacken:" },
	{ flag = "BL_FINAL_BALANCE_VALVE_DONE",
	  text  = "Ein silberner Faden Quellwasser erreicht die Häuser unten." },
	{ flag = "BL_GROOVED_LISTENING_REED_DONE",
	  text  = "Eine Reihe Menschen auf dem Grat lauscht lange genug," },
}

-- 1. Ohne Bezirksmarken erscheint kein Epilogabsatz.
local g0 = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
local out0 = hauptroute(g0)
assert(out0:find("DREI BLÄTTER FÜR JA", 1, true),
	"Ohne Bezirksmarken muss das Spiel trotzdem enden")
for _, e in ipairs(epiloge) do
	assert(not out0:find(e.text, 1, true),
		"Ohne Marke darf kein Epilogabsatz erscheinen: " .. e.flag)
end

-- 2. Jeder Epilogabsatz erscheint, wenn genau seine Marke gesetzt ist.
for _, e in ipairs(epiloge) do
	local g = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
	g.env[e.flag] = true
	local out = hauptroute(g)
	assert(out:find("DREI BLÄTTER FÜR JA", 1, true),
		"Spiel muss auch mit Bezirksmarke enden: " .. e.flag)
	assert(out:find(e.text, 1, true),
		"Epilogabsatz fehlt für " .. e.flag .. ":\n" .. out)
	-- Kein anderer Epilogabsatz soll erscheinen.
	for _, other in ipairs(epiloge) do
		if other.flag ~= e.flag then
			assert(not out:find(other.text, 1, true),
				"Fremder Epilogabsatz erschienen für " .. e.flag .. " → " .. other.flag)
		end
	end
end

-- 3. Mit allen sechs Marken erscheinen alle Epilogabsätze.
local gAll = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves")
for _, e in ipairs(epiloge) do
	gAll.env[e.flag] = true
end
local outAll = hauptroute(gAll)
assert(outAll:find("DREI BLÄTTER FÜR JA", 1, true),
	"Spiel muss mit allen Bezirksmarken enden")
for _, e in ipairs(epiloge) do
	assert(outAll:find(e.text, 1, true),
		"Epilogabsatz fehlt trotz aller Marken: " .. e.flag)
end

print("ok - alle sechs bedingten Epiloge auf Deutsch geprüft ("
	.. #epiloge .. " Absätze, 3 Kombinationen)")
