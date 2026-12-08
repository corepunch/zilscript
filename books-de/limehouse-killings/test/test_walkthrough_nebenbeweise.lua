local Walk = require("tests.story_walk")
local story = "books-de.limehouse-killings.limehouse-killings"

local records = Walk.new(story, 97)
local env = records.env
records:play({
	"Süden", "Süden", "Süden", "Osten", "Osten", "Unten",
	"Süden", "Osten", "Osten", "Süden", "Süden", "Süden", "Osten", "Osten", "Süden",
})
assert(env.HERE == env.LH_BOND_CELL)
records:play({ { "lies das Apothekenbuch", expect = "Lies das Merkblatt" } })
assert(not env.LH_DRUG_PROVED)
records:play({
	"Norden", { "nimm den Bestellabschnitt", expect = "ein M eingeprägt" },
	"Westen", { "lies das Merkblatt", expect = "harmlosen Stärkungsmittel" },
	"Osten", "Süden", { "lies das Apothekenbuch", expect = "nach Ladenschluss erneut gewogen" },
	{ "lies das Apothekenbuch", expect = "schon verglichen" },
})
assert(env.LH_DRUG_PROVED and env.LH_DUPLICATE_READ)
records:play({
	"Oben", "Süden", "Süden", "Osten", { "drehe die Planrolle", expect = "Hol die Abschrift" },
	"Osten", { "lies die Schuldenliste", expect = "zeigt erst der Vergleich" },
	"Westen", "Westen", "nimm die Abschrift",
	"Osten", { "drehe die Planrolle", expect = "zweiten Durchgang" },
	"Osten", { "lies die Schuldenliste", expect = "Haus und seine Zulassung" },
	{ "lies die Schuldenliste", expect = "bereits zugeordnet" },
})
assert(env.LH_STAIR_PROVED and env.LH_DEBT_TRACED and not env.GAME_WON)

local witness = Walk.new(story, 97)
local court = witness.env
witness:play({
	"Süden", "Osten", "Osten", "Oben",
	{ "öffne den Zeugenkasten", expect = "Unterschrift nötig" },
})
assert(court.HERE == court.LH_DELIVERY_STAIR and not court.LH_WITNESS_LOGGED)
witness:play({
	"Westen", "nimm die Aussage", "Osten",
	{ "öffne den Zeugenkasten", expect = "Unterschrift bleibt unversehrt" },
	{ "öffne den Zeugenkasten", expect = "in deinen Notizen" },
})
assert(court.LH_WITNESS_LOGGED and not court.GAME_WON)
print("Die Morde von Limehouse: Apotheke, geheimer Gang und Zeugenakte geprüft")
