local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.limehouse-killings.limehouse-killings", 97)
local env = walk.env

walk:play({ "Süden", "Süden", "Süden", "Osten", "Osten" })
assert(env.HERE == env.LH_STRAND_OFFICE)
walk:play({ { "lies die Quittungsmappe", expect = "zu viele Einträge" } })
assert(not env.LH_FERRY_PROVED and not env.LH_HOUR)

walk:play({ "Westen", "Westen", "Norden", { "lies die Fährliste", expect = "nach neun Uhr" } })
assert(env.LH_HOUR and not env.LH_FERRY_PROVED)
walk:play({
	"Süden", "Osten", { "nimm die Fährkarte", expect = "kurzen Kerbe eine lange" },
	"Osten", { "lies die Quittungsmappe", expect = "genau an den Gegenabschnitt" },
	{ "lies die Quittungsmappe", expect = "bereits in deinen Notizen" },
})
assert(env.LH_FERRY_PROVED and env.LOC(env.LH_TICKET_BENCH_PROP) == env.WINNER)
assert(not env.INSPECTOR_PRESENT and not env.GAME_WON, "Die Fährkarte ersetzt die Beweiskette nicht.")
print("Die Morde von Limehouse: Fährliste und Gegenabschnitt geprüft")
