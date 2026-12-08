-- A reviewed German ending route; optional scenes and choice text remain drafts.
local Walk = require("tests.story_walk")
local story = "books-de.wondertown.wondertown"
local route = {
	{ "guck dir die werkbank an", expect = "Ölkännchen" }, "hebe die ölkanne auf",
	{ "untersuche leiter", expect = "verrostet" },
	{ "benutze die ölkanne für den mechanismus", expect = "Klappleiter ausfahren" },
	{ "klettere leiter", expect = "Dachboden" },
	{ "kurble uhr", expect = "nur die Füchsin weiß" },
	{ "öffne karton", expect = "Puppenarm" }, "nimm puppenarm", "unten", "osten",
	{ "kurble nussknacker", expect = "zu Diensten" }, "klettere stufen", "nimm knopf",
	{ "gib knopf zu puppe", expect = "verborgenen Riegel" }, "mach die vitrine auf", { "guck in die vitrine", expect = "Zinnsoldaten und eine silberne Musikbox" }, "nimm soldat", "nimm spieldose",
	"unten", "westen", "norden", "osten", "kurble mechanismus", "osten", "untersuche briefkasten", "nimm schal",
	"westen", "süden", { "untersuche haufen", expect = "Porzellanpuppenkopf" }, "nimm puppenkopf",
	{ "gib puppenkopf zu wagen", expect = "rollt zur Seite" }, "osten", "untersuche bett", "nimm ball",
	{ "gib ball zu fuchs", expect = "Wollknäuel" },
	{ "gib schal zu fuchs", expect = "Niemand hat mir jemals" },
	{ "nimm schlüssel", expect = "Versprich, dass du zurückkommst" },
	"westen", "norden", "westen", "süden", "klettere leiter",
	{ "kurble uhr", expect = "zweimal aufgezogen" }, "unten", "betritt uhr", "untersuche schreibtisch",
	{ "lies die pläne", expect = "Kurble das Herz mit dem Werkstattschlüssel" }, "unten",
	{ "kurble das herz mit dem werkstattschlüssel", expect = "PLATZIERE SOLDAT" },
	{ "platziere spieldose", expect = "Nutmeg tritt aus dem Schatten" },
}
local blocked = Walk.new(story, 97)
blocked:play({
	{ "vollende", expect = "neben dem Werkstattherz" },
	{ "öle mechanismus", expect = "braucht Öl" },
	{ "klettere leiter", expect = "rostig" },
})
local full = Walk.new(story, 97):play(route)
full:play({ { "platziere soldat", expect = "Pip hat das Herz von Wrenfold wiederhergestellt" } })
assert(full.env.GAME_WON and full.env.ENDING_TIER == 3 and full.env.COMPANION_COUNT == 3)
assert(full.env.KEY_FOUND and full.env.KEY_WOUND and full.env.NUTMEG_SAVED)
assert(full.finishes == 1 and not full:running())
local partial = Walk.new(story, 97):play(route)
partial:play({ { "vollende", expect = "Pip hat gerettet" } })
assert(partial.env.GAME_WON and partial.env.ENDING_TIER == 1 and partial.env.COMPANION_COUNT == 2)
assert(partial.finishes == 1 and not partial:running())
print("ok - German Wondertown full and partial endings")
