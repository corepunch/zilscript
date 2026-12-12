local Walk = require("tests.story_walk")
local w = Walk.new("books.bell-grew-leaves.bell-grew-leaves", 97)
local e = w.env
w:play({"west", "west", "take loaf", "north", "split loaf", "give middle to gran", "south", "east", "east",
        "north", "west", "read green tile", "east", "south", "east", "read signal tile", "take wick",
        "down", "north", "pull binding", "south", "up", "up", "turn folded test leaf", "west",
        {"raise net", expect="dummy floats flat"}})
local before = e.SCORE
w:play({"lower net", {"raise net", expect="tightens again"}, "lower net", "raise net"})
assert(e.SCORE == before and e.BL_KNIT_LANDING_NET_DONE, "The same knot must not score twice")
w:play({"east","east","push catch","south","up","wait","wait","wait"})
assert(e.INQ(e.BL_RUSSET_LEAF, e.BL_KNIT_LANDING_NET))
w:play({"east","down","south","south","take felt tongue",{"look", expect="stripe of dry wood"},"north","put felt tongue in block","knock on block",
        "wait","wait","wait","north","west","north","turn spout","put wick in bowl","south",
        "put wick in bell","rub bell","ring bell","north","east","open shutter","west","south",
        {"ring bell",expect="sparrow lands"}})
assert(e.SCORE_MAX == 73 and e.SCORE == e.SCORE_MAX and w.finishes == 1, tostring(e.SCORE))
local de = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves", 97)
de:play({"norden","westen","lies fliese","osten","süden","osten","oben","drehe probeblatt","westen",
         "hebe netz","senke netz",{"hebe netz",expect="spannt sich wieder"}})
assert(de.env.SCORE == 6)
local german = Walk.new("books-de.bell-grew-leaves.bell-grew-leaves", 97)
german:play({
    "westen", "westen", "nimm laib", "norden", "teile laib",
    "lege mitte auf klappe", "süden", "osten", "osten", "norden",
    "westen", "lies fliese", "osten", "süden", "osten",
    "lies signaltafel", "nimm docht", "unten", "norden", "ziehe bindung",
    "süden", "oben", "oben", "drehe probeblatt", "westen",
    "hebe netz", "osten", "osten", "drücke holzriegel", "süden",
    "oben", "warte", "warte", "warte", "osten",
    "unten", "süden", "süden", "nimm filzzunge", "norden",
    "lege filzzunge in block", "klopfe an block", "warte", "warte", "warte",
    "norden", "westen", "norden", "drehe hahn", "lege docht in schale",
    "süden", "lege docht in glocke", "berühre glocke", "läute glocke", "norden",
    "osten", "öffne laden", "westen", "süden", "läute glocke",
})
assert(german.env.SCORE == 73 and german.env.SCORE == german.env.SCORE_MAX and german.finishes == 1)
print("ok - reversible net, no score farming, full score with all optional visits")
