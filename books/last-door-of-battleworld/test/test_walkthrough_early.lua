local Walk = require("tests.story_walk")
local cases = {choose="choose spider-man", north="north", south="south", coil="take coil",
        drop="drop coil", inspect="examine relay", install="put coil in relay", magneto="examine magneto"}
local cmd = cases
do
  local w = Walk.new("books.last-door-of-battleworld.last-door-of-battleworld", 97)
  local e = w.env
  local function play(s) local out=w.game:resume(s); assert(type(out)=="string" and out:find("%S"), s); return out end
  play(cmd.choose)
  assert(e.HERE==e.LANDING and e.MOVES==0)
  play(cmd.magneto)
  play(cmd.north)
  assert(e.HERE==e.RIDGE)
  play(cmd.north)
  assert(e.HERE==e.RIDGE and not e.BW_SHIELD, "unguarded route bypassed")
  play(cmd.inspect)
  play(cmd.south)
  play(cmd.coil)
  play(cmd.north)
  play(cmd.drop)
  assert(e.INQ(e.COIL,e.RIDGE), "coil can be dropped on the ridge")
  local found=false
  for _,choice in ipairs(w.game:resume("choices").choices) do
    if choice.command==cmd.coil then found=true end
  end
  assert(found, "dropped coil remains available in choices")
  play(cmd.coil)
  play(cmd.install)
  assert(e.BW_SHIELD and not e.INQ(e.COIL,e.WINNER), "coil must repair the relay")
  play(cmd.install)
  assert(e.BW_SHIELD, "repair remains stable")
  play(cmd.north)
  assert(e.HERE==e.CAMP)
  play(cmd.south)
  assert(e.HERE==e.RIDGE and e.BW_SHIELD, "the return path stays sheltered")
end
print("ok - Battleworld landing and shield repair")
local spec = {heroes={"spider-man","storm","iron man"}, choose="choose ", north="north", south="south", power="focus relay", coil="take coil", install="put coil in relay"}
do
  for hero=1,3 do
    local w=Walk.new("books.last-door-of-battleworld.last-door-of-battleworld",97)
    local e=w.env
    local function play(s) local out=w.game:resume(s); assert(type(out)=="string" and out:find("%S"),s); return out end
    play(spec.choose..spec.heroes[hero]); play(spec.north)
    play(spec.power)
    assert(e.BW_SHIELD_POWER_TRIED and e.BW_SHIELD, "power always works: hero "..hero)
    play(spec.power)
    assert(e.BW_SHIELD, "repeated power is stable")
    play(spec.north); assert(e.HERE==e.CAMP)
  end
end
print("ok - all heroes can protect the ridge with power")
