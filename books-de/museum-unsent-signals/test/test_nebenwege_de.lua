local Walk = require("tests.story_walk")
local story = "books-de.museum-unsent-signals.museum-unsent-signals"

-- Walk through the Register District (Bezirk 1): Rückgaberegister
-- Steps: reach Register Landing → find practice lead → insert in return socket
-- → knock on verification bell → all six districts unlock Clerk's Balcony exit.

local function test_register_bezirk()
	local walk = Walk.new(story, 97)
	local env = walk.env

	-- Enter Register District from Admissions
	walk:play({
		{ "oben", expect = "Registervorplatz" },
	})
	assert(not env.MS_RETURN_DONE, "MS-RETURN-DONE sollte noch nicht gesetzt sein")

	-- Examine the register rack
	walk:play({
		{ "untersuche Registrierregal", expect = "Register" },
		"suche Registrierregal",
	})

	-- Navigate to Lead Locker and pick up the practice lead
	walk:play({
		"süden",        -- Seal Booth
		"osten",        -- Lead Locker
		{ "untersuche Übungsblei", expect = "Übungsblei" },
		{ "nimm Übungsblei", expect = "Übungsblei" },
	})
	assert(env.WINNER and env.WINNER ~= nil, "Spieler sollte das Übungsblei tragen")

	-- Go to Circuit Bay and insert the practice lead
	walk:play({
		"osten",        -- Circuit Bay
		{ "stecke Übungsblei in Rückgabebuchse", expect = "Schleife" },
	})
	assert(env.MS_RETURN_LOOP, "MS-RETURN-LOOP sollte nach dem Einsetzen gesetzt sein")

	-- Go to Tone Fold and knock the verification bell
	walk:play({
		"süden",        -- Clerk's Balcony
		"westen",       -- Tone Fold
		{ "klopfe an Prüfglocke", expect = "Prüfglocke" },
	})
	assert(env.MS_RETURN_DONE, "MS-RETURN-DONE sollte nach dem Klopfen gesetzt sein")

	print("Register-Bezirk: Prüflauf abgeschlossen")
end

-- Walk through the Transit District (Bezirk 5): Transitionsgalerien
-- Steps: Night Entrance → turn arrival dial → open dispatch shutter.

local function test_transit_bezirk()
	local walk = Walk.new(story, 97)
	local env = walk.env

	-- Enter Transit District from Admissions
	walk:play({
		{ "süden", expect = "Nachteingang" },
	})
	assert(not env.MS_TRANSIT_DONE, "MS-TRANSIT-DONE sollte noch nicht gesetzt sein")

	-- Read the timetable sleeve
	walk:play({
		{ "lies Fahrplanhülle", expect = "WARTEN" },
	})

	-- Go to Transit Clock and turn the arrival dial
	walk:play({
		"osten",        -- Parcel Walk
		"osten",        -- Sorting Steps
		"süden",        -- Coach Alcove
		"osten",        -- Transit Clock
		{ "drehe Ankunftsscheibe", expect = "leere Zelle" },
	})
	assert(env.MS_TRANSIT_DIAL, "MS-TRANSIT-DIAL sollte nach dem Drehen gesetzt sein")

	-- Go to Last Platform and open the dispatch shutter
	walk:play({
		"süden",        -- Late Desk
		"norden",       -- Transit Clock
		"westen",       -- Coach Alcove
		"norden",       -- Sorting Steps
		"westen",       -- Parcel Walk
		"süden",        -- Waiting Room
		"westen",       -- Last Platform
		{ "öffne Versandverschluss", expect = "Ankunftszeit" },
	})
	assert(env.MS_TRANSIT_DONE, "MS-TRANSIT-DONE sollte nach dem Öffnen gesetzt sein")

	print("Transit-Bezirk: Prüflauf abgeschlossen")
end

-- Walk through the Roof District (Bezirk 6): Dach / Letzte Wache
-- Steps: Night Stair → dim the lamp → open the sight shutter → lower watch flag.

local function test_dach_bezirk()
	local walk = Walk.new(story, 97)
	local env = walk.env

	-- Enter from Quiet Hall to Night Stair
	walk:play({
		{ "westen", expect = "Saal der Stille" },
		{ "westen", expect = "Nachttreppe" },
	})
	assert(not env.MS_ROOF_DONE, "MS-ROOF-DONE sollte noch nicht gesetzt sein")

	-- Touch the night rail
	walk:play({
		{ "berühre Nachtgeländer", expect = "Geländer" },
	})

	-- Go to Lamp Nook and dim the lamp
	walk:play({
		"süden",        -- Lamp Nook
		{ "schließe Lampenschutzhaube", expect = "Spalt" },
	})
	assert(env.MS_ROOF_DIM, "MS-ROOF-DIM sollte nach dem Schließen gesetzt sein")

	-- Go to Sideline Walk and open the sight shutter
	walk:play({
		"osten",        -- Roof Cell
		"osten",        -- Sideline Walk
		{ "öffne Sichtblende", expect = "Nebenstrecke" },
	})
	assert(env.MS_ROOF_SIGHT, "MS-ROOF-SIGHT sollte nach dem Öffnen gesetzt sein")

	-- Go to Watchman's Turn and lower the watch flag
	walk:play({
		"süden",        -- Rooftop Bowl
		"süden",        -- Watchman's Turn
		{ "senke Wachfahne", expect = "Wachfahne" },
	})
	assert(env.MS_ROOF_DONE, "MS-ROOF-DONE sollte nach dem Senken gesetzt sein")

	print("Dach-Bezirk: Prüflauf abgeschlossen")
end

test_register_bezirk()
test_transit_bezirk()
test_dach_bezirk()
print("Das Museum der ungesendeten Signale: Nebenwege-Prüfläufe abgeschlossen")
