-- Displayed German names must select their actual objects in their own rooms.
package.path = "./?.lua;./?/init.lua;" .. package.path
local Walk = require("tests.story_walk")
local cases = {
	{ "WORKSHOP_FLOOR", "KEY_HOOK", "schlüsselhaken" },
	{ "WORKSHOP_FLOOR", "LOFT_LADDER", "klappleiter" },
	{ "TOOL_BENCH", "BERTRAND_KEY", "aufziehschlüssel" },
	{ "TOOL_BENCH", "VARNISH_POT", "lacktopf" },
	{ "TOOL_BENCH", "TOY_CHISELS", "meißel" },
	{ "WORKSHOP_HEART", "KEY_SLOT", "messingschlüsselloch" },
	{ "WT_CORNER_PROMPT", "WT_BACKED_CUE", "hinweiskarte" },
}
for _, case in ipairs(cases) do
	local walk = Walk.new("books-de.wondertown.wondertown", 97)
	local env = walk.env
	env.HERE = assert(env[case[1]])
	env.MOVE(env.WINNER, env.HERE)
	local output = walk:command("untersuche " .. case[3])
	assert(env.PRSO == env[case[2]], case[3] .. " did not select " .. case[2] .. ": " .. output)
end
local walk = Walk.new("books-de.wondertown.wondertown", 97)
local output = walk:command("frage tolliver nach großvater")
assert(not output:find("Ich kenne dieses Wort nicht", 1, true), output)
print("ok - deutsche Gegenstandsnamen und Großvater")
