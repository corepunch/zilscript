local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.pocket-weather.pocket-weather", 97)
local env = walk.env
local function hints(stage, command)
	for level = 1, 3 do
		local response = walk:command("Tipp")
		assert(env.HINT_STAGE == stage and env.HINT_LEVEL == level, response)
		assert(response:find("Tipp " .. level .. " von 3", 1, true), response)
		if level == 3 then assert(response:find(command, 1, true), response) end
	end
end

hints(1, "GIB KNOPF ZU ASTER")
walk:play({
	"Nimm die Wetterkarte", "Westen", "nimm den Löffel", "Westen",
	"untersuche die Schürze", "nimm Knopf", "nimm Band", "Norden",
	"gib Knopf zu Aster", "Osten", "drehe Fahne",
})
hints(2, "GRABE RINNE MIT LÖFFEL")
walk:play({ "Unten", "Osten", "grabe Rinne mit Löffel" })
hints(3, "DÄMPFE BERICHT MIT KESSEL")
walk:play({
	"Westen", "Süden", "Süden", "öffne die Wetterkiste", "nimm Bericht",
	"Norden", "Westen", "dämpfe Bericht mit Kessel", "lies Bericht",
})
hints(4, "BINDE BAND UM WINDSPIEL")
walk:play({ "Osten", "Norden", "Norden", "binde Band um Windspiel", "Osten" })
hints(5, "HÖRE NIMBUS")
walk:command("höre Nimbus")
hints(6, "ZEIGE BERICHT ZU NIMBUS")
walk:command("zeige Bericht zu Nimbus")
hints(7, "FRAGE NIMBUS NACH PAUSE")
walk:command("frage Nimbus nach Pause")
hints(8, "FRAGE NIMBUS NACH VERSPRECHEN")
walk:command("frage Nimbus nach Versprechen")
hints(9, "SCHREIBE KARTE")
walk:command("schreibe Karte")
hints(10, "ZEIGE KARTE ZU MICA")
walk:play({ "Westen", "Süden", "Süden", "zeige Karte zu Mica" })
hints(11, "STECKE KARTE IN SCHLITZ")
walk:play({ "Osten", "stecke Karte in Schlitz" })
hints(12, "WÄHLE NIESELREGEN")
walk:play({ "Westen", "Norden", { "wähle Nieselregen", expect = "ENDE – EINE VORHERSAGE" } })
assert(walk.finishes == 1)

print("Das kleine Wetterbüro: alle 36 Hinweise und ihre Befehle geprüft")
