-- Use the parser for both editions, including the German actor-first form.
local Walk = require("tests.story_walk")
for _, root in ipairs({"books", "books-de"}) do
    local function t(en, de) return root == "books" and en or de end
    local w = Walk.new(root .. ".museum-unsent-signals.museum-unsent-signals")
    local e = w.env
    local n, s, east, west, up, down = t("north","norden"), t("south","süden"), t("east","osten"), t("west","westen"), t("up","oben"), t("down","unten")
    local sit, wait = t("sit on bench","sitze auf holzbank"), t("wait","warte")
    local take = t("take spool","nimm Holzspule")
    local load = t("put spool in basin","stecke Holzspule in Abspielmulde")
    local play = t("push audition stud","drücke Abhörtaste")
    w:play({up, s, t("take lead","nimm Prüfkabel"), east, t("put lead in return socket","stecke Prüfkabel in Rücklaufbuchse"),
        west, s, t("knock on verification bell","klopfe an Prüfglocke"), n, n, down, n,
        t("put lead in basin","stecke Prüfkabel in Abspielmulde")})
    assert(e.MS_RETURN_DONE and e.INQ(e.MS_PRACTICE_LEAD,e.WINNER))
    w:play({s, east, t("tilt lens","kippe Prüflupe"), take, east, n, t("show spool to Mira","zeige Mira die Holzspule"),
        s,west,west,west,sit,east,wait,wait})
    assert(e.MS_MIRA_BENCH and not e.MS_BENCH_STAYED, "walking away cancels the observation")
    w:play({west,sit,t("listen to bench","höre die Bank"),wait})
    assert(e.MS_BENCH_STAYED)
    w:play({sit,wait,wait,n,t("press isolation stud","drücke Trenntaste"),s,east,n,load,play})
    assert(e.SCORE == 28 and e.SIGNAL_HEARD, w.output)
    for _ = 1,3 do
        w:play({take,load,t("press return key","drücke Antworttaste")})
        assert(not e.SIGNAL_HEARD and w:running())
        w:command(play)
        assert(e.SCORE == 28 and e.SIGNAL_HEARD, "reloading must not farm points")
    end
    w:command(t("press return key","drücke Antworttaste"))
    assert(w.finishes == 1 and e.SCORE == e.SCORE_MAX and e.SCORE == 40)
end
print("Museum: both editions recover from early departures and score a full 40 exactly once")
