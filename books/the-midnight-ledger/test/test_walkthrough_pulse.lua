local Walk = require("tests.story_walk")
for _,dir in ipairs({"books","books-de"}) do
  local w = Walk.new(dir..".the-midnight-ledger.the-midnight-ledger")
  local e = w.env
  local function card(id)
    for _,v in ipairs(w.game:resume("choices").choices) do
      if v.id == id then return w:command(v.command) end
    end
    error(id .. ": " .. w.output)
  end
  card("vestibule.2"); card("chamber.8")
  card("scalehouse.pulse"); card("scalehouse.3")
  assert(not e.M_PULSE_PROVED)
  card("chamber.8"); card("scalehouse.pulse"); card("scalehouse.1")
  assert(e.M_PULSE_PROVED, w.output)
  card("scalehouse.2"); card("scalehouse.3")
  card("chamber.9"); card("records.1"); card("records.2"); card("records.3")
  card("cage.1"); card("cage.3"); card("records.4")
  card("chamber.10"); card("registry.1"); card("registry.3")
  card("chamber.3"); card("chamber.6"); card("chamber.4")
  assert(e.M_OBJECTION and not e.CASE_DONE)
  card("chamber.7")
  assert(w.finishes == 1 and e.SCORE == e.SCORE_MAX, e.SCORE)
  print(dir .. " - heard independent time signal and corrected a false finding")
end
