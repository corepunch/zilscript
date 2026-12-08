local Walk = require("tests.story_walk")
local story = "books-de.limehouse-killings.limehouse-killings"
local flags = {
	"CIPHER_SOLVED", "STUDY_UNLOCKED", "POISON_IDENTIFIED", "INSPECTOR_PRESENT",
	"LETTER_PRESENTED", "POISON_PRESENTED", "MOTIVE_PRESENTED", "GAME_WON",
}
local route = {
	"gate.telegram", "gate.hall", "hall.door", "hall.table", "hall.lens", "hall.library",
	"library.desk", "library.page", "library.ledger", "library.ribbons",
	"library.red", "library.yellow", "library.green", "library.blue",
	"library.moriarty", "library.passage", "passage.study", "study.desk", "study.letter",
	"study.fireplace", "study.poison", "study.box", "study.door", "study.hall",
	"hall.dining", "dining.alibi", "dining.letter", "dining.hall", "hall.kitchen",
	"kitchen.garden", "garden.hedges", "garden.knife", "garden.greenhouse", "glass.compare",
	"glass.garden", "garden.hudson", "hudson.alibi", "hudson.garden", "garden.kitchen",
	"kitchen.hall", "hall.study", "study.box", "study.lock.moriarty",
	"study.close", "study.reopen", "study.bank", "study.close", "study.reopen",
	"study.hall", "hall.letter", "hall.poison", "hall.statement",
}

local function choices(walk)
	local query = walk.env.COMPANION_QUERY()
	assert(query.ok, query.error)
	local byId = {}
	for _, candidate in ipairs(query.choices) do byId[candidate.id] = candidate end
	return byId
end

local function step(menu, typed, suffix)
	local id = "lh." .. suffix
	local selected = assert(choices(menu)[id], "missing choice " .. id)
	local result = menu.env.COMPANION_SELECT(selected.id)
	assert(result.ok, id)
	local actual = menu.game:resume(result.command)
	local expected = typed.game:resume(selected.command)
	assert(actual == expected, id .. " differs between the choice and typed input")
	for _, errorText in ipairs({
		"Ich kenne dieses Wort", "Was meinst du:", "Hier kannst du nichts davon sehen:",
		"Was möchtest du", "Dort kannst du nicht entlanggehen",
	}) do
		assert(not actual:find(errorText, 1, true), id .. " [" .. result.command .. "]: " .. actual)
	end
	assert(menu.env.HERE == typed.env.HERE, id .. " changed rooms differently")
	for _, flag in ipairs(flags) do
		assert(menu.env[flag] == typed.env[flag], id .. " changed " .. flag .. " differently")
	end
	return actual
end

for _, ending in ipairs({ "hall.accuse.letter", "hall.accuse.poison" }) do
	local menu, typed = Walk.new(story, 97), Walk.new(story, 97)
	for _, id in ipairs(route) do
		if id == "hall.library" or id == "hall.statement" then
			assert(not choices(menu)["lh." .. ending], "accusation choice requires all three facts")
		end
		local response = step(menu, typed, id)
		if id == "study.reopen" then
			local statementInside = menu.env.LOC(menu.env.BANK_STATEMENT) == menu.env.LOCKED_BOX
			assert((response:find("Kontoauszug", 1, true) ~= nil) == statementInside)
		end
	end
	local response = step(menu, typed, ending)
	assert(response:find("FALL GELÖST", 1, true) and menu.env.GAME_WON and typed.env.GAME_WON)
	assert(menu.env.SCORE == menu.env.SCORE_MAX)
end

print("Die Morde von Limehouse: beide Anklagen per Begleiter geprüft")
