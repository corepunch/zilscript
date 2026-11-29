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
  if target:match("^core[.]") or target:match("^world[.]") or target:match("^rulesets[.]") or target:match("^books[.]") then
   dependency = (target:gsub("%.", "/")) .. ".zil"
  else
   assert(path:match("^books/"), path .. " has a local dependency " .. target)
   dependency = path:match("(.*/)") .. target .. ".zil"
  end
  local owner = path:match("^books/([^/]+)/")
  local other = dependency:match("^books/([^/]+)/")
  assert(not other or owner == other, path .. " imports another story: " .. dependency)
  assert(not dependency:match("^rulesets/") or dependency:match("^rulesets/classic/"),
   path .. " imports a separate rules system: " .. dependency)
  check(dependency, seen)
 end
end
local books = {}
local paths = assert(io.popen("find books -mindepth 2 -maxdepth 2 -type f -name game.json | sort", "r"))
for path in paths:lines() do
 local book = assert(path:match("books/([^/]+)/game.json"))
 local start = assert(read(path):match('"startFile"%s*:%s*"([^"]+)%.zil"'), path)
 local graph = {}
 check("books/" .. book .. "/" .. start .. ".zil", graph)
 assert(graph["rulesets/classic/init.zil"] and graph["world/base.zil"], book .. " must use the Zork base")
 books[#books + 1] = "books." .. book .. "." .. start
end
assert(paths:close())
assert(#books > 0, "no adventure packages found")

-- Core and the shared world name none of Zork I's rooms and objects and
-- test no ZORK-NUMBER: Zork I's special cases live in infocom/zork1. A name
-- Zork I shares with the world (GROUND, STAIRS) belongs to the world.
local world = {}
check("world/base.zil", world)
local defined = {}
for _, path in ipairs(world.order) do
 for name in read(path):gmatch("\n<[A-Z]+%s+([%w%-%?]+)") do defined[name] = true end
end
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
