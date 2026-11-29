-- Save/reload the real parser on the pending clock pass, not just the phase.
local Walk = require("tests.story_walk")
local w = Walk.new("books.last-broadcast.last-broadcast")
local e = w.env
local beat = "misses half a beat"
local function hear(command, text)
  local out = w:command(command)
  assert(out:find(text, 1, true), out)
end
local function quiet(command)
  local out = w:command(command)
  assert(not out:find(beat, 1, true), out)
end

w:play({"north", "east", "east", "south", "take spanner", "down", "north", "up"})
assert(e.HERE == e.LB_PASSAGE and not e.LB_ROUTE)
hear("use spanner on hatch", "bolt turns")
quiet("up")                 -- move through the now-open hatch
assert(e.HERE == e.LB_OFFICE and e.LB_ROUTE and not e.LB_PEN_STILL)
local path = os.tmpname()
local ok, err = pcall(function()
  assert(e.SAVE(path))
  hear("push pen", "just the engine this time")
  assert(e.LB_PEN_STILL)
  quiet("wait")
  assert(e.RESTORE(path))
  assert(e.HERE == e.LB_OFFICE and e.LB_ROUTE and not e.LB_PEN_STILL)
  hear("listen", "both sounds come back together")
  quiet("wait")
  assert(not e.LB_CLOCK and not e.LB_SOUND)
end)
os.remove(path)
assert(ok, err)
print("ok - restored pen, hatch and pending acoustics after branching at the same clock pass")
