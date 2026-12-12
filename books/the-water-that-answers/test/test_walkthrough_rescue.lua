local Walk = require("tests.story_walk")
for _,dir in ipairs({"books", "books-de"}) do
  local w = Walk.new(dir .. ".the-water-that-answers.the-water-that-answers")
  local e = w.env
  local function card(id)
    for _,v in ipairs(w.game:resume("choices").choices) do
      if v.id == id then
        local out = w:command(v.command)
        assert(not out:match("Ich kenne") and not out:match("nicht verstehe") and not out:match("nichts davon") and not out:match("can't see"),v.command .. ": " .. out)
        return out
      end
    end
    error(id .. " missing after " .. w.output)
  end
  local function play(ids)
    for id in ids:gmatch("%S+") do card(id) end
  end
  play("case.doctor pump.order pump.push pump.check pump.listen")
  assert(e.LOUD and e.REPORT_DETAIL == 1)
  play("pump.switchbay wt-switch-bay.south wt-meter-bank.east wt-fuse-room.pull")
  assert(not e.WT_ISOLATED)
  play("wt-fuse-room.west wt-meter-bank.north wt-switch-bay.act wt-switch-bay.south wt-meter-bank.act wt-meter-bank.east wt-fuse-room.pull")
  assert(e.WT_ISOLATED and not e.LOUD)
  play("wt-fuse-room.east wt-counter-relay.act wt-counter-relay.west wt-fuse-room.west wt-meter-bank.north wt-switch-bay.north pump.landing landing.support landing.survey")
  play("wt-survey-landing.east wt-map-cabinet.act wt-map-cabinet.east wt-washdown-rack.act wt-washdown-rack.east wt-samplers-nook.act")
  assert(e.WT_PROVEN and e.WT_MAP_COPY)
  play("wt-samplers-nook.west wt-washdown-rack.west wt-map-cabinet.west wt-survey-landing.up landing.signal wt-signal-shelter.west wt-fog-lookout.south wt-dispatch-alcove.act wt-dispatch-alcove.east wt-quay.ask wt-quay.ask")
  assert(e.WT_SIGNED and e.WT_WITNESS_HEARD)
  play("wt-quay-turn.north wt-tally-porch.west wt-return-vane.south wt-bypass-stair.act wt-bypass-stair.north wt-return-vane.act")
  assert(not e.WT_DIVERTED)
  play("wt-return-vane.east wt-tally-porch.south wt-quay-turn.west wt-dispatch-alcove.north wt-fog-lookout.east wt-signal-shelter.south wt-relay-stair.south wt-hand-latch.act")
  assert(e.WT_RELEASED)
  play("wt-hand-latch.north wt-relay-stair.north wt-signal-shelter.west wt-fog-lookout.south wt-dispatch-alcove.east wt-quay-turn.north wt-tally-porch.west wt-return-vane.act")
  assert(e.WT_DIVERTED)
  play("wt-return-vane.east wt-tally-porch.south wt-quay-turn.west wt-dispatch-alcove.north wt-fog-lookout.east wt-signal-shelter.down landing.report")
  assert(w.finishes == 1 and e.SCORE == e.SCORE_MAX, e.SCORE)
  print(dir .. " - station rescue, witness and both forms of evidence via reader cards")
end
