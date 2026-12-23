local Walk = require("tests.story_walk")

local function solve(evidence, opening)
	local walk = Walk.new("books-de.limehouse-killings.limehouse-killings", 97)
	local env = walk.env

	walk:play({
		"Süden", { "untersuche schiffslaterne", expect = "Markierung auf ihrer Halterung" }, "Norden",
		{ "hilfe", expect = "Hinweis 1 von 3: Die Eichentür" },
		{ "tipp", expect = "Hinweis 2 von 3: Der Draht" },
		{ "hinweis", expect = "Hinweis 3 von 3: Hinter dem Regal" },
		{ "hilfe", expect = "Hinweis 3 von 3: Hinter dem Regal" },
		{ "nimm das Telegramm", expect = "Bleistift" },
		"lies das Telegramm", "Norden", "öffne die Arbeitszimmertür",
		{ "untersuche den Glockendraht", expect = "Glockendraht" },
		{ "zieh am Glockendraht", expect = "Du ziehst am Draht" },
		"untersuche den Hallentisch", "nimm die Lupe", "Osten",
		{ "tipp", expect = "Hinweis 1 von 3: Vier Bücher" },
		"untersuche das Lesepult", "lies die Seite", "lies das Kontobuch",
		"untersuche die Bänder", "drücke rotes Buch",
		{ "hilfe", expect = "Hinweis 1 von 3: Die eingerasteten Buchrücken" },
		"drücke gelbes Buch",
		"drücke grünes Buch", "drücke blaues Buch",
	})
	assert(env.CIPHER_SOLVED, "Die Farbreihenfolge öffnet den Geheimgang.")

	walk:play({ "frage Moriarty", "frage Dr. Moriarty nach Gift" })
	assert(env.MORIARTY_INTERVIEWED and env.LOC(env.DR_MORIARTY) == env.ASHWORTH_ENTRANCE_HALL)

	walk:play({
		"Osten", "hinauf", "untersuche den Mahagonischreibtisch", "lies den Brief",
		"untersuche den Steinkamin", "lies die Giftflasche", "untersuche das Kästchen",
		{ "stelle die Namensscheibe auf Moriarty", expect = "Gravur der violetten Blüte" },
		"öffne die Arbeitszimmertür", "Süden", "Westen",
		"frage Lady Ashworth", "frage Lady Ashworth nach dem Alibi",
		"konfrontiere Lady Ashworth mit dem Brief", "Osten", "hinab",
		{ "trink Tee", expect = "Der kräftige Tee wärmt Mund und Hände." },
		"öffne die Schublade", "nimm die Lederrolle", "öffne die Lederrolle",
		{ "nimm Dietriche", expect = "Du nimmst den Satz Dietriche." }, "Westen",
		"untersuche die Hecken", "nimm das Messer", "Norden",
		{ "vergleiche Giftflasche mit Pflanzen", expect = "Damit ist das Gift bestimmt" },
		"vergleiche Pflanzenetiketten mit Giftflasche",
	})
	assert(env.STUDY_UNLOCKED and env.LADY_INTERVIEWED and env.POISON_IDENTIFIED)
	assert(not env.INSPECTOR_PRESENT, "Der Inspektor wartet auf das dritte Gespräch.")

	walk:play({
		"Süden", "Süden", "frage Hudson",
		{ "frage Hudson nach dem Schlüssel", expect = "Er reicht dir den Schlüsselbund." },
		"frage Mr. Hudson nach dem Alibi",
		"Norden", "Osten", "hinauf", "Norden", "untersuche den Steinkamin",
		"untersuche das Kästchen", "stell das Kästchen auf Lady Ashworth",
		{ "stelle die Scheibe auf Moriarty", expect = "Du stellst die Scheibe auf MORIARTY." },
		"schließe das Kästchen", "öffne das Kästchen",
		{ "nimm den Kontoauszug", expect = "Du nimmst den Kontoauszug." }, "lies den Kontoauszug", "Süden", "beschuldige Moriarty",
		{ "beginne mit dem Brief", expect = "Erst muss Lestrade wissen" },
		{ "zeige Inspektor Lestrade den Brief", expect = "Der Inspektor liest" },
		{ "zeige Lestrade den Brief", expect = "Der Inspektor liest" },
		"zeige Lestrade die Giftflasche",
		"zeige Kontoauszug an Lestrade",
		{ "beschuldige Moriarty", expect = "Mit Ashworths Brief oder mit der Giftflasche?" },
	})
	assert(env.INSPECTOR_PRESENT and env.LOCKED_BOX_OPENED)
	assert(env.LETTER_PRESENTED and env.POISON_PRESENTED and env.MOTIVE_PRESENTED)
	assert(walk:running() and not env.GAME_WON, "Für die Anklage fehlt noch das erste Beweisstück.")

	local start = evidence == "dem Brief" and "beginne mit " or "beschuldige Moriarty mit "
	walk:play({ { start .. evidence, expect = opening } })
	assert(walk.output:find("GELÖST", 1, true))
	assert(walk.finishes == 1 and not walk:running())
	assert(env.GAME_WON and env.CORRECT_ACCUSATION and env.KILLER_ACCUSED and env.GAME_ENDED)
	assert(env.SCORE == env.SCORE_MAX)
	return walk.steps
end

local letter = solve("dem Brief", "der Brief sei gefälscht")
local poison = solve("der Giftflasche", "genaue Konzentration")
print(string.format("Die Morde von Limehouse: beide Anklagen geprüft (%d und %d deutsche Befehle)", letter, poison))
