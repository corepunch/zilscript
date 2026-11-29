-- Run from the repository root: lua5.4 prototypes/marvel/mh3/test_walkthrough.lua
local Walk = require("tests.story_walk")
local module = "prototypes.marvel.mh3.mh3"
local ending = "END OF THE OPENING: BEHIND THE SKY"

local function play(seed)
	local w = Walk.new(module, seed)
	-- Reject any use of random choice even on otherwise successful routes.
	w.env.math.random = function() error("MH3 opening must not roll dice") end
	return w, w.env
end

local function here(w, name)
	assert(w.env.HERE == w.env["MW_" .. name], "expected " .. name .. ": " .. w.output)
end

local function path_to_dark(w)
	w:play({
		"down", { "pull cutout lever", expect = "before pulling the cutout" },
		"up", { "turn cue dial", expect = "to BLANK" },
		{ "turn dial", expect = "back to PLAY" },
		"down", { "push red lever", expect = "before pulling the cutout" },
		"up", { "turn paper cue dial", expect = "to BLANK" }, "down",
		{ "pull red cutout lever", expect = "goblins fold" },
		{ "pull lever", expect = "down already" },
		{ "examine clear reel", expect = "motionless reel" }, "up",
		{ "turn dial", expect = "no longer draws any current" },
		"east", "south",
	})
	assert(w.env.MW_DARK and w.env.MW_BLANK)
	here(w, "FIELD")
	assert(w.output:find("gray duct hatch", 1, true) and not w.output:find("stamps forward", 1, true))
end

-- Original-source route: learn the risk, then stretch through the little
-- stage outlet. The hatch is inaccessible until the illusion actually drops.
do
	local w, env = play(11)
	here(w, "FIELD")
	w:play({
		{ "west", expect = "hard edge of the sky" },
		{ "open hatch", expect = "can't see any hatch" },
		{ "attack goblin", expect = "no last goblin" },
		{ "examine dented helmet", expect = "left eye" },
		{ "examine black castle gate", expect = "same crooked hinge" },
		{ "touch sky", expect = "very solid wall" },
		"north", { "examine round stage outlet", expect = "squeeze through" },
		{ "listen to stage outlet", expect = "long quiet beat" },
		{ "squeeze through stage outlet", expect = "rim in the quiet" },
	})
	assert(env.MW_LISTENED and not env.MW_JOLTED)
	here(w, "SERVICE")
	path_to_dark(w)
	w:play({
		{ "enter duct hatch", expect = "shut" },
		{ "open gray duct hatch", expect = "quiet hinges" },
		{ "open hatch", expect = "already open" }, "west",
		{ "listen to signal grille", expect = "waiting" },
	})
	here(w, "DUCT")
	w:play({ "east", "west", { "pull brass ring", expect = ending } })
	assert(env.MW_DONE and not w:running() and w.finishes == 1)
end

-- Bad ordering never traps Reed: rushing through the port has a cost in the
-- prose, not a death roll, and the inside catch gives him a return route.
do
	local w, env = play(241)
	w:play({
		"north", { "west", expect = "sags back" },
		{ "open scenery frame", expect = "catch catches again" },
		{ "enter outlet", expect = "electric sting" },
	})
	assert(env.MW_JOLTED and not env.MW_LISTENED)
	here(w, "SERVICE")
	w:play({ { "east", expect = "thumb the scenery catch" }, "west" })
	assert(env.MW_FLAP_OPEN)
	here(w, "SERVICE")
	w:play({ "turn dial", "down", "push lever", "up", "east", "south", "open hatch",
		"enter hatch", { "pull ring", expect = "tingling in your fingers" } })
	assert(env.MW_DONE)
end

-- Invented physical route: tempting sword, reveal the wedge by searching,
-- use it on the appropriate prop, and prove the gate persists independently
-- of where you leave the wedge.
do
	local w, env = play(42)
	w:play({
		"east", { "take wedge", expect = "can't see any wedge" },
		{ "take jeweled sword", expect = "springs back" },
		{ "examine painted anvil", expect = "spring clip" },
		{ "look under painted anvil", expect = "blue prop wedge" },
		{ "search anvil", expect = "clip is empty" },
		"take blue prop wedge", "west", "north",
		{ "put wedge in outlet", expect = "not a tool socket" },
	})
	assert(env.MW_PROP_FOUND and not env.MW_FLAP_OPEN)
	local save = os.tmpname()
	assert(env.SAVE(save))
	w:play({
		{ "put prop wedge in scenery frame", expect = "open notch" },
		{ "put wedge in frame", expect = "already holding" },
		"drop wedge", "west", "east", "west",
	})
	here(w, "SERVICE")
	assert(env.MW_FLAP_OPEN and not env.MW_JOLTED)
	assert(env.RESTORE(save))
	os.remove(save)
	here(w, "HORIZON")
	assert(not env.MW_FLAP_OPEN and env.LOC(env.MW_WEDGE) == env.WINNER)
	w:play({ "put wedge in frame", "west", "turn dial", "down", "pull cutout",
		"up", "east", "south", "open hatch", "west", { "ring bell", expect = ending } })
	assert(env.MW_DONE)
end

-- The new syntax and state are installed in a single ZIL game, not in the
-- shared substrate. A fresh historical Zork parser still runs its old fixture.
do
	local zork = Walk.new("infocom.zork1.zork1", 8)
	zork:play({ { "open mailbox", expect = "reveals a leaflet" },
		{ "take leaflet", expect = "Taken" }, { "read leaflet", expect = "ZORK" } })
end

print("MH3: six rooms, two routes and a recoverable mistake, native save/restore, identical no-dice rules; Zork mailbox passed")
