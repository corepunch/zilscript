local Walk = require("tests.story_walk")
local walk = Walk.new("books.blackout-at-meridian.blackout-at-meridian", 97)
local env = walk.env

walk:play({
	"take rescue strap", "tie strap to rails", "rescue passengers", "east",
	"turn inspection lamp", "pull lever", "west", "west", "west", "south",
	"west",
})
assert(env.HERE == env.MD_SORTING_LOFT)
walk:play({
	{"examine coat hooks", expect = "Every hook has two slips"},
	{"ask Jude about hooks", expect = "The claims tell me who came back"},
	{"pull coat hooks", expect = "catches it without looking"},
	{"examine clothesline", expect = "Something flat and blue"},
	{"examine claim", expect = "Water blurs the ink"},
	{"take claim", expect = "peel a wet blue ticket"},
	{"put claim on clips", expect = "clip would tear the wet paper"},
	{"read claim", expect = "ONE RED BUTTON"},
	{"put claim on clips", expect = "ONE RED BUTTON facing the queue"},
	{"examine return clips", expect = "red button note faces the queue"},
})
assert(env.MD_CLAIM_DRY and env.LOC(env.MD_COAT_CLAIM) == env.MD_RETURN_CLIPS)
print("ok - sorting loft claim is read before filing and remains visible to the queue")
