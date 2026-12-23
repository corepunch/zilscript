-- German reception and admissions route, adapted from the English story walkthrough.
package.path = "./?.lua;./?/init.lua;" .. package.path
local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.blackwood-horror.blackwood-horror", 97)

local function choice(id)
	for _, row in ipairs(walk.game:resume("choices").choices) do
		if row.id == id then return row end
	end
	error("Missing companion choice: " .. id)
end

for _, step in ipairs({
	{ "sanitarium.plaque", "1952" },
	{ "sanitarium.enter", "Empfang" },
}) do
	walk:play({ { choice(step[1]).command, expect = step[2] } })
end

walk:play({
	"west",
	{ "untersuche papiere", expect = "Messingschlüssel" },
	{ "nimm schluessel", expect = "Genommen" },
	{ "untersuche schreibtisch", expect = "Ziffer 3" },
	{ "öffne schublade", expect = "Patientenakte" },
	{ "lies akte", expect = "Kapelle verlegt" },
	"nord",
	{ "lies platine", expect = "Kopie aufbewahren" },
	"nord",
	{ "lies register", expect = "Verlegungsreferenz" },
	"ost",
	{ "untersuche Trennkarte ASH", expect = "Jede Trennkarte trägt ein Stichwort" },
	{ "suche ASH in karteikartenkatalog", expect = "im Aufnahmeregister eingetragen" },
	"west", "süd",
	{ "lies schein", expect = "Patient 189 beantragte Entlassung" },
	"nord",
	{ "lies register", expect = "als ASH eingetragen" },
	"ost",
	{ "suche ASH in karteikartenkatalog", expect = "Stationsquittung" },
	{ "nimm quittung", expect = "Genommen" },
})
print("ok - Sanatorium: Vorschläge, Empfang und Aufnahmeermittlung")
