-- A deterministic hostile reader session, not a winning walkthrough. Run
-- every book through its current choices, prior commands and parser typos.
local Walk = require("tests.story_walk")
local Story = require("zilscript.reader.Story")
local Parser = require("zilscript.parser")

local function checkDeclarations(story)
  local seen = {}
  for _, path in ipairs(story.sources) do
    for _, form in ipairs(assert(Parser.parse_file(path))) do
      local kind = form.name and form.name:upper()
      if kind == "ROOM" or kind == "OBJECT" then
        local id = assert(form[1].value):upper():gsub("%-", "_")
        local location = ("%s:%d"):format(path, getmetatable(form).source.line)
        assert(not seen[id], ("%s declares %s again (first at %s)"):format(location, id, seen[id] or ""))
        seen[id] = location
      end
    end
  end
end

local function checkScope(items, seen, context)
  assert(type(items) == "table", context .. ": scope query did not yield objects")
  for _, item in ipairs(items) do
    local id = item[9]
    assert(type(id) == "number", context .. ": scope item has no canonical identity")
    assert(not seen[id], ("%s: scope lists %s twice (#%d)"):format(context, item[1], id))
    seen[id] = true
    checkScope(item[3], seen, context)
  end
end

local function catalog()
  local pipe = assert(io.popen("find books books-de -mindepth 1 -maxdepth 1 -type d | LC_ALL=C sort"))
  local dirs = {}
  for dir in pipe:lines() do
    local name = dir:match("([^/]+)$")
    local manifest = io.open(dir .. "/game.json", "r")
    local entry = io.open(dir .. "/" .. name .. ".zil", "r")
    if manifest or entry then table.insert(dirs, dir) end
    if manifest then manifest:close() end
    if entry then entry:close() end
  end
  assert(pipe:close())
  return dirs
end

local function check(dir, seed)
  local story = Story.of(dir)
  local walk = Walk.new(story.module, seed)
  local env = walk.env
  local german = dir:match("^books%-de/")
  local look, inventory, wait = "look", "inventory", "wait"
  if german then look, inventory, wait = "schau", "inventar", "warte" end
  local state, recent, stale = seed, {}, nil
  local function pick(n)
    state = state * 48271 % 2147483647
    return state % n + 1
  end
  for turn = 1, 80 do
    if not walk:running() then return turn - 1 end
    local beforeRoom, beforeMoves, beforeRoll, beforeScore = env.HERE, env.MOVES, env.LAST_ROLL, env.SCORE
    local context = ("%s seed %d turn %d"):format(dir, seed, turn)
    checkScope(walk.game:resume("room-items"), {}, context .. " room")
    checkScope(walk.game:resume("inventory-items"), {}, context .. " inventory")
    local proposals = walk.game:resume("choices")
    assert(type(proposals) == "table", dir)
    assert(env.HERE == beforeRoom and env.MOVES == beforeMoves and env.LAST_ROLL == beforeRoll
      and env.SCORE == beforeScore,
      dir .. ": preview changed the story")
    local menu, seen = { look, inventory, wait }, {}
    for _, item in ipairs(proposals.choices or {}) do
      assert(type(item.command) == "string" and item.command:match("%S"), dir)
      if not seen[item.command] then table.insert(menu, item.command) end
      seen[item.command] = true
    end

    local command = menu[pick(#menu)]
    -- Prefer story actions over generic controls.
    if #menu > 3 and turn % 5 < 3 then command = menu[3 + pick(#menu - 3)] end
    if turn % 7 == 0 and stale then command = stale end
    if turn % 11 == 0 then command = "éж" .. tostring(seed) .. "☂" end
    if turn % 13 == 0 then command = look end
    if turn % 17 == 0 then command = wait end
    if turn % 4 == 0 then stale = command end

    table.insert(recent, command)
    if #recent > 10 then table.remove(recent, 1) end
    local ok, why = pcall(function()
      local output = walk.game:resume(command)
      assert(type(output) == "string" and output:match("%S"), "silent response")
      assert(utf8.len(output), "invalid UTF-8 in reader output")
      walk:record(output)
    end)
    assert(ok, ("%s seed %d turn %d [%s]: %s"):format(dir, seed, turn, table.concat(recent, " / "), tostring(why)))
  end
  return 80
end

local count, books, failures = 0, catalog(), {}
assert(#books > 0, "no books discovered")
for _, dir in ipairs(books) do
  local unique, declarationError = pcall(checkDeclarations, Story.of(dir))
  if not unique then table.insert(failures, tostring(declarationError)) end
  local played = 0
  for _, seed in ipairs({ 97, 421 }) do
    local ok, result = pcall(check, dir, seed)
    if ok then played = played + result
    else table.insert(failures, tostring(result)) end
  end
  print(dir .. ": " .. played .. " adversarial reader commands")
  count = count + played
end
if #failures > 0 then
  io.stderr:write(table.concat(failures, "\n") .. "\n")
  os.exit(1)
end
print(("ok - %d adversarial commands across %d story editions"):format(count, #books))
