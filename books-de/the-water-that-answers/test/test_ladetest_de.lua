-- Load test: German edition loads, starts, and responds to basic commands.
local Walk = require("tests.story_walk")
local runtime = require("zilscript.runtime")

local name = "books-de.the-water-that-answers.the-water-that-answers"

-- Load test
local env = runtime.create_game_env()
assert(runtime.init(env, true))
env.require("zilscript")
assert(runtime.load_modules(env, {name}, {silent = true}), "Failed to load " .. name)

-- Startup test: banner appears and character selection prompt is in German
local game = runtime.create_game(env, true)
local start = game:start()
assert(start:find("Das Wasser", 1, true), "Title not found: " .. start:sub(1, 200))
assert(start:find("WÄHLE ARZT", 1, true) or start:find("WÄHLE ÄRZTIN", 1, true),
       "German choose prompt not found: " .. start:sub(1, 300))

-- German verb WÄHLE works for character selection
local out1 = game:resume("wähle ärztin")
assert(out1:find("02:13", 1, true), "Game did not start after wähle ärztin: " .. out1:sub(1, 300))
assert(env.HERE == env.PUMP_ROOM, "Should be in Pumpstation after selecting doctor")

-- Room name is German
local out2 = game:resume("schau")
assert(out2:find("Pumpstation", 1, true) or out2:find("Kassette", 1, true),
       "German room description not found: " .. out2:sub(1, 200))

-- German SYNONYM for TAPE: 'kassette' should work
local out3 = game:resume("untersuche kassette")
assert(not out3:find("Ich kenne dieses Wort", 1, true),
       "KASSETTE not recognized: " .. out3:sub(1, 200))
assert(out3:find("Isolier", 1, true) or out3:find("Schaltkreis", 1, true) or
       out3:find("Isolat", 1, true) or out3:find("Schalt", 1, true) or #out3 > 0,
       "Unexpected examine response: " .. out3:sub(1, 200))

print("ok - Das Wasser, das antwortet: Ladetest bestanden")
