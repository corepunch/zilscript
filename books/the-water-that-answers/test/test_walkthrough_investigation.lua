local Walk = require("tests.story_walk")
local runtime = require("zilscript.runtime")
local Setup = require("zilscript.rpg_setup")
local name = "books.the-water-that-answers.the-water-that-answers"

local env = runtime.create_game_env()
assert(runtime.init(env, true))
env.require("zilscript")
assert(runtime.load_modules(env, {name}, {silent = true}))
local presets = Setup.profiles(env)
assert(#presets == 3 and presets[1].id == "doctor" and presets[2].id == "reporter" and presets[3].id == "mechanic")
assert(not env.RPG_STARTED and env.MOVES == 0)
assert(Setup.select(env, {id = "reporter", name = "Morgan Vale"}))
local fresh = runtime.create_game(env, true)
assert(fresh:start():find("At 02:13", 1, true) and env.HERE == env.PUMP_ROOM and env.MOVES == 0)
local identity = nil
env.SHEET_IDENTITY = function(n, p) identity = {n, p} end
env.SHEET_ROW = function() end
assert(env.RPG_EXPORT_SHEET() and identity[1] == "Morgan Vale" and identity[2] == "Reporter")

local function new()
  local w = Walk.new(name)
  assert(w.output:find("CHOOSE DOCTOR, CHOOSE REPORTER, or CHOOSE MECHANIC", 1, true), w.output)
  return w
end
local function card(w, command)
  for _, choice in ipairs(w.game:resume("choices").choices) do
    if choice.command == command then return choice.label end
  end
end
local function typed(w, command, expected)
  local output = w.game:resume(command)
  assert(type(output) == "string" and output:find(expected, 1, true), command .. ": " .. tostring(output))
  w:record(output)
  return output
end

for i,p in ipairs(presets) do
  local w = new()
  typed(w, "choose " .. p.id, "At 02:13")
  assert(w.env.MOVES == 0)
  w:play({{"examine tape", expect = "Isolate circuit C"},
    {"study recording", expect = ({"without breathing", "conversation that never took place", "telephone feed"})[i]},
    "east", {"use telephone", expect = "CASE CLOSED"}})
  assert(w.finishes == 1 and w.env.REPORT_DETAIL == i)
end

local w = new()
typed(w, "choose doctor", "At 02:13")
typed(w, "open cover", "Listen to the tape")
w:play({{"examine tape", expect = "Isolate circuit C"},
  {"search tape", expect = "without breathing"}})
assert(w.env.REPORT_DETAIL == 1)
typed(w, "search tape", "already taken")
w:play({{"listen to second track", expect = "don't say where you are"}})
typed(w, "listen to second track", "Nothing follows")
typed(w, "call Noor", "You need the station telephone")
w:play({"east", {"call Noor", expect = "stays on the line"}})
typed(w, "call telephone", "still on the line")
w:play({{"use telephone", expect = "CASE CLOSED"}})
assert(w.finishes == 1)

local cover = new()
typed(cover, "choose mechanic", "At 02:13")
cover:play({"examine tape", {"open relay cover", expect = "a splice"}})
assert(cover.env.REPORT_DETAIL == 4 and not cover.env.LOUD)
cover:play({"east", {"use telephone", expect = "photograph the splice"}})
assert(cover.finishes == 1)

local safe = new()
typed(safe, "choose reporter", "At 02:13")
safe:play({"east", {"use telephone", expect = "I need the work order"}, "west", "examine tape", "east", "call telephone", "west", "listen to second track", "east", {"use telephone", expect = "CASE CLOSED"}})
assert(safe.finishes == 1)

print("ok - preset roster, three investigation routes, cover alternative, safe recovery")
