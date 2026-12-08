local Walk = require("tests.story_walk")
local story = "books-de.wondertown.wondertown"

local timer = Walk.new(story, 97)
timer:command("einfach")
local grey, urgent, sunrise
for turn = 1, 200 do
	local output = timer:command("warte")
	if output:find("erste Grau", 1, true) then grey = turn end
	if output:find("Morgendämmerung ist nahe", 1, true) or output:find("Pip hat Minuten", 1, true) then urgent = turn end
	if output:find("Die Sonne geht über Wrenfold auf", 1, true) then sunrise = turn; break end
end
assert(grey and urgent and sunrise and grey < urgent and urgent < sunrise)
assert(not timer:running() and timer.finishes == 1)
print("ok - deutscher Countdown warnt und endet bei Sonnenaufgang")

local saved = Walk.new(story, 97)
saved:play({"guck dir die werkbank an", "hebe die ölkanne auf", "untersuche leiter", "benutze die ölkanne für den mechanismus", "klettere leiter", "öffne karton"})
local e = saved.env
local path = os.tmpname()
assert(e.SAVE(path))
saved:command("nimm puppenarm")
assert(e.INQ(e.DOLL_ARM, e.WINNER))
assert(e.RESTORE(path))
os.remove(path)
assert(e.INQ(e.DOLL_ARM, e.TOY_BOX))
assert(saved:command("untersuche karton"):find("Kaputt – zur Reparatur", 1, true))
assert(saved:command("nimm puppenarm"):find("Genommen", 1, true))
print("ok - Spielstand stellt geöffneten Karton und Puppenarm wieder her")

local study = Walk.new(story, 97)
local se = study.env
se.HERE = se.TOLLIVER_STUDY
se.MOVE(se.WINNER, se.HERE)
local journal = study:command("lies tagebuch")
assert(journal:find("wenn du das liest", 1, true))
assert(not journal:find("wenn Sie das lesen", 1, true))
print("ok - Tollivers Tagebuch spricht Pip vertraut an")

local fox = Walk.new(story, 97)
local fe = fox.env
fe.HERE = fe.FOX_DEN
fe.MOVE(fe.WINNER, fe.HERE)
fe.NUTMEG_TRUST = -1
assert(fox:command("schau"):find("hintersten Ecke zusammengerollt", 1, true))
fe.NUTMEG_TRUST = 1
fe.KEY_FOUND = true
assert(fox:command("schau"):find("beobachtet Pip mit sanftem Blick", 1, true))
print("ok - Nutmegs Raumbeschreibung in beiden Zuständen")
