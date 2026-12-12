local Walk = require("tests.story_walk")
local w = Walk.new("books.blackout-at-meridian.blackout-at-meridian", 97)
local e = w.env
assert(e.INQ(e.MD_YELLOW_BOY,e.TRAM))
w:play({{"examine boy", expect="sleeve"}, {"examine tram window", expect="fogged"}, {"knock on window", expect="taps back twice"},
        {"examine glass", expect="clear circles"}, {"knock on tram", expect="taps back twice"},
        "take strap", "tie strap to rails", "rescue tram", {"examine glass",expect="fingerprints"}, {"examine boy",expect="gone down"},
        "down", {"examine tram",expect="bridge deck"}, {"knock on tram",expect="out of reach"},
        {"ask boy about tram",expect="your glove"}, {"wave at boy",expect="through the glass"},
        "east", {"listen to tram",expect="empty seat"}})
assert(e.INQ(e.MD_YELLOW_BOY,e.MD_HANDOVER_PORCH) and e.INQ(e.TRAM,e.BRIDGE))
local de = Walk.new("books-de.blackout-at-meridian.blackout-at-meridian", 97)
de:play({{"untersuche fenster", expect="beschlagen"}, "nimm gurt","binde gurt an schienen","rette passagiere","unten",{"untersuche bahn",expect="Brückendeck"}})
print("ok - same carriage and passenger from above and below the bridge")
