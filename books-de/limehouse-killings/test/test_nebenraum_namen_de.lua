local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.limehouse-killings.limehouse-killings")
local env = walk.env
local objects = {}
for key, object in pairs(env) do
	if key:match("^LH_.+_PROP$") then
		local room = env.LOC(object)
		assert(room, key)
		table.insert(objects, { key = key, object = object, room = room })
	end
end
table.sort(objects, function(a, b) return a.key < b.key end)
assert(#objects == 63, "The seven optional districts should expose all their props.")

for _, row in ipairs(objects) do
	env.HERE = row.room
	env.MOVE(env.WINNER, row.room)
	local name = env.GETP(row.object, env.PQDESC)
	local response = walk:command("untersuche " .. name)
	assert(env.PRSO == row.object, row.key .. " resolves the wrong object: " .. response)
	for _, errorText in ipairs({
		"Ich kenne dieses Wort", "Was meinst du:", "Hier kannst du nichts davon sehen",
		"Diesen Satz habe ich nicht verstanden", "Was möchtest du",
	}) do
		assert(not response:find(errorText, 1, true), row.key .. " [" .. name .. "]: " .. response)
	end
end

print(string.format("Die Morde von Limehouse: %d vollständige deutsche Nebenobjektnamen geprüft", #objects))
