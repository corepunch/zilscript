local Walk = require("tests.story_walk")
local module = "books-de.silent-vector.silent-vector"

local route = {
	"sv.cradle.reset", "sv.cradle.hub", "sv.hub.workshop",
	"sv.workshop.wrench", "sv.workshop.spool", "sv.workshop.hub",
	"sv.hub.galley", "sv.galley.signal", "sv.galley.daughter", "sv.galley.records", "sv.records.open", "sv.records.take",
	"sv.records.galley", "sv.galley.hub", "sv.hub.clinic", "sv.clinic.signal", "sv.clinic.crew", "sv.clinic.shears",
	"sv.clinic.lab", "sv.lab.compare", "sv.lab.clinic", "sv.clinic.hub",
	"sv.hub.galley", "sv.galley.show", "sv.galley.hub", "sv.hub.service",
	"sv.service.coolant", "sv.coolant.repair", "sv.coolant.service", "sv.service.relay",
	"sv.relay.fit", "sv.relay.cut", "sv.relay.receiver", "sv.receiver.open",
	"sv.receiver.origin", "sv.receiver.take", "sv.receiver.relay", "sv.relay.service",
	"sv.service.hub", "sv.hub.clinic", "sv.clinic.lab", "sv.lab.quarantine",
	"sv.quarantine.signal", "sv.quarantine.daughter", "sv.quarantine.core", "sv.core.store", "sv.core.quarantine", "sv.quarantine.lab",
	"sv.lab.clinic", "sv.clinic.hub", "sv.hub.launch", "sv.launch.arm",
	"sv.launch.hub", "sv.hub.clinic", "sv.clinic.lab", "sv.lab.quarantine", "sv.quarantine.core",
}
local flags = { "POWER", "PROOF", "CONSENT", "COOLING", "TERMINATED", "ISOLATED", "ORIGIN", "EVAC", "RESOLVED" }

local function choices(walk)
	local query = walk.env.COMPANION_QUERY()
	assert(query.ok, query.error)
	local byId = {}
	for _, candidate in ipairs(query.choices) do byId[candidate.id] = candidate end
	return byId
end

local function step(menu, typed, id)
	local candidate = assert(choices(menu)[id], "missing choice " .. id)
	local selected = menu.env.COMPANION_SELECT(candidate.id)
	assert(selected.ok, id)
	local actual = menu.game:resume(selected.command)
	local expected = typed.game:resume(selected.command)
	assert(actual == expected, id .. " differs between menu and typed play:\n" .. actual .. "\n" .. expected)
	for _, flag in ipairs(flags) do
		assert(menu.env[flag] == typed.env[flag], id .. " changed " .. flag .. " differently")
	end
	assert(menu.env.HERE == typed.env.HERE, id .. " changed rooms differently")
	for _, object in ipairs({ "WRENCH", "SPOOL", "SHEARS", "STRIP", "WAFER" }) do
		assert(menu.env.LOC(menu.env[object]) == typed.env.LOC(typed.env[object]), id .. " moved " .. object .. " differently")
	end
	for _, errorText in ipairs({ "Ich kenne dieses Wort", "Was meinst du:",
		"Hier kannst du nichts davon sehen:", "Was möchtest du" }) do
		assert(not actual:find(errorText, 1, true), id .. " [" .. selected.command .. "]: " .. actual)
	end
end

for _, ending in ipairs({ "sv.core.preserve", "sv.core.erase" }) do
	local menu, typed = Walk.new(module, 97), Walk.new(module, 97)
	assert(not choices(menu)["sv.cradle.hub"], "closed cradle must not offer the exit")
	for _, id in ipairs(route) do
		if id == "sv.relay.fit" then assert(not choices(menu)["sv.relay.cut"], "live bus cannot be cut yet") end
		if id == "sv.clinic.lab" and menu.env.EVAC then
			assert(not choices(menu)["sv.clinic.mara"], "Mara has left for the launch cupola")
		end
		if id == "sv.core.store" then
			assert(not choices(menu)["sv.core.preserve"] and not choices(menu)["sv.core.erase"], "early endings must not be offered")
		end
		step(menu, typed, id)
	end
	assert(choices(menu)["sv.core.preserve"] and choices(menu)["sv.core.erase"], "both endings must be offered")
	step(menu, typed, ending)
	assert(menu.env.RESOLVED and typed.env.RESOLVED, "the choice must resolve the story")
	local stored = menu.env.LOC(menu.env.WAFER) == menu.env.COLD_ARCHIVE
	assert(stored == (ending == "sv.core.preserve"), "ending must preserve or remove the real wafer")
end

print("ok - German Silent Vector main choices reach both endings and match typed play")
