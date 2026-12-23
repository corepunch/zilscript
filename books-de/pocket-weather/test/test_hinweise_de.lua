local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.pocket-weather.pocket-weather", 97)
local env = walk.env
local function hints(stage, clue)
	for level = 1, 3 do
		local response = walk:command("Tipp")
		assert(env.HINT_STAGE == stage and env.HINT_LEVEL == level, response)
		assert(response:find("Tipp " .. level .. " von 3", 1, true), response)
		if level == 3 then assert(response:find(clue, 1, true), response) end
	end
end

hints(1, "lässt Aster das Gegengewicht los")
walk:play({
	"Nimm die Wetterkarte", "Westen", "nimm den Löffel", "Westen",
	"untersuche die Schürze", "nimm Knopf", "nimm Band", "Norden",
	"gib Knopf zu Aster",
})
hints(13, "Die freie Fahne lässt sich behutsam drehen")
walk:play({
	"Osten", "drehe Fahne",
})
hints(2, "passt genau in die Rinne")
walk:play({ "Unten", "Osten", "grabe Rinne mit Löffel" })
hints(3, "Falte im Papier aufweichen")
walk:play({
	"Westen", "Süden", "Süden", "öffne die Wetterkiste", "nimm Bericht",
	"Norden", "Westen", "dämpfe Bericht mit Kessel", "lies Bericht",
})
hints(4, "Klöppel am Flüsterbogen")
walk:play({ "Osten", "Norden", "Norden", "binde Band um Windspiel", "Osten" })
hints(5, "Nimbus in der Wolkenmulde endlich verstehen")
walk:command("höre Nimbus")
hints(6, "wer gestern um eine Pause bat")
walk:command("zeige Bericht zu Nimbus")
hints(7, "Welche Abmachung")
walk:command("frage Nimbus nach Pause")
hints(8, "Teile eures Versprechens")
walk:command("frage Nimbus nach Versprechen")
hints(9, "Platz für euer Versprechen")
walk:command("schreibe Karte")
hints(10, "fehlt noch Micas Siegel")
walk:play({ "Westen", "Süden", "Süden", "zeige Karte zu Mica" })
hints(11, "Breite der unterschriebenen Wetterkarte")
walk:play({ "Osten", "stecke Karte in Schlitz" })
hints(12, "kurzer Schauer füllt die Rinne schneller")
walk:play({ "Westen", "Norden", { "wähle Nieselregen", expect = "ENDE – EINE VORHERSAGE" } })
assert(walk.finishes == 1)

print("Das kleine Wetterbüro: alle 39 abgestuften Hinweise geprüft")
