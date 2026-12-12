-- Meridian world interactions: scenery, rescue prerequisites, and navigation.
local Hero = require("books.blackout-at-meridian.test.hero")

local h = Hero.new()

-- The bridge starts in the middle of the emergency.
h:expect("look", "tram full of passengers")
h:expect("look", "wreck cuts off the relay station to the east")
h:expect("south", "You can't go that way.")
h:expect("score", "Score: 0 of 100 points")
h:expect("diagnose", "tram still hangs")
h:expect("use kit", "You can't see")

h:expect("knock on tram", "taps back twice")
assert(not h:state().rescued, "a reassuring knock is not a rescue attempt")
h:expect("hint", "tram is hanging by a cable")
for _, step in ipairs({
	{ "examine crew", "yellow coats" }, { "talk to crew", "won't hold for long" }, { "ask crew about tram", "won't hold for long" },
	{ "examine rails", "bent outward" }, { "climb rails", "long way down" }, { "take rails", "bolted" },
	{ "examine cable", "another strand parts" }, { "touch cable", "It is dead." }, { "listen to cable", "sings in the wind" },
	{ "listen to passengers", "child crying" }, { "push tram", "Push it and it falls" }, { "strike tram", "people inside" },
	{ "rescue crew", "Nobody needs rescuing there." }, { "strike crew", "on your side" },
	{ "examine river", "high and fast" }, { "swim in river", "current would drag you under" }, { "jump off bridge", "current would drag you under" },
	{ "examine rain", "sideways" }, { "examine city", "dark from the river" }, { "examine bridge", "river is wide from here" },
	{ "examine station", "squat concrete" }, { "examine door", "forced from inside" }, { "close door", "won't close" },
	{ "listen", "cable creaking" }, { "jump", "think better of it" }, { "swim", "current would drag you under" },
	{ "east", "The passengers are still hanging over the river." }, { "enter station", "The passengers are still hanging over the river." },
	{ "north", "You can't go that way." }, { "west", "river stair opens when the relay is safe" },
}) do h:expect(step[1], step[2]) end
assert(h:running(), "no scenery verb ends the story")
h:send("take rescue strap")
h:send("tie strap to rails")
h:expect("rescue tram", "pass the passengers down")
h:expect("look", "empty tram still hangs")
h:expect("knock on tram", "enormous tin drum")
h:expect("examine tram", "Nobody is inside now.")
h:expect("talk to crew", "shut it down")
assert(h:state().rescued, "rescue state holds after scenery interactions")
h:expect("listen to crew", "calls the roll")
h:expect("listen to cable", "cable is silent")
h:expect("push tram", "Leave it for the repair crew")
h:expect("strike tram", "Nobody is aboard now")
h:expect("rescue tram", "Everyone is already safe")
h:expect("look", "empty tram still hangs")
assert(h:state().rescued, "rescue state unchanged after post-rescue scenery")
h:expect("hint", "guard drone watches the relay")
h:expect("enter door", "concrete hall")
h:expect("search kit", "a single dose")
h:expect("smell kit", "disinfectant and wet concrete")
assert(not h:state().boosted, "inspecting the kit is not using it")
h:expect("west", "empty tram still hangs")
h:expect("go back", "concrete hall")
for _, step in ipairs({
	{ "examine station", "You are inside. All the city's current" }, { "examine door", "forced from inside" }, { "examine rain", "concrete roof" },
	{ "examine bridge", "damaged at the east end" }, { "examine drone", "red eye tracks every move" }, { "examine eye", "red eye tracks every move" },
	{ "talk to drone", "RESTRICTED AREA" }, { "take drone", "distract it first" }, { "listen to drone", "rotors whine" },
	{ "examine console", "manual bypass lever" }, { "examine lever", "manual bypass lever" }, { "take console", "bolted" },
	{ "strike console", "The lever will do." }, { "examine kit", "It works once" }, { "take kit", "Use it where it hangs." },
	{ "listen", "whine of the drone" }, { "jump", "ready for anything" }, { "rescue drone", "Nobody needs rescuing there." },
	{ "focus drone", "That does not help." }, { "east", "You can't go that way." },
}) do h:expect(step[1], step[2]) end
h:expect("out", "empty tram still hangs")
h:expect("east", "concrete hall")
assert(h:running(), "nothing in the station hurts without acting")

h:send("turn inspection lamp")
h:expect("disable console", "console wakes")
assert(h:running(), "the lever clears the first call")
h:finishCity(1)
assert(not h:running(), "the cleared city feed ends the story")

-- Downed drone, used kit and the bridge after the rescue.
h = Hero.new()
h:start()
h:send("take rescue strap")
h:send("tie strap to rails")
h:send("rescue tram")
h:send("east")
h:send("turn inspection lamp")
h:send("strike drone")
h:send("use kit")
h:expect("south", "brass keeper")
h:expect("north", "relay console lights the concrete hall")
h:expect("west", "empty tram still hangs")
h:expect("down", "handover slate hangs")
assert(h:running(), "the retained underbridge porch is an optional route")

print("ok - Blackout at Meridian world interactions")
