local Walk = require("tests.story_walk")
for _,dir in ipairs({"books","books-de"}) do
  local w = Walk.new(dir .. ".station-minus-one.station-minus-one")
  local de = dir == "books-de"
  local e = w.env
  local function play(en,ger)
    for c in (de and ger or en):gmatch("[^;]+") do
      local out=w:command(c)
      if c == "pull signal handle" or c == "ziehe signalgriff" then assert(out:find("Nella Vale",1,true),out) end
      assert(not out:match("Ich kenne") and not out:match("nicht verstehe") and not out:match("nichts davon") and not out:match("can't see"),c..": "..out)
    end
  end
  play("west;take puck;east;east;put puck in cradle;push stud;east;east;east;turn contact screw",
       "westen;nimm scheibe;osten;osten;lege scheibe in schale;drücke knopf;osten;osten;osten;drehe kontaktschraube")
  assert(e.SN_ISOLATED,w.output)
  play("west;west;west;west;west;north;listen to penny;east;south;pull signal handle;north;east;north;push answer key;knock on answer key",
       "westen;westen;westen;westen;westen;norden;höre münze;osten;süden;ziehe signalgriff;norden;osten;norden;drücke antwortschlüssel;klopfe antwortschlüssel")
  assert(e.SN_SECOND_ANSWER,w.output)
  play("south;west;west;south;east;north;west;south;pull plug;down;listen to drum;up;south;open vent",
       "süden;westen;westen;süden;osten;norden;westen;süden;ziehe stopfen;unten;höre trommel;oben;süden;öffne klappe")
  assert(e.SN_HEATED and e.SN_CISTERN_DRAINED, w.output)
  play("south;open hatch;north;north;north;east;east;north;east;north;take ticket;south;put ticket in press;push stamp;take ticket;east;read ledger",
       "süden;öffne bypassklappe;norden;norden;norden;osten;osten;norden;osten;norden;nimm fahrkarte;süden;lege fahrkarte in presse;drücke stempel;nimm fahrkarte;osten;lies doppelregister")
  assert(not e.SN_NAMED and e.SN_BYPASS_OPEN and e.SN_TICKET_DATED, w.output)
  play("put ticket on ledger;read ledger","lege fahrkarte in doppelregister;lies doppelregister")
  assert(e.SN_NAMED and e.SN_NELLA_READ,w.output)
  local score=e.SCORE
  play("read ledger","lies doppelregister")
  assert(score == e.SCORE)
  play("west;west;south;take sling;north;east;east;sw;put sling on drawbar;pull sling;take twill;ne;west;west;north;give twill to venn",
       "westen;westen;süden;nimm ledertrage;norden;osten;osten;südwesten;lege ledertrage auf deichsel;ziehe ledertrage;nimm streifen;nordosten;westen;westen;norden;gib venn streifen")
  assert(e.SN_CUFF_MENDED, w.output)
  play("south;south;west;push rescue switch","süden;süden;westen;drücke rettungsschalter")
  assert(w.finishes == 1 and e.SCORE == e.SCORE_MAX, e.SCORE)
  print(dir .. " - two voices, drained cistern, warm room, signed register and mended cuff: "..e.SCORE)
end
