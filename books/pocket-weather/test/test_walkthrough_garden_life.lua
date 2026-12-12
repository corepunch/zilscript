local Walk = require("tests.story_walk")
for _, root in ipairs({"books","books-de"}) do
    local function t(en,de) return root == "books" and en or de end
    local w = Walk.new(root .. ".pocket-weather.pocket-weather")
    local e = w.env
    local n,s,east,west,up,down = t("north","norden"),t("south","süden"),t("east","osten"),t("west","westen"),t("up","oben"),t("down","unten")
    local wait,listen = t("wait","warte"),t("listen to Curl","höre Curl")
    local turn = t("turn saucer","drehe Untertasse")
    w:play({west,t("take spoon","nimm Löffel"),east,east,t("put spoon in slot","stecke Löffel in Schlitz"),west,n})
    assert(e.INQ(e.SPOON,e.WINNER) and not e.PUBLISHED)
    w:play({{t("turn vane","drehe Wetterfahne"),expect=t("overhead","über dir")},up,west,
        {t("examine weight","untersuche Gewicht"),expect=t("brass pear","Messingbirne")},east,down,east,down,turn,wait,wait})
    assert(not e.PW_SAUCER_WATER, "a blocked gutter cannot feed the saucer")
    w:play({up,east,n,listen,t("push Curl","drücke Curl"),wait,wait})
    assert(not e.PW_CURL_CALM, "startling Curl cancels the pending move")
    w:play({listen,wait,wait})
    assert(e.PW_CURL_CALM and e.INQ(e.PW_CURL,e.PW_PEBBLE_SHELF))
    w:play({s,west,t("dig gutter with spoon","grabe Rinne mit Löffel"),down,wait,wait})
    assert(e.INQ(e.PW_CURL,e.GARDEN) and e.PW_SAUCER_WATER and e.SCORE == 7)
    w:play({t("push saucer","drücke Untertasse")})
    assert(e.PW_WET_BRICK and not e.PW_SAUCER_WATER)
    w:play({turn,wait,wait,{t("search saucer","durchsuche Untertasse"),expect=t("moth","Motte")}})
    assert(e.PW_SAUCER_WATER and e.SCORE == 7, "refilling is free of duplicate points")
end
print("Pocket Weather: two living garden routes, interrupts and repeat scoring verified in EN and DE")
