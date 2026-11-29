-- Play the expanded map through the real parser. Traverse each navigable
-- exit and verify its reverse; probe both authored verbs in every new room.
local W = require("tests.story_walk")
local w = W.new("books.silent-vector.silent-vector")
local env = w.env
local rooms = {
  ["VX_LATTICE"] = {"examine joint card", "It records the change from warm cabin to cold radiation shield over the last twenty hours.", "read joint card", "Four people made five separate heat impressions in the central ring. One moved whenever Senn did, but only after the clocks were corrected.", {{"sw", "ne", "HUB"}, {"east", "west", "VX_CERAM"}, {"south", "north", "VX_MASK"}}},
  ["VX_CERAM"] = {"examine ceramic sample", "This was cut from the wall facing the receiving antenna. Its rough face is meant to trap telltale dust.", "touch ceramic sample", "It warms under your finger and holds the mark for three heartbeats. No such print was found on the sample from the nursery.", {{"west", "east", "VX_LATTICE"}, {"north", "south", "VX_SPOOLTURN"}}},
  ["VX_SPOOLTURN"] = {"examine adjusting fork", "The fork transmits a turn without producing any electrical signal. It was used on archive casings.", "turn adjusting fork", "A red tab moves up without a click. The mechanical indicator can be read without ever waking the electronics.", {{"south", "north", "VX_CERAM"}, {"west", "east", "VX_STENCIL"}, {"north", "south", "VX_ROOTS"}}},
  ["VX_STENCIL"] = {"examine audit stencil", "It draws the contour of a hand tool with a knurled grip. It has someone else's inventory underneath.", "rub audit stencil", "The lower mark becomes clear: the old cutter was replaced with insulated ceramic before Ivo's first chance to enter the relay.", {{"east", "west", "VX_SPOOLTURN"}, {"west", "east", "VX_MASK"}, {"south", "north", "VX_CRESS"}}},
  ["VX_MASK"] = {"examine orange sleeve", "The fibre is not torn or scorched. The cuff was rolled up to keep it from fouling a nearby switch.", "search orange sleeve", "A work tag has been stitched under both folds. Copper contact live; isolate from the return side, not the doctor's side.", {{"east", "west", "VX_STENCIL"}, {"south", "north", "VX_SURVEYOR"}, {"north", "south", "VX_LATTICE"}}},
  ["VX_SURVEYOR"] = {"examine balance weight", "Four little weights were used to keep the yard level. A fifth would have to ride most of its weight elsewhere.", "push balance weight", "The beam stays level with the weight held against its stop. The body readings elsewhere did not omit the heaviest possible extra passenger.", {{"north", "south", "VX_MASK"}, {"west", "east", "VX_CLIPJOINT"}}},
  ["VX_CLIPJOINT"] = {"examine insulating clip", "The jaw is made to hold a forked wire away from any surface that could pick up a signal.", "open insulating clip", "A single old copper strand lies stuck to the underside. A room can be read electronically by a circuit that never meant to live there.", {{"east", "west", "VX_SURVEYOR"}, {"north", "south", "VX_TRIM"}, {"west", "east", "VX_ANTER"}}},
  ["VX_TRIM"] = {"examine motion pointer", "The strip measures structure-borne movement from the outer station, not any voice carried by a receiver.", "read motion pointer", "One pulse held a bolt in motion long past the end of the recorded incident. The machinery preserved events while memory joined them into a story.", {{"south", "north", "VX_CLIPJOINT"}, {"north", "south", "VX_WRITING"}}},
  ["VX_ROOTS"] = {"examine root tray", "The root hairs are real, uncharacteristically pale because the lamps have been dimmed to save power.", "touch root tray", "The steady touch goes on feeling cold even when you remember a hand growing warm. At least one kind of evidence can be repeated.", {{"north", "south", "GALLEY"}, {"west", "east", "VX_CRESS"}, {"south", "north", "VX_SPOOLTURN"}}},
  ["VX_CRESS"] = {"examine crop card", "Each experiment counts both seed and dishes. Nobody is named in the measured sequence.", "read crop card", "The same first leaf was remembered by two people; one had not arrived yet. Only the little card can place it in the seed order.", {{"east", "west", "VX_ROOTS"}, {"south", "north", "VX_SLEEVE"}, {"north", "south", "VX_STENCIL"}}},
  ["VX_SLEEVE"] = {"examine graft sleeve", "The roots and the flowering branch are not the same variety. Both keep their living edge after they are joined.", "rub graft sleeve", "The scar under your thumb is irregular and hard. Nothing about why the flowers were chosen can be learned by reconstructing the scar.", {{"north", "south", "VX_CRESS"}, {"east", "west", "VX_MIST"}}},
  ["VX_MIST"] = {"examine mist dial", "The visible shutter admits or excludes mist from the plant case. This circuit is not connected to the speakers.", "turn mist dial", false, {{"west", "east", "VX_SLEEVE"}, {"south", "north", "VX_FOODTAG"}, {"east", "west", "VX_SOIL"}}},
  ["VX_FOODTAG"] = {"examine seed seal", "The seal carries two separate lots, an old cold one and a warmed replacement.", "look behind seed seal", "Beneath the flap is a note from Mara: keep the cold stock until it has been observed twice, not until it matches a report.", {{"north", "south", "VX_MIST"}, {"east", "west", "VX_TRAY"}}},
  ["VX_TRAY"] = {"examine rice tin", "It is empty but not clean. A single translucent grain stays at the bottom after three rinses.", "open rice tin", "Inside the lid someone has cut four shallow initials. A fifth stroke was started and stopped before you can tell whose it was.", {{"west", "east", "VX_FOODTAG"}, {"north", "south", "VX_SOIL"}, {"east", "west", "VX_OBS"}}},
  ["VX_SOIL"] = {"examine float stem", "It can be moved by hand without opening a valve. The jar beside it shows the actual water, taking no account of the indicated level.", "push float stem", "The stem rises as the water falls. Somebody put its flag on the wrong way round. You would not accuse the plant drain of changing its story.", {{"south", "north", "VX_TRAY"}, {"east", "west", "VX_PERCH"}, {"west", "east", "VX_MIST"}}},
  ["VX_PERCH"] = {"examine little brush", "The brush was made for hand pollination. It has lost exactly enough bristles to stop reaching the inner flowers.", "touch little brush", "It bends against your glove in about the same way a finger would bend. You don't have to think it is alive to handle it carefully.", {{"west", "east", "VX_SOIL"}, {"east", "west", "VX_SOUND"}, {"north", "south", "VX_BED"}}},
  ["VX_ANTER"] = {"examine lint pad", "It tests airflow without touching the intake. The grey on it is dust from the living side, not particulate from the receiver.", "search lint pad", "The bottom edge has no lint at all. There was a dry check when only the ducts outside this room were cold.", {{"south", "north", "SERVICE"}, {"north", "south", "VX_SOUND"}, {"east", "west", "VX_CLIPJOINT"}, {"west", "east", "VX_BASTION"}}},
  ["VX_SOUND"] = {"examine unpowered vane", "The vane has no power and cannot have spun since the fan was switched out. Its own movement doesn't explain the sound passing it.", "listen to unpowered vane", "A burr comes through each time the coolant motor starts. Air moving between rooms isn't the same as a conversation.", {{"south", "north", "VX_ANTER"}, {"east", "west", "VX_BASTION"}, {"west", "east", "VX_PERCH"}}},
  ["VX_BASTION"] = {"examine umbilical nozzle", "Each suit nozzle closes its own seal when disconnected. The metal sleeve carries the date of the last integrity check.", "pull umbilical nozzle", "You release the latch just as far as the safety stop. It closes without a hiss, which is why the recorded voice can't be the room pressure failing.", {{"west", "east", "VX_SOUND"}, {"north", "south", "VX_CASE"}, {"east", "west", "VX_ANTER"}}},
  ["VX_CASE"] = {"examine reference gasket", "The exposed edge has no trough or tear. The lab uses this to distinguish actual compression from an alarm's abstract reading.", "touch reference gasket", "A soft ring rolls under your thumb and comes back. The actual station seal recovered like this during the incident.", {{"south", "north", "VX_BASTION"}, {"west", "east", "VX_COUNTER"}, {"east", "west", "VX_VALVE"}}},
  ["VX_COUNTER"] = {"examine mechanical counter", "Its forks engage the station wall. No memory reconstruction could change the impressions under the read head.", "read mechanical counter", false, {{"east", "west", "VX_CASE"}, {"north", "south", "VX_VALVE"}, {"west", "east", "VX_STUTTER"}}},
  ["VX_VALVE"] = {"examine drain lever", "It can be pulled to a test notch, but not beyond. The second valve in the coolant well is the live isolation point.", "pull drain lever", "The testing cell draws clean air. The lever strikes a mark stamped with three signatures and a quip from Ivo about the fourth.", {{"south", "north", "VX_COUNTER"}, {"east", "west", "VX_BREATH"}, {"west", "east", "VX_CASE"}}},
  ["VX_BREATH"] = {"examine breathing mask", "The dates of four fit checks are printed on the plastic strip beside the mask.", "rub breathing mask", "The strip takes a smear from your glove. Beneath it someone wrote that Lena found the mask uncomfortable, on a date with no fifth test.", {{"west", "east", "VX_VALVE"}, {"east", "west", "VX_TRAP"}, {"north", "south", "VX_MARAWASH"}}},
  ["VX_TRAP"] = {"examine interlock bar", "The small bar latches over the access slot. It protects the pressure copy from accidental overwrite, not from anyone desperate to read it.", "push interlock bar", false, {{"west", "east", "VX_BREATH"}, {"north", "south", "VX_DIAL2", "VX_READBACK_OPEN"}}},
  ["VX_BED"] = {"examine stitched strip", "A routine mark, not a name, is repeatedly sewn into the strap. Somebody repaired the pillow without taking it apart.", "look under stitched strip", "An older set of needle holes lies underneath. The repair didn't create the first occupant any more than it proved the last one.", {{"west", "east", "CLINIC"}, {"east", "west", "VX_WRITING"}, {"south", "north", "VX_PERCH"}, {"north", "south", "VX_MATTRESS"}}},
  ["VX_WRITING"] = {"examine signature plate", "The plate carries a deep signature and one shallow tracer line. You can tell which physically pressed on it.", "read signature plate", "The shallow line looks like Lena's to you. The longer you believe that, the stranger it is that there is no original on the plate.", {{"west", "east", "VX_BED"}, {"north", "south", "VX_SOUNDCLOTH"}, {"south", "north", "VX_TRIM"}, {"east", "west", "VX_NUMBERS"}}},
  ["VX_SOUNDCLOTH"] = {"examine padded hood", "It is for hearing assessment, not pressure. There is no speaker in it, although the fabric has a little cavity round each ear.", "listen to padded hood", "You hear your own warm breath stop and start. Through the fabric it could easily sound like someone waiting to talk.", {{"south", "north", "VX_WRITING"}, {"east", "west", "VX_COINS"}}},
  ["VX_COINS"] = {"examine scratched coin", "The glue has been put on carefully to leave the scratched side readable. Nothing holds it at the centre.", "rub scratched coin", "The marking runs too far to be an initial. It matches a deck and shift number: somebody was establishing when they were physically here.", {{"west", "east", "VX_SOUNDCLOTH"}, {"south", "north", "VX_MATTRESS"}, {"east", "west", "VX_SHARD"}}},
  ["VX_MATTRESS"] = {"examine sleep chart", "It records the shape of sleep and waking against the pressure record. All four rest blocks overlap once.", "read sleep chart", "You remember standing awake with Lena during that overlap. The chart doesn't accuse anyone; it only makes its repeated shape.", {{"north", "south", "VX_COINS"}, {"east", "west", "VX_MARAWASH"}, {"south", "north", "VX_BED"}}},
  ["VX_MARAWASH"] = {"examine dated blotter", "Each quarter was used for a different hand. A note says to leave the empty ones folded when done.", "open dated blotter", "Four marks, and a thumbprint of your own across a fold. Someone was checking a past memory of having left a different pattern.", {{"west", "east", "VX_MATTRESS"}, {"north", "south", "VX_INSOCK"}, {"south", "north", "VX_BREATH"}}},
  ["VX_INSOCK"] = {"examine patient sock", "Hospital issue from stock carried in by Mara. Its toe sticks out where the cuff hasn't dried.", "touch patient sock", "Your fingers fit in the toe. Whoever you remember tending here, the sock itself was made to fit any patient.", {{"south", "north", "VX_MARAWASH"}, {"east", "west", "VX_OUTLINE"}}},
  ["VX_OUTLINE"] = {"examine observation tally", "The page uses dates, not names. Witnesses kept it outside the cabin so an observation wouldn't rely on the patient's report.", "read observation tally", false, {{"west", "east", "VX_INSOCK"}, {"south", "north", "VX_RISER", "VX_LADDER_OPEN"}}},
  ["VX_STUTTER"] = {"examine cutback diode", "The test line ought to transmit one direction only. Heat has loosened a little solder from the plate.", "touch cutback diode", "Heat is retained on the route labelled RETURN. The reconstruction had at least one physical opportunity to become transmission.", {{"west", "east", "RELAY"}, {"north", "south", "VX_EDGE"}, {"east", "west", "VX_COUNTER"}}},
  ["VX_EDGE"] = {"examine foil cassette", "It has a front for the etched index and a rear for the information that must not be played.", "read foil cassette", "The etched marks show two offsets applied to one training phrase, not two separate recordings from two people.", {{"south", "north", "VX_STUTTER"}, {"east", "west", "VX_DIAL2"}, {"north", "south", "VX_WIND"}}},
  ["VX_DIAL2"] = {"examine phase dial", "The screw drive changes which sample arrives first; it cannot add a sample where none is recorded.", "turn phase dial", "One little physical turn rearranges a response around a greeting. It would be easy to give the answer meaning you put there yourself.", {{"west", "east", "VX_EDGE"}, {"east", "west", "VX_TRIAL"}, {"south", "north", "VX_TRAP", "VX_READBACK_OPEN"}, {"north", "south", "VX_MUTE"}}},
  ["VX_TRIAL"] = {"examine hinged cue card", "The card is one sheet with two turns. A child has drawn an arrow away from the corner.", "read hinged cue card", "The cue asks for a calm voice after the third blink. Whoever spoke it did not mean to tell a stranger that a hull had failed.", {{"west", "east", "VX_DIAL2"}, {"south", "north", "VX_POCHE"}}},
  ["VX_POCHE"] = {"examine passive pickup", "The little winding detects returns; it does not make a signal. You would not power a rescue call through it.", "pull passive pickup", "It releases as far as the safety stop. The opposite light drops twice, so an open decoder could still accept old repetitions.", {{"north", "south", "VX_TRIAL"}, {"east", "west", "VX_MUTE"}}},
  ["VX_MUTE"] = {"examine grounding braid", "One end goes to a dummy bridge, not to the power return. The braid was made for safely reading a casing, not a voice.", "pull grounding braid", false, {{"west", "east", "VX_POCHE"}, {"north", "south", "VX_SHARD"}, {"ne", "sw", "VX_OBS"}, {"south", "north", "VX_DIAL2"}}},
  ["VX_SHARD"] = {"examine readback strip", "The strip contains separation marks, not the contained signal. Only the optical path could read it without opening the circuit.", "read readback strip", false, {{"south", "north", "VX_MUTE"}, {"east", "west", "VX_MEMENTO"}, {"west", "east", "VX_COINS"}, {"ne", "sw", "VX_CARGO"}}},
  ["VX_MEMENTO"] = {"examine numbered envelope", "There is nothing to play in it. The numbering gave each plain description a separate paper identity.", "open numbered envelope", "A note in Senn's hand says not machine record or patient voice, but 'The thing I most wanted to hear.' The top of the page has been clipped off.", {{"west", "east", "VX_SHARD"}, {"south", "north", "VX_TRANSFER"}}},
  ["VX_WIND"] = {"examine signal ribbon", "This is a physical signal flag for a rescue ship. It can't be pulsed in the same band as the monitor.", "touch signal ribbon", "The ribbon is cold and unmarked. A knotted part will be visible through a lens without anybody's electronics having to guess what it said.", {{"down", "up", "LAUNCH"}, {"north", "south", "VX_CRANK"}, {"south", "north", "VX_EDGE"}}},
  ["VX_CRANK"] = {"examine hand crank", "It puts a safety flag into the beam physically. It is not a substitute for pushing the actual rendezvous beacon in the cupola.", "turn hand crank", "The lowered blade opens up a white sector in the view. Whoever meets the station will see a clean patch before seeing a signal.", {{"south", "north", "VX_WIND"}, {"east", "west", "VX_CARGO"}}},
  ["VX_CARGO"] = {"examine retaining collar", "The saddle can hold a sealed archive without opening it. There is no induction coil in it.", "pull retaining collar", "It slides into a protected groove. The archive could travel as material evidence without ever making a sound.", {{"west", "east", "VX_CRANK"}, {"south", "north", "VX_LATCH"}, {"sw", "ne", "VX_SHARD"}, {"north", "south", "VX_VEST"}}},
  ["VX_LATCH"] = {"examine cargo shutter", "The shutter protects the clean cargo hold from test-loop signals. A mechanical flag shows which side is isolated.", "close cargo shutter", false, {{"north", "south", "VX_CARGO"}, {"east", "west", "VX_FLAG"}, {"south", "north", "VX_ASH"}}},
  ["VX_FLAG"] = {"examine transfer card", "The first line is plain directions for accepting sealed cargo. It is not a description of what to expect to hear.", "read transfer card", "A second line asks the custody officer to contact the physician before asking the crew to tell the story aloud.", {{"west", "east", "VX_LATCH"}, {"north", "south", "VX_LIBRAR"}}},
  ["VX_LIBRAR"] = {"examine stores punch", "The punch stamps one line on the cargo tag. The station did not use it for ordinary letters.", "push stores punch", "The clean tag comes out dated and blank except for an instruction: KEEP UNPLAYED. It could stay true even on a morning you remembered differently.", {{"south", "north", "VX_FLAG"}, {"east", "west", "VX_RISER"}}},
  ["VX_RISER"] = {"examine safety catch", "The catch releases a plain mechanical shortcut from the ladder to the medical side. It doesn't open the Cold Core interlock.", "pull safety catch", false, {{"west", "east", "VX_LIBRAR"}, {"south", "north", "VX_VEST"}, {"north", "south", "VX_OUTLINE", "VX_LADDER_OPEN"}}},
  ["VX_VEST"] = {"examine manifest plate", "It has four signature holes. Beside them the line reads cargo accepted by hand.", "read manifest plate", "The spare line is neither a person slot nor an invitation to guess. Whatever you send may cross without somebody having to call it alive.", {{"north", "south", "VX_RISER"}, {"south", "north", "VX_CARGO"}, {"east", "west", "VX_TRANSFER"}}},
  ["VX_OBS"] = {"examine witness cylinder", "This instrument recorded structure heat before the returning signal. It has no electrical pickup at all.", "search witness cylinder", "Its chart shows four periodic heat sources and a fifth very smooth region that only appears after processing. The smooth part isn't a body.", {{"south", "north", "RECORDS"}, {"north", "south", "VX_NUMBERS"}, {"west", "east", "VX_TRAY"}, {"sw", "ne", "VX_MUTE"}, {"east", "west", "VX_STILE"}}},
  ["VX_NUMBERS"] = {"examine accession fold", "The index assigns numbers to alterations and gives descriptions separate from claims of loss.", "read accession fold", "The page bearing the fifth number is for a recovered voice test. It does not identify a living crew member or their absence.", {{"south", "north", "VX_OBS"}, {"east", "west", "VX_SILVER"}, {"west", "east", "VX_WRITING"}}},
  ["VX_SILVER"] = {"examine silver print", "The exposed side is black except for a low pale line. It isn't hard to see one more body in the repeat dots where a shadow should be.", "rub silver print", "The dot pattern smears under your glove. Those marks arrived after development. The four standing marks under them stay clear.", {{"west", "east", "VX_NUMBERS"}, {"south", "north", "VX_STILE"}}},
  ["VX_STILE"] = {"examine calibration latch", "The peg measures the opening for a cold packet. It would still admit too much heat if abandoned at its full possible travel.", "push calibration latch", "The latch stops at the old peg. The exposed beam never crosses the position of the packet.", {{"north", "south", "VX_SILVER"}, {"east", "west", "VX_ASH"}, {"west", "east", "VX_OBS"}}},
  ["VX_ASH"] = {"examine insulated tin", "The case contains paper, no components. You can read records of proof without using the instrument they refer to.", "open insulated tin", "The top slip says the archive may contain suffering; it does not say the archive may be played for convenience.", {{"west", "east", "VX_STILE"}, {"south", "north", "VX_SHUTTER"}, {"north", "south", "VX_LATCH"}}},
  ["VX_SHUTTER"] = {"examine write pin", "This pin takes a rubbing of a passive surface. It can't make the optical read head transmit a signal.", "push write pin", "The pin presses a thin grey line into the carrier. Someone can hold an account without holding the machine it happened in.", {{"north", "south", "VX_ASH"}, {"east", "west", "VX_GUARD"}, {"west", "east", "VX_TRANSFER"}}},
  ["VX_GUARD"] = {"examine evidence shelf", "There is a scratch marking which way to face a sealed object. Every observer can check the same scratch by hand.", "touch evidence shelf", "Under the dust there is a groove, then four short marks. Someone wanted the reading to be done together, not just repeated.", {{"west", "east", "VX_SHUTTER"}, {"north", "south", "VX_TRANSFER"}}},
  ["VX_TRANSFER"] = {"examine packet press", "It closes a paper proof around supporting slips. The press touches no wafer. What survives in this package need not be replayable.", "push packet press", false, {{"south", "north", "VX_GUARD"}, {"north", "south", "VX_MEMENTO"}, {"west", "east", "VX_VEST"}, {"east", "west", "VX_SHUTTER"}}},
}
local visited, edges, cards = {}, 0, 0
local function walk(dir, destination)
  local text = w:command(dir)
  assert(env.HERE == env[destination], destination .. " via " .. dir .. ": " .. text)
end
local function verify(text, expected, command)
  if expected then assert(text:find(expected, 1, true), command .. ": " .. text) end
  for _, rejection in ipairs({"don't know the word", "can't see any", "do you mean", "isn't one I recognize", "Nothing happens.", "have no effect", "not something you can"}) do
    assert(not text:lower():find(rejection:lower(), 1, true), command .. ": " .. text)
  end
end
local function play_card(command)
  local moves = env.MOVES
  local query = env.COMPANION_QUERY()
  assert(query.ok and env.MOVES == moves, "query advanced the scene")
  for _, choice in ipairs(query.choices) do
    if choice.command == command then
      local selected = env.COMPANION_SELECT(choice.id)
      assert(selected.ok and selected.command == command, choice.id)
      cards = cards + 1
      return w:command(selected.command)
    end
  end
  error("No reader action for " .. command)
end
local function visit(id)
  if visited[id] then return end
  visited[id] = true
  local spec = assert(rooms[id])
  verify(play_card(spec[1]), spec[2], spec[1])
  verify(play_card(spec[3]), spec[4], spec[3])
  for _, edge in ipairs(spec[5]) do
    local direction, reverse, to, gate = table.unpack(edge)
    if gate and not env[gate] then
      w:command(direction)
      assert(env.HERE == env[id], "gate did not hold at " .. id)
    else
      walk(direction, to)
      if rooms[to] then visit(to) end
      walk(reverse, id)
      edges = edges + 1
    end
  end
end

w:command("push breaker")
walk("north", "HUB")
walk("ne", "VX_LATTICE")
visit("VX_LATTICE")
local count = 0
for _ in pairs(visited) do count = count + 1 end
assert(count == 56, tostring(count) .. " reached")
assert(edges >= count, "must exercise a connected map")
assert(cards == 2 * count)
print(string.format("ok - %d new rooms, %d authored reader interactions, %d bidirectional exit legs", count, cards, edges))

-- Start from a fresh parser state and try the conclusions before their causes.
local function restart()
  w = W.new("books.silent-vector.silent-vector")
  env = w.env
end
local original = {["HUB"]={"ne","sw","VX_LATTICE"}, ["GALLEY"]={"south","north","VX_ROOTS"}, ["SERVICE"]={"north","south","VX_ANTER"}, ["CLINIC"]={"east","west","VX_BED"}, ["RELAY"]={"east","west","VX_STUTTER"}, ["LAUNCH"]={"up","down","VX_WIND"}, ["RECORDS"]={"north","south","VX_OBS"}}
local function current()
  for id in pairs(rooms) do if env[id] == env.HERE then return id end end
  for id in pairs(original) do if env[id] == env.HERE then return id end end
  error(tostring(env.HERE) .. " isn't on the annex map")
end
local function go(target)
  local first = current()
  local queue, seen = {{first, {}}}, {[first]=true}
  for j, node in ipairs(queue) do
    local id, path = table.unpack(node)
    if id == target then
      for _, leg in ipairs(path) do walk(leg[1], leg[3]) end
      return
    end
    for _, leg in ipairs(rooms[id] and rooms[id][5] or {original[id]}) do
      local other, flag = leg[3], leg[4]
      if not seen[other] and (not flag or env[flag]) then
        seen[other] = true
        local copy = {table.unpack(path)}
        copy[#copy + 1] = leg
        queue[#queue + 1] = {other, copy}
      end
    end
  end
  error("No route from " .. first .. " to " .. target)
end
local function expect(command, phrase)
  local out = w:command(command)
  assert(out:find(phrase, 1, true), command .. ": " .. out)
end
local function choose(id, phrase)
  local query = env.COMPANION_QUERY()
  assert(query.ok)
  for _, choice in ipairs(query.choices) do
    if choice.id == id then
      local parsed = env.COMPANION_SELECT(choice.id)
      assert(parsed.ok and parsed.command == choice.command)
      expect(parsed.command, phrase)
      return
    end
  end
  error("No authored choice in " .. current() .. ": " .. id)
end
local function snapshot_roundtrip(flag, command, phrase)
  local loc = env.HERE
  local path = os.tmpname()
  assert(env.SAVE(path))
  expect(command, phrase)
  assert(env[flag] and env.HERE == loc)
  assert(env.RESTORE(path))
  assert(not env[flag] and env.HERE == loc)
  expect(command, phrase)
  assert(env[flag])
  os.remove(path)
end

restart()
expect("push breaker", "one atmosphere")
walk("north", "HUB")
go("VX_SHARD")
choose("silent-vector.annex.shard.act", "Ground the braid")
go("VX_MUTE")
expect("pull grounding braid", "Terminate the incoming bus")
go("VX_TRAP")
expect("push interlock bar", "Read the pressure counter")
go("VX_TRANSFER")
expect("push packet press", "need the independent pressure")
go("VX_COUNTER")
snapshot_roundtrip("VX_PRESSURE_KNOWN", "read mechanical counter", "claimed decompression")
go("VX_TRAP")
expect("push interlock bar", "narrow shortcut")
walk("north", "VX_DIAL2")
walk("south", "VX_TRAP")
go("VX_OUTLINE")
expect("read observation tally", "oxygen volume")
go("HUB")
walk("west", "WORKSHOP")
expect("take null spool", "Taken")
walk("east", "HUB")
go("RELAY")
expect("fit incoming bus to null spool", "locks onto")
go("VX_MUTE")
expect("pull grounding braid", "optical index")
go("VX_SHARD")
expect("read readback strip", "direction of travel")
go("VX_LATCH")
expect("close cargo shutter", "physically separated")
go("VX_TRANSFER")
expect("push packet press", "needn't trust")
expect("push packet press", "are bound")
assert(env.VX_BOUND_PROOF and not env.ISOLATED and not env.RESOLVED)
print("ok - pressure interlock, optically isolated testimony, and sealed proof without ending bypass")
