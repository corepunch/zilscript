-- Story and companion regressions.
local runtime = require("zilscript.runtime")
local env = runtime.create_game_env()
assert(runtime.init(env, true))
env.require("zilscript")
assert(runtime.load_modules(env, { "books-de.bell-grew-leaves.bell-grew-leaves" }, { silent = true }))

local game = runtime.create_game(env, true)
local finished, executed = 0, 0
local finish = env.FINISH
env.FINISH = function(...)
  finished = finished + 1
  return finish(...)
end
game:start()
local initial, snapshot = os.tmpname(), os.tmpname()
assert(env.SAVE(initial))
local function query()
  local offer = env.COMPANION_QUERY()
  assert(offer.ok, tostring(offer.error))
  assert(#offer.choices >= 2, "no useful choices in " .. tostring(env.HERE))
  return offer.choices
end
local function choose(number)
  local card = assert(query()[number], "number not offered")
  local selected = env.COMPANION_SELECT(card.id)
  assert(selected.ok, card.id .. ": " .. tostring(selected.error))
  local reply = game:resume(selected.command)
  assert(type(reply) == "string" and reply:match("%S"), card.id .. " printed nothing")
  local lower = reply
  for _, failure in ipairs({ "Ich kenne dieses Wort", "Hier kannst du nichts", "Was möchtest du", "nicht sehen" }) do
    assert(not lower:find(failure), card.id .. " failed: " .. reply)
  end
  executed = executed + 1
  return reply
end
local function probe()
  assert(env.SAVE(snapshot))
  local choices = query()
  for i, card in ipairs(choices) do
    assert(card.id:sub(1, 9) ~= "fallback.", card.id)
    assert(query()[i].id == card.id, "query changed choice order")
    if card.id ~= "court.ring" then
      choose(i)
    else
      -- Endings enter a different READ loop and are tested by the actual route.
      -- A possible early ring can still be tested safely when not ready.
      local status = env.LOC(env.WICK) == env.BELL and env.WET_WICK and env.FSETQ(env.SHUTTER, env.OPENBIT)
      if not status then choose(i) end
    end
    assert(env.RESTORE(snapshot))
  end
end
for _, commands in ipairs({
  { "norden" },
  { "osten", "nimm docht", "lege docht ab" },
  { "osten", "nimm docht", "westen", "lege docht in glocke" },
  { "norden", "osten", "öffne laden", "westen", "drehe hahn", "süden" },
}) do
  assert(env.RESTORE(initial))
  for _, command in ipairs(commands) do game:resume(command) end
  probe()
end
assert(env.RESTORE(initial))

local route = { "court.ring", "court.store", "store.tile", "wick.take", "store.court", "court.spring", "spring.spout", "spring.fill", "spring.soak", "spring.landing", "landing.open", "landing.close", "landing.open", "landing.spring", "spring.court", "court.fit", "court.ring" }

local numbers = {}
for step, entry in ipairs(route) do
  probe()
  local number
  for i, card in ipairs(query()) do
    if card.id == entry then number = i break end
  end
  assert(number, "step " .. step .. " missing authored choice " .. entry)
  local displayed = {}
  for _, group in ipairs({ "scene", "move" }) do
    for _, card in ipairs(query()) do
      if (card.group or "scene") == group then table.insert(displayed, card.id) end
    end
  end
  for i, id in ipairs(displayed) do if id == entry then table.insert(numbers, i) break end end
  local reply = choose(number)
  if step == #route then assert(reply:find("DREI BLÄTTER FÜR JA", 1, true), reply) end
end
assert(finished == 1, "expected exactly one FINISH")
game:resume("quit")
assert(not game:is_running(), "quit should leave FINISH")
local input = os.tmpname()
local handle = assert(io.open(input, "w"))
handle:write(table.concat(numbers, "\n"), "\n")
handle:close()
local pipe = assert(io.popen("lua5.4 main.lua --companion books-de.bell-grew-leaves.bell-grew-leaves < " .. input .. " 2>&1", "r"))
local transcript = pipe:read("a")
assert(pipe:close(), transcript)
os.remove(input)
assert(transcript:find("DREI BLÄTTER FÜR JA", 1, true), transcript)
os.remove(initial)
os.remove(snapshot)
print("ok - bell-grew-leaves: " .. #route .. " numbered choices to DREI BLÄTTER FÜR JA; " .. executed .. " authored actions checked")
