local w = require("tests.story_walk").new("books-de.museum-unsent-signals.museum-unsent-signals")
w:play({
	"osten", "nimm Spule", "osten", "norden",
	{ "frage Mira nach der Spule", expect = "zeig sie mir" },
})
assert(not w.env.MS_MIRA_BENCH)
w:play({
	{ "zeige Mira die Spule", expect = "Meine Schwester" },
	{ "frage Mira nach der Schwester", expect = "neben ihr sitzen bleiben" },
	{ "frage Mira nach der Bank", expect = "Hände flach" },
	"westen", { "untersuche Hörkappe", expect = "Nur der helle Abdruck" },
})
