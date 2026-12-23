local Walk = require("tests.story_walk")
local module = "books-de.blackout-at-meridian.blackout-at-meridian"

local entry = {
	"nimm den Rettungsgurt", "binde den Gurt an die Schienen", "rette die Passagiere",
	"osten", { "untersuche die gegenüberliegende Wand", expect = "weit genug vom Hebel" },
	"dreh die Lampe", { "untersuche die Betonwand", expect = "Lichtfleck" }, "zieh den Hebel",
}

local function start()
	local walk = Walk.new(module, 97)
	walk:play(entry)
	assert(walk.env.MD_RELAY, walk.output)
	return walk, walk.env
end

local cradle, cage = start()
cradle:play({
	"süden",
	{ "untersuche die Kabine", expect = "Fahrgriff steuert" },
	{ "untersuche die Lampe", expect = "außerhalb deiner Reichweite" },
	{ "hilfe", expect = "Warnung" },
	{ "nimm den Haltestift", expect = "blanke Ringe" },
	{ "steck den Haltestift in die Messingsicherung", expect = "hält die Werkzeugschale zu" },
	{ "zieh den Fahrgriff", expect = "Los geht’s" },
	{ "tipp", expect = "zwischen den Schwellen" },
	"warte", "warte",
})
assert(cage.HERE == cage.MD_INSPECTION_CRADLE and cage.MD_CAGE_HIGH)
assert(cage.LOC(cage.MD_CHALK_TUBE) == cage.MD_TOOL_CUP and cage.LOC(cage.MD_CAGE_PIN) == cage.MD_CAGE_KEEPER)

local coats, sorting = start()
coats:play({
	"westen", "westen", "westen", "süden", "westen",
	{ "untersuche die Wäscheleine", expect = "Mantelschein" },
	{ "untersuche den Mantelschein", expect = "Wasser verwischt die Tinte" },
	{ "nimm den Mantelschein", expect = "nassen blauen Mantelschein" },
	{ "häng den Mantelschein an die Rückgabeklammern", expect = "nasse Papier zerreißen" },
	{ "lies den Mantelschein", expect = "EIN ROTER KNOPF" },
	{ "häng den Mantelschein an die Rückgabeklammern", expect = "von der Schlange aus zu lesen" },
	{ "hinweis", expect = "roten Knopf" },
})
assert(sorting.HERE == sorting.MD_SORTING_LOFT and sorting.LOC(sorting.MD_COAT_CLAIM) == sorting.MD_RETURN_CLIPS)

local rehearsal, clinic = start()
rehearsal:play({
	"westen", "westen", "süden", "norden", "lies die Gezeitentafel",
	"osten", "zieh den Riegel", "nimm den Haken", "westen", "süden", "oben",
	"steck den Haken in die Leine", "rette die Decksfrau", "westen", "zieh den Klinikhebel",
	"süden", "lies das Kaiverzeichnis", "osten", "norden", "osten",
	{ "untersuche die Gussform", expect = "Schraubstock" },
	{ "nimm die Glocke", expect = "halbmondförmige Rille" },
	{ "läute die Glocke", expect = "scharfen Ton" },
	{ "nimm den Filzhalbmond", expect = "Halbmondform" },
	{ "steck den Filzhalbmond in die Übungsglocke", expect = "Klöppel kann frei schwingen" },
	"norden",
	{ "gib Mina die Glocke", expect = "Ich will sie nach dem Glockenton hören" },
	{ "läute die Glocke", expect = "Ich höre meine Füße" },
	{ "zeig Edda die Glocke", expect = "Genau den Ton" },
	{ "gib Mina die Glocke", expect = "mit beiden Händen" },
	{ "untersuche den Wandhaken", expect = "Mina sie erreicht" },
})
assert(clinic.MD_PRACTICE_HEARD and clinic.LOC(clinic.MD_PRACTICE_BELL) == clinic.MD_REHEARSAL_HOOK)

local pennant, landing = start()
pennant:play({
	"westen", "westen", "süden", "norden", "nimm den Wimpel", "süden", "süden",
	{ "öffne das Wendetor", expect = "ruckt gegen den Riegel" },
	{ "untersuche den Signalausleger", expect = "Schlitz blank gerieben" },
	{ "häng den Wimpel an den Signalausleger", expect = "weiße Tuch über den Pfeilerstein" },
	"warte", "warte",
	{ "untersuche das Wendetor", expect = "an der Wand festgebunden" },
})
assert(landing.MD_LOW_WALK_OPEN and landing.LOC(landing.MD_RIVER_PENNANT) == landing.MD_SIGNAL_ARM)

local underbridge, service = start()
underbridge:play({
	"westen", "unten",
	{ "lies die Übergabetafel", expect = "HANDRAD BLEIBT TROCKEN" },
	"osten",
	{ "öffne die Diensttür", expect = "Balken an die Halter" },
	{ "schieb die Rettungstrage", expect = "stößt gegen die Fußbremse" },
	{ "lös die Fußbremse", expect = "gibt die Rolle frei" },
	{ "zieh die Rettungstrage", expect = "rotes Handrad liegt in der Vertiefung" },
	{ "nimm das Handrad", expect = "vier blanke Flächen" },
	{ "steck das Handrad auf den Vierkantdorn", expect = "vier Flächen des Dorns" },
	{ "dreh das Handrad", expect = "Jetzt können wir sie durchbringen!" },
	"nimm das Handrad", "leg das Handrad in die Geräteluke",
	{ "untersuche die Diensttür", expect = "oben eingerastet" },
})
assert(service.MD_UNDERBRIDGE_OPEN and service.LOC(service.MD_ESCAPE_WHEEL) == service.MD_SUPPLY_WELL)
print("ok - sieben Meridian-Nebenräume mit deutschen Befehlen geprüft")
