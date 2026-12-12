-- Limehouse uses the shared parser-derived reader choices, with no side-loaded
-- module. A number and a typed command should enter the same ordinary parser.
local function run(commands)
    local input = table.concat(commands, "\n")
    local cmd = "printf '%s\\n' '" .. input
        .. "' | lua5.4 main.lua --companion books.limehouse-killings.limehouse-killings 2>&1"
    local pipe = assert(io.popen(cmd, "r"))
    local output = pipe:read("a"):gsub("\27%[[%d;]*m", "")
    assert(pipe:close(), output)
    return output
end

local opening = run({})
assert(opening:find("Cold river fog threads the open iron gates", 1, true), opening)
assert(opening:find("Choose a number, or type any command", 1, true), opening)
local telegram = assert(opening:match("(%d+)%. Read the creased telegram"), opening)
local manor = assert(opening:match("(%d+)%. Walk to Ashworth Manor Entrance Hall"), opening)

local read = run({telegram})
assert(read:find("> read creased telegram", 1, true), read)
assert(read:find("Begin with what the locked room could not hide", 1, true), read)
local enter = run({manor})
assert(enter:find("> north", 1, true), enter)
assert(enter:find("A chandelier hangs over a faded rug", 1, true), enter)

local typed = run({"read telegram", "north", "east"})
assert(typed:find("Begin with what the locked room could not hide", 1, true), typed)
assert(typed:find("A chandelier hangs over a faded rug", 1, true), typed)
assert(typed:find("Coloured ribbons hang among the books", 1, true), typed)
print("ok - the Limehouse terminal reader executes numbered fallback actions and typed commands")
