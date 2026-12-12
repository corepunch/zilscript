local Walk = require("tests.story_walk")
local w = Walk.new("books.house-of-the-ebb.house-of-the-ebb", 97)
w:play({{"open bag", expect="Not yet"}, "north", "west", "knock on mug",
        {"wait", expect="signal for saving a seat"}, "east", {"sit on bench", expect="not at all beneath him"},
        {"look", expect="Kit sits"}, "west", "knock on mug"})
assert(not w:command("wait"):find("signal for saving a seat", 1, true))
local de = Walk.new("books-de.house-of-the-ebb.house-of-the-ebb", 97)
de:play({{"untersuche jüngeren kit", expect="neunzehn"}, {"lauschen", expect="Stiefel"},
         {"riechen", expect="Salz"}, "norden", "lauschen", "riechen", "westen", "klopfe an becher",
         {"osten", expect="Halt mir einen Platz frei"}, {"sitz auf bank", expect="Unter ihm gar nicht"}})
w:play({"east","northwest","rub nameplate","southeast","northeast","take card","east",
        "put card in hood","look through hood","turn flap","look through hood","take card",
        "west","southwest","show card to kit","show card to kit","west","read mug","east",
        "east","read tally","west","north","read plate","up","open shutter","turn lens","east",
        "east","rub nick","west",{"ring bell",expect="where he sat"}})
assert(w.env.SCORE_MAX == 60 and w.env.SCORE == w.env.SCORE_MAX and w.finishes == 1, tostring(w.env.SCORE))
local german = Walk.new("books-de.house-of-the-ebb.house-of-the-ebb", 97)
german:play({
    "norden", "westen", "klopfe an becher", "osten", "setz dich auf bank",
    "nordwest", "berühre namensschild", "südost", "nordosten", "nimm übungskarte",
    "osten", "stecke übungskarte in sichthaube", "schau durch sichthaube", "drehe schwenkklappe", "schau durch sichthaube",
    "nimm übungskarte", "westen", "südwesten", "zeige übungskarte zu kit", "westen",
    "lies becher", "osten", "osten", "lies zählblatt", "westen",
    "norden", "lies schild", "oben", "öffne laden", "drehe linse",
    "osten", "osten", "berühre kerbe", "westen", "läute glocke",
})
assert(german.env.SCORE == 60 and german.env.SCORE == german.env.SCORE_MAX and german.finishes == 1)
print("ok - Kit and his bag, delayed answer, shared bench, German senses and full score")
