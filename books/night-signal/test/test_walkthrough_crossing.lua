local Walk = require("tests.story_walk")
for _, root in ipairs({"books","books-de"}) do
    local function t(en,de) return root == "books" and en or de end
    local w = Walk.new(root .. ".night-signal.night-signal")
    local e = w.env
    local n,s,east,west,up = t("north","norden"),t("south","süden"),t("east","osten"),t("west","westen"),t("up","oben")
    local map, push = t("read map","lies Talkarte"),t("push plank","drück Brett")
    w:play({n,t("take card","nimm Signalkarte"),s,east,n,n,east,n,
        {map,expect=t("thumb","Papier")},t("show card to Mina","zeige Mina die Signalkarte"),
        {map,expect=t("pencil loop","Bleistiftkreis")},east,east,push,s,
        {push,expect=t("already","schon")},{t("examine plank","untersuche Brett"),expect=t("Boot prints","Stiefelspuren")},east})
    assert(e.TURNOUT_MARKED and e.CROSSING_OPEN and e.HERE == e.MAST)
    local lamp = Walk.new(root .. ".night-signal.night-signal")
    lamp:play({west,t("take handlamp","nimm Handlampe"),east,east,n,east,t("take battery","nimm Batterie"),
        t("put battery in handlamp","steck Batterie in Handlampe"),t("turn on handlamp","schalte Handlampe ein"),
        west,s,west,n,n,t("wave handlamp","schwenke Handlampe"),s,s,
        {t("listen to radio","höre Funkgerät"),expect=t("gravel turnout","Schotterbucht")}})
    assert(lamp.env.RIDGE_CHECKED)
end
print("Bridge Warning: signed map, crossing from either side and delayed ridge report verified in EN and DE")
