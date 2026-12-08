-- German storm-warehouse walkthrough.
-- Verifies: drift-board timer, Langreifhaken recovery, crossing puzzle,
--           companion-selection menu parity, and both outcomes of the
--           relief-parcel route (name kept / name dispatched).
local Walk = require("tests.story_walk")
local module = "books-de.last-broadcast.last-broadcast"
local menu, typed = Walk.new(module, 97), Walk.new(module, 97)
for _, command in ipairs({
	"norden", "osten", "osten", "süden", "unten",
	"osten", "osten", "osten", "osten", "osten", "osten",
}) do
	assert(menu:command(command) == typed:command(command))
end
-- Now in LB-SORTING-BAY (Sortierbucht).

local function choose(suffix, expected)
	local id = "last-broadcast.storm." .. suffix
	local query = menu.env.COMPANION_QUERY()
	assert(query.ok, query.error)
	local found
	for _, choice in ipairs(query.choices) do if choice.id == id then found = choice end end
	assert(found, "fehlende Auswahl: " .. id)
	local selected = menu.env.COMPANION_SELECT(id)
	assert(selected.ok, id)
	local actual = menu.game:resume(selected.command)
	local comparison = typed.game:resume(selected.command)
	assert(actual == comparison, id .. " differs from typed: " .. actual)
	if expected then assert(actual:find(expected, 1, true), id .. ": " .. actual) end
	assert(menu.env.HERE == typed.env.HERE, id .. " changed rooms differently")
end

-- Read the chalk tally; verify German text.
choose("sortierbucht.tally", "ÜBER DEN SCHNITT")

-- Navigate to the tool peg and pick up the hook.
choose("sortierbucht.east")  -- Werkzeugpflock
choose("pflock.hook", "Langreifhaken")
assert(menu.env.LOC(menu.env.LB_REACH_HOOK) == menu.env.WINNER)

-- Go back west and then north into the runnel lip; this starts the drift timer.
choose("pflock.west")  -- Sortierbucht
choose("sortierbucht.north")  -- Rinnenkante
assert(menu.env.LB_BOARD_WASH == 1, "Bretttimer muss starten wenn Rinnenkante betreten wird")

-- Travel east → south → east → north → north to reach Siebtreppe
-- while the board drifts through the runnel prop toward the strainer.
choose("rinnenkante.east")  -- Nahe Lagerung
local function step_typed(cmd)
	menu:command(cmd); typed:command(cmd)
end
step_typed("süden")  -- Werkzeugpflock
step_typed("osten")  -- Lagertreppe
step_typed("norden") -- Ferne Lagerung (board moves to LB-RUNNEL-PROP here)
step_typed("norden") -- Siebtreppe

-- Wait for the board to arrive at the drain strainer.
while menu.env.LB_BOARD_WASH < 3 do
	assert(menu:command("warte") == typed:command("warte"))
end
assert(menu.env.LOC(menu.env.LB_DRIFT_BOARD) == menu.env.LB_DRAIN_STRAINER,
	"Brett muss am Klappsieb ankommen")

-- Open the strainer and recover the board with the hook.
choose("siebtreppe.open", "Klapprahmen")
assert(menu.env.FSETQ(menu.env.LB_DRAIN_STRAINER, menu.env.ONBIT))
choose("siebtreppe.fish", "Brett")
assert(menu.env.LOC(menu.env.LB_DRIFT_BOARD) == menu.env.HERE,
	"Brett muss jetzt im Siebtreppe-Raum liegen")
assert(menu:command("nimm brett") == typed:command("nimm brett"))
assert(menu.env.LOC(menu.env.LB_DRIFT_BOARD) == menu.env.WINNER)

-- Navigate to the near socket and lay the board to cross the cut.
step_typed("süden")  -- Ferne Lagerung
choose("ferne.lay", "greift")
assert(menu.env.LOC(menu.env.LB_DRIFT_BOARD) == menu.env.LB_FAR_SILL,
	"Brett muss in Ferne Lagerung liegen")
choose("ferne.cross")
assert(menu.env.HERE == menu.env.LB_NEAR_SOCKET and
	typed.env.HERE == menu.env.LB_NEAR_SOCKET,
	"Kreuzung muss zur Nahe Lagerung führen")

print("ok - Sortierhallen-Brett-Puzzle auf Deutsch gelöst")

-- ---------------------------------------------------------------
-- Second walk: relief-parcel route, name strip kept by Bess.
-- ---------------------------------------------------------------
local w2 = Walk.new(module, 97)
local env2 = w2.env
local function s2(cmd, check, expected)
	local out = w2:command(cmd)
	if check then assert(check(), cmd .. " failed:\n" .. out) end
	if expected then assert(out:find(expected, 1, true), cmd .. " missing " .. expected .. ":\n" .. out) end
end

-- Navigate to the felt lane area via the shelter.
for _, c in ipairs({
	"norden","osten","norden","westen","westen","westen","westen","westen",
	"westen","westen","süden","osten",
}) do w2:command(c) end
-- Now near the canvas shelter; go north to Schutzraum Reliance, then west to Filzspur.
w2:command("westen")  -- LB-FELT-LANE
assert(env2.HERE == env2.LB_FELT_LANE, "muss an Filzspur ankommen")

-- Walk the relief route: Umtauschzähler → Spähgitter → Seiteneingang →
-- Paketladen → take parcel → Speichertreppe → Speicherluke → Schleuderboden →
-- Bootszimmer, then arrange name-strip with Bess first.
s2("westen") -- LB-EXCHANGE
s2("lies packanleitung", nil, "Schleife")
-- Ask Bess about the parcel (sets LB-BESS-PERMISSION).
s2("erzähl bess vom wollpaket", function() return env2.LB_BESS_PERMISSION end, "Streifen")
s2("osten")  -- back to LB-FELT-LANE
s2("süden")  -- LB-WASHER-STEPS
s2("westen") -- LB-BOILER-WALK
s2("westen") -- LB-SLING-FLOOR
s2("oben")   -- LB-LOFT-HATCH
s2("norden") -- LB-ATTIC-TURN
s2("osten")  -- LB-PARCEL-STORE
s2("nimm paket", function() return env2.LOC(env2.LB_WOOL_PARCEL) == env2.WINNER end)
-- Open the parcel and retrieve the name strip.
s2("öffne paket", function() return env2.FSETQ(env2.LB_WOOL_PARCEL, env2.OPENBIT) end)
s2("nimm streifen", function() return env2.LOC(env2.LB_NAME_STRIP) == env2.WINNER end)
-- Close the parcel before handing over.
s2("schließe paket")
assert(not env2.FSETQ(env2.LB_WOOL_PARCEL, env2.OPENBIT))
-- Go back to give Bess the strip.
s2("osten")  -- LB-SIDE-ENTRY
s2("süden")  -- LB-PEEP-GRILLE
s2("osten")  -- LB-EXCHANGE
s2("gib streifen zu bess", function() return env2.LOC(env2.LB_NAME_STRIP) == env2.LB_BESS end,
	"Danke")
-- Now deliver the closed parcel to Len in the boat room.
s2("osten")  -- LB-FELT-LANE
s2("süden")  -- LB-WASHER-STEPS
s2("westen") -- LB-BOILER-WALK
s2("westen") -- LB-SLING-FLOOR
s2("westen") -- LB-BOAT-ROOM
s2("gib paket zu len",
	function() return env2.LB_RELIEF_SENT == 1 end,
	"gebunden")
assert(env2.LOC(env2.LB_WOOL_PARCEL) == env2.LB_LOAD_SLING,
	"Paket muss in der Trageschlinge sein")

print("ok - Hilfspaketstrecke auf Deutsch gelöst (Namenstreifen bei Bess behalten)")
