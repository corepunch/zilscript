local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.borrowed-tomorrows.borrowed-tomorrows", 97)
local env = walk.env
local rooms = {}
for key, value in pairs(env) do
	if type(value) == "number" and key:match("^BT_")
		and env.LOC(value) == env.ROOMS and env.GETP(value, env.PQDESC) then
		table.insert(rooms, { room = value, key = key })
	end
end
table.sort(rooms, function(a, b) return a.key < b.key end)
assert(#rooms == 75)

local visited = 0
for _, entry in ipairs(rooms) do
	env.HERE = entry.room
	env.MOVE(env.WINNER, entry.room)
	local query = env.COMPANION_QUERY()
	assert(query.ok, query.error)
	for _, choice in ipairs(query.choices) do
		if choice.id:match("^bt%.annex") then
			env.HERE = entry.room
			env.MOVE(env.WINNER, entry.room)
			local picked = env.COMPANION_SELECT(choice.id)
			if picked.ok then
				visited = visited + 1
				local response = walk:command(picked.command)
				for _, refusal in ipairs({
					"Ich kenne dieses Wort", "Diesen Satz habe ich nicht verstanden", "Was meinst du:",
					"nichts davon sehen", "Was möchtest du", "Du musst genauer sein",
				}) do
					assert(not response:find(refusal, 1, true), choice.id .. ": " .. response)
				end
				if choice.group == "move" then
					assert(env.HERE ~= entry.room, choice.id .. " did not move")
					assert(choice.label == "Weiter: " .. env.GETP(env.HERE, env.PQDESC), choice.id .. " names the wrong room")
				end
			end
		end
	end
end
assert(visited >= 300, "The six districts should offer their original objects and exits.")
print(string.format("Die Bibliothek der geliehenen Morgen: %d deutsche Nebenraum-Auswahlen ausgeführt", visited))
