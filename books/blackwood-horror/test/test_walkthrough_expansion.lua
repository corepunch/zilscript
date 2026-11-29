local Walk = require("tests.story_walk")
local config = dofile("books/blackwood-horror/test/expansion_data.lua")
local main = "books.blackwood-horror.blackwood-horror"
local reset = "SANITARIUM_GATE"
local starts = { {"SANITARIUM_GATE","south","BH_TICKET_LODGE"}, {"STAFF_QUARTERS","up","BH_LAUNDRY_PORCH"}, {"OBSERVATION_DECK","up","BH_EXAMINATION_ANNEX"}, {"OVERGROWN_GARDEN","down","BH_SUNDIAL_WALK"} }
local opposite = {north="south",south="north",east="west",west="east",up="down",down="up",
                  ne="sw",sw="ne",nw="se",se="nw",["in"]="out",out="in"}
local function ordered_links(links)
  local dirs = {}
  for dir in pairs(links) do dirs[#dirs+1] = dir end
  table.sort(dirs)
  return ipairs(dirs)
end
local data, graph = {}, {}
for _, row in ipairs(config) do
  data[row[1]], graph[row[1]] = row, row.links
end
for _, start in ipairs(starts) do graph[start[1]] = {[start[2]]=start[3]} end

local function new()
  local w = Walk.new(main, 97)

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
    for _, direction in ordered_links(graph[origin] or {}) do
      local destination = graph[origin][direction]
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
  for _, dir in ordered_links(row.links) do
    local dest = row.links[dir]
    local card = apply_card(walk,dir)
    local move = walk:command(card)
    assert(walk.env.HERE == walk.env[dest],name .. " " .. dir .. ": " .. move)
    move = walk:command(opposite[dir])
    assert(walk.env.HERE == walk.env[code],dest .. " " .. opposite[dir] .. ": " .. move)
  end
end
assert(exercised == #config)
print(("blackwood-horror: %d new rooms reached, %d custom props played via companion and parser, every new exit backtracked"):format(#config,exercised))

-- Vale's public record needs documentary and physical corroboration.
local w = new()
local e = w.env
go(w, "BH_NIGHT_SHELTER")
say(w, "read wooden board", "two independent records")
assert(not e.BH_PUBLIC)
go(w, "BH_PRESS_ROOM")
say(w, "push narrow press", "the porter’s entry")
assert(not e.BH_COPY)
go(w, "BH_STABLE_STORE")
say(w, "take iron tag", "Taken")
go(w, "BH_PRESS_ROOM")
say(w, "push narrow press", "the porter’s entry")
go(w, "BH_PORTER_S_BOOTH")
say(w, "read dispatch", "a mile away by eleven")
go(w, "BH_PRESS_ROOM")
say(w, "push narrow press", "hold pending a second signature")
assert(e.BH_COPY)
say(w, "push narrow press", "already marked")
go(w, "BH_SEALED_RECORDS")
say(w, "search torn sleeve", "half an image")
go(w, "BH_NEGATIVE_STORE")
say(w, "open black drawer", "small frame")
go(w, "BH_SEALED_RECORDS")
say(w, "search torn sleeve", "belongs to the man")
assert(e.BH_CORROBORATED)
go(w, "BH_NIGHT_SHELTER")
say(w, "read wooden board", "where people will see it")
assert(e.BH_PUBLIC)
say(w, "read wooden board", "copy is lodged")
-- The report is safe; the tag doesn't displace the existing serum inventory.
say(w, "drop iron tag", "Dropped")
go(w, "SANITARIUM_GATE")
w:play(dofile("books/blackwood-horror/test/legacy_route.lua"))
assert(w.output:find("people besides you",1,true) and w.output:find("a copy outside Blackwood",1,true))
assert(w.finishes == 1 and e.GAME_WON)
print("Blackwood: independent sources, premature proof, public record, and legacy testimony conclusion pass together")
