local Walk = require("tests.story_walk")
local book = "books-de.blackwood-horror.blackwood-horror"
local game = Walk.new(book, 97)
game:play({
	{ "untersuche Krähen", expect = "Die Krähen lassen die kahlen Äste" },
	"nord",
	{ "geh zum Tor zurück", expect = "Messingtafel" },
	{ "geh zurück", expect = "Bitte gib eine Richtung an" },
	{ "nord", expect = "Schimmel" },
	{ "untersuche Türen", expect = "halb offen eingeklemmt" },
	{ "schau Papiere an", expect = "Durchgang im Westen" },
	{ "untersuche Empfang", expect = "Durchgang im Westen" },
	"ost",
	{ "untersuche Türen", expect = "Lederriemen" },
	{ "nord", expect = "noch immer mit Ketten verschlossen" },
	"west",
	"west",
	{ "schau Papiere an", expect = "kleiner Messingschlüssel" },
})
local secondGame = Walk.new(book, 97)
secondGame:play({
	"nord",
	"west",
	{ "nimm das Glänzende", expect = "kleiner Messingschlüssel" },
	{ "inventar", expect = "Empfangsschlüssel" },
})

local stimme = Walk.new(book, 97)
stimme:play({
	"nord",
	{ "sprich mit der Stimme", expect = "Durchgang zur Station" },
	{ "höre auf das Flüstern", expect = "Im Osten stockt ein Atemzug" },
	"nord", "öffne Schrank", "nimm Skalpell", "süd", "ost",
	{ "frage die Stimme nach der Tür", expect = "Hinter den Personalräumen" },
	{ "frage die Stimme nach der Kapelle", expect = "Hinter den Personalräumen" },
	"schneide Kette mit Skalpell", "nord",
	{ "hör auf die Kinderstimme", expect = "Der Direktor hatte den Schlüssel" },
})
assert(not stimme.env.CHAPEL_UNLOCKED)

print("ok - natural reception, crow and door vocabulary")
