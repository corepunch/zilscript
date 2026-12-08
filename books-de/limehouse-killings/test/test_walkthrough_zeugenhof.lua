local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.limehouse-killings.limehouse-killings", 97)
local env = walk.env

walk:play({ "Norden", "hinab", "Westen", "hinab", "Westen", "Süden", "Süden", "Westen", "Norden" })
assert(env.HERE == env.LH_WAITING_ROOM)
walk:play({ { "frage Nell nach der Zeugenaussage", expect = "Nicht vor diesem Fenster" } })
assert(not env.LH_NELL_SPOKE, "Nell spricht bei offenem Rollo nicht.")

walk:play({ "Süden", { "senke das Segeltuchrollo", expect = "senkst das Segeltuch" }, "Norden" })
walk:play({ { "frage Nell nach der Zeugenaussage", expect = "war ein Handschuh" } })
assert(env.LH_NELL_SPOKE and not env.LH_WITNESS_LOGGED, "Das Gespräch ersetzt die unterschriebene Aussage nicht.")

walk:play({ "Süden", { "hebe das Segeltuchrollo", expect = "wieder frei" }, "Norden" })
walk:play({ { "frage Nell nach der Zeugenaussage", expect = "Nicht vor diesem Fenster" } })
assert(env.LH_NELL_SPOKE, "Nell erinnert sich auch bei offenem Rollo an das Gespräch.")
print("Die Morde von Limehouse: geschützte Befragung im Zeugenhof geprüft")
