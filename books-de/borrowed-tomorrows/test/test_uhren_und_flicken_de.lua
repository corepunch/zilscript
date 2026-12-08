local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.borrowed-tomorrows.borrowed-tomorrows", 97)
local env = walk.env

walk:play({
	"Osten", "Osten", "Süden", "Osten", "Süden", "Süden", "Osten",
	{ "spanne Rückholfeder", expect = "Die Feder rutscht ab" },
	"Norden", "Norden", "Westen", "Norden",
	{ "drehe Schattenkurbel", expect = "ein Gewicht bewegt" },
	"Süden", "Süden", "Osten", "Süden",
	{ "spanne Rückholfeder", expect = "auf eine Pause einigen" },
})
assert(env.HERE == env.BT_WIND_ROOM and env.BT_CLOCK_RETURN and env.BT_CLOCK_DONE)
walk:play({
	"Westen", "Norden", "Norden", "Westen", "Norden", "Westen",
	"Süden", "Osten", "Süden", "Westen",
	{ "öffne Bucheinband", expect = "Die ungenähte Kante" },
	"Osten", "Norden", "nimm Leinenband", "Osten", "Süden", "Osten", "Süden",
	{ "lege Leinenband auf Stopfkamm", expect = "Der Stopfkamm hält das Leinen fest" },
	"Westen", "Westen", "Norden", "Westen",
	{ "öffne Bucheinband", expect = "so weit auf wie deine Arme" },
	"Süden", "Oben",
})
assert(env.BT_MEND_CLOTH and env.BT_MEND_DONE and env.HERE == env.BT_LAST_LEDGE)
assert(not env.PUBLISHED_LOAN)
print("Die Bibliothek der geliehenen Morgen: Uhrwerk, Flickarbeit und Diensttreppe geprüft")
