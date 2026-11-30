-- Play the expanded map through the real parser. Traverse each navigable
-- exit and verify its reverse; probe both authored verbs in every new room.
local W = require("tests.story_walk")
local w = W.new("books.last-broadcast.last-broadcast")
local env = w.env
local rooms = {
  ["LX_EBB"] = {"examine tide marker", "A lead scale with hand-cut notches. Every cut has the wire brushed away except the 9:20 mark.", "read tide marker", "The watchman measured two feet above normal at 9:20. Nobody in an ordinary pilot boat could have reached the station then.", {{"west", "east", "LB_LANDING"}, {"east", "west", "LX_BOATHOOK"}, {"south", "north", "LX_CREEK"}}},
  ["LX_BOATHOOK"] = {"examine tarred hook", "The shaft has been laid with the thin end towards the slip so it can be handed to someone below.", "touch tarred hook", "The tar smudges, but the fresh lashing does not. The hook has not pulled anyone aboard tonight.", {{"west", "east", "LX_EBB"}, {"north", "south", "LX_DRYSLIP"}, {"south", "north", "LX_MORTAR"}}},
  ["LX_DRYSLIP"] = {"examine cradle block", "The block is chained to the ways on both sides; no launch can pass without bringing a second chain into play.", "pull cradle block", "The two chains sing in different notes. Their padlocks were put on in dry weather, before the gale.", {{"south", "north", "LX_BOATHOOK"}, {"east", "west", "LX_CREEK"}, {"west", "east", "LX_CANVAS"}}},
  ["LX_CREEK"] = {"examine weighted flap", "An iron striking plate on the inside keeps the flap from slamming in the wind.", "open weighted flap", "Wind comes in short, unrelated shoves. It sounds nothing like the steady wash heard during the appeal.", {{"west", "east", "LX_DRYSLIP"}, {"south", "north", "LX_TIDEHOUSE"}, {"north", "south", "LX_EBB"}, {"east", "west", "LX_DUBBING"}}},
  ["LX_TIDEHOUSE"] = {"examine punched chart", "The rollers mark a tide-height strip with an independent clock. This trace has the tide sorted from the sound mark.", "read punched chart", false, {{"north", "south", "LX_CREEK"}, {"south", "north", "LX_STEPS"}}},
  ["LX_STEPS"] = {"examine wire drum", "The drum holds plain copper used to link the tide recorder to the station.", "turn wire drum", "Nothing runs on lacquer here. The drum gives one little bell note as its loose locking catch passes the upright.", {{"north", "south", "LX_TIDEHOUSE"}, {"west", "east", "LX_MORTAR"}}},
  ["LX_MORTAR"] = {"examine lamp niche", "The shelf has a narrow footing. Its lamp could only be handled by someone standing in the covered walk.", "look behind lamp niche", "A notch lets the lamp cord through without leaving the shutter open. From the water a green light proves very little about who can see a face.", {{"east", "west", "LX_STEPS"}, {"west", "east", "LX_DRYSTEP"}, {"north", "south", "LX_BOATHOOK"}}},
  ["LX_DRYSTEP"] = {"examine mooring eye", "It is heavy enough for a boat twice the size of the usual mail boat. The bolt is new, the paint worn.", "knock on mooring eye", "The sound goes through the dry ledge. Whoever hauled here could make themselves heard in the stores, though not over a live microphone in the studio.", {{"east", "west", "LX_MORTAR"}, {"west", "east", "LX_PLASTER"}}},
  ["LX_DUBBING"] = {"examine ebonite jack", "One contact is engraved AUX. It is shiny while the studio contact above it is not.", "rub ebonite jack", "The white letters come up on your sleeve. The newer engraving reads REPLAY RETURN, the return path for a gramophone rather than a speaking person.", {{"south", "north", "LB_STUDIO"}, {"north", "south", "LX_RUSH"}, {"west", "east", "LX_CREEK"}, {"east", "west", "LX_SELECTOR"}}},
  ["LX_RUSH"] = {"examine wicker muffler", "The frame holds old horsehair for quieting a valve or a badly placed clock.", "search wicker muffler", "Between the frame and the horsehair is a blue paper ring, to mark a cue that repeats at the same angle on every turn.", {{"south", "north", "LX_DUBBING"}, {"east", "west", "LX_SILENCE"}}},
  ["LX_SILENCE"] = {"examine lacquer coupon", "A lacquer blank with no centre label. The sprung finger is a spring-loaded pencil; a needle would mark it much more finely.", "turn lacquer coupon", "The shallow groove drags the pencil round by exactly the same fraction every time. You could make one interruption repeat in exactly the same place on any number of plays.", {{"west", "east", "LX_RUSH"}, {"south", "north", "LX_SELECTOR"}}},
  ["LX_SELECTOR"] = {"examine monitor selector", "The blank is a silent position. The engineer can compare playback noise with the room noise without sending anything out.", "turn monitor selector", false, {{"north", "south", "LX_SILENCE"}, {"south", "north", "LX_ECHO"}, {"west", "east", "LX_DUBBING"}}},
  ["LX_ECHO"] = {"examine felt hood", "The unpowered microphone in the hood couldn't put a signal into the line in this condition.", "pull felt hood", "Lifting the hood reveals a cable wound directly back into itself. The route for a sounding voice must lie elsewhere.", {{"north", "south", "LX_SELECTOR"}, {"east", "west", "LX_REED"}, {"south", "north", "LX_SUMP"}}},
  ["LX_REED"] = {"examine test whistle", "Two tuning marks are printed on the barrel. This is not a ship's whistle; it tests the narrow speech band.", "listen to test whistle", "A reed in the opposite pipe answers the wind, but the whistle does not. The sound under the appeal need not have come from any microphone.", {{"west", "east", "LX_ECHO"}, {"north", "south", "LX_JOIN"}}},
  ["LX_JOIN"] = {"examine solder stump", "The blob was left after making a loose wire permanent. It has the orange of last week's builders' paint across one side.", "touch solder stump", "It is warm from today's current. The other end of this line is powered by the recorder drive, not the cabinet amplifier.", {{"south", "north", "LX_REED"}, {"north", "south", "LX_ECHOPORT"}, {"east", "west", "LX_SPINE"}}},
  ["LX_ECHOPORT"] = {"examine witness cup", "The mounted earpiece can audition anything selected without putting it to air. Its return jack is marked MONITOR.", "listen to witness cup", false, {{"south", "north", "LX_JOIN"}, {"east", "west", "LX_WALKFAST"}}},
  ["LX_SUMP"] = {"examine shear pin", "The pin was tied up rather than fitted. Its card gives a limit and then records two sheared predecessors.", "read shear pin", "The latest break is logged at 9:23. Whatever scraped along the cable route earlier did not stop this pump.", {{"west", "east", "LB_GENERATOR"}, {"east", "west", "LX_PLASTER"}, {"north", "south", "LX_ECHO"}, {"ne", "sw", "LX_SPLICE"}}},
  ["LX_PLASTER"] = {"examine lime flake", "The flakes left by the groove are old and easy to crumble. One edge has a clean diagonal chip.", "rub lime flake", "White dust falls from most of the wall but the diagonal chip is held in red varnish. This corridor could bruise a shoulder, not create the wound upstairs.", {{"west", "east", "LX_SUMP"}, {"north", "south", "LX_LOOP"}, {"east", "west", "LX_DRYSTEP"}}},
  ["LX_LOOP"] = {"examine cable shoe", "The live cables are held just freely enough to shift under their own warmth.", "rub cable shoe", "The long bright streaks are at waist height, as if someone steadied a long object here while rounding the corner.", {{"south", "north", "LX_PLASTER"}, {"west", "east", "LX_SPLICE"}}},
  ["LX_SPLICE"] = {"examine fire tongue", "This tongue drops an iron fire screen through the passage if a rubber cable ignites.", "pull fire tongue", "You feel the screen push back through the handle. It is locked UP by an insurer's padlock, and that is not an improvement.", {{"east", "west", "LX_LOOP"}, {"north", "south", "LX_RACK"}, {"sw", "ne", "LX_SUMP"}}},
  ["LX_RACK"] = {"examine cable tag", "The two service wires have different coloured threads and meet the office clock on opposite sides.", "read cable tag", "The recording line is red; the cloth by the brief voltage drop shows blue lint. They cannot be treated as evidence of the same failure.", {{"south", "north", "LX_SPLICE"}, {"east", "west", "LX_WALLCODE"}}},
  ["LX_WALLCODE"] = {"examine nail witness", "The end of the nail aligns with a scored line left by the carpenter.", "touch nail witness", "The recorded twist is less than the width of the noise at eleven volts. The stair hasn't settled tonight, so the office hatch can be operated normally.", {{"west", "east", "LX_RACK"}, {"north", "south", "LX_ROLLUP"}, {"ne", "sw", "LX_CHARTROOM"}}},
  ["LX_ROLLUP"] = {"examine peg slip", "It is a yellow copy meant to be removed after handing back a tool.", "look under peg slip", "At twenty past nine the wrench was put back; initial M. The top number was crossed out, not this one. Somebody expects the long white entry to get all the attention.", {{"south", "north", "LX_WALLCODE"}, {"west", "east", "LX_RETURNKEY"}, {"ne", "sw", "LX_SPINE"}}},
  ["LX_RETURNKEY"] = {"examine witness cutout", "It isolates the test gear without disabling the station. The floor plan implies a short turn through the transfer recess on this side.", "push witness cutout", false, {{"east", "west", "LX_ROLLUP"}, {"west", "east", "LX_ROPECROSS", "LX_SERVICE_CUT"}}},
  ["LX_CHARTROOM"] = {"examine wages index", "The index records money owed by room number and family, not by employee number.", "read wages index", "The amount for Mercer's father never moved into the paid column. His room number matches the more recent maintenance roster.", {{"west", "east", "LB_WORKSHOP"}, {"north", "south", "LX_FLAPDOOR"}, {"sw", "ne", "LX_WALLCODE"}, {"south", "north", "LX_PLAIN"}}},
  ["LX_FLAPDOOR"] = {"examine drawer lip", "The front is attached to an old screw through the face. The single line along it corresponds to an inside pocket.", "pull drawer lip", "Behind the lip is a numbered pay docket. A little pressure brought it out, not a key; so the wrong person might also have found it.", {{"south", "north", "LX_CHARTROOM"}, {"east", "west", "LX_DESKAPRON"}}},
  ["LX_DESKAPRON"] = {"examine docket press", "The two linked plates let a worker make copies at the same time without swapping witnesses.", "turn docket press", "A sheet fed from the left goes into the owner's drawer. One from the right goes to the cooperative. The right stop was set up first.", {{"west", "east", "LX_FLAPDOOR"}, {"south", "north", "LX_SACK"}, {"ne", "sw", "LX_WICKETS"}}},
  ["LX_SACK"] = {"examine repair account", "One account pays by the container, the other by the hours it took to repair it.", "read repair account", "The repair account is still unsigned. Vane's instructions tell the keeper to charge both amounts but pay only the first.", {{"north", "south", "LX_DESKAPRON"}, {"east", "west", "LX_UNIONSEAL"}}},
  ["LX_UNIONSEAL"] = {"examine parcel stamp", "The face shows a gear under a roof, the seal the workers used for shared purchases.", "push parcel stamp", false, {{"west", "east", "LX_SACK"}, {"south", "north", "LX_FORM"}, {"north", "south", "LX_SLAT"}}},
  ["LX_FORM"] = {"examine unsigned deed", "The deed includes a separate provision for equipment at scrap value. The equipment schedule has fewer names than the rooms.", "read unsigned deed", "The station was not to go silent at once. The buyer wanted the workers to finish reclaiming the copper unpaid, under the old weekly wage.", {{"north", "south", "LX_UNIONSEAL"}, {"west", "east", "LX_ENAMEL"}, {"east", "west", "LX_BOXSLOT"}}},
  ["LX_ENAMEL"] = {"examine pay tray", "The tray has one dent near the inner rim. The outside sill is part of the waiting queue, not the office.", "look under pay tray", "Fingernail scratches record the number of weeks ordinary workers received nothing. Nobody wrote a name where the owner could read it from indoors.", {{"east", "west", "LX_FORM"}, {"west", "east", "LX_PLAIN"}}},
  ["LX_PLAIN"] = {"examine carbon clamp", "The clamp can hold the two pay copies side by side without mixing the columns.", "open carbon clamp", false, {{"east", "west", "LX_ENAMEL"}, {"north", "south", "LX_CHARTROOM"}, {"ne", "sw", "LX_CANVAS"}}},
  ["LX_CANVAS"] = {"examine storm shutter", "The clear slit faces the landing and the waves. Its edges show where a person has held it open during a long watch.", "open storm shutter", "The main landing is visible from here, but the office windows are not. An islander could truthfully have seen the whole shore and missed an indoor crossing.", {{"south", "north", "LB_TELEGRAPH"}, {"north", "south", "LX_QUERY"}, {"east", "west", "LX_DRYSLIP"}, {"sw", "ne", "LX_PLAIN"}}},
  ["LX_QUERY"] = {"examine inquiry ticket", "No call number was issued for the night's appeal. The braid is too clean to belong to an old service ticket.", "read inquiry ticket", "The ticket is marked WITNESSED AT RECEIVER. A listener on the mainland heard everything that went out; they saw precisely nothing.", {{"south", "north", "LX_CANVAS"}, {"east", "west", "LX_KETTLE"}, {"ne", "sw", "LX_WALKFAST"}}},
  ["LX_KETTLE"] = {"examine tea counter", "The row of dents aligns with the wet coats hanging in the shelter.", "touch tea counter", "Two are deep enough to trap a hairpin. This little place was a queue and a shelter, not a table set to disguise a meeting.", {{"west", "east", "LX_QUERY"}, {"north", "south", "LX_PAD"}}},
  ["LX_PAD"] = {"examine seat pad", "A straight slit beside the seam has been folded over to hide the stuffing.", "look under seat pad", "The seam is repaired with white surgical thread. The doctor's kindness left the same clear marks whether she was hiding a secret or not.", {{"south", "north", "LX_KETTLE"}, {"east", "west", "LX_WICKETS"}}},
  ["LX_WICKETS"] = {"examine errand hook", "It was used for messages people got tired of taking all the way upstairs.", "search errand hook", "A chalk number survives on its bent end: one envelope held for Tomas before the mainland called, not a single word about whom he called.", {{"west", "east", "LX_PAD"}, {"south", "north", "LX_WASH"}, {"sw", "ne", "LX_DESKAPRON"}}},
  ["LX_WASH"] = {"examine rag rack", "The rags have been rinsed without soap. The lowest is folded to keep its edge from touching the floor.", "touch rag rack", "The rinsed edge is slightly sticky. This was ordinary dressing work, not someone washing a metal implement in haste.", {{"north", "south", "LX_WICKETS"}, {"east", "west", "LX_ENVELOPE"}, {"south", "north", "LX_SOAK"}}},
  ["LX_ENVELOPE"] = {"examine sealed envelope", "It was addressed to the doctor's practice and then turned to face the wall.", "look behind sealed envelope", "Behind it is a clean blotting half-sheet. Ruth's initials are in the impression; the disclosure had already been written when she left the kitchen.", {{"west", "east", "LX_WASH"}, {"south", "north", "LX_WITNESSLIST"}}},
  ["LX_WITNESSLIST"] = {"examine listener log", "Written in two columns: heard, and seen. The latter is very thin.", "read listener log", false, {{"north", "south", "LX_ENVELOPE"}, {"west", "east", "LX_RISER", "LX_RISER_OPEN"}}},
  ["LX_WALKFAST"] = {"examine rain cleat", "The cleat takes a guy rope at a shallow angle, where salt usually lifts the colour out of the metal.", "rub rain cleat", "The lead was not added to strengthen the roof. It was a noise-damper to keep this thump out of the cutting room.", {{"south", "north", "LB_PLATFORM"}, {"east", "west", "LX_ICECHUTE"}, {"west", "east", "LX_ECHOPORT"}, {"sw", "ne", "LX_QUERY"}}},
  ["LX_ICECHUTE"] = {"examine rain cup", "The cup is graduated on the outside. Its markings are tall enough to read from the signal platform.", "read rain cup", "At nine the gauge would have overflowed. A quiet cough in the recording could not have been audible from any open window on this deck.", {{"west", "east", "LX_WALKFAST"}, {"north", "south", "LX_LATTICE"}, {"ne", "sw", "LX_LEVER"}}},
  ["LX_LATTICE"] = {"examine wind strip", "Cotton pulled through three holes offers a direction check without looking at the loose wire of the vane.", "touch wind strip", "The outside strip jumps west but the inside part hardly stirs. The wind on the monitor circuit is coming from another source.", {{"south", "north", "LX_ICECHUTE"}, {"east", "west", "LX_CONDOR"}}},
  ["LX_CONDOR"] = {"examine anchor sleeve", "The ferrule has worked loose but the line stays fast. You can hear its movement from below deck.", "listen to anchor sleeve", "It clicks only once under a load, then rings down. The repetition under the appeal was not a struggling aerial.", {{"west", "east", "LX_LATTICE"}, {"south", "north", "LX_LEVER"}}},
  ["LX_LEVER"] = {"examine flash gate", "A spring closes the gate over the lamp. It can also shelter an unlit space without signalling any vessel offshore.", "push flash gate", "The flash passes over the covered walk. From the bunkroom someone could have kept track of the lamp without seeing who stood on the aerial platform.", {{"north", "south", "LX_CONDOR"}, {"east", "west", "LX_RAINRAIL"}, {"west", "east", "LX_RAINCHECK"}, {"sw", "ne", "LX_ICECHUTE"}}},
  ["LX_RAINRAIL"] = {"examine slate tie", "There is room for one boot in the shallow part of the repair. A person going too fast leaves a heel scrape.", "touch slate tie", "The repair is smooth except for a fresh crescent. It matches a boot turning rather than an instrument dropped from the roof.", {{"west", "east", "LX_LEVER"}, {"south", "north", "LX_RISER"}}},
  ["LX_RISER"] = {"examine service catch", "This catch controls the shutter of the narrow stair behind the public log, not the murder passage.", "pull service catch", false, {{"north", "south", "LX_RAINRAIL"}, {"west", "east", "LX_SOAK"}, {"east", "west", "LX_WITNESSLIST", "LX_RISER_OPEN"}}},
  ["LX_SOAK"] = {"examine insulation block", "The block is light enough to act as a sounding piece for movements along the wires.", "knock on insulation block", "The thin sound from here travels to the rubbish stairs, not the studio; the station has ways people can move without walking past a microphone.", {{"east", "west", "LX_RISER"}, {"north", "south", "LX_WASH"}, {"south", "north", "LX_LIFTBENCH"}}},
  ["LX_SPINE"] = {"examine file spine", "The binder separates a voluntary statement from independent measurements.", "read file spine", "The reused card says allegation first, time second. The numbered index you have been assembling has the order the other way round.", {{"south", "north", "LB_BUNKROOM"}, {"east", "west", "LX_TAGSTAMP"}, {"west", "east", "LX_JOIN"}, {"sw", "ne", "LX_ROLLUP"}, {"ne", "sw", "LX_COLDWALK"}}},
  ["LX_TAGSTAMP"] = {"examine report die", "The die marks a packet as sealed without anyone having to read its contents.", "push report die", "You test the solid part of the seal. It makes a neat ring: the police copy could stay closed here while the workers' copy stays readable.", {{"west", "east", "LX_SPINE"}, {"north", "south", "LX_LIFTBENCH"}, {"ne", "sw", "LX_BOXSLOT"}}},
  ["LX_LIFTBENCH"] = {"examine folded handrail", "The support can swing out towards the doorway. It was positioned for whoever had to leave in a hurry.", "pull folded handrail", "It comes up without a squeak. From here nobody need be paraded through the upstairs rooms simply to tell the truth.", {{"south", "north", "LX_TAGSTAMP"}, {"east", "west", "LX_ROPECROSS"}, {"north", "south", "LX_SOAK"}}},
  ["LX_ROPECROSS"] = {"examine proof cord", "The cord makes two separate slips available to anyone filing proof while work is in progress.", "pull proof cord", "You pull out enough cord for two covers. One goes grey with dust. The fresh one can go in the packet for the police.", {{"west", "east", "LX_LIFTBENCH"}, {"south", "north", "LX_BOXSLOT"}, {"east", "west", "LX_RETURNKEY", "LX_SERVICE_CUT"}}},
  ["LX_BOXSLOT"] = {"examine seal box", "One open slot reads WITNESS. The other is marked ACCOUNTS. There is enough room to record facts without tying them to the same accusation.", "open seal box", false, {{"north", "south", "LX_ROPECROSS"}, {"east", "west", "LX_SLAT"}, {"west", "east", "LX_FORM"}, {"sw", "ne", "LX_TAGSTAMP"}}},
  ["LX_SLAT"] = {"examine statement card", "The wording asks the witness separately what they did, heard, and saw. There is no place to fill in what someone else remembers.", "read statement card", "On the back a stranger has written: 'I know what a voice sounds like when it comes out of a speaker.' It is the rule tonight's lies relied on.", {{"west", "east", "LX_BOXSLOT"}, {"north", "south", "LX_COLDWALK"}, {"south", "north", "LX_UNIONSEAL"}}},
  ["LX_COLDWALK"] = {"examine acoustic shield", "The shield isolates air and lets vibrations through the floor. It is old enough to have been used before the station ran.", "touch acoustic shield", "The outline behind it holds the same faint hum on both sides. Not everything blocked to the ear is blocked on the line.", {{"south", "north", "LX_SLAT"}, {"east", "west", "LX_RAINCHECK"}, {"sw", "ne", "LX_SPINE"}}},
  ["LX_RAINCHECK"] = {"examine hand capstan", "This capstan moves a packet to the next ledge only. The sea side cannot be reached until the morning watch.", "turn hand capstan", "The rope lifts an inch and stays. It buys room to keep the papers dry, not an apparent escape for anyone caught on Saint Bride tonight.", {{"west", "east", "LX_COLDWALK"}, {"east", "west", "LX_LEVER"}}},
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
walk("east", "LX_EBB")
visit("LX_EBB")
local count = 0
for _ in pairs(visited) do count = count + 1 end
assert(count == 56, tostring(count) .. " reached")
assert(edges >= count, "must exercise a connected map")
assert(cards == 2 * count)
print(string.format("ok - %d new rooms, %d authored reader interactions, %d bidirectional exit legs", count, cards, edges))

-- Start from a fresh parser state and try the conclusions before their causes.
local function restart()
  w = W.new("books.last-broadcast.last-broadcast")
  env = w.env
end
local original = {["LB_LANDING"]={"east","west","LX_EBB"}, ["LB_STUDIO"]={"north","south","LX_DUBBING"}, ["LB_GENERATOR"]={"east","west","LX_SUMP"}, ["LB_WORKSHOP"]={"east","west","LX_CHARTROOM"}, ["LB_TELEGRAPH"]={"north","south","LX_CANVAS"}, ["LB_PLATFORM"]={"north","south","LX_WALKFAST"}, ["LB_BUNKROOM"]={"north","south","LX_SPINE"}}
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
go("LX_ECHOPORT")
choose("last-broadcast.annex.echoport.act", "nothing but a monitor")
go("LX_SELECTOR")
snapshot_roundtrip("LX_MONITOR_OFF", "turn monitor selector", "REPLAY RETURN")
go("LX_ECHOPORT")
expect("listen to witness cup", "perfect witness")
expect("listen to witness cup", "still there")
go("LX_PLAIN")
expect("open carbon clamp", "switched cover")
go("LX_BOXSLOT")
expect("open seal box", "independent work")
go("LX_UNIONSEAL")
expect("push parcel stamp", "cannot be switched")
go("LX_PLAIN")
expect("open carbon clamp", "paid to Vane")
go("LX_BOXSLOT")
expect("open seal box", "different hands")
expect("open seal box", "Both covers hold")
assert(env.LX_SEALED and not env.LB_RECONSTRUCTED and not env.LB_MOTIVE and not env.LB_WON)
go("LX_ROPECROSS")
expect("east", "witness cutout")
assert(env.HERE == env.LX_ROPECROSS)
go("LX_RETURNKEY")
expect("push witness cutout", "short way")
walk("west", "LX_ROPECROSS")
walk("east", "LX_RETURNKEY")
print("ok - replay isolation, independent duplicate accounts, safe retry and no accusation bypass")
