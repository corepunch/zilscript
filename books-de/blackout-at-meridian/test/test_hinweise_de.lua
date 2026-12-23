local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.blackout-at-meridian.blackout-at-meridian", 97)
local env = walk.env

local function hint(key, level, command, clue)
	walk:play({ { command, expect = clue } })
	assert(env.HINT_KEY == key and env.HINT_LEVEL == level, walk.output)
end

walk:play({
	{ "melde geländer", expect = "keine Meldung durchgeben" },
	{ "schnapp geländer", expect = "Womit willst du das heranziehen?" },
})
hint(1, 1, "Hilfe", "schwingt die Bahn wieder weg")
hint(1, 2, "Tipp", "hinunter ins Netz")
hint(1, 3, "Hinweis", "bewegt sich im Wind kaum")
hint(1, 4, "Tipp", "Haken passen um das Geländer")
hint(1, 4, "Tipp", "Haken passen um das Geländer")
walk:play({ "nimm den Gurt" })
hint(17, 1, "Hilfe", "Gurt hat zwei Haken")
walk:play({ "binde den Gurt an das Geländer" })
hint(18, 1, "Tipp", "Das Netz hängt direkt unter der Tür")
walk:play({ "rette die Passagiere" })
hint(19, 1, "Tipp", "bewacht eine Drohne den Relaishebel")
walk:play({ "osten" })
hint(2, 1, "Tipp", "Die Wachdrohne beobachtet den Relaishebel")
walk:play({ "drehe die Lampe" })
hint(20, 1, "Tipp", "Der Weg zur Konsole ist frei")
walk:play({ "ziehe den Hebel" })
hint(21, 1, "Hilfe", "Das Relais hat Strom")
print("ok - Meridian: deutsche Hinweise folgen der Rettung, dem Relais und dem Ruf vom Fluss")
