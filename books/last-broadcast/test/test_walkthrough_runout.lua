local Walk = require("tests.story_walk")
local w = Walk.new("books.last-broadcast.last-broadcast", 97)
local e = w.env
w:play({"north","east","east","north","east","open sleeve","take disc","take ledger",
        {"put ledger in sleeve",expect="buckle the cardboard"}, {"search sleeve",expect="empty"},
        "west","south","south","take stylus","north","put stylus in gramophone",
        "put disc in gramophone","play disc"})
assert(e.INQ(e.LB_LEDGER,e.WINNER))
local save = os.tmpname()
assert(e.SAVE(save))
local before = e.SCORE
w:play({{"take disc",expect="brake the platter"}, "put disc in gramophone","play disc",{"west",expect="End of a side"}})
assert(e.SCORE == before and not e.LB_RUNOUT)
assert(e.RESTORE(save))
os.remove(save)
w:play({{"wait",expect="runout"}})
assert(not w:command("wait"):find("runout",1,true))
local de = Walk.new("books-de.last-broadcast.last-broadcast",97)
de:play({"norden","osten","osten","norden","osten","öffne hülle","nimm lohnbuch",
         {"lege lohnbuch in hülle",expect="Pappe knicken"}})
print("ok - evidence kept accessible; pickup lift, runout and restore retain a single recording")
