local Walk = require("tests.story_walk")
local module = "books-de.last-door-of-battleworld.last-door-of-battleworld"

local walk = Walk.new(module)
walk:play({
	{ "untersuche Tür", expect = "Hier kannst du nichts davon sehen" },
	{ "untersuche Spider-Man", expect = "Netzlinien" },
	{ "Spider-Man", expect = "Heldenebene" },
	{ "Storm", expect = "Held steht bereits fest" },
	{ "status", expect = "Spider-Man" },
	{ "untersuche Schildrelais", expect = "Hier kannst du nichts davon sehen" },
	{ "nimm Kupferspule", expect = "Du hebst die Kupferspule auf" },
	"norden",
	{ "untersuche Schildrelais", expect = "Sein leerer Schlitz" },
	{ "stecke Kupferspule in den Schlitz", expect = "Weg nach Norden ist jetzt sicher" },
	"norden",
	{ "untersuche Messingfunkfeuer", expect = "NUR RETTUNG" },
	"norden", { "untersuche Brücke", expect = "Eine Handwinde hält das Seil" },
})

for _, name in ipairs({ "Storm", "Ironman", "wähle Spider Man", "wähle Spider-Man", "wähle Iron Man" }) do
	Walk.new(module):play({ { name, expect = "Heldenebene" } })
end

for _, command in ipairs({ "repariere Relais", "setze Spule ein", "benutze Spule" }) do
	Walk.new(module):play({
		"Storm", "nimm Spule",
		{ "benutze Spule", expect = "passt zum Schildrelais auf dem Kamm" },
		"norden", { command, expect = "Weg nach Norden ist jetzt sicher" },
		"osten",
		{ "tipp", expect = "Vom Kamm geht es nach Norden durchs Lager zur Brücke" },
		{ "hilfe", expect = "an der Brücke nördlich des Lagers" },
	})
end

local offer = Walk.new(module)
offer:play({
	"Storm", "nimm Spule", "norden", "benutze Spule",
	"norden", "norden", "ziehe Winde", "norden",
	{ "öffne Vorratskiste", expect = "Eine Stromzelle" },
	"osten",
	{ "untersuche Werkbank", expect = "Wartungslicht" },
	"westen", "norden",
	{ "untersuche Tür", expect = "dass sich die Tür weiter öffnet" },
	{ "lehne Doom ab", expect = "Bedingungen noch nicht gelesen" },
})
assert(not offer.env.BW_OFFER_SEEN and not offer.env.BW_OFFER_REFUSED)
offer:play({ { "lies Schild", expect = "stets gehorchen" } })
local offerScore = offer.env.SCORE
offer:play({
	{ "lehne Doom ab", expect = "Heimat ist kein Geschenk" },
	{ "lehne Angebot ab", expect = "bereits abgelehnt" },
})
assert(offer.env.BW_OFFER_REFUSED and not offer.env.BW_WON and offer.env.SCORE == offerScore)

print("ok - Battleworld German vocabulary and Doom's offer")
