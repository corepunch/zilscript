local Walk = require("tests.story_walk")
local module = "books-de.house-of-the-ebb.house-of-the-ebb"
local regions = { "SLIP", "FARE", "KEEP", "AID", "WIRE", "PUMP", "WITNESS" }

-- Match the numbered CLI's group order and select the emitted choice, then
-- run its command through the same parser as typed input.
local function choose(walk, id)
	local query = walk.env.COMPANION_QUERY()
	assert(query.ok, query.error)
	local numbered = {}
	for _, group in ipairs({ "scene", "move" }) do
		for _, choice in ipairs(query.choices) do
			if (choice.group or "scene") == group then table.insert(numbered, choice) end
		end
	end
	for _, choice in ipairs(numbered) do
		if choice.id == id then
			local selected = walk.env.COMPANION_SELECT(choice.id)
			assert(selected.ok, id)
			local output = walk.game:resume(selected.command)
			for _, errorText in ipairs({ "Ich kenne dieses Wort", "Was meinst du:",
				"Hier kannst du nichts davon sehen:", "Was möchtest du" }) do
				assert(not output:find(errorText, 1, true), id .. " [" .. selected.command .. "]: " .. output)
			end
			return output
		end
	end
	error("missing choice " .. id)
end

local function go(env, room)
	env.HERE = room
	env.MOVE(env.WINNER, room)
end

local core = Walk.new(module)
choose(core, "causeway.listen")
go(core.env, core.env.HALL)
choose(core, "hall.bench")
go(core.env, core.env.KITCHEN)
choose(core, "kitchen.mug-knock")
choose(core, "kitchen.range")
go(core.env, core.env.LANTERN_LANDING)
choose(core, "stairs.water")
go(core.env, core.env.LANTERN)
choose(core, "lantern.listen")
go(core.env, core.env.GALLERY)
core.env.LENS_READY = true
core.env.FCLEAR(core.env.EBRAKE, core.env.INVISIBLE)
choose(core, "gallery.brake-listen")

-- Each optional room's two authored object choices must resolve its German
-- noun; its action must actually perform the intended state change.
for _, region in ipairs(regions) do
	local walk = Walk.new(module)
	local env = walk.env
	for _, prerequisiteRegion in ipairs(regions) do
		for number = 1, 9 do env["EBB_" .. prerequisiteRegion .. "_" .. number .. "_USED"] = true end
	end
	for number = 1, 9 do
		local prefix = "EBB_" .. region .. "_" .. number
		local id = "ebb." .. region:lower() .. "." .. number
		env[prefix .. "_USED"] = false
		go(env, env[prefix])
		choose(walk, id .. ".examine")
		choose(walk, id .. ".act")
		assert(env[prefix .. "_USED"], id .. " did not perform its action")
	end
end

-- The keepsake and drift choices use two-object commands rather than the
-- one-object interactions above. Their state changes prove the selected
-- object, recipient, and verb were understood.
local walk = Walk.new(module)
local env = walk.env
go(env, env.EBB_SLIP_9)
choose(walk, "ebb.keepsake.take")
assert(env.LOC(env.EBB_SLIP_9_FIX) == env.WINNER)
go(env, env.EBB_KEEP_9)
env.EBB_KEEP_9_USED = true
choose(walk, "ebb.keepsake.compare")
assert(env.EBB_KEEPSAKE_MATCHED)
env.MOVE(env.EKIT, env.HERE)
choose(walk, "ebb.keepsake.offer")
assert(env.EBB_KEEPSAKE_GIVEN)
env.MOVE(env.EBB_DRIFT_FLOAT, env.WINNER)
choose(walk, "ebb.drift.recognize")
assert(env.EBB_DRIFT_NAMED)

print("ok - German House companion object and keepsake choices")
