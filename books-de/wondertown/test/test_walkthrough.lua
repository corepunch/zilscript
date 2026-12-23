-- A reviewed German ending route; optional scenes and choice text remain drafts.
local Walk = require("tests.story_walk")
local story = "books-de.wondertown.wondertown"
local route = {
	{ "guck dir die werkbank an", expect = "Ölkännchen" }, { "hebe das ölkännchen auf", expect = "rostiges Scharnier" },
	{ "untersuche leiter", expect = "verrostet" },
	{ "benutze die ölkanne für den mechanismus", expect = "Klappleiter ausfahren" },
	{ "klettere die leiter hoch", expect = "Dachboden" },
	{ "kurble uhr", expect = "nur die Füchsin weiß" },
	{ "öffne karton", expect = "Puppenarm" }, "nimm puppenarm", "unten", "osten",
	{ "zieh den nussknacker auf", expect = "zu Diensten" }, "klettere stufen", "nimm knopf",
	{ "gib der puppe den knopf", expect = "verborgenen Riegel" }, "mach die vitrine auf", { "guck in die vitrine", expect = "Zinnsoldaten und eine silberne Musikbox" }, "nimm soldat", "nimm spieldose",
	"unten", "westen", "norden", "osten", "kurble mechanismus", "osten", "untersuche briefkasten", "nimm schal",
	"westen", "süden", { "untersuche haufen", expect = "Porzellanpuppenkopf" }, "nimm puppenkopf",
	{ "gib puppenkopf zu wagen", expect = "rollt zur Seite" }, "osten", "untersuche bett", "nimm ball",
	{ "gib ball zu fuchs", expect = "Wollknäuel" },
	{ "gib schal zu fuchs", expect = "Niemand hat mir jemals" },
	{ "nimm schlüssel", expect = "Komm bitte wieder" },
	"westen", "norden", "westen", "süden", "klettere leiter",
	{ "kurble uhr", expect = "zweimal aufgezogen" }, "unten", "betritt uhr", "untersuche schreibtisch",
	{ "lies die pläne", expect = "Werkstattschlüssel neben das Schlüsselloch" }, "unten",
	{ "kurble das herz mit dem werkstattschlüssel", expect = "Lücken für die Spielsachen, die Pip bei sich trägt" },
	{ "stell die spieldose neben das herz", expect = "Nutmeg tritt aus dem Schatten" },
}
local blocked = Walk.new(story, 97)
blocked:play({
	{ "vollende", expect = "neben dem Werkstattherz" },
	{ "öle mechanismus", expect = "braucht Öl" },
	{ "klettere leiter", expect = "rostig" },
})
local full = Walk.new(story, 97):play(route)
local ending = full:command("platziere soldat")
assert(ending:find("Pip hat das Herz von Wrenfold wiederhergestellt", 1, true))
assert(ending:find("Aber hier ist Platz für mich", 1, true))
assert(not ending:find("Du hast dein Versprechen gehalten", 1, true))
assert(full.env.GAME_WON and full.env.ENDING_TIER == 3 and full.env.COMPANION_COUNT == 3)
assert(full.env.KEY_FOUND and full.env.KEY_WOUND and full.env.NUTMEG_SAVED)
assert(full.finishes == 1 and not full:running())
local timed = Walk.new(story, 97)
timed:command("einfach")
timed:play(route)
timed:play({ { "platziere soldat", expect = "Pip hat das Herz von Wrenfold wiederhergestellt" } })
assert(timed.env.TIMER_ACTIVE and timed.env.GAME_WON and timed.env.ENDING_TIER == 3)
assert(timed.finishes == 1 and not timed:running())
print("ok - vollständiges deutsches Ende mit laufendem Countdown")
local partial = Walk.new(story, 97):play(route)
partial:play({ { "vollende", expect = "Pip hat gerettet" } })
assert(partial.env.GAME_WON and partial.env.ENDING_TIER == 1 and partial.env.COMPANION_COUNT == 2)
assert(partial.finishes == 1 and not partial:running())
print("ok - German Wondertown full and partial endings")
local hints = Walk.new(story, 97)
assert(hints:command('hilfe'):find('verrostet', 1, true))
hints:command('hinweis')
hints:command('hinweis')
assert(hints:command('hinweis'):find('rostigen Gelenke', 1, true))
hints:command('osten')
assert(hints:command('tipp'):find('Nussknacker', 1, true))
assert(hints:command('kurble nussknacker'):find('zu Diensten', 1, true))
print('ok - deutsche Hinweise wechseln mit dem aktuellen Hindernis')
local timer = Walk.new(story, 97)
assert(timer:command('einfach'):find('Countdown bis zur Morgendämmerung läuft', 1, true))
assert(timer.env.TIMER_ACTIVE)
assert(timer:command('einfach'):find('Countdown bis zur Morgendämmerung ist ausgeschaltet', 1, true))
assert(not timer.env.TIMER_ACTIVE)
print('ok - deutscher Befehl für den Countdown')
local marzipan = Walk.new(story, 97)
local me = marzipan.env
me.HERE = me.COUNTERTOP
me.MOVE(me.WINNER, me.HERE)
assert(marzipan:command('frage puppe nach fuchs'):find('Fuchspfoten', 1, true))
me.MARZIPAN_BUTTON = true
assert(marzipan:command('frage puppe nach fuchs'):find('etwas Warmes', 1, true))
print('ok - Marzipans deutsche Hinweise vor und nach der Reparatur')
local captain = Walk.new(story, 97)
captain:play({'osten'})
assert(captain:command('untersuche nussknacker'):find('Aufziehschlüssel',1,true))
captain:command('kurble nussknacker')
assert(captain:command('untersuche nussknacker'):find('stramm',1,true))
assert(captain:command('frage nussknacker nach tolliver'):find('jeden Abend',1,true))
print('ok - Bertrands Dialog und Zustände auf Deutsch')
local fox = Walk.new(story, 97)
local fe=fox.env
fe.HERE=fe.FOX_DEN
fe.MOVE(fe.WINNER,fe.HERE)
assert(fox:command('frage fuchs nach schlüssel'):find('Einzige hergeben',1,true))
assert(fox:command('attackiere fuchs'):find('genau wie die anderen',1,true))
assert(fe.NUTMEG_TRUST == -1)
assert(fox:command('erzähl fuchs'):find('Es tut mir leid',1,true))
assert(fe.NUTMEG_TRUST == 0)
print('ok - Nutmegs Ablehnung und Entschuldigung')
local mail=Walk.new(story,97)
local pe=mail.env
pe.HERE=pe.MAILBOX_CORNER
pe.MOVE(pe.WINNER,pe.HERE)
assert(mail:command('frage briefkasten nach fuchs'):find('Schrottplatz',1,true))
assert(mail:command('frage briefkasten nach schal'):find('in meinem Schnee',1,true))
print('ok - Briefkastenhinweise auf Deutsch')
local tick=Walk.new(story,97)
local te=tick.env
te.HERE=te.STORAGE_LOFT
te.MOVE(te.WINNER,te.HERE)
assert(tick:command('untersuche uhr'):find('Zeiger stehen',1,true))
assert(tick:command('kurble uhr'):find('nur die Füchsin weiß',1,true))
assert(tick:command('frage uhr nach tolliver'):find('ältester Freund',1,true))
print('ok - Old Ticks deutscher Dialog und Zustand')
local cart=Walk.new(story,97)
local ce=cart.env
ce.HERE=ce.SCRAP_YARD
ce.MOVE(ce.WINNER,ce.HERE)
assert(cart:command('untersuche wagen'):find('Er rettet sie',1,true))
assert(cart:command('schiebe wagen'):find('viel zu schwer',1,true))
cart:play({'durchsuche haufen','nimm puppenkopf','gib puppenkopf zu wagen'})
assert(cart:command('untersuche wagen'):find('ruht er friedlich',1,true))
print('ok - Zustand des Schrottwagens auf Deutsch')

local oilhint=Walk.new(story,97)
assert(oilhint:command('schau unter werkbank'):find('späht unter die Werkbank',1,true))
assert(oilhint:command('nimm ölkanne'):find('rostiges Scharnier',1,true))
assert(oilhint:command('öle mechanismus'):find('Klappleiter ausfahren',1,true))
print('ok - deutscher Hinweis zur Leiter funktioniert')

local score=Walk.new(story,97)
assert(score:command('punktzahl'):find('Lehrling des Spielzeugmachers',1,true))
print('ok - deutscher Punktestand und Rang')
local details=Walk.new(story,97)
local de=details.env
de.HERE=de.WORKBENCH_TOP
de.MOVE(de.WINNER,de.HERE)
assert(details:command('schiebe segelboot'):find('Rumpf schaukelt',1,true))
assert(details:command('rieche späne'):find('frischer Zeder',1,true))
print('ok - deutsche Details auf der Werkbank')
local clock=Walk.new(story,97)
assert(clock:command('untersuche uhr'):find('kurz vor Mitternacht',1,true))
assert(clock:command('kurble uhr'):find('Zwillingsuhr auf dem Dachboden',1,true))
print('ok - Uhr und Hinweis zum Aufziehen')
