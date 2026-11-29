local Walk = require("tests.story_walk")
local meridian = "books.blackout-at-meridian.blackout-at-meridian"
local battleworld = "books.last-door-of-battleworld.last-door-of-battleworld"
local w = Walk.new(meridian)
local e = w.env
local path, old_path = os.tmpname(), os.tmpname()
local ok, failure = pcall(function()
	w:play({"choose bulwark", "north"})
	local room, layout = e.HERE, assert(e.SNAPSHOT_LAYOUT)
	assert(e.SAVE(path))
	-- Legacy raw snapshots have no layout tag. Rejection must be atomic.
	e.SNAPSHOT_LAYOUT = nil
	assert(e.SAVE(old_path))
	e.SNAPSHOT_LAYOUT = layout
	w:command("south")
	local current, moves = e.HERE, e.MOVES
	assert(current ~= room and not e.RESTORE(old_path))
	assert(e.HERE == current and e.MOVES == moves and e.SNAPSHOT_LAYOUT == layout)
	local other = Walk.new(battleworld)
	local otherRoom = other.env.HERE
	assert(not other.env.RESTORE(path) and other.env.HERE == otherRoom)
	assert(e.RESTORE(path) and e.HERE == room and e.RPG_PRESET_INDEX == 1)
	assert(w:command("look"):find("carriage", 1, true))
end)
os.remove(path)
os.remove(old_path)
assert(ok, failure)
print("ok - raw snapshots restore the current layout and reject old/foreign layouts without mutating state")
