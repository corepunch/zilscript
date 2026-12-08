-- Load test: German edition loads, starts, and responds to basic German commands.
local runtime = require("zilscript.runtime")

local name = "books-de.blackout-at-meridian.blackout-at-meridian"

local env = runtime.create_game_env()
assert(runtime.init(env, true))
env.require("zilscript")
assert(runtime.load_modules(env, {name}, {silent = true}), "Failed to load " .. name)

-- Startup test: banner and opening scene appear
local game = runtime.create_game(env, true)
local start = game:start()
assert(start:find("Meridian", 1, true) or start:find("Strom", 1, true) or
       start:find("Brücke", 1, true) or start:find("Blackout", 1, true),
       "Opening not found: " .. start:sub(1, 200))

-- German navigation works
local out1 = game:resume("schau")
assert(out1 and #out1 > 0, "No response to 'schau': " .. tostring(out1))
assert(not out1:find("Ich kenne dieses Wort", 1, true),
       "'schau' not recognised: " .. out1:sub(1, 200))

local out2 = game:resume("osten")
assert(out2 and #out2 > 0, "No response to 'osten': " .. tostring(out2))
assert(not out2:find("Ich kenne dieses Wort", 1, true),
       "'osten' not recognised: " .. out2:sub(1, 200))

-- German rescue verb works
local out3 = game:resume("rette passagiere")
assert(out3 and #out3 > 0, "No response to 'rette passagiere': " .. tostring(out3))
assert(not out3:find("Ich kenne dieses Wort", 1, true),
       "'rette' not recognised: " .. out3:sub(1, 200))

print("ok - Stromausfall in Meridian: Ladetest bestanden")
