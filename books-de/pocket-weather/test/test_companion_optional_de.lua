-- Every authored optional-room choice is executed by the real German parser.
local Walk = require("tests.story_walk")
local game = Walk.new("books-de.pocket-weather.pocket-weather")
local env = game.env
local rooms = {
	{"pw.1.1", "PW_GUTTER_CROWN"},
	{"pw.1.2", "PW_EAVES_OBSERVATORY"},
	{"pw.1.3", "PW_PIGEON_POST"},
	{"pw.1.4", "PW_ECHO_CORNICE"},
	{"pw.1.5", "PW_VANE_NEEDLEHOUSE"},
	{"pw.1.6", "PW_SKYLIGHT_TURN"},
	{"pw.1.7", "PW_KITE_LOFT"},
	{"pw.1.8", "PW_ROOF_SIGNAL_DESK"},
	{"pw.1.9", "PW_GULL_STEP"},
	{"pw.1.10", "PW_QUIET_SERVICE_WALK"},
	{"pw.1.11", "PW_SWALLOW_LANDING"},
	{"pw.1.12", "PW_APRON_SHELF"},
	{"pw.2.1", "PW_SILL_OF_TWELVE_SAUCERS"},
	{"pw.2.2", "PW_DOWNPOUR_STAIR"},
	{"pw.2.3", "PW_ROOT_MEASURE"},
	{"pw.2.4", "PW_LICHEN_DOCK"},
	{"pw.2.5", "PW_RUNNEL_FORK"},
	{"pw.2.6", "PW_SLUG_VERGE"},
	{"pw.2.7", "PW_BURROW_LOOKOUT"},
	{"pw.2.8", "PW_DROPLET_KILN"},
	{"pw.2.9", "PW_WEB_TOLL"},
	{"pw.2.10", "PW_FLOOD_TABLE"},
	{"pw.2.11", "PW_BEND_NOTICE"},
	{"pw.2.12", "PW_SUNDEW_BASIN"},
	{"pw.3.1", "PW_CINDER_VESTIBULE"},
	{"pw.3.2", "PW_DOUGH_RAMP"},
	{"pw.3.3", "PW_LOAF_LABORATORY"},
	{"pw.3.4", "PW_FLUE_FORK"},
	{"pw.3.5", "PW_BUTTER_SHELTER"},
	{"pw.3.6", "PW_STEAM_BALANCE"},
	{"pw.3.7", "PW_CRUMB_CHUTE"},
	{"pw.3.8", "PW_PROOFING_GALLERY"},
	{"pw.3.9", "PW_KNEADING_LEDGE"},
	{"pw.3.10", "PW_SILVER_COIL"},
	{"pw.3.11", "PW_TEST_OVEN"},
	{"pw.3.12", "PW_KETTLE_LISTENING_STOP"},
	{"pw.4.1", "PW_INTAKE_RAIL"},
	{"pw.4.2", "PW_UNMAILED_TRAY"},
	{"pw.4.3", "PW_CARBON_STAIR"},
	{"pw.4.4", "PW_WATERMARK_WELL"},
	{"pw.4.5", "PW_WEIGHT_SHELF"},
	{"pw.4.6", "PW_TYPESET_CAGE"},
	{"pw.4.7", "PW_UNISSUED_SHELF"},
	{"pw.4.8", "PW_QUIET_INDEX"},
	{"pw.4.9", "PW_HIGH_WITNESS_SHELF"},
	{"pw.4.10", "PW_FOOTNOTE_PRESS"},
	{"pw.4.11", "PW_CORRECTION_SLOT"},
	{"pw.4.12", "PW_PROOF_BENCH"},
	{"pw.5.1", "PW_HUSH_WALK"},
	{"pw.5.2", "PW_SLEEPING_RAIL"},
	{"pw.5.3", "PW_COT_ALCOVE"},
	{"pw.5.4", "PW_PAPER_WEATHER_THEATER"},
	{"pw.5.5", "PW_SHADE_FRAME"},
	{"pw.5.6", "PW_SOFT_KNOCK_STOP"},
	{"pw.5.7", "PW_RAIN_MANTEL"},
	{"pw.5.8", "PW_CAESURA_ARCH"},
	{"pw.5.9", "PW_PAIRING_PLACE"},
	{"pw.5.10", "PW_SHELTER_KITCHENETTE"},
	{"pw.5.11", "PW_CONSENT_BOARD"},
	{"pw.5.12", "PW_WEST_BLANKET_STOP"},
}

local exercised = 0
for _, room in ipairs(rooms) do
	local place = assert(env[room[2]], room[2])
	env.HERE = place
	env.MOVE(env.WINNER, place)
	local query = env.COMPANION_QUERY()
	assert(query.ok, room[1])
	for _, card in ipairs(query.choices) do
		local prefix = room[1]:gsub("%.", "%%.")
		if card.id:match("^" .. prefix .. "%.") then
			env.HERE = place
			env.MOVE(env.WINNER, place)
			local selection = env.COMPANION_SELECT(card.id)
			assert(selection.ok, card.id)
			local output = game.game:resume(selection.command)
			for _, problem in ipairs({ "Ich kenne dieses Wort", "Was meinst du:",
				"Hier kannst du nichts davon sehen:", "Was möchtest du" }) do
				assert(not output:find(problem, 1, true), card.id .. ": " .. output)
			end
			if card.group == "move" then assert(env.HERE ~= place, card.id .. ": " .. output) end
			exercised = exercised + 1
		end
	end
end
assert(exercised == 265, exercised)
print("ok - 265 deutsche Nebenraum-Auswahlen ausgeführt")
