local Walk = require("tests.story_walk")
local config = dofile("books/the-water-that-answers/test/expansion_data.lua")
local main = "books.the-water-that-answers.the-water-that-answers"
local reset = "PUMP_ROOM"
local starts = { {"PUMP_ROOM","south","WT_SWITCH_BAY"}, {"PUMP_LANDING","down","WT_SURVEY_LANDING"} }
local opposite = {north="south",south="north",east="west",west="east",up="down",down="up",
                  ne="sw",sw="ne",nw="se",se="nw",["in"]="out",out="in"}
local data, graph = {}, {}
for _, row in ipairs(config) do
  data[row[1]], graph[row[1]] = row, row.links
end
for _, start in ipairs(starts) do graph[start[1]] = {[start[2]]=start[3]} end
graph.PUMP_LANDING.up = "WT_SIGNAL_SHELTER"
graph.PUMP_LANDING.west = "PUMP_ROOM"
graph.PUMP_ROOM.east = "PUMP_LANDING"

local function new()
  local w = Walk.new(main, 97)
  w:command("choose doctor")
  assert(w.env.HERE == w.env[reset])
  return w
end

local function go(w, code)
  local at
  for name in pairs(graph) do if w.env[name] == w.env.HERE then at = name end end
  assert(at, "starting room not in expansion")
  local queue, seen, visit = {{at,{}}}, {[at]=true}, 1
  while visit <= #queue do
    local origin, path = table.unpack(queue[visit])
    visit = visit + 1
    if origin == code then
      for _, step in ipairs(path) do
        local output = w:command(step[1])
        assert(w.env.HERE == w.env[step[2]],step[1] .. " to " .. step[2] .. ": " .. output)
      end
      return
    end
    for direction, destination in pairs(graph[origin] or {}) do
      if not seen[destination] then
        seen[destination] = true
        local next_path = {table.unpack(path)}
        next_path[#next_path+1] = {direction,destination}
        queue[#queue+1] = {destination,next_path}
      end
    end
  end
  error("unreachable expansion room: " .. code)
end

local function say(w, command, expected)
  local prose = w:command(command)
  assert(prose:lower():find(expected:lower(),1,true),command .. ": wanted " .. expected .. "; got " .. prose)
  return prose
end

local function apply_card(w, command)
  local state = w.game:resume("choices")
  assert(state.ok,state.error)
  local card
  for _, c in ipairs(state.choices) do if c.command == command then card = c; break end end
  assert(card,"no authored card for " .. command)
  local selected = w.game:resume("choice-select:" .. card.id)
  assert(selected.ok and selected.command == command)
  return selected.command
end

local walk = new()
local visited, exercised = {}, 0
for _, row in ipairs(config) do
  local code, name, phrase, operation, seen, done, blocked = table.unpack(row)
  go(walk,code)
  assert(not visited[walk.env.HERE], "duplicate play room: " .. name)
  visited[walk.env.HERE] = true
  assert(walk.env.GETP(walk.env.HERE,walk.env.PQDESC) == name,name)
  local look = walk:command("look")
  local bearing
  for word in look:lower():gmatch("%a+") do
    if opposite[word] or word == "above" or word == "below" then bearing = word; break end
  end
  assert(bearing, code .. " gives no bearing in its room prose: " .. look)
  say(walk,apply_card(walk,"examine "..phrase),seen)
  local prose = walk:command(apply_card(walk,operation))
  assert(prose:find(done,1,true) or (blocked ~= "" and prose:find(blocked,1,true)),
         operation.." didn't reach its object there: "..prose)
  exercised = exercised + 1
  for dir, dest in pairs(row.links) do
    local card = apply_card(walk,dir)
    local move = walk:command(card)
    assert(walk.env.HERE == walk.env[dest],name .. " " .. dir .. ": " .. move)
    move = walk:command(opposite[dir])
    assert(walk.env.HERE == walk.env[code],dest .. " " .. opposite[dir] .. ": " .. move)
  end
end
assert(exercised == #config)
print(("the-water-that-answers: %d new rooms reached, %d custom props played via companion and parser, every new exit backtracked"):format(#config,exercised))

-- The full redirect is more than listening and marking a checklist.
local w = new()
local e = w.env
go(w, "WT_SWITCH_BAY")
say(w, "examine white porcelain backboard", "circuit C")
go(w, "WT_RETURN_VANE")
say(w, "turn return vane", "emergency procedure")
go(w, "WT_BYPASS_STAIR")
say(w, "read lead plate", "three physical operations")
go(w, "WT_RETURN_VANE")
say(w, "turn return vane", "three checks first")
assert(not e.WT_DIVERTED)

go(w, "WT_PATCH_BALCONY")
say(w, "pull patch lever", "Without the chart")
go(w, "WT_SWITCH_BAY")
say(w, "read white porcelain backboard", "meter bank")
go(w, "WT_PATCH_BALCONY")
say(w, "pull patch lever", "you isolate")
assert(e.WT_ISOLATED)
say(w, "pull patch lever", "already isolated")
go(w, "WT_SAMPLERS_NOOK")
say(w, "turn sampler knob", "numbered shunt")
assert(not e.WT_PROVEN)
go(w, "WT_COUNTER_RELAY")
say(w, "take numbered shunt", "Taken")
go(w, "WT_SAMPLERS_NOOK")
say(w, "drop numbered shunt", "Dropped")
say(w, "turn black sampler knob", "numbered shunt")
say(w, "take numbered shunt", "Taken")
say(w, "turn sampler knob", "insulated needle")
assert(e.WT_PROVEN)
go(w, "WT_HAND_LATCH")
say(w, "pull gate latch", "latch resists")
go(w, "WT_SILL_CORRIDOR")
say(w, "turn wooden disk", "ISOLATE THE RETURN")
go(w, "WT_HAND_LATCH")
say(w, "pull gate latch", "duplicate feed")
assert(e.WT_RELEASED)
go(w, "WT_RETURN_VANE")
say(w, "turn return vane", "the old signal shelter")
assert(e.WT_DIVERTED)
go(w, "WT_ASSESSMENT_DESK")
say(w, "read training register", "embossed imprint sits empty")
go(w, "WT_WASHDOWN_RACK")
say(w, "take name patch", "Taken")
go(w, "WT_ASSESSMENT_DESK")
say(w, "read training register", "Elin Reed passed")
assert(e.WT_SIGNED)

local save = os.tmpname()
assert(e.SAVE(save))
w:command("west")
assert(e.RESTORE(save))
os.remove(save)
assert(e.WT_DIVERTED and e.WT_SIGNED and e.HERE == e.WT_ASSESSMENT_DESK)

go(w, "PUMP_ROOM")
say(w, "listen to tape", "Isolate circuit C")
w:command("east")
local ending = say(w, "use telephone", "A clear voice thanks you once")
assert(ending:find("Elin Reed's name", 1, true) and ending:find("CASE CLOSED", 1, true))
assert(w.finishes == 1 and not w:running())
print("The Water That Answers: evidence order, drop/recover, repeated operations, raw save and redirected warning ending pass")
