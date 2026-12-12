local Walk = require("tests.story_walk")
for _,dir in ipairs({"books","books-de"}) do
  local w = Walk.new(dir .. ".wondertown.wondertown")
  local de = dir == "books-de"
  local e = w.env
  w:command(de and "nimm werkstattschlüssel" or "take workshop key")
  assert(e.LOC(e.WORKSHOP_KEY)==e.FOX_DEN and not e.KEY_FOUND)
  w:play(de and {"guck dir die werkbank an", "hebe die ölkanne auf","benutze die ölkanne für den mechanismus","klettere leiter","kurble uhr","unten"}
    or {"examine workbench","take oil can","lubricate rusty mechanism","climb folding ladder","wind clock","down"})
  assert(e.WT_TWIN_ANSWER and e.OLD_TICK_HEARD and not e.STUDY_ACCESS, w.output)
  local listened=w:command(de and "höre" or "listen")
  assert(listened:find(de and "Pfote" or "paw"),listened)
  w:play(de and {"norden","osten","oben","norden","drehe linse","süden","norden","untersuche linse"}
    or {"north","east","up","north","turn lens","south","north","examine lens"})
  assert(w.output:find(de and "Lichtkreis" or "amber"),w.output)
  print(dir .. " - two distinct clocks, no phantom key, repaired lens survives a round trip")
end
