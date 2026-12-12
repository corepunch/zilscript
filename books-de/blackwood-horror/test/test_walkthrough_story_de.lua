-- German typed route through the retained Blackwood story and its recognition ending.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.blackwood-horror.blackwood-horror", 97)
local env = game.env
local visited = { [env.HERE] = true }
local route = {
	"norden", "westen",
	{ "untersuche papiere", expect = "Messingschlüssel" },
	"nimm schluessel", "untersuche schreibtisch",
	{ "öffne schublade", expect = "Patientenakte" },
	{ "lies akte", expect = "in die Kapelle verlegt" },
	"westen", "norden",
	{ "lies übergabeschein", expect = "1. November 1952" },
	{ "lies Routingplatine", expect = "Aufnahmereferenz im Hauptbuch" },
	"norden", { "lies Aufnahmeregister", expect = "als ASH eingetragen" },
	"osten", { "suche Katalog", expect = "Stationsquittung" },
	{ "lies Quittung", expect = "unter dem Alias ASH" },
	"süden", { "untersuche Löschpapier", expect = "Blatt Kohlepapier" },
	{ "lies Durchschlag", expect = "Ich habe die Ablehnung gehört" },
	"westen", "süden", "osten", "norden", "untersuche schrank", "nimm skalpell", "süden", "osten",
	{ "schneide ketten mit skalpell", expect = "Der Riemen bricht" },
	"norden", "untersuche schubladen", "nimm serum", "nimm tagebuch", "lies tagebuch",
	"süden", "westen", "hinab", "hinab",
	{ "drehe ventil", expect = "Kreischen von Metall" },
	"westen", "öffne regale", "nimm laterne", "schalte laterne",
	"osten", "osten", "untersuche kessel", "nimm schaufel", "untersuche trichter",
	"nimm kohle", "lege kohle in kessel",
	{ "kindle kessel with laterne", expect = "metallischen Dröhnen" },
	"westen", "norden", "warte", "warte",
	{ "öffne tür", expect = "Korrosion gelöst" },
	"osten", "öffne medizinschrank", "nimm spritze", "westen", "norden",
	{ "lies kratzer", expect = "1947" },
	"norden", "westen", "nimm zwangsjacke", "lies zwangsjacke",
	"osten", "osten", "norden", "öffne rotes buch", "nimm tresorschlüssel",
	"untersuche porträt", "öffne wandtresor", "nimm kapellenschlüssel",
	"norden", { "open tür", expect = "schweren Klonk" }, "norden",
	{ "öffne kasten", expect = "enthüllt eine antike Reliquie" },
	{ "nimm reliquie", expect = "Genommen" },
	{ "tell patient about journal", expect = "Du nennst Mordecais Namen" },
	{ "tell patient about zwangsjacke", expect = "Du fragst, welchen Namen" },
	{ "sage hallo", expect = "Du bist frei" },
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
