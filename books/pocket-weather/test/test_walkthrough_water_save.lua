local w = require("tests.story_walk").new("books.pocket-weather.pocket-weather")
local e = w.env
local function sees(command, fragment)
    local text = w:command(command)
    assert(text:find(fragment, 1, true), text)
    return text
end

w:play({"north", "east", "down", "turn cracked saucer", "north", "up",
        "read white dipstick", "down", "south", "northwest", "east",
        "push carved divider", "west", "southeast", "east", "north", "west"})
sees("turn copper diverter", "on its way to the saucers")
assert(e.PW_TEST_WATER_ON_WAY and not e.PW_SAUCER_WATER)
local path = os.tmpname()
assert(e.SAVE(path))
assert(not w:command("up"):find("Plink", 1, true))
local waiting = w:command("wait")
assert(not waiting:find("Plink", 1, true) and not waiting:find("a very small voice", 1, true), waiting)
assert(not e.PW_TEST_WATER_ON_WAY and e.PW_SAUCER_WATER, "drop should arrive without an audience")
assert(e.RESTORE(path))
os.remove(path)
assert(e.PW_TEST_WATER_ON_WAY and not e.PW_SAUCER_WATER)
w:play({"east", "south"})
sees("west", "round as a glass button")
sees("search white bowl", "a wool scarf")
assert(not w:command("look"):find("Plink", 1, true), "landing must not repeat")
w:play({"east", "north", "west"})
sees("turn copper diverter", "sending another would spill the saucer")
assert(e.PW_SAUCER_WATER and not e.PW_TEST_WATER_ON_WAY)
print("ok - downstream test water resolves and persists offstage and after restoring a pending clock")
