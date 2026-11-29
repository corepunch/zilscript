local Walk = require("tests.story_walk")
local first = "Will I need my penny again?"
local second = "The brass will sing for both of us."
local function contains(text, part)
  return text:find(part, 1, true) ~= nil
end
local function quiet(text)
  assert(not contains(text, first) and not contains(text, second), text)
end
local function at(w, id)
  assert(w.env.HERE == w.env[id], id .. ": " .. w.output)
end
local function choice(w, id)
  local before = w.env.MOVES
  local result = w.env.COMPANION_QUERY()
  assert(result.ok and w.env.MOVES == before)
  for _, row in ipairs(result.choices) do
    if row.id == id then return row end
  end
end
local function select(w, id)
  local row = assert(choice(w, id), id)
  local selected = w.env.COMPANION_SELECT(row.id)
  assert(selected.ok and selected.command == row.command)
  return w:command(selected.command)
end

local w = Walk.new("books.station-minus-one.station-minus-one")
local e = w.env

-- Idle before proof: neither room entry nor treatment of the ordinary
-- window catch can conjure the visitors. The circuit itself is quiet too.
w:play({"west", "north"})
at(w, "SN_WINDOW")
quiet(w.output)
quiet(w:command("examine window catch"))
local idle = w:command("listen")
assert(idle:match("^%s*(.-)%s*$") ==
  "The blind rustles. If someone were speaking on the other side, you'd hear them through the slit.", idle)
assert(w:command("listen to window catch") == idle)
quiet(w:command("wait"))
assert(e.SN_VOICES_HEARD == 0)
w:play({"east", "east", "east", "east"})
at(w, "SN_BOXED")
assert(not choice(w, "station.annex.boxed.listen"))
w:play({{"listen to station coin", expect = "dull click"}})
assert(not e.SN_COIN_CADENCE)

-- Prove the train the usual way; isolate the old circuit for a later call.
w:play({"west", "west", "west", "west", "south", "take puck", "east", "east",
  {"examine instruments", expect = "Old dials and pressure pipes"},
  {"read gauge", expect = "The cradle and the stud on the console do the real work now"},
  "put puck in cradle", {"push stud", expect = "Someone is aboard."},
  "east", "east", "east", {"turn contact screw", expect = "outer pickup goes quiet"},
  "west", "west", "west", "west", "west", "north"})
at(w, "SN_WINDOW")
quiet(w.output)
quiet(w:command("east"))             -- leave before the first beat is due
at(w, "SN_PANEL")
quiet(w:command("wait"))             -- no clock output outside the room
assert(e.SN_VOICES_HEARD == 0)
quiet(w:command("west"))             -- new visit gets a fresh lead-in

-- A plain EXAMINE emits the ambient line after its own answer, not in place
-- of it. Saving before that beat preserves the clock and heard state.
local save = os.tmpname()
local ok, failure = pcall(function()
  assert(e.SAVE(save))
  local text = w:command("examine window catch")
  assert(contains(text, first) and not contains(text, second) and
         contains(text, "old screen control"), text)
  assert(e.SN_VOICES_HEARD == 1)
  assert(e.RESTORE(save) and e.SN_VOICES_HEARD == 0)
  at(w, "SN_WINDOW")
  local listened = w:command("listen")
  assert(contains(listened, "like a low voice before you can make out the words.") and
    contains(listened, first) and not contains(listened, second), listened)
end)
os.remove(save)
assert(ok, failure)

quiet(w:command("south"))            -- leave between beats
at(w, "STAFF_ROOM")
quiet(w:command("wait"))
assert(e.SN_VOICES_HEARD == 1)
quiet(w:command("north"))
local line = w:command("pull window catch")
assert(contains(line, "keeps them apart") and contains(line, second)
       and not contains(line, first), line)
assert(e.SN_VOICES_HEARD == 2)
quiet(w:command("wait"))
quiet(w:command("east"))
quiet(w:command("west"))
quiet(w:command("examine window catch")) -- don't replay after return
w:play({{"listen to window catch", expect = "voices have passed down the line"},
  {"listen", expect = "The voices have passed down the line. The wood still hums against your ear."}})
assert(e.SN_VOICES_HEARD == 2)

-- The overheard clue is not an unlock by itself. The object encounter is
-- independent, converges with the existing call, and can be done after an
-- ordinary acknowledgement if the player found the key first.
w:play({"east", "south", {"pull signal handle", expect = "cupped hands"},
        "north", "east", "east", "east", "south"})
at(w, "SN_CURRENT")
assert(not choice(w, "station.annex.current.tap"))
w:play({{"knock on answer key", expect = "no return signal"},
        {"push answer key", expect = "two taps"},
        {"knock on answer key", expect = "too close together"}})
assert(e.SN_ANSWERED and not e.SN_SECOND_ANSWER)
w:play({"north"})
at(w, "SN_BOXED")
assert(contains(select(w, "station.annex.boxed.listen"), "higher one follows"))
assert(e.SN_COIN_CADENCE)
assert(not choice(w, "station.annex.boxed.listen"))
w:play({{"knock on station coin", expect = "Again, a low note"}, "south"})
at(w, "SN_CURRENT")
assert(contains(select(w, "station.annex.current.tap"), "another hand answers"))
assert(e.SN_SECOND_ANSWER and e.STATION_END == 0)
assert(not choice(w, "station.annex.current.tap"))
w:play({{"knock on answer key", expect = "heard them both"},
        "north", "west", "west", "west", "west", "south", "east", "north"})
at(w, "LOWER_PLATFORM")
local ending = w:command("push latch")
assert(contains(ending, "ENDING: OUTSIDE THE TIMETABLE") and
       contains(ending, "two people, not to one echo"), ending)
print("ok - quiet before proof and away from window, two finite turns of ambient dialogue, saved clock, optional coin reply and existing ending")

-- Fresh player-first editorial pass: the visible tunnel mouth should be
-- inspectable directly without turning observation into proof of the train.
local platform = Walk.new("books.station-minus-one.station-minus-one")
platform:play({"north",
  {"look into tunnel", expect = "the rails vanish into black"},
  {"look in tunnel", expect = "Nothing moves that you can see"},
  {"listen to tunnel", expect = "left-hand tunnel"}})
assert(platform.env.STATION_END == 0, "looking in the tunnel must not end play")
