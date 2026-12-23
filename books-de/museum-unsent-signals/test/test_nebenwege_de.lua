-- Retained German museum routes: the return circuit and silent dome test.
local Walk = require("tests.story_walk")
local story = "books-de.museum-unsent-signals.museum-unsent-signals"

local registry = Walk.new(story, 97)
local e = registry.env
registry:command("oben")
assert(e.HERE == e.MS_REGISTER_LANDING)
registry:play({
	{ "nimm Gewicht", expect = "an einer Schiene" },
	{ "tipp", expect = "Kabelschrank südlich" },
})
registry:command("süden")
assert(e.HERE == e.MS_LEAD_LOCKER)
registry:play({ { "untersuche Kabelschrank", expect = "Rücklaufbuchse im Osten" } })
local lead = registry:command("untersuche Übungsblei")
assert(lead:find("flaches und ein rundes Ende", 1, true), lead)
registry:command("nimm Übungsblei")
registry:play({ { "tipp", expect = "Rundung" } })
registry:command("osten")
local loop = registry:command("stecke Übungsblei in Rücklaufbuchse")
assert(loop:find("Prüfkontakt", 1, true) and e.MS_RETURN_LOOP, loop)
registry:play({ { "tipp", expect = "Prüfglocke" } })
registry:command("westen")
registry:command("süden")
local bell = registry:command("klopfe an Prüfglocke")
assert(bell:find("zurückkommende Ton ist kürzer", 1, true) and e.MS_RETURN_DONE, bell)
registry:command("osten")
local stairs = registry:command("oben")
assert(e.HERE == e.MS_GREY_STAIRS, stairs)

local dome = Walk.new(story, 97)
local d = dome.env
dome:play({ "westen", "norden" })
assert(d.HERE == d.MS_TEST_GALLERY)
local silent = dome:command("drücke Trenntaste")
assert(silent:find("Niemand in der Stadt musste geweckt werden", 1, true) and d.MS_DOME_DONE, silent)
dome:command("osten")
local roof = dome:command("oben")
assert(d.HERE == d.MS_SKY_COURT, roof)
print("ok - deutsche Rücklaufschleife und stiller Test öffnen beide Treppen")
