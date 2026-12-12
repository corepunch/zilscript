local Walk = require("tests.story_walk")
for _,dir in ipairs({"books","books-de"}) do
  local w = Walk.new(dir .. ".silent-vector.silent-vector")
  local de = dir == "books-de"
  local e = w.env
  w:play(de and {"drücke schalter","norden","westen","nimm spule","osten","osten","osten","öffne rekorder","nimm streifen","westen","westen","norden","nimm schere","norden","vergleiche komparator mit streifen","süden","süden"}
    or {"push breaker","north","west","take spool","east","east","east","open recorder","take strip","west","west","north","take shears","north","compare strip with comparator","south","south"})
  assert(e.SV_ECHO and e.PROOF)
  w:command(de and "untersuche zeugenstreifen" or "examine witness strip")
  assert(not e.SV_ECHO and e.PROOF, w.output)
  w:play(de and {"unten","osten","befestige leitung zu spule","schneide leitung mit schere","höre"}
    or {"down","east","fit spool to bus","cut bus with shears","listen"})
  assert(e.ISOLATED and e.SV_DISCHARGED, w.output)
  print(dir .. " - false fifth trace remains a memory, bus discharges once")
end
