local w = require("tests.story_walk").new("books.blackwood-horror.blackwood-horror", 97)
local e = w.env
w:play({"north", "down", {"examine stairs", expect="stretcher"}, "climb down stairs",
        {"examine stairs", expect="grooves"}, "climb stairs", "climb stairs", "south"})
for _, step in ipairs(dofile("books/blackwood-horror/test/walkthrough_route.lua")) do
    w:play({step})
    if e.HERE == e.OBSERVATION_DECK then break end
end
assert(e.HERE == e.OBSERVATION_DECK)
w:play({{"knock on mirror", expect="nothing looks up"}})
local save = os.tmpname()
assert(e.SAVE(save))
w:play({{"climb stairs", expect="last step"}, {"listen to chair", expect="leather taut"},
        "climb stairs", {"read logbook", expect="NO RESPONSE"}})
assert(e.RESTORE(save))
os.remove(save)
w:play({{"wait", expect="under your shoes"}, {"knock on mirror", expect="perfectly still"}})
print("ok - both flights, sightlines, and saved glass response at either end of the stair")
