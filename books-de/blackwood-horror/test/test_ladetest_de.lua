-- Load test: German edition loads, starts, and responds to basic German commands.
local runtime = require("zilscript.runtime")

local name = "books-de.blackwood-horror.blackwood-horror"

local env = runtime.create_game_env()
assert(runtime.init(env, true))
env.require("zilscript")
assert(runtime.load_modules(env, {name}, {silent = true}), "Failed to load " .. name)

local game = runtime.create_game(env, true)
local start = game:start()
assert(start:find("Sanatorium", 1, true), "Title not found: " .. start:sub(1, 200))
assert(start:find("Tor des Sanatoriums", 1, true) or start:find("Blackwood", 1, true),
       "German opening not found: " .. start:sub(1, 300))

-- German navigation verb
local out1 = game:resume("norden")
assert(out1 and #out1 > 0, "No response to 'norden': " .. tostring(out1))
assert(not out1:find("Ich kenne dieses Wort", 1, true), "'norden' not recognised: " .. out1:sub(1, 200))

print("ok - Sanatorium (Blackwood Horror): Ladetest bestanden")
