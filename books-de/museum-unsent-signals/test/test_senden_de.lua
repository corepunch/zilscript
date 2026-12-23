local Walk = require("tests.story_walk")
local story = "books-de.museum-unsent-signals.museum-unsent-signals"

local function play(ending, title, outcome)
	local walk = Walk.new(story, 97)
	local env = walk.env
	assert(walk.output:find("Das Museum der ungesendeten Signale", 1, true))
	local function hint(clue)
		for _ = 1, 3 do walk:command("Tipp") end
		walk:play({ { "Tipp", expect = clue } })
	end

	hint("Ritzungen vom Glas")
	walk:play({
		{ "lies die Messingtafel", expect = "vierzig Jahre lang" },
		"Osten", { "nimm die Holzspule", expect = "drei gleichmäßige Kerben" }, "Westen", "Norden",
		"stecke die Holzspule in die Abspielmulde",
		{ "drücke die Abhörtaste", expect = "ÖFFENTLICH ODER PRIVAT" },
		{ "drücke die Antworttaste", expect = "Die Tasten bleiben dunkel" },
	})
	assert(not env.SIGNAL_HEARD and env.MUSEUM_END == 0)
	walk:play({
		"Süden", "Osten", { "neige die Prüflupe zum Licht", expect = "NUR ZURÜCKSENDEN" },
		"Westen", "Norden",
	})
	hint("bis dahin dunkel")
	walk:play({ { "drücke Antworttaste", expect = "erst beim Abspielen" } })
	assert(not env.SIGNAL_HEARD and env.MUSEUM_END == 0)
	walk:play({ { "spiel die Spule ab", expect = "privaten Rücksenderegister" } })
	assert(env.SIGNAL_HEARD)
	hint("wahrt die Stille")
	walk:play({
		{ "nimm die Holzspule", expect = "beide Sendetasten werden dunkel" },
		{ "drücke die Gedenktaste", expect = "Die Tasten bleiben dunkel" },
		"stecke die Holzspule in die Abspielmulde",
		{ "drücke die Antworttaste", expect = "Die Tasten bleiben dunkel" },
	})
	assert(not env.SIGNAL_HEARD and env.MUSEUM_END == 0)
	walk:play({ "drücke die Abhörtaste", { ending, expect = title } })
	assert(env.MUSEUM_END == outcome and walk.finishes == 1 and not walk:running())
end

play("drücke die Antworttaste", "ENDE – PRIVATE ANTWORT", 1)
play("drücke die Gedenktaste", "ENDE – EINE MINUTE FÜR DIE LEBENDEN", 2)
print("Das Museum der ungesendeten Signale: beide Sendewege und der Entzug der Freigabe geprüft")
