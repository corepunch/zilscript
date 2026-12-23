-- Exercise both German typed endings and the refusal states before a solution.
local Walk = require("tests.story_walk")
local hintWalk = Walk.new("books-de.pocket-weather.pocket-weather")
hintWalk:play({
	{ "tipp", expect = "Wer hält den Wind fest?" },
	{ "tipp", expect = "fairen Tausch" },
	{ "tipp", expect = "lässt Aster das Gegengewicht los" },
})
local walk = Walk.new("books-de.pocket-weather.pocket-weather")
assert(walk.output:find("Deine erste Wettervorhersage", 1, true), walk.output)
local route = {
	{ "heb die wetterkarte auf", expect = "Platz für den Regenplan" },
	"süden",
	{ "durchsuche wetterkiste", expect = "fest gefalteter Bericht" },
	{ "nimm den bericht", expect = "Papier knistert" }, "norden", "westen", "nimm löffel",
	{ "halt den bericht über den kessel", expect = "Jetzt kannst du ihn lesen" },
	{ "lies bericht", expect = "Ludo bat Nimbus aufzuhören" },
	"westen", { "untersuche schürze", expect = "Messingknopf" },
	"nimm knopf", "nimm band", "norden",
	{ "gib aster knopf", expect = "fairer Tausch" },
	"osten", "unten", "oben", { "drehe fahne", expect = "sicheren Weg" },
	"unten", "osten", { "grabe erde mit löffel", expect = "trockenen Rinne neben den Setzlingen" }, { "reinige rinne mit löffel", expect = "Keine Wurzel bricht" },
	"westen", "norden", { "dämpfe Windspiel mit Band", expect = "SCHEPPER" },
	{ "binde band an windspiel", expect = "bereits gepolstert" },
	"osten", { "zeige bericht an nimbus", expect = "Höre erst zu" },
	{ "frage Nimbus nach Regen", expect = "Die Vorhersage" },
	{ "höre nimbus", expect = "Du lässt Nimbus ausreden" },
	{ "zeige nimbus bericht", expect = "Nimbus liest den Bericht" },
	{ "zeige Nimbus den Bericht", expect = "Nimbus liest den Bericht" },
	{ "zeige wolke nimbus den bericht", expect = "Nimbus liest den Bericht" },
	{ "rede mit nimbus über die pause", expect = "Wenn jemand Pause sagt" },
	{ "frage nimbus nach versprechen", expect = "Du versprichst Regen" },
	"westen", "süden", { "frage nimbus", expect = "Wir sind uns einig" },
	{ "schreib das versprechen auf die karte", expect = "PAUSE, WENN JEMAND DARUM BITTET" },
	{ "beschreibe wetterkarte", expect = "bereits" },
	"süden", { "zeige mica karte", expect = "Mica liest jede Zeile" },
	"osten", { "steck die karte in den schlitz", expect = "Du steckst die Karte" },
	"westen", "norden", { "wähle nieselregen", expect = "ENDE – EINE VORHERSAGE" },
}
walk:play(route)
assert(not walk:running(), "Die Geschichte muss nach dem Ende abgeschlossen sein")
for _, flag in ipairs({ "WIND_KNOWN", "GUTTER_READY", "REPORT_SOFT", "REPORT_READ", "LISTENED", "APOLOGY", "PAUSE_KNOWN", "AGREED", "CARD_WRITTEN", "CARD_APPROVED", "PUBLISHED" }) do
	assert(walk.env[flag], flag .. " wurde nicht gesetzt")
end
print("ok - German Pocket Weather ending: " .. walk.steps .. " commands")

-- Exercise refusals from fresh state, then verify both rainfall endings.
local failures = Walk.new("books-de.pocket-weather.pocket-weather")
failures:play({
	"nimm wetterkarte", { "schreib das versprechen auf die karte", expect = "noch keine Vereinbarung" },
	"süden", "durchsuche wetterkiste", "nimm bericht",
	{ "lies bericht", expect = "Die Falte gibt nicht nach" },
	"norden", "norden", "norden", "osten",
	{ "höre nimbus", expect = "Dämpfe es, bevor du zuhörst" },
	{ "zeige bericht zu nimbus", expect = "Schaffe zuerst Platz für Worte" },
})
local shower = Walk.new("books-de.pocket-weather.pocket-weather")
route[#route] = { "wähle schauer", expect = "entscheidet euch für einen kleinen Schauer" }
shower:play(route)
assert(not shower:running(), "Auch der Schauer muss die Geschichte beenden")
print("ok - German refusals and shower ending")
