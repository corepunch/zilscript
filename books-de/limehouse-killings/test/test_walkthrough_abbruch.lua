local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.limehouse-killings.limehouse-killings", 97)
local env = walk.env

walk:play({
	"Norden", "Westen", "Norden", "nimm die Holzkohle",
	{ "benutze die Holzkohle", expect = "kein Gift geschluckt" },
	"Süden", "Osten", "Osten", "drücke rotes Buch", "drücke gelbes Buch",
	"drücke grünes Buch", "drücke blaues Buch", "Osten", "hinauf",
	"lies die Giftflasche", { "trink aus der Giftflasche", expect = "dein Puls stolpert" },
})
assert(env.PLAYER_HEALTH == 2 and not env.GAME_LOST)
walk:play({ { "benutze die Holzkohle", expect = "dein Puls beruhigt sich" } })
assert(env.PLAYER_HEALTH == 3)
walk:play({
	{ "trink aus der Giftflasche", expect = "dein Puls stolpert" },
	{ "trink aus der Giftflasche", expect = "Noch einen Tropfen" },
	{ "trink aus der Giftflasche", expect = "FALL UNGELÖST" },
})
assert(env.GAME_LOST and env.GAME_ENDED and not env.GAME_WON and walk.finishes == 1)
print("Die Morde von Limehouse: Genesung und vorzeitiges Ende geprüft")
