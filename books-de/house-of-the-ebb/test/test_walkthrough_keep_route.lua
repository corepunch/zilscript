local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.house-of-the-ebb.house-of-the-ebb")
local env = walk.env

walk:play({"Norden", "nordwest"})
assert(env.HERE == env.EBB_KEEP_9, "der Wärtertisch ist von der Halle erreichbar")
walk:play({"südost"})
assert(env.HERE == env.HALL, "vom Wärtertisch führt ein Weg zurück in die Halle")
walk:play({"Norden", "hinauf", "Osten", "Osten", {"untersuche kerbe", expect = "ein Kind sehen konnten"}})
assert(env.HERE == env.EBB_WITNESS_1, "das Zeugengeländer ist von der Galerie aus erreichbar")
walk:play({"Westen", "Westen", "hinab", "Süden"})
assert(env.HERE == env.HALL, "der Weg vom Zeugengeländer führt zur Halle zurück")
print("ok - Wärtertisch und Zeugengeländer sind erreichbar und umkehrbar")
