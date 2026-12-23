local Story = require("tests.story_walk")
local module = "books-de.wondertown.wondertown"
Story.new(module):play({
	"norden", "osten", "osten", "untersuche Briefkasten", "nimm Schal", "osten",
	{ "gib Papierhase Purl den Schal", expect = "Angebot bleibt ohne Wirkung" },
	{ "zeige Papierhase Purl den Schal", expect = "Papierhase Purl schaut kurz hin" },
	{ "zeige Purl den Schal", expect = "Papierhase Purl schaut kurz hin" },
})
local walk = Story.new(module)
walk:play({
	{ "schmiere Leiter", expect = "Das Eisen braucht Öl" },
	{ "untersuche Glitzer", expect = "Ölkännchen aus Kupfer" },
	{ "nimm Öl", expect = "Pip nimmt das Ölkännchen" },
	{ "benutze Öl an Leiter", expect = "Pip ölt das Gelenk der Klappleiter" },
	"osten", { "schau Regal", expect = "Winzige Meißel hängen in einer Reihe" },
	{ "untersuche Werkzeugbank", expect = "verkratztem Holz" },
	{ "klettere Leiter", expect = "versperren den Stuhlsitz" },
	"nimm Schlüssel", { "benutze Schlüssel am Nutzknacker", expect = "Der Weg nach oben ist frei" },
	{ "klettere Leiter", expect = "zieht sich auf die Arbeitsplatte hinauf" },
})

local workshop = Story.new(module)
workshop:play({
	"nimm Besen", { "benutze Besen", expect = "fegt ein Häufchen Sägemehl" },
	"untersuche Werkbank", { "nimm Kännchen", expect = "Pip nimmt das Ölkännchen" },
	{ "schmiere Leiter mit Öl", expect = "Pip ölt das Gelenk der Klappleiter" },
})

local cart = Story.new(module)
cart:play({
	"norden", "osten", { "klettere Leiter", expect = "Sprosse" }, "unten", "süden",
	{ "untersuche Fuchs", expect = "Hinter den Kisten" },
	{ "schau", expect = "Haufen aus Spielzeugschrott" },
	{ "untersuche haufen", expect = "Porzellanpuppenkopf" },
	"nimm puppenkopf",
	{ "setze puppenkopf auf puppe", expect = "rollt zur Seite" },
	{ "hilfe", expect = "Fuchsbau liegt östlich vom Schrottplatz" },
	"osten",
	{ "nimm werkstattschlüssel", expect = "schnappt sich den Schlüssel zurück" },
	"nimm wollknäuel",
	{ "gib wollknäuel an nutmeg", expect = "schiebt das Knäuel unter ihr Kinn" },
	{ "frage nutmeg nach werkstattschlüssel", expect = "hält Pip den Schlüssel zögernd hin" },
	{ "nimm werkstattschlüssel", expect = "Komm bitte wieder" },
})

local heart = Story.new(module)
heart:play({
	{ "gehe durch uhr", expect = "Noch führt kein Weg dahinter" },
	"untersuche werkbank", "nimm ölkännchen",
	{ "benutze ölkännchen mit leiter", expect = "Pip ölt das Gelenk" },
	"oben", "öffne karton", "nimm puppenarm", "unten",
})
local env = heart.env
env.STUDY_ACCESS, env.KEY_FOUND = true, true
env.MOVE(env.WORKSHOP_KEY, env.WINNER)
heart:play({
	{ "klettere in uhr", expect = "schmale Treppe hinauf" },
	{ "gehe durch tür", expect = "Zedernspäne" },
	"gehe durch uhr",
	{ "gehe hinaus", expect = "Zedernspäne" },
	"gehe durch uhr", "unten",
	{ "lege puppenarm neben herz", expect = "noch nicht aufgezogen" },
	{ "stecke werkstattschlüssel in herz", expect = "Eine Drehung" },
	{ "stecke Werkstattschlüssel in Schlüsselloch", expect = "Eine Drehung" },
})
assert(not env.KEY_WOUND)
heart:play({
	{ "drehe werkstattschlüssel", expect = "Der Porzellanpuppenarm fühlt sich" },
	{ "lege puppenarm auf herz", expect = "auf dem Boden neben dem Herzen" },
	{ "untersuche Fußspuren", expect = "Plätze im Kreis" },
	{ "lege puppenarm auf Fußspuren", expect = "legt den Puppenarm behutsam neben das Herz" },
	"hilfe", "hilfe", "hilfe",
	{ "hilfe", expect = "Vitrine auf der Arbeitsplatte über der Werkzeugbank" },
})

local attic = Story.new(module)
attic:play({
	"untersuche werkbank", "nimm öl", "öle leiter", "oben", "oben",
	{ "untersuche schlitz", expect = "Licht vom Spielzeugtheater" },
	{ "untersuche truhe", expect = "geflochtene Zunge" },
	{ "öffne truhe", expect = "Der Deckel öffnet sich einen Spalt" },
	"unten", "unten", "osten", "ziehe nussknacker auf", "oben", "öffne vitrine",
	{ "nimm musikbox", expect = "Genommen" },
	{ "untersuche spieluhr", expect = "Kurbel" },
})
