local Walk = require("tests.story_walk")
for _, root in ipairs({"books","books-de"}) do
    local function t(en,de) return root == "books" and en or de end
    local w = Walk.new(root .. ".limehouse-killings.limehouse-killings")
    local e = w.env
    local stone = t("look under stone","schau unter den Stein")
    local tug = t("pull wire","ziehe Draht")
    local west = t("west","westen")
    w:play({{stone,expect=t("your name","dein Name")},t("take telegram","nimm Telegramm"),
            {stone,expect=t("gravel","Kies")},t("north","norden"),tug,{tug,expect=t("spring","Feder")},
            {t("east","osten"),expect=t("behind the books","Hinter den Büchern")}})
    assert(e.LH_BELL_ECHO and not e.LH_BELL_IN_MOTION)
    w:play({west,{t("listen to wire","höre Draht"),expect=t("library","Bibliothek")},t("down","hinab"),west,
        {t("open window","öffne Fenster"),expect=t("study side","Innenseite")}})
    assert(not e.FSETQ(e.WINDOW,e.OPENBIT))
    local hooks = {t("examine hooks","untersuche Haken"),expect=t("name tape","Namensband")}
    w:play({t("south","süden"),hooks,t("open trunk","öffne Truhe"),hooks})
    assert(e.INQ(e.UNIFORMS,e.SERVANTS_QUARTERS) and e.FSETQ(e.TRUNK,e.OPENBIT))
end
print("Limehouse: telegram, wire, delayed library clue and garden window verified in EN and DE")
