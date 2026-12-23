local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.borrowed-tomorrows.borrowed-tomorrows", 97)
local env = walk.env
assert(walk.output:find("Die Bibliothek der geliehenen Morgen", 1, true))
local function hint(clue)
	for _ = 1, 3 do walk:command("Tipp") end
	walk:play({ { "Tipp", expect = clue } })
end

hint("Fuge am Türchen")
walk:play({ { "mach den Schrank auf", expect = "liegt ein einzelnes Morgenblatt" } })
hint("Schrank liegt")
walk:play({
	"schließe den Schrank", "öffne den Schrank",
	{ "heb das Morgenblatt auf", expect = "Der Tag gehört dir allein" },
})
assert(env.ON_LOAN and env.LOC(env.LEAF) == env.WINNER)
hint("einzeln ausgeliehener Tag")
walk:play({ { "falte das Morgenblatt auf", expect = "feste, ebene Fläche" } })
walk:play({ "Norden", { "lies den Leihschein", expect = "EINZELN GELIEHENE SONNE" } })
hint("Im Holz des Faltbretts")
walk:play({ "Süden", "Osten", "lies das Faltbrett" })
hint("alle vier Ecken")
walk:play({ { "falte das Morgenblatt auseinander", expect = "Eine nach der anderen gibt nach" } })
assert(env.WIDE_LOAN)
hint("Ränder des entfalteten Blatts")
walk:play({ "Norden", { "stecke das Morgenblatt in den Rahmen", expect = "Beide Klammern halten" } })
assert(env.LOC(env.LEAF) == env.FRAME and not env.PUBLISHED_LOAN)
hint("trägt deine Stimme")
walk:play({ { "lies das Morgenblatt vor", expect = "ENDE – PLATZ FÜR ALLE NAMEN" } })
assert(env.PUBLISHED_LOAN and walk.finishes == 1 and not walk:running())
print("Die Bibliothek der geliehenen Morgen: deutsche Hauptroute und sieben Hinweisstufen geprüft")
