-- Internal verifier for object-prose.py. Match rendered bytes, not just ASTs.
local Walk = require("tests.story_walk")
local compiler = require("zilscript.compiler")
local parser = require("zilscript.parser")
local runtime = require("zilscript.runtime")
local rows = dofile(assert(arg[1]))
local active, env
for _, row in ipairs(rows) do
	local slug, path, before, after = table.unpack(row)
	if slug ~= active then
		env = Walk.new(("books.%s.%s"):format(slug, slug)).env
		active = slug
	end
	local source = "<ROUTINE OBJ-PROSE-OLD () " .. before .. ">" ..
		"<ROUTINE OBJ-PROSE-NEW () " .. after .. ">"
	local code = compiler.compile(parser.parse(source)).combined
	assert(runtime.execute(code, "object-prose-check", env, true), path)
	env.TAKE_OUTPUT()
	env.OBJ_PROSE_OLD()
	local old = env.TAKE_OUTPUT()
	env.OBJ_PROSE_NEW()
	local new = env.TAKE_OUTPUT()
	assert(old == new, string.format("%s: new prose differs\nold: %q\nnew: %q", path, old, new))
end
print(("%d rendered replies are byte-identical."):format(#rows))
