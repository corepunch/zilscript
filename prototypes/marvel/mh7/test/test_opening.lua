local Walk = require("tests.story_walk")
local title = "prototypes.marvel.mh7.mh7"
local ending = "END OF PROTOTYPE: THE SERVICE CUT"

local function inRoom(w, name)
    assert(w.env.HERE == w.env[name], w.output)
end

-- Go out before investigating, try to take the buried item, then recover.
-- The case should not require telepathy, reading paperwork, or a die roll.
local physical = Walk.new(title):play({
    {"talk to Rick", expect="His bed's still made"},
    "east", {"look under bed", expect="an unopened mint"}, "west",
    "north", {"ask ranger about Iron Man", expect="soft from yesterday's rain"},
    "north", {"take cell", expect="can't see any"},
    {"examine mug", expect="dry ring"},
    "north", {"north", expect="examine the boot prints"},
    {"examine boot prints", expect="square heel strikes"},
    {"follow tracks", expect="check the disturbed ashes"},
})
inRoom(physical, "MH7_BEND")
assert(physical.finishes == 0 and not physical.env.MH7_FOUND_LEAD)
local point = os.tmpname()
assert(physical.env.SAVE(point))

physical:play({
    "south", {"search firepit", expect="power cell rolls out"},
    {"take power cell", expect="came from Rhodes's armor"},
    {"drop cell", expect="Dropped"},
})
assert(physical.env.MH7_CELL_SEEN and physical.env.INQ(physical.env.MH7_CELL, physical.env.HERE))
assert(physical.env.RESTORE(point))
os.remove(point)
inRoom(physical, "MH7_BEND")
assert(not physical.env.MH7_CELL_SEEN)
physical:play({
    "south", {"look under ash", expect="power cell rolls out"},
    {"search ashes", expect="remains where you uncovered"},
    {"examine battery", expect="charged and intact"},
    {"take power cell", expect="Taken"},
    {"take mug", expect="Taken"},
    {"look", expect="a pale ring"},
    "north", {"follow tracks", expect=ending},
})
assert(physical.finishes == 1 and physical.env.MH7_CELL_SEEN
    and not physical.env.MH7_TELEGRAM_READ and not physical:running())

-- A different evidentiary route works even without uncovering the power cell.
-- Test a plausible wrong item and a closed container before the record is read.
local paper = Walk.new(title):play({
    "north", {"read route ledger", expect="no matching sign-out"},
    "north", {"take mug", expect="Taken"},
    "east", {"read telegram", expect="can't see any"},
    {"search satchel", expect="open the satchel first"},
    {"search tent", expect="instructions might still be in the satchel"},
    {"open satchel", expect="reveals a folded telegram"},
    {"take telegram", expect="Taken"},
    "west", "south",
    {"show mug to ranger", expect="She doesn't take it"},
})
assert(not paper.env.MH7_TELEGRAM_READ and not paper.env.MH7_FOUND_LEAD)
paper:play({
    {"show telegram to ranger", expect="Wrong return address"},
    "north", "east", "northwest",
    {"north", expect="examine the boot prints"},
    {"examine prints", expect="run north"},
    {"north", expect=ending},
})
assert(paper.finishes == 1 and paper.env.MH7_FAKE_CONFIRMED
    and not paper.env.MH7_CELL_SEEN and not paper:running())
assert(paper.output:find("The return line is false", 1, true))

-- The paper isn't an arbitrary NPC gate. A player who reads the object and
-- compares its named route with the physical tracks may enter straight away.
local direct = Walk.new(title):play({
    "north", "north", "east", "open canvas satchel", {"read folded telegram", expect="service cut"},
    "northwest", {"examine heel prints", expect="square heel strikes"}, {"follow tracks", expect=ending},
})
assert(direct.finishes == 1 and direct.env.MH7_TELEGRAM_READ and not direct.env.MH7_FAKE_CONFIRMED)
assert(direct.output:find("The place named on the wire", 1, true))

print("MH7: six rooms, three proof paths, premature travel, wrong prop, closed container and save rollback")
