local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.borrowed-tomorrows.borrowed-tomorrows", 97)
local env = walk.env

walk:play({
	"Osten", "Norden", "Osten", "Süden", "Süden", "Süden",
	{ "öffne Himmelsklappe", expect = "erst leise öffnen" },
	"Norden", "Osten", "Osten", { "klopfe an Lamellenglocke", expect = "Zwei deutliche Schläge" },
	"Westen", { "senke Glockenschutz", expect = "bis das Läuten leise wird" },
	"Westen", "Süden", { "öffne Himmelsklappe", expect = "breites Stück Licht" },
	"Osten", "Osten", { "drehe Wandspiegel", expect = "Ein heller Strich" },
	"Unten", "nimm Mondschablone", "Osten",
	{ "hebe Fensterrollo", expect = "jede Linie des Fensterbretts" },
	{ "stecke Mondschablone in Fensterschlitz", expect = "Zwei helle Sicheln" },
})
assert(env.BT_ROOF_DONE and env.BT_LOW_WINDOW_PHASE == 1 and not env.BT_WINDOW_ANSWERED)
local save = os.tmpname()
local ok, failure = pcall(function()
	assert(env.SAVE(save))
	walk:play({
		{ "senke Fensterrollo", expect = "sanft herunter" },
		"warte", "warte", "warte",
	})
	assert(env.BT_LOW_WINDOW_PHASE == 0 and not env.BT_WINDOW_ANSWERED)
	assert(env.RESTORE(save) and env.BT_LOW_WINDOW_PHASE == 1)
	local watch = walk:command("schau durch Fensterscheibe")
	assert(watch:find("Zwei weiße Sicheln", 1, true), watch)
	local voices = watch .. walk:command("warte") .. walk:command("warte")
	assert(voices:find("Noch zwei Zeilen", 1, true), voices)
	walk:play({ "Süden", "warte", "warte" })
	assert(env.BT_WINDOW_ANSWERED and env.HERE == env.BT_BOOK_BRIDGE)
	walk:play({
		{ "durchsuche Rückgabekorb", expect = "Antwortzettel" },
		{ "lies Antwortzettel", expect = "Lesen wir die nächste morgen?" },
	})
end)
os.remove(save)
assert(ok, failure)
print("Die Bibliothek der geliehenen Morgen: Dachsignal, Leihfenster und verzögerte Antwort geprüft")
