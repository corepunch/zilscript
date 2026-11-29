-- Both streets lead to the same carrier. Keep the immediate action, the
-- disposition of the real strip, and the old case separate across restores.
local W = require("tests.story_walk")
local w = W.new("books.last-broadcast.last-broadcast", 97)
local e = w.env
local function verify(command, fragment)
  local out = w:command(command)
  assert(out:find(fragment, 1, true), command .. ": " .. out)
end
local function rejectText(command, fragment)
  local out = w:command(command)
  assert(not out:find(fragment, 1, true), command .. ": " .. out)
end
local function step(command, room)
  w:command(command)
  assert(e.HERE == e["LB_" .. room], command .. " failed to reach " .. room)
end
w:play({"n", "w", "w", "n"})
local paths = {
  {"w","FELT_LANE"}, {"w","EXCHANGE"}, {"w","PEEP_GRILLE"},
  {"n","SIDE_ENTRY"}, {"e","DRYING_GALLERY"}, {"s","EXCHANGE"},
  {"n","DRYING_GALLERY"}, {"w","SIDE_ENTRY"}, {"s","PEEP_GRILLE"},
  {"e","EXCHANGE"}, {"e","FELT_LANE"}, {"s","WASHER_STEPS"},
  {"w","BOILER_WALK"}, {"w","SLING_FLOOR"}, {"w","BOAT_ROOM"},
  {"e","SLING_FLOOR"}, {"u","LOFT_HATCH"}, {"n","ATTIC_TURN"},
  {"e","PARCEL_STORE"}, {"e","SIDE_ENTRY"}, {"w","PARCEL_STORE"},
  {"w","ATTIC_TURN"}, {"s","LOFT_HATCH"}, {"d","SLING_FLOOR"},
  {"e","BOILER_WALK"}, {"e","WASHER_STEPS"}, {"n","FELT_LANE"},
  {"w","EXCHANGE"},
}
local objects = {
  FELT_LANE = {{"examine tracks", "stocking feet"}, {"touch felt","worn thin"}},
  EXCHANGE = {{"read packing lesson", "Small embroidered hands"}, {"touch lesson", "ends of the thread"}},
  PEEP_GRILLE = {{"look through grille", "wool sits on the low shelf"}, {"pull grille", "bars are set in brick"}},
  SIDE_ENTRY = {{"examine door", "thumbprint"}, {"open door", "step west"}},
  DRYING_GALLERY = {{"look under saucers","three dried feet"},{"examine saucers","child's shirt"}},
  WASHER_STEPS = {{"examine wall","basket handles"},{"touch wall","down the far side"}},
  BOILER_WALK = {{"listen to basin","wooden spoon"},{"examine copper basin","two small rings"}},
  SLING_FLOOR = {{"examine stretcher","one good hand"},{"take stretcher","people can reach it"}},
  BOAT_ROOM = {{"examine len","second time round"},{"examine sling","wool parcel sliding out"}},
  LOFT_HATCH = {{"examine hatch","bright crescent"},{"close hatch","chimney"}},
  ATTIC_TURN = {{"read pencil marks","WITH SHOES"},{"touch marks","black dust"}},
  PARCEL_STORE = {{"examine shelf","height a child can reach"},{"search parcel","rests between the folds"}},
}
local visited = {}
for _, edge in ipairs(paths) do
  step(edge[1],edge[2])
  if not visited[edge[2]] then
    for _, probe in ipairs(objects[edge[2]]) do verify(probe[1],probe[2]) end
    visited[edge[2]] = true
  end
end
local n = 0
for _ in pairs(visited) do n = n + 1 end
assert(n == 12)
verify("ask bess about relief", "Nora can find it herself")
w:play({"w", "n", "w"})
verify("look", "a wool parcel")
verify("examine parcel", "open under a loose loop")
verify("take it", "Taken")
verify("look", "A clean square in the dust")
w:play({"close parcel", "put parcel on shelf"})
verify("look", "a wool parcel")
verify("examine parcel", "closed by its loop")
rejectText("look", "embroidered strip")
w:play({"open parcel", "take parcel", "take strip", "put strip in parcel"})
assert(e.INQ(e.LB_NAME_STRIP, e.LB_WOOL_PARCEL))
verify("search parcel","rests between the folds")
verify("read embroidered strip","NORA DUNN")
verify("close parcel","fold the warm edge inward")
verify("read embroidered strip","can't see")
w:play({"w", "s", "d", "w"})
verify("ask len about relief", "finish with Bess first")
local before, after = os.tmpname(), os.tmpname()
local ok, err = pcall(function()
  assert(e.SAVE(before))
  verify("put parcel in carrying sling", "Not a name on it")
  assert(e.INQ(e.LB_WOOL_PARCEL, e.LB_LOAD_SLING) and e.LB_RELIEF_SENT == 2)
  assert(e.SAVE(after))
  verify("take parcel from sling", "lifting knots hold")
  verify("open parcel", "lifting knots hold")
  verify("look", "a load lying ready")
  rejectText("look", "embroidered strip")
  w:play({"e","e","e","n","e","s"})
  verify("ask tomas about relief", "nothing more to send")
  assert(e.RESTORE(before))
  assert(e.HERE == e.LB_BOAT_ROOM and e.LB_BESS_PERMISSION)
  verify("look", "lies slack at Len's feet")
  assert(e.HELDQ(e.LB_WOOL_PARCEL) and e.INQ(e.LB_NAME_STRIP, e.LB_WOOL_PARCEL))
  assert(not e.FSETQ(e.LB_WOOL_PARCEL, e.OPENBIT) and e.LB_RELIEF_SENT == 0)
  verify("give parcel to len", "Not a name on it")
  assert(e.RESTORE(after))
  assert(e.HERE == e.LB_BOAT_ROOM and e.INQ(e.LB_WOOL_PARCEL, e.LB_LOAD_SLING))
  assert(e.INQ(e.LB_NAME_STRIP, e.LB_WOOL_PARCEL) and e.LB_RELIEF_SENT == 2)
  verify("look", "a load lying ready")
  rejectText("look", "embroidered strip")
  w:play({"e","e","e","n","w"})
  verify("ask bess about relief", "The Carters can unpick it themselves")
  assert(not (e.LB_CLOCK or e.LB_SOUND or e.LB_PROVENANCE or e.LB_TRACE or e.LB_WEAPON or
              e.LB_ROUTE or e.LB_MOTIVE or e.LB_RECONSTRUCTED or e.LB_WON))
end)
os.remove(before)
os.remove(after)
assert(ok, err)
print("Last Broadcast: 12 relief rooms in both directions, private parcel handover and both live saves")
