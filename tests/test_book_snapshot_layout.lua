local Walk = require("tests.story_walk")
local meridian = "books.blackout-at-meridian.blackout-at-meridian"
local battleworld = "books.last-door-of-battleworld.last-door-of-battleworld"
local blackwood = "books.blackwood-horror.blackwood-horror"
local w = Walk.new(meridian)
local e = w.env
local path, old_path, pre_dungeon_path = os.tmpname(), os.tmpname(), os.tmpname()
local ok, failure = pcall(function()
	local room, layout = e.HERE, assert(e.SNAPSHOT_LAYOUT)
	assert(e.SAVE(path))
	-- Legacy raw snapshots have no layout tag. Rejection must be atomic.
	e.SNAPSHOT_LAYOUT = nil
	assert(e.SAVE(old_path))
	-- Merging partial declarations changes VM addresses. The previous tagged
	-- layout must also be rejected before any game state is replaced.
	e.SNAPSHOT_LAYOUT = "blackout-at-meridian:zork-1"
	assert(e.SAVE(pre_dungeon_path))
	e.SNAPSHOT_LAYOUT = layout
	w:play({"take rescue strap", "tie strap to rails", "rescue passengers", "east"})
	local current, moves = e.HERE, e.MOVES
	assert(current ~= room and e.SCORE == 5 and not e.RESTORE(old_path))
	assert(e.HERE == current and e.MOVES == moves and e.SCORE == 5 and e.SNAPSHOT_LAYOUT == layout)
	assert(not e.RESTORE(pre_dungeon_path))
	assert(e.HERE == current and e.MOVES == moves and e.SNAPSHOT_LAYOUT == layout)
	local other = Walk.new(battleworld)
	local otherRoom = other.env.HERE
	local otherLayout = other.env.SNAPSHOT_LAYOUT
	other.env.SNAPSHOT_LAYOUT = "last-door-of-battleworld:zork-1"
	assert(other.env.SAVE(pre_dungeon_path))
	other.env.SNAPSHOT_LAYOUT = otherLayout
	assert(not other.env.RESTORE(pre_dungeon_path))
	assert(other.env.HERE == otherRoom and other.env.SNAPSHOT_LAYOUT == otherLayout)
	assert(not other.env.RESTORE(path) and other.env.HERE == otherRoom)
	assert(e.RESTORE(path) and e.HERE == room and e.SCORE == 0 and not e.RESCUED)
	assert(w:command("look"):find("tram full of passengers", 1, true))
	local horror = Walk.new(blackwood).env
	local horrorRoom, horrorLayout = horror.HERE, assert(horror.SNAPSHOT_LAYOUT)
	horror.SNAPSHOT_LAYOUT = nil
	assert(horror.SAVE(old_path))
	horror.SNAPSHOT_LAYOUT = horrorLayout
	assert(not horror.RESTORE(old_path))
	assert(horror.HERE == horrorRoom and horror.SNAPSHOT_LAYOUT == horrorLayout)
	assert(horror.SAVE(path) and horror.RESTORE(path))
	-- The German grammar now has fewer actions and a different dictionary.
	local de = Walk.new("books-de.last-broadcast.last-broadcast").env
	local start, currentLayout = de.HERE, assert(de.SNAPSHOT_LAYOUT)
	de.SNAPSHOT_LAYOUT = "last-broadcast:de-conversation-7"
	assert(de.SAVE(old_path))
	de.SNAPSHOT_LAYOUT = currentLayout
	assert(not de.RESTORE(old_path))
	assert(de.HERE == start and de.SNAPSHOT_LAYOUT == currentLayout)
	assert(de.SAVE(path) and de.RESTORE(path))
end)
os.remove(path)
os.remove(old_path)
os.remove(pre_dungeon_path)
assert(ok, failure)
print("ok - raw snapshots restore the current layout and reject old/foreign layouts without mutating state")
