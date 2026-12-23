local Walk = require("tests.story_walk")
Walk.new("books-de.station-minus-one.station-minus-one"):play({
  { "schau dir die Bahnhofsuhr an", expect = "Der Sekundenzeiger" },
  "westen", "nimm Keramikscheibe", "osten", "osten", "lege Keramikscheibe in Aufnehmerschale",
  "drücke Kalibrierknopf", "nimm Keramikscheibe", "westen", "norden", "osten", "norden", "norden",
  { "zeige Venn die Keramikscheibe", expect = "blauen Köper" },
  { "zeige die Keramikscheibe zu Venn", expect = "blauen Köper" },
  "süden", "süden", "westen", "süden", "osten", "osten", "osten", "osten",
  "drehe Kontaktschraube", "westen", "westen", "westen", "westen", "westen",
  "norden", "osten", "süden", "ziehe Signalgriff",
  { "frage Nella nach dem Signalgriff", expect = "Ich kann über den Halt oder die Fahrgäste reden" },
  { "zeige Nella Vale die Keramikscheibe", expect = "Durch Kupfer" },
  { "zeige Vale die Keramikscheibe", expect = "Durch Kupfer" },
  { "zeige Nellas Stimme die Keramikscheibe", expect = "Durch Kupfer" },
})
local w = Walk.new("books-de.station-minus-one.station-minus-one")
local e = w.env
local function at(room)
  assert(e.HERE == e[room], "Erwartet " .. room .. ", erhalten " .. tostring(e.HERE))
end
local function trip(out, destination, back, origin)
  w:play({out})
  at(destination)
  w:play({back})
  at(origin)
end

at("TICKET_HALL")
trip("norden", "LOWER_PLATFORM", "süden", "TICKET_HALL")
w:play({"norden"})
at("LOWER_PLATFORM")
trip("osten", "SN_BUNK", "westen", "LOWER_PLATFORM")
w:play({"osten"})
at("SN_BUNK")
trip("norden", "SN_DOCKET", "süden", "SN_BUNK")
w:play({"norden"})
at("SN_DOCKET")
trip("norden", "SN_CLAIM_OFFICE", "süden", "SN_DOCKET")
w:play({"süden"})
at("SN_BUNK")
trip("süden", "SN_SERVICE_LAUNCH", "norden", "SN_BUNK")
w:play({"westen"})
at("LOWER_PLATFORM")
w:play({"westen"})
at("SN_COATWIRE")
trip("süden", "SN_DRAINPLUG", "norden", "SN_COATWIRE")
w:play({"süden"})
at("SN_DRAINPLUG")
trip("süden", "SN_RADIANT", "norden", "SN_DRAINPLUG")
w:play({"süden"})
trip("süden", "SN_BYPASS", "norden", "SN_RADIANT")
print("ok - Deutsche Stationsbezirke sind verbunden und die Wege führen zurück")
