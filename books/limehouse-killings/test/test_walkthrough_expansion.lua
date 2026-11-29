local Walk = require("tests.story_walk")
local config = dofile("books/limehouse-killings/test/expansion_data.lua")
local main = "books.limehouse-killings.limehouse-killings"
local reset = "ASHWORTH_MANOR_GATE"
local starts = { {"ASHWORTH_MANOR_GATE","south","LH_FOG_LANDING"}, {"GARDEN","down","LH_LOWER_WALL"}, {"PANTRY","up","LH_WOMEN_S_LANDING"} }
local opposite = {north="south",south="north",east="west",west="east",up="down",down="up",
                  ne="sw",sw="ne",nw="se",se="nw",["in"]="out",out="in"}
local data, graph = {}, {}
for _, row in ipairs(config) do
  data[row[1]], graph[row[1]] = row, row.links
end
for _, start in ipairs(starts) do graph[start[1]] = {[start[2]]=start[3]} end

local function new()
  local w = Walk.new(main, 97)
  w.env.require("books.limehouse-killings.companion")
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
  assert(look:find("Paths:",1,true),code .. " exits aren't described")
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
print(("limehouse-killings: %d new rooms reached, %d custom props played via companion and parser, every new exit backtracked"):format(#config,exercised))

local w = new()
local e = w.env
go(w, "LH_STRAND_OFFICE")
say(w, "read receipt binder", "landing")
go(w, "LH_MOORING_QUAY")
say(w, "read ferry sheet", "after nine")
go(w, "LH_STRAND_OFFICE")
say(w, "read receipt binder", "return half")
go(w, "LH_TICKET_BENCH")
say(w, "take ferry ticket", "take the")
go(w, "LH_STRAND_OFFICE")
say(w, "read receipt binder", "counterfoil exactly")
assert(e.LH_FERRY_PROVED)
say(w, "read receipt binder", "in your notes")
w:command("drop ferry ticket")

go(w, "LH_BOND_CELL")
say(w, "read chemist ledger", "printed instructions")
go(w, "LH_COLE_S_OFFICE")
say(w, "take order stub", "take the")
go(w, "LH_DOSAGE_ROOM")
say(w, "read fact sheet", "harmless tonic")
go(w, "LH_BOND_CELL")
say(w, "read chemist ledger", "doctor himself")
assert(e.LH_DRUG_PROVED)
w:command("drop order stub")

go(w, "LH_DEBT_CLERK")
say(w, "read debt schedule", "without a certified comparison")
go(w, "LH_PLANS_WELL")
say(w, "turn plan cylinder", "survey copy")
go(w, "LH_COPY_LEDGER_ROOM")
say(w, "take survey copy", "take the")
go(w, "LH_PLANS_WELL")
say(w, "turn plan cylinder", "an architect certified")
go(w, "LH_DEBT_CLERK")
say(w, "read debt schedule", "doctor would lose his house")
assert(e.LH_STAIR_PROVED and e.LH_DEBT_TRACED)
w:command("drop survey copy")

go(w, "LH_DELIVERY_STAIR")
say(w, "open witness box", "intact statement")
go(w, "LH_COMMON_TABLE")
say(w, "take sealed statement", "take the")
go(w, "LH_DELIVERY_STAIR")
say(w, "open witness box", "signed line stays intact")
assert(e.LH_WITNESS_LOGGED)
w:command("drop sealed statement")

go(w, "ASHWORTH_MANOR_GATE")
w:play({
 "north", "west", "ask lady ashworth about alibi", "east", "down", "west", "south",
 "ask hudson about alibi", "ask hudson about key", "north", "east", "up",
 "east", "read ledger", "ask moriarty about poison", "west", "open study door",
 "north", "examine desk", "read unsent letter", "read poison bottle", "south",
 "east", "push red book", "push yellow book", "push green book", "push blue book",
 "west", "down", "west", "north", "examine labels", "south", "east", "up",
 "show poison bottle to lestrade", "show unsent letter to lestrade", "north",
 "examine fireplace", "align box to moriarty", "read bank statement", "south",
 "show bank statement to lestrade",
})
local verdict = say(w, "accuse moriarty with unsent letter", "THE LIMEHOUSE KILLINGS -- SOLVED")
for _,copy in ipairs({"altered ferry ticket","chemist's duplicate order","go to the rate clerk together",
                      "person who waited in the rain"}) do assert(verdict:find(copy,1,true),verdict) end
assert(w.finishes == 1 and e.GAME_WON)
print("Limehouse: four optional evidence trails reject premature readings and strengthen the real arrest ending")
