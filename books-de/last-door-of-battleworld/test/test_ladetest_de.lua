-- Load test: German edition loads, starts, and responds to basic German commands.
local runtime = require("zilscript.runtime")

local name = "books-de.last-door-of-battleworld.last-door-of-battleworld"

local env = runtime.create_game_env()
assert(runtime.init(env, true))
env.require("zilscript")
assert(runtime.load_modules(env, {name}, {silent = true}), "Failed to load " .. name)

-- Startup test: banner appears and character selection prompt is in German
local game = runtime.create_game(env, true)
local start = game:start()
assert(start:find("Kampfwelt", 1, true) or start:find("Battleworld", 1, true),
       "Title not found: " .. start:sub(1, 200))
assert(start:find("Spider", 1, true) or start:find("WÄHLE", 1, true) or
       start:find("wähle", 1, true) or start:find("Iron Man", 1, true),
       "Hero selection prompt not found: " .. start:sub(1, 300))

-- German verb WÄHLE works for character selection
local out1 = game:resume("wähle spider-man")
assert(out1 and #out1 > 0, "No response to 'wähle spider-man': " .. tostring(out1))
assert(not out1:find("Ich kenne dieses Wort", 1, true),
       "'wähle' not recognised: " .. out1:sub(1, 200))

-- German room names appear
local out2 = game:resume("schau")
assert(out2 and #out2 > 0, "No response to 'schau': " .. tostring(out2))

-- German navigation works: north from landing
local out3 = game:resume("norden")
assert(out3 and #out3 > 0, "No response to 'norden': " .. tostring(out3))
assert(not out3:find("Ich kenne dieses Wort", 1, true),
       "'norden' not recognised: " .. out3:sub(1, 200))

print("ok - Die letzte Tür von Kampfwelt: Ladetest bestanden")

-- A recognised direction can still be missing from the game's direction table.
local walk = require("tests.story_walk").new(name)
walk:command("wähle spider-man")
local startRoom = walk.env.HERE
walk:command("norden")
local ridge = walk.env.HERE
assert(ridge ~= startRoom)
walk:command("osten")
assert(walk.env.HERE == ridge)
walk:command("süden")
assert(walk.env.HERE == startRoom, "the way back from the ridge must parse")
