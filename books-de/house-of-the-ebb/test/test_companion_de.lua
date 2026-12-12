local Walk = require("tests.story_walk")
local module = "books-de.house-of-the-ebb.house-of-the-ebb"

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

print("ok - German House companion object choices on retained core rooms")
