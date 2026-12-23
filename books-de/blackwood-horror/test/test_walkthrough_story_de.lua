-- German typed route through the retained Blackwood story and its recognition ending.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.blackwood-horror.blackwood-horror", 97)
local env = game.env
local visited = { [env.HERE] = true }
local route = {
	{ "hilfe", expect = "Nummer" },
	"norden", "westen",
	{ "untersuche papiere", expect = "Messingschlüssel" },
	"nimm schluessel", "untersuche schreibtisch",
	{ "öffne schublade", expect = "Patientenakte" },
	{ "lies Patientenakte", expect = "in die Kapelle verlegt" },
	"westen", "norden",
	{ "lies übergabeschein", expect = "1. November 1952" },
	{ "lies Routingplatine", expect = "Aufnahmereferenz im Hauptbuch" },
	"norden", { "lies Aufnahmeregister", expect = "als ASH eingetragen" },
	"osten", { "suche Katalog", expect = "Stationsquittung" },
	{ "lies Quittung", expect = "unter dem Alias ASH" },
	"süden", { "untersuche Leseunterlage", expect = "Blatt Kohlepapier" },
	{ "lies Durchschlag", expect = "Ich habe die Ablehnung gehört" },
	"westen", "süden", "osten", "norden", { "untersuche metallschrank", expect = "Schranktür" }, { "nimm das Skalpell", expect = "die Schneide scharf" }, "süden", "osten",
	{ "untersuche den Lederriemen", expect = "schmale Klinge" },
	{ "schneide den Lederriemen mit dem Skalpell durch", expect = "Der Riemen bricht" },
	{ "tipp", expect = "Kühlschublade" },
	"norden", "öffne Kühlschublade", { "hilfe", expect = "Serumphiole" },
	"nimm serum", "nimm tagebuch", "lies tagebuch",
	"süden", "westen", "hinab", "hinab",
	{ "drehe Radventil", expect = "Kreischen von Metall" },
	"westen", "öffne regale", "nimm laterne", { "zünde die Laterne an", expect = "Der Docht fängt" },
	"osten", "osten", "untersuche kessel", "nimm schaufel", "untersuche trichter",
	{ "grabe im Kohlebehälter mit der Schaufel", expect = "festes Stück" },
	{ "tipp", expect = "Heizrohre" }, "lege kohle in kessel",
	{ "zünde kohle mit laterne an", expect = "metallischen Dröhnen" },
	"westen", "norden", "warte", "warte",
	{ "hilfe", expect = "östlichen Metalltür" },
	{ "öffne tür", expect = "Korrosion gelöst" },
	"osten", "öffne medizinschrank", "nimm Glasspritze", "westen", "norden",
	{ "lies kratzer", expect = "1947" },
	"norden", "westen", "nimm zwangsjacke", "lies zwangsjacke",
	"osten", "osten", "norden", "untersuche porträt", "öffne rotes buch",
	{ "nimm tresorschlüssel", expect = "Genommen" },
	{ "öffne Wandtresor mit Tresorschlüssel", expect = "private Notizen" },
	{ "tipp", expect = "Eisenschlüssel" }, "nimm kapellenschlüssel",
	{ "tipp", expect = "Personalunterkünften" }, "norden",
	{ "tipp", expect = "Gravur" },
	{ "öffne Kapellentür mit Tresorschlüssel", expect = "passt nicht" },
	{ "norden", expect = "verschlossen" },
	{ "öffne Kapellentür mit Kapellenschlüssel", expect = "schweren Klonk" }, "norden",
	{ "untersuche bänke", expect = "Holzschatulle" },
	{ "untersuche kirchenbänke", expect = "Holzschatulle" },
	{ "öffne Holzschatulle", expect = "enthüllt eine antike Reliquie" },
	{ "nimm reliquie", expect = "Genommen" },
	{ "fülle Spritze mit Serum", expect = "stillhält" },
	{ "frage den Patienten nach Dr. Heinrich Mordecai", expect = "Du nennst Mordecais Namen" },
	{ "frage den Patienten nach der Zwangsjacke", expect = "Du fragst, welchen Namen" },
	{ "zeige dem Patienten das Kreuz", expect = "Du bist frei" },
}
for _, step in ipairs(route) do
	game:play({ step })
	visited[env.HERE] = true
end
local rooms = 0
for _ in pairs(visited) do rooms = rooms + 1 end
assert(rooms == 23, "walkthrough visited " .. rooms .. " retained story rooms")
assert(game.finishes == 1 and not game:running())
assert(env.GAME_WON and env.PATIENT_STATE == 3 and env.PATIENT_LORE > 2)
assert(game.output:find("Wiedererkennung", 1, true))
assert(game.output:find("Du bist frei", 1, true))
print(string.format("ok - Sanatorium: German recognition ending across %d rooms in %d commands", rooms, game.steps))

-- A player can miss the serum and discover its purpose only at the altar.
local late = Walk.new("books-de.blackwood-horror.blackwood-horror", 97)
for _, step in ipairs(route) do
	if type(step) == "table" and step[1] == "fülle Spritze mit Serum" then break end
	if step ~= "nimm serum" then late:play({ step }) end
end
late:play({
	{ "zeige dem Patienten die Reliquie", expect = "Serum" },
	{ "zeige Patient 189 die Reliquie", expect = "Serum" },
	"hilfe", "tipp", { "hinweis", expect = "Kellertreppe" },
	"s", "s", "w", "w", "s", "s", "s", "oben", "oben", "o", "n",
	{ "nimm Serumphiole", expect = "Genommen" },
	"hilfe", "tipp", { "hinweis", expect = "bis zur Kapelle" },
	"s", "w", "unten", "unten", "n", "n", "n", "o", "n", "n", "n",
	{ "benutze Kreuz mit Patient", expect = "Du bist frei" },
})
assert(late.finishes == 1 and late.env.GAME_WON)
