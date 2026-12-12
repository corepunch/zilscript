local Walk = require("tests.story_walk")

local function solve(evidence, opening)
	local walk = Walk.new("books-de.limehouse-killings.limehouse-killings", 97)
	local env = walk.env

	walk:play({
		"Süden", { "untersuche schiffslaterne", expect = "Markierung auf ihrer Halterung" }, "Norden",
		{ "hilfe", expect = "farbigen Bänder" },
		"lies das Telegramm", "Norden", "öffne die Arbeitszimmertür",
		"untersuche den Hallentisch", "nimm die Lupe", "Osten",
		"untersuche das Lesepult", "lies die Seite", "lies das Kontobuch",
		"untersuche die Bänder", "drücke rotes Buch", "drücke gelbes Buch",
		"drücke grünes Buch", "drücke blaues Buch",
	})
	assert(env.CIPHER_SOLVED, "Die Farbreihenfolge öffnet den Geheimgang.")

	walk:play({ "frage Moriarty", "frage Moriarty nach Gift" })
	assert(env.MORIARTY_INTERVIEWED and env.LOC(env.DR_MORIARTY) == env.ASHWORTH_ENTRANCE_HALL)

	walk:play({
		"Osten", "hinauf", "untersuche den Mahagonischreibtisch", "lies den Brief",
		"untersuche den Steinkamin", "lies die Giftflasche", "untersuche das Kästchen",
		"stell das Kästchen auf Moriarty", "öffne die Arbeitszimmertür", "Süden", "Westen",
		"frage Lady Ashworth", "frage Lady Ashworth nach dem Alibi",
		"konfrontiere Lady Ashworth mit dem Brief", "Osten", "hinab", "Westen",
		"untersuche die Hecken", "nimm das Messer", "Norden",
		{ "vergleiche Giftflasche mit Pflanzen", expect = "Damit ist das Gift bestimmt" },
		"vergleiche Pflanzenetiketten mit Giftflasche",
	})
	assert(env.STUDY_UNLOCKED and env.LADY_INTERVIEWED and env.POISON_IDENTIFIED)
	assert(not env.INSPECTOR_PRESENT, "Der Inspektor wartet auf das dritte Gespräch.")

	walk:play({
		"Süden", "Süden", "frage Hudson", "frage Hudson nach dem Alibi",
		"Norden", "Osten", "hinauf", "Norden", "untersuche den Steinkamin",
		"untersuche das Kästchen", "stell das Kästchen auf Lady Ashworth",
		"stell das Kästchen auf Moriarty", "schließe das Kästchen", "öffne das Kästchen",
		"lies den Kontoauszug", "Süden", "beschuldige Moriarty",
		"konfrontiere Lestrade mit dem Brief", "konfrontiere Lestrade mit der Giftflasche",
		"konfrontiere Lestrade mit dem Kontoauszug", "beschuldige Moriarty",
	})
	assert(env.INSPECTOR_PRESENT and env.LOCKED_BOX_OPENED)
	assert(env.LETTER_PRESENTED and env.POISON_PRESENTED and env.MOTIVE_PRESENTED)
	assert(walk:running() and not env.GAME_WON, "Für die Anklage fehlt noch das erste Beweisstück.")

	walk:play({ { "beschuldige Moriarty mit " .. evidence, expect = opening } })
	assert(walk.output:find("GELÖST", 1, true))
	assert(walk.finishes == 1 and not walk:running())
	assert(env.GAME_WON and env.CORRECT_ACCUSATION and env.KILLER_ACCUSED and env.GAME_ENDED)
	assert(env.SCORE == env.SCORE_MAX)
	return walk.steps
end

local letter = solve("dem Brief", "der Brief sei gefälscht")
local poison = solve("der Giftflasche", "genaue Konzentration")
print(string.format("Die Morde von Limehouse: beide Anklagen geprüft (%d und %d deutsche Befehle)", letter, poison))
