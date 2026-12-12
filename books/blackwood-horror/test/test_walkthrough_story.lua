-- Story and companion regressions.
package.path = "./?.lua;./?/init.lua;" .. package.path
local Walk = require("tests.story_walk")
local walk = Walk.new("books.blackwood-horror.blackwood-horror", 97)
local env = walk.env

local route = dofile("books/blackwood-horror/test/walkthrough_route.lua")

local visited = { [env.HERE] = true }
for _, step in ipairs(route) do
	walk:play({ step })
	visited[env.HERE] = true
end
local rooms = 0
for _ in pairs(visited) do rooms = rooms + 1 end
assert(rooms == 23, "walkthrough visited " .. rooms .. " retained story rooms")

assert(walk.finishes == 1, "the ending calls FINISH exactly once")
assert(env.GAME_WON, "GAME-WON is set")
assert(env.PATIENT_STATE == 3, "Patient 189 is liberated")
assert(env.PATIENT_LORE > 4, "the route gathers enough lore for the full ending")
assert(not walk:running(), "the story is over")
local chapelEnding = assert(walk.output:find("You're free", 1, true), "the chapel resolution is printed")
local resolution = assert(walk.output:find("pain they cut away", 1, true), "the full recognition resolution is printed")
assert(resolution < chapelEnding, "the patient recognition resolves before the final release")
assert(not walk.output:find("RESTART", 1, true), "the ending does not address a typing player")
print(string.format("ok - Sanitarium visits %d rooms and reaches the full-recognition ending in %d commands", rooms, walk.steps))
