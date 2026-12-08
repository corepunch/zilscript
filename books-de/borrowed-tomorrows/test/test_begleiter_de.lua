local Walk = require("tests.story_walk")
local walk = Walk.new("books-de.borrowed-tomorrows.borrowed-tomorrows", 97)
local env = walk.env
local function choose(id)
	local selected = env.COMPANION_SELECT(id)
	assert(selected.ok, id .. ": " .. tostring(selected.error))
	local response = walk:command(selected.command)
	for _, refusal in ipairs({ "Ich kenne dieses Wort", "Was meinst du:", "Diesen Satz habe ich nicht verstanden" }) do
		assert(not response:find(refusal, 1, true), selected.command .. ": " .. response)
	end
	return response
end

choose("hall.open")
choose("hall.borrow")
assert(env.ON_LOAN)
choose("hall.return")
assert(not env.ON_LOAN and env.LOC(env.LEAF) == env.CASE)
for _, id in ipairs({
	"hall.borrow", "hall.basin", "basin.receipt", "basin.hall", "hall.folding",
	"folding.guide", "folding.widen", "folding.terrace", "terrace.fit",
}) do choose(id) end
assert(env.WIDE_LOAN and env.LOC(env.LEAF) == env.FRAME and not env.PUBLISHED_LOAN)
choose("terrace.unfit")
assert(env.LOC(env.LEAF) == env.WINNER and not env.PUBLISHED_LOAN)
choose("terrace.fit")
local ending = choose("terrace.read")
assert(ending:find("ENDE – PLATZ FÜR ALLE NAMEN", 1, true), ending)
assert(env.PUBLISHED_LOAN and walk.finishes == 1)
print("Die Bibliothek der geliehenen Morgen: gemeinsame Lesung per Begleiter geprüft")
