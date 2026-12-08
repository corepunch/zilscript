-- The rescue shore's equipment must reveal the second rescue crossing.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.house-of-the-ebb.house-of-the-ebb")
game:play({
	"westen",
	{ "untersuche trommel", expect = "halbe Drehung" },
	{ "drehe trommel", expect = "sorgfältig" },
	"westen",
	{ "bewege sperrklinke", expect = "freie Kerbe" },
	"westen", "süden", "osten", "osten", "oben", "norden",
	{ "drücke gitter", expect = "zweimal" },
	"norden",
})
print("ok - deutsches Rettungsufer zeigt die zweite Überfahrt")
