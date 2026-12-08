local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.silent-vector.silent-vector")
local env = walk.env
local function room(name)
	assert(env.HERE == env[name], "Erwartet: " .. name .. "\n" .. walk.output)
end

walk:play({ "drücke Schalter", "Norden", "Norden", "Westen" })
room("SV_WARD_LOCK")
walk:play({
	{ "lies Kontaktstreifen", expect = "PRÜFKONTAKT, VIER FINGER" },
	{ "nimm den Kontaktstreifen", expect = "bündig befestigt" },
	{ "zieh die Stationsentriegelung", expect = "Druckstift hält fest" },
	{ "Süden", expect = "unterschiedlichem Druck" },
})
room("SV_WARD_LOCK")

walk:play({
	"Osten", "Süden", "hinab", "Norden", { "höre dir das Lüftungsgitter an", expect = "dünnerer Ton" },
	"hinab", { "lies das Messgerät", expect = "TESTZELLE zeigt NIEDRIG" },
	"Osten", { "berühre den Handlauf", expect = "Fingernägel" },
	"Norden", { "höre die Doppelverglasung", expect = "luftleeren Zwischenraum" },
	{ "öffne die Doppelverglasung", expect = "Einen Durchgang gibt es hier nicht" },
	"Süden", "Westen", "Westen", "hinab", { "höre die Messingzunge", expect = "flattern" },
	"hinauf", { "zieh den Umgehungsgriff", expect = "Rücklaufschieber offen" },
	{ "drücke den Rücklaufschieber", expect = "Ton verstummt" },
	"hinab", { "höre die Messingzunge", expect = "liegt still" },
	"hinauf", "Norden", { "Norden", expect = "aufrecht im Durchgang" },
	{ "zieh die Sperrklinke", expect = "Druckstift hält fest" },
	"Süden", { "zieh den Umgehungsgriff", expect = "Ein Zischen läuft" },
	{ "zieh den Umgehungsgriff", expect = "gleiche Druck" },
	"Osten", { "lies das Messgerät", expect = "Beide Zeiger stehen auf KABINENDRUCK" },
	"Westen", "Norden", { "zieh die Sperrklinke", expect = "unter ihrem eigenen Gewicht" }, "Norden",
})
room("SV_TREADWAY")
walk:play({ { "berühre die Gummimembran", expect = "Finger" } })

local save = os.tmpname()
local success, failure = pcall(function()
	assert(env.SAVE(save))
	walk:play({
		"Norden", { "drücke die Stationsentriegelung", expect = "Druck bleibt unverändert" },
		{ "Süden", expect = "aufrecht im Rahmen" },
		{ "öffne die Stationsentriegelung", expect = "unter ihrem eigenen Gewicht" },
		"Süden", "Süden",
	})
	room("SV_LANDING")
	assert(env.RESTORE(save))
	room("SV_TREADWAY")
	assert(env.SV_TREADWAY_OPEN and env.SV_EQUALIZED and env.SV_SHUTTER_CLOSED)
	walk:play({
		{ "höre die Membran", expect = "Gummi direkt darunter bleibt still" },
		"Süden", "Süden", { "öffne den Rücklaufschieber", expect = "mechanische Sperre" },
		"Norden", { "schließe die Sperrklinke", expect = "oben einrastet" },
		"Süden", { "öffne den Rücklaufschieber", expect = "senkt den Druck" },
		"Osten", { "lies das Messgerät", expect = "TESTZELLE zeigt NIEDRIG" },
	})
	assert(not env.SV_EQUALIZED and not env.SV_TREADWAY_OPEN and not env.SV_SHUTTER_CLOSED)
	assert(not env.PROOF and not env.TERMINATED and not env.ISOLATED and not env.EVAC)
end)
os.remove(save)
assert(success, failure)
print("Der stille Vektor: Druckschleuse, beide Zugänge und Laden des Spielstands geprüft")
