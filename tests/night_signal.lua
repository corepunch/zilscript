local Walk = require("tests.story_walk")

return function(branch, hints, blocked, ending, openingRadio, firstClue)
	local prefix = branch .. "/night-signal/"
	local walk = Walk.new(branch .. ".night-signal.night-signal")
	local seen = { [walk:room()] = true }

	for level = 1, 4 do
		local output = walk:command(hints[1])
		assert(output:find(hints[level + 1], 1, true), output)
	end

	local cues = {}
	walk.env.outputCue = function(kind, offset, value, style)
		table.insert(cues, { kind = kind, offset = offset, value = value, style = style })
	end

	for command in io.lines(prefix .. "walkthrough.txt") do
		cues = {}
		local output = walk:command(command)
		local room = walk:room()
		if not seen[room] then
			seen[room] = true
			local look = walk:command(branch == "books" and "look" or "schau dich um")
			local words = 0
			for _ in look:gmatch("%S+") do words = words + 1 end
			assert(words <= 65, "Long LOOK in " .. room .. ": " .. look)
		end
		if command == openingRadio then
			assert(cues[1].kind == "sound" and cues[1].value == "static")
			local whisper = cues[2]
			assert(whisper.style == "whisper")
			assert(output:sub(whisper.offset + 1, whisper.offset + whisper.value):find(firstClue, 1, true))
		end
		if output:find(blocked[1], 1, true) then assert(not walk.env.VAULT_DRAINED) end
		if output:find(blocked[2], 1, true) then assert(not walk.env.CROSSING_OPEN) end
		if not walk:running() then
			assert(output:find(ending, 1, true), output)
			assert(cues[#cues].style == "ivo")
		end
	end

	local rooms = 0
	for _ in pairs(seen) do rooms = rooms + 1 end
	assert(rooms == 20, "Expected 20 reachable rooms, visited " .. rooms)
	assert(walk.finishes == 1 and not walk:running(), "The warning must complete the story")
	for _, flag in ipairs({ "VAULT_DRAINED", "CROSSING_OPEN", "FUSE_SEATED", "COIL_SEATED", "AERIAL_RAISED", "BROADCAST_SENT" }) do
		assert(walk.env[flag], flag .. " is required at the end of the route")
	end
	print(branch .. ": all " .. rooms .. " rooms and the ending reached")
end
