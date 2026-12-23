local Walk = require("tests.story_walk")
local w = Walk.new("books.borrowed-tomorrows.borrowed-tomorrows", 97)
local e = w.env
w:play({"open cabinet", "take leaf", {"look", expect="Only today's stripe"}, "put leaf in cabinet",
        {"look", expect="narrow stripe of gold light"}, "take leaf", "west", "look under stool",
        "offer tag to Ivo", "take tag", "offer tag to Ivo", {"offer leaf to ivo", expect="You keep the page"}, "east", "north", "read receipt",
        "west", "south", "sit on bench", {"look", expect="mended boot"}, {"sit on bench", expect="Still holding"},
        "north", "east", "south", "east", "read board", "unfold leaf",
        "south", "take tile", "east", "put tile on trivet", "south", "up", "turn spout",
        "down", "north", "west", "north", "east", "push pendulum", "south",
        {"knock on drum", expect="slower tick"}, "north", "east", "take ribbon", "east",
        {"up", expect="must be mended"}, {"put ribbon on seam", expect="swings up"}, "up", "north",
        "down", "take stencil", "up", {"put stencil on mirror", expect="ceiling"},
        "turn mirror", {"look", expect="lowest window"}, {"put stencil on mirror", expect="Two small moons"}, "north", "west",
        {"examine chair", expect="Two legs out"}, {"wave to baker", expect="apron"}})
assert(e.BT_BAKER_LOOKING and e.BT_HEAT_DONE and e.BT_CLOCK_DONE and e.BT_ROOF_DONE)
local save = os.tmpname()
assert(e.SAVE(save))
assert(not w:command("west"):find("shades her eyes",1,true))
w:play({{"examine baker",expect="not the baker"}})
assert(not e.BT_BAKER_LOOKING and not e.BT_BAKER_READY)
assert(e.RESTORE(save))
os.remove(save)
w:play({{"clip leaf in frame", expect="shades her eyes"}, "unclip leaf",
        {"examine baker", expect="halfway out"}, "wave at baker", "clip leaf in frame",
        {"read frame", expect="THE END"}})
assert(e.SCORE_MAX == 50 and e.SCORE == e.SCORE_MAX and w.finishes == 1, tostring(e.SCORE))
local de = Walk.new("books-de.borrowed-tomorrows.borrowed-tomorrows", 97)
de:play({"öffne schrank", "nimm blatt", "osten", "entfalte blatt", "osten", "osten", "nimm band",
         "osten", {"lege band auf naht", expect="Luke nach oben"}, "oben", "unten", "westen", "westen",
         "westen", "norden", {"winke der bäckerin", expect="Schürze"}, {"lege blatt in rahmen", expect="ans Ohr"}})
local german = Walk.new("books-de.borrowed-tomorrows.borrowed-tomorrows", 97)
german:play({
    "öffne schrank", "nimm blatt", "westen", "schau unter hocker", "nimm ahornschild",
    "gib ivo das ahornschild", "osten", "norden", "lies leihschein", "westen",
    "süden", "setz dich auf bank", "norden", "osten", "süden",
    "osten", "lies faltbrett", "entfalte blatt", "süden", "nimm gärfliese",
    "osten", "lege gärfliese auf topfuntersetzer", "westen", "norden", "osten",
    "osten", "nimm band", "osten", "lege band auf naht", "oben",
    "norden", "unten", "nimm schablone", "oben", "drehe spiegel",
    "lege schablone auf spiegel", "norden", "westen", "winke der bäckerin", "lege blatt in rahmen",
    "lies rahmen",
})
assert(german.env.SCORE == 50 and german.env.SCORE == german.env.SCORE_MAX and german.finishes == 1)
print("ok - reversible loan, optional districts, live baker response, restore and full score")
