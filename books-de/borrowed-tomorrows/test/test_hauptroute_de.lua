local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.borrowed-tomorrows.borrowed-tomorrows", 97)
local env = walk.env
assert(walk.output:find("Die Bibliothek der geliehenen Morgen", 1, true))
local function hint(command)
	for _ = 1, 3 do walk:command("Tipp") end
	walk:play({ { "Tipp", expect = command } })
end

hint("ÖFFNE SCHRANK")
walk:play({ { "öffne den Schrank", expect = "liegt ein einzelnes Morgenblatt" } })
hint("NIMM MORGENBLATT")
walk:play({
	"schließe den Schrank", "öffne den Schrank",
	{ "nimm das Morgenblatt", expect = "Der Tag gehört dir allein" },
})
assert(env.ON_LOAN and env.LOC(env.LEAF) == env.WINNER)
hint("LIES LEIHSCHEIN")
walk:play({ "Norden", { "lies den Leihschein", expect = "EINZELN GELIEHENE SONNE" } })
hint("LIES FALTBRETT")
walk:play({ "Süden", "Osten", "lies das Faltbrett" })
hint("LEGE MORGENBLATT AUF FALTBRETT")
walk:play({ { "lege das Morgenblatt auf das Faltbrett", expect = "Eine nach der anderen gibt nach" } })
assert(env.WIDE_LOAN)
hint("STECKE MORGENBLATT IN RAHMEN")
walk:play({ "Norden", { "stecke das Morgenblatt in den Rahmen", expect = "Beide Klammern halten" } })
assert(env.LOC(env.LEAF) == env.FRAME and not env.PUBLISHED_LOAN)
hint("LIES RAHMEN")
walk:play({ { "lies den Rahmen", expect = "ENDE – PLATZ FÜR ALLE NAMEN" } })
assert(env.PUBLISHED_LOAN and walk.finishes == 1 and not walk:running())
print("Die Bibliothek der geliehenen Morgen: deutsche Hauptroute und sieben Hinweisstufen geprüft")
