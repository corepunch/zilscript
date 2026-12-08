local Walk = require("tests.story_walk")
local module = "books-de.house-of-the-ebb.house-of-the-ebb"

local walk = Walk.new(module, 71)
local env = walk.env
walk:play({ "Süden", "nimm den Korkschwimmer", "Osten", "senk die Eisenstange", "nimm den Korkschwimmer" })
assert(env.LOC(env.EBB_DRIFT_FLOAT) == env.WINNER, "Der Korkschwimmer lässt sich an der Stange bergen.")
walk:play({ "heb die Eisenstange", "Osten", "Süden", "leg den Korkschwimmer auf die Wachsbank" })
assert(not env.EBB_DRIFT_SWEEP_DOWN)
assert(env.LOC(env.EBB_DRIFT_FLOAT) == env.EBB_DRIFT_BENCH_FIX, "Die Wachsbank hält den Korkschwimmer.")
walk:play({ "nimm den Korkschwimmer", "Westen", "Westen", "Nordosten", "Norden", "zeige den Korkschwimmer zu Kit" })
assert(env.EBB_DRIFT_NAMED and env.LOC(env.EBB_DRIFT_FLOAT) == env.WINNER)

walk = Walk.new(module, 71)
env = walk.env
walk:play({ "Süden", "Norden" })
assert(env.EBB_DRIFT_PHASE == 1 and env.LOC(env.EBB_DRIFT_FLOAT) == env.EBB_DRIFT_TONGUE)
local save = os.tmpname()
local function waitOnCauseway()
	for _ = 1, 7 do walk:command("schau dich um") end
	assert(env.EBB_DRIFT_PHASE == 3 and env.LOC(env.EBB_DRIFT_FLOAT) == env.EBB_DRIFT_GRATE)
end
local ok, failure = pcall(function()
	assert(env.SAVE(save))
	waitOnCauseway()
	assert(env.RESTORE(save) and env.EBB_DRIFT_PHASE == 1)
	waitOnCauseway()
	walk:play({ "Süden", "Südwesten", "Osten", "untersuche den Fangrost", "nimm den Korkschwimmer" })
	assert(env.LOC(env.EBB_DRIFT_FLOAT) == env.WINNER, "Der Korkschwimmer bleibt nach dem Laden erreichbar.")
end)
os.remove(save)
assert(ok, failure)
print("Das Haus der Ebbe: zwei Bergungen des Korkschwimmers und Laden des Spielstands geprüft")
