local Parser = require("zilscript.parser")
-- Verify the reusable import graph does not refer to an Infocom game directory.
local function read(path)
 local f = assert(io.open(path, "rb")); local s = f:read("*a"); f:close(); return s
end
local function check(path, seen)
 seen = seen or {}
 seen.order = seen.order or {}
 if seen[path] then return end
 seen[path] = true
 table.insert(seen.order, path)
 for target in read(path):gmatch('<INSERT%-FILE%s+"([^"]+)"') do
  assert(not target:lower():match("infocom[./]"), path .. " depends on " .. target)
  local dependency
  if target:match("^zork[.]") or target:match("^books[.]") then
   dependency = (target:gsub("%.", "/")) .. ".zil"
  else
   assert(path:match("^books/"), path .. " has a local dependency " .. target)
   dependency = path:match("(.*/)") .. target .. ".zil"
  end
  local owner = path:match("^books/([^/]+)/")
  local other = dependency:match("^books/([^/]+)/")
  assert(not other or owner == other, path .. " imports another story: " .. dependency)
  check(dependency, seen)
 end
end
local zork_files = {
 "main", "clock", "parser", "syntax", "macros", "objects", "movement",
 "verbs", "globals", "helpers", "extra-syntax", "extra-verbs", "scenery",
}
local function check_zork_imports(entry)
 local index = 0
 for target in read(entry):gmatch('<INSERT%-FILE%s+"([^"]+)"') do
  if target:match("^zork[.]") then
   index = index + 1
   assert(target == "zork." .. (zork_files[index] or ""), entry .. ": unexpected Zork import " .. target)
  else
   assert(index == #zork_files, entry .. ": book content loads before the Zork files")
  end
 end
 assert(index == #zork_files, entry .. ": missing direct Zork imports")
end

local books = {}
local paths = assert(io.popen("find books -mindepth 2 -maxdepth 2 -type f -name game.json | sort", "r"))
for path in paths:lines() do
 local book = assert(path:match("books/([^/]+)/game.json"))
 local start = assert(read(path):match('"startFile"%s*:%s*"([^"]+)%.zil"'), path)
 local graph = {}
 local entry = "books/" .. book .. "/" .. start .. ".zil"
 check_zork_imports(entry)
 check(entry, graph)
 local dungeon = "books/" .. book .. "/dungeon.zil"
 assert(graph[dungeon], entry .. " does not load its dungeon.zil")
 for _, source in ipairs(graph.order) do
  if source:match("^books/") and source ~= dungeon then
   for _, form in ipairs(Parser.parse(read(source), source)) do
    local name = form[1] and form[1].value
    -- Limehouse uses these invisible global parser tokens for quoted input;
    -- they are not part of the map and moving them changes saved VM addresses.
    local quote_token = source == "books/limehouse-killings/actions.zil" and
        (name == "INTQUOTE" or name == "QUOTE")
    assert(quote_token or (form.name ~= "ROOM" and form.name ~= "OBJECT"),
           source .. ": move " .. tostring(name) .. " to dungeon.zil")
   end
  end
 end
 books[#books + 1] = "books." .. book .. "." .. start
end
assert(paths:close())
assert(#books > 0, "no adventure packages found")

-- The common room, object and parser routines must not depend on Zork I's
-- map or objects. The stock puzzle verb library has legacy Zork I fallbacks;
-- this check covers the same generic routines as before moving the files.
local world = {}
for _, name in ipairs({"main", "clock", "parser", "syntax", "macros",
                       "objects", "movement", "verbs", "globals"}) do
 check("zork/" .. name .. ".zil", world)
end
local defined = {}
for _, path in ipairs(world.order) do
 for name in read(path):gmatch("\n<[A-Z]+%s+([%w%-%?]+)") do defined[name] = true end
end
check_zork_imports("infocom/zork1/zork1.zil")
local zork1 = {}
for _, kind in ipairs({"OBJECT", "ROOM"}) do
 for name in read("infocom/zork1/dungeon.zil"):gmatch("\n<" .. kind .. "%s+([%w%-%?]+)") do
  if not defined[name] then zork1[name] = true end
 end
end

assert(zork1["WEST-OF-HOUSE"] and zork1.TREE and zork1["GLOBAL-WATER"] and not zork1.GROUND, "the Zork I name list reads dungeon.zil")
for _, path in ipairs(world.order) do
 local text = read(path)
 assert(not text:find("ZORK-NUMBER", 1, true), path .. " tests ZORK-NUMBER")
 for name in text:gmatch(",([%w%-%?]+)") do
  assert(not zork1[name], path .. " names the Zork I object " .. name)
 end
end


-- Exercise a real compiler load and the new package graph without historical sources.
local runtime = require("zilscript.runtime")
local originalOpen = io.open
io.open = function(path, ...)
 if type(path) == "string" and path:find("infocom/",1,true) then error("unexpected historical dependency: " .. path) end
 return originalOpen(path,...)
end
local ok,err=pcall(function()
 for _, module in ipairs(books) do
  local env = runtime.create_game_env()
  assert(runtime.init(env, true))
  env.require("zilscript")
  assert(runtime.load_modules(env, {module}, {silent=true}), module)
  local game = runtime.create_game(env, true)
  local opening = game:start()
  assert(type(opening) == "string" and opening:match("%S"), module .. " has an empty opening")
  assert(game:is_running(), module .. " stopped during startup")
 end
end)
io.open=originalOpen
assert(ok,err)
print("ok - " .. #books .. " independent book packages on the same Zork base")
